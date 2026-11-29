Everything in the brief is done.

## Open items of the state file

- none.

## The cases' first run

Every case was run on the unchanged scripts, before any change to them: the new cases were added to the two test files, and each test was run with the scripts as they stand at the base (b602b0a). The full output of those two runs is quoted below, each line as printed. The existing cases P1 to P11 and A1 to A4 print no line in either run, so they held on the unchanged tree; the base copies of both tests, run on base copies of the scripts from `git show HEAD:...` in the scratchpad, printed the two `PASS:` lines quoted under "Preserved behaviour". No case of the brief turned out wrong under its own rules, so no ruling was needed.

| Case of the brief | Test name | First run on the unchanged tree |
|---|---|---|
| `fill_gap` applied | G1 | FAIL: `G1 exit status`, `G1 the output None`, `G1 the report names the op` (unknown kind) |
| `fill_gap` with the second occurrence | G2 | FAIL: `G2 exit status`, `G2 only the second None` |
| Two `fill_gap` ops on one block | G3 | FAIL: `G3 exit status`, `G3 both filled None` |
| Two `fill_gap` ops on the same occurrence | G4 | FAIL: `G4 the problem` (two unknown-kind problems, none naming both ops and the occurrence) |
| A `fill_gap` and a `replace_block` on one block | G5 | FAIL: `G5 the problem` |
| `occurrence` above the count | G6 | FAIL: `G6 the problem` |
| `occurrence` 0, `-1`, `"1"`, `true` | G7 0, G7 -1, G7 the string, G7 true | FAIL: `the problem` for each of the four |
| `marker` not a gap marker | G8 not a gap marker | FAIL: `G8 not a gap marker the problem` |
| `marker` spans two gaps | G8 two gaps | FAIL: `G8 two gaps the problem` |
| `fill_gap` with a `new_text` | G9 | FAIL: `G9 the problem` |
| Blank `answer`, `answer` holding a blank line | G10 blank, G10 a blank line | FAIL: `the problem` for each |
| `answer` `\cite{doe2020}` | G11 a cite command | FAIL: exit 2, unknown kind |
| `answer` holding a gap marker | G11 a gap marker | FAIL: exit 2, unknown kind |
| `fill_gap` on `\section{[GAP: title]}` | G12 | FAIL: `G12 exit 3` (exit 2, validation) |
| `fill_gap` ops on every block of a two-block file | G13 | FAIL: `G13 applied with no flag`, `G13 the output` |
| `--allowed-blocks` `B0002 fill_gap`, `replace_block` on B0002 | L1 | FAIL: `standard output is JSON` (argparse usage error), `L1 exit status and kind`, `L1 the problem` |
| `--allowed-blocks` B0002 only, op on B0003 | L2 | FAIL: `L2 exit status and kind`, `L2 the problem` |
| `--allowed-blocks` one op of each allowed kind | L3 | FAIL: `L3 applied` |
| `--allowed-blocks` both blocks of a two-block file, `replace_block` on each | L4 | FAIL: `L4 applied with no flag` |
| `--allowed-blocks` with `--check-only`, op outside | L5 | FAIL: `L5 exit status and kind`, `L5 the problem` |
| `--allowed-blocks` malformed `B0002`, `fil_gap`, a block on two lines, an id not in the manifest, a missing path | L6 a block id alone, an unknown kind, a block on two lines, an id the manifest does not hold, a path that does not exist | FAIL: each, stderr "unrecognized arguments" without the reason text |
| No `fill_gap`, no `--allowed-blocks` | P1 to P11 | Held: no P line printed, and the base test printed its `PASS:` line |
| `--find 'Author Name'` on the template | F1 | FAIL: `F1 exit status`, `F1 the blocks ''` |
| `--find` text not held | F2 | FAIL: `F2 exit status and output` (exit 2) |
| `--find 'Example University'` wrapped | F3 | FAIL: `F3 the wrapped text` |
| Two words across a blank line | F4 | FAIL: `F4 nothing across a blank line` (exit 2); its control is F3 |
| `Universit\'e` | F5 | FAIL: `F5 a backslash` |
| `O'Brien` as one argument | F6 | FAIL: `F6 a single quote` |
| Inside an environment, in a `%` comment line | F7 inside an environment, F7 in a comment line | FAIL: each |
| A text a block holds twice | F8 | FAIL: `F8 two lines` |
| `--find 'sleep [GAP: citation needed]' --marker ...` | F9 | FAIL: `F9 the block and the occurrence` |
| `--find ''`, `--find '   '`, `--marker` alone, `--find` with `--print-blocks` | F10 an empty text, a blank text, --marker alone, --print-blocks | FAIL: each, stderr "unrecognized arguments" without the reason text |
| `--marker` the text does not hold | F11 | FAIL: `F11 a marker outside the text` |
| `SKILL.md`'s description at most 1,024 characters | by command | First read: 994. After: 1023 |
| `### edit`, each item of "What to build" 4 | by reading | First read: `grep -n "^### " skills/academic/paper/SKILL.md` lists no `### edit`; the section now stands at line 484, read item by item against "What to build" 4 |
| A copied page's text on the other modes unchanged | by reading the diff | First read: `grep -c "edit" skills/academic/paper/references/mode_selection_guide.md` printed 0. After: the diff of the five copied pages removes or rewrites only the lines the brief names (draft writer rules 3 and 5, the Claim check sentence, the resume bullet and the cited-sentence bullet of "The incremental check", the patch file sentence, the JSON example and the `kind` and one-op bullets of the protocol); each rewritten line keeps its old words on the other modes and adds `edit` or `fill_gap`. `intake_agent.md` and `mode_selection_guide.md` only gain lines |

Each rejection test asserts the problem text that names its reason (for example `occurrence must be a whole number from 1`, `is not one gap marker`, `fill_gap takes no new_text`, `kind replace_block is not allowed on block B0002`, `block B0003 is not named in the file of allowed blocks`, `is already named on line 1`, `--find needs a text that is not blank`), which the unchanged tree does not print. Every test runs the script on scratch files; none is an audit.

First run of `sh skills/academic/paper/templates/apply_tex_patch.test.sh` on the unchanged tree, whole:

```
G1 exit status {'result': 'rejected', 'kind': 'validation', 'problems': ["OP001: kind must be one of ['delete_block', 'insert_after', 'replace_block'], got 'fill_gap'"]}
G1 the output None
G1 the report names the op {'result': 'rejected', 'kind': 'validation', 'problems': ["OP001: kind must be one of ['delete_block', 'insert_after', 'replace_block'], got 'fill_gap'"]}
G2 exit status {'result': 'rejected', 'kind': 'validation', 'problems': ["OP001: kind must be one of ['delete_block', 'insert_after', 'replace_block'], got 'fill_gap'"]}
G2 only the second None
G3 exit status {'result': 'rejected', 'kind': 'validation', 'problems': ["OP001: kind must be one of ['delete_block', 'insert_after', 'replace_block'], got 'fill_gap'", "OP002: kind must be one of ['delete_block', 'insert_after', 'replace_block'], got 'fill_gap'"]}
G3 both filled None
G4 the problem {'result': 'rejected', 'kind': 'validation', 'problems': ["OP001: kind must be one of ['delete_block', 'insert_after', 'replace_block'], got 'fill_gap'", "OP002: kind must be one of ['delete_block', 'insert_after', 'replace_block'], got 'fill_gap'"]}
G5 the problem {'result': 'rejected', 'kind': 'validation', 'problems': ["OP001: kind must be one of ['delete_block', 'insert_after', 'replace_block'], got 'fill_gap'"]}
G6 the problem {'result': 'rejected', 'kind': 'validation', 'problems': ["OP001: kind must be one of ['delete_block', 'insert_after', 'replace_block'], got 'fill_gap'"]}
G7 0 the problem {'result': 'rejected', 'kind': 'validation', 'problems': ["OP001: kind must be one of ['delete_block', 'insert_after', 'replace_block'], got 'fill_gap'"]}
G7 -1 the problem {'result': 'rejected', 'kind': 'validation', 'problems': ["OP001: kind must be one of ['delete_block', 'insert_after', 'replace_block'], got 'fill_gap'"]}
G7 the string the problem {'result': 'rejected', 'kind': 'validation', 'problems': ["OP001: kind must be one of ['delete_block', 'insert_after', 'replace_block'], got 'fill_gap'"]}
G7 true the problem {'result': 'rejected', 'kind': 'validation', 'problems': ["OP001: kind must be one of ['delete_block', 'insert_after', 'replace_block'], got 'fill_gap'"]}
G8 not a gap marker the problem {'result': 'rejected', 'kind': 'validation', 'problems': ["OP001: kind must be one of ['delete_block', 'insert_after', 'replace_block'], got 'fill_gap'"]}
G8 two gaps the problem {'result': 'rejected', 'kind': 'validation', 'problems': ["OP001: kind must be one of ['delete_block', 'insert_after', 'replace_block'], got 'fill_gap'"]}
G9 the problem {'result': 'rejected', 'kind': 'validation', 'problems': ["OP001: kind must be one of ['delete_block', 'insert_after', 'replace_block'], got 'fill_gap'"]}
G10 blank the problem {'result': 'rejected', 'kind': 'validation', 'problems': ["OP001: kind must be one of ['delete_block', 'insert_after', 'replace_block'], got 'fill_gap'"]}
G10 a blank line the problem {'result': 'rejected', 'kind': 'validation', 'problems': ["OP001: kind must be one of ['delete_block', 'insert_after', 'replace_block'], got 'fill_gap'"]}
G11 a cite command (2, {'result': 'rejected', 'kind': 'validation', 'problems': ["OP001: kind must be one of ['delete_block', 'insert_after', 'replace_block'], got 'fill_gap'"]})
G11 a gap marker (2, {'result': 'rejected', 'kind': 'validation', 'problems': ["OP001: kind must be one of ['delete_block', 'insert_after', 'replace_block'], got 'fill_gap'"]})
G12 exit 3 (2, {'result': 'rejected', 'kind': 'validation', 'problems': ["OP001: kind must be one of ['delete_block', 'insert_after', 'replace_block'], got 'fill_gap'"]})
G13 applied with no flag (2, {'result': 'rejected', 'kind': 'validation', 'problems': ["OP001: kind must be one of ['delete_block', 'insert_after', 'replace_block'], got 'fill_gap'", "OP002: kind must be one of ['delete_block', 'insert_after', 'replace_block'], got 'fill_gap'"]})
G13 the output
standard output is JSON ('', 'usage: apply_tex_patch.py [-h] [--manifest MANIFEST] [--output OUTPUT]\n                          [--check-only] [--acknowledge-structural]\n                          base patch\napply_tex_patch.py: error: unrecognized arguments: --allowed-blocks /var/folders/7r/49ks4w4558vcr57tvb9svmph0000gp/T//apply-tex-patch-test.reIa2A/l1.allowed-blocks\n')
L1 exit status and kind (2, {})
L1 the problem {}
standard output is JSON ('', 'usage: apply_tex_patch.py [-h] [--manifest MANIFEST] [--output OUTPUT]\n                          [--check-only] [--acknowledge-structural]\n                          base patch\napply_tex_patch.py: error: unrecognized arguments: --allowed-blocks /var/folders/7r/49ks4w4558vcr57tvb9svmph0000gp/T//apply-tex-patch-test.reIa2A/l2.allowed-blocks\n')
L2 exit status and kind (2, {})
L2 the problem {}
standard output is JSON ('', 'usage: apply_tex_patch.py [-h] [--manifest MANIFEST] [--output OUTPUT]\n                          [--check-only] [--acknowledge-structural]\n                          base patch\napply_tex_patch.py: error: unrecognized arguments: --allowed-blocks /var/folders/7r/49ks4w4558vcr57tvb9svmph0000gp/T//apply-tex-patch-test.reIa2A/l3.allowed-blocks\n')
L3 applied (2, {})
standard output is JSON ('', 'usage: apply_tex_patch.py [-h] [--manifest MANIFEST] [--output OUTPUT]\n                          [--check-only] [--acknowledge-structural]\n                          base patch\napply_tex_patch.py: error: unrecognized arguments: --allowed-blocks /var/folders/7r/49ks4w4558vcr57tvb9svmph0000gp/T//apply-tex-patch-test.reIa2A/l4.allowed-blocks\n')
L4 applied with no flag (2, {})
standard output is JSON ('', 'usage: apply_tex_patch.py [-h] [--manifest MANIFEST] [--output OUTPUT]\n                          [--check-only] [--acknowledge-structural]\n                          base patch\napply_tex_patch.py: error: unrecognized arguments: --allowed-blocks /var/folders/7r/49ks4w4558vcr57tvb9svmph0000gp/T//apply-tex-patch-test.reIa2A/l5.allowed-blocks\n')
L5 exit status and kind (2, {})
L5 the problem {}
L6 a block id alone (2, '', 'usage: apply_tex_patch.py [-h] [--manifest MANIFEST] [--output OUTPUT]\n                          [--check-only] [--acknowledge-structural]\n                          base patch\napply_tex_patch.py: error: unrecognized arguments: --allowed-blocks /var/folders/7r/49ks4w4558vcr57tvb9svmph0000gp/T//apply-tex-patch-test.reIa2A/l6a.allowed-blocks\n')
L6 an unknown kind (2, '', 'usage: apply_tex_patch.py [-h] [--manifest MANIFEST] [--output OUTPUT]\n                          [--check-only] [--acknowledge-structural]\n                          base patch\napply_tex_patch.py: error: unrecognized arguments: --allowed-blocks /var/folders/7r/49ks4w4558vcr57tvb9svmph0000gp/T//apply-tex-patch-test.reIa2A/l6b.allowed-blocks\n')
L6 a block on two lines (2, '', 'usage: apply_tex_patch.py [-h] [--manifest MANIFEST] [--output OUTPUT]\n                          [--check-only] [--acknowledge-structural]\n                          base patch\napply_tex_patch.py: error: unrecognized arguments: --allowed-blocks /var/folders/7r/49ks4w4558vcr57tvb9svmph0000gp/T//apply-tex-patch-test.reIa2A/l6c.allowed-blocks\n')
L6 an id the manifest does not hold (2, '', 'usage: apply_tex_patch.py [-h] [--manifest MANIFEST] [--output OUTPUT]\n                          [--check-only] [--acknowledge-structural]\n                          base patch\napply_tex_patch.py: error: unrecognized arguments: --allowed-blocks /var/folders/7r/49ks4w4558vcr57tvb9svmph0000gp/T//apply-tex-patch-test.reIa2A/l6d.allowed-blocks\n')
L6 a path that does not exist (2, '', 'usage: apply_tex_patch.py [-h] [--manifest MANIFEST] [--output OUTPUT]\n                          [--check-only] [--acknowledge-structural]\n                          base patch\napply_tex_patch.py: error: unrecognized arguments: --allowed-blocks /var/folders/7r/49ks4w4558vcr57tvb9svmph0000gp/T//apply-tex-patch-test.reIa2A/missing.allowed-blocks\n')
FAIL: apply_tex_patch.py does not hold the behaviour above
```

