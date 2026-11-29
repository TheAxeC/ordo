# Step 1, repair round 2

Ruling I of `plan.md`'s Rulings: a change `E<n>` of edit mode is made by a new op kind `replace_text`, whose new block `apply_tex_patch.py` builds itself, so that a change, like a gap, can alter no byte of its block other than the places of its old text. Step 1 is on main; this round works in a new worktree made from main's head, and its diff is read against that head.

The brief `agents/briefs/1.md` holds for this round unchanged: its rules, conventions, report shape, the rule that a shipped file names nothing private, and "Verify before you report" (the figure count is 15 files and `thirteen modes` stays). Rulings D1 to D17 and Open items A to G stand. In particular Open item G (1) stands: a file whose block holds both a gap marker and a change's old text still gets two patches in a row, and a block takes `fill_gap` ops only or `replace_text` ops only. `metadata.version` of `skills/academic/paper/SKILL.md` stays 5.1.0, since this plan has raised it once (`docs/dev/skill-layout.md`).

Each item is done in the code and the pages, never by a sentence that states a limit.

## What to build

1. `skills/academic/paper/templates/apply_tex_patch.py`: the op kind `replace_text`.
   - Fields: `op_id`, `kind`, `block_id`, `old_hash`, `old`, `new`, `roadmap_item_ids`, and an optional `rationale`, as the other kinds have.
   - `old` is a text that is not blank and holds no blank line. `new` is a text, empty allowed, that holds no blank line. A `replace_text` op takes no `new_text`.
   - The script finds every place the block holds `old` under the whitespace rule `fill_gap` uses for its marker (each run of whitespace in `old` matching a run of spaces and tabs with at most one line break), and builds the new block by splicing `new` over each such place, keeping every other byte of the block. The place replaced is the text as the block writes it, a line break inside it included.
   - Several `replace_text` ops may name one block, each with a different `old`, all built on the block as the manifest holds it. Two ops of one block whose places overlap are a `validation` problem naming both ops.
   - Validation problems, each naming the op and its reason, all listed, none of the ops applied: `old` missing, not a string, blank or holding a blank line; `new` missing, not a string or holding a blank line; a `new_text` on a `replace_text` op; a block that holds `old` 0 times; a block named by a `replace_text` op and by an op of another kind, `fill_gap` included.
   - The apply report and the self-check treat the built block, with every `replace_text` op of the block made, as each such op's new text, as for `fill_gap`.
   - A `replace_text` op does not count toward the block ratio of the structural flag, as a `fill_gap` op does not. The heading and section checks stay: a `replace_text` op that changes a `\section` title gets exit 3.
   - `--allowed-blocks` accepts the kind `replace_text` in its file.
   - The head docstring states all of it, and the docstring's list of `validation` problems and of the ratio rule names `replace_text`.
2. `skills/academic/paper/templates/apply_tex_patch.test.sh`: the cases below, each run first on the script as main holds it, its failing lines quoted in the report, then passing. The head comment names them.
3. `skills/academic/paper/SKILL.md`, `### edit`:
   - Item 3: the file of allowed blocks names `<block id> replace_text` on each block that holds a change's old text.
   - Item 5: the writer writes a `replace_text` op for each block a change reaches, with `old` and `new` as the edits file gives them. The bullet that a `replace_block` op keeps the block's line breaks goes, since the script keeps them.
   - Item 6: the allowed blocks of the change patch name `replace_text`. The sentence on when block ids stay is rewritten to what holds now, with the `n_blocks` check kept.
   - Item 7: an op adds a cite command when its `answer` or its `new` holds one that its `old` or its marker did not.
   - Every other sentence of `SKILL.md` that the new kind makes false, Steps 12's sentence on the cite commands of a `fill_gap` op's built block among them, names `replace_text` too.
   - Every bullet written holds one rule.
