# Stop hook: speak the last assistant message using a Microsoft neural voice.
# Reads Claude Code Stop-hook JSON from stdin, extracts the last assistant
# message text from the transcript JSONL, strips markdown, synthesizes via
# edge-tts (en-US-AvaNeural -- Microsoft's Copilot voice), and plays the MP3.
#
# edge-tts only (needs network). There is no other speech engine: if synthesis fails the
# failure is logged and the reply is not spoken. Never blocks the session.
#
# Self-test: `powershell.exe -NoProfile -File tts_hook.ps1 -SelfTestFile <utf8 text file>`
# prints the exact text that would be handed to edge-tts, then exits (no synthesis, no log).

param([string]$SelfTestFile)

function ConvertTo-SpokenText([string]$text) {
    $rawLength = $text.Length

    # Strip markdown noise that sounds awful when spoken. This runs BEFORE the long-reply
    # cut below, so a first line that is only markup (a code fence, a bare URL, a link-only
    # line) is gone before we pick the first line to speak.
    $text = [regex]::Replace($text, '```[\s\S]*?```', ' ')          # code fences
    $text = [regex]::Replace($text, '`[^`]*`', ' ')                  # inline code
    $text = [regex]::Replace($text, '\[([^\]]+)\]\([^\)]+\)', '$1')  # markdown links -> label
    $text = [regex]::Replace($text, 'https?://\S+', ' ')             # bare URLs
    $text = [regex]::Replace($text, '[*_#>~]', '')                   # markdown emphasis chars
    # Defensive TTS-output strip: replace em/en dashes with commas. Neural voices read the
    # raw character as either an awkward overlong pause or the literal word "dash". Lower-effort
    # models don't always honor the persona's "no em dash" rule -- belt-and-suspenders.
    # The dash characters are built from [char] code points (0x2013, 0x2014), NOT literal
    # Unicode and NOT PowerShell `u{} escapes: this file must stay ASCII-only (Windows
    # PowerShell 5.1 decodes BOM-less UTF-8 as Windows-1252, turning literal dashes into
    # mojibake) and must run under 5.1 (which lacks the PS6+ `u{} string escape). [char]
    # codes keep the source pure ASCII and behave identically under 5.1 and 7.
    $text = [regex]::Replace($text, ('[' + [char]0x2013 + [char]0x2014 + ']'), ', ')   # en dash, em dash -> comma

    # If the reply is long (>300 chars of the original), only speak the first non-empty line --
    # the user can read the rest. Keeps voice as a quick lead-in, not a recital.
    if ($rawLength -gt 300) {
        $firstLine = ($text -split "`n" | Where-Object { -not [string]::IsNullOrWhiteSpace($_) } | Select-Object -First 1)
        if ($firstLine) { $text = $firstLine.Trim() } else { $text = '' }
    }

    # A line break after a line with no closing punctuation (. ! ? : ;) becomes a sentence
    # stop, so a heading or list item does not run into the next sentence. A closing quote or
    # bracket after the punctuation still counts as closed.
    $kept = @()
    foreach ($line in ($text -split "`r?`n")) {
        $t = $line.Trim()
        if ($t -eq '') { continue }
        if ($t -notmatch '[.!?:;][)\]"'']*$') { $t = $t + '.' }
        $kept += $t
    }
    $text = ($kept -join ' ')

    $text = [regex]::Replace($text, '\s+', ' ').Trim()

    # Cap length so a runaway message can't tie up the speech engine forever.
    if ($text.Length -gt 1500) { $text = $text.Substring(0, 1500) + '...' }
    return $text
}

if ($SelfTestFile) {
    $raw = [System.IO.File]::ReadAllText($SelfTestFile, [System.Text.Encoding]::UTF8)
    Write-Output (ConvertTo-SpokenText $raw)
    exit 0
}

