# Brief check: step 2 of plan 31

The brief has three findings that change what gets built:

- **Pinning back to an older tag.** Case C12 and item 2 disagree about what happens to the Codex copies (check 4, finding 1).
- **Refusal tests are blind to the copies.** `expect_refused` cannot see a change to a regular file in the Codex agent folder, so every refusal test loses its "nothing changed" guard for Codex (check 5, finding 1).
- **A user's own file can be deleted.** A file the user derived from an Ordo copy keeps the marker line, and item 2 would delete it on the next pin (check 6, finding 1).

Several places outside "Paths this step writes" also become false: the glossary entry **pin**, the roadmap's Goal and Gate, and the plan's Goal, Gate, D8, D15, D18 and Open item B.

## 1. Names

Commands:
- `grep -rn --exclude-dir=.git -i 'Codex agents linked in' .`
- `grep -rln --exclude-dir=.git 'codex/agents' .`
- `grep -rn --exclude-dir=.git --exclude-dir=archive 'every agent linked\|agents linked in\|is not a link; move it away' .`
- `grep -n 'pin.sh\|linked\|Codex' docs/dev/working-on-ordo.md`
- `sed -n 184p docs/glossary.md`

Hits outside "Paths this step writes" (`utils/pin.sh`, `utils/pin.test.sh`, `docs/dev/working-on-ordo.md`, the report):

1. `docs/glossary.md:184`, the entry **pin**: "`utils/pin.sh <tag>` puts the pinned worktree ... at that tag and links every skill and every agent from it, and `utils/pin.sh` with no tag checks the links. Stated in: `docs/dev/working-on-ordo.md`; `utils/pin.sh`, its head comment."
   - The change makes this false: the Codex agents are copied, and check mode compares copies by content.
   - Change-standard rule 14 makes this a defect of the change. The glossary is not in the brief's paths, and the brief's "terms" report item only asks the builder to report it.
2. `docs/roadmap.md:26`, the Goal of entry 31: "`utils/pin.sh` links ... the Codex agent definitions `agents/codex/ordo-<level>.toml` into `~/.codex/agents`". The change makes this false.
3. `docs/roadmap.md:27`, the Gate: "`utils/pin.sh` with no tag reports ... every agent linked in `~/.claude/agents` and `~/.codex/agents`", and "`pin.test.sh` cases for the links in ... `~/.codex/agents`".
   - The change makes both false. After the step, `pin.sh` prints `pinned: <k> Codex agents copied into: ...`.
   - Step 3's gate check, read as worded, could no longer be met.
