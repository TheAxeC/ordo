# Refuter report: step 2 of plan 31

All commands below were run from the worktree root, /Users/axelfaes/workspace/ordo/.agents/worktrees/31-ordo-under-codex-as-well-as-claude-code-2.

`sh utils/pin.test.sh 2>&1 | tail -1`
```
PASS: pin.sh scratch tests
```
`sh utils/pin.test.sh >/dev/null 2>&1; echo "pin.test.sh exit=$?"`
```
pin.test.sh exit=0
```
The brief's character-set command (`printf '%s\0' utils/pin.sh utils/pin.test.sh docs/dev/working-on-ordo.md docs/glossary.md | xargs -0 perl -CSD -ne ...`) printed nothing. `echo` afterwards printed `ascii exit=0`.

`python3 skills/ordo/ordo-init/templates/sync_rules.py . --only glossary`
```
ok: the plan-terms block equals the template
glossary exit=0
```
`sh -n utils/pin.sh` printed nothing (`sh -n exit=0`).

To reproduce the report's claim about the unchanged tree, the new `utils/pin.test.sh` was run beside the base `pin.sh` (`git show eec71ff:utils/pin.sh`) in a scratch folder under the scratchpad. Its first FAIL line:
```
FAIL: a tag with no agents/codex/ printed no Codex agents line; expected the line "pinned: 0 Codex agents copied into: /private/var/folders/.../pin-test.4v168q/my home/.codex/agents" in: pinned: v1 (2583d49), 2 skills linked in: ...
```

The commands the builder's report quotes as evidence were rerun, and each matches the report:
- `wc -l` prints 620 for `utils/pin.sh`, 801 for `utils/pin.test.sh`, 24 for `docs/dev/working-on-ordo.md` and 205 for `docs/glossary.md`.
- Counting the `+` and `-` lines of `git diff eec71ff` gives +118/-46 for `utils/pin.sh`, +176/-34 for `utils/pin.test.sh`, +7/-5 for `docs/dev/working-on-ordo.md` and +1/-1 for `docs/glossary.md`.
- `grep -rn 'link_agents\|check_agent_links' skills utils docs README.md` prints only `sync_rules.py:159` and `:238`.
- `grep -n 'pin.sh <tag>' docs/dev/working-on-ordo.md` prints lines 16, 18 and 20.
- The double-blank-line `awk` over the three files prints nothing.
- `git show eec71ff:utils/pin.test.sh | grep -n '^run_pin()\|^agent_links_state()'` prints 52 and 90. This confirms the report's correction of the brief's line numbers (63, and 83 to 87).
- The item 3 run (a copy whose agent the tag lacks) was reproduced on a scratch fixture: `pin: .../.codex/agents/ordo-z.toml is a copy of a Codex agent the pinned tag does not have`, `pin: the links and the copies do not match the pin at v3`, `check exit=1`.

## Verdicts

### Items
1. The copy: holds. `install_agents` writes `copy_marker` plus the file into `.<name>.toml.pin-tmp` and moves it over the entry with `mv -f` (`utils/pin.sh:533-539`). The marker text matches the brief word for word (line 250). C1 and C5 hold. The `mv -f` the brief prescribes misbehaves when the entry is a link to a folder: see Behaviour 1.
2. Replaces, removes, refuses: holds.
   - The copy-form refusal is at `utils/pin.sh:454-456`.
   - The removal of an Ordo copy and of a link into the pinned worktree is at 552-565.
   - The keep form runs for a tag with no `agents/codex/` (613).
   - Tests C6 to C9 and C13 to C15 pass.
3. Check mode: holds as code (`utils/pin.sh:272-280` and 299-306, compared with `cmp -s`). The report of a dropped Ordo copy has no test: Proof 1.
4. The summary line: holds (`utils/pin.sh:390`).
5. The head comment and the two failure messages: hold (lines 4-5, 70-97, 399, 616). The one-clause reason is at lines 71-72.
6. `utils/pin.test.sh`: holds.
   - Each Codex link assertion is rewritten.
   - `run_pin` now checks the `Codex agents copied into` line.
   - `agent_links_state` prints the `cksum` of each regular file.
   - The head comment says copies.
   - Proof 2 and Proof 3 apply.
7. `docs/dev/working-on-ordo.md`: holds. Standards 1 and Behaviour 2 apply.
8. `docs/glossary.md`, the entry **pin**: holds. Its "Stated in" is unchanged, and the glossary check prints ok.

