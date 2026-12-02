# Report: step 1 of plan 30, repair round 1

NOT DONE: finding 3, the new label of the researcher self-loop, is handed back because it cannot be built as written. The drawing engine refuses the label, as the run below shows. The researcher loop label is left at its step-1 text, "an item unbuilt with no proof: sent back once, not reviewed, not a round". Also handed back: in `plan-orchestration.svg` the label of the new edge ruled in finding 2 overlaps the label of the self-loop on the first builder box. The cause is in the drawing engine, outside the round's paths. Findings 1, 2 and 4 are built.

## Open items of the state file

- none

## Findings and what was changed

1. **Standards 1, the versions.** Built.
   - `skills/orchestration/plan-orchestration/SKILL.md` line 5 now reads `  version: "10.0.0"` (before `9.0.1`).
   - `skills/academic/researcher/SKILL.md` line 5 now reads `  version: "3.0.0"` (before `2.0.0`).
   - `skills/ordo/ordo-init/SKILL.md` line 5 now reads `  version: "7.0.0"` (before `6.0.0`).
   - Run after the change, `grep -rn -F -e 9.0.1 -e 2.0.0 -e 6.0.0 README.md docs skills | cut -c1-160` printed:
     ```
     docs/roadmap.md:48:- [x] 2.C. Scripts compute facts, and /writing is removed: at the closing on main (566a198), the rule "scripts compute facts; judgment is rea
     docs/roadmap.md:54:- [x] 2.H. session-retro: at the closing on main (3570071), `skills/ordo/session-retro/SKILL.md` 2.0.0 reads the transcripts of a plan's Clau
     docs/roadmap.md:56:- [x] 2.K. The skill-text fixes from the retro and the real run: at the closing on main (6595ff3), the change standards, the shared rules and
     skills/academic/grant/SKILL.md:5:  version: "2.0.0"
     skills/orchestration/plan-retro/SKILL.md:5:  version: "2.0.0"
     skills/orchestration/land/SKILL.md:5:  version: "6.0.0"
     skills/orchestration/refute/SKILL.md:5:  version: "6.0.0"
     ```
   - None of these hits names a current version of the three skills, so none was changed. `grep -rno -E '.{60}(9\.0\.1|2\.0\.0|6\.0\.0).{20}' README.md docs skills`, run before the change, shows each roadmap hit in context:
     - line 48 is the git tag `git diff v2.0.0 -- skills/ordo/repo...`;
     - line 54 is session-retro's 2.0.0 at a closed entry;
     - line 56 is "plan-orchestration 6.0.0" at the closing of entry 2.K, a version that is no longer current.
   - The other four hits are the versions of `grant`, `plan-retro`, `land` and `refute`, which this plan does not change.
2. **Standards 2, the stop not drawn in `plan-orchestration.svg`.** Built.
   - In `docs/figures/gen_figures.py`, `plan_orchestration`, the edges `Edge("B", "FU", "an item still unbuilt after it was sent back")` and `Edge("F", "FU", "an item still unbuilt after it was sent back")` now follow the self-loops on B and F (lines 2129 and 2134, `grep -n 'Edge("B", "FU"\|Edge("F", "FU"' docs/figures/gen_figures.py`).
   - `python3 docs/figures/gen_figures.py` exit 0. `git status --short docs/figures` lists only `research.svg`, `revision.svg`, `plan-orchestration.svg` and `gen_figures.py`, so no other SVG was restored.
   - **Handed back: the overlap.** In the regenerated `plan-orchestration.svg`, the self-loop label's last line and the new edge's first line stand 5.5 px apart at a leading of 13 px, and they overlap on screen (seen in an `rsvg-convert` render). The two lines, from `grep -o '<text[^>]*>[^<]*</text>' docs/figures/orchestration/plan-orchestration.svg`:
     ```
     <text x="763.1" y="348.6" ... >not a round</text>
     <text x="759.7" y="354.1" ... >an item still unbuilt</text>
     ```
     The F loop and the F to FU label do not overlap (`not a round` at y 712.6, `an item still unbuilt` at y 770.1). Moving the B to FU edge ahead of the other B edges in the list gave the same render, so the edge's place in the list does not decide the label's position.
   - **The cause of the overlap.** It is in the drawing engine `skills/code/handbook/templates/figures.py`, `_route`: the edge labels are placed by `_put_label` against `placed` (lines 737 and 739), and only then does `self._route_loops(placed)` (line 740) add each loop label's area to `placed`, with no check against the labels already there (lines 896 to 914). The engine is shared by `handbook` and is not a path of the step or of this round.
   - **Options for the orchestrator to rule on.**
     - (a) Widen the paths to `skills/code/handbook/templates/figures.py` and place the loop label areas into `placed` before the edge labels. This ends the cause for every figure.
     - (b) Shorten the B self-loop label in `plan_orchestration` to four lines. The engine's `wrap` gives 4 lines only for "an item unbuilt: sent back once, not reviewed, not a round", which drops "with no proof".