4. The ledger `plan.md`, lines 7 (Goal), 11 (Gate), 41 (D8: "`utils/pin.sh` links them into `~/.codex/agents`"), 47 (D15: "every agent linked in ... `~/.codex/agents`"), 50 (D18: "`pin.test.sh` holds cases for the links in ... `~/.codex/agents`") and 61 (Open item B's quoted Gate).
   - All become false. These are the orchestrator's files, but neither the brief nor Open item C says who changes them, or when.
5. `docs/dev/working-on-ordo.md` lines 8 and 9: "every skill and every agent linked from it" and "checks that every link points into the pinned worktree".
   - The file is in the paths, but item 7 names only lines 12 and 16, so lines 8 and 9 would stay false.
6. `utils/pin.sh` is in the paths, but item 5 names only the Codex paragraph of the head comment. These lines become false or misleading:
   - line 4, "link every skill and every agent from it";
   - line 5, "check that every link points into the pinned worktree";
   - the failure messages at lines 348 and 544, "the links do not match the pin", now cover copies too.
7. `utils/pin.test.sh` is in the paths. `run_pin`'s guard (`sed -n "s/^pinned: .* $kind linked in: //p"` with `kind=agents`) now also matches the Codex line. After the rename to `copied into:` it no longer does, so the Codex folder silently drops out of the check that a summary line names only scratch folders. The brief does not ask for `run_pin` to be extended.
8. Hits that hold after the change:
   - `README.md:151-157` ("Copy them from the clone ... `cp`");
   - `docs/adr/0063...md:15` ("installed by `utils/pin.sh`");
   - `docs/dev/scripts.md:11`;
   - `docs/dev/building.md:19` ("the Codex agent folder, its refusals included");
   - `orchestrator-state.md:90`, a dated record of step 3 so far. Step 3 must re-pin a new candidate after this step, which the state file does not yet say.
   - `agents/reviews/1-report.md`, `1-brief-check.md`, `1-refuter.md` and `briefs/1.md` are historical records.
   - No hit under `skills/` (`grep -rn 'codex/agents\|pin\.sh' skills` printed none for the install).

## 2. The step line

Each part of step 2's line in `plan.md`, mapped to the brief:

1. "writes each Codex agent `agents/codex/<name>.toml` of the tag into `~/.codex/agents` (or `$CODEX_HOME/agents`) as a copy of the pinned worktree's file" is served by the intro of "What to build" and item 1.
   - The brief's copy is the marker line followed by the file, so it is not a byte copy. Decision 1 states this, and the step line's "copy" does not exclude it.
2. "rewritten on every pin" is served by item 1 ("It writes it on every pin") and C3, C5 and C13.
3. "since Codex lists a linked agent file but answers 'agent type is currently not available'" is served by item 5 (the one-clause why) and the premise at brief line 14.
4. "the status mode checks each copy against the pinned worktree's file by content" is served by item 3 and C3, C4 and C7.
5. "the refusal of a file under an Ordo agent's name before anything changes stays for a file that is neither such a copy nor a link Ordo made" is served by item 2, bullets 3 and 4, and by C6 and C8.
6. "so a user's own file is never written over" is served by item 2, bullet 3, and C6.
   - Partly met. A user's file whose first line is the marker is rewritten (C13) or deleted (item 2, bullet 5). See check 6, finding 1.
7. "and Ordo's own copies never block a later pin" is served by item 2, bullets 1 and 2, and C3, C5 and C7.
8. "`pin.test.sh` and `docs/dev/working-on-ordo.md` say copies" is served by items 6 and 7.
9. The check "`sh utils/pin.test.sh` passes with cases for":
   - "the copy written": C1;
   - "the copy rewritten on a pin of another tag": C5;
   - "a changed copy reported by the status mode": C3;
   - "a user's own file refused and left unchanged": C6;
   - "a link from an earlier pin replaced by a copy": C7.
10. "(1 commit)" and "(ruling C)" are orchestrator marks and need no requirement.

No part of the line is without a requirement.

## 3. Premises

Commands:
- `git rev-parse --short HEAD` printed `5dcde8b`.
- `wc -l utils/pin.test.sh` printed `659`.
- `cat -n utils/pin.sh` ends at 548.
- `grep -n 'check_agent_links\|refuse_agent_entries\|link_agents' utils/pin.sh` printed `234: 329: 330: 383: 432: 433: 463: 536: 539: 541:`.
- `grep -n` over `pin.test.sh` for the named lines.
- `sed -n 151,157p README.md`, `sed -n 8,20p docs/dev/working-on-ordo.md`, `grep -rln 'pin.sh\|codex/agents' docs/adr/*.md`.

1. 548 lines, head comment lines 66 to 79, the quoted phrases "links each Codex agent of the tag" (line 74) and "reports there what it reports in an agent folder" (line 76): hold.
2. `print_agents_line` "lines 336 to 342": the function runs from 336 to 341, and line 342 is blank. A small inaccuracy.
3. `check_agent_links` from 234 and called at 330, `refuse_agent_entries` from 383 and called at 433, `link_agents` 463 to 497 and called at 539 and 541, `agents_of` at 205, `agent_name` at 214: hold.
   - `link_agents` is also called at 536 for the Claude Code folders. The brief does not list that call, but it is the shared use the brief describes.
4. Line 403 `fail "$entry is not a link; move it away and run again"`, line 400 (outside Ordo), line 474 `ln -sfn`, lines 484 to 493 (removal), line 239 (readlink compare): hold.
5. `pin.test.sh`:
   - Line 11 is the head comment's Codex line, and line 371 is the `readlink "$c1/$agent.toml"`: hold.
   - Missing-link check: it starts at 390 (comment) and ends at 399; line 389 is blank.
   - Real-file refusal at 401 to 412: holds.
   - CODEX_HOME at 414 to 419: holds, though the block runs on to 432 (the relative refusal and the re-pin).
   - Drop of `ordo-b` at 508 to 510; line 507 is the `done` of the `.md` loop.
   - Fixtures "346 to 358": the fixture block starts at 339 (`mkdir -p "$repo/agents/sub"`). The codex files are made at 346 to 349, `v3` is tagged at 352 and `v4` at 355, and 356 to 358 are a blank line, a comment and `run_pin v3`.
   - These are small line-range inaccuracies. The fixture contents (`name = "<name>"`, v4 drops ordo-b) hold.
6. `docs/dev/working-on-ordo.md` lines 12 and 16 quoted: hold. Lines 8 and 9 also state links (see check 1, finding 5).
7. `README.md` 151 to 157 installs with `cp`: holds.
8. ADRs: `grep -rln 'pin.sh\|codex/agents' docs/adr/*.md` printed only `docs/adr/0063-each-session-starts-its-agents-on-its-own-runner-claude-code-or-codex.md`. The quoted decision sentence matches line 15: holds.
9. "The plan's verify list equals the commands of `docs/dev/building.md`": the 17 commands of `building.md` (`grep -E '^(sh|python3|git) '`) match the state file's `verify:` list. That list has 16 one-line items plus the ASCII check written as a block (state file line 24): holds.
10. "The probes are recorded in plan 31's Rulings, Open item C": only partly true.
    - Open item C records the "agent type is currently not available" answer and that "a real copy of the same file started".
    - It does not record `probe_m` (the copy with the marker comment), `probe_c`, the `codex-cli` version or the "with and without `model` and `reasoning_effort`" detail.
    - `grep -rn 'probe_m\|probe_c' .scratch/31-...` finds them only in `briefs/2.md`.
    - Decision 1 rests on `probe_m`, which the ledger holds nowhere but the brief.
11. `ls -la ~/.codex/agents` lists only the five `ordo-<level>.toml`, each a link into `~/.local/share/ordo-stable/agents/codex/`: holds. The pinned worktree is at `v11.5.0-rc.1` (`git -C ~/.local/share/ordo-stable describe --tags`).

## 4. Cases and checks

1. C12 conflicts with item 2, bullet 5. C12 says a pin of a tag with no `agents/codex/` "leaves the Codex agent folder as it is, missing or not". Item 2 says an Ordo copy whose agent the tag lacks is removed.
   - Today's code (`link_agents ... keep`, pin.sh lines 465 to 466 and 484 to 493) removes links into the pinned worktree from an existing Codex folder even for such a tag.
   - C12 runs at `v1`, before any Codex agent exists, so it never meets this.
   - Real input: `utils/pin.sh v11.4.0` after `v11.5.0-rc.1`, since `git ls-tree -r --name-only v11.4.0 | grep -c '^agents/codex/'` printed `0`. Going back to an older tag is a documented use (`working-on-ordo.md:18`).
   - If C12's wording is followed, the copies stay. The check after the pin then reports each one ("is a copy of a Codex agent the pinned tag does not have"), and the pin exits 1 after the worktree has moved.
   - C12 should say that an existing folder loses its Ordo copies and that a missing one is not created.
2. C6 relies on `expect_refused` for "nothing else changed". `agent_links_state` (pin.test.sh lines 83 to 87) prints `readlink` of each entry, which is empty for a regular file. Once the Codex entries are regular files, `expect_refused` cannot see a change to any of them.
   - This affects every refusal test that runs while copies exist, not only C6.
   - By change-standard rule 13 ("a test that would still pass with the behaviour taken out ... is an audit"), the "nothing else changed" part of C6 is an audit unless `agent_links_state` also prints the content of the regular files of `$c1`. The brief asks for no such extension.
3. Change-standard rule 13, third bullet (a silent case carries a control):
   - C2 has C3 and C4 as controls.
   - C9's `mine.toml` has the removal of `ordo-b` as its control.
   - C12 has C1 as its control.
   - These hold.
4. Change-standard rule 21 (a case only when it has happened or a wrong answer costs something): C13, the edited copy, costs a refused pin or a stale copy, so it qualifies. Every other case concerns a user file, a refusal or a report: holds.
5. Cases that check places the step does not change:
   - C8: the outside-Ordo refusal and its message, pin.sh line 400.
   - C10, the relative `CODEX_HOME` refusal, pin.sh lines 141 to 145.
   - C11: the Claude Code agent folders and the skill folders.
   - Each is a preservation check of the "Everything else ... stays as it is" sentence. The tests already exist and need only their Codex parts rewritten.
6. "Conventions", the third bullet ("A file is copied with `cp` into a temporary file in the same folder, then moved over the entry with `mv -f`"), conflicts with item 1. Item 1's content is the marker line followed by the file's bytes, which a plain `cp` does not produce.
   - The bullet also leaves the temporary file's name open. A name ending in `.toml` and not starting with a dot would be read by Codex as an agent while it exists, and the pin's own `"$agent_dir"/*` loops would see it.
7. Item 3 does not keep today's report of a link into the pinned worktree whose agent the pinned worktree lacks (pin.sh lines 259 to 264 for the Codex folder). Only Ordo copies and live-clone links are listed.
   - Such a link is left by an install pinned before this step and checked before a re-pin.
   - Without a line for it, check mode passes a dead entry that Codex lists but cannot start.

## 5. The question

The goal: Codex can start every Ordo effort agent the pin installs, while every other part of the pin keeps working.

1. The check on the step's line (`sh utils/pin.test.sh` passes with the five named cases): yes, it could pass without the goal. The test proves files on disk, not that Codex starts them. The plan says so and leaves it to step 3. The marker's effect on Codex rests on `probe_m`, which is recorded only in the brief.
2. Item 1 (the copy): no, as long as the marker line does not stop Codex from loading the file. `probe_m` says it does not (not rerun here).
3. Item 2 (replace, remove, refuse): yes. As written with C12, a roll-back to a tag without `agents/codex/` can leave copies of agents the pinned tag lacks, so Codex starts agents of a tag that is not pinned, or the pin exits 1 (check 4, finding 1). Item 2 can also delete a user's file that carries the marker (check 6, finding 1).
4. Item 3 (check mode): yes. It can pass with a link into the pinned worktree for an agent the tag lacks, which Codex cannot start (check 4, finding 7). And if the comparison is made through `$(cat ...)`, a copy differing only in trailing newlines passes.
5. Item 4 (summary line): no. It is a fixed string that C1, C10 and C12 assert.
6. Item 5 (head comment): yes. It can be met while pin.sh lines 4 and 5 still say every agent is linked (check 1, finding 6). That does not affect Codex starting agents, but it leaves a false statement.
7. Item 6 (tests): yes, for three reasons:
   - `expect_refused` cannot see the content of the copies (check 4, finding 2);
   - `run_pin` no longer checks the Codex summary line's folder (check 1, finding 7);
   - no case covers the roll-back or a Codex folder that cannot be written.
8. Item 7 (`working-on-ordo.md`): yes. Lines 8 and 9 keep "every agent linked", but this does not touch Codex starting agents.
9. C1: yes, it is a disk check only (same reason as part 1). C2: no, because C3 and C4 give it controls.
10. C3, C4, C5, C7 and C13: no; each fails if the copy is not rewritten or not reported.
11. C6: partly yes. The refusal and the "file unchanged" `cat` compare are real; "nothing else changed" is an audit (check 4, finding 2).
12. C8 and C10: these concern the "every other part keeps working" half; no.
13. C9: no for the removal. Yes for "byte for byte" unless the test compares bytes; the existing test uses `[ "$(cat ...)" = ... ]`, which ignores trailing newlines.
14. C11: no for its own half. It says nothing about Codex.
15. C12: yes. It runs only on a fresh HOME with no copies, so it cannot catch the roll-back defect.

## 6. Implied inputs

Missing from "Cases" and needed (each has happened or would cost something):

1. **A user's file derived from an Ordo copy, under another name.** Example: `~/.codex/agents/my-agent.toml` made by copying `ordo-medium.toml` and editing it, so it still starts with the marker line.
   - Item 2, bullet 5 removes it on the next pin, and item 3 reports it in check mode. That is a lost user file.
   - Expected: a pin removes only an Ordo copy that is named for an agent Ordo installed, and leaves this file byte for byte. One way to tell them apart is the agents of the tag pinned before the checkout. How the step tells them apart is a design point for the orchestrator.
2. **A pin of a tag with no `agents/codex/` over an install that holds copies.** This is a real case: `v11.4.0` holds 0 files under `agents/codex/`, and `v11.5.0-rc.1` holds 5.
   - Expected: each Ordo copy is removed with `pin: removed <entry>, which the tag <tag> does not hold`, a missing folder is not created, and check mode then exits 0.
3. **A Codex agent folder in which a copy cannot be written** (a folder that is not writable).
   - Expected: the pin exits 1, and the check after the pin prints `pin: <entry> is not a copy of <pinned worktree>/agents/codex/<name>.toml`. No temporary file is left in the folder.
   - This mirrors the skill-folder test at pin.test.sh lines 179 to 188. Without it, a broken install could be reported as sound.
4. **A temporary file left by an interrupted pin.** Expected: its name starts with a dot and does not end in `.toml`, so Codex never reads it and the folder loops skip it. Otherwise Codex sees two definitions of one agent. The brief states only "never left behind".
5. **A link into the pinned worktree for an agent the pinned worktree lacks, met in check mode** (an install pinned before this step, checked before a re-pin).
   - Expected: check mode exits 1 with `pin: <entry> links to <target>, which the pinned tag does not have`, as now. Item 3 drops this line.

Considered and not needed as cases:

6. A marker line with Windows line endings: it is not exactly the marker, so it is treated as a user's file and refused. Nothing is lost.
7. An empty agent file in the tag: the copy is the marker line alone and compares equal.
8. A Codex agent folder that is a link to a folder: `[ -d ]` passes and the copies are written through it, as now. A dangling link is refused by the "is not a folder" check at line 391.
9. A `CODEX_HOME` with a trailing slash: stripped at pin.sh line 146, as now.
10. A tag file without a trailing newline, or a copy with extra trailing newlines: a `$(cat)` comparison would pass the difference. The cost is low, since Codex reads the same TOML. Comparing with `cmp` avoids it.

## 7. ADRs

Command: `grep -rli 'install\|pinned\|ordo-stable' docs/adr/`, with each hit read. `ls docs/adr | wc -l` printed 65 entries.

1. ADR 0063, Decision, third bullet: "Each effort agent `ordo-<level>` exists in both runners' forms, `agents/ordo-<level>.md` and `agents/codex/ordo-<level>.toml`, installed by `utils/pin.sh` into each runner's agent folder." The step touches it, and the brief names it. A copy is an install, so the brief does not contradict it.
2. ADR 0035 ("run their agents on the default agent when the effort agents are missing") rests on whether the runner lists `ordo-medium`. The probe shows Codex lists a linked agent it cannot start. The step does not change ADR 0035's decision, so it is not touched, and the brief need not name it.
3. No other ADR names `pin.sh`, the agent folders or the pinned worktree, and no part of the brief contradicts an ADR.

## 8. Dictated text

Each item was located with `grep -n` in `.scratch/31-ordo-under-codex-as-well-as-claude-code/agents/briefs/2.md` and read against the rules file and each standards page. `LC_ALL=C grep -n '[^ -~]'` on the brief printed nothing.

1. Marker line, brief lines 14 and 28: `# Copied by utils/pin.sh of Ordo from the pinned worktree; pin.sh rewrites it on every pin.` Holds.
   - ASCII, no dash, one semicolon in a one-line comment.
   - It states what and why with no history (change standard, rule 10).
2. Brief line 35: `pin: <entry> is not a copy Ordo made; move it away and run again`. Holds; it takes the form of the existing refusals.
3. Brief line 43: `pin: <entry> is not a copy of <pinned worktree>/agents/codex/<name>.toml`. Holds.
4. Brief line 44: `pin: <entry> is a copy of a Codex agent the pinned tag does not have`. Holds.
5. Brief line 48: `pinned: <k> Codex agents copied into: <Codex agent folder>`. Holds. It names a different action from the Claude Code line's "linked in", so it is not synonym cycling (prose standard, D).
6. Brief line 34: `pin: replaced <entry>, which linked into the live clone <repo>`. This is existing text and holds.
7. Brief line 37: `pin: removed <entry>, which the tag <tag> does not hold`. This is existing text and holds.

## Declined to judge

- The Codex probes of brief line 14 (`spawn_agent` refusing a linked file, `probe_c` and `probe_m` starting): not rerun, as instructed. Whether Codex loads a TOML file whose first line is the marker comment therefore rests on the brief's account alone.
- Whether `mktemp` (which the temporary-file convention may lead the builder to use) is within "POSIX `sh`": the rules file names POSIX `sh` but not the utilities allowed. `pin.sh` already uses `readlink`. Not settled here.
- `docs/dev/skill-layout.md`: it governs `skills/<group>/<name>/SKILL.md` only, and the step changes no skill, so it does not apply.
- How the orchestrator should word the changes to the roadmap Gate and the ledger (check 1, findings 2 to 4): that is a ruling, not a check.

Usage: a0b665a5b6f715e80, claude-opus-5-5, 148127 tokens, 29 tool uses, 4.5 minutes

## Closed

- 1.1 The glossary entry **pin**: `docs/glossary.md` line 184 added to the paths, and item 8 of "What to build" rewrites it; `sync_rules.py . --only glossary` added to the checks.
- 1.2, 1.3 and 1.4 The roadmap's and the plan's Goal and Gate: Open item D (self-rule, C164) rewrote them to say the Codex agents are copied, through `/grill 31 --ruling`, commit fc1ab4c. Rulings D8, D15, D18 and Open item B stay as booked; Open items C and D state what replaced their wording.
- 1.5 `docs/dev/working-on-ordo.md` lines 8 and 9: item 7 now names lines 8, 9, 12 and 16.
- 1.6 `pin.sh` lines 4 and 5 and the messages at lines 348 and 544: item 5 names them.
- 1.7 `run_pin`'s guard: item 6 asks it to check the `copied into:` line.
- 1.8 The state file's step 3 record: it now says the candidate is tagged and pinned again after step 2 lands (commit 9581003).
- 3.2 and 3.5 The line ranges: corrected in "What is on the tree".
- 3.10 The probes: recorded under Open item C in `plan.md` (commit 9581003).
- 4.1 and 6.2 The pin of a tag with no `agents/codex/` over copies: item 2 says an existing folder loses its Ordo copies for such a tag; C12 is narrowed to a fresh `HOME`, and C14 is the roll-back.
- 4.2 `expect_refused` blind to copies: item 6 asks `agent_links_state` to print the `cksum` of each regular file of the Codex agent folder.
- 4.6 and 6.4 The temporary file: item 1 and the conventions name it `.<name>.toml.pin-tmp`, written as the marker line and the file's bytes, no `mktemp`.
- 4.7 and 6.5 A link into the pinned worktree for an agent the tag lacks: item 3 keeps its report; C17.
- 5.4 and 6.10 The comparison: item 3 says `cmp -s`, byte for byte; C9 compares with `cmp`.
- 6.1 A user's file made from a copy: the marker names its agent, and an Ordo copy of `<name>` is the file `<name>.toml` whose first line is the marker of `<name>`; decision 1 and item 1 rewritten; C15.
- 6.3 A folder that cannot be written: C16.
- Dictated lines rewritten or added after the check, each held against the rules file and the standards: the marker line `# Copied by utils/pin.sh of Ordo from agents/codex/<name>.toml of the pinned worktree; pin.sh rewrites it on every pin.` (ASCII, one clause of what and why, no history: holds) and the temporary name `.<name>.toml.pin-tmp` (holds).