### Cases
- C1: met (`expect_copy` for both agents, and the `copied into` line).
- C2: met, by the existing check-mode run on a fresh pin (`utils/pin.test.sh:402-404`), which now runs over copies.
- C3: met.
- C4: met.
- C5: met (tag v5 and its `grep -x`).
- C6: met (`expect_refused` with `cksum`, and the exact message).
- C7: met.
- C8: met.
- C9: met.
- C10: met.
- C11: met (the assertions on `$a1`, `$a2`, `$d1`, `$d2` and `$d3` are unchanged, and the test passes).
- C12: met.
- C13: met.
- C14: met.
- C15: met. Its silent assertion has no control: Proof 1.
- C16: partial. The exit status and the check line are asserted, but the "no .pin-tmp left" assertion cannot fail in that setup: Proof 2.
- C17: met.

## Findings

### 1. Spec
none.

### 2. Proof
1. **The check-mode report of a dropped Ordo copy has no test, so C15's silent assertion has no control.**
   - Place: `utils/pin.sh:299-306`, the new check:
     ```
     [ -n "$agent" ] && ! in_list "$2" "$agent" && is_copy "$link" "$4/$agent$3" ||
         continue
     printf 'pin: %s is a copy of a Codex agent the pinned tag does not have\n' "$link" >&2
     ```
   - `grep -n "is a copy of a Codex agent" utils/pin.test.sh` prints nothing.
   - C15 asserts that check mode stays silent for `my-agent.toml` (`case "$err" in *my-agent*) fail`). Change standard rule 13 says a case asserting that a rule stays silent carries a control, the near-miss the same rule must report. That control is an Ordo copy of an agent the pinned tag lacks.
   - The behaviour exists only as a hand run in the report.
   - Failure scenario: a later edit to this condition, such as `in_list` without the `!`, makes check mode pass with a stale `ordo-z.toml` copy of a dropped agent. That reports a broken installation as sound, and `pin.test.sh` still prints PASS.
2. **C16's "no temporary file is left" assertion is an audit, not a proof.**
   - Place: `utils/pin.test.sh`, the C16 block: `chmod a-w "$c1"` ... `[ -z "$(ls -A "$c1" | grep -F .pin-tmp)" ] || fail "a failed copy left a temporary file..."`.
   - In a folder the user cannot write, the redirection `>"$temporary"` (`utils/pin.sh:535`) never creates the file. The assertion therefore passes with or without `rm -f "$temporary"` (line 537), found by reading.
   - The report says "No test here is an audit", which is false for this assertion.
   - The brief wrote the case this way. The cleanup path that `rm -f` serves is a temporary file created and then not moved (a failing `cat` or `mv`). No test reaches it.
3. **For C1, C3 to C7, C9 and C13 to C16, the proof on the unchanged tree is a hand run, not the test's own failure.**
   - The new test was run on the unchanged tree once and stopped at its first failure, C12; I reproduced that line.
   - The cases after C12 never ran as tests on the unchanged tree. Their first run is the hand-command table in the report, which says so.
   - I did not rerun those hand commands. I checked them by reading `git show eec71ff:utils/pin.sh` instead:
     - C7: a link into the stable folder passes `check_agent_links`.
     - C13: a regular file is refused with "is not a link".
     - C5: the entry stays a link.
   - Each agrees with the table. No decision rests on the gap, so this is a note on the form of the proof.

### 3. Standards
1. **`docs/dev/working-on-ordo.md:14` says a tag with no `agents/codex/` "leaves it as it is", and two sentences later says such a tag removes the copies.**
   - The passage: "Pin mode creates that folder only for a tag that holds `agents/codex/`, and a tag with none leaves it as it is." Then: "A pin removes the copy of an agent the tag drops, a tag with no `agents/codex/` included."
   - "Leaves it as it is" reads as the folder's contents being untouched. The head comment of `pin.sh` (lines 78-80) removes the doubt: "leaves it as it is, missing or not, for a tag with none; an existing folder is worked as below for a tag with none too". The page lacks that clause.
   - The base sentence had the same words. This step makes the contradiction visible by adding the removal sentence beside it (change standard, rule 19).
   - Failure scenario: a reader pinning back to `v11.4.0` expects `~/.codex/agents/ordo-*.toml` to stay, and the pin removes all five.