3. **Declined to judge, "not a round" in the researcher figures.** Handed back: it cannot be built as written. With the ruled label "an item unbuilt with no proof: sent back once, not reviewed, not one of the two returns" in `researcher_research` and `researcher_revision`, `python3 docs/figures/gen_figures.py` printed:
   ```
   error: academic/researcher/research.svg: the edge 'B' to 'B': the label 'an item unbuilt with no proof: sent back once, not reviewed, not one of the two returns' does not fit 104 px
   ```
   and exited 1.
   - **The limit.** The engine sets `MAX_LABEL_LINES = 5` and `LOOP_LABEL_WIDTH = 104` (`skills/code/handbook/templates/figures.py` lines 122 and 124). Its own `wrap` at that width gives the ruled label 6 lines: `['an item unbuilt', 'with no proof:', 'sent back once,', 'not reviewed,', 'not one of the', 'two returns']`.
   - **Labels measured with the same `wrap`.** "an item unbuilt with no proof: sent back once, not reviewed, not a return" fits in 5 lines. These three give 6 lines and do not fit:
     - "an item unbuilt with no proof: sent back once, not reviewed, not one of the 2 returns"
     - "an item unbuilt, no proof: sent back once, not reviewed, not one of the two returns"
     - "an item unbuilt with no proof: sent back once, unreviewed, not one of the two returns"
   - **The state left.** The two researcher labels stay at their step-1 text, so the script runs, exit 0, and `research.svg` and `revision.svg` match the script (`git diff --numstat` shows them as after step 1: 189, 177 and 309, 297).
   - **Options for the orchestrator to rule on.**
     - (a) The label "an item unbuilt with no proof: sent back once, not reviewed, not a return", which fits.
     - (b) Widen the paths to the engine and raise its loop limit.
4. **Behaviour 1, the effect on configured repositories.** Built in this report, under "Host- or user-visible changes", with the run that shows it. No file changes.

## DONE / NOT DONE

| Item | State | Proof |
|---|---|---|
| Finding 1, three versions raised | DONE | `grep -n 'version:'` printed `skills/ordo/ordo-init/SKILL.md:5:  version: "7.0.0"`, `skills/orchestration/plan-orchestration/SKILL.md:5:  version: "10.0.0"`, `skills/academic/researcher/SKILL.md:5:  version: "3.0.0"`. The old-value grep is quoted above |
| Finding 2, B and F edges to FU drawn | DONE, with the overlap handed back | `python3 docs/figures/gen_figures.py` exit 0. The SVG lines are quoted above |
| Finding 3, the researcher loop label | NOT DONE, handed back | the engine's error line, quoted above |
| Finding 4, the configured repositories | DONE | the run quoted under "Host- or user-visible changes" |
| Verify 1: sync_rules test | DONE | `sh skills/ordo/ordo-init/templates/sync_rules.test.sh 2>&1 \| tail -1` printed `PASS: sync_rules.py scratch tests` |
| Verify 1: glossary sync | DONE | `python3 skills/ordo/ordo-init/templates/sync_rules.py . --only glossary` printed `ok: the plan-terms block equals the template`, `exit 0` |
| Verify 1: character-set check over the 12 files of the brief and `skills/ordo/ordo-init/SKILL.md` | DONE | printed nothing, `charset exit 0` |
| Verify 2: old-phrase grep | DONE | printed nothing, `grep2 exit 1` |
| Verify 3: `grep -rl 'cannot be built as written' skills docs` | DONE | printed `skills/academic/researcher/SKILL.md`, `skills/academic/researcher/agents/research_builder_agent.md`, `skills/ordo/ordo-init/templates/shared-rules.md`, `skills/ordo/ordo-init/templates/plan-terms.md`, `skills/ordo/ordo-init/templates/docs/dev/change-standard.md`, `skills/orchestration/plan-orchestration/SKILL.md`, `docs/glossary.md`, `docs/roadmap.md`, `docs/dev/change-standard.md` |
| Verify 4: `git status --short` | DONE | 13 paths ` M`: the 12 of the brief and `skills/ordo/ordo-init/SKILL.md`. The ledger shows `?? .../agents/briefs/1-round-1.md` (the orchestrator's copy of the round's brief) and `?? .../agents/reviews/1-report.md`, and this report is written beside it. No other path |