try {
    # Global log lives in user home so it captures decisions for sessions in any folder
    # (including ones we exit early from). Per-game folders are determined by the allowlist.
    $logPath = Join-Path $env:USERPROFILE ".claude\tts_hook.log"
    "$(Get-Date -Format o) hook fired" | Out-File -FilePath $logPath -Append -Encoding utf8
    $stdin = [Console]::In.ReadToEnd()
    "$(Get-Date -Format o) stdin len=$($stdin.Length)" | Out-File -FilePath $logPath -Append -Encoding utf8
    if ([string]::IsNullOrWhiteSpace($stdin)) { exit 0 }
    $j = $stdin | ConvertFrom-Json
    $tp = $j.transcript_path
    $cwd = $j.cwd
    "$(Get-Date -Format o) cwd=$cwd tp=$tp" | Out-File -FilePath $logPath -Append -Encoding utf8
    if (-not $tp -or -not (Test-Path -LiteralPath $tp)) { exit 0 }

    # Resolve cwd to canonical path so trailing slashes / case / symlinks don't break matching.
    $resolvedCwd = $null
    if ($cwd) {
        try { $resolvedCwd = (Resolve-Path -LiteralPath $cwd -ErrorAction SilentlyContinue).Path } catch { $resolvedCwd = $cwd }
    }

    # Allowlist: read game-folder paths from ~/.claude/tts_game_folders.txt (one per line, # for comments).
    # No fallback -- if the config is missing or empty, the hook is a no-op. The framework supports
    # multiple games, so no single hardcoded path makes sense as a default.
    $configPath = Join-Path $env:USERPROFILE ".claude\tts_game_folders.txt"
    $gameFolders = @()
    if (Test-Path $configPath) {
        $gameFolders = Get-Content $configPath -ErrorAction SilentlyContinue |
            Where-Object { $_ -and $_.Trim() -ne '' -and -not $_.Trim().StartsWith('#') } |
            ForEach-Object { $_.Trim() }
    }
    if ($gameFolders.Count -eq 0) {
        "$(Get-Date -Format o) skipped: no game folders in ~/.claude/tts_game_folders.txt" | Out-File -FilePath $logPath -Append -Encoding utf8
        exit 0
    }

    # Path guard: cwd must be inside one of the allowlisted game folders. Strict prefix
    # match (not substring), so sibling folders with similar name prefixes don't match.
    $activeGameFolder = $null
    if ($resolvedCwd) {
        foreach ($folder in $gameFolders) {
            try {
                $resolvedFolder = (Resolve-Path -LiteralPath $folder -ErrorAction SilentlyContinue).Path
                if (-not $resolvedFolder) { continue }
                if ($resolvedCwd.StartsWith($resolvedFolder, [System.StringComparison]::OrdinalIgnoreCase)) {
                    $rest = $resolvedCwd.Substring($resolvedFolder.Length)
                    if ($rest -eq '' -or $rest.StartsWith('\') -or $rest.StartsWith('/')) {
                        $activeGameFolder = $resolvedFolder
                        break
                    }
                }
            } catch { }
        }
    }
    if (-not $activeGameFolder) {
        "$(Get-Date -Format o) skipped: cwd not in any allowlisted game folder (cwd=$resolvedCwd)" | Out-File -FilePath $logPath -Append -Encoding utf8
        exit 0
    }

    # Transcript-project guard: the shell cwd persists across shell calls, so a session opened
    # OUTSIDE a game folder that merely cd's into one (e.g. a search sweep) would pass the cwd
    # gate above and speak. Require the SESSION's own project folder -- encoded in the transcript
    # path's parent dir name (Claude Code encodes the project root by replacing every
    # non-alphanumeric char with '-') -- to also be an allowlisted game folder (or a subfolder
    # of one). Both gates must pass.
    $projDirName = Split-Path (Split-Path $tp -Parent) -Leaf
    $projectIsGameFolder = $false
    foreach ($folder in $gameFolders) {
        try {
            $resolvedFolder = (Resolve-Path -LiteralPath $folder -ErrorAction SilentlyContinue).Path
            if (-not $resolvedFolder) { continue }
            $encoded = ($resolvedFolder -replace '[^A-Za-z0-9]', '-')
            if ($projDirName.Equals($encoded, [System.StringComparison]::OrdinalIgnoreCase) -or
                $projDirName.StartsWith("$encoded-", [System.StringComparison]::OrdinalIgnoreCase)) {
                $projectIsGameFolder = $true
                break
            }
        } catch { }
    }
    if (-not $projectIsGameFolder) {
        "$(Get-Date -Format o) skipped: session project is not a game folder (projDir=$projDirName)" | Out-File -FilePath $logPath -Append -Encoding utf8
        exit 0
    }
    "$(Get-Date -Format o) active game folder: $activeGameFolder" | Out-File -FilePath $logPath -Append -Encoding utf8

    # Disable flag: per-folder. /tts slash command toggles this file's existence.
    $flagPath = Join-Path $activeGameFolder ".claude\tts_disabled.flag"
    if (Test-Path $flagPath) {
        "$(Get-Date -Format o) skipped: disabled by /tts in $activeGameFolder" | Out-File -FilePath $logPath -Append -Encoding utf8
        exit 0
    }

    # Kill any prior in-progress speech so a new reply preempts the old one.
    $pidFile = Join-Path $activeGameFolder ".claude\tts_hook.pid"
    if (Test-Path $pidFile) {
        $oldPid = (Get-Content $pidFile -ErrorAction SilentlyContinue | Select-Object -First 1)
        if ($oldPid -match '^\d+$') {
            try {
                $proc = Get-Process -Id ([int]$oldPid) -ErrorAction SilentlyContinue
                if ($proc) {
                    "$(Get-Date -Format o) killing prior tts pid=$oldPid" | Out-File -FilePath $logPath -Append -Encoding utf8
                    Stop-Process -Id ([int]$oldPid) -Force -ErrorAction SilentlyContinue
                }
            } catch {}
        }
    }
    $PID | Out-File -FilePath $pidFile -Encoding ascii -Force
    $globalPidFile = Join-Path $env:TEMP "tts_active.pid"
    $PID | Out-File -FilePath $globalPidFile -Encoding ascii -Force

    # Find the most recent assistant message. Stop hook fires *after* the assistant
    # turn, so the message we want is almost always the very last line. Walk
    # backwards and break on the first match -- parsing every line forward (as the
    # original implementation did) was 10-20s on transcripts with multi-MB tool-call
    # lines. Tail 30 is plenty of slack for "last 1-2 lines might be hook events
    # rather than assistant messages."
    $parseStart = Get-Date
    $lines = Get-Content -LiteralPath $tp -Tail 30
    $last = $null
    for ($i = $lines.Count - 1; $i -ge 0; $i--) {
        try { $obj = $lines[$i] | ConvertFrom-Json } catch { continue }
        if ($obj.type -eq 'assistant' -or $obj.role -eq 'assistant') { $last = $obj; break }
    }
    $parseMs = [int]((Get-Date) - $parseStart).TotalMilliseconds
    "$(Get-Date -Format o) parsed transcript in ${parseMs}ms" | Out-File -FilePath $logPath -Append -Encoding utf8
    if (-not $last) { exit 0 }

    # Content shape varies: try $last.message.content, then $last.content.
    $content = $null
    if ($last.message -and $last.message.content) { $content = $last.message.content }
    elseif ($last.content) { $content = $last.content }
    if (-not $content) { exit 0 }

    # Concatenate all text-type blocks.
    $parts = @()
    foreach ($block in $content) {
        if ($block -is [string]) { $parts += $block }
        elseif ($block.type -eq 'text' -and $block.text) { $parts += $block.text }
    }
    $text = ($parts -join "`n").Trim()
    if ([string]::IsNullOrWhiteSpace($text)) { exit 0 }

    # Turn the raw reply into the text handed to edge-tts (markdown strip, long-reply
    # first-line cut, sentence stops, whitespace collapse, 1500-char cap). Defined above.
    $text = ConvertTo-SpokenText $text
    if ([string]::IsNullOrWhiteSpace($text)) { exit 0 }
    "$(Get-Date -Format o) spoken text len=$($text.Length)" | Out-File -FilePath $logPath -Append -Encoding utf8

    # Select voice based on active persona (read from the active game folder's persona.md),
    # Persona regex uses [^*]+ (not \w+) so multi-word persona names match.
    # looked up dynamically in tts_voices.txt -- format "PersonaName = VoiceID[,RatePercent]".
    # Falls back to en-US-AvaNeural if persona.md is missing/unparseable or has no matching entry.
    $persona = $null
    $personaFile = Join-Path $activeGameFolder "persona.md"
    if (Test-Path $personaFile) {
        $personaContent = Get-Content $personaFile -Raw
        if ($personaContent -match '(?s)## Current active persona\s*\n+\s*\*\*([^*]+)\*\*') {
            $persona = $Matches[1].Trim()
        }
    }

    $voice = 'en-US-AvaNeural'
    $rateArg = $null
    $voicesFile = Join-Path $activeGameFolder "tts_voices.txt"
    if ($persona -and (Test-Path $voicesFile)) {
        $voiceLines = Get-Content $voicesFile -ErrorAction SilentlyContinue |
            Where-Object { $_ -and $_.Trim() -ne '' -and -not $_.Trim().StartsWith('#') }
        foreach ($line in $voiceLines) {
            if ($line -match '^\s*([^=]+?)\s*=\s*([^,\s]+)\s*(?:,\s*(-?\d+%))?\s*$') {
                $name = $Matches[1].Trim()
                if ($name -eq $persona) {
                    $voice = $Matches[2].Trim()
                    if ($Matches[3]) { $rateArg = "--rate=$($Matches[3])" }
                    break
                }
            }
        }
    }
    "$(Get-Date -Format o) persona=$persona voice=$voice" | Out-File -FilePath $logPath -Append -Encoding utf8

    # Synthesize via edge-tts (Microsoft neural voice). Uses python on PATH;
    # if your Python lives in a non-PATH location, change $py to the full path.
    $audio = Join-Path $env:TEMP "tts_$($PID)_$([guid]::NewGuid().ToString('N')).mp3"
    $py = 'python'
    # Write text to a temp file and use edge-tts's -f flag instead of -t.
    # PowerShell's native-command argument parsing mangles strings containing
    # quotes, apostrophes, ampersands, parens, and other special chars -- the
    # mangled args caused edge-tts to receive an effectively-empty -t and
    # print its usage message (failure mode logged 2026-05-16 22:49 / 22:56,
    # was incorrectly attributed to "Microsoft endpoint blips" for weeks).
    # -f reads from a UTF-8 file and is immune to PowerShell quoting hell.
    $textFile = Join-Path $env:TEMP "tts_$($PID)_$([guid]::NewGuid().ToString('N')).txt"
    [System.IO.File]::WriteAllText($textFile, $text, [System.Text.UTF8Encoding]::new($false))
    # Capture stderr/stdout so failure diagnostics land in the log instead of being swallowed.
    if ($rateArg) {
        $ttsOut = & $py -m edge_tts -v $voice $rateArg -f $textFile --write-media $audio 2>&1
    } else {
        $ttsOut = & $py -m edge_tts -v $voice -f $textFile --write-media $audio 2>&1
    }
    Remove-Item $textFile -Force -ErrorAction SilentlyContinue
    if (-not (Test-Path $audio) -or (Get-Item $audio -ErrorAction SilentlyContinue).Length -eq 0) {
        $errSummary = if ($ttsOut) { ($ttsOut | Out-String).Trim() -replace "`r?`n", " | " } else { '<no output>' }
        if ($errSummary.Length -gt 500) { $errSummary = $errSummary.Substring(0, 500) + '...[truncated]' }
        "$(Get-Date -Format o) edge-tts failed to produce audio; stderr: $errSummary" | Out-File -FilePath $logPath -Append -Encoding utf8
        Remove-Item $audio -Force -ErrorAction SilentlyContinue
        exit 0
    }

    Add-Type -AssemblyName presentationCore
    $mp = New-Object System.Windows.Media.MediaPlayer
    $mp.Open([System.Uri]::new($audio))
    # Wait for NaturalDuration to load (cap 3s).
    $waited = 0
    while (-not $mp.NaturalDuration.HasTimeSpan -and $waited -lt 3000) {
        Start-Sleep -Milliseconds 50
        $waited += 50
    }
    $dur = if ($mp.NaturalDuration.HasTimeSpan) { $mp.NaturalDuration.TimeSpan.TotalSeconds } else { 60 }
    $mp.Volume = 1.0
    $mp.Play()
    Start-Sleep -Seconds ([math]::Ceiling($dur + 0.3))
    $mp.Stop()
    $mp.Close()
    Remove-Item $audio -Force -ErrorAction SilentlyContinue

    try {
        if (Test-Path $pidFile) {
            $cur = (Get-Content $pidFile -ErrorAction SilentlyContinue | Select-Object -First 1)
            if ($cur -eq "$PID") { Remove-Item $pidFile -Force -ErrorAction SilentlyContinue }
        }
        if (Test-Path $globalPidFile) {
            $cur = (Get-Content $globalPidFile -ErrorAction SilentlyContinue | Select-Object -First 1)
            if ($cur -eq "$PID") { Remove-Item $globalPidFile -Force -ErrorAction SilentlyContinue }
        }
    } catch {}
}
catch {
    # Never block the session on TTS errors.
    exit 0
}