### 4. Behaviour
1. **A Codex agent entry that is a link to a folder inside Ordo gets the temporary file moved into that folder, and a false "replaced" line.**
   - The code: `mv -f "$temporary" "$entry"` (`utils/pin.sh:536`). Then `case "$old" in "$repo"/*) printf 'pin: replaced %s, which linked into the live clone %s\n'` (545-546).
   - When the destination is a link to a folder, `mv -f` moves the source into that folder. The base code's `ln -sfn` replaced such a link.
   - `refuse_agent_entries` lets through any link into `$stable` or `$repo`, a folder included (lines 448-453).
   - Probe on a scratch fixture: `$c1/ordo-a.toml -> <clone>/agents/codex`, then `sh utils/pin.sh v3`. It printed `pin: replaced .../ordo-a.toml, which linked into the live clone ...`, then the check's failure lines, exit 1.
   - Afterwards the link was still there, `ls -A <clone>/agents/codex` listed `.ordo-a.toml.pin-tmp`, and `git -C <clone> status --short` printed `?? agents/codex/.ordo-a.toml.pin-tmp`.
   - The wrong results:
     - A line claims a replacement that did not happen.
     - The temporary file is left behind, against the brief's convention "the temporary file is never left behind".
     - A file is written into the live clone.
     - For a link to a folder of the pinned worktree, the file lands there. Then `git -C "$stable" status --porcelain` is non-empty, and the next pin is refused with "has local changes" (line 483, by reading; not run).
   - The trigger is a hand-made link to a folder. No earlier pin makes one, and none is known to exist.
   - The brief prescribes `mv -f`. A fix is to remove a link entry before the move, or to refuse a link whose target is a folder. Which one is the orchestrator's call.
2. **A user who installed the Codex agents with the README's `cp` is refused by `utils/pin.sh <tag>`, one file per run, and the page gives no way out.**
   - README.md lines 154-156 write `~/.codex/agents/ordo-*.toml` as plain copies with no marker line.
   - Before this step the first such file was refused with `pin: <entry> is not a link; move it away and run again`. Now it is refused with `pin: <entry> is not a copy Ordo made; move it away and run again` (`utils/pin.sh:455-456`).
   - `fail` exits at the first entry, so the user moves the five files one run at a time, after first clearing the README's `.md` copies in `~/.claude/agents`, which are refused before them with "is not a link" (line 487 runs before 488).
   - The report states the before and after of the message and this consequence.
   - What remains:
     - The message calls files that Ordo's README told the user to make "not a copy Ordo made".
     - `docs/dev/working-on-ordo.md` names an install made with the skills CLI and says how to pin over it (line 16), but says nothing on how to pin over the README's `cp` install of the agents. Line 14 calls such files "a file of the user's".
   - Failure scenario: a user who followed the README Install section, then followed `docs/dev/working-on-ordo.md` to work on Ordo, runs `utils/pin.sh v12.0.0`. They get `pin: /Users/<user>/.claude/agents/ordo-high.md is not a link; move it away and run again`. After moving the `.md` files they get `pin: /Users/<user>/.codex/agents/ordo-high.toml is not a copy Ordo made; move it away and run again`. No page tells them that these are Ordo's own files and safe to move.
   - The brief left the README as it is and ruled the refusal (decision 1, item 2). This finding concerns the missing sentence on the page and the wording of the message, not the refusal itself.

## Declined to judge
- The plan's whole verify list: it runs once, at landing on main, as the change standard says. Only the brief's checks were run here.
- Whether Codex starts an agent from a copy with the marker line: step 3's check settles that. The brief cites probe `probe_m` from plan.md, Open item C, which I did not re-run.
- Most of the builder's first-run hand commands on the unchanged tree were not rerun. I reproduced the test's C12 failure on the unchanged tree and the item 3 run on the changed tree. C5, C7 and C13 were checked by reading the base code. Rerunning the rest would settle them.
- Behaviour 1 with a link into the pinned worktree's folder: judged by reading `utils/pin.sh:483`, not run. A scratch pin over `$c1/ordo-a.toml -> $ORDO_STABLE/agents/codex`, followed by a second pin, would settle it.
- C16 run as root, where `chmod a-w` does not stop writes: not run.
- The brief-check report `.scratch/31-ordo-under-codex-as-well-as-claude-code/agents/reviews/2-brief-check.md`: not read, since it is outside the reading list.
- Whether any commit after eec71ff touches these files on main: that needs `git log eec71ff..main -- utils/pin.sh utils/pin.test.sh docs/dev/working-on-ordo.md docs/glossary.md`, which is outside the allowed git commands.

Usage: aedc1edead1bff769, claude-opus-5-5, 162103 tokens, 25 tool uses, 6.2 minutes