First run of `sh skills/academic/paper/templates/anchorize_tex.test.sh` on the unchanged tree, whole:

```
F1 exit status 'usage: anchorize_tex.py [-h] [--print-blocks] tex\nanchorize_tex.py: error: unrecognized arguments: --find Author Name\n'
F1 the blocks ''
F2 exit status and output (2, '', 'usage: anchorize_tex.py [-h] [--print-blocks] tex\nanchorize_tex.py: error: unrecognized arguments: --find Third paragraph\n')
F3 the wrapped text (2, '', 'usage: anchorize_tex.py [-h] [--print-blocks] tex\nanchorize_tex.py: error: unrecognized arguments: --find Example University\n')
F4 nothing across a blank line (2, '', 'usage: anchorize_tex.py [-h] [--print-blocks] tex\nanchorize_tex.py: error: unrecognized arguments: --find Example University\n')
F5 a backslash (2, '', "usage: anchorize_tex.py [-h] [--print-blocks] tex\nanchorize_tex.py: error: unrecognized arguments: --find Universit\\'e\n")
F6 a single quote (2, '', "usage: anchorize_tex.py [-h] [--print-blocks] tex\nanchorize_tex.py: error: unrecognized arguments: --find O'Brien\n")
F7 inside an environment (2, '', 'usage: anchorize_tex.py [-h] [--print-blocks] tex\nanchorize_tex.py: error: unrecognized arguments: --find Other cell\n')
F7 in a comment line (2, '', 'usage: anchorize_tex.py [-h] [--print-blocks] tex\nanchorize_tex.py: error: unrecognized arguments: --find Contact: J. Doe\n')
F8 two lines (2, '', 'usage: anchorize_tex.py [-h] [--print-blocks] tex\nanchorize_tex.py: error: unrecognized arguments: --find Example University\n')
F9 the block and the occurrence (2, '', 'usage: anchorize_tex.py [-h] [--print-blocks] tex\nanchorize_tex.py: error: unrecognized arguments: --find sleep [GAP: citation needed] --marker [GAP: citation needed]\n')
F10 an empty text (2, '', 'usage: anchorize_tex.py [-h] [--print-blocks] tex\nanchorize_tex.py: error: unrecognized arguments: --find \n')
F10 a blank text (2, '', 'usage: anchorize_tex.py [-h] [--print-blocks] tex\nanchorize_tex.py: error: unrecognized arguments: --find    \n')
F10 --marker alone (2, '', 'usage: anchorize_tex.py [-h] [--print-blocks] tex\nanchorize_tex.py: error: unrecognized arguments: --marker [GAP: a]\n')
F10 --print-blocks (2, '', 'usage: anchorize_tex.py [-h] [--print-blocks] tex\nanchorize_tex.py: error: unrecognized arguments: --find Intro\n')
F11 a marker outside the text (2, '', 'usage: anchorize_tex.py [-h] [--print-blocks] tex\nanchorize_tex.py: error: unrecognized arguments: --find improves with sleep --marker [GAP: citation needed]\n')
FAIL: anchorize_tex.py does not hold the behaviour above
```

Preserved behaviour, the base tests on base copies of the scripts (`git show HEAD:skills/academic/paper/templates/<file>` into the scratchpad, then `sh <scratch>/apply_tex_patch.test.sh 2>&1 | tail -1` and the same for `anchorize_tex.test.sh`):

```
PASS: apply_tex_patch.py replaces, inserts after and deletes only the blocks a patch names with the manifest's hashes and writes the apply report, rejects a wrong hash, a stale manifest, two ops on a block, a stale op among good ones and an output equal to the patched .tex with exit 2 and nothing written, answers a heading change, a deleted section and more than 0.6 of the blocks with exit 3 and nothing written unless acknowledged, and writes nothing with --check-only
PASS: anchorize_tex.py leaves the .tex byte-identical, makes one block of a paragraph run and of an environment with a blank line inside, makes separate blocks of the paragraphs inside a document environment, and writes a manifest whose blocks and separators hold the whole file
```

The behaviours whose failure costs something, each with its case and a failing line of the first run (each quoted whole in the outputs above):

| Behaviour | Case | Failing line on the unchanged tree |
|---|---|---|
| `fill_gap` replaces only its marker | G1 | `G1 the output None` |
| `fill_gap` replaces only the occurrence it names | G2 | `G2 only the second None` |
| Several `fill_gap` ops on one block | G3 | `G3 both filled None` |
| Two ops on one occurrence rejected | G4 | `G4 the problem {...}` (long line, above) |
| `fill_gap` beside another kind rejected | G5 | `G5 the problem {...}` |
| `occurrence` bounds and type | G6, G7 | `G6 the problem {...}`, `G7 true the problem {...}` |
| `marker` form | G8 | `G8 two gaps the problem {...}` |
| No `new_text`, `answer` form | G9, G10 | `G9 the problem {...}`, `G10 a blank line the problem {...}` |
| `answer` spliced as written | G11 | `G11 a gap marker (2, {...})` |
| Heading check holds for `fill_gap` | G12 | `G12 exit 3 (2, {...})` |
| `fill_gap` outside the ratio | G13 | `G13 the output` |
| `--allowed-blocks` kind refused | L1 | `L1 the problem {}` |
| `--allowed-blocks` block refused, also under `--check-only` | L2, L5 | `L2 the problem {}`, `L5 the problem {}` |
| `--allowed-blocks` allowed ops applied, no ratio flag | L3, L4 | `L3 applied (2, {})`, `L4 applied with no flag (2, {})` |
| Malformed file of allowed blocks is a usage error | L6 | `L6 a block on two lines (2, '', 'usage: ...` (long line, above) |
| `--find` prints the blocks in order, writes nothing | F1, F2 | `F1 the blocks ''` |
| Whitespace rule and blank line | F3, F4 | `F3 the wrapped text (2, '', ...` (above) |
| Text read as written | F5, F6 | `F6 a single quote (2, '', ...` (above) |
| A block twice, an environment, a comment | F7, F8 | `F8 two lines (2, '', ...` (above) |
| `--marker` occurrence | F9 | `F9 the block and the occurrence (2, '', ...` (above) |
| Usage errors of `--find` and `--marker` | F10, F11 | `F10 --print-blocks (2, '', ...` (above) |

The lines marked "above" or `{...}` are named here by their start; their whole text is in the two first-run outputs.

## DONE / NOT DONE

| Item | State | Command and output as printed |
|---|---|---|
| 1. `apply_tex_patch.py`: `fill_gap`, `--allowed-blocks`, the docstring | DONE | `sh skills/academic/paper/templates/apply_tex_patch.test.sh 2>&1 \| tail -1` printed the PASS line below |
| 2. `anchorize_tex.py`: `--find`, `--marker`, the usage errors, the docstring | DONE | `sh skills/academic/paper/templates/anchorize_tex.test.sh 2>&1 \| tail -1` printed the PASS line below |
| 3. The tests and their lines in `docs/dev/building.md` (lines 9, 10) and `docs/dev/scripts.md` (lines 9, 26, 27) | DONE | read in the diff; both PASS lines below |
| 4. `SKILL.md`: version 5.1.0, description, Quick start, the two tables, every listing line, Stops, Rules, `### edit` | DONE | description length `1023`; `git grep -n -i -c 'thirteen modes'` printed `skills/academic/paper/SKILL.md:4` |
| 5. The role and reference pages | DONE | read in the diff |
| 6. `README.md`, `building.md` line 41, glossary, `gen_figures.py` and the three SVGs, ADR 0062, ADR 0043's status line | DONE | the figure and grep checks below; `sync_rules.py . --only glossary` printed `ok: the plan-terms block equals the template` |
| Verify 1, the two tests and the character-set check | DONE | below |
| Verify 2, the figures | DONE | below; a `shasum` of the SVGs of `docs/figures/academic/paper/` before and after a further run, compared with `diff`, printed nothing and exited 0 |
| Verify 3, the greps | DONE | below |
| Verify 4, the description length | DONE | `1023` |
| Verify 5, each test run on the unchanged tree and after | DONE | "The cases' first run" above and the PASS lines below |
| Verify 6, list items and sentence length | DONE | "Departures from the list and sentence rules" below |
| Verify 7, the grep of rule 14 | DONE | "The grep of rule 14" below |

The checks as printed, run from the worktree's root after the last change:

