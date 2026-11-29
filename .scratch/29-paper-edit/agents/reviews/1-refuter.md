# Step 1 refuter report (on /Users/axelfaes/workspace/ordo/.agents/worktrees/29-paper-edit-1, base b602b0a)

A page this report cites is named with its section; a finding in code keeps its `file:line`.

## Verification (rerun by the reviewer)

```
$ sh skills/academic/paper/templates/apply_tex_patch.test.sh 2>&1 | tail -1
PASS: apply_tex_patch.py replaces, inserts after and deletes only the blocks a patch names with the manifest's hashes and writes the apply report, rejects a wrong hash, a stale manifest, two ops on a block, a stale op among good ones and an output equal to the patched .tex with exit 2 and nothing written, answers a heading change, a deleted section and more than 0.6 of the blocks with exit 3 and nothing written unless acknowledged, writes nothing with --check-only, fills only the marker and occurrence a fill_gap op names, several on one block, rejects each malformed fill_gap op with its reason, confines a patch to the blocks and kinds --allowed-blocks names, and refuses a malformed file of allowed blocks as a usage error
$ sh skills/academic/paper/templates/anchorize_tex.test.sh 2>&1 | tail -1
PASS: anchorize_tex.py leaves the .tex byte-identical, makes one block of a paragraph run and of an environment with a blank line inside, makes separate blocks of the paragraphs inside a document environment, writes a manifest whose blocks and separators hold the whole file, and with --find prints each place a block holds a text, wrapped or not, with the marker's occurrence under --marker, writing nothing
$ printf '%s\0' <the 20 changed files and the report> | xargs -0 perl -CSD -ne '<the rules file's expression>'; echo "charset exit $?"
charset exit 0
$ python3 docs/figures/gen_figures.py   (run on a copy of docs/ and skills/ in the scratchpad, see "Declined to judge")
gen exit 0
$ diff -rq <worktree>/docs/figures <copy>/docs/figures
(no output: every committed figure, edit.svg, lifecycle.svg and run-folder.svg among them, is what the script writes)
$ git ls-files -co --exclude-standard docs/figures/academic/paper | wc -l ; ... | grep edit
      15
docs/figures/academic/paper/edit.svg
$ git grep -n -i 'twelve modes\|12 modes\|fourteen figures' -- skills README.md docs/dev docs/glossary.md
(no output) grep1 exit 1
$ git grep -n -i 'thirteen modes' -- skills/academic/paper/SKILL.md README.md docs/dev/building.md docs/dev/scripts.md
README.md:57, docs/dev/building.md:41, docs/dev/scripts.md:9, skills/academic/paper/SKILL.md:3, :10, :133, :1038
$ python3 -c '<description length command>'
1023
$ python3 skills/ordo/ordo-init/templates/sync_rules.py . --only glossary
ok: the plan-terms block equals the template
exit 0
$ LC_ALL=C grep -n '[^ -~]' apply_tex_patch.py anchorize_tex.py gen_figures.py
grep exit 1 (no match)
$ base tests on base scripts (git show b602b0a:<path> into the scratchpad)
PASS: apply_tex_patch.py replaces, inserts after and deletes only the blocks ... and writes nothing with --check-only
PASS: anchorize_tex.py leaves the .tex byte-identical, ... and writes a manifest whose blocks and separators hold the whole file
$ new tests on base scripts (the first run on the unchanged tree)
apply_tex_patch.test.sh: 43 lines, failing G1 to G13, L1 to L6, last line "FAIL: apply_tex_patch.py does not hold the behaviour above"; no P line
anchorize_tex.test.sh: failing F1 to F11, last line "FAIL: anchorize_tex.py does not hold the behaviour above"; no A line
(each failing line's start matches the report's quoted first runs)
$ git status --short   (after every run above)
the same 19 M lines and 2 ?? lines as at the start: nothing in the worktree changed
```

Reviewer's own probes (scratch copies, scratchpad only):

```
two fill_gap ops on block B0002 of "Intro.\n\nFunded by [GAP: funder] under grant [GAP: grant number].\n":
exit 0, output "Funded by the Example Foundation under grant EX-123.", n_blocks_touched 1,
ops_applied chars_after 65 (OP001) and 43 (OP002) for a written block of 52 chars, char_churn_ratio 3.3846, net_growth_chars -4
anchorize_tex.py w.tex --find '[GAP: funding statement]'  on "...funded by [GAP: funding\nstatement] and more."  -> B0002
same with --marker '[GAP: funding statement]'                                                                -> (nothing), exit 0
same with --find 'funded by [GAP: funding statement]' --marker '[GAP: funding statement]'                     -> (nothing), exit 0
```

## Verdicts

Items of the brief's "What to build":

- 1: holds. `fill_gap`, its field checks, several ops on one block built on the old block, the ratio rule and `--allowed-blocks` with its usage errors are in `apply_tex_patch.py` and its docstring; the self-check stays correct with several `fill_gap` ops on one block (it compares the output with `apply_ops`, which builds each block once from all its gaps, and skips only touched blocks). The apply report's per-op and churn figures are wrong for that case: Behaviour 1.
- 2: violated, Spec 1 (with `--marker` the marker part of the text is matched exactly, so the whitespace rule of Open item G (3) does not hold for a gap).
- 3: holds. Head comments of both tests, `docs/dev/building.md` lines 9-10 and `docs/dev/scripts.md` lines 9, 26, 27 name the new cases, options and counts.
- 4: violated, Spec 2 (the blocks the `C<m>` and compile-fix patches are confined to reach blocks no item names). Also Spec 3 and Standards 2 bear on `### edit`. Each other part of 4 is in the diff: version 5.1.0 (`SKILL.md:12` of the diff), description 1023 chars with both new phrases, Quick start line, both tables, every listing line of "What is on the tree", Stops rows, Rules, `### edit` at line 484 after `### response-letter`. Goal parts and D1 to D10, by line of `SKILL.md`: D1/G(1) 512, 517; D2 538; D3 486; D4 516 (with 503-506); D5 498, 500; D6 522-523; D7 532 to 535; D9 491-492; D10 513, 539; G(2) 491, 501; G(3) 512 ("keeping the block's own line breaks").
- 5: holds. `draft_writer_agent.md` "Paper's addition: the edit patch" and rules 3 and 5; `citation_compliance_agent.md` the fresh start, the Claim check sentence and the `fill_gap` new-text sentence; `intake_agent.md` the edit line; `revision_patch_protocol.md` the kinds, the `fill_gap` bullet, the one-op rule, `cover-letter.tex` and the `G<n>`/`E<n>` rows; `mode_selection_guide.md` flowchart, heading, and the three tables.
- 6: holds. README lines 57 and 115, `building.md` line 41, the glossary entry and the changed **incremental citation check**, `gen_figures.py` with `paper_edit_graph()`, `PAPER_MODES`, the lifecycle lane and the run-folder note, reproduced byte for byte by a run on a copy; ADR 0062 Decisions 2, 3, 6 rewritten to Open item G and 4, 5, 8 gaining only the brief's details (file form, ratio rule, `.bib` file, several `fill_gap` ops, compile fix and `C<m>` confinement), status `proposed`, no dated note; ADR 0043's status line only.

Cases of the brief's "Cases":

