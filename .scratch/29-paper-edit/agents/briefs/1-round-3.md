# Step 1, repair round 3

Rulings K and L of `plan.md`'s Rulings. Edit mode uses the original `apply_tex_patch.py`: the draft writer writes a `replace_block` op for each paragraph a gap or a change reaches, and the script applies it as it applies every other mode's patch. The op kinds `fill_gap` and `replace_text` are removed, `--allowed-blocks` stays, `--marker` is removed from `anchorize_tex.py` and `--find` stays, and a paragraph that holds both a gap and a change gets one op in one patch.

The worktree holds main's state as the user left it: step 1's work uncommitted on top of 277c29c, committed in the worktree's branch only as the base of this round. 277c29c holds both scripts as they were before this plan. The brief `agents/briefs/1.md` holds for this round: its rules, conventions, report shape, the rule that a shipped file names nothing private, and "Verify before you report". Rulings D1 to D17, Open items A to F, G (2) and G (3) stand; G (1) and I are replaced by K and L. `metadata.version` of `skills/academic/paper/SKILL.md` stays 5.1.0 (`docs/dev/skill-layout.md`: a plan raises it once).

Each item is done in the code and the pages, never by a sentence that states a limit. A shortcut is a finding, and so is a narrower reading of an item.

## What to build

1. `skills/academic/paper/templates/apply_tex_patch.py`: the script as 277c29c holds it, plus `--allowed-blocks` and nothing else.
   - `fill_gap` and `replace_text` go, with every function, constant, check, docstring sentence and comment that serves only them: `is_gap_marker`, `marker_spans`, `fill_gap_problems`, `replace_text_problems`, `overlap_problems`, `built_block`, `BUILT`, `WHITESPACE`, the check of a built block that is blank or holds a blank line, and the exclusions of those kinds from the block ratio.
   - `--allowed-blocks <file>` stays as it is: the file's form, its usage errors with exit 2, the `validation` problems for an op on a block the file does not name and for an op of a kind its block's line does not name (with `--check-only` too), and no block-ratio flag for a patch applied with it, the heading and section checks kept.
   - The apply report is the original's: each op once, `chars_after` its `new_text`, the churn and the touched-block count as 277c29c computes them.
   - `git diff 277c29c -- skills/academic/paper/templates/apply_tex_patch.py` shows only the lines of `--allowed-blocks`: its argument, its reading of the file, its two validation problems, the ratio exemption, and the docstring's sentences on them. The report quotes that diff whole.
2. `skills/academic/paper/templates/apply_tex_patch.test.sh`: the cases P1 to P11 as 277c29c holds them, and the cases of `--allowed-blocks` (L1 to L6), each written with the kinds that remain. G1 to G15 and R1 to R14 go. The head comment names what the test now holds.
3. `skills/academic/paper/templates/anchorize_tex.py` and `anchorize_tex.test.sh`: the script as 277c29c holds it plus `--find` and nothing else. `--marker` goes with its argument, its usage errors, its docstring sentences and the cases F9, F11 and F12 or whatever cases test only it; the whitespace rule of `--find`, its other usage errors and its other cases stay. `git diff 277c29c` of the script is quoted in the report whole.
4. `skills/academic/paper/SKILL.md`, `### edit`:
   - Item 2 runs `--find` with a gap's whole left side or a change's old text, and no `--marker`.
   - Item 3: the file of allowed blocks names `<block id> replace_block` on each block that holds a gap's place or a change's old text. The sentence that a block holding both is named for its gap only goes.
   - Item 5: the writer writes one patch per file with one `replace_block` op for each block a gap or a change reaches, the block whole, with the gap's marker replaced by its answer and the change's old text replaced by its new text, every other character and the block's own line breaks kept. A block that holds several items gets one op naming every id it makes. The writer leaves a place where the old text stands only as part of something the change does not mean, such as a cite key that holds the old text, and names it in its final message. The bullets on `fill_gap`, `replace_text`, overlaps and a block left blank go, and so does the sentence that two changes in one block are two ops.
   - Item 6: the two-patch sequence for a block that holds a gap and a change goes. The blocks the run's patches changed, the `n_blocks` check and what follows a differing count stay; the sentence on why ids stay is rewritten to what holds for `replace_block` (a `new_text` with a blank line splits its block, which the count check finds).
   - Item 7: an op adds a cite command when its `new_text` holds one its old block did not.
   - Item 10: the lines on overlapping changes and on a change that would leave its block blank go; the line on a place the writer left stays, as item 5 now gives it.
   - Every other sentence of `SKILL.md` that names `fill_gap`, `replace_text` or `--marker` is rewritten to what holds, Steps 12's sentence on a `fill_gap` op's built block among them, and every bullet written holds one rule.