```
$ sh skills/academic/paper/templates/apply_tex_patch.test.sh 2>&1 | tail -1
PASS: apply_tex_patch.py replaces, inserts after and deletes only the blocks a patch names with the manifest's hashes and writes the apply report, rejects a wrong hash, a stale manifest, two ops on a block, a stale op among good ones and an output equal to the patched .tex with exit 2 and nothing written, answers a heading change, a deleted section and more than 0.6 of the blocks with exit 3 and nothing written unless acknowledged, writes nothing with --check-only, fills only the marker and occurrence a fill_gap op names, several on one block, rejects each malformed fill_gap op with its reason, confines a patch to the blocks and kinds --allowed-blocks names, and refuses a malformed file of allowed blocks as a usage error
$ sh skills/academic/paper/templates/anchorize_tex.test.sh 2>&1 | tail -1
PASS: anchorize_tex.py leaves the .tex byte-identical, makes one block of a paragraph run and of an environment with a blank line inside, makes separate blocks of the paragraphs inside a document environment, writes a manifest whose blocks and separators hold the whole file, and with --find prints each place a block holds a text, wrapped or not, with the marker's occurrence under --marker, writing nothing
$ <character-set check over the 20 changed files>
exit 0
$ python3 docs/figures/gen_figures.py (second run), then git status --short docs/figures
exit 0
 M docs/figures/academic/paper/lifecycle.svg
 M docs/figures/academic/paper/run-folder.svg
 M docs/figures/gen_figures.py
?? docs/figures/academic/paper/edit.svg
$ git ls-files -co --exclude-standard docs/figures/academic/paper
docs/figures/academic/paper/edit.svg
docs/figures/academic/paper/abstract-only.svg
docs/figures/academic/paper/citation-check.svg
docs/figures/academic/paper/disclosure.svg
docs/figures/academic/paper/format-convert.svg
docs/figures/academic/paper/full.svg
docs/figures/academic/paper/lifecycle.svg
docs/figures/academic/paper/lit-review.svg
docs/figures/academic/paper/outline-only.svg
docs/figures/academic/paper/plan.svg
docs/figures/academic/paper/rebuttal-audit.svg
docs/figures/academic/paper/response-letter.svg
docs/figures/academic/paper/revision-coach.svg
docs/figures/academic/paper/revision.svg
docs/figures/academic/paper/run-folder.svg
$ git grep -n -i 'twelve modes\|12 modes\|fourteen figures' -- skills README.md docs/dev docs/glossary.md
exit 1
$ git grep -n -i -c 'thirteen modes' -- skills/academic/paper/SKILL.md README.md docs/dev/building.md docs/dev/scripts.md
README.md:1
docs/dev/building.md:1
docs/dev/scripts.md:1
skills/academic/paper/SKILL.md:4
$ description length
1023
$ python3 skills/ordo/ordo-init/templates/sync_rules.py . --only glossary
ok: the plan-terms block equals the template
$ LC_ALL=C grep -n "[^ -~]" apply_tex_patch.py anchorize_tex.py gen_figures.py
exit 1
```

The character-set check line was `git status --short | awk '{print $2}' | grep -v '^\.scratch' | tr '\n' '\0' | xargs -0 perl -CSD -ne '<the rules file's expression>'` over the 20 changed files: it printed nothing, exit 0. `docs/figures/academic/paper` lists 15 files with `edit.svg` among them. The `git status --short docs/figures` lines are the first run's changes, the same after the second run. The last check, `LC_ALL=C grep` over the three Python files, printed nothing (exit 1 is grep's "no match").

## The grep of rule 14

`git grep -n -c -e '<name>' -- skills utils docs README.md` for each name the step adds or changes. Hits outside the step's paths, each read:

- `fill_gap`, `allowed-blocks`, `--find`, `paper edit`: `docs/roadmap.md` lines 26 and 27, entry 29's goal and gate, which describe what the step builds and stay true.
- `--find`: `skills/code/code-comments/SKILL.md` (`git diff --find-renames`), `skills/ordo/ordo-init/SKILL.md`, `templates/check_config.py` and its test: other commands' options of the same spelling, unrelated.
- `edit mode`: `docs/adr/README.md` line 71, the index row of ADR 0062 with its title, unchanged.
- `thirteen`: `docs/adr/0049-...md` line 22, "it adds a thirteenth mode against ADR 0043", the alternative 0049 rejected, which stays true; `skills/academic/researcher/SKILL.md` line 684, "the thirteen refusals", unrelated.
- `--marker`, `EDIT-REFUSED`, `G<n>`, `E<n>`, `fifteen figures`: no hit outside the step's paths.
- `git grep -n -i 'twelve\|eleven\b\|12 modes\|fourteen' -- skills utils docs README.md ':!docs/adr'` outside "twelve roles" and "twelve other": `docs/roadmap.md` 27 (the gate's own grep), 51 (another entry), `check_limits.test.sh` ("eleven pages"), an example of `paper-review-panel` ("Twelve positive cases"), `researcher/references/project_layout.md` 37: none counts `paper`'s modes.
- `git grep -l "response-letter"` outside `skills/academic/paper/` and `docs/adr`: `README.md`, the figures, `docs/glossary.md`, `docs/roadmap.md`, `skills/academic/researcher/references/handoff_schemas.md` line 648; none lists every mode of `paper` but the README's lifecycle text, rewritten.

Sentences about a changed file as a whole, reread after the change:

- `anchorize_tex.py` docstring line 2: "Build a block manifest for a LaTeX manuscript, or find the blocks that hold a text, without modifying it." (rewritten to hold with `--find`).
- `apply_tex_patch.py` docstring line 9: "A block no operation names cannot be silently rewritten, because no generation pass runs over it." Holds: a `fill_gap` op names its block.
- `SKILL.md` Steps: "The five scripts are run as ..." Holds: no script was added.
- `SKILL.md` Rules: "The project's manuscript folder holds only ... `<main>.pdf` beside the main `.tex` after a full, revision or edit run" (rewritten, since edit writes `<main>.pdf`).
- `SKILL.md` Agent prompts: "(12 total, matching the Agent Team table)" counts roles, unchanged.
- The two tests' head comments (line 2) list the new cases with the old ones, and their reason sentences now name the new cases' cost.

## Departures from the list and sentence rules

- `apply_tex_patch.py` docstring, the `validation` bullet: one sentence that enumerates every validation problem, as the existing bullet did; the list form of the docstring keeps one bullet per rejection kind.
- ADR 0062 Decisions 3 to 6: each decision stays one numbered item, as the ADR's form has it, so each holds several sentences.
- `SKILL.md` `### edit` item 1, the bullet on lines not read, and item 7, the bullet on the fresh agent: each holds a rule with its qualifiers, which "Lists and tables" keeps in one bullet.
- The glossary entry **edit mode** is one paragraph of six sentences, in the form of the other entries.
- `SKILL.md` description: one paragraph by the frontmatter rule.

## The terms

- **edit mode**: a new entry under "Ordo's own terms". Its "Stated in" names `skills/academic/paper/SKILL.md`, Steps, "edit": `grep -n "^### edit$" skills/academic/paper/SKILL.md` printed `484:### edit`; and ADR 0062, whose path `ls docs/adr/0062-*.md` printed.
- **incremental citation check**: changed to name the fresh agent of edit mode. Its "Stated in" gains `SKILL.md`, "edit" item 7: `grep -n "^7. When an applied op adds a cite command" skills/academic/paper/SKILL.md` printed `520:7. When an applied op adds a cite command, check those ops' citations.`; and `citation_compliance_agent.md`, "The incremental check": `grep -n "In edit mode no first check runs"` printed line 861.
- **case, of a skill's description**: used in the description's rewording ("without dropping a case it lists"): every case keeps a phrase.
- **refusal** and **stop** are used in `paper`'s own sense, as the skill already uses them in its Stops table.

## Files changed

From `git diff --numstat` (added, removed), run after the last change, and `wc -l` for the new SVG:

| File | Added | Removed |
|---|---|---|
| `README.md` | 2 | 2 |
| `docs/adr/0043-...md` | 1 | 1 |
| `docs/adr/0062-...md` | 7 | 7 |
| `docs/dev/building.md` | 3 | 3 |
| `docs/dev/scripts.md` | 3 | 3 |
| `docs/figures/academic/paper/edit.svg` | 90 (new) | 0 |
| `docs/figures/academic/paper/lifecycle.svg` | 24 | 17 |
| `docs/figures/academic/paper/run-folder.svg` | 12 | 11 |
| `docs/figures/gen_figures.py` | 52 | 5 |
| `docs/glossary.md` | 2 | 1 |
| `skills/academic/paper/SKILL.md` | 96 | 32 |
| `skills/academic/paper/agents/citation_compliance_agent.md` | 4 | 3 |
| `skills/academic/paper/agents/draft_writer_agent.md` | 22 | 2 |
| `skills/academic/paper/agents/intake_agent.md` | 1 | 0 |
| `skills/academic/paper/references/mode_selection_guide.md` | 21 | 0 |
| `skills/academic/paper/references/revision_patch_protocol.md` | 8 | 4 |
| `skills/academic/paper/templates/anchorize_tex.py` | 61 | 6 |
| `skills/academic/paper/templates/anchorize_tex.test.sh` | 77 | 2 |
| `skills/academic/paper/templates/apply_tex_patch.py` | 162 | 28 |
| `skills/academic/paper/templates/apply_tex_patch.test.sh` | 187 | 2 |
| `.scratch/29-paper-edit/agents/reviews/1-report.md` | this report | |


## Judgment calls the brief left open

- The description stays at 1,023 characters by these rewordings, no case dropped: "Every change to the manuscript is a patch" to "Every change is a patch"; "review the literature on a topic" to "review the literature"; "write an AI disclosure statement" to "write an AI disclosure". The two new phrases are "fill the gaps of my paper" and "change an author or affiliation".
- The whitespace rule of `--find`: a run of spaces and tabs holding at most one line break matches any such run, so no text is found across a blank line inside an environment either. The brief's item 2 reads "a run of spaces, tabs and line breaks", and Open item G (3) reads "single line breaks" with "a blank line still ending a block"; the script follows G (3).
- With `--marker`, the marker part of the text is matched exactly, so a marker wrapped across a line end in the `.tex` is not found. `apply_tex_patch.py` counts the marker exactly, so a wrapped marker could not be filled by a `fill_gap` op either; the item is then refused as found nowhere.
- The text of `--find` is stripped at both ends before the search, and a `--marker` that is empty is the usage error "the text of --find must hold the --marker once".
- `n_blocks_touched`, `blocks_untouched` and `block_touched_ratio` of the apply report count distinct blocks, so two `fill_gap` ops on one block count one block; with one op per block, as every earlier patch, the numbers are as before. Each `fill_gap` op's `chars_after` is the length of its own built block.
- The order of checks per op: an op on a block the file of allowed blocks does not name, or of a kind it does not allow, is reported before the duplicate-block check and the hash check.
- `SKILL.md` Steps 11: "Edit runs no reference fix, and names a `missing:` line in the final message", since ADR 0062 Decision 8 gives edit `cite-keys` and the compile fix only.
- `### edit` item 3 also prepares the `.bib`, with its last block allowed for `insert_after`, when an answer holds a cite command, so that the writer's `.bib` patch of item 8 has its manifest and its file of allowed blocks before the writer starts.
- `### edit` item 7 defines the blocks the run's patches changed, which item 7's `C<m>` patches and item 9's compile fix are confined to: in each file anchorized again after its patches, the blocks `--find` finds holding an answer of a `fill_gap` op or the new text of a change, and in the `.bib` the blocks after the block of the writer's `insert_after` op. It also starts one fresh citation compliance agent for the first patch with such ops and resumes it for each later one, one message per patch, as "The incremental check" does, and gives a `compile-fix` patch that adds a cite command the same check.
- `### edit` item 1 names the marker of a gap line as the text from `[GAP:` to the first `]` after it, and a gap line whose left side holds no marker or more than one is a line not read.
- The lifecycle figure gains the lane "/paper edit" between full and submit in the first row, with the part "Gaps answered and stated changes made, such as an author: before you submit or after".
- `SKILL.md` Steps 14 also names edit in the line on "Sources not read", since the fresh agent's report has that section.
- The figure `edit.svg` draws `--find`, the writer, the apply with its second patch, the session's questions, the fresh agent with its two stops, the compile and the final message; the stops drawn in every mode's note are not drawn.

## Host- or user-visible changes

- `apply_tex_patch.py`: before, `kind` was one of three and `--allowed-blocks` was an unknown argument (exit 2). After, `fill_gap` is a fourth kind whose block the script builds, and `--allowed-blocks <file>` confines a patch; a patch with no `fill_gap` op and no option behaves as before (P1 to P11).
- `anchorize_tex.py`: before, `--find` and `--marker` were unknown arguments (exit 2). After, `--find '<text>'` prints one block id per place and writes nothing, and `--marker` adds the occurrence.
- `/paper`: before, twelve modes and "Unknown mode" for `edit`. After, `/paper edit <main.tex> <edits file>` is the thirteenth mode, version 5.1.0.
- `README.md` line 57: "in twelve modes" to "in thirteen modes"; line 115 gains the lane "/paper edit".
- The figures `docs/figures/academic/paper/edit.svg` (new), `lifecycle.svg` (the edit lane) and `run-folder.svg` (the note names what edit runs).

## Anything in the brief that was wrong or impossible

- The brief's "What to build" 2 says "a run of spaces, tabs and line breaks", where Open item G (3), which the brief cites for it, says "single line breaks"; the script follows the ruling, as the judgment calls say. Nothing else in the brief was found wrong.

## Repair round 1

Everything in the round is done.

### 1. A gap marker wrapped across a line end

First run, the two new cases kept as tests (F12 in `anchorize_tex.test.sh`, G14 in `apply_tex_patch.test.sh`), run on the scripts as step 1 left them:

```
F12 a wrapped marker (0, '', '')
FAIL: anchorize_tex.py does not hold the behaviour above
G14 exit status {'result': 'rejected', 'kind': 'validation', 'problems': ["OP001: occurrence 1 of marker '[GAP: funding statement]' is above the count in block B0002, which holds it 0 times"]}
G14 the output None
FAIL: apply_tex_patch.py does not hold the behaviour above
```

Change: in `anchorize_tex.py` `find()`, the marker part of the pattern is `flexible(marker)`, and the occurrences are the places `flexible(marker)` finds in the block. In `apply_tex_patch.py`, `marker_spans()` finds the marker in the block under the same `WHITESPACE` rule and returns each place's span; a `fill_gap` op replaces that span, line break included; two ops on one place are told apart by the span. `is_gap_marker()` still checks the op's `marker` as written. Both docstrings, both test head comments, `SKILL.md` `### edit` items 2 and 5, the `fill_gap` bullet of `references/revision_patch_protocol.md`, the writer's "Paper's addition: the edit patch" and ADR 0062 Decisions 3 and 5 say that a marker is matched under that rule. After: both tests print their `PASS:` lines (below).

### 2. The blocks the compile fix and the C<m> patches are confined to

First read: `### edit` item 7 defined them as "the blocks `--find` finds holding an answer of a `fill_gap` op or the new text of a change". Change: item 7 now defines them as the `block_id`s of `ops_applied` in the apply reports of the run's patches of that file, with the check that the file anchorized again has the `n_blocks` of the manifest made before its first patch; when it differs, the `C<m>` patches and the compile fix of that file get no file of allowed blocks and are not applied, and their issues or lines are named in the final message (items 9 and 10). In the `.bib` they are the blocks the writer's `insert_after` op added. Item 9, the writer's "Paper's addition: the edit patch" and ADR 0062 Decision 8 say so.

### 3. No full re-emission in edit mode

First read: `### edit` item 6 said only "A rejection goes to the writer once, as Steps 10 says for every patch", and the Stops row offered full re-emission in every mode. Change: item 6 gains "At the stop "A patch that does not apply" an edit run offers re-anchorize and retry, or abort, and no full re-emission, since a patch over every block would reach blocks no item names." The Stops row's resume cell gains "in edit only retry or abort (edit item 6)". ADR 0062 Decision 4 gains the same sentence.

### 4. The ratio rule in "Paper's addition: the patch file"

The copied line on exit 3 stays as it is. The section gains three bullets: "A `fill_gap` op does not count toward the block ratio of the structural flag of "On exit 3".", "A patch applied with `--allowed-blocks` gets no block-ratio flag." and "The apply report's `block_touched_ratio` counts every block the patch touches, `fill_gap` ops included." Run before writing them, `fill_gap` ops on 4 of 5 blocks with `--check-only`, printing result, `block_touched_ratio` and `structural_flags`:

```
checked 0.8 []
exit 0
```

### 5. A fresh citation compliance agent for each patch

First read: item 7 said "Start a fresh citation compliance agent ... for the first patch that holds such ops, and resume it for each later one". Change: "Start a fresh citation compliance agent (Steps 8 and 9) for each patch that holds such ops, one agent for one patch, and resume none of them for another patch.", and item 9 gives a `compile-fix` patch that adds a cite command "a fresh agent of its own". This agrees with ADR 0062 Decision 7 and `citation_compliance_agent.md`, "The incremental check".

### 6. One rule per bullet

The two named bullets are split: the `--find` bullet into the search bullet and "The search is never run on the `.bib`, ...", and the writer's patch bullet into "It writes one patch per file.", the `fill_gap` bullet, the `replace_block` bullet, "A `replace_block` op keeps the block's own line breaks." and "Each op names its item ids." Every other bullet of `### edit` and of "Paper's addition: the edit patch" was read and split where it held two rules: item 1 (left side, marker, old and new text, duplicate ids), item 2 (refused gap and its sentence on more words), item 3 (the `fill_gap` and `replace_block` lines), item 5 (refusal and tag), item 6 (rejection, the second patch), item 7 (agent, its work, its claim check, the block ids and the count check), item 9 (compile fix and its file of allowed blocks), item 10 (the diff and its exit status, the named items); in the writer's section, the allowed block and kind, the marker, the `replace_block`, the refusal and tag, the `.bib` entry and `{?}`, the second patch and the compile fix blocks. One bullet keeps two sentences where the second explains the first, the writer's `marker` bullet ("The script finds the marker in the block ...").

### 7. The apply report with several fill_gap ops on one block

Run on two `fill_gap` ops on block B0002 of `Intro.\n\nFunded by [GAP: funder] under grant [GAP: grant number].\n` (65 characters), printing each op's `chars_before` and `chars_after`, `char_churn_ratio` and `net_growth_chars`. Before the change:

```
before: [('OP001', 56, 65), ('OP002', 56, 43)] char_churn_ratio 3.3846 net_growth_chars -4 n_chars 65
```

Change: after validation, each block's `fill_gap` ops get one built block, `filled_block()` with every gap of the block filled, as their `new_text`; `apply_ops()` writes it once per block; the churn sums each touched block once. The docstring says each op of one block reports the same `chars_after` and the churn counts the block once. After the change, with `--output`:

```
after: [('OP001', 56, 52), ('OP002', 56, 52)] char_churn_ratio 1.6615 net_growth_chars -4 n_chars 65
52: Funded by the Example Foundation under grant EX-123.
```

No test is kept for it, as the ruling says.

### 8. The .bib prepared for a change whose new text adds a cite command

First read: item 3 prepared the `.bib` "When an answer holds a cite command". Change: "When an answer holds a cite command, or a change's new text holds a cite command its old text does not, the `.bib` is prepared the same way, ...". Item 8's done criterion names the cite keys of the run's answers and new texts, and the writer's page says a cite command "in an answer or in a change's new text" cites a key of the `.bib`.

### The checks, run again after the round

```
$ sh skills/academic/paper/templates/apply_tex_patch.test.sh 2>&1 | tail -1
PASS: apply_tex_patch.py replaces, inserts after and deletes only the blocks a patch names with the manifest's hashes and writes the apply report, rejects a wrong hash, a stale manifest, two ops on a block, a stale op among good ones and an output equal to the patched .tex with exit 2 and nothing written, answers a heading change, a deleted section and more than 0.6 of the blocks with exit 3 and nothing written unless acknowledged, writes nothing with --check-only, fills only the marker and occurrence a fill_gap op names, several on one block, rejects each malformed fill_gap op with its reason, confines a patch to the blocks and kinds --allowed-blocks names, and refuses a malformed file of allowed blocks as a usage error
$ sh skills/academic/paper/templates/anchorize_tex.test.sh 2>&1 | tail -1
PASS: anchorize_tex.py leaves the .tex byte-identical, makes one block of a paragraph run and of an environment with a blank line inside, makes separate blocks of the paragraphs inside a document environment, writes a manifest whose blocks and separators hold the whole file, and with --find prints each place a block holds a text, wrapped or not, with the marker's occurrence under --marker, writing nothing
$ <character-set check over the changed files>
exit 0
$ python3 docs/figures/gen_figures.py > /dev/null
exit 0
$ shasum of docs/figures/academic/paper/*.svg before and after, diff
exit 0
$ git status --short docs/figures
 M docs/figures/academic/paper/lifecycle.svg
 M docs/figures/academic/paper/run-folder.svg
 M docs/figures/gen_figures.py
?? docs/figures/academic/paper/edit.svg
$ git ls-files -co --exclude-standard docs/figures/academic/paper | wc -l
      15
$ git grep -n -i 'twelve modes\|12 modes\|fourteen figures' -- skills README.md docs/dev docs/glossary.md
exit 1
$ git grep -n -i -c 'thirteen modes' -- skills/academic/paper/SKILL.md README.md docs/dev/building.md docs/dev/scripts.md
README.md:1
docs/dev/building.md:1
docs/dev/scripts.md:1
skills/academic/paper/SKILL.md:4
$ description length
1023
$ python3 skills/ordo/ordo-init/templates/sync_rules.py . --only glossary
ok: the plan-terms block equals the template
$ LC_ALL=C grep -n "[^ -~]" <the three Python files>
exit 1
```

The character-set check ran over the 20 changed files and printed nothing. The second figures run changed no SVG. `git status --short docs/figures` shows step 1's changes, which this round leaves as they were.

Grep of rule 14 for the round's changed statements: `git grep -n "finds holding an answer\|resume it for each later\|matched exactly\|marker_starts\|among its occurrences in the block\|marker's occurrences in the block" -- skills docs README.md` printed, after the last fix, nothing.

Files of this round, by `git diff --numstat` against the base after the round: `SKILL.md` 124 added and 33 removed, `draft_writer_agent.md` 31 and 2, `revision_patch_protocol.md` 11 and 4, `anchorize_tex.py` 59 and 6, `anchorize_tex.test.sh` 82 and 2, `apply_tex_patch.py` 174 and 30, `apply_tex_patch.test.sh` 196 and 2, ADR 0062 7 and 7; the other files are as step 1 left them.

## Repair round 2

Ruling I: a change `E<n>` is made by the new op kind `replace_text`, whose block `apply_tex_patch.py` builds itself. Worked in `.agents/worktrees/29-paper-edit-1` from main's head 86718ec. No git command that changes state was run.

### First run of every case on main's script

The cases R1 to R14 were added to `apply_tex_patch.test.sh` and run with `sh skills/academic/paper/templates/apply_tex_patch.test.sh` against `apply_tex_patch.py` as main holds it, before the script was changed. Every R case failed, and no P, G or L case failed. The lines, each cut at 150 characters:

```
R1 exit status (2, {'result': 'rejected', 'kind': 'validation', 'problems': ["OP001: kind must be one of ['delete_block', 'fill_gap', 'insert_after', 
R1 the output None
R1 the report names the op {'result': 'rejected', 'kind': 'validation', 'problems': ["OP001: kind must be one of ['delete_block', 'fill_gap', 'insert_
R2 exit status (2, {'result': 'rejected', 'kind': 'validation', 'problems': ["OP001: kind must be one of ['delete_block', 'fill_gap', 'insert_after', 
R2 the output None
R3 both places (2, {'result': 'rejected', 'kind': 'validation', 'problems': ["OP001: kind must be one of ['delete_block', 'fill_gap', 'insert_after', 
R4 exit status (2, {'result': 'rejected', 'kind': 'validation', 'problems': ["OP001: kind must be one of ['delete_block', 'fill_gap', 'insert_after', 
R4 both made None
R4 both ops report the built block {'result': 'rejected', 'kind': 'validation', 'problems': ["OP001: kind must be one of ['delete_block', 'fill_gap', 
R5 the problem {'result': 'rejected', 'kind': 'validation', 'problems': ["OP001: kind must be one of ['delete_block', 'fill_gap', 'insert_after', 'rep
R6 the problem {'result': 'rejected', 'kind': 'validation', 'problems': ["OP001: kind must be one of ['delete_block', 'fill_gap', 'insert_after', 'rep
R7 old blank the problem {'result': 'rejected', 'kind': 'validation', 'problems': ["OP001: kind must be one of ['delete_block', 'fill_gap', 'insert_af
R7 old holding a blank line the problem {'result': 'rejected', 'kind': 'validation', 'problems': ["OP001: kind must be one of ['delete_block', 'fill_g
R7 old not a string the problem {'result': 'rejected', 'kind': 'validation', 'problems': ["OP001: kind must be one of ['delete_block', 'fill_gap', 'in
R7 old missing the problem {'result': 'rejected', 'kind': 'validation', 'problems': ["OP001: kind must be one of ['delete_block', 'fill_gap', 'insert_
R7 new holding a blank line the problem {'result': 'rejected', 'kind': 'validation', 'problems': ["OP001: kind must be one of ['delete_block', 'fill_g
R7 new not a string the problem {'result': 'rejected', 'kind': 'validation', 'problems': ["OP001: kind must be one of ['delete_block', 'fill_gap', 'in
R7 new missing the problem {'result': 'rejected', 'kind': 'validation', 'problems': ["OP001: kind must be one of ['delete_block', 'fill_gap', 'insert_
R7 a new_text the problem {'result': 'rejected', 'kind': 'validation', 'problems': ["OP001: kind must be one of ['delete_block', 'fill_gap', 'insert_a
R8 the place removed (2, {'result': 'rejected', 'kind': 'validation', 'problems': ["OP001: kind must be one of ['delete_block', 'fill_gap', 'insert_af
R9 matched as written (2, {'result': 'rejected', 'kind': 'validation', 'problems': ["OP001: kind must be one of ['delete_block', 'fill_gap', 'insert_a
R10 a fill_gap the problem {'result': 'rejected', 'kind': 'validation', 'problems': ["OP001: kind must be one of ['delete_block', 'fill_gap', 'insert_
R10 a replace_block the problem {'result': 'rejected', 'kind': 'validation', 'problems': ["OP001: kind must be one of ['delete_block', 'fill_gap', 'in
R11 exit 3 (2, {'result': 'rejected', 'kind': 'validation', 'problems': ["OP001: kind must be one of ['delete_block', 'fill_gap', 'insert_after', 'rep
R12 applied with no flag (2, {'result': 'rejected', 'kind': 'validation', 'problems': ["OP001: kind must be one of ['delete_block', 'fill_gap', 'inser
R12 the output None
standard output is JSON ('', "usage: apply_tex_patch.py [-h] [--manifest MANIFEST] [--output OUTPUT]\n                          [--check-only] [--allo
R13 applied (2, {})
R13 a kind not allowed the problem {'result': 'rejected', 'kind': 'validation', 'problems': ["OP001: kind must be one of ['delete_block', 'fill_gap', 
R14 a blank line the problem {'result': 'rejected', 'kind': 'validation', 'problems': ["OP001: kind must be one of ['delete_block', 'fill_gap', 'inser
R14 a blank block the problem {'result': 'rejected', 'kind': 'validation', 'problems': ["OP001: kind must be one of ['delete_block', 'fill_gap', 'inse
FAIL: apply_tex_patch.py does not hold the behaviour above
```

R1 to R12 and R14 fail on main's rejection of the unknown kind; R13 fails because main's `--allowed-blocks` takes `replace_text` as an unknown kind and stops with a usage error, so standard output is not JSON. R14 is a case beyond the brief's list: an empty `new` that would leave a blank line or a blank block is refused, since it would split or empty the block and shift the block ids items 6, 7 and 9 of `### edit` rely on.

After the change: `sh skills/academic/paper/templates/apply_tex_patch.test.sh 2>&1 | tail -1` prints the line starting `PASS:`, with every case P1 to P11, G1 to G14, L1 to L6 and R1 to R14 passing. `sh skills/academic/paper/templates/anchorize_tex.test.sh 2>&1 | tail -1` prints `PASS: anchorize_tex.py leaves the .tex byte-identical, ...` (A1 to A4, F1 to F12, unchanged).

L-cases that use `replace_block`: L1, L2, L3, L4 and L5 are kept as cases of the kind check of `--allowed-blocks` (a kind not allowed, a block not named, two allowed kinds on two blocks, no ratio flag with the file, `--check-only`). They do not stand for how edit mode makes a change; R13 is the `--allowed-blocks` case of `replace_text`.

### Items

1. `skills/academic/paper/templates/apply_tex_patch.py`.
   - `KINDS` holds `replace_text`; `BUILT = {"fill_gap", "replace_text"}` names the kinds whose block the script builds.
   - `replace_text_problems()` checks a `new_text` on the op, `new` missing, not a string or holding a blank line, `old` missing, not a string, blank or holding a blank line, and `old` the block holds 0 times (message "old '<old>' is not in block <id>, which holds it 0 times"). It finds the places with `marker_spans()`, the whitespace rule of `fill_gap`.
   - A block takes several ops only when all are of one kind in `BUILT`; the problem otherwise reads "a block takes at most one op, or only fill_gap ops, or only replace_text ops" and names both ops and the block.
   - `overlap_problems()` names both ops when two `replace_text` ops of one block have overlapping places.
   - `built_block()` splices each op's answer or `new` over each of its places, on the block as the manifest holds it, and replaces `filled_block()`. A built block that is blank or holds a blank line is a validation problem naming the ops and the block. All problems are listed in one rejection.
   - `apply_ops()` writes a built block once; the block ratio of `structural_flags()` leaves out both kinds; the heading checks stay (R11 gets exit 3). The report gives each `replace_text` op of a block the built block as its new text, so each reports the same `chars_after` (R4 checks it) and churn counts the block once.
   - `--allowed-blocks` accepts `replace_text` through `KINDS` (R13).
   - The head docstring has a `replace_text` op in the patch example, two bullets on the kind and its fields, the one-block rule with "a block takes fill_gap ops only or replace_text ops only", `replace_text` in the example line of the allowed-blocks file, each new `validation` problem, and the ratio rule naming `replace_text`.
2. `apply_tex_patch.test.sh`: R1 to R14 with the helper `change()`; the head comment and the PASS line name them.
3. `SKILL.md`, `### edit`:
   - Item 3: `<block id> replace_text` on each block that holds a change's old text.
   - Item 5: a `replace_text` op for each block a change reaches, `old` and `new` as the edits file gives them; two changes in one block are two ops. The bullet on keeping line breaks is gone.
   - Item 6: the allowed blocks of the change patch name `replace_text`. The sentence on block ids now says that a `fill_gap` or `replace_text` op does not split or empty its block, that a new text can still change the block count by opening an environment it does not close and a `C<m>` patch's `replace_block` op can split a block, and that the blocks keep their ids when the `n_blocks` check holds; the `n_blocks` check is kept. The environment claim was run: a 4-block file whose second block holds `\begin{itemize}` with no `\end` anchorizes to 1 block.
   - Item 7: a `fill_gap` or `replace_text` op adds a cite command when its `answer` or its `new` holds one that its marker or its `old` did not; a `replace_block` op of the compile fix when its `new_text` holds one its old block did not, in a bullet of its own.
   - Steps 12: a patch with no cite command "for a `fill_gap` or `replace_text` op in the block `apply_tex_patch.py` built for it".
   - `metadata.version` stays `"5.1.0"` (`grep -n '^  version' skills/academic/paper/SKILL.md` prints `5:  version: "5.1.0"`).
4. `draft_writer_agent.md`: "Paper's addition: the edit patch" gives a change one `replace_text` op per block, `old` and `new` from the edits file, the script keeping every other byte; two changes in one block are two ops, each naming its id; two changes whose old texts overlap in one block are not both made there and are named in the final message, since the script refuses overlapping places. The retyping bullets are gone. Rule 3 names `replace_text` in edit mode with its one-block rule; rule 5 names the `new` of a `replace_text` op.
5. `revision_patch_protocol.md`: a `replace_text` op in the JSON example, the kind in the kinds bullet, its fields and its built block, the rule that `old` must stand in the block and places must not overlap, the rule that a built block is not blank and holds no blank line, the ratio bullet naming both kinds with the heading check kept, `block_touched_ratio` naming both kinds, the one-block rule and "a block takes `fill_gap` ops only or `replace_text` ops only", and the row `E<n>` made by a `replace_text` op. The general bullet "The agent writes each rewritten block whole" now reads "the block of each `replace_block` op whole", since a `replace_text` op has no block text. `citation_compliance_agent.md`, "The incremental check": the new text of a `replace_text` op is the block the script built for it.
6. Other pages: `docs/glossary.md` **edit mode** names the `replace_text` op and that the script builds the block; `docs/figures/gen_figures.py` node W reads "Draft writer: a fill_gap op per gap, a replace_text op per block of a change", and `edit.svg` is drawn again (viewed as PNG with `rsvg-convert`; the label fits its box); `docs/dev/building.md` line 10 and `docs/dev/scripts.md` line 27 name `replace_text`. `README.md` names no op kind (`grep -n 'fill_gap\|replace_block\|op kind' README.md` prints nothing), and its lifecycle alt text names no writer node, so it is unchanged.
7. ADR 0062, status `proposed`: Decision 4 names `replace_text` alone on a block that holds a change's old text; Decision 5 states both kinds, the fields of `replace_text`, the splice under the whitespace rule, the one-kind rule, the refusal of a blank built block and the ratio rule; Decision 6 has the writer write a `replace_text` op per block of a change and no block text; "Alternatives rejected" gains `replace_block` for a change, rejected because the writer retypes the whole block and the script cannot tell a stray change from the asked one. The Context bullet on `replace_block` stays. Consequences now says `apply_tex_patch.py` gains the op kinds `fill_gap` and `replace_text`, which the old "an op kind" made false.

### The grep of item 6

`grep -rn 'replace_block\|fill_gap\|new_text' skills/academic/paper docs README.md`, after the change, leaving out the script, its test and the SVGs. Each hit on the edit mode that names `replace_block` or `new_text` and was left:

- `SKILL.md:542`: a `C<m>` patch's `replace_block` op can split a block. True: the citation compliance agent's patches are `replace_block` ops.
- `SKILL.md:551`: the compile fix's `replace_block` op and its `new_text`. The compile fix rewrites the failing block; it is not a change `E<n>`.
- `SKILL.md:558` and `SKILL.md:565`: the `C<m>` patches and the compile fix applied with `replace_block` allowed. Same reason.
- `SKILL.md:288`: Steps 12, `new_text` of the other kinds beside the built block of both built kinds. True for every mode.
- `draft_writer_agent.md:578` and `:580`: rules 3 and 5 name `replace_block` and `new_text` for every mode, with `replace_text` added for edit mode.
- `draft_writer_agent.md:745`: the compile fix of an edit run with `replace_block` ops. Not a change.
- `revision_patch_protocol.md:71`, `:79`, `:92`, `:126`, `:128`: the example op, the kinds bullet, the whole-block rule now limited to `replace_block`, and "A patch over every block", which edit mode does not offer. True for the other modes.
- `visualization_agent.md:529`, `:532`, `:543`, `:544`: the figures patch, not edit mode.
- `templates/lookup.py:2119`, `:2315`: the function name `write_new_text`, not the op field.
- `docs/roadmap.md:26`: the goal of the entry names `fill_gap` for a gap and says nothing on how a change is made, so it stays true; the roadmap is not in this round's paths.
- `docs/adr/0062-...md:10` and `:31`: the Context bullet the brief keeps, and the older rejected alternative of a `"gap"` field.

`grep -n 'replace_block' skills/academic/paper/SKILL.md skills/academic/paper/agents/draft_writer_agent.md` prints:

```
skills/academic/paper/agents/draft_writer_agent.md:578:3. **Closed op vocabulary**: `replace_block` / `insert_after` / `delete_block`, and in edit mode also `fill_gap` and `replace_text` (...)
skills/academic/paper/agents/draft_writer_agent.md:745:- The compile fix of an edit run answers the failing lines the session gives, as "The compile fix" says, with `replace_block` ops only on the blocks its file of allowed blocks names.
skills/academic/paper/SKILL.md:542:   - A new text can still change the number of blocks, by opening an environment it does not close, and a `C<m>` patch's `replace_block` op can split a block.
skills/academic/paper/SKILL.md:551:   - A `replace_block` op of the compile fix (item 9) adds a cite command when its `new_text` holds one its old block did not.
skills/academic/paper/SKILL.md:558:   - Apply each agent's `C<m>` patches (Steps 10) with a file of allowed blocks that names each block the run's patches changed (item 6) with `replace_block`, unless the block count of item 6 differs.
skills/academic/paper/SKILL.md:565:   - The `compile-fix` patch is applied with a file of allowed blocks that names those blocks with `replace_block`.
```

Each edit-mode hit is the compile fix or the `C<m>` patches, neither of which makes a change `E<n>`; line 578 is the vocabulary of every mode. No edit-mode sentence has the writer retype a block for a change.

### Checks

- `sh skills/academic/paper/templates/apply_tex_patch.test.sh 2>&1 | tail -1`: `PASS: apply_tex_patch.py replaces, inserts after and deletes only the blocks a patch names ...`
- `sh skills/academic/paper/templates/anchorize_tex.test.sh 2>&1 | tail -1`: `PASS: anchorize_tex.py leaves the .tex byte-identical, ...`
- The character-set perl check over `git status --short` minus `.scratch`: no line printed, exit 0.
- `python3 docs/figures/gen_figures.py` exits 0 twice; `shasum` of every SVG under `docs/figures` after the first run and after the second, compared with `diff`: identical. `git ls-files -co --exclude-standard docs/figures/academic/paper | wc -l` prints 15, edit.svg among them.
- `git grep -n -i 'twelve modes\|12 modes\|fourteen figures' -- skills README.md docs/dev docs/glossary.md` prints nothing (exit 1); `git grep -l 'thirteen modes'` lists `README.md`, `docs/dev/building.md`, `docs/dev/scripts.md`, `skills/academic/paper/SKILL.md`.
- Description length: 1023.
- `python3 skills/ordo/ordo-init/templates/sync_rules.py . --only glossary`: `ok: the plan-terms block equals the template`.
- `LC_ALL=C grep -n '[^ -~]' skills/academic/paper/templates/apply_tex_patch.py docs/figures/gen_figures.py`: nothing (exit 1).
- Rule 14: `grep -rln 'replace_text' skills utils docs README.md` lists SKILL.md, the protocol, the writer and citation pages, the script and its test, the glossary, ADR 0062, gen_figures.py, edit.svg, building.md and scripts.md. The new function names `BUILT`, `replace_text_problems`, `overlap_problems` and `built_block` stand only in the script; `filled_block` stands nowhere.
- No shipped file changed in this round names a private file; every example (`Example University`, `Example Institute`, `Sample Town`, `J. Doe`) is made up.

### Host- and user-visible changes

- `apply_tex_patch.py`: before, a change was a `replace_block` op whose block the writer typed whole, and the script accepted any text in it; now a `replace_text` op with `old` and `new` changes only the places of `old`, and the script refuses an op whose old text is absent, overlapping places, a blank or blank-line field, a `new_text` on the op, a mix with another kind on one block, and a built block that is blank or holds a blank line. `--allowed-blocks` accepts `replace_text`; before, it was a usage error.
- `/paper edit`: before, the draft writer retyped each block a change reached; now it writes `old` and `new` and no block text, and two changes in one block are two ops instead of one shared op.
- `edit.svg`: the writer's box reads "a replace_text op per block of a change" instead of "a replace_block op per block of a change".

Everything in the round is done.

## Repair round 3

Rulings K and L. In edit mode the writer writes `replace_block` ops, and the scripts are the 277c29c scripts with only `--allowed-blocks` added to `apply_tex_patch.py` and only `--find` added to `anchorize_tex.py`. The work was done in `.agents/worktrees/29-paper-edit-1` on base bc9650c. No git command that changes state was run.

### Open item for the coordinator: the roadmap gate names fill_gap cases

`docs/roadmap.md` line 27, the gate of entry 29, asks for `apply_tex_patch.test.sh` to hold "cases for a `fill_gap` op applied with only the marker replaced, a `replace_block` on a block `--allowed-blocks` allows only `fill_gap` on (refused)". After rulings K and L, no test can hold those cases. Line 26, the goal, says "A gap is filled by a `fill_gap` op whose new block `apply_tex_patch.py` builds itself", which is now false. I left both lines unchanged. The roadmap is not among the paths of this round, and a goal or gate of an entry is changed through the `roadmap` skill with the user's approval or a quoted ruling. The gate has to be renamed before the plan can close. It could ask for a `replace_block` refused on a block that `--allowed-blocks` does not name and a `delete_block` refused on a block that allows only `replace_block`, which are L2 and L1 as they now stand.

### Run of every case before the change

On the worktree's tree at bc9650c, before any change:
- `sh skills/academic/paper/templates/apply_tex_patch.test.sh` exited 0 with `PASS: apply_tex_patch.py replaces, inserts after and deletes ...` (P1 to P11, G1 to G15, L1 to L6 and R1 to R14).
- `sh skills/academic/paper/templates/anchorize_tex.test.sh` exited 0 with `PASS: anchorize_tex.py leaves the .tex byte-identical, ...` (A1 to A4 and F1 to F12).

After the change, both print a line starting `PASS:`:
- `apply_tex_patch.test.sh` holds P1 to P11 and L1 to L6.
- `anchorize_tex.test.sh` holds A1 to A4, F1 to F8 and F10.

A patch with the removed kinds, run after the change (`apply_tex_patch.py k.tex k.patch.json --check-only` on a made-up two-block file), exits 2 with:

```
"OP001: kind must be one of ['delete_block', 'insert_after', 'replace_block'], got 'fill_gap'",
"OP002: kind must be one of ['delete_block', 'insert_after', 'replace_block'], got 'replace_text'"
```

`anchorize_tex.py k.tex --find 'x' --marker 'x'` now exits 2 with `anchorize_tex.py: error: unrecognized arguments: --marker ...`.

### Items

1. `apply_tex_patch.py` is built from the 277c29c file with `--allowed-blocks` added. The diff is quoted below. The apply report is the 277c29c report: each op once, `chars_after` its `new_text`, and churn and touched blocks as 277c29c computes them. The example line of the allowed-blocks file in the docstring reads "B0012 replace_block" or "B0031 replace_block insert_after".
2. `apply_tex_patch.test.sh` is the 277c29c file with these changes:
   - The helpers `allowed()`, `rejected()` and `usage()` are added, with L1 to L6 written with the remaining kinds:
     - L1: a `delete_block` on a block that allows only `replace_block` is refused.
     - L2: a `replace_block` on a block the file does not name is refused, and no output is written.
     - L3: a `replace_block` and an `insert_after` on the blocks and kinds the file names are applied, and the output is checked.
     - L4: two `replace_block` ops on both blocks are applied with no ratio flag, and the output is checked.
     - L5: `--check-only` with an op on a block the file does not name is refused.
     - L6: the five malformed files are usage errors, with the unknown kind `replace_blok` and the repeated block `B0002 replace_block` / `B0002 insert_after`.
   - G1 to G15 and R1 to R14 are removed.
   - The head comment and the PASS line name the L cases.
   - `git diff 277c29c` of the test prints only two `-` lines, the head comment and the PASS line, so P1 to P11 are byte for byte as 277c29c holds them.
3. `anchorize_tex.py` is the 277c29c file with `--find` added. The diff is quoted below. `--marker`, its two usage errors, its docstring sentences and the marker branch of `find()` are removed. `find(path, text)` prints the block id once per place. `anchorize_tex.test.sh` loses F9, F11 and F12, and loses the "--marker alone" row of F10, which now runs on the file of F8. The head comment and the PASS line no longer name `--marker`. Its only `-` lines against 277c29c are the head comment and the PASS line, so A1 to A4 are as 277c29c holds them.
4. `SKILL.md`:
   - Item 2 runs `--find` with a gap's whole left side or a change's old text. The two `--marker` bullets are replaced by one bullet on the whitespace rule, which F3 tests.
   - Item 3 names `<block id> replace_block` on each block that holds a gap's place or a change's old text. The bullet that a block holding both is named for its gap only is removed.
   - Item 5 has these bullets:
     - one `replace_block` op per block a gap or a change reaches, with the block whole as its `new_text`
     - the marker replaced by the answer, and each place of the old text by the new text
     - every other character and the block's line breaks kept
     - one op for a block that holds several items, naming every id
     - a place where the old text stands only as part of something the change does not mean, such as a cite key, left and named
   - The `fill_gap`, `replace_text`, overlap and blank-block bullets of item 5 are removed.
   - Item 6 loses the four bullets of the two-patch sequence. The bullets on block ids now say that a `replace_block` op whose `new_text` holds a blank line splits its block, and that a `new_text` that opens an environment it does not close also changes the number of blocks. The `n_blocks` check and what follows a differing count are kept. I ran both claims:
     - A four-block file with a blank line added inside a paragraph anchorizes to 4 blocks against 3.
     - A four-block file whose second block holds `\begin{itemize}` with no `\end` anchorizes to 1 block against 4.
   - Item 7: "An op adds a cite command when its `new_text` holds one its old block did not."
   - Item 10 loses the overlap line and the blank-block line. The line on what the writer left reads "each block the writer left, and each place of an old text the writer left as part of something the change does not mean, with its reason".
   - Steps 12's sentence is back to the 277c29c text.
   - `grep -n 'fill_gap\|replace_text\|--marker\|occurrence' skills/academic/paper/SKILL.md` prints nothing. `metadata.version` stays `"5.1.0"`.
5. The other skill pages:
   - The writer's page, "Paper's addition: the edit patch", has the shape of item 5: one `replace_block` op per block, a wrapped marker or old text replaced with its line break, every other character kept, one op naming every id, and a place inside a cite key, a label or a URL left and named. The resume bullets of the two-patch sequence are removed, and the input bullet now says what `--find` prints for a gap and for a change.
   - Rule 3 of the writer's page is the 277c29c text plus "in edit mode a patch of a `.tex` holds `replace_block` ops only and the `.bib` patch one `insert_after` op". Rule 5 is the 277c29c text.
   - `revision_patch_protocol.md` has the 277c29c JSON example, the 277c29c kinds bullet, the 277c29c one-op bullet and the 277c29c whole-block bullet. It keeps the `cover-letter.tex` clause and "no block-ratio flag" with `--allowed-blocks`. It gains one bullet on the two rejections of `--allowed-blocks`. The rows `G<n>` and `E<n>` are made by `replace_block` ops.
   - `citation_compliance_agent.md`, "The incremental check", has no sentence on a built block.
   - `mode_selection_guide.md`: "Agents Used" names the citation compliance agent for "an answer or a new text" that adds a cite command. `intake_agent.md` names no op kind and is unchanged.
6. The docs pages:
   - `docs/glossary.md`, **edit mode**: the writer writes one `replace_block` op per block a gap or a change reaches.
   - `docs/dev/building.md` lines 9 and 10 no longer name `--marker`, `fill_gap` or `replace_text`.
   - `docs/dev/scripts.md` lines 26 and 27 describe `--find` once per place, and apply_tex_patch.py without the built kinds.
   - `docs/figures/gen_figures.py`, `paper_edit_graph()`: the node W reads "Draft writer: one replace_block op per block a gap or a change reaches". The node W2 and its two edges are removed. `edit.svg` is redrawn and viewed as PNG.
   - The lifecycle lane and the run-folder note name no op kind, and the redraw leaves `lifecycle.svg` and `run-folder.svg` unchanged (`git status --short docs/figures` lists only `edit.svg` and `gen_figures.py`).
   - `README.md` names no op kind and is unchanged.
7. ADR 0062, status `proposed`:
   - Decision 3 has no `--marker`.
   - Decision 4 names `replace_block` on each block that holds a gap's left side or a change's old text.
   - Decision 5 states the writer's `replace_block` op for a gap and for a change, with the script unchanged but for `--allowed-blocks`, the one op per block, the place left and named, and the count check for a split or an unclosed environment.
   - Decision 6 states one op of one patch for a block that holds both, and no two-patch sequence.
   - "Alternatives rejected" gains the op kinds `fill_gap` and `replace_text`, rejected for the reasons the brief gives. The `"gap"` field bullet now rejects that field because it adds a check the other modes do not use and the word diff already shows every change, so no sentence argues for `fill_gap`. The bullet that rejected `replace_block` for a change is removed.
   - Consequences names only `--allowed-blocks` and `--find`.

### The two script diffs

`git diff 277c29c -- skills/academic/paper/templates/apply_tex_patch.py skills/academic/paper/templates/anchorize_tex.py`, whole:

```diff
diff --git a/skills/academic/paper/templates/anchorize_tex.py b/skills/academic/paper/templates/anchorize_tex.py
index eb26631..c74aabf 100644
--- a/skills/academic/paper/templates/anchorize_tex.py
+++ b/skills/academic/paper/templates/anchorize_tex.py
@@ -1,7 +1,10 @@
 #!/usr/bin/env python3
-r"""Build a block manifest for a LaTeX manuscript, without modifying it.
+r"""Build a block manifest for a LaTeX manuscript, or find the blocks that hold a text, without modifying it.
 
-Usage: anchorize_tex.py <tex> [--print-blocks]
+Usage:
+
+    anchorize_tex.py <tex> [--print-blocks]
+    anchorize_tex.py <tex> --find '<text>'
 
 The manifest anchors each block of the manuscript by its offset and its hash. An HTML comment marker such as <!--block:B0001--> is not a comment in LaTeX and would land in the output, so the .tex stays byte-identical and the anchors live in a sidecar manifest. The manifest is the only source of the hashes a patch carries: a writer copies them and does not compute them, so a writer that was looking at different text than the file holds is caught when the patch is applied.
 
@@ -9,19 +12,21 @@ Blocks are the runs of non-blank lines at environment depth zero, so a table, fi
 
 Run it at the start of every revision round and rewrite nothing between this and apply_tex_patch.py, since any rewrite of the .tex invalidates the manifest.
 
+--find '<text>' searches the blocks for a text and writes nothing: no manifest is written, and a manifest beside the .tex is left as it was. The search is exact, except that a run of spaces and tabs holding at most one line break, in the text and in the block, matches any such run, and the whitespace at the text's two ends is dropped. A blank line ends a block outside an environment, and no text is found across a blank line inside one either. A quote, a backslash or a brace in the text is matched as that character.
+
 Reads: the .tex, as UTF-8.
 
-Writes: <tex>.block-manifest.json beside the .tex, replaced when it exists. It holds the schema name tex_block_manifest/1, the .tex's path, hash and size, and for each block its id (B0001, B0002, ...), hash, character span, section and first line. Once the manifest is written, the script checks that its blocks and the text between them rebuild the .tex.
+Writes, without --find: <tex>.block-manifest.json beside the .tex, replaced when it exists. It holds the schema name tex_block_manifest/1, the .tex's path, hash and size, and for each block its id (B0001, B0002, ...), hash, character span, section and first line. Once the manifest is written, the script checks that its blocks and the text between them rebuild the .tex.
 
-Prints: "<manifest path>: <n> blocks, <c>/<t> chars in blocks", and with --print-blocks one line per block with its id, its section and its first line.
+Prints: "<manifest path>: <n> blocks, <c>/<t> chars in blocks", and with --print-blocks one line per block with its id, its section and its first line. With --find it prints one line per place a block holds the text, in the manifest's order, so a block that holds the text twice gives two lines, each the block id. A text found nowhere prints nothing.
 
 Errors, each printed on standard error:
 
-- argparse's usage message and "anchorize_tex.py: error: ...", for a missing <tex> or an unknown option.
+- argparse's usage message and "anchorize_tex.py: error: ...", for a missing <tex>, an unknown option, "--find needs a text that is not blank" and "--find is not allowed with --print-blocks".
 - A Python traceback, for any other failure, such as a .tex that does not exist, cannot be read or is not valid UTF-8. No manifest is written for such a .tex.
 - An AssertionError traceback, "manifest spans do not reconstruct the file", when the blocks and the text between them do not rebuild the .tex. The manifest is already written then.
 
-Exit status: 0 when the manifest was written or --help was printed, 2 for argparse's usage error, 1 for either traceback.
+Exit status: 0 when the manifest was written, when --find searched the file, found the text or not, or when --help was printed, 2 for argparse's usage error, 1 for either traceback.
 """
 from __future__ import annotations
 
@@ -37,6 +42,8 @@ END = re.compile(r"\\end\{([^}]+)\}")
 # paragraph, so counting them would make the entire body one block.
 CONTAINERS = {"document", "frontmatter"}
 SECTION = re.compile(r"\\(section|subsection|subsubsection)\*?\{(.*?)\}")
+# A run of spaces and tabs with at most one line break: a blank line is never matched.
+WHITESPACE = r"(?:[ \t]+(?:\n[ \t]*)?|\n[ \t]*)"
 
 
 def sha256(text: str) -> str:
@@ -103,13 +110,40 @@ def build(path: Path) -> dict:
     }
 
 
+def flexible(text: str) -> str:
+    """The pattern of text with each run of whitespace in it matching WHITESPACE."""
+    return "".join(WHITESPACE if part.isspace() else re.escape(part)
+                   for part in re.split(r"(\s+)", text) if part)
+
+
+def find(path: Path, text: str) -> list[str]:
+    """One line per place a block of path holds text: the block id."""
+    pattern = re.compile(flexible(text.strip()))
+    source = path.read_text(encoding="utf-8")
+    lines = []
+    for block in build(path)["blocks"]:
+        body = source[block["char_start"]:block["char_end"]]
+        lines += [block["block_id"]] * len(pattern.findall(body))
+    return lines
+
+
 def main() -> None:
     ap = argparse.ArgumentParser()
     ap.add_argument("tex")
     ap.add_argument("--print-blocks", action="store_true",
                     help="also print each block's id, section and first line")
+    ap.add_argument("--find", metavar="TEXT",
+                    help="print the id of each block that holds TEXT, once per place; write nothing")
     args = ap.parse_args()
+    if args.find is not None and not args.find.strip():
+        ap.error("--find needs a text that is not blank")
+    if args.find is not None and args.print_blocks:
+        ap.error("--find is not allowed with --print-blocks")
     path = Path(args.tex)
+    if args.find is not None:
+        for line in find(path, args.find):
+            print(line)
+        return
     manifest = build(path)
     out = Path(str(path) + ".block-manifest.json")
     out.write_text(json.dumps(manifest, indent=2) + "\n", encoding="utf-8")
diff --git a/skills/academic/paper/templates/apply_tex_patch.py b/skills/academic/paper/templates/apply_tex_patch.py
index 2515052..6ead872 100644
--- a/skills/academic/paper/templates/apply_tex_patch.py
+++ b/skills/academic/paper/templates/apply_tex_patch.py
@@ -3,8 +3,8 @@ r"""Apply a block patch to a LaTeX manuscript, fail-closed.
 
 Usage:
 
-    apply_tex_patch.py <base> <patch> --output <output> [--manifest <manifest>] [--acknowledge-structural]
-    apply_tex_patch.py <base> <patch> --check-only [--manifest <manifest>] [--acknowledge-structural]
+    apply_tex_patch.py <base> <patch> --output <output> [--manifest <manifest>] [--allowed-blocks <file>] [--acknowledge-structural]
+    apply_tex_patch.py <base> <patch> --check-only [--manifest <manifest>] [--allowed-blocks <file>] [--acknowledge-structural]
 
 The script applies the operations of a patch to the blocks that anchorize_tex.py recorded in the manifest of <base>. A block no operation names cannot be silently rewritten, because no generation pass runs over it. That property belongs to this script and not to the model, and it does not make the edits themselves better. Structural rewrites are not protected by it: they are flagged and refused unless acknowledged. Validation is complete before a byte is written, and the base file is never modified.
 
@@ -31,11 +31,14 @@ Patch document, JSON:
 - base_file is not read. base_sha256, when the patch has it, must equal the manifest's. round is copied to the apply report.
 - A block takes at most one op. An op's old_hash must equal the manifest's hash of its block, and the manifest must describe <base> as it is on disk.
 
+The file of allowed blocks, given with --allowed-blocks, holds one line per block: the block id, then one or more op kinds, separated by spaces, such as "B0012 replace_block" or "B0031 replace_block insert_after". A blank line is skipped. With it, an op on a block the file does not name, and an op of a kind its block's line does not name, are validation problems, with --check-only too.
+
 Reads:
 
 - <base>, as UTF-8.
 - The manifest anchorize_tex.py wrote, <base>.block-manifest.json unless --manifest names another.
 - <patch>, a JSON document.
+- With --allowed-blocks, the file of allowed blocks.
 
 Writes: with --output, the patched text to <output>, and the apply report to <output>.apply-report.json. With --check-only nothing is written, and --output is ignored. The base is never written.
 
@@ -45,20 +48,21 @@ When the patch is not applied, the script prints {"result": "rejected", "kind":
 
 - stale-manifest, when the manifest does not describe <base> as it is on disk. The check stops the validation at once.
 - schema, when the patch's ops are missing or empty. The check stops the validation at once, and the problems found before it are listed with it.
-- validation, for every other problem of the patch: a schema that is not tex_revision_patch/1, a base_sha256 that differs from the manifest's, an unknown kind, a block_id the manifest does not hold, a block addressed twice, an old_hash that is not the manifest's, a block whose text in <base> is not the text the manifest hashes, no roadmap item, and a missing or blank new_text. All the problems found are listed, and none of the ops is applied.
-- structural, when the patch touches more than 0.6 of the blocks, changes the number of \section, \subsection and \subsubsection headings (starred or not), or rewrites the kind or the title of one. --acknowledge-structural applies the patch anyway and keeps the flags in the apply report.
+- validation, for every other problem of the patch: a schema that is not tex_revision_patch/1, a base_sha256 that differs from the manifest's, an unknown kind, a block_id the manifest does not hold, a block addressed twice, an old_hash that is not the manifest's, a block whose text in <base> is not the text the manifest hashes, no roadmap item, a missing or blank new_text, and, with --allowed-blocks, an op on a block the file does not name or of a kind its block's line does not name. All the problems found are listed, and none of the ops is applied.
+- structural, when the patch changes the number of \section, \subsection and \subsubsection headings (starred or not), rewrites the kind or the title of one, or, without --allowed-blocks, touches more than 0.6 of the blocks. A file of allowed blocks already confines the patch to the blocks it names, so a patch applied with it is not measured by that ratio. --acknowledge-structural applies the patch anyway and keeps the flags in the apply report.
 - output, when --output is the base file.
 - self-check, when a block no op names is not in the written output, or when the output is not the one the ops rebuild. The output is removed then.
 
 Errors, each printed on standard error:
 
 - argparse's usage message and "apply_tex_patch.py: error: ...", for a missing <base> or <patch>, an unknown option, and "--output is required unless --check-only is used". The last one is printed after the patch has passed validation.
+- The same usage message and "apply_tex_patch.py: error: --allowed-blocks <file>: ...", for a file of allowed blocks that cannot be read, and, naming the line, for a line that is not a block id followed by one or more op kinds, an unknown op kind, a block already named on an earlier line, and a block id the manifest does not hold. It is printed before the patch is validated.
 - A Python traceback, for any other failure, such as a base, a manifest or a patch that cannot be read, is not valid UTF-8 or is not valid JSON, or an output that cannot be written.
 
 Exit status:
 
 - 0 when the patch was applied or checked, or --help was printed.
-- 2 for a validation rejection (kinds stale-manifest, schema, validation and output) and for argparse's usage error. The base is untouched.
+- 2 for a validation rejection (kinds stale-manifest, schema, validation and output) and for argparse's usage error, a file of allowed blocks that is malformed or cannot be read among them. The base is untouched.
 - 3 for a structural flag that was not acknowledged. Rerun with --acknowledge-structural if the structural change is intended.
 - 4 for a self-check failure, which is a defect of this script.
 - 1 for a traceback.
@@ -87,7 +91,8 @@ def fail(code: int, kind: str, problems: list[str]) -> None:
     sys.exit(code)
 
 
-def validate(base: str, manifest: dict, patch: dict) -> list[dict]:
+def validate(base: str, manifest: dict, patch: dict,
+             allowed: dict[str, set[str]] | None = None) -> list[dict]:
     problems: list[str] = []
     if patch.get("schema") != SCHEMA:
         problems.append(f"schema must be {SCHEMA!r}, got {patch.get('schema')!r}")
@@ -119,6 +124,13 @@ def validate(base: str, manifest: dict, patch: dict) -> list[dict]:
         if bid not in by_id:
             problems.append(f"{tag}: block_id {bid!r} is not in the manifest")
             continue
+        if allowed is not None and bid not in allowed:
+            problems.append(f"{tag}: block {bid} is not named in the file of allowed blocks")
+            continue
+        if allowed is not None and kind not in allowed[bid]:
+            problems.append(f"{tag}: kind {kind} is not allowed on block {bid}; the file of "
+                            f"allowed blocks allows {' '.join(sorted(allowed[bid]))}")
+            continue
         if bid in seen_blocks:
             problems.append(
                 f"{tag}: block {bid} is already addressed by {seen_blocks[bid]}; a block takes "
@@ -169,16 +181,18 @@ def apply_ops(base: str, resolved: list[dict]) -> str:
     return out
 
 
-def structural_flags(base: str, out: str, resolved: list[dict], n_blocks: int) -> list[str]:
+def structural_flags(base: str, out: str, resolved: list[dict], n_blocks: int,
+                     confined: bool) -> list[str]:
     """What makes a patch structural: it rewrites or removes a heading, it changes the section
     count, or it touches so many blocks that it is a rewrite in patch clothing. The measure is the
-    fraction of BLOCKS touched, which is what the blast-radius guarantee is about. How much a
+    fraction of BLOCKS touched, which is what the blast-radius guarantee is about, and a patch
+    confined by a file of allowed blocks is not measured by it. How much a
     touched block grows is reported (char_churn_ratio, net_growth_chars) but does not gate: a
     section that triples because a referee asked for a table that did not exist is not a
     restructure."""
     flags = []
     ratio = len(resolved) / max(n_blocks, 1)
-    if ratio > BLOCK_RATIO_LIMIT:
+    if not confined and ratio > BLOCK_RATIO_LIMIT:
         flags.append(f"block_touched_ratio {ratio:.3f} ({len(resolved)} of {n_blocks} blocks) "
                      f"exceeds {BLOCK_RATIO_LIMIT}")
     before, after = SECTION_RE.findall(base), SECTION_RE.findall(out)
@@ -207,6 +221,35 @@ def self_check(base: str, written: str, resolved: list[dict], manifest: dict) ->
     return problems
 
 
+def read_allowed(ap: argparse.ArgumentParser, path: str, manifest: dict) -> dict[str, set[str]]:
+    """The file of allowed blocks as {block id: allowed kinds}; a usage error for a bad file."""
+    try:
+        text = Path(path).read_text(encoding="utf-8")
+    except (OSError, UnicodeDecodeError) as error:
+        ap.error(f"--allowed-blocks {path}: the file cannot be read: {error}")
+    known = {b["block_id"] for b in manifest["blocks"]}
+    allowed: dict[str, set[str]] = {}
+    named_on: dict[str, int] = {}
+    for number, line in enumerate(text.splitlines(), start=1):
+        fields = line.split()
+        if not fields:
+            continue
+        where = f"--allowed-blocks {path}: line {number}"
+        if len(fields) < 2:
+            ap.error(f"{where}: {line!r} is not a block id followed by one or more op kinds")
+        bid, kinds = fields[0], set(fields[1:])
+        unknown = sorted(kinds - KINDS)
+        if unknown:
+            ap.error(f"{where}: unknown op kind {unknown[0]!r}; the kinds are {sorted(KINDS)}")
+        if bid in named_on:
+            ap.error(f"{where}: block {bid} is already named on line {named_on[bid]}")
+        if bid not in known:
+            ap.error(f"{where}: block {bid} is not in the manifest")
+        named_on[bid] = number
+        allowed[bid] = kinds
+    return allowed
+
+
 def main() -> None:
     ap = argparse.ArgumentParser(description=__doc__,
                                  formatter_class=argparse.RawDescriptionHelpFormatter)
@@ -215,6 +258,8 @@ def main() -> None:
     ap.add_argument("--manifest", help="default: <base>.block-manifest.json")
     ap.add_argument("--output")
     ap.add_argument("--check-only", action="store_true")
+    ap.add_argument("--allowed-blocks", metavar="FILE",
+                    help="the blocks the patch may touch, each with the op kinds allowed on it")
     ap.add_argument("--acknowledge-structural", action="store_true",
                     help="proceed despite structural flags; a deliberate decision, never a default")
     args = ap.parse_args()
@@ -225,9 +270,13 @@ def main() -> None:
     manifest = json.loads(man_path.read_text(encoding="utf-8"))
     patch = json.loads(Path(args.patch).read_text(encoding="utf-8"))
 
-    resolved = validate(base, manifest, patch)
+    allowed = None
+    if args.allowed_blocks is not None:
+        allowed = read_allowed(ap, args.allowed_blocks, manifest)
+
+    resolved = validate(base, manifest, patch, allowed)
     out = apply_ops(base, resolved)
-    flags = structural_flags(base, out, resolved, manifest["n_blocks"])
+    flags = structural_flags(base, out, resolved, manifest["n_blocks"], allowed is not None)
     if flags and not args.acknowledge_structural:
         fail(3, "structural", flags + [
             "Narrow the patch, or rerun with --acknowledge-structural if the structural change is "
```

### The grep

`grep -rn 'fill_gap\|replace_text\|--marker' skills/academic/paper docs README.md`, leaving out the SVGs, prints three lines. Each is left for the reason given:

- `docs/roadmap.md:26` and `docs/roadmap.md:27`: the goal and the gate of entry 29, the open item above.
- `docs/adr/0062-...md:30`: the rejected alternative that names `fill_gap` and `replace_text`, which the brief asks for.

`grep -rn -i 'occurrence'` over the same paths hits only `citation_compliance_agent.md:292` and `:308` and `templates/lookup.py:59` and `:1113`, none of them about edit mode. The `marker` hits that remain are the gap marker of the edits file (SKILL.md item 1, the writer's page), the figure marker `% FIGURE:`, and unrelated words such as `markersize` and the plan-terms markers.

### Checks

- `sh skills/academic/paper/templates/apply_tex_patch.test.sh 2>&1 | tail -1`: `PASS: apply_tex_patch.py replaces, inserts after and deletes only the blocks a patch names ..., confines a patch to the blocks and kinds --allowed-blocks names, and refuses a malformed file of allowed blocks as a usage error`.
- `sh skills/academic/paper/templates/anchorize_tex.test.sh 2>&1 | tail -1`: `PASS: anchorize_tex.py leaves the .tex byte-identical, ..., and with --find prints each place a block holds a text, wrapped or not, writing nothing`.
- The character-set perl check over `git status --short` without `.scratch`: no line printed, exit 0.
- `python3 docs/figures/gen_figures.py`: exit 0 twice. The `shasum` of every SVG after each run, compared with `diff`, is identical. `git ls-files -co --exclude-standard docs/figures/academic/paper | wc -l` prints 15.
- `git grep -n -i 'twelve modes\|12 modes\|fourteen figures' -- skills README.md docs/dev docs/glossary.md`: nothing (exit 1). `git grep -l 'thirteen modes'` lists `README.md`, `docs/dev/building.md`, `docs/dev/scripts.md` and `skills/academic/paper/SKILL.md`.
- Description length: 1023.
- `python3 skills/ordo/ordo-init/templates/sync_rules.py . --only glossary`: `ok: the plan-terms block equals the template`.
- `LC_ALL=C grep -n '[^ -~]' skills/academic/paper/templates/*.py docs/figures/gen_figures.py`: nothing (exit 1).
- Rule 14: the three grep commands above. The removed function names `is_gap_marker`, `marker_spans`, `fill_gap_problems`, `replace_text_problems`, `overlap_problems`, `built_block` and `BUILT` appear nowhere outside the diff, since the script was rebuilt from the 277c29c file.
- No changed shipped file names a private file. The examples (`Example University`, `Example Trust`, `J. Doe`, `doe@example.org`) are made up.

### Host- and user-visible changes

- `apply_tex_patch.py`:
  - Before, with round 2: kinds `fill_gap` and `replace_text`, built blocks.
  - Now: the kinds `replace_block`, `insert_after` and `delete_block` as 277c29c holds them, with `--allowed-blocks`. A patch with either removed kind is rejected with "kind must be one of".
- `anchorize_tex.py`:
  - Before: `--find` with `--marker`, which printed `<block id> <occurrence>`.
  - Now: `--find` alone, which prints one block id per place. `--marker` is an unknown option, a usage error with exit 2.
- `/paper edit`:
  - Before: `fill_gap` and `replace_text` ops, and two patches in a row for a block that held a gap and a change.
  - Now: one `replace_block` op per block, which the writer types whole with only the marker and the old text replaced. A block with several items gets one op in one patch, and a place inside a cite key or the like is left and named in the final message.
- `edit.svg`:
  - Before: a writer box naming `fill_gap` and `replace_text`, and a resumed-writer box for the change patch.
  - Now: one writer box, "one replace_block op per block a gap or a change reaches", and no resumed writer.

Not done: the roadmap goal and gate of entry 29 (`docs/roadmap.md` lines 26 and 27) still name `fill_gap`. They are outside this round's paths and are changed through the `roadmap` skill. Everything else in the round is done.