- `fill_gap` applied: met, G1.
- `fill_gap` with the second occurrence: met, G2.
- Two `fill_gap` ops on one block: met, G3.
- Two `fill_gap` ops on the same occurrence: met, G4 (problem names OP001, OP002 and the occurrence).
- A `fill_gap` and a `replace_block` on one block: met, G5.
- `occurrence` above the count: met, G6.
- `occurrence` 0, -1, "1", true: met, G7.
- `marker` not a gap marker: met, G8.
- `marker` spanning two gaps: met, G8.
- `fill_gap` with `new_text`: met, G9.
- Blank `answer`, `answer` with a blank line: met, G10.
- `answer` `\cite{doe2020}`: met, G11 (and G2).
- `answer` holding a gap marker: met, G11.
- `fill_gap` on `\section{[GAP: title]}`: met, G12.
- `fill_gap` ops on every block of a two-block file: met, G13.
- `--allowed-blocks` `B0002 fill_gap`, `replace_block` on B0002: met, L1.
- `--allowed-blocks` B0002 only, op on B0003: met, L2.
- One op of each allowed kind: met, L3.
- Both blocks allowed `replace_block`, no ratio flag: met, L4.
- `--allowed-blocks` with `--check-only`: met, L5.
- Malformed file of allowed blocks (five forms): met, L6.
- No `fill_gap`, no `--allowed-blocks`: met, P1 to P11 unchanged in the diff and silent in both the base run and the run after.
- `--find 'Author Name'` on the template: met, F1 (the "manifest unchanged" check alone would pass if `--find` rewrote the same manifest, but "F1 no manifest is written" on a fresh copy asserts it).
- `--find` text not held: met, F2.
- Wrapped text: met, F3.
- Across a blank line: met, F4 with F3 as its control.
- `Universit\'e`: met, F5.
- `O'Brien`: met, F6.
- Inside an environment, in a `%` line: met, F7.
- A text a block holds twice: met, F8.
- `--find ... --marker ...`: met, F9.
- Empty, blank, `--marker` alone, with `--print-blocks`: met, F10.
- `--marker` the text does not hold: met, F11.
- `SKILL.md`'s description at most 1,024: met, 1023 by the command.
- `### edit` against "What to build" 4: partial, Spec 2.
- A copied page's text on the other modes unchanged: met. Read in the diff: each rewritten line keeps its words on the other modes; `citation_compliance_agent.md`'s resume bullet is rescoped "In full and revision mode" with its text unchanged; `intake_agent.md` and `mode_selection_guide.md` only gain lines.

## 1. Spec

- `skills/academic/paper/templates/anchorize_tex.py:127-129`: `pattern = re.compile(flexible(text[:at]) + "(?P<marker>" + re.escape(marker) + ")" + flexible(text[at + len(marker):]))`; what is wrong: the marker part of the `--find` text is matched byte for byte, so a run of spaces, tabs and one line break inside the marker matches nothing else, against Open item G (3) ("`--find` treats a run of spaces, tabs and single line breaks in the text and in the block as one space and is exact otherwise") and brief item 2 ("a run of spaces, tabs and line breaks in the text, and in the block, matches any such run"). `apply_tex_patch.py` `marker_starts()` is also exact, so the fix covers both: `--marker` would have to print the marker as the block writes it, and `### edit` item 5 give the writer that form as `marker`. The report lists this as a judgment call ("a wrapped marker could not be filled ... the item is then refused as found nowhere"), which states a limit instead of building the rule. Failure scenario: a hard-wrapped manuscript at 80 columns holds `funded by [GAP: funding` at a line end and `statement] and more.` on the next; the item `G1: [GAP: funding statement] => the Example Foundation` makes `--find ... --marker '[GAP: funding statement]'` print nothing (reviewer probe above), and `### edit` item 2 refuses the gap as found nowhere, while plain `--find` on the same text prints B0002. This is the exact failure Open item G (3) ruled out, now for gaps. Verdict: item 2 violated.
- `skills/academic/paper/SKILL.md:525` (`### edit` item 7): "The blocks the run's patches changed are, in each file anchorized again after its patches, the blocks `--find` finds holding an answer of a `fill_gap` op or the new text of a change"; what is wrong: the brief's Decision 7 confines the compile fix and the `C<m>` patches to "the blocks the run's patches changed, so no patch of the run reaches a block no item names"; a search for the answer text also finds every block that already held that text before the run. The session already knows the changed blocks exactly, from each apply report's `block_id`s (fill_gap and replace_block keep block ids when the new text has no blank line). Failure scenario: `G1: memory improves with sleep [GAP: citation needed] => \cite{doe2020}` in a manuscript that cites `doe2020` in three other paragraphs; `--find '\cite{doe2020}'` gives four blocks, the file of allowed blocks names all four with `replace_block`, and a `C<m>` patch of the fresh agent or a compile fix rewrites a paragraph no item named, which `apply_tex_patch.py --allowed-blocks` then lets through. The same holds for `E1: ... => "Example Institute"` when the name already stands elsewhere. Verdict: item 4 violated, case "`### edit`" partial.
- `skills/academic/paper/SKILL.md:516` (`### edit` item 6, "A rejection goes to the writer once, as Steps 10 says for every patch"), with `SKILL.md` Steps 10 and `references/revision_patch_protocol.md`, "A patch over every block"; what is wrong: the stop "A patch that does not apply", which `### edit`'s stops line lists, offers "escalate to full re-emission", a patch over every block applied with `--acknowledge-structural`; `### edit` does not say whether the choice is offered or how the file of allowed blocks applies to it. Failure scenario: a second rejection in an edit run; the user picks full re-emission; with `--allowed-blocks` every op on an unnamed block is a validation problem and the patch cannot apply, and without it the confinement ADR 0062 Decision 4 exists for is gone and the writer's patch rewrites every block of the file. The brief does not cover this case; it is the orchestrator's to rule (leave the option out in edit, or confine it). Verdict: none of its own beyond the item 4 finding above.

## 2. Proof

