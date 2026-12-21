# Step 2 report: the Codex agents installed as copies

Everything in the brief is done.

## The open items of the state file

Read from `.scratch/31-ordo-under-codex-as-well-as-claude-code/orchestrator-state.md`, "## Open items", verbatim:

- none.

## The cases' first run

The first run was made before any change, on the unchanged `utils/pin.sh` at eec71ff. It ran by hand commands under a scratch HOME in `/private/tmp/claude-502/s/448790599611/scratchpad/first`, on a fixture repository built as `pin.test.sh` builds its own: `v1` (skills alpha, beta), `v2` (beta; no `agents/codex/`), `v3` (agents `ordo-a`, `ordo-b`, each `agents/codex/<name>.toml` holding `name = "<name>"`), `v4` (drops `ordo-b`) and `v5` (v4 with `agents/codex/ordo-a.toml` changed). In the output, `$S` stands for that folder and `$c1` for `$S/my home/.codex/agents`. Each case was then written as a test in `utils/pin.test.sh`. The "after" column quotes the same hand commands run on the changed `pin.sh` in a fresh fixture under `.../scratchpad/after`, and the passing test.

The first run found no case that the brief's own rules get wrong.

| Case | Unchanged tree (first run) | After the change |
|---|---|---|
| C1 | `pinned: 2 Codex agents linked in: $S/my home/.codex/agents`, exit 0; `ordo-a not a regular file: lrwxr-xr-x ... ordo-a.toml -> $S/my home/.local/share/ordo-stable/agents/codex/ordo-a.toml`, the same for `ordo-b` | `pinned: 2 Codex agents copied into: $S/my home/.codex/agents`, exit 0; `ordo-a.toml: regular file, marker + pinned file`, `ordo-b.toml: regular file, marker + pinned file` |
| C2 | check mode exit 0 | check mode exit 0, `pinned: 2 Codex agents copied into: ...` |
| C3 | appending a line writes through the link into the pinned worktree; check mode exit 0; the pin of `v3` then exits 1 with `pin: $S/my home/.local/share/ordo-stable has local changes; the pinned worktree is never edited` | check mode exit 1, `pin: $S/my home/.codex/agents/ordo-a.toml is not a copy of $S/my home/.local/share/ordo-stable/agents/codex/ordo-a.toml`; pin of `v3` exit 0, the copy rewritten; check mode exit 0 |
| C4 | check mode exit 1, `pin: $S/my home/.codex/agents/ordo-a.toml does not link to $S/my home/.local/share/ordo-stable/agents/codex/ordo-a.toml`; pin of `v3` writes a link again | check mode exit 1 with the "is not a copy of" line; pin of `v3` exit 0, `ordo-a.toml: regular file, marker + pinned file` |
| C5 | pin of `v5`: the entry stays a link, exit 0 | pin of `v5` exit 0; the copy holds the marker line, `name = "ordo-a"` and `model_reasoning_effort = "high"` |
| C6 | `pin: $S/my home/.codex/agents/ordo-a.toml is not a link; move it away and run again`, exit 1, file kept | `pin: $S/my home/.codex/agents/ordo-a.toml is not a copy Ordo made; move it away and run again`, exit 1, file kept (`my own codex agent`); a folder under that name gives the same line, exit 1 |
| C7 | check mode exit 0 with the link in place; pin of `v3` exit 0, `still a link` | check mode exit 1 with the "is not a copy of" line; pin of `v3` exit 0, no line about the entry, `ordo-a.toml: regular file, marker + pinned file` |
| C8 | `pin: $S/my home/.codex/agents/ordo-a.toml links to $S/foreign.toml, outside Ordo; move it away and run again`, exit 1, link kept | the same line, exit 1, link kept |
| C9 | `pin: removed $S/my home/.codex/agents/ordo-b.toml, which the tag v4 does not hold`; `ordo-a.toml` a link; `mine.toml same` | the same removal line; `ordo-a.toml: regular file, marker + pinned file`; `mine.toml same` |
| C10 | `pinned: 2 Codex agents linked in: $S/codex home/agents`; both entries links; `~/.codex/agents`: `No such file or directory`; relative: `pin: CODEX_HOME 'rel/codex' is not an absolute path`, exit 1 | `pinned: 2 Codex agents copied into: $S/codex home/agents`; both entries copies; `~/.codex/agents`: `No such file or directory`; relative: the same refusal, exit 1, nothing written |
| C11 | `sh utils/pin.test.sh 2>&1 \| tail -1` on the unchanged tree: `PASS: pin.sh scratch tests` | the assertions on `$a1`, `$a2`, `$d1`, `$d2`, `$d3` are unchanged in the test, which prints `PASS: pin.sh scratch tests` |
| C12 | pin of `v2` on a fresh HOME: `pinned: 0 Codex agents linked in: $S/my home/.codex/agents`; the folder: `No such file or directory` | `pinned: 0 Codex agents copied into: $S/my home/.codex/agents`; the folder: `No such file or directory` |
| C13 | `ordo-a.toml` = marker of `ordo-a` + other text, pin of `v3`: `pin: ... ordo-a.toml is not a link; move it away and run again`, exit 1. `ordo-b.toml` = marker of `ordo-b` + other text, pin of `v4`: kept (`-rw-r--r-- ... ordo-b.toml`) | pin of `v3` exit 0, `ordo-a.toml: regular file, marker + pinned file`; pin of `v4` prints `pin: removed $S/my home/.codex/agents/ordo-b.toml, which the tag v4 does not hold`, and `ls -A` lists `mine.toml` and `ordo-a.toml` |
| C14 | after `v3`, pin of `v2`: `pin: removed ... ordo-a.toml, which the tag v2 does not hold` and the same for `ordo-b.toml`; folder kept with `mine.toml`, `my-agent.toml`; check mode exit 0 | the same two removal lines, `folder kept`, `my-agent.toml same`, `mine.toml same`; check mode exit 0, `pinned: 0 Codex agents copied into: ...` |
| C15 | `my-agent.toml same` after pins of `v3`, `v4`, `v3` and `v2` | `my-agent.toml same` after pins of `v3`, `v4`, `v3` and `v2`; check mode after `v3` exit 0, nothing printed about it |
| C16 | `ln: ... ordo-a.toml: Permission denied`, `pin: ... ordo-a.toml does not link to ...`, `pin: the links do not match the pin after linking`, exit 1; `pin-tmp` files: 0 | `$S/ordo/utils/pin.sh: line 535: $S/my home/.codex/agents/.ordo-a.toml.pin-tmp: Permission denied` (and for `ordo-b`), `pin: $S/my home/.codex/agents/ordo-a.toml is not a copy of $S/my home/.local/share/ordo-stable/agents/codex/ordo-a.toml` (and for `ordo-b`), `pin: the links and the copies do not match the pin after linking and copying`, exit 1; `pin-tmp files: 0` |
| C17 | `pin: $S/my home/.codex/agents/ordo-z.toml links to $S/my home/.local/share/ordo-stable/agents/codex/ordo-z.toml, which the pinned tag does not have`, exit 1 | the same line, then `pin: the links and the copies do not match the pin at v3`, exit 1 |