5. `skills/academic/paper/agents/draft_writer_agent.md`, "Paper's addition: the edit patch" and rules 3 and 5: the shape of item 5 above, with `replace_block` the only op kind of an edit patch other than `insert_after` on the `.bib`. `skills/academic/paper/references/revision_patch_protocol.md`, "Paper's addition: the patch file" and its id table: the kinds the script now has, the `G<n>` and `E<n>` rows made by `replace_block` ops, and no sentence on `fill_gap` or `replace_text`. `skills/academic/paper/agents/citation_compliance_agent.md`, "The incremental check": no sentence on a `fill_gap` or `replace_text` op's built block.
6. Every other page that names what goes: `docs/glossary.md` (**edit mode** and any other entry), `docs/figures/gen_figures.py` (`paper_edit_graph()` and any lane or note, with the figures drawn again), `docs/dev/building.md` and `docs/dev/scripts.md` (the two tests' descriptions and the two scripts' rows), `README.md`, `skills/academic/paper/references/mode_selection_guide.md` and `skills/academic/paper/agents/intake_agent.md`. The builder greps `fill_gap`, `replace_text`, `--marker`, `marker` and `occurrence` across `skills/academic/paper/`, `docs/` and `README.md`, changes each sentence on the edit mode that is now false, and names in the report each hit left with the reason.
7. ADR 0062, status `proposed`: Decision 3 without `--marker`; Decision 4 with `replace_block` the kind allowed on each block found; Decision 5 rewritten to the writer's `replace_block` op for a gap and for a change, the script unchanged but for `--allowed-blocks`; Decision 6 without the two-patch sequence; "Alternatives rejected" gains `fill_gap` and `replace_text`, the script building the block itself, rejected because the script then carries code the other modes do not use and a literal replace-all reaches places such as a cite key that the change does not mean, while the writer reads the paragraph and the run's word diff shows every change; the bullet that rejects a `"gap"` field because `fill_gap` makes a stray change impossible is rewritten or removed so that no sentence of the ADR still argues for `fill_gap`; Consequences names only `--allowed-blocks` and `--find` as what the scripts gain.

## Cases

Tests, each run on the worktree's tree before any change and again after:

- P1 to P11 of `apply_tex_patch.test.sh` pass before and after, and are byte for byte as 277c29c holds them.
- L1 to L6 pass after, each with the kinds that remain: an op of a kind its block's line does not name rejected (such as a `delete_block` on a block the file allows `replace_block` on); an op on a block the file does not name rejected; ops on the blocks and kinds the file names applied; no block-ratio flag with the file; `--check-only` with the file; the five malformed files as usage errors.
- The `--find` cases of `anchorize_tex.test.sh` that do not use `--marker` pass before and after; the cases of the original manifest (the ones 277c29c holds) are byte for byte as 277c29c holds them.
- A patch with a `fill_gap` or a `replace_text` op is rejected with "kind must be one of" after the change: a run quoted in the report, no kept test.

Read, not run:

- `git diff 277c29c` of each script holds only `--allowed-blocks` (`apply_tex_patch.py`) and only `--find` (`anchorize_tex.py`).
- No page of `skills/academic/paper/`, `docs/` or `README.md` names `fill_gap`, `replace_text` or `--marker` for the edit mode.
- `### edit`, the writer's page and ADR 0062 hold no two-patch sequence.
- The text on the other modes of a copied page is unchanged against 277c29c.

## Paths this round writes

- `skills/academic/paper/templates/apply_tex_patch.py`
- `skills/academic/paper/templates/apply_tex_patch.test.sh`
- `skills/academic/paper/templates/anchorize_tex.py`
- `skills/academic/paper/templates/anchorize_tex.test.sh`
- `skills/academic/paper/SKILL.md`
- `skills/academic/paper/agents/draft_writer_agent.md`
- `skills/academic/paper/agents/citation_compliance_agent.md`
- `skills/academic/paper/agents/intake_agent.md`
- `skills/academic/paper/references/revision_patch_protocol.md`
- `skills/academic/paper/references/mode_selection_guide.md`
- `docs/glossary.md`
- `docs/figures/gen_figures.py`
- `docs/figures/academic/paper/edit.svg`, `lifecycle.svg`, `run-folder.svg`
- `docs/dev/building.md`
- `docs/dev/scripts.md`
- `README.md`
- `docs/adr/0062-paper-s-edit-mode-fills-gaps-and-makes-stated-changes-by-a-patch-the-script-confines-to-the-blocks-the-session-finds.md`
- `.scratch/29-paper-edit/agents/reviews/1-report.md` (the report of this round, appended under "Repair round 3")

## Verify before you report

The checks of `1.md`'s "Verify before you report", over the files this round changes, from the worktree's root, with their lines quoted. Then `git diff 277c29c -- skills/academic/paper/templates/apply_tex_patch.py skills/academic/paper/templates/anchorize_tex.py` quoted whole, and `grep -rn 'fill_gap\|replace_text\|--marker' skills/academic/paper docs README.md` quoted, each hit named with why it stays. The plan's whole verify list runs once, on main, after the round is copied there.

The report of this round is appended to `.scratch/29-paper-edit/agents/reviews/1-report.md` in the worktree under "Repair round 3": the run of every case before the change, each item with its change, the two script diffs, the grep with each hit left and why, the checks' lines, and the host- and user-visible changes with their before and after.