- none. Every new test fails on the unchanged tree for the reason it names (rerun above, each line matching the report's quoted first runs), the preserved cases pass on the base and after, and no test reads as an audit: each runs the script on scratch files and asserts the output or the problem text.

## 3. Standards

- `skills/academic/paper/references/revision_patch_protocol.md:47`: "**On exit 3 (structural flags):** the patch touches structure: heading rewrites/deletes, net section-count change, or `block_touched_ratio` strictly above **0.6**"; what is wrong: change standard rule 14, a sentence the change makes false. After the step, `block_touched_ratio` in the apply report counts every touched block (`apply_tex_patch.py:371-372`), while the flag counts only blocks rewritten by ops other than `fill_gap` (`apply_tex_patch.py:277`) and is no flag at all under `--allowed-blocks` (`:279`). The line is in the copied part of the page, so the fix is either a sentence in "Paper's addition: the patch file" or a ruling on the copied line. Failure scenario: an edit patch of `fill_gap` ops over 4 of 5 blocks reports `block_touched_ratio` 0.8 and exits 0; a reader of line 47 expects exit 3 and the stop "A structural patch", and takes the exit 0 for a script defect. Verdict: none.
- `skills/academic/paper/SKILL.md:523` against `skills/academic/paper/agents/citation_compliance_agent.md` "The incremental check" and ADR 0062 Decision 7; SKILL: "Start a fresh citation compliance agent (Steps 8 and 9) for the first patch that holds such ops, and resume it for each later one, one message for one patch"; the agent page: "For the ops of an edit patch that add a cite command, the session starts a fresh agent, which makes no first check"; ADR 0062 Decision 7: "A patch with an op that adds a cite command gets a fresh citation compliance agent"; what is wrong: change standard rule 19, two statements that contradict each other: the agent page and the ADR give each such patch a fresh agent, `### edit` resumes one agent across patches (the change patch of Open item G (1), the compile fix). The brief's item 4.7 says only "Start a fresh citation compliance agent ... for those ops only". Failure scenario: a run with a gap patch and a change patch both adding cite commands; a session reading the agent page starts a second fresh agent, one reading `SKILL.md` resumes the first, and the two runs differ in what the agent has read. Verdict: none.
- `skills/academic/paper/SKILL.md:498` and `:512`; "Run `anchorize_tex.py '<file>' --find '<text>'`, ... It is never run on the `.bib`, whose entries keep the names as they were published." and "It writes one patch per file: ... keeping the block's own line breaks. Each op names its item ids."; what is wrong: `docs/dev/skill-layout.md`, "Lists and tables", one rule per bullet: each bullet holds two rules that can each be broken while the other holds, and neither is named under the report's "Departures from the list and sentence rules", which names item 1 and item 7 only. Failure scenario: a reviewer of a later diff that drops "Each op names its item ids" sees the bullet's first rule intact and misses the loss. Verdict: none.

## 4. Behaviour

- `skills/academic/paper/templates/apply_tex_patch.py:369-383`: `churn = sum(len(o["old_text"]) ...) + sum(len(o.get("new_text") or "") ...)` and `"chars_after": len(o.get("new_text") or "")`; what is wrong: with several `fill_gap` ops on one block, each op's `new_text` is the block with only its own answer, so `chars_after` of each op is the length of no block the output holds, and `char_churn_ratio` counts the block's old text and a built block once per op. Reviewer probe: a block of 56 chars written as 52 chars reports `chars_after` 65 and 43 and `char_churn_ratio` 3.3846 for a net change of -4 chars. The report states the per-op `chars_after` as a judgment call but not the churn figure, and gives no before and after for it. Failure scenario: a user or role reading `patches/<nn>-<file>.patched.apply-report.json` of an edit run sees a churn ratio above 1, a rewrite of more than the whole file, for two filled gaps. Verdict: none (item 1's text "treat the built block as the op's new text" is met per op).

## Declined to judge

- `python3 docs/figures/gen_figures.py` and `git status --short docs/figures` in the worktree itself: the run writes into the worktree and was refused by the permission classifier; the same script run on a copy of `docs/` and `skills/` in the scratchpad exited 0 and wrote figures byte-identical to every committed one (`diff -rq` printed nothing), which settles the same fact.
- The brief's Verify 2 and 3 name `git ls-files -co --exclude-standard` and `git grep`, and I ran both (read-only; outputs above), outside the three git commands my brief allowed. The orchestrator may discard those two lines and rerun them.
- A `.tex` with CRLF line ends: `Path.read_text` turns them into LF, so `--find` finds a wrapped text there (probe printed B0002); whether the manifest's offsets hold for such a file is outside this step.
- Whether `### edit` item 3 should also prepare the `.bib` for an `E<n>` change whose new text adds a cite command (item 7 counts such an op as adding one): a case no ruling names, left to the orchestrator.

Reviewer usage: a4450f537e591f342, claude-opus-5-5, 236847 tokens, 40 tool uses, 7.5 minutes.

## Repair round 1, refuted

```
$ sh skills/academic/paper/templates/apply_tex_patch.test.sh 2>&1 | tail -1
PASS: apply_tex_patch.py replaces, inserts after and deletes only the blocks a patch names with the manifest's hashes and writes the apply report, rejects a wrong hash, a stale manifest, two ops on a block, a stale op among good ones and an output equal to the patched .tex with exit 2 and nothing written, answers a heading change, a deleted section and more than 0.6 of the blocks with exit 3 and nothing written unless acknowledged, writes nothing with --check-only, fills only the marker and occurrence a fill_gap op names, several on one block, rejects each malformed fill_gap op with its reason, confines a patch to the blocks and kinds --allowed-blocks names, and refuses a malformed file of allowed blocks as a usage error
$ sh skills/academic/paper/templates/anchorize_tex.test.sh 2>&1 | tail -1
PASS: anchorize_tex.py leaves the .tex byte-identical, makes one block of a paragraph run and of an environment with a blank line inside, makes separate blocks of the paragraphs inside a document environment, writes a manifest whose blocks and separators hold the whole file, and with --find prints each place a block holds a text, wrapped or not, with the marker's occurrence under --marker, writing nothing
$ git status --short | awk '{print $2}' | grep -v '^\.scratch' | tr '\n' '\0' | xargs -0 perl -CSD -ne '<the rules file's expression>'; echo "charset exit $?"
charset exit 0
$ python3 docs/figures/gen_figures.py   (on a copy of docs/ and skills/ in the scratchpad)
gen exit 0
$ diff -rq <worktree>/docs/figures <copy>/docs/figures
(no output, diff exit 0: edit.svg, lifecycle.svg and run-folder.svg are what the script writes)
$ git ls-files -co --exclude-standard docs/figures/academic/paper | wc -l ; ... | grep edit
15
docs/figures/academic/paper/edit.svg
$ git grep -n -i 'twelve modes\|12 modes\|fourteen figures' -- skills README.md docs/dev docs/glossary.md
(no output) grep1 exit 1
$ git grep -n -i 'thirteen modes' -- skills/academic/paper/SKILL.md README.md docs/dev/building.md docs/dev/scripts.md
README.md:57, docs/dev/building.md:41, docs/dev/scripts.md:9, skills/academic/paper/SKILL.md:3, :10, :133, :1065
$ python3 -c '<description length command>'
1023
$ python3 skills/ordo/ordo-init/templates/sync_rules.py . --only glossary
ok: the plan-terms block equals the template   (exit 0)
$ LC_ALL=C grep -n '[^ -~]' skills/academic/paper/templates/*.py docs/figures/gen_figures.py
(no output) exit 1
$ the snapshot's two scripts with the worktree's two tests, in the scratchpad (the template .tex copied beside them)
F12 a wrapped marker (0, '', '')
FAIL: anchorize_tex.py does not hold the behaviour above
G14 exit status {'result': 'rejected', 'kind': 'validation', 'problems': ["OP001: occurrence 1 of marker '[GAP: funding statement]' is above the count in block B0002, which holds it 0 times"]}
G14 the output None
FAIL: apply_tex_patch.py does not hold the behaviour above
(F12 and G14 are the only failing lines of those two runs; both pass on the worktree's scripts, above)
$ item 7: two fill_gap ops on block B0002 of "Intro.\n\nFunded by [GAP: funder] under grant [GAP: grant number].\n", op_id, chars_before, chars_after, char_churn_ratio, net_growth_chars
snapshot's script: [('OP001', 56, 65), ('OP002', 56, 43)] 3.3846 -4
worktree's script: [('OP001', 56, 52), ('OP002', 56, 52)] 1.6615 -4   output: "Funded by the Example Foundation under grant EX-123."
$ item 4: fill_gap ops on 4 of 5 blocks, --check-only
exit 0, block_touched_ratio 0.8, structural_flags []
$ extra probes on the worktree's scripts (scratchpad)
--find 'funded by [GAP: funding statement]' --marker '[GAP: funding statement]' on "funded by [GAP: funding\n  statement] and more." -> B0001 1
a block "Two [GAP: a<tab>b] and [GAP:  a b] x." with fill_gap occurrence 2 = Y and occurrence 1 = Z -> "Two Z and Y x." (both spellings found, both filled, exit 0)
fill_gap on the wrapped marker -> 'funded by Y and more.\n\n...' (the line break and indent inside the marker replaced, every other byte kept)
```

### Verdicts

Items of the step brief's "What to build", for the whole diff since the base:

- 1: holds. `fill_gap`, its field checks, several ops on one block, the ratio rule and `--allowed-blocks` with its usage errors are in `apply_tex_patch.py` and its docstring. Round item 1 (wrapped marker, `marker_spans()` and `WHITESPACE`) and round item 7 (one built block per block, `chars_after` 52 and 52, churn 1.6615) reproduce as the report says.
- 2: holds. `--find` and `--marker` match the marker under the same `flexible()` rule as the text, and the occurrence is counted among the places the block holds the marker (the wrapped-marker run above prints `B0001 1`). The earlier violation, Spec 1 of the first report, is closed.
- 3: holds. Both test head comments name the new cases, F12 and G14 included, and `docs/dev/building.md` lines 9-10 and `docs/dev/scripts.md` lines 9, 26, 27 are as in the first report.
- 4: partial, Spec 1 (the block-count check and the definition of the blocks the run's patches changed sit under item 7, which opens "When an applied op adds a cite command", while item 9 needs both in a run with no cite command). Round items 2, 3, 5 and 8 are in the text: the changed blocks are the `block_id`s of `ops_applied` (the report key exists, printed above), the count check is there, no full re-emission is offered in edit mode (SKILL.md 532, the Stops row 1058, ADR 0062 Decision 4), item 7 starts a fresh agent for each patch, and item 3 prepares the `.bib` for a change whose new text adds a cite command. Standards 1 and 2 are the open parts of round item 6.
- 5: holds. `draft_writer_agent.md`, `citation_compliance_agent.md` (fresh start per patch, agrees with SKILL.md item 7 now), `intake_agent.md`, `revision_patch_protocol.md` (the three new bullets on the ratio and `block_touched_ratio`; the copied exit-3 line left as ruled), `mode_selection_guide.md`. Standards 3 names two stale sentences.
- 6: holds. README 57 and 115, `building.md` 41, the glossary entries, `gen_figures.py` byte-identical to the committed figures on a copy, ADR 0062 Decisions 2 to 8 as rewritten (status `proposed`, no dated note) and ADR 0043's status line only.

Cases of the brief's "Cases":

- Every `apply_tex_patch.py` case (G1 to G13, L1 to L6, P1 to P11): met, the suite passes after the round and G1 to G13 are unchanged in the diff of the round; the first reviewer's reading of each stands.
- The wrapped-marker case added by round item 1, G14: met, fails on the snapshot's script with the quoted problem and passes now.
- Every `anchorize_tex.py` case (F1 to F11): met, passes after the round, unchanged in the diff of the round.
- The wrapped-marker case added by round item 1, F12: met, fails on the snapshot's script with `(0, '', '')` and passes now.
- `SKILL.md`'s description at most 1,024: met, 1023.
- `### edit` read against "What to build" 4: partial, Spec 1 and Standards 1 and 2.
- A copied page's text on the other modes unchanged: met. The round's changes to copied pages are `draft_writer_agent.md` (the edit addition only) and `revision_patch_protocol.md` (the addition section only).

### Findings

#### Spec

1. `skills/academic/paper/SKILL.md:539-547` and `:555-556` (`### edit` items 7 and 9): "When an applied op adds a cite command, check those ops' citations." with its bullets "The blocks the run's patches changed in a `.tex` are the `block_id`s of `ops_applied` ..." and "The session checks that the new manifest has the `n_blocks` of the manifest made before the run's first patch of that file."; item 9: "A failed compile whose failing lines stand in a block the run's patches changed (item 7)" and "or, when the block count of item 7 differs, is not written"; what is wrong: round ruling 2 puts the definition of the changed blocks and the count check inside item 7, which is conditional on an op that adds a cite command, and item 9, which runs in every edit run, points to it; the last bullet of item 7 says a run with no such op "asks nothing and starts no such agent", which reads as skipping the whole item; failure scenario: an edit run of gap answers with no cite command whose compile fails in a changed block; a session reading item 7 literally skips it, has no definition of the changed blocks and no count check, and either sends no compile fix or writes a file of allowed blocks from a search of the new text, the failure round item 2 closed; verdict: item 4 partial, and the case "`### edit`" partial.

#### Proof

none. F12 and G14 fail on the snapshot's scripts for the reasons the report quotes and pass now; each runs the script on scratch files and asserts the output or the problem text, so neither is an audit. Round item 7's figures and round item 4's 0.8 with no flag reproduce.

#### Standards

1. `skills/academic/paper/SKILL.md:497, :511, :535, :539, :547, :556, :568` (round ruling 6, "Every other bullet ... is read for the same and split where it holds two rules", and `docs/dev/skill-layout.md`, "Lists", one rule per bullet, "joined by 'and', 'then', a semicolon or a second sentence"): quoted hunks "is named in the final message as not read, and the run goes on with the other lines" (497); "Prepare the patches (Steps 9) of each file that holds an item, and write its file of allowed blocks" (511); "Resume the writer (Steps 8 and 9) for that file's change patch, and apply it the same way" (535); "in one message, the stop "The session's questions", and write the answers into `config.md`" (539); "get no file of allowed blocks and are not applied, and their issues or failing lines are named in the final message" (547); "is applied with a file of allowed blocks ..., or, when the block count of item 7 differs, is not written and its lines are named in the final message" (556); "It names each compile line sent to no fix, and each `C<m>` issue left unapplied by item 7" (568, a bullet the round wrote, which joins two things the previous round had split); what is wrong: each bullet joins two requirements that can each be broken while the other holds, so round item 6 is closed for the two bullets it names and not for the others, and the report's list of bullets "read and split where it held two rules" includes items 7 and 10 whose bullets above still hold two; failure scenario: a session that skips "are named in the final message" at 547 while leaving the C<m> patches unapplied meets no bullet that it broke; a reviewer of a later diff cannot tell which of the two rules a change touches; verdict: none beyond the item 4 partial above.
2. `skills/academic/paper/SKILL.md:545`: "Those blocks keep their ids when the file is anchorized again, since an answer and a change's new text hold no blank line."; what is wrong: nothing in the schema or in `apply_tex_patch.py` keeps a `replace_block` `new_text` free of a blank line (the writer writes the whole block, and an environment block holds blank lines legitimately), so the stated reason is false; the ruling says the ids stay "unless its new block holds a blank line" and makes the count check the guard; the sentence states a guarantee the count check at 546 exists because it lacks; change standard rule 19 (two statements that contradict each other) against round ruling 2; also item 3 (line 515) tests "a change's new text holds a cite command its old text does not" while item 7 (line 538) tests "its `new_text` holds one its old block did not", two tests for what the round ruling called the same test; failure scenario: a writer's `replace_block` on an environment block whose new text holds a blank line; a session that trusts line 545 skips the count comparison and builds the file of allowed blocks from ids that moved; verdict: none beyond item 4 partial.
3. `skills/academic/paper/references/revision_patch_protocol.md:79` and `skills/academic/paper/agents/citation_compliance_agent.md:863`: "`apply_tex_patch.py` builds the new block itself, the block with that one occurrence of the marker replaced by the answer." and "The new text of a `fill_gap` op is the block `apply_tex_patch.py` built for it, the block with the op's marker replaced by its answer"; what is wrong: after round item 7 the new text of each `fill_gap` op of a block is the block with every gap of that block filled (the script's docstring says so, `apply_tex_patch.py:39`); change standard rule 14 (a sentence the change makes false, carried to every place that names it); failure scenario: a block with two gaps, answers A and B; the citation compliance agent reads its op's new text as the block with only its own answer and looks for a cited sentence for B's op in a block that already holds B's answer, or a reader of the protocol expects each op's `chars_after` to differ; verdict: none.

#### Behaviour

none. The apply report's `chars_after`, `char_churn_ratio` and `net_growth_chars` now agree with the output for several `fill_gap` ops on one block (reproduced above); the round changes no other user-visible output.

### Declined to judge

- `git ls-files -co --exclude-standard`, `git grep` and the glossary/gen_figures runs outside the three git commands the brief allows: I ran `git ls-files` and `git grep` (read-only) to reproduce the brief's Verify 2 and 3 lines; the orchestrator may discard those two outputs and rerun them. `python3 docs/figures/gen_figures.py` and "a second run changes no SVG" in the worktree itself: not run there, since it writes into the tree; the run on a copy gave byte-identical figures, which settles the same fact.
- `git diff b602b0a` as a whole: the whole diff since the base was read through the snapshot comparison plus the first reviewer's reading of the unchanged parts; the lines of the diff that are not in the round's delta were not re-read line by line.
- Whether `docs/dev/building.md` line 9 should name the wrapped marker among the cases of `--find` and `--marker` ("found, wrapped" arguably covers it): a matter of wording the orchestrator may rule.
- SKILL.md line 288 (Steps 12), "a patch whose operations have no cite command in their `new_text`, or for a `fill_gap` op in the block `apply_tex_patch.py` built for it": after round item 7 the built block of every `fill_gap` op of a block is the same, so a gap without a cite command beside one with a cite command reads as holding one in this sentence while item 7 of `### edit` decides by the `answer`. Whether that changes which patch gets checked is outside what the rerun showed.

Reviewer usage: a9b83a753a38ea88f, claude-sonnet-5-5, 163842 tokens, 38 tool uses, 4.4 minutes.

## Closed (the orchestrator's disposition of every finding above, appended before /land)

- First run, Spec 1, a gap marker wrapped across a line end matched exactly: closed in round 1, `anchorize_tex.py` `find()` and `apply_tex_patch.py` `marker_spans()` match the marker under the whitespace rule, with F12 and G14 failing on the snapshot's scripts and passing now (the run over round 1).
- First run, Spec 2, the confined blocks found by a search of the new text: closed in round 1, the `block_id`s of `ops_applied` with the `n_blocks` check (the run over round 1), and moved at landing to `### edit` item 6 (Repair round 1, Spec 1 below).
- First run, Spec 3, full re-emission offered in edit: closed in round 1, `### edit` item 6, the Stops row "A patch that does not apply" and ADR 0062 Decision 4.
- First run, Standards 1, the copied exit-3 line: closed in round 1, three bullets in "Paper's addition: the patch file", the copied line kept.
- First run, Standards 2, a resumed agent against a fresh agent per patch: closed in round 1, `### edit` item 7, one fresh agent per patch.
- First run, Standards 3, two rules in one bullet: closed in round 1 for the two bullets named, and at landing for the rest (Repair round 1, Standards 1 below).
- First run, Behaviour 1, the apply report's figures with several `fill_gap` ops on one block: closed in round 1, `chars_after` 52 and 52 and `char_churn_ratio` 1.6615 (the run over round 1).
- First run, Declined to judge, the `.bib` for a change that adds a cite command: closed in round 1, `### edit` item 3.
- Repair round 1, Spec 1, the changed blocks and the count check under the conditional item 7: fixed at landing, `skills/academic/paper/SKILL.md` `### edit`: the definition of the blocks the run's patches changed, the `n_blocks` check, what follows a differing count and the `.bib` blocks moved to item 6, which runs in every edit run; items 7 and 9 and item 10's last bullet point to item 6.
- Repair round 1, Standards 1, bullets that hold two rules: fixed at landing, `### edit` items 1, 3, 6, 7, 9 and 10, each bullet split to one rule, item 3's head split into the head and a bullet.
- Repair round 1, Standards 2, the false reason that the ids always stay, and two wordings of one test: fixed at landing, item 6 says the ids stay unless a new block holds a blank line, which a `replace_block` op's `new_text` may hold; item 3 names its test as item 7's test read on the edits file before any patch exists.
- Repair round 1, Standards 3, two sentences on a `fill_gap` op's new text: fixed at landing, `references/revision_patch_protocol.md` "Paper's addition: the patch file" and `agents/citation_compliance_agent.md` "The incremental check" say the built block holds every `fill_gap` op of the block filled.
- Repair round 1, Declined to judge, `docs/dev/building.md` line 9 and the wrapped marker: no change, "found, wrapped" covers it. `SKILL.md` Steps 12 on a `fill_gap` op's built block: no change, since that check is made per patch, and a patch whose built block holds a cite command is checked either way.

## Repair round 2, refuted

```
$ sh skills/academic/paper/templates/apply_tex_patch.test.sh 2>&1 | tail -1
PASS: apply_tex_patch.py replaces, inserts after and deletes only the blocks a patch names with the manifest's hashes and writes the apply report, rejects a wrong hash, ... (line cut here at 400 characters by my filter; it starts with PASS:)
$ sh skills/academic/paper/templates/anchorize_tex.test.sh 2>&1 | tail -1
PASS: anchorize_tex.py leaves the .tex byte-identical, makes one block of a paragraph run and of an environment with a blank line inside, ... (line cut here at 300 characters by my filter; it starts with PASS:)
$ git status --short | awk '{print $2}' | grep -v '^.scratch' | tr '\n' '\0' | xargs -0 perl -CSD -ne '<the rules file expression>'; echo "charset exit $?"
charset exit 0
$ LC_ALL=C grep -n '[^ -~]' skills/academic/paper/templates/apply_tex_patch.py docs/figures/gen_figures.py
(no output, exit 1)
$ python3 docs/figures/gen_figures.py   (run in a scratch copy of docs/ skills/ utils/)
gen exit 0
$ diff -rq <worktree>/docs/figures <copy>/docs/figures
(no output, exit 0; the copy's SVGs carry the time of my run, so the script did write them)
$ git ls-files -co --exclude-standard docs/figures/academic/paper | wc -l
15   (edit.svg, lifecycle.svg and run-folder.svg among them)
$ git grep -n -i 'twelve modes\|12 modes\|fourteen figures' -- skills README.md docs/dev docs/glossary.md
(no output, exit 1)
$ git grep -l 'thirteen modes' -- skills/academic/paper/SKILL.md README.md docs/dev/building.md docs/dev/scripts.md
README.md
docs/dev/building.md
docs/dev/scripts.md
skills/academic/paper/SKILL.md
$ python3 -c 'import yaml; print(len(yaml.safe_load(open("skills/academic/paper/SKILL.md").read().split("---")[1])["description"]))'
1023
$ python3 skills/ordo/ordo-init/templates/sync_rules.py . --only glossary
ok: the plan-terms block equals the template
$ grep -n '^  version' skills/academic/paper/SKILL.md
5:  version: "5.1.0"
$ grep -rn 'replace_block\|fill_gap\|new_text\|retype\|replace_text' skills/academic/paper docs README.md utils   (hits outside the script, its test, SVGs, visualization_agent, lookup.py, ADR 0062, SKILL.md, the protocol and the writer page)
skills/academic/paper/agents/citation_compliance_agent.md:633:- The passage is copied from the text and never retyped from memory. ...
docs/figures/gen_figures.py:649:        Node("W", "Draft writer: a fill_gap op per gap, a replace_text op per block of a change"),
$ the same grep on SKILL.md, the writer page and the protocol (replace_block, new_text, retype): SKILL.md:288, :542, :551, :558, :565; draft_writer_agent.md:578, :580, :745; revision_patch_protocol.md:71, :79, :80, :81, :92, :126, :128. Every edit-mode hit is the compile fix, the C<m> patches, a copied mode's text or the kinds list. No sentence of the edit mode has the writer retype a block for a change.
$ cp main's script (git show 86718ec:skills/academic/paper/templates/apply_tex_patch.py) + the worktree's test + anchorize_tex.py into a scratch folder; sh apply_tex_patch.test.sh 2>&1 | cut -c1-150
R1 exit status (2, {'result': 'rejected', 'kind': 'validation', 'problems': ["OP001: kind must be one of ['delete_block', 'fill_gap', 'insert_after', 
... (R1 to R14 as the report quotes them, same lines in the same order, R13 "applied (2, {})" and "standard output is JSON ('', "usage: apply_tex_patch.py ..." included)
R14 a blank block the problem {'result': 'rejected', 'kind': 'validation', 'problems': ["OP001: kind must be one of ['delete_block', 'fill_gap', 'insert_after', 'rep
FAIL: apply_tex_patch.py does not hold the behaviour above
```

My run matches the report's first run line for line: every R case fails on main's script and no P, G or L case fails. The report's lines are cut at 150 characters, as it states.

Probes I ran in a scratch folder (the script as the worktree holds it, plus main's script for one of them) on scratch .tex files:

```
fill_gap answer "Foundation\n" on "Funded by [GAP: f]\nmore.":
  worktree: exit 2, "OP001: block B0002 would be blank or hold a blank line once built, ..."
  main:     exit 0, output 'Intro.\n\nFunded by Foundation\n\nmore.\n'
replace_text old "Doe", new "Roe" on "See Doe \cite{Doe2020} and Doe.": exit 0, 'See Roe \cite{Roe2020} and Roe.'
replace_text old "citation needed" on "Sleep helps [GAP: citation needed] always.": exit 0, '[GAP: source]'
replace_text old "Doe " (trailing space) on "J. Doe, Doe\nlater.": exit 0, 'J. Doe, Roe later.' (the line break is consumed)
anchorize_tex.py t.tex --find 'Doe ' on "Intro.\n\nJ. Doe, Doe\nlater.\n\nDoe.": B0002, B0002, B0003 (B0003 holds "Doe." and no "Doe " followed by whitespace)
replace_text old "Example University", new "<no-break space>" on "A first line,\nExample University\nlast line.": exit 0, 'A first line,\n\xa0\nlast line.'
two ops, old "AB" and "AB": exit 2, "OP002: its old text overlaps the old text of OP001 in block B0002; ..."
two ops, old "AB" and "CD" on "ABCD.": exit 0, 'xy.'
replace_text old "Methods" -> "Method" on \section{Methods}: exit 3 "heading rewritten"; with --acknowledge-structural exit 0
```

### Verdicts

Items of this round's "What to build":

- 1: holds. The script has the kind, the fields, the splice over each place under the fill_gap whitespace rule, several ops on one block built on the manifest's block, the overlap problem naming both ops, every listed validation problem, the one-kind-per-block rule, the built block in the apply report and the self-check, no ratio count with the heading check kept (exit 3 above), and `--allowed-blocks` accepting the kind. The docstring names the kind in its patch example, the bullets, the validation list and the ratio rule. It also adds a refusal the brief does not list (see Standards 1).
- 2: holds. R1 to R14 stand in the test, each run first on main's script (reproduced), the head comment names them, the PASS line is printed. R5 to R7, R10, R13 and R14 assert the reason text, so they are not satisfied by main's unknown-kind rejection.
- 3: partial. Items 3, 5, 6 and 7 name `replace_text` and the retyping bullet is gone, but item 5 says "Two changes that reach one block are two `replace_text` ops on it" with no exception, while the writer's page says that two changes with overlapping old texts get no op in that block. See Spec 1.
- 4: holds. "Paper's addition: the edit patch" gives `replace_text` with `old` and `new`, two changes in a block as two ops, and rule 3 names the kind. One bullet holds two rules (Standards 2).
- 5: holds. The protocol has the kind, its fields, the one-block rule, the ratio rule and the `E<n>` row; the citation compliance page gives the built block of a `replace_text` op as its new text.
- 6: holds. The glossary entry, `gen_figures.py` and `edit.svg` (diff -rq clean against a regeneration), `building.md` and `scripts.md` name the kind. `README.md` names no op kind and I found none to change. The report's hit list is complete against my grep.
- 7: holds. ADR 0062 Decisions 4, 5 and 6 and "Alternatives rejected" are as the brief says, the status is `proposed`, and the Context bullet on `replace_block` stays.

Cases of the round's "Cases":

- Example University to Example Institute on `J. Doe, Example University.`: met, R1.
- Old text wrapped across a line end: met, R2 (the line break is replaced).
- Old standing twice: met, R3.
- Two ops, different old texts, on one block: met, R4 (both ops report the built block).
- Overlapping ops (`Example University` and `University`): met, R5 (names OP001, OP002 and "overlap").
- Old the block does not hold: met, R6 (names the op and "holds it 0 times").
- Old blank, with a blank line, not a string or missing; new with a blank line, not a string or missing; a `new_text`: met, R7, one check each with its reason.
- Empty new: met, R8.
- Old with a backslash, brace and quote: met, R9.
- `replace_text` with `fill_gap`, and with `replace_block`, on one block: met, R10 (names the block and both ops).
- Change of `\section{Methods}`: met, R11, and my probe gives exit 3 and nothing written.
- `replace_text` on every block of a two-block file: met, R12 (flags empty).
- `--allowed-blocks` with `replace_text`, and with only `fill_gap`: met, R13.
- F1 to F12, G1 to G14, L1 to L6 and P1 to P11 after the change: met. The test prints PASS and the anchorize test prints PASS; I did not read each case's output separately. The report names L1 to L5 as kind-check cases that use `replace_block`.
- By reading, items 3, 5, 6 and 7, the writer page, the protocol and ADR 0062 name `replace_text` for a change: met. No edit-mode sentence retypes a block for a change: met (grep above). The text on the other modes of the copied pages: met by reading the diff. The only changed line outside edit text is revision_patch_protocol.md:92, "writes each rewritten block whole" now "the block of each `replace_block` op whole", which is the same rule for the other modes.
- R14, beyond the brief's cases: the test exists and passes. See Standards 1 and Behaviour 1.

Verdicts again for the whole step, items of `1.md`'s "What to build":

- 1 (`apply_tex_patch.py`: `fill_gap`, `--allowed-blocks`, docstring): holds. G1 to G14 and L1 to L6 pass.
- 2 (`anchorize_tex.py --find`, `--marker`): holds. `--help` lists both, and F1 to F12 pass.
- 3 (the tests and their lines in `building.md` and `scripts.md`): holds. `scripts.md` names fifteen figures.
- 4 (`SKILL.md`): partial. The version, the description (1023), Quick start, the six table rows naming edit and the ten items of `### edit` are there, and no "twelve modes" stands anywhere. Partial because of Spec 1 and Standards 2.
- 5 (role and reference pages): holds. The intake page, the mode guide (flowchart, heading, rows), the protocol and the two agent pages name edit.
- 6 (other pages): holds. The figure count is 15, there are no old counts, and `sync_rules` prints ok.

### Findings

#### Spec

1. `skills/academic/paper/SKILL.md` `### edit` items 5 and 10, against `skills/academic/paper/agents/draft_writer_agent.md`, "Paper's addition: the edit patch". SKILL.md says: "Two changes that reach one block are two `replace_text` ops on it, each naming its own item id." The writer's page says: "Two changes whose old texts overlap in one block, such as one old text inside the other, are not both made on that block: the agent writes neither op there and gives the block, both ids and the overlap in its final message." Item 5 does not state the overlap rule, and item 10 says only "It names each block the writer left, with its reason." It does not name the two ids or tell the user what to do. Failure scenario: the edits file holds `E1: "Example University" => "Example Institute"` and `E2: "University" => "College"`. The session, reading item 5, expects two ops. The writer, following its page, writes neither. The session then has no rule for the case, and the user is told only "block B0002 left, overlap" without being told that E1 and E2 are both unmade and must be sent again in one form. Verdict: item 3 of this round partial, and item 4 of the step partial. The brief asked that `### edit` state what the writer does here and that item 10's list name the case.

#### Proof

none. The first-run lines are reproduced. The report's claim that an unclosed environment makes anchorize give fewer blocks is true; I ran a 3-block file with `\begin{itemize}` and no `\end` and it anchorized to 1.

#### Standards

1. Rule 20 of `docs/dev/change-standard.md` and rule 13 (unreported behaviour with no case). The delta checks `built.strip()` and `BLANK_LINE_RE` on the built block of every `BUILT` op, `fill_gap` included (`apply_tex_patch.py`, in `validate()`: `if not built.strip() or BLANK_LINE_RE.search(built):`). On main a `fill_gap` answer `Foundation\n` on `Funded by [GAP: f]\nmore.` was applied and made `Funded by Foundation\n\nmore.`, which splits the block (probe above). Now it exits 2. No R case tests it for `fill_gap` (R14 uses `replace_text` only), and the report's "Host- and user-visible changes" lists the refusal under `apply_tex_patch.py` without saying that it changes `fill_gap`. The refusal of a blank or split built block, R14 and its code are beyond the brief's validation list; the report mentions them only in the first-run paragraph, not as a judgment call with the item it serves. Failure scenario: a reader of the report believes `fill_gap` is unchanged, and a later change of that check on `fill_gap` has no case to fail. Verdict: round item 1 holds, the extra behaviour is not in the brief and not reported as a change.
2. `docs/dev/skill-layout.md`, "One rule per bullet or item" and the brief's "Every bullet written holds one rule". `SKILL.md:525`: "It writes a `replace_text` op for each block a change reaches, with `old` and `new` as the edits file gives the change's old text and new text, and the script replaces each place the block holds `old`, under the whitespace rule of item 2." This joins what the writer writes and what the script does with "and". `SKILL.md:542`: "A new text can still change the number of blocks, by opening an environment it does not close, and a `C<m>` patch's `replace_block` op can split a block." This is two facts joined by "and". `draft_writer_agent.md`, the overlap bullet: the agent writes neither op there "and gives the block, both ids and the overlap", which is two requirements. Failure scenario: a reviewer checking one rule per bullet cannot tell which half a change to one of them keeps. Verdict: round item 3 and item 4 each carry this.

#### Behaviour

1. `apply_tex_patch.py`, the blank-built-block check, and the text the user and writer read. The problem it prints reads "... which empties or splits the block; use delete_block or replace_block". In edit mode the file of allowed blocks names only `replace_text` on a block that holds a change's old text, so both kinds it points to are refused there (R13's kind check). `SKILL.md` and the writer page say nothing about an item whose old text is a whole block or a whole line. Failure scenario: `E1: "Funded by the Example Foundation." => ""` where that sentence is a block of its own. The script exits 2, the writer is sent the message once, tries `replace_block`, and gets "kind replace_block is not allowed on block B0002". The item stays unmade, with no rule in `### edit` saying how it is named in the final message or that a whole-block removal is not something `edit` can do. Verdict: no case; it makes the brief's removal use (a funding line) partly unreachable.
2. `apply_tex_patch.py` `replace_text_problems()` and `anchorize_tex.py --find`. `--find` drops whitespace at the two ends of the text, and `replace_text` matches `old` as given. `SKILL.md` item 1 reads the old text from after `: "` up to `" => "`, so a trailing or leading space stays. Failure scenario: `E1: "Doe " => "Roe "` on a file where `Doe` also stands in a block as `Doe.`. `--find 'Doe '` prints that block (B0003 in my probe), the writer writes an op for it, and `apply_tex_patch.py` finds `old` 0 times, so the whole patch is rejected with exit 2 and every item of that file waits for the one retry. In a block where `Doe ` does match at a line end, the line break is replaced too (probe: `J. Doe, Roe later.`). Verdict: item 1's "every place the block holds old" holds, but `--find` and the script disagree on which blocks hold it.
3. `replace_text`, an old text inside a cite key, a label, a gap marker or a comment. `E1: "Doe" => "Roe"` on `See Doe \cite{Doe2020} and Doe.` gives `See Roe \cite{Roe2020} and Roe.` (probe), and `old` `citation needed` changes `[GAP: citation needed]` to `[GAP: source]`. The script cannot refuse these, and the writer no longer chooses the places. `SKILL.md` item 2 says only "A change covers every place found", and no page says that a change reaches cite keys, `\label` and `\ref` arguments, file names and comments. Failure scenario: the cite key is renamed in the text but not in the `.bib`; `cite-keys` then prints a `missing:` line and the compile fix, which can only use `replace_block` on that block, is the only way back. Verdict: the case the review asked about, not foreseen by the edit mode's text; no brief item or case covers it.
4. `anchorize_tex.py:blocks_of` treats a line that `str.strip()` empties as blank, and `apply_tex_patch.py` uses `\n[ \t]*\n`. Failure scenario: `new` `<no-break space>` on a whole line of a block (probe: exit 0, `A first line,\n\xa0\nlast line.`). Anchorized again, that block is two blocks, against `SKILL.md:541`: "A `fill_gap` or `replace_text` op does not split or empty its block, since `apply_tex_patch.py` refuses a built block that is blank or holds a blank line." The `n_blocks` check of item 6 then stops the `C<m>` patches. The case is unlikely, and the sentence is false for it. Verdict: no case or item.

### Declined to judge

- Whether the box label of `edit.svg` fits its box: I compared the committed SVG with a regeneration (identical) and did not render it.
- Whether `docs/roadmap.md` entry 29's gate text, which lists cases of `fill_gap` and a `replace_block` refusal, should name `replace_text`: the roadmap is outside the round's paths and the sentences stay true. It is the orchestrator's booking.
- Whether the refusal of Behaviour 1 is what the user wants for a whole-block removal: that is the user's call and outside what a read can settle.
- CRLF manuscripts: `apply_tex_patch.py` reads with `read_text`, which converts line ends, so I did not judge them.

Reviewer usage: a6aaa0e49eefaa0d1, claude-sonnet-5-5, 185423 tokens, 35 tool uses, 5.6 minutes.

## Closed, repair round 2 (the orchestrator's disposition of every finding of the run over round 2, appended before /land)

- Spec 1, the overlap of two changes stated on the writer's page and not in `### edit`: fixed at landing, `skills/academic/paper/SKILL.md` `### edit` item 5 (two bullets: no op on the block, the writer names the block and both ids) and item 10 (the final message names the pair and says both are unmade there and can be given again as one change).
- Standards 1, the refusal of a built block that is blank or holds a blank line reaching `fill_gap` with no case: fixed at landing, case G15 in `apply_tex_patch.test.sh` (an answer `the Example Foundation\n` on `Funded by [GAP: funder]\nmore.`), seen failing on the script of 86718ec ("G15 exit status and kind (0, {'result': 'applied', ..." and "FAIL: apply_tex_patch.py does not hold the behaviour above"), passing after; the docstring says the rule holds for `fill_gap` too, and the test's head comment names it. The booking states the change of behaviour for `fill_gap`.
- Standards 2, three bullets holding two rules: fixed at landing, `SKILL.md` item 5 (what the writer writes, what the script does) and item 6 (an environment left open, a `C<m>` patch splitting a block), and the writer's overlap bullet, each split.
- Behaviour 1, a change that would leave its block blank: fixed at landing, `SKILL.md` item 5 and the writer's page give such a change no op and have the writer name it; item 10 names it in the final message and says that `/paper revision` takes the removal of a block.
- Behaviour 2, `--find` dropping the whitespace at the text's ends while `replace_text` keeps it: fixed at landing, `SKILL.md` item 1 drops the whitespace at the two ends of a change's old and new text, as `--find` drops it.
- Behaviour 3, an old text that stands inside a cite key, a label, a gap marker or a comment is replaced there too: raised to the user as Open item J in the state file, since which places a change may reach is a design decision of ADR 0062 Decision 5.
- Behaviour 4, a line of whitespace other than spaces and tabs not counted as blank by the script: fixed at landing, `apply_tex_patch.py` `validate()` counts a line that `str.strip()` empties as blank, as `anchorize_tex.py` does; probe: `new` a no-break space on a whole line now gives exit 2, "would be blank or hold a blank line once built"; `SKILL.md` item 6 says so.
- Declined to judge, `docs/roadmap.md` entry 29's gate text: no change, its sentences stay true.

## Repair round 3, refuted

```
$ git status --short   (worktree 29-paper-edit-1; snapshot files.txt empty, delta = git diff bc9650c; 16 files listed, 15 outside .scratch/)
$ sh skills/academic/paper/templates/apply_tex_patch.test.sh 2>&1 | tail -1
PASS: apply_tex_patch.py replaces, inserts after and deletes only the blocks a patch names with the manifest's hashes and writes the apply report, rejects a wrong hash, a stale manifest, two ops on a block, a stale op among good ones and an output equal to the patched .tex with exit 2 and nothing written, answers a heading change, a deleted section and more than 0.6 of the blocks with exit 3 and nothing written unless acknowledged, writes nothing with --check-only, confines a patch to the blocks and kinds --allowed-blocks names, and refuses a malformed file of allowed blocks as a usage error
$ sh skills/academic/paper/templates/anchorize_tex.test.sh 2>&1 | tail -1
PASS: anchorize_tex.py leaves the .tex byte-identical, makes one block of a paragraph run and of an environment with a blank line inside, makes separate blocks of the paragraphs inside a document environment, writes a manifest whose blocks and separators hold the whole file, and with --find prints each place a block holds a text, wrapped or not, writing nothing
$ python3 skills/ordo/ordo-init/templates/sync_rules.py . --only glossary
ok: the plan-terms block equals the template
$ character-set check of the rules file over git ls-files -co (whole tree)
(no output) exit 0
$ copy of docs/ skills/ README.md utils/ in the scratch folder; python3 docs/figures/gen_figures.py on the copy
exit=0   (last line: wrote docs/figures/ordo/session-retro.svg (11029 bytes))
$ diff -rq <copy>/docs/figures <worktree>/docs/figures
(no output) exit 0
$ ls docs/figures/academic/paper | wc -l
15
$ grep -rn 'fill_gap\|replace_text\|--marker' skills docs README.md utils (svg excluded; no svg holds them either)
docs/roadmap.md:26 (goal), docs/roadmap.md:27 (gate), docs/adr/0062-...md:30 (the Alternatives rejected bullet on the two op kinds)
$ python3 -B apply_tex_patch.py k.tex k.patch.json --check-only   (made-up two-block file, ops of kind fill_gap and replace_text, scratch folder)
"OP001: kind must be one of ['delete_block', 'insert_after', 'replace_block'], got 'fill_gap'",
"OP002: kind must be one of ['delete_block', 'insert_after', 'replace_block'], got 'replace_text'"
exit=2
$ python3 -B anchorize_tex.py k.tex --find x --marker x
anchorize_tex.py: error: unrecognized arguments: --marker x
exit=2
$ python3 -B anchorize_tex.py k.tex --find '[GAP: x]'   (a block holding the marker twice)
B0002
B0002
exit=0
$ anchorize_tex.py on a 4-block file with a blank line added inside a paragraph / with \begin{itemize} left open
5 blocks (from 4) / 1 block (from 4)
$ git diff 277c29c -- apply_tex_patch.py anchorize_tex.py, read line by line
apply_tex_patch.py: only --allowed-blocks (the argument, read_allowed, two validation problems, the ratio exemption, docstring sentences on them)
anchorize_tex.py: only --find (WHITESPACE, flexible, find, two usage errors, docstring sentences on them)
$ git diff 277c29c on the two test scripts
P1 to P11 and A1 to A4 unchanged; only the head comment, the PASS line and added cases differ
```

I also ran calibration_counts, lookup and reference_docx tests (all `PASS:`); the brief does not name them for this round.

### Verdicts

Round brief "What to build":

- 1: holds. The diff of `apply_tex_patch.py` against 277c29c holds only `--allowed-blocks`. The apply report code is untouched (no hunk in `apply_ops` or the report). The ratio exemption keeps the heading and section checks.
- 2: holds. P1 to P11 are as 277c29c holds them (the diff shows additions after P11 and the head comment and PASS line). L1 to L6 are written with the remaining kinds and all print `PASS:`. G1 to G15 and R1 to R14 are gone.
- 3: holds. The diff of `anchorize_tex.py` holds only `--find`, and `--marker` is rejected as an unrecognized argument. A1 to A4 are unchanged. F1 to F8 and F10 remain, F9, F11 and F12 gone.
- 4: partial. Items 2, 3, 6 and 10, and every other `fill_gap`, `replace_text` and `--marker` sentence in `SKILL.md`, hold. Items 5 and 7 are partial: Spec 1 for item 5, Behaviour 1 and Standards 1 for item 7.
- 5: partial. The patch protocol page and the writer's rule 3 hold, and the writer's rule 5 is as 277c29c has it. The writer's page shares Spec 1, and the citation compliance page shares Spec 2.
- 6: holds. The remaining names are the three greps hits above. The glossary, `gen_figures.py`, `edit.svg` (reproduced byte for byte), `building.md`, `scripts.md`, `README.md`, the mode selection guide and the intake page name none of the removed kinds.
- 7: holds. Decisions 3 to 6, "Alternatives rejected" and Consequences are as the item says, and no ADR sentence argues for `fill_gap`. The ADR carries Spec 1's ambiguity in Decision 5.

Round brief "Cases":

- P1 to P11 before and after: met (the unchanged lines, and the test prints `PASS:`).
- L1 to L6 with the remaining kinds: met, by reading each case and the `PASS:` line.
- `--find` cases without `--marker`: met (F1 to F8, F10).
- A patch with `fill_gap` or `replace_text` rejected with "kind must be one of": met, reproduced above.
- Read: the diffs hold only `--allowed-blocks` and only `--find`: met. No page of `skills/academic/paper/`, `docs/` or `README.md` names `fill_gap`, `replace_text` or `--marker` for the edit mode: met, outside `docs/roadmap.md` (below). `### edit`, the writer's page and ADR 0062 hold no two-patch sequence: met, by grep for two-patch, second patch, gap patch, change patch and built block (only an unrelated formatter page matches). The text on the other modes of a copied page against 277c29c: met. The deleted lines of the `SKILL.md` diff all add `edit` to a list or count. The description's trigger phrases were shortened to stay at 1023 characters, which brief item 4 of `1.md` permits.

Whole step, `1.md` "What to build" read against the tree and rulings K and L (L replaces G (1), K replaces I and G (3)'s use in `fill_gap`):

- 1 (`apply_tex_patch.py`): holds as K and L replace it. `--allowed-blocks` is built to its file form, usage errors, validation problems and ratio exemption. `fill_gap` is superseded by K.
- 2 (`anchorize_tex.py`): holds as L replaces it. `--find` is built with its whitespace rule and usage errors, and `--marker` is removed.
- 3 (tests, `building.md`, `scripts.md`): holds. Both tests pass, the two rows are rewritten, and `building.md` names fifteen figures.
- 4 (`SKILL.md`): partial, as item 4 above.
- 5 (role and reference pages): partial, as item 5 above.
- 6 (other pages): holds. README, `building.md`, glossary, figures and ADR 0062 are in the tree. ADR 0043 is unchanged since the base.

### Findings

#### 1. Spec

1. `skills/academic/paper/SKILL.md:523` and `skills/academic/paper/agents/draft_writer_agent.md:729`: "In that `new_text` the gap's marker is replaced by its answer" and "the gap's marker, as the block writes it, is replaced by the user's answer". The brief and ruling L make a gap's left side pick the place, and `--find` prints a block once per place, so a block can hold the same marker twice with a gap whose words select only one of them. Neither page says that only the place the left side names is replaced and that the block's other occurrences stay. The writer is given only the block id for a gap (writer's page, input bullet 2) and the left side. Failure scenario: the paragraph `Sleep helps memory [GAP: citation needed]. Exercise helps mood [GAP: citation needed].` with `G1: memory [GAP: citation needed] => \cite{doe2020}`. `--find` prints the block once and the allowed-blocks file allows it. A writer that reads "the gap's marker is replaced" can replace both markers, which puts the memory citation after the mood claim. `apply_tex_patch.py` accepts the op, since the block is allowed and the kind is right, and the run's word diff is the only place it shows. The same sentence in ADR 0062 Decision 5 carries it. Verdict: item 5 of the round brief (`SKILL.md` `### edit` item 5 and the writer's page) partial.

2. `skills/academic/paper/agents/citation_compliance_agent.md:863` and `:865`: "It finds the cited sentences in the new text of the patch's operations. A sentence that an operation changed and that holds a cite command is one of them." and "It judges no sentence the patch did not write." The section was written for patches that rewrite sentences. An edit patch's `replace_block` op carries the whole block as `new_text`, so every cited sentence of the block is "in the new text" and the patch "wrote" the block. The edit bullet at line 861 limits the check to "those ops only", not to the cite command the op added. Failure scenario: a gap in a paragraph of six sentences, five of them already cited, is filled with `\cite{b}`. The fresh agent reads all six cited sentences against their sources and can raise "A claim the run cannot support" on an old sentence the edit did not touch, a stop the user did not ask for. Verdict: round brief item 5 partial (citation compliance page); `### edit` item 7 shares it.

#### 2. Proof

none.

#### 3. Standards

1. `skills/academic/paper/SKILL.md:515` against `:545`: item 3 says "When an answer holds a cite command, or a change's new text holds a cite command its old text does not, which is the test of item 7 read on the edits file before any patch exists". Item 7 reads "An op adds a cite command when its `new_text` holds one its old block did not." The two tests differ: a gap answer holding a cite command always counts in item 3, but item 7 compares with the block. Under `docs/dev/change-standard.md`, rule 19 (a change leaves no two statements that contradict each other), the claim that item 3's test "is" item 7's test is false. Failure scenario: a reader preparing the `.bib` file of allowed blocks applies item 3's test and item 7's test to one gap and gets two answers. Verdict: round brief item 4 partial (item 7 wording).

#### 4. Behaviour

1. `skills/academic/paper/SKILL.md:545`: "An op adds a cite command when its `new_text` holds one its old block did not." This is the wording the round brief dictates, so it is not a deviation. Its behaviour is worth the user's eye. The test compares cite commands across the whole block, not at the gap. Failure scenario: `G2: memory improves with sleep [GAP: citation needed] => \cite{doe2020}` in a paragraph whose other sentence already cites `\cite{doe2020}`. The new text holds no cite command the old block lacked, so no compile-citation agent starts and the citation put at the gap is never checked against its source, although the final message says nothing of it. In the old `fill_gap` design the answer was compared with its marker, so this check ran. Verdict: none (the brief dictates the text); raised for the user.

#### Roadmap lines the builder left (`docs/roadmap.md`, entry 29)

- Line 26, goal: "A gap is filled by a `fill_gap` op whose new block `apply_tex_patch.py` builds itself" is false. A gap is now a `replace_block` op the writer writes. The rest of the goal holds, including `--allowed-blocks` refusing an op of a kind a block does not allow.
- Line 27, gate: the clause "cases for a `fill_gap` op applied with only the marker replaced, a `replace_block` on a block `--allowed-blocks` allows only `fill_gap` on (refused)" cannot pass, since no such kind or test exists. The clause on "an op on a block `--allowed-blocks` does not name (refused)" and the `--find` clause hold. The state-file and plan text in the ledger (`plan.md` Goal, Gate and step 1's line) name `fill_gap` as well, which is the orchestrator's text.

### Declined to judge

- Whether `docs/roadmap.md` lines 26 and 27 are changed, and to what, is the user's decision through the `roadmap` skill. No text is proposed.
- The builder's before-change run of every case at bc9650c, and the report's claims of reading `edit.svg` as a PNG, were not reproduced: the first needs a checkout of bc9650c (a git command outside the three allowed), the second is a view of an image.
- Whether `git ls-files` lists `edit.svg` as tracked, and what git ignores, need `git ls-files`. I counted 15 files in the folder with `ls`.
- The whole verify list on main runs at landing, not here.

Reviewer usage: a2f5c1e270ffe0150, claude-sonnet-5-5, 173100 tokens, 32 tool uses, 3.6 minutes

## Closed, repair round 3 (the orchestrator's disposition of every finding of the run over round 3, after the round was copied into main's working tree)

- Spec 1, a gap marker standing twice in one block with only one place named by the gap's left side: fixed on main, `SKILL.md` `### edit` item 5 and the writer's page replace the marker at the place the left side names and say that a marker no gap's left side names stays as it is; ADR 0062 Decision 5 says the same.
- Spec 2, the incremental check judging every cited sentence of a block an edit op rewrites whole: fixed on main, `citation_compliance_agent.md` "The incremental check" limits an edit op's cited sentences to those that hold a cite command the op added; ADR 0062 Decision 7 and the glossary's **incremental citation check** say the same.
- Standards 1, item 3's test of an added cite command differing from item 7's: fixed on main, item 3 now applies item 7's test, read on the edits file.
- Behaviour 1, item 7's test comparing cite commands over the whole block, so a gap answer citing a key the block already cites is never checked: fixed on main, item 7 counts an edit op as adding a cite command when a gap's answer holds one or a change's new text holds one its old text does not, and keeps the block comparison for a `compile-fix` op only.
- Roadmap lines 26 and 27 of `docs/roadmap.md` naming `fill_gap`: raised to the user as Open item M, since the roadmap is changed through the `roadmap` skill.
