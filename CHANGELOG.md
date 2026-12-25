# Changelog

All notable, user-visible changes to the hintforge builder land here.

## Unreleased

### Template and stitch text match the v139 and v140 rules (v141, 2026-12-25)

- **`templates/limitations.md`:** an entry's tag stands on its own line, not behind a bullet (the integrity check rejects the bullet form), and the template says when the file needs its status line.
- **`ingestion.md`:** the status check covers a `limitations.md` with tag lines; the wait for the classifier is about claims, not the empty class folders made earlier.
- **`stitch_and_zipper.md`:** the re-audit of existing edges adds a missing pointer under an achievement entry.
- **Existing corpora:** no format change. A `limitations.md` with a tag behind a bullet moves the tag to its own line.

### `limitations.md` gets a status line with its first tag line (v140, 2026-12-25)

- **`ingestion.md`** and **`docs/corpus-format.md`:** a `limitations.md` that carries tag lines (v139) also carries `**status:** research-integrated`, so the integrity check does not report a missing status. A file without tag lines still needs none.
- **Existing corpora:** no format change.

### Conflict rows carry a tier; pointers reach achievement entries; ingestion waits for the classifier (v139, 2026-12-25)

- **`templates/dependencies.md`** and **`stitch_and_zipper.md`:** the `## Corpus inconsistencies` table has a `tier` column, holding the strictest tier of the passages a row cites. A resolved row is removed; one with no authoritative source stays open with its tier.
- **`stitch_and_zipper.md`** and **`templates/achievements.md`:** a cross-reference into `achievements.md` is a bare pointer directly under the entry's heading.
- **`ingestion.md`:** no claim is written into a guide file before the spoiler classifier has handed back. A line in `limitations.md` that names gated content carries a tier.
- **Existing corpora:** no format change. The next stitch run adds the `tier` column to an older conflicts table and the missing achievement pointers.

### Collectible map: every kind of thing gets its own icon (v138, 2026-12-25)

