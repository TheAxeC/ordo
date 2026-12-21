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

## Repair round 1, refuted

Commands run from /Users/axelfaes/workspace/ordo/.agents/worktrees/31-ordo-under-codex-as-well-as-claude-code-2.

`sh utils/pin.test.sh 2>&1 | tail -1`
```
PASS: pin.sh scratch tests
```
`sh utils/pin.test.sh >/dev/null 2>&1; echo exit=$?`
```
exit=0
```
The brief's character-set command over the four files printed nothing, then `cs=0`.
`python3 skills/ordo/ordo-init/templates/sync_rules.py . --only glossary`
```
ok: the plan-terms block equals the template
g=0
```
`sh -n utils/pin.sh` printed nothing, `n=0`.
`wc -l` prints 624 (utils/pin.sh), 819 (utils/pin.test.sh), 26 (docs/dev/working-on-ordo.md), 205 (docs/glossary.md). `git diff --numstat eec71ff` prints 122/46, 194/34, 9/5, 1/1. These match the report's "Files after the round".

Reproduction of the round's evidence:
- Ruling 1: I copied the new `utils/pin.test.sh` beside the round-1 snapshot's `pin.sh` (pre-fix) in a scratch folder under the scratchpad. Its first FAIL line is `FAIL: pinning over a link to the live clone's agents/codex folder failed: pin: replaced .../my home/.codex/agents/ordo-a.toml, which linked into the live clone ...`. It also prints `.../ordo-a.toml links to .../ordo/agents/codex, in the live clone ...` and `pin: the links and the copies do not match the pin after linking and copying`. This matches the report. The same test passes on the fixed `pin.sh`.
- Ruling 2: I read `git show eec71ff:utils/pin.sh` lines 232-262. Its check-mode loops do `[ -L "$link" ] || continue`, so a regular file is skipped. That supports the report's claim that base check mode does not report a regular file.
- Ruling 5: I read the report's README-style run against `utils/pin.sh` lines 456 and 458 and the README Install section. The messages and the order (the `.md` files first, then the `.toml` files) match.

### Closures

1. Behaviour 1, link to a folder: closed.
   - `install_agents` now runs `{ [ ! -L "$entry" ] || rm "$entry"; } && mv -f "$temporary" "$entry"`. The `replaced` line is printed after the chain, so only after the `mv` has succeeded.
   - The new test (`utils/pin.test.sh`, before the "A file of the user's and a folder" block) asserts exit 0, the `replaced` line, `expect_copy` and no `.pin-tmp` in `$repo/agents/codex`.
   - It fails on the pre-fix `pin.sh`, which I ran, and passes on the fix.
   - The head comment and the function comment name the removal.
   - The fix stays inside its finding. Removing a link before `mv` changes nothing for a link to a file, since `mv -f` replaced that link before too.
   - A link to a folder of the pinned worktree has no test of its own. The same branch, `[ -L ]` then `rm`, covers it by reading.
2. Proof 1, check-mode report of a dropped Ordo copy: closed.
   - The new test sits right after C15's silent assertion. It writes `$c1/ordo-z.toml` as the `ordo-z` marker line plus `name = "ordo-z"`, runs check mode, and asserts exit 1 and the line `pin: $c1/ordo-z.toml is a copy of a Codex agent the pinned tag does not have`. It then removes the file.
   - I read it and it can fail: dropping the `!` in `pin.sh:299-306` would make check mode exit 0 and print nothing, so `expect_line` would fail.
   - The unchanged-tree first run is the hand run, as the ruling said, and I confirmed it by reading the base code.
3. Proof 2, C16's temporary-file assertion: closed.
   - The assertion is removed, and the head comment and the C16 comment no longer mention it.
   - It could never fail. In an unwritable folder the redirection `>"$temporary"` creates no file, so `rm -f "$temporary"` was never exercised. This is the same reading as the first report.
   - Removing it hides nothing a test could show. The `rm -f` guards a temporary file that was created and then not moved, which the test setup cannot reach.
   - The report says, under ruling 3, that the cleanup is judged by reading `install_agents`. I read it: any failure of `cat` or the link removal or `mv` runs `rm -f "$temporary"` before `continue`. This holds.
   - The first report's "No test here is an audit" sentence was about this assertion. It is gone with the assertion.
4. Standards 1, `working-on-ordo.md` line 14: closed.
   - It now reads "A pin of a tag with no `agents/codex/` does not create that folder, and in an existing folder it still removes the copies."
   - This agrees with the head comment of `pin.sh` (lines 78-80).
   - The later sentence lost "a tag with no `agents/codex/` included", so the rule is written once.
   - The page's "removes the copies" does not mention links into the pinned worktree that the removal also covers. That is covered by the existing sentence on links an earlier pin left. It is not a finding.
5. Behaviour 2, pinning over the README's `cp` install: closed.
   - The new paragraph follows the skills-CLI paragraph. It names the README Install section's `ordo-*.md` and `ordo-*.toml` as Ordo's files that no pin made, says a pin refuses each one per run with the message of each folder, and tells the user to move them out before `utils/pin.sh <tag>`.
   - It matches `pin.sh:456` and `:458` and the README's `cp` commands.
   - The message is unchanged, as ruled.

### Verdicts

Items 1 to 8 are judged over the whole diff since eec71ff.
- Item 1, the copy: holds.
- Item 2, replace, remove, refuse: holds. A link to a folder is now replaced correctly.
- Item 3, check mode: holds, with a test for the dropped-copy report.
- Item 4, the summary line: holds.
- Item 5, the head comment and the two failure messages: holds.
- Item 6, `utils/pin.test.sh`: holds.
- Item 7, `working-on-ordo.md`: holds.
- Item 8, `docs/glossary.md`, the entry **pin**: holds. The glossary check prints ok.

Cases:
- C1 to C15: met.
- C16: met. The exit and "is not a copy of" assertions stay. The removed assertion could not fail. The brief wrote the case with it, and the ruling removed it for that reason.
- C17: met.
- Nothing is partial, unmet or not verifiable.

### Findings

#### 1. Spec
none.

#### 2. Proof
none. Two notes only:
- C1 and C3 to C7 are proved on the unchanged tree by hand runs, as in the first report. No decision rests on that.
- Nothing tests the cleanup of the temporary file after a failed `cat` or `mv`. The report says so and judges it by reading, as ruling 3 ordered.

#### 3. Standards
none. I grepped `docs/`, `skills/`, `agents/`, `utils/` and `README.md` for `pin-tmp` and `links every skill and every agent`. Neither phrase appears outside `utils/pin*`. The only pin sentences naming Codex agents say copied, in `docs/roadmap.md:27`, the glossary and `working-on-ordo.md`. ADR 0063 line 15 says "installed by `utils/pin.sh`", which a copy satisfies.

#### 4. Behaviour
none.

### Declined to judge
- The plan's whole verify list. It runs once, at landing on main.
- Whether Codex starts an agent from a copy with the marker line. Step 3 settles that. I did not rerun probe `probe_m`.
- A pin over a link to a folder of the pinned worktree, followed by a second pin. Judged by reading only (`rm` of the link, then `mv`), not run.
- C16 run as root, where `chmod a-w` does not stop writes. Not run.
- Whether any commit after eec71ff on main touches these four files. That needs `git log`, which is outside the allowed git commands.

Usage: a9a48bcb792306bdc, claude-sonnet-5-5, 89144 tokens, 13 tool uses, 2.9 minutes


## Closed

- First run, Spec: none.
- First run, Proof 1 (no test of the check-mode report of a dropped Ordo copy): closed in repair round 1, ruling 2; the run over the round confirms it.
- First run, Proof 2 (C16's temporary-file assertion could not fail): closed in repair round 1, ruling 3, the assertion removed and the cleanup judged by reading; the run over the round confirms it.
- First run, Proof 3 (first runs on the unchanged tree by hand): no change needed, as the round's rulings say; no decision rests on it.
- First run, Standards 1 (`docs/dev/working-on-ordo.md` line 14): closed in repair round 1, ruling 4.
- First run, Behaviour 1 (a link to a folder at a Codex agent's entry): closed in repair round 1, ruling 1, with a test that fails on the code before the fix.
- First run, Behaviour 2 (pinning over the README's `cp` install): closed in repair round 1, ruling 5.
- Run over repair round 1: no finding. The rounds end here.