## The terms

The round adds or changes no glossary term. The figure labels use "sent back" as a verb, as step 1 does in the researcher's text.

## Files with line counts (whole step, after the round)

| File | Lines now | `git diff --numstat` (added, removed) |
|---|---|---|
| `skills/ordo/ordo-init/SKILL.md` | 587 | 1, 1 |
| `skills/orchestration/plan-orchestration/SKILL.md` | 544 | 20, 6 |
| `skills/academic/researcher/SKILL.md` | 832 | 10, 5 |
| `docs/figures/gen_figures.py` | 2575 | 12, 2 |
| `docs/figures/orchestration/plan-orchestration.svg` | 107 | 104, 84 |
| `docs/figures/academic/researcher/research.svg` | 193 | 189, 177 |
| `docs/figures/academic/researcher/revision.svg` | 311 | 309, 297 |
| the other six files of the step | unchanged by the round | as in `1-report.md` |

## Judgment calls

- None in this round beyond the two hand-backs above, whose options are the orchestrator's to rule on.

## Host- or user-visible changes

- **Versions.** `plan-orchestration` goes from 9.0.1 to 10.0.0, `researcher` from 2.0.0 to 3.0.0, and `ordo-init` from 6.0.0 to 7.0.0.
- **`plan-orchestration.svg`.** Before: the stop "A finding that is the user's" was reached only from the report box. After: it is also reached from "Builder agent ..." and "Builder, resumed ...", each edge labelled "an item still unbuilt after it was sent back". At the first builder box that label overlaps the self-loop label, as handed back above.
- **Configured repositories.** Each repository set up by `/ordo-init` holds a shared-rules block and a plan-terms block that differ from the new templates. `sync_rules.py` exits 1 for it until `/ordo-init` syncs the two blocks, and so does its glossary sync where its verify list runs one. This was run on a scratch repository whose `CLAUDE.md` and `docs/glossary.md` hold the blocks of `git show HEAD:skills/ordo/ordo-init/templates/shared-rules.md` and `...plan-terms.md` (the templates at the base):
  - `python3 skills/ordo/ordo-init/templates/sync_rules.py <scratch>` exited 1, with diffs headed `--- CLAUDE.md (shared rules)` and `--- docs/glossary.md (plan terms)`, each against `+++ template`.
  - `python3 skills/ordo/ordo-init/templates/sync_rules.py <scratch> --only glossary` exited 1, with the diff headed `--- docs/glossary.md (plan terms)`.
  - Control: the same scratch repository with blocks copied from the new templates printed `ok: the shared-rules block equals the template` and `ok: the plan-terms block equals the template`, and exited 0.

## Anything in the round's brief that was wrong or impossible

- **Finding 3's label exceeds the drawing engine's limit for a loop label.** The engine allows 5 lines at 104 px, and the label wraps to 6. The evidence is the error line and the `wrap` output above.
- **Finding 2's edge from B to FU puts its label over the B self-loop label.** The engine places the loop labels after the edge labels without checking the two against each other, as cited above.