- **`docs/corpus-format.md`** section 5: `extract_tools/collectible_map.json` names an `icon` for each category and each kind of place, so shape tells the kinds apart and colour backs it up.
- **Existing corpora:** no format change. A guide with a collectible map adds an `icon` to each category (names in the reader's `tools/collectible-map/icons.json`) and rebuilds the page with `build_map.py`; until then its map draws as before.
- Ships with the reader's map-icon change (see the reader changelog).

### What tier a name has; late names and build talk kept out of headings, titles and filenames (v137, 2026-12-24)

- **`templates/claim_format.md`:** new "What tier a name has": a name's tier is the strictest tier among the lines that introduce, list or locate it; a passing mention does not count, and a reveal written beside a name does not raise the name. New "Headings, file titles and filenames": these carry no tag, so a name or event tiered `late-game` or `story` never goes in one. Files opened by id get a neutral id when they are created.
- **`ingestion.md`:** the same rule for headings and filenames, and no build talk (phase labels, "this pass") in headings or sentences.
- **`doctor.md`** and **`stitch_and_zipper.md`:** the misclassification repair, the tier-sweep reading and the edge-row tier use the definition above.
- **Existing corpus impact:** no format change. Relabel headings and file titles that name late content, and move the real name into the first tagged line below. Never rename a file that is opened by id on its own: the id, the file and every reference change together or not at all.
- Also ships with the reader's close-on-the-answer change (see the reader changelog).

### Enemy-tier rules, uncovered-block warning and entry-size cap withdrawn (v134, 2026-12-07)

- **Withdrawn:** the enemy-tier wording added in v125 through v131 is removed from `ingestion.md`, `doctor.md`, `setup_wizard.md`, `stitch_and_zipper.md`, `templates/warning_tiers.md`, `docs/corpus-format.md`, `README.md` and `setup_answers.txt`. That includes the doctor Branch C "Tier rule changed in the template" route (the `Tier rule changed` check no longer exists), the met-first order rule for bosses and the narrator-or-ally-who-becomes-the-boss rule. The text reads as it did before v125; where v132 and v133 touched the same files their edits stay.
- **`tools/integrity_validator.py`** (rules revision `iv-2026.12.07-1`): the `uncovered` warning class (the separate `WARNINGS:` line) and the later bullet-line and table rules that refined it are withdrawn. The validator is back to the source, tier and status checks and the `TOTALS` line only. Its tests are restored to match.
- **`docs/corpus-format.md`:** the 4,000-byte entry-size cap and the `(detail)` archive entry are removed. The `CHECKPOINT.md` limit and the changelog move are unchanged.
- **Existing corpora:** no format change and no migration step. A guide that already applied the withdrawn tier wording keeps it; nothing in the builder requires or checks it.

### Read-aloud hook: markdown stripped before the long-reply cut, sentence stops at line breaks; docs name edge-tts as the only engine (v133, 2026-12-07)

- **`templates/tts/windows/tts_hook.ps1`:** markdown is stripped before the over-300-characters first-line cut (the limits, 300 and 1,500 characters, are unchanged), so a first line that is only markup no longer decides what is spoken. A line break after a line with no closing punctuation (`. ! ? : ;`) now becomes a sentence stop, so headings and list items no longer run into the next sentence. The text transform is a function, and `-SelfTestFile <text file>` prints the text that would be handed to edge-tts without synthesizing.
- **Docs:** the hook uses `edge-tts` only and needs a network connection; if synthesis fails the failure is logged and that reply is not spoken. Text that said the hook falls back to Windows SAPI (or that the documented pattern is SAPI) is corrected in the TTS README, setup wizard, instantiation, distribution, OS-compatibility and optional-modules docs.
- **Existing guides:** no corpus change. A guide that installed the hook earlier keeps its old copy until the file is re-copied from `templates/tts/windows/`.
- Also ships with the reader's resume-recap change (see the reader changelog).

### Changelog move script accepts the old link-form pointer (v132, 2026-12-07)

- **`tools/changelog_move.py`:** a guide whose last changelog line is the older link form, `Older entries: see [archive/harness_changelog.md](archive/harness_changelog.md).` (optional final period, optional trailing spaces), is now treated as the same pointer and rewritten to `Older entries: archive/harness_changelog.md`. Any other text on that line, another link text or target, or another archive file is still refused with nothing written. Tests added.
- **Existing corpora:** no format change and no migration step.

### Boss tiers: a narrator or ally who becomes the boss (v131, 2026-11-24)

- **`templates/warning_tiers.md`** and **`ingestion.md`** step 2: the met-first order rule now also covers a boss the player first meets as a non-hostile character (a narrator, guide or ally). Before the turn their name takes no boss tier; any line saying they become the boss, or describing the fight, takes the boss tiers, headings included.
- **Existing corpora:** run doctor Branch C "Tier rule changed in the template" where a guide raised such a character's name to Tier 3 everywhere, or left a heading that names them as the boss.

### Uncovered-block warning: a bullet line ends the header (v130, 2026-11-24)

- **`tools/integrity_validator.py`** (rules revision `iv-2026.11.24-6`): the header-metadata exemption no longer accepts a bulleted `- **key:** ...` line, so a bullet-field entry directly under the header is checked like any other content.

### Uncovered-block warning: three missed shapes (v129, 2026-11-24)

- **`tools/integrity_validator.py`** (rules revision `iv-2026.11.24-5`):
  - A table is its own block, so a paragraph directly above it with no blank line between needs its own cover.
  - An entry block covers only its own lines, not other prose in the same run.
  - The header-metadata exemption covers only the consecutive `key: value` (or `**key:** value`) lines directly under the first H1. A colon-led paragraph after a blank line is content.
- The uncovered counts on existing guides rise as a result. `TOTALS` and exit codes are unchanged.

### Validator warning for uncovered blocks (v128, 2026-11-24)

- **`tools/integrity_validator.py`** (rules revision `iv-2026.11.24-4`): a new warning class, `uncovered`. It flags a content block with no `_source:` line directly below it, no section tag line above it and no tiered entry block. It prints on its own `WARNINGS: uncovered=N` line after `TOTALS:`. The `TOTALS` counts and exit codes are unchanged, because neutral prose may be uncovered. Headings, rules, code fences, comments, label-only lines, front-matter metadata and files with no `_source:` line are exempt.
- **`doctor.md` step 6b:** a block that a doctor run edited or split, and that names or mentions an enemy, a boss, a puzzle answer or a story beat, must be covered before the run ends.

### Tier floor in the format contract and a doctor repair route for tier-rule changes (v127, 2026-11-24)

- **`docs/corpus-format.md`:** the spoiler-to-tier mapping is now stated as a floor that the template and ingestion rules raise. A table row holding a boss's name takes `story` in its `tier` cell, because the reader maps that cell straight to the row's tiers.
- **`ingestion.md` step 3:** the same table-row rule for boss names.
- **`doctor.md` Branch C:** new "Tier rule changed in the template" repair. It copies the new rule text into the guide's `warning_tiers.md` and treats every line that breaks it as a misclassification. For the v125-v126 enemy rules it lists what to look for. This is the repair route the v125 and v126 entries below refer to.

### Boss names at Tier 3 everywhere; presence lines never at tier 0 (v126, 2026-11-24)

- **`templates/warning_tiers.md`:** a route line saying only that enemies are there is tier 1, as Tier 0 allows no mention of enemies before encounter. Tier 3 now reads "name the boss": a boss's own name is first said at Tier 3, and a generic description is for a boss the game gives no name. README, `setup_wizard.md` and `setup_answers.txt` say the same.
- **`ingestion.md` step 3:** a boss's own name goes in its own claim at `enemy-tier: 3`, so an existence fact (`progression`) carries no name. Step 3's spoiler-to-tier mapping is a floor that these rules can raise.
- **`stitch_and_zipper.md`:** the redaction example uses a Tier 3 boss-name heading.
- **Existing corpora:** run `doctor.md` Branch C "Tier rule changed in the template" (added in v127). It checks that boss names sit at enemy-tier 3 or higher and are not inside a lower existence claim.

### Enemy names in route hints and boss names shared with ordinary enemies (v125, 2026-11-24)

- **`templates/warning_tiers.md` Tier 0:** any line naming the enemy types in a place or on a route is tier 1, even for an early common enemy and even when the name is a map label or mission title. At tier 0 a route line may say "enemies" without naming the type. Before, the rule said "no enemy-type names in route hints" but ingestion had no tag for such lines, so they were written at tier 0.
- **Tier 3** now states that it is the first tier at which a boss's own name may be said.
- **New section "A name a boss shares with a common enemy":** where the boss comes first, the shared name is a boss name everywhere (Tier 3). A warning about the ordinary enemy at a lower tier is written without the name, with the name in its own Tier 3 claim. A file's place in the story never lowers the tier, because the player can ask about places not yet reached.
- **`ingestion.md` step 3:** presence lines (which enemy types a place holds) are tagged `progression`, never `none`.
- **Existing corpora:** no format bump and no migration step. A doctor repair pass (`doctor.md` Branch C "Tier rule changed in the template", added in v127) copies the new template text into the guide's `warning_tiers.md` and re-tags route lines that name enemy types at tier 0 or with no covering tier line, and any shared boss name below Tier 3.

### Byte-exact changelog move script (v124, 2026-11-24)

- **`tools/changelog_move.py`** (new, stdlib): performs the `docs/corpus-format.md` §1 changelog move on a guide (`python tools/changelog_move.py <guide-dir> [--dry-run] [--reverse-if-oldest-first]`). It keeps the newest 3 entries, moves the rest byte for byte to the top of `archive/harness_changelog.md`, keeps one `Older entries:` line, and changes no other byte.
- **Safety:**
  - It verifies before writing and fails closed: an unclear heading order (from `v<N>` tokens or dates), an oldest-first section without the flag, a pointer with no archive or a legacy target, or a re-run after a partial write.
  - If the second write fails, it rolls back the archive, unless the archive changed in the meantime, in which case it leaves both files for a manual check. Tests added.
- **`docs/corpus-format.md` §1, `doctor.md` Branch A step 7:** a procedure writes its new entry at the top first, then runs the move; the script is the preferred way.
- Existing corpus impact: none; it makes the v123 migration safer to run.

### CHECKPOINT size limit and changelog archive; `save_schema.md` defined as a local-only tooling file; validator reads wrapped entry-block fields (v123, 2026-11-24)

- **`tools/integrity_validator.py`** (rules revision `iv-2026.11.24-3`): an entry-block field that wraps onto an indented line under a free-text field keeps that line in its block, so a mark there is ranked against the block's tier instead of reported as uncovered. The rule fails closed: an unindented line, prose after a finished block, and a line under a typed metadata field (source, capture, confidence, any tier, spoiler, category, status, last-verified, contributor, in hyphen or underscore spelling) end the block. `save_schema.md` is left out of the corpus walk (and so out of the tier sweep). Tests added.

- **`docs/corpus-format.md` §1:** new "CHECKPOINT size and the changelog archive" rule, the one place the limit is stated. `CHECKPOINT.md` stays at or under 24,000 bytes (bytes, not lines). `## Harness changelog` lists entries newest first and keeps the newest 3, then (once the archive exists) an `Older entries: archive/harness_changelog.md` line that belongs to no entry; older entries move there verbatim. A new entry is at most 4,000 bytes, with any longer detail written as a `(detail)` entry at the top of the archive. Stitch's propagation and contradiction greps skip `archive/` and `save_schema.md`. The move edits only that section and the archive, and is allowed where a rule otherwise keeps a procedure out of CHECKPOINT.
- **`ingestion.md` step 9, `stitch_and_zipper.md` zipper step 5 and stitch step 5d, `doctor.md` step 7:** each runs the changelog move after writing its entry.
- **`doctor.md`:** new Branch A step 7 moves an existing guide's changelog to the archive on every Branch A run, whatever the version gap. The step 6 inherited-state audit reads the archive when CHECKPOINT holds fewer than 5 entries. Regeneration safety names the archive and what doctor may edit in CHECKPOINT.
- **`instantiation.md`, `ingestion.md` regeneration lists:** the archive survives regeneration like CHECKPOINT.
- **`templates/checkpoint.md`:** long comments replaced by pointers to the docs that own them (`setup_wizard.md` Step 10, the reader's `lookahead_cache.md`, `stitch_and_zipper.md` "Phase-readiness check"); duplicate "Files that matter" lines removed; a changelog comment names the limit. 6,356 bytes fresh.
- **`templates/folder_structure.md`:** the CHECKPOINT line points at the size rule instead of "≤80 lines"; lists `archive/harness_changelog.md`; the save-watcher section names `save_schema.md`.
- **`docs/corpus-format.md` §6 and §1, `ingestion.md` step 8 scope:** `save_schema.md` is a local-only tooling file outside the status system: no `status`, no `_source:` or tier lines, each field mapping marked `candidate` or `confirmed`, not part of the published corpus. The status-exempt lists in both files now match.
- **Reader, `principles.md` §9:** "≤80 lines" replaced by a pointer to the size rule; the reader does not read `archive/harness_changelog.md` at session start.
- Existing corpus impact: a guide whose CHECKPOINT holds more than 3 changelog entries or is over 24,000 bytes is moved to the new shape by the next ingestion, stitch, zipper or doctor entry, or by a doctor Branch A run. A guide whose `save_schema.md` carries a `status` line or `_source:` lines needs a doctor Branch C repair: drop the status line, turn the `_source:` lines into plain text, and mark each mapping `candidate` or `confirmed`. The integrity validator no longer reads `save_schema.md`.

### Integrity validator reports spoiler and tier marks a reader cannot see; corpus-format lists the allowed tier shapes (v122, 2026-11-24)

- **`tools/integrity_validator.py`** (rules revision `iv-2026.11.24-2`): three new findings.
  - `spoiler-mark-line` (counted under `source`): a line that opens with `_spoiler:` instead of `_source:`.
  - `spoiler-mark-undercovered` (counted under `tier`): an inline `_spoiler:` mark at the end of a claim or in a table cell whose covering `_source:` line is at a lower tier, or that has no covering line.
  - `tier-mark-undercovered` (counted under `tier`): the same check for `_enemy-tier:` and `_puzzle-tier:` marks, on the mark's own axis.
  - How marks are read: every mark on a line is ranked. A covering line's own tier fields beat the section tag. A mark inside a bullet-field entry block is compared with that block's fields. Text in backticks and fenced blocks is ignored. Tests added.
- **`docs/corpus-format.md`:** new "Allowed shapes" paragraph covering per-claim metadata, the section tag line (which covers what is below it), and table or entry-block citations. It states that a spoiler tier lives only in a `_source:` line or a tag line.
- **`doctor.md`:** step 6b lists the three new finding names and their repair: convert the mark to a full `_source:` line at the mark's tier.
- Existing corpus impact: a guide that still carries old tag-only marks now reports them. Repair each one at the next doctor pass.

### Runs kept apart in the CHECKPOINT template; tier sweep keeps shared names, splits first-column lists, reads comma names whole (v121, 2026-11-24)

- **`templates/checkpoint.md`:** new `run: 1` line under `## Player`, the name of the current run (playthrough). When the player starts over, the reader shelves the old run's state to `runs/<name>.md` and resets the run parts, and each run's collectible-map marks live in their own file, `runs/<name>/extract_tools/item_status.json`; dials, player name and guide knowledge carry over. `docs/corpus-format.md` lists `runs/` as optional personal play state, never published.
- **`tools/tier_sweep.py`:** a repeated value down a column is skipped as a category only when it is one word in a column whose whole header is a category word (Rarity, Type, Cost, Status ...; "Required boss" or "DLC boss" is not), so a shared destination several rows lead to is read, one word or several; the first name cell is split on `;` like every other cell; a cell piece holding a comma is read whole as well as split, so a name such as "Sol, Lord of Cinders" is kept; a sentence-cased name built on "of" ("Voice of the void") passes the title-case test, and a backticked identifier is exempt from it. Test added.
- **Reader:** run separation (new-run, switch-back and resume rules; the collectible map and its save helper keep each run's marks apart), and the launcher save key matches declarations by full path. See the reader changelog.
- Existing corpus impact: none. A guide with no `run:` line behaves as before; the reader adds the line when the player first starts a new run. Re-run the sweep at the next doctor pass.

### Tier sweep reads every table cell and drops label noise; setup reads the `reader_gate` prefill; launcher save key by path (v120, 2026-11-24)

- **`tools/tier_sweep.py`:** every cell of a table row is read for names, not just the first one, and a list cell is split on `;` and `,`, so names in later columns and in lists are seen. A value repeated down a column (a rarity, a type) is a category, not a name. A one-word "The X" name keeps its article ("The Ox"), and a one-word name matches only as written, so the ordinary word ("order", "window") no longer counts as a hit. Not names any more: several-word labels in sentence case ("Unlock edges"), numbered structural labels ("Chapter 4", "Tier 2"), lowercase hyphenated words outside backticks, and the game's own title (the manifest H1 before ` -- `). Test added.
- **`setup_wizard.md`:** the Step -1 key table lists `reader_gate` -> `[READER_GATE]` (Step 6.6), so a filled-in value in `setup_answers.txt` is used instead of being treated as unknown; a prefilled `reader_gate` wins over the auto-confirm default of skip.
- **Reader, `tools/artifact-launcher/build_index.ps1`:** a page gets the save key only when its path under `artifacts/` matches the manifest entry that declares `writes_state`, so a same-named page in another subfolder no longer gets it.
- Existing corpus impact: none; re-run the sweep at the next doctor pass for a fuller list.

### Tool fixes: chained citations, labelled fact rows, escaped pipes, blockquoted tags in the sweep; brief stub wording (v119, 2026-10-20)

- **`tools/citation_receipt.py`:** every id in a chained marker such as `[1][4]` (the brief's pinned form) counts, so a missing `[4]` is reported; a table row carrying a source label is a fact, never a reference entry, even when its second cell is an address; a bare `[Corroborated: N sources ...]` label is a head count, not a named source.
- **`tools/integrity_validator.py`, `tools/tier_sweep.py`:** an escaped `\|` stays inside its table cell, so the row tier column is read from the right cell; the sweep reads a blockquoted `> _source:` line, as the validator already does.
- **`setup_wizard.md`:** standing prompt 9 points the researcher at the brief's inline achievement stub list, not at a local file it cannot open.
- Existing corpus impact: none.

### Stitch: cross-ref runs get their own tier under the reach rule; per-table lint recipe; sweep ignores tier values (v118, 2026-10-20)

- **`stitch_and_zipper.md`:** the write-time cross-ref check now follows the reach rule: a run of cross-ref lines placed after a claim's tag line is its own block and reads as tier 0, so it either keeps every summary at tier 0 (bare pointers for the rest) or gets its own `_source:` tag line directly under it at the strictest tier it names. The step 3b structural-lint recipe resets at every non-table line, so each table is checked against its own header instead of the file's first table.
- **`tools/tier_sweep.py`:** the `tier` column is never read as a row's name, and spoiler-tier words (`none`, `progression`, `late-game`, `story`, `dlc:<name>`) are never names. Fixture and test extended.
- Existing corpus impact: a guide stitched under v114-v117 may have cross-ref runs with no tag line of their own; the next stitch or doctor pass applies the rule above.

### Tier sweep reads names in numbered tables and skips row-id pointers (v117, 2026-10-20)

- **`tools/tier_sweep.py`:** a table row's name is its first cell that reads as a name, so a table numbered in its first column (`| 106 | <name> | ...`) no longer hides every name in it; corpus row ids such as `DEP-012` are not treated as names, so the bare pointers stitch writes into lower-tier text (the v114 cross-ref rule) are no longer listed as leaks. Fixtures and tests extended.
- Existing corpus impact: none; re-run the sweep at the next doctor pass for a fuller list.

### Setup and research briefs: P2 nav-skip branch, pinned reference format, receipt reads more shapes (v116, 2026-10-20)

- **`setup_wizard.md`:** the reader safeguard install is "copy the script, merge the registration" (never a straight copy over an existing settings file); the P2 brief has a nav-skip branch for games whose setup skipped `nav/` (progression gates per run stage plus an unlock-dependency table, tagged `vector: mechanic` or `vector: item`); the P2 localization toolkit falls back to Stage 0's localization class when the brief is written before P1's class is known; the P1 brief carries the achievement stub names and count inline and never cites the stub file's path; the shared evidence requirement pins the reference format (a `1.` numbered list, cited `[1]` beside the attribution label, in a table in the same cell), with the four attribution labels unchanged.
- **`tools/citation_receipt.py`:** reads `R1`-style reference ids (list lines, table rows, `[R1]`, `R4-R6` ranges, `refs 3, 5`) and Ref / Refs column cells in addition to `[1]` markers, and reports unresolved references (a cited id with no reference entry) and rows that carry a reference column but no source label. Result files already written in those shapes read correctly. Tests: `tools/test_citation_receipt.py`.
- **`templates/warning_tiers.md`:** drops two links to framework files a guide does not ship.
- **`templates/dependencies.md`, `stitch_and_zipper.md`:** a non-zero `Inconsistencies surfaced` count whose rows were all resolved in step 5b is written `N (resolved in 5b)`.

**Receipt check on four earlier P2 research results.** Before: 395 labelled facts, 1 traceable. After (facts / traceable / reference-column rows / unresolved references): 52 / 50 / 104 / 0; 85 / 84 / 36 / 0; 44 / 43 / 72 / 0; 214 / 214 / 22 / 0.

**Existing corpus impact.** None required. Results already in an `R1` or table-column format need no rewrite; new briefs ask for the `[N]` form.

### Confidence and source counting: one source per site, a corpus form for the single-source flag (v115, 2026-10-20)

- **`ingestion.md` step 5:** a source count is distinct publications, not reference numbers. Every page of one wiki or site is ONE source, and the same page cited by two research phases is one source; a claim whose references all resolve to one site is single-source. A claim's confidence and count are those of its weakest detail: split a claim when a second source backs only part of it. The research result's corroboration label now travels onto the claim's `_source:` line.
- **`templates/claim_format.md`:** new "Corroboration label" section defines the corpus form of `[Single source -- verify · class:<class>]` and `[Confirmed: N sources, M languages]` (after the closing underscore of the `_source:` line; a table's label sits on its table tag and carries the lowest count). The `capture` vocabulary gains `derived` (the guide reasoned the claim out itself, nothing fetched), and a screenshot the player supplies is `manual_paste`. `achievement-hidden` accepts `unknown` (no source shows the flag), which readers treat as `yes`. The same value is added to `templates/achievements.md` (`hidden:`) and `docs/corpus-format.md`.
- **`setup_wizard.md`:** research briefs use only the four attribution labels (no invented ones such as `Corroborated`), use `Confirmed` for any fact with two or more sources even below the five-source target, and count N by publication. The achievement fetch records the hidden flag as `unknown` when the page does not show it.
- **`ingestion.md` step 8:** the live achievement recount takes names from the fetched page only; a page that shows part of the list gives a partial recount (`recount: partial -- N of M names seen`), never completed by hand.
- **`tools/citation_receipt.py`:** also counts facts labelled `[Corroborated: ...]`, so earlier research results read correctly. Test: `tools/test_citation_receipt.py`.

**Reader changes (same framework version).** `achievement-hidden: unknown` is gated exactly like `yes` (`corpus_compatibility.md`, `persona_universal.md`, `SKILL.md` routing table). `corpus_compatibility.md` lists `derived` among the capture values.

**Existing corpus impact.** None required. A guide whose tags count references rather than sites (for example several pages of one wiki counted as several sources) is over-confident: doctor should recount those tags by publication. A guide with no corroboration label on its claims is unaffected until its next ingestion pass.

### Spoiler safety: table tags, row tiers, write-time cross-ref rule, tier sweep (v114, 2026-10-19)

- **`templates/claim_format.md`:** new shapes for tables. One `_source:` line directly under a table is the **table tag** and covers every row; an optional `tier` column (values `none | progression | late-game | story | dlc:<name>`) sets a tier per row and overrides the table tag for that row. Reach rule: a `_source:` line covers the claim, paragraph or table immediately ABOVE it, never anything below, and sits at the start of its own line.
- **`stitch_and_zipper.md`, `templates/dependencies.md`:** a cross-ref line may name only content at or below the tier of the block it sits in; otherwise it is a bare `see dependencies.md DEP-NNN` pointer. The edge, PoNR and sequencing tables gain a `tier` column.
- **`ingestion.md` step 5:** "Tag each new claim" (was "each new section") and points at the claim shapes: one `_source:` line per claim, not one shared line per section.
- **`templates/localization.md`:** each ask-the-player prompt carries a tier; a prompt naming a later zone sits at that zone's tier.
- **`doctor.md`:** the reader reads the guide CHECKPOINT at every start, so changelog text there names nothing above tier 0 (the line saying the persona does not read it is corrected). When files disagree on a name's tier the strictest tagged tier wins unless a source dates the content earlier. Tier repairs and the integrity step end with the new tier sweep.
- **`tools/integrity_validator.py`:** reports, under `source`, a non-scaffold content file that mentions claim metadata but parses no claim, and a `_source:` that is not at the start of its own line. In a tagged table with a `tier` column, a value outside the spoiler vocabulary is a `tier` violation (purely numeric values are left alone).
- **New `tools/tier_sweep.py`** (Python 3 standard library, report-only): lists every name that appears in content tagged above tier 0 and also appears at a lower tier or untagged, with the places. Fixtures and tests run in `tools/test_integrity_validator.py`.

**Reader changes (same framework version).** `persona_universal.md`: a table with a `tier` column is filtered row by row, so a row above either dial is left out while the table's other rows stay visible.

**Existing corpus impact.** None required; guides that already use one `_source:` line per claim keep passing. Doctor will now report claims written as a shared per-section line or trailing a claim as unreadable, and names found at more than one tier. Dependency tables written before this version have no `tier` column; add it at the next stitch.

### Reader safeguard reads each transcript line as a record (v113, 2026-10-17)

- **`templates/reader_gate/`:** the gate parses every transcript line instead of searching it for a `SKILL.md` path next to any tool call. Only a recorded tool call loads the skill: a `Skill` call naming `hintforge` or `hintforge-reader`, a `Read` of a hintforge `SKILL.md`, or a Codex shell call whose command reads that file. The AI's own text naming the path, and a shell call that only echoes it, no longer open the gate. `self_test.ps1` has ten checks (new: the AI-text and echo cases stay blocked; a Codex shell read is allowed); `README.md` and `_build_for_your_setup.md` list them. Guides that already installed the gate keep the older copy until it is rebuilt.

**Reader changes (same framework version).** A map opened outside the artifact launcher says its marks stay in that browser and must be ticked again inside the launcher. A map view fitted to the items shows the whole picture when no item has a position yet, instead of stopping the build.

**Existing corpus impact.** None required. No format bump.

### Reader safeguard needs a real skill load; collectible map fixes (v112, 2026-10-17)

- **`templates/reader_gate/`:** the gate no longer counts a hintforge `SKILL.md` path that appears anywhere in the transcript. The path counts only on a line that records a tool call (a read or shell command), so a player's message asking for the skill no longer opens the gate. `self_test.ps1` has seven checks (new: a player message naming `SKILL.md` stays blocked; a recorded read of it is allowed); `README.md` and `_build_for_your_setup.md` list them. Guides that already installed the gate keep the older copy until it is rebuilt.

**Reader changes (same framework version).** The launcher's save helper needs a per-run token on every request and accepts only a JSON true or false for a mark; it now exits when the launcher window closes. The map page keeps confirmed marks in browser storage. A pickup mark no longer tells the reader to commit. Map positions may be missing in either coordinate mode.

**Existing corpus impact.** None required. No format bump.

### Live collectible map documented in the corpus format (v111, 2026-10-17)

- **`docs/corpus-format.md` section 5** describes the opt-in live collectible map for open-world guides with a per-item location list: `extract_tools/collectible_catalog.json`, `item_status.json` (the only file the reader and the save helper write), `collectible_map.json`, and an `artifacts/artifacts.json` entry with `"writes_state"`. A third-party base picture stays out of a public guide's git unless its owner cleared publishing it.

**Reader changes (same framework version).** New `tools/collectible-map/` (page builder, item codes, interaction test, schema) and a save helper started by the artifact launcher; a reported pickup is marked with a one-line reply.

**Existing corpus impact.** None required. No format bump; a guide opts in by adding the files above.

### Setup offers a reader safeguard built for the player's setup (v110, 2026-10-17)

- **New setup Step 6.6, "Reader safeguard"** (default yes; `reader_gate =` in `setup_answers.txt`, resolves to skip under benchmark auto-confirm). On yes, Step 9 sub-step 6b installs a PreToolUse hook in the guide folder that blocks the first read of a guide file until a hintforge skill has loaded, once per session, failing open on any error. The Step 10 handoff table lists its files.
- **New `templates/reader_gate/`:** the reference Windows PowerShell gate, Claude Code and Codex registrations, `self_test.ps1` (five checks; a guide never ships a gate that failed it), a README with the contract, and `_build_for_your_setup.md`, an agent prompt that builds the gate for the player's runtime and shell (Claude Code, Codex; anything else records `unsupported`).
- **The deny message closes the "not a hintforge task" escape:** re-issuing is allowed only when the Skill tool reports no hintforge skill installed; deciding a task is not a hintforge task is not a reason to skip.
- **Existing guides:** ask the builder to "add the reader safeguard" to run only the Step 6.6 build in that folder. `instantiation.md`, the README and the Claude Code install doc mention it.

**Existing corpus impact.** None required. No format bump. The safeguard is optional and lives in `.claude/` / `.codex/`, outside the corpus files.

### Reader saves web findings with a read-back; game-window screenshots (v109, 2026-10-17)

- **`templates/checkpoint.md` gains a `game_window_process:` line** under Player, left blank at setup. The reader's new Windows screenshot tool fills it with the game's program name on the player's first screenshot request.
- **`distribution.md` "Screenshot-by-command"** now records the shipped Windows design: the game window is chosen by program name rather than focus, the capture runs through a one-time desktop-session task with a hidden console, and there is no fallback to the whole desktop. `templates/optional_modules.md` and the README roadmap move Windows screenshots from planned to shipped.

**Reader changes (same framework version).** Saving a source-supported web finding is required: after the chat answer the reader writes it, reads the file back, and records any save it cannot complete as an `Unsaved finding:` in `CHECKPOINT.md` (new `persistence.md`). New Windows-only `tools/screenshot/` (capture and markup), used only when the player asks.

**Existing corpus impact.** None required. No format bump. Existing guides gain the `game_window_process:` line when the reader first fills it.

### Doctor runs a deterministic integrity check (v108, 2026-10-17)

- **New tool `tools/integrity_validator.py`** (Python 3 standard library, report-only, no network). Three checks: every claim has a non-empty `source`; every claim carries both `enemy-tier` and `puzzle-tier`, its own or from an accepted section-tag, table-citation or entry-block container shape; every claim-bearing file has a lifecycle `status` (`scaffold | research-integrated | live-observed | reconciled`). `status: scaffold` files are skipped for the first two. `--only` limits a run to named files; `--json` writes the full result; `--reject-shape` stops excusing a shape; `--exit-code` exits 1 on any violation. Tests: `python tools/test_integrity_validator.py` (27 cases on synthetic fixtures).
- **`doctor.md` step 6b.** After Branch B or C wrote claims, the doctor runs the validator on the files it edited, reports the violations in the recap and routes them (missing source to Branch C, missing tier to the ingestion classifier, bad status to an in-place fix). It never blocks; without Python it skips and says so.

**Existing corpus impact.** None required. No format bump. The check only reports; the files a doctor run edits may show older gaps the run did not cause.

### Local browser rung, doctor refresh dates and a session-close ref line (v107, 2026-10-17)

- **Fandom ladder gains a local browser rung.** In `ingestion.md` "Blocked-source recovery", a new rung 3 (after the two `api.php` rungs, before BreezeWiki) uses a local anti-detect browser fetch tool when the runtime offers one, and keeps the text only on an `ok` verdict. Cloud runtimes skip it. The later rungs are renumbered 4-7. A direct `web_fetch` on Fandom is still not a rung.
- **New `capture-method` value `browser_fetch`** for claims that came through that rung, added to every value list (`templates/claim_format.md`, `ingestion.md`, `docs/corpus-format.md`, and the reader's compatibility note). Additive vocabulary, no format bump.
- **Doctor points at the browser rung.** Branch C's fetch row names the Fandom ladder, so a doctor run tries the free local browser step before any paid scraping service.
- **Doctor sets refresh dates.** Branch C has a new step 4: every corpus file a doctor run edits gets today's `last_reconciled:`, the same rule ingestion step 4 already had. "Log each repair" becomes step 5.
- **Session-close ref line.** Builder `SKILL.md` gains "Session-close ref line": when the guide folder is under git, a build, ingestion, doctor or stitch session ends with one `HF-CLOSE-REF {...}` line giving the branch, the commit and a count of uncommitted files (never file names). A folder without git emits nothing; the line never commits, stashes or switches branches.
- **Docs.** The README no longer says the reader warns about corpus version at session start; the doctor compares versions. The game-content issue link points at the org's repository list instead of a single guide's tracker.

**Reader changes (same framework version).** On close, a reader session in a git-backed guide ends with the same `HF-CLOSE-REF` line. The compatibility note lists `mediawiki_parse` and `browser_fetch`. README and issue-template fixes match the builder's.

**Existing corpus impact.** None required. No `corpus-core-version` bump. Files a doctor run edits from now on get a current `last_reconciled:`; older files are not re-stamped.

### Research-brief sub-agent limit is a changeable default (v106, 2026-10-16)

- The execution-discipline block in every P1/P2/P3 brief (`setup_wizard.md` Step 8) keeps 4 as the number of sub-agents running at once, but now states it as a default rather than a hard rule. A person can raise or lower it for their own machine; the wizard writes their number into the brief in place of 4. The topic ledger, the end condition and the no-teams rule are unchanged. This restates the fixed ceiling described in the v97 entry below.

**Reader changes (same framework version).** The reader's answer-first rule now says, at the top of its turn order, that only chat counts as an answer: a question answered in thinking, a tool result, a file, an artifact or a save notice is still unanswered. Previously that test sat only inside the queued-question recovery rule, so it did not cover questions asked at the start of a turn.

**Existing corpus impact.** None. No format bump; existing briefs and guides need no change.

### Explicit research completion check and archive-resolution fixtures (v104, 2026-10-13)

- The research brief's numbered self-check now explicitly accounts for companion-tool dispositions, location totals/counts/gaps and readable class (d), including honest empty results and phase-scoped P2/P3 propagation.
- Save-watcher Pattern 4 explicitly records the archive-to-blueprint-to-localization-to-display chain and four success/failure fixtures. Catalog/locale/version evidence and unresolved identifiers remain visible; no generic decoder is introduced.

**Existing corpus impact.** No format bump or automatic migration. New research and save-watcher implementations use the explicit checks; existing guide content and live save mappings are not re-certified.


### Traceable research, direct-repair classification and separate relationship audits (v103, 2026-10-13)

- Research briefs request exact numbered page references per fact, readable location inventories, companion-tool discovery and explicit unread-source metadata. Ingestion records a read-only citation receipt, preserves source applicability and supports a bounded directed location pull with normal claim gates.
- Doctor stages every new or meaning-changing claim for the existing spoiler classifier before writing, including single-claim repairs, and records the invocation and returned counts. Re-read CHECKPOINT before edits to preserve concurrent work.
- Stitch requires corroborated taxonomy edges and a separate row/audit for each independently testable relationship. `Related DEP(s)` is optional; existing six-column tables remain valid. Evidence-backed name collisions route to targeted repair; a completed zero-edge initial audit is valid.
- Builder references resolve from the full framework root in both flat and nested installs. Existing-guide player questions route to the reader; the wizard's gameplay fallback offers research, waits for acceptance, answers, then persists.

**Existing corpus impact.** No format bump or automatic repair. The next ingestion/doctor pass can add `limitations.md`'s Companion tools section when evidence exists. New optional relationship links do not force table migration. The next scoped/full audit follows the revised checks; prior coverage and tag claims are not retroactively verified.


### Setup checks the installed game's own files (v102, 2026-10-06)

- **New wizard Step 2.5, between Step 2 and Step 3.** On a PC, setup asks whether the game is installed on this machine and, if so, spends at most 10 read-only tool calls classifying its files: `plaintext-rich`, `structured-extractable`, `packed`, `opaque` or `not-probed`, plus a one-to-three-line inventory of what the readable files list. Nothing is unpacked, extracted or cached; consoles skip the step silently. The result is shown at the time and saved into `research_briefs/stage0_priors.md`.
- **Step 2.5 now owns the install folder.** `[GAME_INSTALL_DIR]` is captured there and reused by Step 3, which no longer asks for it a second time. `setup_answers.txt` gains a `file_probe` key (yes / skip, blank to be asked) and moves `game_install_dir` under the new step.
- **Research uses what the check found.** When the files are readable, Stage 0 grounds its content inventory in them, the P1 brief gains a local-file sourcing note, and a source-language plus English localization pair counts toward the non-English source floor as a `datamining`-class source. The step states plainly that shipped files prove what the game defines, never what any save currently holds.

**Existing corpus impact.** None. No `corpus-core-version` bump; existing guides are not re-checked.

### Deep research runs in two tools; blocked pages go back to the author (v101, 2026-10-06)

- **No single deep-research tool is the default any more.** The setup wizard (Step 8 and the Step 10 handoff), the new-user text, `setup_answers.txt` and the README ask the author to run each research brief in at least two deep-research tools, name several as examples without ranking them, and say why: one tool's result can come back thin or partly invented, and only a second result exposes it. Each result is saved under its own filename.
- **Ingestion compares several results for one phase** (`ingestion.md` step 2). Agreement between results counts as corroboration, a fact only one result carries keeps that result's attribution, disagreements are checked or kept as contradicted, and a result that looks unreliable is named in the recap.
- **Blocked pages are handed back to the author** (`ingestion.md` step 12, after any phase). When a page could not be fetched, ingestion writes a checklist to `research_inbox/manual/pages_to_save.md` and offers, in one message, two ways to get them: save the pages by hand (print to PDF, save page as, a tool the author already has, or one recommended Markdown clipper extension that needs no other app), or let the agent drive the browser, with a plain warning that this needs the author's permission and costs far more usage. In-house research modes show the same message at the end of setup. Hand-saved pages are ingested from the new on-demand `research_inbox/manual/` folder (`ingestion.md` step 1; `templates/folder_structure.md`).

**Existing corpus impact.** No `corpus-core-version` bump. `research_inbox/manual/` is created only when needed. Results already ingested are unaffected; a second result for an already-ingested phase can be dropped into its phase folder and ingested like any other.

### Achievement completeness uses mechanical key comparisons (v99, 2026-09-30)

Ingestion compares actual achievement entries against the retained source roster by platform id or name, checks duplicates separately, and saves the executed check plus missing/extra/duplicate output in a spoiler-tagged receipt. Achievement overlays must resolve individually to aggregation entries. Inspection and aggregate counts cannot certify completeness.

**Existing corpus impact.** No format bump or automatic repair. The next ingestion pass applies the check; existing achievement coverage claims remain unchanged until checked against a source roster.

### Research briefs bound their own execution; capability flags carry the stat that moderates them (v97, 2026-09-22)

**Builder changes.**

- **Every P1/P2/P3 brief now carries an execution-discipline block** straight after the output-filename directive (`setup_wizard.md` Step 8). When the research runs somewhere that can spawn sub-agents, at most 4 run at once; there are no teams, peers or relays; every topic is tracked in a written ledger so nothing is dispatched twice or counted twice. The run writes its result file with a `## Not covered` list instead of waiting on a report that never arrives, and it never asks the person who supplied the brief to stop it. Research scope is unchanged. Step 8's brief gate now confirms all three opening blocks are present in each written brief.
- **A capability flag is recorded with the stat that moderates it** (`ingestion.md` step 4). When a record carries a yes/no capability flag and the game has a separate stat that decides whether using it is wise, both go in the same record under distinct keys (never `confidence`, which is source confidence). If the moderating stat is unknown the flag is marked `eligibility-only`, and any artifact filter, ranking or reader answer built on it presents it as permission, not advice. `templates/claim_format.md` and `templates/entity_summary.md` point to the rule.
- README and the new-user text now name the brief file correctly (`research_briefs/p1.txt`).

**Reader changes (same framework version).** The spoiler gate in `persona_universal.md` gains its second half next to default-deny: gated-class content is delivered only when a content match AND a player-originated signal (a question naming the entity, a stated "I already know", or a spoiler dial that covers the tier) are both present, and the gate now names every surface the reader can read (corpus, raw save, web, pasted screenshots); a surface it was never taught counts as a leak path. The artifact launcher docs now tell Linux and macOS users to open `index.html` directly; `launch.ps1` is Windows-only.

**Existing corpus impact.** No `corpus-core-version` bump. Briefs already written can be regenerated or have the block pasted in by hand. Existing capability flags are unaffected until a doctor or ingestion pass touches them.

### Doctor states which branch it is writing to, and scopes its recap to match (v96, 2026-09-17)

**Builder changes.**

- **New pre-flight step: resolve the branch before writing.** A guide folder can be open on a side branch or in a secondary checkout (a worktree, a second clone). Writes there are real and push cleanly, and they stay invisible to the next session, to the published guide, and to any tooling that reads the default branch, until someone merges them. Doctor now resolves the current branch and whether the folder is a secondary checkout, and names a non-default branch in its first message.
- **Step 7 recap is scoped to where the work landed.** "Fixed", "updated" and "pushed" are claims about the guide, not about the working copy. From a non-default branch the recap must say so and name the merge as the outstanding step; the repair is real, and the guide does not have it yet.

**Existing corpus impact.** None. This changes doctor's own reporting behavior; no corpus file, template or format version is affected.

### Guide-to-framework links use the public repository URL (v95, 2026-09-17)

**Builder changes.**

- **The breadcrumb from a guide back to the framework is now a public repository URL, not a path relative to a sibling checkout.** A relative path resolves only on a machine that already has the framework checked out next to the guide, so it was dead for anyone who cloned a guide on its own. `templates/dependencies.md` and `templates/checkpoint.md` now emit `https://github.com/hintforge/builder/...`, matching `templates/claude_md.md`, which already used that form. The literal-path-discipline notes in `instantiation.md` and `setup_wizard.md`, and the wizard's absolute-path scanner guidance, name the URL form as the correct one. **The ban on absolute local paths is unchanged** and its post-write scan still blocks the setup handoff: the rule exists so that nothing about the maintainer's own machine appears in a published guide, and a repository URL carries none of it.

**Existing corpus impact.** No `corpus-core-version` bump and no change to corpus structure. Guides built before this version carry the relative breadcrumb in `dependencies.md`; that link will not resolve for anyone who clones the guide without the framework beside it. Swap it for the repository URL of the same file at your convenience -- a doctor pass can do it, and nothing else depends on the form.

### Achievement completeness is verified against the live platform list (v93, 2026-09-07)

**Builder changes.**

- **Fresh platform recount before any coverage claim.** `ingestion.md` step 8's `achievements.md` aggregation now requires, at end of phase, a re-fetch of the platform's live achievement list and a name-set comparison against the corpus: every corpus entry must match a live name, every live name must be present, and the totals must agree. Any mismatch is a hard stop (remove what the platform does not have, add what is missing as `deferred`), and the header records the fetch date and live count. When the live list cannot be fetched, the coverage line says `unverified against live platform list` instead of claiming resolution. The Stage 0 stub file and the id-set self-check are both products of the same run, so checking only against them could certify entries that do not exist on the platform.

**Existing corpus impact.** No format-version change. Maintainers should re-verify each existing `achievements.md` against the platform's live list once (a doctor pass can do this); a corpus whose header total disagrees with the live count has entries to remove or add.

### Save-watcher discoverability, mixed-tag authoring discipline, and step-7 corpus audit (v92, 2026-09-05)

**Builder changes.**

- **Optional-module naming canon.** A player-phrased request to stand up a module ("build me a save-state tracker", "add a save watcher", "set up voice-in / voice-out") now routes through the optional-module catalog and takes the module's canonical artifact name -- `save_watcher.<ext>`, `ptt.<ext>`, `tts_hook.<ext>` -- regardless of the phrasing, output to the canonical folder; override only on an explicit user decision. A new `## Naming canon` section in `templates/optional_modules.md` locks the stems; `templates/folder_structure.md` notes that other implementation languages keep the `save_watcher` stem and change only the extension; the builder `SKILL.md` activation list routes these requests through the catalog instead of a freelanced parallel build.
- **Mixed mechanic + lore claims must be split.** `templates/claim_format.md` gains a "Mixed mechanic + lore content -- split, don't bundle" rule: a fact that carries both a mechanic (`mainline`) and a lore wrapper (`lore`) is written as two adjacent claims with their own `category` tags, not one bundled `mainline` claim that leaks the lore at tier 0. Author gate descriptions terse; push character / event / lore to opt-in claims -- the conservative default even where community walkthroughs describe the beat openly. `ingestion.md` step 5 carries the matching authoring note.
- **Step 7 audits the whole corpus; step 8 is not a proxy for it.** `ingestion.md` step 7 now requires, for every supersession this phase asserts, a Grep for the affected identifier across ALL claim-bearing files (not just files edited this pass) plus a **supersession ledger** (identifier, files grepped, stale matches, disposition) before recap. Step 8 gains an explicit caveat: a file's `research-integrated` status answers "was this file integrated?", not "did this phase's supersessions reach it?" -- a clean step-8 sweep is never evidence that step 7 ran on an untouched file.

**Existing corpus impact.** No format-version change and no migration required. Authoring / procedure discipline plus a template naming canon.

### Reader sourcing, gap, and first-session discipline; the reader may modify the corpus freely (v91, 2026-09-05)

**Reader changes.**

- **Availability is never claimed.** Build / pick / option advice is now delivered as a generic ranked reference with its gating stated (tier, prerequisite, class, unlock), mapped to "whatever is on your screen" -- the reader may no longer state that a specific option is available to you right now, because it cannot see your screen or save unless it read one this turn.
- **No lean dressed as an answer.** When the guide and a web check are both inconclusive, the reader says so plainly and up front, or hands you the test to run, rather than delivering a low-confidence guess styled as a conclusion.
- **Documented direction is not your decision.** The reader will not call a build or path "yours" unless you said so, and will not write a player-decision (a chosen pick, a hire, a taken choice) into the corpus from its own recommendation -- only from what you reported or an artifact it read.
- **Gaps get the web-offer before any request for input.** A "share a screenshot / tell me your options" request never replaces the mandatory web-search offer on an admitted gap; the offer comes first (or alongside), never as the substitute.
- **First-session orientation.** On a guide's first-ever session the reader confirms your dials, position, and persona in one turn before answering cold; when unsure of your position it asks rather than naming a not-yet-reached landmark to disambiguate. Returning sessions are unaffected.
- **Gate names default to landmarks, not lore.** When naming a gate to work out where you are, the reader uses the observable landmark / mechanic name over the character / story name whenever both point at the same thing.
- **The reader owns the corpus.** The reader may now freely add, correct, restructure, and scaffold corpus content within the format contract -- not only append under new headings -- keeping correct tags and conservative spoiler gating; a maintainer's later `doctor` / ingestion pass re-verifies. It still does not change the `corpus-core-version`, run a full ingestion / stitch pass, or stand up a new corpus from nothing.

**Builder changes.**

- `templates/save_watcher/README.md`: the "spoiler-safe" guarantee is now scoped explicitly to the curated summary. A raw-field / full-dump mode is outside the guarantee -- raw save fields are untagged and inherit the reader's default-deny discipline for both spoilers and data-semantics.

**Existing corpus impact.** No format-version change and no migration required. Reader behavior only, plus a template-README clarification.

### Player-authored session-goal closeout (v90, 2026-09-04)

**Reader changes.**

- At the session close the reader now asks one question -- what did you want to pick up next, and what does it belong with -- and records the player's own words in the corpus `CHECKPOINT.md` under a new `## Session intent` heading, newest line first, three lines at most. If the player has nothing, nothing is written; the question is never re-asked mid-session.
- The reader may not author or infer a session goal, and may no longer append "to do next" / "next steps" sections to per-entity files, character or build cards, or published artifacts. Those unsolicited additions were the behaviour this replaces.
- On a resume opener ("where was I", "pick up where I left off", "boot up the game") the newest session-intent line leads the answer, ahead of the position recap. Other openers are unaffected.

**Builder changes.**

- `templates/checkpoint.md` gains the `## Session intent` section, placed after `## Open threads`.

**Existing corpus impact.** No format-version change and no migration required. A corpus without the heading is fine: the reader adds it after `## Open threads` the first time a player answers the closeout question.

### Cross-reference lint corrected after a real-corpus trial (v86, 2026-08-22)

**Builder changes.**

- The v85 dangling-file-reference check resolved every pointer from the corpus root, which reports a pointer written inside a topic folder to its own sibling -- the ordinary way those are written -- as missing. It now resolves against the referencing file's own directory first and the corpus root second, and it skips the research inbox and archive folders, whose files are raw inputs carrying references from outside sources rather than corpus claims.
- The v85 declared-edge-endpoint check matched any `(a, b)` parenthetical, so descriptive prose read as an edge declaration. It now matches only a marked-up edge pair as a node file actually writes one, and compares ids on word boundaries. Across every corpus available for the trial this took the check from a false positive in three of four down to none, while still catching the one genuinely broken edge.

**Existing corpus impact.** None beyond v85's. Anyone who ran a stitch pass on v85 should re-run 3c: the findings it produced were dominated by these two false-positive classes.

### Stitch gains cross-reference and row-placement lints (v85, 2026-08-22)

**Builder changes.**

- `stitch_and_zipper.md` Phase B step 3b extends the dependencies-table lint with a **row-locality check**. A row can carry the correct cell count and still sit outside its table -- appended after a closing HTML comment or a blank line rather than inserted into the body. An empty table (header plus separator, no data rows) reads as closed, so an edit lands after the section. Column counting cannot see this, because the schema is right and only the placement is wrong.
- New Phase B step 3c, a **corpus cross-reference lint**, covers two reference classes the per-edge audit never reads because they live outside `dependencies.md`: prose pointers naming a corpus file that was never written, and edges declared in a node file whose endpoint appears in neither the architecture's node list nor its edge table. Both mean the corpus points at something that does not exist, and both had been surviving repeated passes silently -- a build could pass a full zipper survey and a full stitch pass, be declared finished, and still route a player toward an id with nothing behind it. Findings are reported with file:line and never auto-fixed: a dangling reference is either a missing file or a stale pointer, and stitch cannot tell which.

**Existing corpus impact.** No format change, and no migration required. The next stitch pass over an existing corpus will surface references and rows these lints did not previously check, so expect findings on corpora built before this version; each is either content work (write the missing file) or a doctor branch C repair (fix the stale pointer). The endpoint check reports a target only when the id it was declared from is one the architecture already knows, which keeps ordinary parenthetical prose from reading as an edge declaration.

### Per-folder `AGENTS.md` reach corrected for OpenClaw-native (v84, 2026-08-22)

**Builder changes.**

- The optional-shim templates, format contract, setup wizard, and manual instantiation path now state the actual host boundary: Codex auto-loads a guide-folder `AGENTS.md`; OpenClaw gets that same backstop only when it runs through the Codex backend. OpenClaw-native reads bootstrap files from its configured workspace rather than discovering a guide-folder copy, so it still relies on skill activation. The shims remain optional thin pointers and the corpus format does not change.

**Existing corpus impact.** None. Existing `AGENTS.md` files remain valid pointers. New or migrated corpora no longer promise native OpenClaw behavior that the host does not provide.

### Save-watcher module: a test for "is this really encrypted?" before writing off save parsing (v79, 2026-08-18)

**Builder changes.**

- `templates/save_watcher/README.md` Pattern 3 ("encrypted / proprietary binary") now opens with four checks that must run before a save format is classified that way. The trigger: a guide had written off its save as encrypted on the evidence "no readable strings in the first 16 KB and no zlib/gzip/PK magic" -- which distinguishes *not plaintext* from *plaintext* and nothing else. The format turned out to be plain XML under a fixed XOR keystream, readable in a single session, and the guide had permanently given up chapter, day, location and loadout reporting on the strength of an unsound test. The checks (clean UTF-8 decode of the whole file; XOR two saves and look for an all-sub-0x80 result; look for byte-identical runs across saves, which rule out per-save key material; autocorrelate the high bit to recover a key period) separate obfuscation from encryption in minutes.

**Existing corpus impact.** Corpora whose save-watcher was set to file-freshness-only because the save "looked encrypted" are worth re-checking against these four tests -- obfuscation is far more common than encryption in single-player titles, and a pass turns a freshness-only watcher into a state-reporting one.

### PTT daemon launcher picks the interpreter that has the packages (v78, 2026-08-18)

**Builder changes.**

- `templates/ptt/windows/start_ptt.bat` launched the daemon with a bare `pythonw`, taking whatever Python sat first on PATH. On a machine with more than one Python install -- common, since the Windows Store, python.org, and the `py` launcher's default can all differ -- that is frequently *not* the interpreter the packages were installed into. The daemon then exits immediately with `ModuleNotFoundError`, and because it is launched windowless there is no visible error at all: the hotkey is registered, `/ptt status` reports `daemon: not running`, and nothing ever becomes ready. Resolution order is now `%PYTHONW%` (explicit override) -> `pyw -3` (the py launcher's registered default) -> `pythonw` on PATH, with the diagnosis steps in a comment block at the point of failure.
- The module README documents the same failure mode and its two diagnostic commands (`python ptt_daemon.py` in a console for the traceback, `py -0p` to list interpreters).

**Existing corpus impact.** Corpora with the PTT module installed should re-instantiate `ptt/start_ptt.bat` from the template if PTT starts but never reaches ready.

### `/tts` command repaired; TTS control script renamed; PTT no longer moves the cursor (v77, 2026-08-18)

**Builder changes.**

- **`/tts` was dead on arrival in every corpus instantiated since the v73 rename.** `commands/tts.md` invokes `.claude/tts_control.ps1`, but the module shipped its control script as `voice_control.ps1` -- the v73 `/voice` -> `/tts` rename updated the command file and every doc reference and never renamed the script itself. The script is now `tts_control.ps1`, matching the command. The module README's file map, which had listed the wrong script (`toggle_tts.ps1`, which takes no arguments and would fail on the `-Action` the command passes) and omitted the real one, now documents `tts_control.ps1` and its `start|stop|toggle|status` verbs, with an explicit note that the filename must match the path inside `commands/tts.md`.
- **`toggle_tts.ps1` removed.** It was a toggle-only predecessor fully superseded by `tts_control.ps1` (same flag file, plus the other three verbs and in-progress-speech silencing), and nothing referenced it except the incorrect README row. The non-Windows porting guide now targets `tts_control` as well.
- **`templates/ptt/windows/ptt.ahk` no longer moves the mouse cursor to force input focus.** The click-to-focus step (`SetCursorPos` + `Click` at ~92% of window height) flings the cursor across screens on a multi-monitor setup with a fullscreen game -- the module's primary use case -- and testing showed window activation alone lands input focus reliably on current desktop-app builds, including the fullscreen-game case the click was added for. The paste/refocus timings from the validated configuration ship with it. The file documents the escalation path (UIA `SetValue` against the accessible element) so the removed approach is not re-added reflexively.

**Existing corpus impact.** Corpora with the **TTS module** installed must rename `.claude/voice_control.ps1` to `.claude/tts_control.ps1` (or re-instantiate from the template) -- until then `/tts` reports that the script does not exist. Any `.claude/toggle_tts.ps1` left over is unused and can be deleted. Corpora with the **PTT module** installed should re-instantiate `ptt/ptt.ahk` from the template if their copy still contains the `SetCursorPos` block.

### TTS module repaired (dash filter, voice lookup, session guard); toggle renamed `/tts`; native-voice guidance (v73-v74, 2026-08-18)

**Builder changes.**

- `templates/tts/windows/tts_hook.ps1` -- three behavioral fixes:
  - The em/en-dash-to-comma filter is now functional. Prior variants either matched plain hyphens only or relied on encodings/escapes that Windows PowerShell 5.1 cannot process; the filter now uses .NET-regex `\uXXXX` escapes, which keep the script pure ASCII and behave identically under PowerShell 5.1 and 7. The script's ASCII-only + 5.1-compatibility constraint is documented in the module README's "Known sharp edges".
  - The persona-extraction regex now matches multi-word persona names (`[^*]+` instead of a single-word match), so personas like a first-plus-last-name pair resolve their mapped voice instead of silently falling back to the default (v74).
  - Voice selection now reads `<game>/tts_voices.txt` (`PersonaName = VoiceID[,RatePercent]`) as the README always documented, instead of a hardcoded two-persona branch. Unmatched personas fall back to `en-US-AvaNeural`.
  - New transcript-project guard: the hook now also requires the session's own project folder (from the transcript path) to be an allowlisted game folder, so a session opened elsewhere that merely `cd`s into a game folder no longer speaks.
- The TTS toggle slash command is renamed **`/voice` → `/tts`** (`commands/voice.md` → `commands/tts.md`) because Claude Code now ships a built-in `/voice` command (native voice dictation) that collides with the old name. All module docs and scripts updated; the reader's TTS constraint block references `/tts`.
- PTT and TTS docs now point users at Claude's native voice features first: Claude Code's built-in `/voice` dictation (free speech-to-text input) and Claude Desktop/claude.ai voice mode (two-way). The modules' remaining niches -- speaking while the game window is focused, local-only transcription, and spoken output inside Claude Code -- are stated explicitly (`templates/ptt/README.md`, `templates/optional_modules.md`).
- `setup_wizard.md`: the Step 9 completion check gains a **Stage 0 artifact gate** -- when Stage 0 ran, `research_briefs/stage0_priors.md` (and `achievement_stubs.md` when the game has achievements) must exist on disk before the closing handoff prints, same read-by-known-name discipline as the brief gate. The P1 brief must cite `achievement_stubs.md`, never `achievements.md`, as the achievement-coverage target.
- `setup_wizard.md` handoff copy corrected: Claude Research is available on **every paid Claude plan (Pro, Max, Team, Enterprise)** and is now listed alongside Gemini/ChatGPT/Perplexity at every handoff-target site. Optional-module prompts no longer assert usage frequencies ("most users skip"); they state recommendations with their actual cost rationale, and message-count figures are labeled as estimates.

**Existing corpus impact.** Corpora with the TTS module installed should re-instantiate `tts_hook.ps1` from the updated template (or apply the same three fixes) and rename `.claude/commands/voice.md` to `tts.md` so the toggle stops colliding with Claude Code's built-in `/voice`.

### Corpus manifest template aligned with corpus-core-version 6 (v72, 2026-07-29)

**Builder changes.**

- `templates/architecture.md` now stamps new corpora with `corpus-core-version: 6`, matching the current format contract. The v6 format change had updated the contract and migration instructions but left the scaffold template at version 5.

**Existing corpus impact.** Corpora created with the v6 optional-shim layout but stamped as version 5 should update their architecture manifest to `corpus-core-version: 6`. Genuine v1-v5 corpora should keep their existing stamp until they complete the v5-to-v6 migration documented below.

### Per-game `CLAUDE.md` dissolved from the universal core; optional platform shims; corpus-core-version 6 (v70, 2026-06-24)

**Format change (`corpus-core-version: 5 → 6`).**

- The universal-core file set no longer includes a per-game `CLAUDE.md`. It drops from ten required files to nine: `CHECKPOINT.md`, `controls.md`, `settings.md`, `mechanics.md`, `limitations.md`, `warning_tiers.md`, `persona.md`, `dependencies.md`, `achievements.md`. A corpus is now agent-agnostic on disk -- no required file is named after any one host.
- `CLAUDE.md` (Claude Code) and `AGENTS.md` (Codex CLI; OpenClaw through its Codex backend) become **optional** per-platform auto-load shims: thin pointers that say "this is a Hintforge corpus, load the hintforge-reader skill," with no rules of their own. A corpus is valid with neither, one, or both. OpenClaw-native does not discover a guide-folder `AGENTS.md`.
- The per-game harness facts the old `CLAUDE.md` carried already live in neutral homes and stay there: platform in the `game-version-platform` manifest field, persona default in `persona.md`, spoiler-tier semantics in `warning_tiers.md`, spoiler/hint/cite discipline in the reader skill (`principles.md` / `persona_universal.md`). No new required file is introduced.
- The forge watermark (`<!-- forged with hintforge ... -->`) is removed from the shim template; the guide's own `<!-- vN -- date -->` version stamp stays. The `[HINTFORGE_VERSION]` extraction/fill apparatus in the wizard and the instantiation flow is removed with it.
- `docs/corpus-format.md` §1 reconciled: states nine universal files, names the reader's cheap-detection subset, and is the single authority for the universal-file list.

**Builder changes.**

- `templates/claude_md.md` rewritten as the optional Claude Code shim; new `templates/agents_md.md` is the Codex twin (also used by OpenClaw through its Codex backend). `setup_wizard.md` and `instantiation.md` copy both, fill `[GAME NAME]`/`[PERSONA1]`/`[PERSONA2]` only, and no longer extract a framework-version watermark. The post-write absolute-path scan covers both shims.
- `templates/checkpoint.md`, `templates/folder_structure.md`, and `CONTEXT.md` updated to describe `CLAUDE.md`/`AGENTS.md` as optional shims and the universal core as nine files.

**Existing corpus impact + migration (doctor Branch A, v5 → v6).** A v1-v5 corpus stays fully readable -- the reader keeps `MIN_SUPPORTED_CORE: 1` and still reads a present `CLAUDE.md` as the harness file on those corpora. To bring an existing corpus to v6, run `doctor hintforge` (Branch A) or migrate by hand:

1. Relocate any unique content from the per-game `CLAUDE.md` to its neutral home -- platform → the `game-version-platform` manifest field; persona default → `persona.md`; any game-specific spoiler-tier note → `warning_tiers.md`. Spoiler/hint/cite discipline needs no relocation (it is reader-side).
2. Replace the `CLAUDE.md` body with the optional-shim shape from `templates/claude_md.md` (identity line + "load the hintforge-reader skill" + neutral-home pointers), and strip the forge watermark from line 3.
3. Optionally add an `AGENTS.md` twin from `templates/agents_md.md` so Codex auto-loads the reader pointer too. OpenClaw receives this per-folder backstop only when using its Codex backend; native OpenClaw still relies on skill activation.
4. Bump `corpus-core-version` to 6 in the `## Hintforge manifest` block.

A corpus that skips migration simply stays a readable v5 corpus; nothing breaks.

### Platform-agnostic load-bearing files; version stamp relocated to SKILL.md frontmatter (v68, 2026-06-08)

**Builder changes.**

- `CLAUDE.md` is now a thin platform shim (matches the shape of `AGENTS.md`): identity line, skill location pointer, pointers to neutral homes (`SKILL.md` for all behavioral rules, reader's `principles.md` for universal runtime principles, `docs/corpus-format.md` for the format contract). All behavioral content that was in `CLAUDE.md` -- the setup-wizard routing rule, the "wizard already ran" guard, and the hard-rules block -- has been relocated to the neutral `SKILL.md` where it reaches all bots equally.
- `SKILL.md` frontmatter now carries a `version:` field (`version: 68`). This is the canonical framework version home; the previous HTML comment on `CLAUDE.md` line 2 is retired. Both working-repo copies (`SKILL.md` and `.agents/skills/hintforge/SKILL.md`) are byte-identical.
- `SKILL.md` "Setup flow" section now carries the two routing rules that were only in `CLAUDE.md`: (1) if the guide folder already exists, the wizard has already run -- answer directly; (2) if the folder is empty/missing, read `setup_wizard.md` end-to-end before acting, then run from Step -1.
- Four stale bare references to `principles.md` (a file that lives in the reader skill, not the builder) are repointed to the reader's `principles.md` by full GitHub URL, matching the pattern already correct in `README.md`. Numbered `Principle #N` citations replaced with the rule name. Sites fixed: `os_compatibility.md` (inline prose), `setup_wizard.md` lines 36 and 301, `README.md` lines 207 and 233 and 330. `CLAUDE.md`'s folder-map entry was removed with the thinning.
- `CONTRIBUTING.md` gains a "Platform-agnostic load-bearing files" section so outside contributors inherit the rule.

**Existing corpus impact.** None. No `corpus-core-version` bump and no change to corpus structure. Guides built before this version are unaffected; the relocated rules govern future framework sessions, not corpus content.

### Framework path convention updated to `../../hintforge/builder/`; packaged SKILL.md trigger parity (v66 + v66.1 + v66.2, 2026-06-05)

**Builder changes.**

- The guide→framework breadcrumb convention -- the relative paths written into each guide's `CLAUDE.md` from `templates/claude_md.md` -- now resolves to `../../hintforge/builder/` rather than `../../hintforge/`, reflecting the builder repo living in a `builder/` subdirectory of the framework checkout (alongside the reader at `reader/`). The stale `principles.md` breadcrumb (that file is now reader-side) is repointed to the builder's `CLAUDE.md`, which carries the framework rule set.
- `templates/checkpoint.md`, `instantiation.md`, and `setup_wizard.md` (literal-path-discipline notes, incident reference, and the absolute-path leak-scanner's "correct form" guidance) updated to the `../../hintforge/builder/` convention so the wizard's self-checks stay consistent with what it writes.
- The packaged skill entry point at `.agents/skills/hintforge/SKILL.md` (the copy Codex / OpenClaw / Claude Code install from) was missing the "Hintforge doctor, reddit sweep" activation trigger that the rest of the skill carries; restored so every install path exposes the same triggers.
- `templates/dependencies.md` carried the same breadcrumb in the older single-`../` form (`../hintforge/stitch_and_zipper.md`, stale since guides moved under `Guides/<game>/`); corrected to `../../hintforge/builder/stitch_and_zipper.md` so both guide-facing templates use one convention (v66.1).
- `doctor.md` and `ingestion.md` referenced their own framework files via a stale single-segment `../hintforge/...` path (a leftover from the pre-`Guides/` layout). The operative reads -- `doctor.md` format-bump branch (`docs/corpus-format.md`, `CHANGELOG.md`) and `ingestion.md`'s claim-format read -- are now skill-relative, matching how the rest of the skill references its bundled files; orientation prose in both reworded to state framework files come from the running skill, not a guide-relative path. Two markdown links with stale display text (`ingestion.md`, `setup_wizard.md`) cleaned (v66.2).
- `CHANGELOG.md` now ships with the installed skill (was repo-only). `doctor.md`'s format-bump branch reads it at runtime to find the per-version migration for each `corpus-core-version` step, so it must be present in the deployed skill, not only the source repo (v66.2).
- `CLAUDE.md` line 2 bumped v65→v66→v66.1→v66.2.

**Existing corpus impact.** No `corpus-core-version` bump and no change to corpus structure. Guides built before this version carry the old `../../hintforge/` breadcrumb in their `CLAUDE.md`; if your framework checkout places the builder under `hintforge/builder/`, update those breadcrumb paths to `../../hintforge/builder/...` (the `principles.md` reference becomes `../../hintforge/builder/CLAUDE.md`). Guides built after this version ship the corrected paths.

### Setup wizard: manifest-artifact gate, player-name prose enforcement, deterministic handoff (v65, 2026-06-02)

**Builder changes.**

- `setup_wizard.md` Step 9 gains a **manifest-artifact gate**: after the file writes, setup verifies on disk that the architecture manifest (carrying `corpus-core-version`) exists -- `nav/architecture.md` when nav is created, `architecture_manifest.md` when nav is skipped -- and refuses to print the Step 10 handoff if it is missing, writing it from `templates/architecture.md` instead. Previously the nav-skip fallback manifest could be dropped silently, leaving a corpus with no machine-readable core-version / game-version. A `Manifest:` row is added to the Step 9 confirmation summary so the target is a visible commitment.
- `setup_wizard.md` enforces the existing no-substitution rule for the player name in corpus prose. A new "Literal-prose discipline" note states the name is written only to `CHECKPOINT.md`'s `**Name:**` field; the post-write sanity scan is extended from a `CLAUDE.md`-only absolute-path check to a corpus-wide scan that rewrites any stray player-name substitution back to "the player" before the handoff.
- `setup_wizard.md` Step 10 handoff is made deterministic: the "show verbatim" directive becomes a required-blocks checklist (a)-(h) the wizard self-verifies before sending, and a canonical "What was built" table -- built deterministically from the actual scaffold -- becomes a required block in every run. Folder-reference wording is frozen.
- `setup_wizard.md` Manifest-section instruction no longer hardcodes a `corpus-core-version` literal; it draws the value from `templates/architecture.md` instead (documentation correction only).
- Documentation + templates: scrubbed internal development references (private-workspace paths, benchmark/session notes, a build-specific incident) and replaced game-title examples with game-type descriptors across `docs/corpus-format.md`, `compaction_policy.md`, `ingestion.md`, `templates/claim_format.md`, `setup_wizard.md` rationale, and prior changelog entries, per the game-agnostic content rule.
- `CLAUDE.md` line 2 bumped v64→v65.

**Existing corpus impact.** Setup-time behavior only; no structural change to existing corpora and no `corpus-core-version` bump (templates are unchanged). Guides built after this version always ship an architecture manifest, keep the player's name out of corpus prose, and receive a complete, consistent fresh-session handoff. Existing guides are unaffected until rebuilt -- the manifest and player-name checks run at setup, not retroactively.

### Ingestion: Fandom ladder rung 1 corrected (api.php form) + Parse API rung added + vocab synced (v64, 2026-06-01)

**Builder changes.**

- `ingestion.md` Fandom ladder rung 1 URL pattern corrected to `api.php?action=query&export=1&titles=<Page>`. The prior `/wiki/Special:Export` HTML form is Cloudflare-gated and fails ~100% from cloud-hosted runtimes; the api.php form is not. Rung text now carries an explicit warning so a maintainer does not re-discover the block by hitting the HTML form first.
- `ingestion.md` Fandom ladder gains a new rung 2 ("`api.php` Parse API", `api.php?action=parse&page=<Page>`); existing BreezeWiki / archive.ph / manual-paste rungs renumbered 2-4 → 3-5. First-party endpoints (export + parse) now walk before the third-party BreezeWiki front-end.
- `ingestion.md` capture-method vocab list (step 5 inline-metadata field meanings) synced to include `mediawiki_parse` -- six values, matching the authoritative list in `templates/claim_format.md`.
- `setup_wizard.md` Step 8 P1 brief generation gains a one-line maintainer note: expected Fandom fetch failures from cloud runtimes route to the `ingestion.md` ladder, not direct fetch.
- `CLAUDE.md` line 2 bumped v63→v64.

**Existing corpus impact.** Procedure change for future Fandom captures; no historical-corpus impact and no `corpus-core-version` bump (the `mediawiki_parse` value already shipped in `claim_format.md` 2026-05-20). Maintainers running ingestion against Fandom-sourced content after this version use the working URL forms and have the Parse API rung available. Closes hintforge#7.

### Reddit sweep: cap raised to 300, skip-without-counting filter for memes/fan-art/cosplay, browse-to-search pivot heuristic (v60, 2026-05-27)

**Builder changes.**

- `reddit_sweep.md` -- posts-evaluated hard cap raised from 100 to 300. The original 100-post cap was sized presuming most browse-scanned titles would be at least finding-candidate; in practice on meme-heavy or sequel-heavy subs ~60-75% of the budget was structurally wasted on top-sort feeds dominated by content L188 ("does not qualify") rejects. 300 gives breathing room; the per-window floors (15 / 10 / 7 / 0-5) and MCP-pacing math are unchanged.
- `reddit_sweep.md` -- NEW §"Skip-without-counting (browse-scan time filter)" section under §Sweep traversal. Defines an explicit list of OP-flair labels (`Memeposting`, `Fan Art`, `Cosplay`, `Screenshot`, `Art`, `Gif`, `Video`, plus game-specific variants of the same intent) and title patterns (`i made` / `i drew` / `my cosplay` / `[OC]` / `[Fan Art]` / `[Cosplay]` / pure-opinion titles ending in `?` / rant-shaped titles) that are filtered at browse-scan time and DO NOT count against the cap. Edge-case openers documented (memeposts with build-discussion content in OP body or top comment; dev-flair posts; posts with build/mechanic/patch/bug/interaction keywords) -- the rule is conservative, opens-on-doubt.
- `reddit_sweep.md` -- NEW §"Browse-to-search pivot heuristic". When 5+ consecutive titles in a single browse-list batch are skipped under §Skip-without-counting, terminate the browse-list and pivot to `search_reddit` with mechanical-content queries. Per-browse-list trigger, not per-window; multiple batches within a window each evaluate independently. The heuristic operationalizes a manual browse-to-search pivot observed on meme-heavy and sequel-heavy subreddits.
- `reddit_sweep.md` user-facing messages -- budget envelope L73 now surfaces "300 posts evaluated, ~45-90 MCP requests typical, ~12-15 min anonymous / ~3-5 min app-only / ~2-3 min authenticated"; Start message names the skip-without-counting filter + browse-to-search pivot; Budget exhaustion message reports `<S>` titles skipped without counting; new "Browse-to-search pivot" progress marker.
- `reddit_sweep.md` template frontmatter -- new field `posts_skipped_without_counting: <S>` (informational; counts browse-scan-time filters); `posts_evaluated: <N> / 300` (was `/ 100`).
- `CLAUDE.md` line 2 bumped v59→v60.

**Existing corpus impact.** Next reddit sweep will run against the 300-post cap with the skip-without-counting filter applied at browse-scan time. Previously-written sweep artifacts (`research_inbox/module/_processed/reddit_sweep.<game>.*.md`) carry the old `posts_evaluated: <N> / 100` frontmatter -- harmless; the value is informational. Doctor's Phase state field `module_sweep_reddit: complete <date>` is unaffected (the flag tracks completion, not budget shape). The two finding-qualification layers (browse-scan-time skip + finding-acceptance-time exclusion) are independent; corpora that already absorbed reddit sweep findings see no change to those findings. The fallthrough rule (main sub <=20 findings → broader sub) remains gated on findings count, not cap consumption -- a 300-post cap means more headroom for fallthrough to complete within the same sweep.

### Reddit community sweep phase + module-sweep phase-state + doctor wiring (v53, 2026-05-24)

**Builder changes.**

- `reddit_sweep.md` -- NEW top-level procedure file. Autonomous post-P1 community-knowledge harvest via the `reddit-mcp-buddy` MCP server. Covers MCP-reachability pre-flight (CC runtime, not Desktop -- distinct configs), auth-tier detection + pacing (anonymous 10/min, app-only 60/min, authenticated 100/min), subreddit identification with main-then-broader fallthrough (single pass, no chaining), four-window top-sorted traversal (all-time -> year -> month -> week) with per-window floors 15/10/7/0-5, dual-budget model (100-post hard cap on attention; MCP-requests pace against the tier), recurring-question signal across windows, user-confirmed ingestion gate. Findings file lands at `<game>/research_inbox/module/reddit_sweep.<game>.<ISO-date><N>.md`; never overwrites (re-runs increment same-day suffix). First framework procedure with an external MCP dependency -- transparent-operations rule applied (abort cleanly if MCP unreachable; never crawl silently).
- `ingestion.md` -- gains step 12b "P1-only: Reddit community sweep" between step 12 (recap) and Integration discipline. Invokes `reddit_sweep.md` after P1 recap with user consent + budget envelope surfaced up front; skip path leaves a one-line recap note. Also gains step 4b "Ingesting a reddit_sweep artifact" between step 4 and step 5 -- alternate distribution path for `kind: reddit_sweep` artifacts. Maps the artifact's `claim_kind` enum onto corpus vector tags + overlays (mechanic / bug-with-medium-confidence-floor / build / interaction / strategy-by-Finding-shape / dev-confirmation / lore-question / other). Routes per-source `reddit_spoiler_tag` evidence to step 3's spoiler-classification sub-agent. Recurring-question entries become claims under `vector: lore` (narrative-shaped) or `vector: mechanic` (mechanically-shaped) with recurring nature captured in `notes:` -- no new vector introduced. Threads-scanned appendix is inbox-only (never ingested). Step 1 gains a frontmatter-aware routing branch for `kind: reddit_sweep` files. Reddit blocked-source paragraph gains a one-line cross-ref distinguishing per-thread-citation ladder from autonomous-sweep path.
- `doctor.md` -- Branch B section 1 gains a fourth bullet (community-knowledge-shaped game-update content) that offers `reddit_sweep.md` invocation with a `scope-query` parameter as a supplement to (not substitute for) the targeted-brief path. Section 2 notes DLC sweeps should run AFTER architectural extension lands so findings have homes to route to. Branch C section 2 gains a fourth depth-of-fix option (community-knowledge-shaped gap) routing to the same scope-queried sweep. Doctor falls back to brief-only if `reddit-mcp-buddy` is unreachable.
- `templates/folder_structure.md` -- documents `research_inbox/module/` (sibling to `p1/`, `p2/`, `p3/`) as the home for autonomous-sweep artifacts. Names the distinction: phase folders consume external-research-tool result files; module folders consume framework-internal sweep artifacts.
- `templates/checkpoint.md` -- adds `module_sweep_<kind>` family of Phase state fields. First member: `module_sweep_reddit`. Future supplemental research modules (YouTube transcripts, currently-inaccessible-wiki sweeps, etc.) add their own `module_sweep_<kind>` line as they ship. Doctor reads any `module_sweep_*` field for drift detection.

**Existing corpus impact.** P1 ingestion sessions now offer (not auto-run) a Reddit community sweep at the end of P1 recap. Existing corpora are unaffected until the user opts into a sweep -- gated behind explicit consent at MCP-reachability check + budget-envelope surface + post-sweep ingestion confirmation. Corpora carrying `research_inbox/p<N>/` continue working unchanged; `research_inbox/module/` is created on demand. Existing CHECKPOINT files without the `module_sweep_<kind>` fields work fine -- ingestion's step 4b adds the field for the relevant `<kind>` on first ingestion of a module-sweep artifact. Doctor's Branch B and Branch C now offer the sweep as a supplemental retrieval path for patch / DLC / community-knowledge-shaped gaps; user chooses brief, sweep, or both. Reachability of the `reddit-mcp-buddy` MCP server in the Claude Code runtime (not just Claude Desktop) is a prerequisite for the sweep path; absent that, doctor and ingestion both gracefully decline and route to the brief-only path.

### Stitch adversarial gates: post-write contradiction check + propagation check (v52, 2026-05-24)

**Builder changes.**

- `stitch_and_zipper.md` Phase B step 4 "Find new edges" -- gains a mandatory **post-write contradiction check**. After writing a new edge, model extracts the edge's specific claim values and `grep -rn` for each one across the whole corpus (not just cited sources). Matches in uncited files are classified: supporting source -> add to source column; contradiction -> add to `## Corpus inconsistencies`; different legitimate use -> noted and skipped. Catches the inverse defect class where an edge agrees with cited sources but disagrees with non-cited ones.
- `stitch_and_zipper.md` Phase B step 5 -- new sub-step **5c "Propagation check"** between 5b (resolve) and 5d (write run log + CHECKPOINT; was 5c, renumbered). After every edge-text correction in 5b, model must `grep -rn "<old-value>"` and classify every match as updated / different-legitimate-use / new-inconsistency. Tracked in the audit trail. Completion gate (5a) extends to cover `propagation-done == edge-text-corrections-in-5b`.

**Existing corpus impact.** Next stitch run will: (1) post-write grep new edges against the corpus, potentially expanding source columns or surfacing fresh `## Corpus inconsistencies` rows; (2) propagation-grep each edge-text correction in step 5b, potentially fixing old wrong values living in inline cross-refs that prior stitch passes did not catch. Both gates are additive -- existing edges/values are not disturbed.

### Doctor inherited-state audit + stitch column-count lint (v51, 2026-05-24)

**Builder changes.**

- `doctor.md` -- §6 gains a mandatory "Audit inherited state" sub-step. Before declaring §6 complete, doctor scans the last 5 CHECKPOINT changelog entries against the §6 flag-decision rules table; backfills Phase state flags for any prior finding that would warrant one under current rules but doesn't have one set. Mechanical, not judgment-based. Closes the gap where procedure changes apply only to new doctor findings; inherited recommendations made under retired rules stayed misclassified.
- `stitch_and_zipper.md` -- Phase B operational sequence gains step 3b "Dependencies-file structural lint" between corpus size check and per-edge audit. Verifies `|`-delimited table integrity in `dependencies.md` (column count per table); surfaces mismatched rows (typically edges written under the wrong table's schema) with file:line. Does not auto-fix; flags for user/doctor branch C repair.

**Existing corpus impact.** Next doctor run will backfill any missing Phase state flags from recent changelog entries (additive only -- no flag removed). Next stitch run reports any column-count mismatches in `dependencies.md` before the per-edge audit; legacy corpora with misplaced edge rows get a one-shot visible signal at the next stitch invocation.

### Doctor: Phase state authority (v50, 2026-05-23)

**Builder changes.**

- `doctor.md` -- Section 6 rewritten. Doctor can now set any Phase state flag (`stitch_stale`, `stitch_scope`, `p[N]_ingestion`, `zipper`, `stitch`) when findings warrant re-running a cascade process. Includes a decision table mapping finding types to flags, and the run-vs-flag rule. Prior version only covered running stitch directly.

**Existing corpus impact.** Next doctor run may set Phase flags in the corpus CHECKPOINT, signaling that a cascade process should re-run. No manual migration -- doctor's expanded authority activates automatically.

### Stitch: procedure hardening -- re-audit scope, surface-not-resolve, completion gate, Phase C removal (v46-v49, 2026-05-23)

**Builder changes.**

- `stitch_and_zipper.md` -- v46: re-run scope made explicit (re-audit covers all existing edges in `dependencies.md`, not just new candidates). v48: audit surfaces inconsistencies without resolving during the walk (surface-not-resolve discipline); mandatory completion gate added (enumerate edge IDs from disk, reconcile against audit-done list before writing run-log row). v49: Phase C ("resolve inconsistencies" as separate trigger) removed; resolution now auto-runs after the completion gate passes.
- `templates/dependencies.md` -- v47: line-3 comment rewritten from "re-running stitch adds new rows; it does not re-evaluate old ones" to match the re-audit-all scope established in v46.

**Existing corpus impact.** Next stitch run will: (1) re-audit every edge in `dependencies.md`, not just newly discovered candidates; (2) surface inconsistencies to `## Corpus inconsistencies` without auto-resolving during the audit walk; (3) run a completion gate before writing the run-log row. Existing `dependencies.md` files carrying the pre-v47 line-3 comment are rewritten on next stitch run.

### Cascade audit: dependencies.md columns + ingestion index re-derivation (v45, 2026-05-23)

**Builder changes.**

- `templates/dependencies.md` -- Run-log table gains an `Inconsistencies surfaced` column. New `## Corpus inconsistencies` section for contradictions found during stitch audit (rows added by audit, cleared by resolution).
- `ingestion.md` -- Step 8 gains `#### Index re-derivation` sub-pass: re-reads each touched `index.md` + its referenced entity files, verifies roster cells, prose counts, and file-existence claims. Step 12's stitch-and-zipper prompt is now conditional: if final brief in the cascade, frames stitch as "the audit pass"; if more ingestion pending, says so instead of prompting stitch prematurely.
- `stitch_and_zipper.md` -- Phase B write threshold extended from "convergence on topic mention" to "convergence on the specific value being written." Stitch summary derives counts from disk (re-grep `dependencies.md`), not from memory.

**Existing corpus impact.** Next stitch run creates the `## Corpus inconsistencies` section in `dependencies.md` if absent. Future run-log rows include the `Inconsistencies surfaced` column; existing rows stay as-is, no backfill required.

### Wizard + templates: `player_address` retirement + game-name scrub (v43, 2026-05-23)

**Builder changes.**

- `setup_wizard.md` -- Step 1.5's "Are you a boy/girl/something else?" question removed; `[PLAYER_ADDRESS]` plumbing removed from variable table, batching, skip rule, and Step 9 summary. Game-specific names scrubbed from normative text across 9 files.
- `templates/checkpoint.md` -- "Address style" bullet removed from player profile section.
- `setup_answers.txt` -- `player_address` block removed.

**Existing corpus impact.** Existing corpora may carry a `player_address` key in `setup_answers.txt` and an "Address style" bullet in their CHECKPOINT. Both are dead fields -- harmless to leave, safe to remove at next doctor run or manually. Persona address-style defaulting falls back to `persona.md` / `persona_universal.md`.

### Ingestion: `last_reconciled` bump on edits + cross-file consistency sweep (v42, 2026-05-23)

**Builder changes.**

- `ingestion.md` -- Step 4: one-sentence rule added -- when editing an existing claim-bearing file, also update `last_reconciled:` to today's date. Step 8: new gated sub-step "Cross-file consistency sweep" -- grep entity-ids, achievement-ids, missable flags, and status-flag overlays across the corpus and reconcile disagreements before declaring the step complete.

**Existing corpus impact.** Both rules activate automatically at next ingestion run. No manual migration needed.

### Wizard: drop dead "hand off to someone else" option from handoff closer (v40, 2026-05-22)

**Builder changes.**

- `setup_wizard.md` -- Step 8 handoff sub-procedure, Step 3 verbatim closing message: removed Option B ("Hand off to someone else") entirely. The remaining single path is the "Run it yourself" steps with the claude.ai Filesystem-connector shortcut refolded underneath as a sub-bullet. Also dropped two minor sloppiness items in the same block: the wizard-meta parenthetical "(Recommendations as of May 2026 -- benchmarks shift; substitute freely.)" and the "Recommended *external* tool" wording.

**Reasoning.**

- **Option B posited a workflow nobody uses.** "Send p1.txt to a friend, they go run deep research on your video game, drop the result file in your `research_inbox/`." For hobby game guides this is not a realistic path; it's an artifact of "handoff mode" being conceived as "wizard hands off to *someone*" rather than "user runs the brief through a deep-research tool." Keeping it as a coequal option diluted the actual operational instructions on the most important screen the user sees on session exit.
- **Visual placement matters here.** The claude.ai Filesystem-connector shortcut was wedged *between* Options A and B in the prior layout, so it visually belonged to neither. With B gone, the shortcut sits cleanly as a sub-bullet under the single path of numbered steps.
- **No corpus-version bump.** This is user-facing wizard copy only; no template, claim format, or universal-core change.

**Migration.** None. Briefs already generated against the prior wizard are unaffected -- the closing message is a one-shot session-exit instruction, not a referenced artifact.

### Brief: Reddit fetch ladder for blocked deep-research backends (v40, 2026-05-22, no corpus-version bump)

**Builder changes.**

- `setup_wizard.md` -- Step 8 P1 brief generator gains a new `Blocked-source access -- Reddit fetch ladder` sub-block between `Source diversity floor` and `Output format`. Tells the deep-research tool that `www.reddit.com` is 403'd from datacenter-IP backends, and gives a four-rung ladder to walk on a Reddit URL failure: `old.reddit.com/.../` -> `old.reddit.com/.../.json` -> `archive.ph` snapshot -> explicit unreachable flag. Try once per rung; no retry loops, no header rotation, no paid scrapers. Citation rule: record the canonical `reddit.com` URL regardless of which rung returned content.

**Reasoning.**

- **Why a research-phase fix, not an ingestion-phase fix.** The v1->v2 milestone's Reddit policy (manual paste default; `archive.ph` fallback; `.json` workaround intentionally omitted) was about how a *contributor* captures Reddit content during ingestion. That remains correct. This is a different failure surface: external deep-research tools (Gemini DR, Claude Research, Perplexity, ChatGPT) have no human-paste fallback, get 403'd on `www.reddit.com` from their hosted backends, and silently drop the source-class (b) requirement instead of routing around the block. The brief is the only place we can instruct them.
- **Why `.json` is reinstated here despite being dropped from the ingestion ladder.** The over-engineering concern that justified dropping `.json` from the ingestion ladder ("invites future contributors to write retry loops") does not apply: the brief is consumed once per research run by a tool that does not retain workflow. There is no maintainer process to over-engineer. The rung is also single-shot by construction -- "try once, do not retry" is in the brief text.
- **Why explicit unreachable flag instead of silent skip.** Source-class (b) is a research-quality contract. Silently failing on Reddit lets the deep-research tool satisfy "minimum 5 sources" with five wiki / editorial-only sources, drifting away from the diversity floor without flagging it. The explicit flag preserves the diversity floor's enforceability downstream.

**Migration.** None. Briefs generated against the prior `setup_wizard.md` produce result files that ingest cleanly under the existing `claim_format.md` rules; nothing in the claim format or universal core changes. Re-running the wizard for a new game guide picks up the new brief language automatically.

### Template: `lookahead_cache:` slot in `player_position` block (2026-05-21, no corpus-version bump)

**Builder changes.**

- `templates/checkpoint.md` -- adds a nested `lookahead_cache:` block inside `player_position` with five fields (`computed_at_position`, `computed_at`, `next_gates`, `pnr_warnings`, `notes`) plus a short prose paragraph explaining the contract. Lets the reader skip the zone-graph walk at session start by caching N-gate lookahead results during `checkpoint`/wrap and reading them back on next session entry. Block is additive and optional; absence on existing CHECKPOINTs is treated as "stale -- recompute on first nav-relevant turn" by the reader.

**Reasoning.**

- **Why no version bump.** This is a CHECKPOINT-format addition, not a corpus-core-format change. The universal-core file count, the manifest contract, and the claim-tag syntax are unchanged. Readers that don't understand the cache block treat the absence as the "stale" case and compute lookahead lazily anyway -- the optimization simply doesn't trigger.
- **Why a slot in the template, not just in the reader's docs.** New corpora scaffolded by the wizard need the block present from creation so the reader's cache-write step on first wrap doesn't have to also know how to insert YAML structure into an arbitrary CHECKPOINT. Slot-present-but-empty is cheaper for the reader than slot-absent.

**Migration.** Existing CHECKPOINTs continue to work. Maintainers who want session-entry-fast behavior on an existing guide can add the empty block under `player_position` manually; the next `checkpoint`/wrap will populate it. No coordinated upgrade is required -- reader and builder roll independently. See the reader CHANGELOG's matching entry for the runtime contract.

### `corpus-core-version: 4 → 5` -- entity overlay as named-NPC aggregation skeleton; `enemies/` folded into `npcs/` (2026-05-22)

**Builder changes.**

- `templates/claim_format.md` -- adds three optional claim-level overlay fields for named-entity aggregation: `entity:` (repeatable, names the subject the claim is about), `entity-hidden:` (`yes | no`, optional; surfaces a per-entity hidden flag so the renderer can gate the entity's name at read-time the way `achievement-hidden:` does for achievements), and `entity-status:` (one of `hostile | friendly | convertible | party | neutral | unspecified`; required when the entity's class folder is `npcs/`, optional for the parallel non-individual classes). Adds a new "When `entity:` applies -- the named-individual rule" section covering when a combat NPC qualifies for its own per-entity file vs stays generic and routes via the `enemy` vector to `mechanics.md`. Evolution section bumped to v5.
- `templates/entity_index.md` -- new template, scaffold for `<class>/index.md` (per-class roster index). Carries class definition, roster table (entity-id, display name, entity-status, status, first-encounter zone, missable), and pointer rules. One file per entity class.
- `templates/entity_summary.md` -- new template, scaffold for `<class>/<entity-id>.md` (per-entity summary file). Carries entity frontmatter (entity-id, class, entity-status, entity-hidden, first-encounter zone) and sections for Recruitment/Access, Capabilities, Quests, Achievements, Combat (when status is hostile or convertible), Missability, Status history (when status is convertible / party / neutral), and See also back-pointers.
- `templates/architecture.md` -- `corpus-core-version` stamp bumped from `4` to `5`. New corpora produced by the wizard will carry the v5 stamp from creation.
- `setup_wizard.md` -- Step 6.7 (Stage 0 §5) gains four new structural-priors signals: `Named-NPC density` (high/medium/low; cheap proxy = proper-noun count in walkthrough chapter summaries; structural signal = party-size + recruit/companion system presence), `Faction density` (high/medium/low), `Crew-system signal` (yes/no), and `Reputation-system signal` (yes/no). Step 7's subfolder checklist replaces the prior `[ ] Enemies / combat encounters worth indexing (creates enemies/)` checkbox with `[ ] Named entities worth aggregating individually -- NPCs, factions, crew roles, reputation systems` (creates `npcs/`, `factions/`, `crew/`, or `reputation/` per Stage 0 §5 signals). The auto-pop rule for `enemies/` is replaced with a `<entity-class>/` auto-pop rule driven by the four Stage 0 §5 signals, including a v4-to-v5 migration note (existing `enemies/` folders are renamed to `npcs/` at ingestion step 2.5; existing content gets `entity-status: hostile`).
- `ingestion.md` -- new Step 2.5 (entity-scaffold check) between Step 2 (read brief + result) and Step 3 (spoiler classification): verify each Stage-0-flagged entity class has its `<class>/` folder; scaffold from `templates/entity_index.md` if absent; rename `enemies/` to `npcs/` for v4-migrated corpora (one-time, mechanical) and annotate existing content with `entity-status: hostile`; scan the just-read result for late-emerging classes Stage 0 did not predict and scaffold them too. Step 3's spoiler-classification sub-agent gains a new job item (entity-overlay emission): when a fact concerns a named entity scaffolded under a class folder, emit `entity:`, `entity-status:` (required when class is `npcs/`), and `entity-hidden:` alongside the spoiler tag, applying the named-individual rule from `claim_format.md`. Step 4 gains a forward-pointer rule: claims with an `entity:` overlay append a one-line `> see <class>/<entity-id>.md` cross-ref to the primary-vector destination, with explicit clarification that the `enemy` vector and the entity overlay are orthogonal axes (vector handles generic-mob combat, overlay handles named-NPC aggregation). Step 7's reconciliation grep destinations gain `<entity-class>/` folders alongside `sections/`, `items/`, `nav/`, etc. Step 8's universal-core aggregation rules gain `<entity-class>/<entity-id>.md` -- auto-built from `entity:` overlay claims, three end-states (populated / stub / unreachable), hidden-entity rule (full content written, read-time gating), status-history rule for `npcs/` entries so status changes during play append rather than rewrite. Step 12's recap reports entity classes scaffolded, entity files written, late-emerging classes Stage 0 missed, and v4-to-v5 migration outcomes.
- `docs/corpus-format.md` -- §3 Versioning gains a v5 entry covering the three new overlay fields, the per-class aggregation contract, the `enemies/ → npcs/` migration, and the `MIN_SUPPORTED_CORE: 1` posture that keeps v1-v4 corpora reading cleanly under v5-capable readers.

**Reasoning.**

- **Why overlay, not vector extension.** Vector extensions (puzzles, endings, paths) work when content has one obvious vector home; a puzzle fact IS the puzzle. Entity content competes: a companion-recruitment fact is plausibly `nav`, `missable`, AND `entity`. Making `entity` a primary vector would force ingestion into a routing judgment call per claim, and different ingestion runs would route the same claim differently -- producing exactly the per-entity fragmentation across 10-12 files that this version exists to fix. Overlay preserves the primary-vector routing and attaches `entity:` alongside; one claim, one primary home, one tier tag, plus aggregation. This is the same architecture as the v3 → v4 `achievement:` overlay.
- **Why fold `enemies/` into `npcs/` instead of leaving them as separate classes.** Game-designer-shaped naming treats hostility as a state on an NPC, not a class identity. Conversion mechanics (recruitable-enemy patterns common across CRPGs and party-based RPGs) and companion-betrayal mechanics (companions who become hostile under specific choices) both require one entity file per NPC with status as a field; separate `enemies/` and `companions/` classes would re-fragment the very entities the version exists to consolidate. The existing `enemies/` folder also lacked a formal aggregation rule (sparse-handwritten `index.md`); folding it into `npcs/` with the entity-overlay aggregation contract finishes the work that folder was halfway through. Cost is small -- a one-time rename in ingestion step 2.5 plus the `entity-status: hostile` annotation rule on first touch.
- **Why bump the version.** New claim-level fields, new universal-core-adjacent ingestion contract (per-class folders auto-built from overlay claims), and a structural change to where `enemies/`-class content lives. Older readers don't know to route entity queries to `<class>/<entity-id>.md` and don't recognize the new fields. Per the v3 → v4 precedent (new universal-core file + new required-when-present claim fields), both conditions qualify as breaking for older readers.

**Migration.** Existing corpora at `corpus-core-version: 1`, `2`, `3`, or `4` continue to work with v5-capable readers (the reader treats absent entity overlays and missing class folders as "no entity aggregation in this corpus" rather than as an error; no warning fires because v1-v4 stay inside the supported range). Maintainers updating a corpus to v5 must: bump the `corpus-core-version` stamp in `nav/architecture.md`'s manifest block to `5`; for each entity class Stage 0 flagged as high-dependency, scaffold `<class>/index.md` from the new template; rename any existing `enemies/` folder to `npcs/` (mechanical; ingestion step 2.5 performs this automatically at next phase ingestion) and annotate existing files with `entity-status: hostile` on first touch; optionally backfill `entity:` overlays on existing claims as time allows. Backfill is not required for the corpus to validate at v5, only for the per-entity files to be useful. The Coverage check in [`ingestion.md`](ingestion.md) step 8 recognizes an empty-scaffold `<class>/index.md` paired with zero entity-tagged claims as "v4-to-v5 migration in progress" and writes the honest empty-statement rather than firing the silent-scaffold-forbidden error.

### `corpus-core-version: 3 → 4` -- achievements as universal-core completeness skeleton (2026-05-21)

**Builder changes.**

- `templates/achievements.md` -- new template, universal-core scaffold for the new root file. Organized by `trigger_type` (six H2 sections: `Progression | Branch | Mastery | Collection | Threshold | Discovery`). Stamped with `stub_source:` / `stub_fetched:` frontmatter so corpora carry an honest provenance trail back to the platform list they were built against.
- `templates/claim_format.md` -- adds four optional claim-level fields: `achievement:` (repeatable, names a platform achievement the claim documents the trigger for), `achievement-hidden:` (required when `achievement:` is present; surfaces the platform's hidden flag), `trigger_type:` (required when `achievement:` is present; one of six values), and `genre:` (optional, repeatable, open vocabulary). Evolution section bumped to v4.
- `templates/architecture.md` -- `corpus-core-version` stamp bumped from `3` to `4`. New corpora produced by the wizard will carry the v4 stamp from creation.
- `setup_wizard.md` -- Step 6.7 (Stage 0) gains a new sub-step 4 fetching the platform's canonical achievement list and writing it twice (to `<game>/achievements.md` as scaffold body, and to `<game>/research_briefs/achievement_stubs.md` as a flat fetch-time artifact). New captured variable `[ACHIEVEMENT_STUB_COUNT]`. Step 7's manifest description updated to stamp `corpus-core-version: 4`. Step 8 P1 brief generator gains Standing prompt #9 (Achievement coverage) inside the chapter-organized-facts section and adds an `[ACHIEVEMENT_STUB_COUNT]` field to the brief's Architecture Summary so the researcher knows the size of the coverage problem upfront. Step 9 always-created file list gains `achievements.md`; Step 9 summary table gains the `Achievement stubs:` row as an enforcement-gate variable.
- `ingestion.md` -- step 4 vector tag taxonomy gains `achievement` as an overlay tag (same shape as `missable`), combinable with primary vectors via `vector: nav, achievement: <id>` or `vector: item, achievement: <id>, missable: yes`. Step 8 universal-core coverage check gains `achievements.md` with aggregation-from-overlays logic (the three valid end-states: resolved / deferred / unreachable), trigger-type classification of stub entries into the six H2 sections, and the honest-empty-statement fallback when Stage 0 was skipped. The step 9 changelog requirement extends to report achievement coverage outcome (stub count, resolved, deferred, unreachable). The combat-tactics line in step 3's spoiler-classification pass now cross-references the new overlay so missable-achievement preconditions route to `achievements.md` rather than orphan.
- `docs/corpus-format.md` -- §1 universal-core file list gains `achievements.md` (file count bumped from nine to ten). §3 Versioning gains v4 entry. §4 Claim format gains the new "Achievement overlay" subsection covering the four new fields.

**Reasoning.**

- **Why universal-core, not vector extension.** Achievement triggers bind to existing corpus structures (zones, chapters, items, scenarios); a `/achievements/` folder would duplicate content. A root-level aggregation file pointing back to canonical claim homes via `vector-binding` avoids the duplication while still giving the reader a single source of truth for achievement-class queries.
- **Why universal, not opt-in.** Nearly every shipped video game on a major platform has an achievement list. The exceptions (some indie titles without Steam achievements, some older console releases) handle gracefully via the scaffold-with-honest-empty-statement path -- the file is created universally, and Stage 0 records `[ACHIEVEMENT_STUB_COUNT] = 0` for the rare game that genuinely lacks them. Making it opt-in produces partial guides for the median game.
- **Why two-part (overlay + file), not just file.** The aggregation file is a synthesis; the overlay field is the source. Editing only the file loses the connection between achievement and its canonical claim home (the reader could not answer "where in the guide is the trigger detail?"). Editing only claims requires the reader to walk the entire corpus to answer any achievement-class query. Both layers are load-bearing.
- **Why six `trigger_type` values, not three or twelve.** The six categories (`progression | branch | mastery | collection | threshold | discovery`) emerged from a survey of 18 games across 12 genres. Each value drives a distinct reader response and imposes a distinct ingestion contract; merging any pair hides those distinctions. Compression to fewer types was tested and rejected because it would hide the completeness contracts the spec exists to enforce. Vocabulary-size risk is mitigated by ordered decision questions and three explicit disambiguation rules at the boundaries with highest mislabel risk (rules live inline in [`ingestion.md`](ingestion.md) step 8).
- **Why bump the version.** New universal-core file the reader hard-codes; new required-when-present claim fields. Both are breaking conditions for older readers per [`docs/corpus-format.md`](docs/corpus-format.md) §3.

**Migration.** Existing corpora at `corpus-core-version: 1`, `2`, or `3` continue to work with v4-capable readers (the reader treats a missing `achievements.md` as "no achievement tracking in this corpus" rather than as an error; no warning fires because v1-v3 stay inside the supported range). Maintainers updating a corpus to v4 must: bump the `corpus-core-version` stamp in `nav/architecture.md`'s manifest block to `4`; create `achievements.md` from the v4 template; fetch the platform's achievement list manually (Stage 0's auto-fetch only runs at initial setup -- this is the migration path); optionally backfill `achievement:` overlays on existing claims as time allows. Backfill is not required for the corpus to validate at v4, only for the aggregation file to be useful. The Coverage check in [`ingestion.md`](ingestion.md) step 8 will recognize an empty-scaffold `achievements.md` paired with a missing stubs file as "v3-to-v4 migration in progress" and write the honest empty-statement rather than firing the silent-scaffold-forbidden error.

### `corpus-core-version: 2 → 3` -- required `game-version`, `game-version-platform`, `game-version-as-of` manifest fields (2026-05-20)

**Builder changes.**

- `templates/architecture.md` -- `corpus-core-version` stamp bumped from `2` to `3`. The `## Hintforge manifest` block gains three new required fields stamped immediately under `corpus-core-version`: `game-version` (freeform string -- semver, patch name, build number, all acceptable; whatever the game actually ships), `game-version-platform` (required even for games that ship on a single platform today, since post-launch platform expansions are common), and `game-version-as-of` (`YYYY-MM-DD`, the date the corpus was last reconciled against that game-version+platform pair).
- `setup_wizard.md` -- Step 1 expanded with three new questions captured immediately after `[GAME_FOLDER]`: `[GAME_PLATFORM]`, `[GAME_VERSION]`, and `[GAME_VERSION_AS_OF]` (the last is auto-set to today's date, not asked). Wizard variable table, batching policy, fallback-list template, and Step 9 summary all updated to include the new vars. Step 7's manifest-section description now writes the four new manifest lines into `nav/architecture.md` alongside the existing `corpus-core-version` and `vector-extensions` declarations. `setup_answers.txt` template gains matching `game_platform` and `game_version` keys (no `game_version_as_of` -- always today).
- `docs/corpus-format.md` -- §3 Versioning subsection gains a v3 entry documenting the three new manifest fields, the build-time-snapshot semantics (the reader surfaces and may ask the player to reconfirm, but never updates the manifest -- corpus rev-bumps remain builder-side), and the `MIN_SUPPORTED_CORE: 1` posture that lets v1 and v2 corpora read without warning.

**Reasoning.**

- **Why required, not optional.** Player can defer game updates; DLCs add content without bumping base version; corpus refreshes can happen without a game patch; games can patch without a corpus refresh. Without an explicit build-time anchor, drift cannot be detected. The corpus needs an honest snapshot of what it was authored against.
- **Why platform is required for every corpus.** Single-platform-today games frequently expand to other platforms post-launch (PS5 exclusives gaining PC ports, Switch games getting Switch 2 enhanced editions, etc.). A corpus built without a platform stamp is permanently ambiguous; a corpus that stamps platform from day one stays honest as the game's distribution shape evolves.
- **Why freeform version, not normalized.** Real-world game versions show up as semver, patch names, build numbers, console-vs-PC splits, and DLC-named eras within the same week. Forcing normalization would lie about what the game actually ships. Freeform string + the player's actual input is the honest move.
- **Why a snapshot, not a live document.** The reader is a runtime; the corpus is an artifact. Letting the reader rewrite the manifest would conflate authorship and consumption, and would make the manifest's drift-detection purpose self-defeating (the thing that's supposed to detect drift would silently absorb it). Reader-side reconfirmation prompts the player; the player or maintainer decides whether to re-run setup or hand-edit.

**Migration.** Existing corpora at `corpus-core-version: 1` or `2` continue to work with v3-capable readers (the reader treats missing game-version-* fields as "version unknown, no surface" rather than as an error; no warning fires because v1 and v2 stay inside the supported range). Maintainers updating a corpus to v3 must: bump the `corpus-core-version` stamp in `nav/architecture.md`'s manifest block to `3`, and add the three game-version-* fields. The version, platform, and as-of date should reflect the build the corpus was last meaningfully reconciled against -- not "today" blindly. For corpora where the original build version is no longer recoverable, use `unknown` for `game-version` and pick the best-guess platform; `game-version-as-of` should be the date of the actual reconciliation, not the date you set the stamp.

### `corpus-core-version: 1 → 2` -- blocked-source recovery + required `capture-method` field (2026-05-20)

**Builder changes.**

- `ingestion.md` -- new "Blocked-source recovery" section between Pre-flight and Procedure. Defines the Fandom ladder (`Special:Export` → BreezeWiki → `archive.ph` → manual paste) and the one-sentence Reddit policy (manual paste default, `archive.ph` fallback). Step 5's inline metadata template gains a `capture: <method>` field and a per-field note explaining the default (`web_fetch` for cascade-sourced claims) and override conditions.
- `templates/claim_format.md` -- `capture-method` added as a required field with value vocabulary `web_fetch | special_export | breezewiki | archive_ph | manual_paste`. Inline and block format examples updated. `source` field now explicitly requires citing the canonical URL even when capture went through a mirror or archive. Evolution section records v2 as canonical.
- `templates/architecture.md` -- `corpus-core-version` stamp bumped from `1` to `2`. New corpora produced by the wizard will carry the v2 stamp from creation.
- `docs/corpus-format.md` -- §3 gains a "Versioning" subsection with the version history (v1, v2 with what changed). §4 (Claim format) adds the `capture-method` required-field entry.

**Migration.** Existing corpora at `corpus-core-version: 1` continue to work with v2-capable readers (the reader silently skips `capture-method` lookups on v1 corpora; no warning fires because v1 is inside the supported range). Maintainers updating a corpus to v2 must: bump the `corpus-core-version` stamp in `nav/architecture.md`'s manifest block, and backfill `capture-method` on every existing claim (default `web_fetch` for any claim that originated from a research-cascade pass and did not need a recovery-ladder rung).

### Conventions for this file

Two classes of entry belong here. Doctor reads this file to detect what existing corpora need.

**1. Format bumps** (`corpus-core-version` changes). Full entry: `### corpus-core-version: N -> M` heading + **Builder changes** (files touched, fields added/removed) + **Reasoning** (why the bump) + **Migration** (what existing corpora must do). These guide doctor Branch A.

**2. Template and procedure changes that affect existing corpora.** Lighter entry: `### <short title> (<framework vN>, YYYY-MM-DD)` heading + **Builder changes** (files touched) + **Existing corpus impact** (what existing corpora need to update, or "None -- forward-only" if only new corpora pick it up). These guide doctor's template-sync scan. Examples: new columns/sections in `templates/dependencies.md`, retired CHECKPOINT fields, procedure changes that alter how existing edges or content should be audited.

**What does NOT need an entry:** persona iteration, prose edits, wizard copy changes, new framework files that don't affect existing corpora (e.g. `compaction_policy.md`), internal procedure refinements that don't change corpus artifacts. The `corpus-core-version` in [`docs/corpus-format.md`](docs/corpus-format.md) §3 only bumps for format-breaking changes; this file is broader than that -- it tracks anything an existing corpus maintainer needs to act on.