The new `utils/pin.test.sh` was run once on the unchanged `pin.sh`, before any change to it. It stopped at its first failing line, which is C12:

```
FAIL: a tag with no agents/codex/ printed no Codex agents line; expected the line "pinned: 0 Codex agents copied into: $test_root/my home/.codex/agents" in: pinned: v1 (77f3251), 2 skills linked in: $test_root/my home/.claude/skills, $test_root/my home/.claude-work/skills, $test_root/my home/.agents/skills
```

(`$test_root` stands for the test's `mktemp -d` folder under `/private/var/folders/...`.) After the change: `PASS: pin.sh scratch tests`. The test exits at its first failure, so on the unchanged tree the cases after C12 did not run inside it. Their first run is the hand run in the table above.

Further runs on the changed `pin.sh`, for the item 2 and item 3 behaviours that have no case of their own:

```
== item 3: an Ordo copy whose agent the pinned tag lacks
pin: $S/my home/.codex/agents/ordo-z.toml is a copy of a Codex agent the pinned tag does not have
pin: the links and the copies do not match the pin at v3
exit 1
== item 2: a link into the live clone for an agent of the tag
pin: $S/my home/.codex/agents/ordo-a.toml is not a copy of $S/my home/.local/share/ordo-stable/agents/codex/ordo-a.toml
pin: $S/my home/.codex/agents/ordo-a.toml links to $S/ordo/agents/codex/ordo-a.toml, in the live clone $S/ordo
pin: the links and the copies do not match the pin at v3
exit 1
-- pin v3
pin: replaced $S/my home/.codex/agents/ordo-a.toml, which linked into the live clone $S/ordo
pinned: 2 Codex agents copied into: $S/my home/.codex/agents
exit 0
regular file now
== item 2: a link into the live clone for an agent the tag lacks
pin: $S/my home/.codex/agents/ordo-z.toml links into the live clone $S/ordo; move it away or pin a tag that holds it
exit 1
== Claude Code agent folder: real file still refused as not a link
pin: $S/my home/.claude/agents/ordo-a.md is not a link; move it away and run again
exit 1
```

### Behaviours added or changed, with their tests

Each row names the test in `utils/pin.test.sh` by its comment. The proof on the unchanged tree is the C12 failure quoted above for the file as a whole, and the first-run column above for each case.

| Behaviour | Test | Unchanged tree |
|---|---|---|
| Copy as a regular file, marker line plus the tag's bytes (item 1) | "Each Codex agent of the tag is copied into ~/.codex/agents ..." (C1), `expect_copy` compares with `cmp -s` against the brief's marker line written out in `codex_marker` | links, not regular files |
| Summary line `copied into` (item 4) | C12 line and C1 line, `run_pin` reads `Codex agents copied into:` for scratch folders | `linked in` (the FAIL above) |
| Check mode: missing, edited or linked copy (item 3) | C4, C3, C7 blocks | missing: "does not link to" line; edited and linked: exit 0 |
| Rewrite on every pin, a new tag's file (item 1) | C3, C5, C13 first half | link kept, or refusal "is not a link" |
| Link into the pinned worktree replaced silently (item 2) | C7 block | link kept |
| Refusal of a user's file and a folder (item 2) | C6 block, with `expect_refused`, whose `agent_links_state` now prints the `cksum` of each regular file of `$c1` | "is not a link" message |
| Removal of an Ordo copy the tag lacks, a tag with no `agents/codex/` included (item 2) | C9, C13 second half, C14 blocks | removal of links only; a marker file kept |
| A user's file under another name kept (item 2) | C9 (`mine.toml`), C15 (`my-agent.toml`) blocks, compared with `cmp` | kept |
| A failed write leaves no temporary file and fails the check (item 1) | C16 block | the old message and no copy |

Tests of behaviour the change preserves: C8 (the refusal of a link outside Ordo), C10's relative `CODEX_HOME` refusal and C17 (a link into the pinned worktree for an agent the tag lacks) give the same lines on the unchanged tree as after the change, as quoted in the table. C11 is the existing assertions, which pass on both.

No test here is an audit: each one runs `pin.sh` and asserts what it leaves on disk or prints.

## DONE / NOT DONE

| Item | State | Command | Output |
|---|---|---|---|
| 1. The copy | DONE | `sh utils/pin.test.sh 2>&1 \| tail -1` (C1, C3, C5, C13, C16) | `PASS: pin.sh scratch tests` |
| 2. Replaces, removes, refuses | DONE | the same test (C6 to C9, C13 to C15), and the item 2 runs quoted above | `PASS: pin.sh scratch tests` |
| 3. Check mode | DONE | the same test (C2 to C4, C7, C14, C17), and the item 3 run quoted above | `PASS: pin.sh scratch tests` |
| 4. Summary line | DONE | the same test (C1, C10, C12, C14) | `PASS: pin.sh scratch tests` |
| 5. Head comment, lines 4 and 5, the two messages | DONE | `git diff utils/pin.sh`, read; `sh -n utils/pin.sh` | exit 0 |
| 6. `utils/pin.test.sh` | DONE | `sh utils/pin.test.sh 2>&1 \| tail -1`, exit status read under `set -o pipefail` | `PASS: pin.sh scratch tests`, `exit 0` |
| 7. `docs/dev/working-on-ordo.md` | DONE | `git diff docs/dev/working-on-ordo.md`, read | see "Every user-visible change" |
| 8. `docs/glossary.md` entry **pin** | DONE | `python3 skills/ordo/ordo-init/templates/sync_rules.py . --only glossary` | `ok: the plan-terms block equals the template`, exit 0 |
| Character set over the four files | DONE | the brief's `printf '%s\0' utils/pin.sh utils/pin.test.sh docs/dev/working-on-ordo.md docs/glossary.md \| xargs -0 perl -CSD -ne ...` | no output, exit 0 |
| `sh -n utils/pin.sh` | DONE | `sh -n utils/pin.sh` | no output, exit 0 |
| No double blank lines | DONE | `awk` over `utils/pin.sh`, `utils/pin.test.sh`, `docs/dev/working-on-ordo.md` for two blank lines in a row | no output |

### Sentences and list items read against the standards

Each new or changed sentence in `docs/dev/working-on-ordo.md` was counted with a `python3` word count per sentence. These pass roughly 20 words and keep their form for the reasons given:

- Line 14, the marker sentence (37 words): it quotes the marker line, 21 words, whole.
- Line 14, the refusal sentence (36 words): it quotes the refusal message whole.
- Line 14, the first sentence (21 words) and the folder sentence (22 words): each names one folder rule with both of its places.
- Line 18, the check-mode sentence for the Codex agent folder and the "It then links ..." sentence: each lists the three conditions, or the four actions, of one mode, which the sentence before the change already did for the links.
- Line 3, "The installed skills and Claude Code agents are links ...": it keeps the old sentence's appositive for the pinned checkout.

The `pin.sh` head comment and the function comments keep the file's existing form: hard-wrapped comment lines of about 100 characters. The marker line is quoted on a line of its own, indented, so it can be read whole.

## The terms

- **pin** (changed entry, `docs/glossary.md` line 184): it now says that the skills and Claude Code agents are linked, the Codex agents copied, and that check mode checks the links and the copies. "Stated in" stays `docs/dev/working-on-ordo.md`; `utils/pin.sh`, its head comment. `grep -n 'pin.sh <tag>' docs/dev/working-on-ordo.md` prints lines 16, 18 and 20. `grep -n 'Usage: utils/pin.sh <tag>' utils/pin.sh` prints line 4.
- **worktree**: the diff uses "pinned worktree" only, in the sense the existing text of `pin.sh`, `working-on-ordo.md` and the entry **pin** already give it. It is never a step's worktree.
- **effort agent**: not used by the diff. The entry names `agents/codex/ordo-<level>.toml` for Codex and says nothing about links or copies, so it stays true.
- No term is added. "Ordo copy" and "marker line" are defined in the head comment of `utils/pin.sh`, which is the only place that uses them, and in the test's comments.

## Files changed, with line counts

`wc -l` after the change, and `git diff --numstat`:

- `utils/pin.sh`: 620 lines (+118, -46)
- `utils/pin.test.sh`: 801 lines (+176, -34)
- `docs/dev/working-on-ordo.md`: 24 lines (+7, -5)
- `docs/glossary.md`: 205 lines (+1, -1), line 184 only
- `.scratch/31-ordo-under-codex-as-well-as-claude-code/agents/reviews/2-report.md`: this report

## Judgment calls the brief left open

1. **The shared functions.** They are extended with a form argument, `link` or `copy`, and are no longer split. `check_agent_links` is renamed `check_agent_entries`, and `link_agents` is renamed `install_agents`, since they now check and install copies too. `refuse_agent_entries` takes the folder and the form as `$4` and `$5`. The Claude Code calls pass `link` and keep every behaviour, which the unchanged assertions of C11 show. The names are used only inside `pin.sh`. `grep -rn 'link_agents\|check_agent_links' skills utils docs README.md` prints only `skills/ordo/ordo-init/templates/sync_rules.py:159` and `:238`, an unrelated Python function of the same name.
2. **The marker is built from the path.** `copy_marker` takes the file's path from the root of the pinned worktree (`agents/codex/<name>.toml`). The marker line is therefore the brief's text word for word, and `expect_copy` checks it against the brief's literal text.
3. **A link into the live clone for an agent of the tag** gets two lines in check mode, the "is not a copy of" line and the live-clone line. Item 3's first bullet names every entry that "is a link", and its last bullet keeps the live-clone line "as now". The Claude Code agent folders still print one line for such a link.
4. **A failed write** prints the shell's own error for the temporary file (`pin.sh: line 535: ...: Permission denied`) before the check's lines, as a failed `ln` prints its own error for a link.
5. **Fixture tag `v5`.** It is committed after `v4`, and the scratch live clone is then reset to `v4` (`git -C "$repo" reset -q --hard v4`), so the grouped tags are still built from `v4`, as their comment says.
6. **Changes outside the four lines item 7 names.** Line 3 of `docs/dev/working-on-ordo.md` said "The installed skills and agents are links into a pinned checkout", which the change makes false. It now says the Claude Code agents are links and the Codex agents copies, as rule 14 requires. The Codex sentences of line 12 now stand as a paragraph of their own (line 14). Both serve item 7, and the file is in the brief's paths. In `utils/pin.test.sh`, the head comment's line 2 and the fixture comment also changed to name the copies and `v5`, which serves item 6.

## Every user-visible change, before and after

- Summary line: `pinned: <k> Codex agents linked in: <folder>` becomes `pinned: <k> Codex agents copied into: <folder>`.
- `~/.codex/agents/ordo-<level>.toml` changes from a link into `~/.local/share/ordo-stable` to a regular file. Its first line is `# Copied by utils/pin.sh of Ordo from agents/codex/ordo-<level>.toml of the pinned worktree; pin.sh rewrites it on every pin.`, followed by the tag's file.
- A refusal message changes. Before: `pin: <entry> is not a link; move it away and run again`, for a regular file in the Codex agent folder. After: `pin: <entry> is not a copy Ordo made; move it away and run again`, for a regular file without the marker or for a folder. The Claude Code agent folders keep the old message.
- Check mode in the Codex agent folder changes. Before: `pin: <entry> does not link to <stable>/agents/codex/<name>.toml`. After: `pin: <entry> is not a copy of <stable>/agents/codex/<name>.toml`. A new line `pin: <entry> is a copy of a Codex agent the pinned tag does not have` is added.
- Failure messages. `the links do not match the pin at <tag>` becomes `the links and the copies do not match the pin at <tag>`. `the links do not match the pin after linking` becomes `the links and the copies do not match the pin after linking and copying`.
- `docs/dev/working-on-ordo.md`, line 8 comment. Before: `every skill and every agent linked from it`. After: `every skill and every Claude Code agent linked from it, every Codex agent copied from it`.
- `docs/dev/working-on-ordo.md`, line 9 comment. Before: `checks that every link points into the pinned worktree; changes nothing`. After: `checks that every link points into the pinned worktree and every Codex agent copy matches it; changes nothing`.
- `docs/dev/working-on-ordo.md`, lines 12 to 14. Before: "`pin.sh` links the Codex agents ... into `$CODEX_HOME/agents` ...". After: a paragraph that says `pin.sh` copies them, why, the marker line, the rewrite on every pin, the removal, the silent replacement of an earlier pin's link, the refusal with its message, and that a file under another name is left as it is.
- `docs/dev/working-on-ordo.md`, line 18. Check mode also fails on a missing, linked or differing copy and on a copy of an agent the tag lacks. Pin mode links the skills and Claude Code agents, copies the Codex agents, and removes each copy of an agent the tag lacks.
- `docs/glossary.md` line 184, before and after as under "The terms".
- One consequence for a user who installed the Codex agents by hand with the README's `cp` (lines 151 to 157, which this step leaves as they are). Those files have no marker line, so a later `utils/pin.sh <tag>` refuses them with the "is not a copy Ordo made" message until they are moved away. This follows from the brief's decision 1 and item 2.

## Anything in the brief that was wrong or impossible

- The line numbers the brief gives for `utils/pin.test.sh` helpers do not match the file at eec71ff, where `run_pin` starts at line 52 (the brief says 63) and `agent_links_state` at line 90 (the brief says 83 to 87). The Read of `utils/pin.test.sh` at the base showed this. The functions are the ones the brief describes, and the work was done on them.
- Nothing else in the brief turned out wrong or impossible.

## Repair round 1

All five rulings of `agents/briefs/2-round-1.md` are carried out. In the quoted output, `$S` is the scratch fixture folder and `$test_root` the test's `mktemp -d` folder.

1. **A Codex agent entry that is a link to a folder.**
   - What changed: in `install_agents`, copy form, a link at the entry is now removed before the temporary file is moved over it (`{ [ ! -L "$entry" ] || rm "$entry"; } && mv -f "$temporary" "$entry"`). The `pin: replaced ...` line is printed only after that `mv` has succeeded. The comment of `install_agents` and the head comment of `pin.sh` now name the removal.
   - New test in `utils/pin.test.sh`, after the C13 first half: `$c1/ordo-a.toml` is made a link to `$repo/agents/codex`, and `v3` is pinned. The test asserts exit 0, the `replaced` line, `expect_copy`, and no `.pin-tmp` file in `$repo/agents/codex`.
   - Run on the step's code before the fix: `FAIL: pinning over a link to the live clone's agents/codex folder failed: pin: replaced $test_root/my home/.codex/agents/ordo-a.toml, which linked into the live clone $test_root/ordo pin: $test_root/my home/.codex/agents/ordo-a.toml is not a copy of $test_root/my home/.local/share/ordo-stable/agents/codex/ordo-a.toml`.
   - After the fix: `PASS: pin.sh scratch tests`.
2. **The check-mode report of a dropped Ordo copy.**
   - New test, the control of C15's silent assertion and placed right after it: `$c1/ordo-z.toml` holding the marker line of `ordo-z` and `name = "ordo-z"`, then check mode. It asserts exit 1 and the line `pin: $c1/ordo-z.toml is a copy of a Codex agent the pinned tag does not have`. Its passing run is `PASS: pin.sh scratch tests`.
   - First run on the unchanged `pin.sh`, the eec71ff version, which `cmp` showed equal to the fixture's copy: check mode with that file in place printed `pinned: 2 Codex agents linked in: $S/my home/.codex/agents` and exited 0. Base check mode skips every entry that is not a link.
3. **C16's temporary-file assertion.**
   - The assertion `[ -z "$(ls -A "$c1" | grep -F .pin-tmp)" ]` is removed from C16. C16's exit assertion and its "is not a copy of" check-line assertion stay, and its comment no longer mentions the temporary file. The test's head comment now says only that a copy the pin cannot write fails the check after the pin.
   - The removal of the temporary file after a failed `cat` or `mv` is judged by reading `install_agents`, with no test. Any failure in the chain `cat ... >"$temporary" && { link removal } && mv -f` runs `rm -f "$temporary"` before `continue`.
4. **`docs/dev/working-on-ordo.md` line 14.**
   - Before: "Pin mode creates that folder only for a tag that holds `agents/codex/`, and a tag with none leaves it as it is."
   - After: "A pin of a tag with no `agents/codex/` does not create that folder, and in an existing folder it still removes the copies." This agrees with the head comment of `pin.sh`, lines 78 to 80.
   - The later sentence of the paragraph, "A pin removes the copy of an agent the tag drops, a tag with no `agents/codex/` included.", lost its last clause, so that the rule is written once.
5. **Pinning over the README's `cp` install.**
   - New paragraph in `docs/dev/working-on-ordo.md` after the skills CLI paragraph (now line 18). It says that the agents installed by hand as the README's Install section says (`ordo-*.md` in the Claude Code agent folders, `ordo-*.toml` in the Codex agent folder) are Ordo's files that no pin made, that a pin refuses each of them, one per run, with the message of each folder, and that they are moved out before `utils/pin.sh <tag>`. The refusal message is unchanged.
   - The run that shows it, on the changed `pin.sh` with a README-style install of `v3`'s files:

```
== README-style install, pin v3
pin: $S/my home/.claude/agents/ordo-a.md is not a link; move it away and run again
exit 1
-- after moving ordo-a.md
pin: $S/my home/.claude/agents/ordo-b.md is not a link; move it away and run again
exit 1
-- after moving ordo-b.md
pin: $S/my home/.codex/agents/ordo-a.toml is not a copy Ordo made; move it away and run again
exit 1
-- after moving ordo-a.toml
pin: $S/my home/.codex/agents/ordo-b.toml is not a copy Ordo made; move it away and run again
exit 1
-- after moving ordo-b.toml
pinned: 2 Codex agents copied into: $S/my home/.codex/agents
exit 0
```

### Checks after the round, from the worktree root

- `sh utils/pin.test.sh 2>&1 | tail -1` printed `PASS: pin.sh scratch tests`, exit 0 under `set -o pipefail`.
- The character-set check over `utils/pin.sh`, `utils/pin.test.sh`, `docs/dev/working-on-ordo.md` and `docs/glossary.md` printed nothing and exited 0.
- `python3 skills/ordo/ordo-init/templates/sync_rules.py . --only glossary` printed `ok: the plan-terms block equals the template` and exited 0.
- `sh -n utils/pin.sh` exited 0.
- The `awk` check for two blank lines in a row printed nothing.

### Files after the round

`wc -l` and `git diff --numstat` against eec71ff:

- `utils/pin.sh`: 624 lines (+122, -46)
- `utils/pin.test.sh`: 819 lines (+194, -34)
- `docs/dev/working-on-ordo.md`: 26 lines (+9, -5)
- `docs/glossary.md`: 205 lines (+1, -1)
