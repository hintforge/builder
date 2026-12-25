# Dependencies -- [Game Name]
<!-- hintforge · stitch pass · last run: YYYY-MM-DD -->
<!-- Every stitch run re-audits ALL existing edges + adds new ones. The per-edge convergence audit (open each cited source, verify the specific value) applies to every row in this file on every run, not just new candidates. A game patch, DLC, or new ingestion phase can change facts that existing edges cite -- only a full re-audit catches that. See `stitch_and_zipper.md` Phase B "Re-run scope: always full." Inconsistencies (cited source contradicts edge text) land in the `## Corpus inconsistencies` section; the edge row stays in place. -->

## Cross-system edges

| Edge ID | System A | System B | Dependency description | Confidence | tier | Source files |
|---------|----------|----------|------------------------|------------|------|--------------|
| DEP-001 | [system name] | [system name] | [one sentence: action/state in A affects state/outcome in B] | high | [none \| progression \| late-game \| story \| dlc:<name>] | [file-A.md], [file-B.md] |

<!-- The `tier` column uses the `spoiler:` vocabulary (none | progression | late-game | story | dlc:<name>) and holds the strictest tier of anything the row's description names. The reader hides a row until the player's dials cover its tier. Same column on the PoNR and sequencing tables below. -->

### Optional cluster links

Each independently testable relationship gets its own DEP row and audit. A genuinely indivisible relationship stays one row. When several rows describe facets of one cluster, the Cross-system edges table may add `Related DEP(s)` after Source files; list only DEP IDs that exist in this file. The default six-column table remains valid, and existing guides require no migration. A shared name alone does not justify a relationship.

## PoNR / lockout edges

| Edge ID | Trigger | Locked out | Notes | tier | Source files |
|---------|---------|------------|-------|------|--------------|
| PON-001 | [action or zone entry] | [what becomes inaccessible] | [timing window if known] | [spoiler vocabulary] | [file.md] |

## Missable / sequencing dependencies

| Edge ID | Action | Window | Consequence | tier | Source files |
|---------|--------|--------|-------------|------|--------------|
| SEQ-001 | [action] | [before/after what] | [what is missed or altered] | [spoiler vocabulary] | [file.md] |

## Stitch run log

| Date | Scope | Edges written | Edges proposed (pending) | Inconsistencies surfaced | Model |
|------|-------|---------------|--------------------------|--------------------------|-------|
| YYYY-MM-DD | full | [N] | [N] | [N] | sonnet-class |

<!-- Inconsistencies surfaced: count from the per-edge convergence audit (stitch_and_zipper.md Phase B). Counts must be derived by reading this file, not recalled. A non-zero count requires an explicit chat call-out and, in the Corpus inconsistencies section below, either at least one populated row (inconsistencies still open) or, when every one was resolved in stitch step 5b and its row removed, the cell written as `N (resolved in 5b)`. -->

## Corpus inconsistencies

Stitch's per-edge convergence audit (see [`stitch_and_zipper.md`](https://github.com/hintforge/builder/blob/main/stitch_and_zipper.md) Phase B) populates this section when a candidate edge's cited sources contradict each other. Each row records the contradiction; resolving it is the user's call (or a follow-up doctor / ingestion run). Edges blocked on an unresolved entry are NOT written to the tables above until the inconsistency is closed.

| Detected | Files | Conflicting values | Suspected authoritative source | tier | Status |
|----------|-------|--------------------|--------------------------------|------|--------|
| YYYY-MM-DD | [file-A.md], [file-B.md] | A says "[X]"; B says "[Y]" | [entity-or-primary-vector file, or blank for user to resolve] | [spoiler vocabulary] | open |

<!-- `tier`: the strictest tier of the passages the row cites, because the row repeats their values. A row that stays in the table keeps its tier whatever its status. -->

<!-- Status vocabulary: open (just surfaced) | resolved (user picked authoritative value + corrected the other file) | accepted (user accepted both -- rare; usually means the claim is genuinely ambiguous in-game). When status flips to resolved, the next stitch run can re-evaluate the edge. -->