4. `skills/academic/paper/agents/draft_writer_agent.md`: "Paper's addition: the edit patch" gives a change one `replace_text` op on each block that holds its old text, `old` and `new` as the edits file gives them; two changes in one block are two ops, each naming its id; the bullets on retyping the block go. Rule 3's closed op vocabulary names `replace_text` in edit mode.
5. `skills/academic/paper/references/revision_patch_protocol.md`, "Paper's addition: the patch file" and its id table: the kind, its fields, its rule of one block, the ratio rule, and the row `E<n>` made by a `replace_text` op. `skills/academic/paper/agents/citation_compliance_agent.md`, "The incremental check": the new text of a `replace_text` op is the block the script built for it.
6. Every other page that names how a change is made: `docs/glossary.md` (**edit mode**), `docs/figures/gen_figures.py` (`paper_edit_graph()`, the writer's node, with `edit.svg` drawn again), `docs/dev/building.md` and `docs/dev/scripts.md` (the test's description), `README.md` where it names the op kinds. The builder greps `replace_block`, `fill_gap` and `new_text` across `skills/academic/paper/`, `docs/` and `README.md` and changes each sentence on the edit mode the new kind makes false, and names in the report each hit it left with the reason.
7. ADR 0062, status `proposed`: Decision 4 names `replace_text` on a block that holds a change's old text; Decision 5 states `replace_text` beside `fill_gap`, its fields, the splice and the ratio rule; Decision 6 has the writer write `replace_text` ops for changes; "Alternatives rejected" gains `replace_block` for a change, rejected because the writer retypes the whole block and the script cannot tell a stray change from the asked one. The Context bullet on `replace_block` stays true and stays.

## Cases

Each `apply_tex_patch.py` case is a test, run first on main's script before any change:

- `replace_text` with `old` `Example University`, `new` `Example Institute` on a block holding `J. Doe, Example University.`: exit 0, the output holds `J. Doe, Example Institute.`, every other byte of the file as it was.
- The same on a block that writes `Example` at a line's end and `University` at the next line's start: the place is replaced, line break included, every other byte as it was.
- `old` standing twice in one block: both places replaced.
- Two `replace_text` ops on one block with different `old`: both made, on the block as the manifest holds it.
- Two `replace_text` ops on one block whose places overlap (`Example University` and `University`): exit 2, the problem names both ops.
- `old` the block does not hold: exit 2, the problem names the op and the count 0.
- `old` blank, holding a blank line, or not a string; `new` holding a blank line or not a string; a `new_text` on the op: exit 2, each problem naming its reason.
- `new` empty: exit 0, the place removed, every other byte as it was.
- `old` holding a backslash, a brace or a quote, such as `\textbf{Doe}`: matched as written.
- A `replace_text` and a `fill_gap` on one block, and a `replace_text` and a `replace_block` on one block: exit 2, the problem names the block.
- A `replace_text` op that changes `\section{Methods}` to `\section{Method}`: exit 3, nothing written without `--acknowledge-structural`.
- `replace_text` ops on every block of a two-block file: no block-ratio flag, exit 0.
- `--allowed-blocks` with `B0002 replace_text` and a `replace_text` on B0002: applied; with `B0002 fill_gap` and a `replace_text` on B0002: exit 2, the kind not allowed.
- Every case of `1.md`, F1 to F12, G1 to G14, L1 to L6 and P1 to P11, passes after the change. L-cases that use `replace_block` as the edit mode's change are kept as cases of the kind check, and the report says which.

Read, not run:

- `### edit` items 3, 5, 6 and 7, the writer's edit section, the protocol and ADR 0062 name `replace_text` for a change, and nowhere in the edit mode's text does the writer retype a block for a change.
- The text on the other modes of a copied page is unchanged.

## Paths this round writes

- `skills/academic/paper/templates/apply_tex_patch.py`
- `skills/academic/paper/templates/apply_tex_patch.test.sh`
- `skills/academic/paper/SKILL.md`
- `skills/academic/paper/agents/draft_writer_agent.md`
- `skills/academic/paper/agents/citation_compliance_agent.md`
- `skills/academic/paper/references/revision_patch_protocol.md`
- `docs/glossary.md`
- `docs/figures/gen_figures.py`
- `docs/figures/academic/paper/edit.svg`
- `docs/dev/building.md`
- `docs/dev/scripts.md`
- `README.md`
- `docs/adr/0062-paper-s-edit-mode-fills-gaps-and-makes-stated-changes-by-a-patch-the-script-confines-to-the-blocks-the-session-finds.md`
- `.scratch/29-paper-edit/agents/reviews/1-report.md` (the report of this round, appended under "Repair round 2")

## Verify before you report

The checks of `1.md`'s "Verify before you report", over the files this round changes, from the worktree's root, with their lines quoted. Then `grep -n 'replace_block' skills/academic/paper/SKILL.md skills/academic/paper/agents/draft_writer_agent.md` quoted, each hit on the edit mode named with why it stays. The plan's whole verify list runs once, at landing on main.

The report of this round is appended to `.scratch/29-paper-edit/agents/reviews/1-report.md` in the worktree under "Repair round 2": the first run of every case on main's script, each item with its change, the grep of item 6 with each hit left and why, the checks' lines, and the host- and user-visible changes with their before and after.
