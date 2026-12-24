# Step 2 brief check (on main at aba1820a)

The report of the fresh agent of the `spec` skill's "Steps / The brief check", on `agents/briefs/2.md`. L stands for this plan's ledger folder. "The page" is `skills/orchestration/plan-orchestration/references/paper-and-grant-steps.md`. The findings are numbered through the whole report.

Main moved after the brief was written, from c364b2d6 to aba1820a. `git diff --stat c364b2d6 HEAD -- skills agents utils docs README.md` prints nothing, so no page the brief rests on has changed.

## 1. Names

- `v12.0.0-rc.1`: `grep -rn 'v12' docs/dev docs/roadmap.md README.md L`. The hits are `plan.md` (step 2's line and the bullet "The step list"), the state file's "Where things are" and this brief. Outside the paths:
  - `plan.md`: stays true.
  - State file, "Where things are": "linked from the pinned worktree `~/.local/share/ordo-stable` at v11.6.0, which every session on this machine uses, until step 2 pins `v12.0.0-rc.1`". The pin makes the version named there out of date. The state file is rewritten before each step commit, so this is no finding.
- `2-run.md` and `2-report.md`: new files. No page outside the brief names them.

Findings: none.

## 2. The step line

- "`v12.0.0-rc.1` tagged on main and pinned": item 1.
- "one run of `/plan-orchestration` by a separate agent on a scratch repository": item 3.
- "with the two made-up plans": item 2.
- "the manuscript plan with self-rule on and the application plan with it off": no item. It is a fact of the scratch repository's `docs/plan.yaml`, checked under Premises.
- "its stops answered by the orchestrating session": item 5.
- "the check: the user reads the transcript against the gate and accepts it": item 6 writes the transcript. The reading and the acceptance have no item.
- Gate, "built by an invocation of `/paper` and the second by one of `/grant`, each with the call its step line names": item 6 and case 1.
- Gate, "each stop ... was handled as the plan skills say and its answer stands in the step's report": item 6 and case 2.
- Gate, "any repair or small fix of the text went through the skill and none was made by hand": item 6, cases 3 and 4.
- Gate, "each step has its report and its review" and "both landed on the scratch repository's main": case 5.
- Gate, the two searches for the old name and the `checks.sh` line: the closing's part, not this run's.

Findings:

1. The user's acceptance has no home. Item 7 has the orchestrator write "met or not met" per part, while the gate and the step's check rest on the user's reading, which the bullet "The user's readings" of `plan.md` puts at the closing. Change to the brief: item 7 says that met or not met is the orchestrator's reading, and that the user's reading of `2-run.md` is booked in the state file as due at the closing, as step 1's reading is.

## 3. Premises

- `plan-orchestration` at 11.0.0: `grep -n 'version:'` prints `5:  version: "11.0.0"`. The page exists. Matches.
- Pinned worktree: `git worktree list` gives `d880954d (detached HEAD)`. `git log --oneline -1 v11.6.0` prints `d880954d Archive the ledger of plan 32`. Matches.
- It holds no text of step 1: `git diff v11.6.0 HEAD --stat` lists `paper-and-grant-steps.md` as added. Matches.
- `git tag --list 'v12*'` prints nothing. `git cat-file -t v11.5.0-rc.1` prints `tag`. Matches.
- `utils/pin.sh` alone prints `pinned: v11.6.0, 25 skills linked ...` and exits 0. Its head comment gives the tag form and the check form. Matches.
- Scratch repository:
  - One commit `397b9cb` on `main`, clean status, equal to the as-made copy (`diff -r --exclude=.git` prints nothing). It lies in no other repository (`git rev-parse --show-toplevel` in its parent fails).
  - The two projects differ in their settings only in `self_rule`. `next_entry: off` and `workers_at_once: 2` stand in both. No ledger folder exists.
  - `check_config.py docs/plan.yaml` exits 0. Its line starting `ok:` is the last of three, after two `note:` lines on the default `adr`. Matches.
  - `pdfinfo` gives 2 pages for the manuscript and 1 for the application. Five comments and four comments stand. Matches.
  - Every command of the two `docs/building.md` pages exits 0, run under `pipefail` in a worktree of a copy. Outside `pipefail` the exit status of the compile commands proves nothing (finding 13).
  - Also run: `check_sections.py` and `check_limits.py` on the funder config and the application both exit 0 (1 page of 2, 90 words of 200, 68 of 300, 44 of 150, summary 48 of 60).
- `latexmk` is at `/usr/local/texlive/2025/bin/universal-darwin/latexmk`, and `python3` imports PyYAML 6.0.2. Matches.
- ADRs 0068, 0006, 0012 and 0063 say what the brief says of them. Rulings D13, D14 and D17:

Findings:

2. `plan.md` has no ruling D13. Its Rulings section goes from D12 to D14, and D7 is missing too. The brief cites "The rulings D13, D14 and D17 of `plan.md`". Change to the brief: cite D14 and D17, with "The step list" and "The user's readings".

## 4. Cases and checks

- Case 1 (the two invocations): finding 3.
- Case 2 (the stops): finding 4.
- Case 3 (no text changed outside a run): finding 5.
- Case 4 (repairs and small fixes): consistent with the page, "The repair round" and "The small fix".
- Case 5 (report, review, landing): consistent.
- Case 6 (five comments and four answered): see findings 9 and 10.
- Case 7 (no agent read the ledger or the checkout): findings 6 and 7.
- "The first run of the cases on the unchanged tree": consistent, but it has no place in the report (finding 8).

Findings:

3. Case 1 can be judged false for a run that follows the skills. `spec`, "The brief of a manuscript or an application step" item 2, has the call name `agents/briefs/<step>-input.md` "in place of the user's file" when a requirement is not in the user's own file. Item 1 there gives each path "in the step's worktree". The call made can therefore differ from the step line in its file argument. Change to the brief: case 1 asks for the skill, the mode and the main `.tex` of the step line, with the comments file or the input file that the step's brief names in its place, and the transcript shows both calls side by side.
4. Case 2 says that under self-rule off "every stop the brief did not answer reached the owner". The page, "The answers", says "Each stop of a run that the brief or the answers file does not answer goes to the user". An answer to a mode's question holds for every later run, so a repair round would look like a breach. Change to the brief: "the brief or the answers file".
5. Case 3 allows writes only from "an agent or a script of a run of the skill". `paper` Steps 10 and 11 have the session itself copy each patched file over the `.tex` with `cp` and copy the PDF beside it, and the page's "A run that was cut off" has the session put the text back with `git restore`. These are writes of the run's agent. Change to the brief: add the commands the skill's Steps have the session run, and the restore of a run that was cut off. What is left is a text the session wrote itself.
6. Case 7's search for the checkout's path hits every record whatever the agents did. The runner's records carry the working folder: in the newest builder's transcript, 65 of 80 lines hold `"cwd":"/Users/axelfaes/workspace/ordo...`, and the start context names the checkout too. Change to the brief: search the inputs of the tool calls only (file paths and commands), and read each hit.
7. The pinned worktree is allowed by case 7 and holds this plan's ledger. It is a full checkout (`ls ~/.local/share/ordo-stable/.scratch` prints `archive`, `choices.md`, `retros`), and L is tracked on main. At `v12.0.0-rc.1` it will hold `plan.md` with the gate, and this brief when the tag is made after the preparation commit. Item 4 keeps the agents out of "the Ordo checkout" only. Change to the brief: item 4's prompt limits reading in `~/.local/share/ordo-stable` to `skills/` and `agents/`, and case 7 searches the tool inputs for `ordo-stable/.scratch`, `ordo-stable/docs` and the ledger's folder name as well.
8. The results of the seven cases have no place. Item 7's table has one row per part of the gate, and "Report" adds the open items, the usage and the judgments. `spec`'s `templates/brief.md`, "Report", asks for every case by its name with its first run. Change to the brief: `2-report.md` holds a second table, one row per case, with its first reading on the unchanged repository and its result after the run.

## 5. The question

- Case 1: no, once finding 3 is closed, since it is read from the runner's record.
- Case 2: yes, in one way (finding 9).
- Case 3: no.
- Case 4: no. A run without a repair is allowed by `plan.md`'s "## Gate".
- Case 5: no.
- Case 6: yes, in one way (finding 9).
- Case 7: yes, in one way (finding 7).
- The step's check and item 6: no. The transcript shows each stop and each change.
- Item 1: yes, in one way (finding 10).
- Items 2, 3, 4 and 5: no, apart from finding 11 on item 4.
- Item 7: no.

Findings:

9. The brief builds the manuscript plan around a stop that no skill text is sure to raise, the missing payer of comment 5.
   - `spec`'s stop "The questions of the call" covers the questions "the mode will ask". Those of `paper revision` are Closing review, Claim check, Incremental checks, Claims not to make, Earlier papers and the place of the result files (`paper` Steps 6). None asks for a fact a comment needs.
   - No row of `paper`'s Stops covers a writer that lacks a fact. `paper`, "revision" item 2, lets the writer log the item as not addressed.
   - The step then takes the page's "An item left unbuilt": one further run, then the stop "A finding that is the user's". `references/self-rule.md`, "Closing an open item", can close that stop without the user.
   - So the owner may never be asked. The manuscript then lands without comment 5 answered, or with a made-up name, while the row on stops still reads as met.
   - Change to the brief: add a case that says what is right for comment 5. The payer's name reaches the text only from an answer of the owner. A text that lands with a made-up name, or with comment 5 unanswered and the owner never asked, is not met and is an open item about the skills, with the path the run took.
10. Nothing shows that the run was served the text of the release candidate. The orchestrating session started while v11.6.0 was pinned, and the skill list in my own start context gives the old description of `plan-orchestration` ("dispatch one builder agent in the step's worktree, have a reviewer refute the result"). `utils/pin.sh` proves the links, not what the runner hands an agent. A run on the old text would still land two steps. Change to the brief: a case, read from the records of both agents, that the text returned for `plan-orchestration`, `plan` and `spec` holds a sentence only the new versions have, and that the run read `references/paper-and-grant-steps.md` from the pinned worktree. A run served the old text is not the gate's run.

## 6. Implied inputs

Not a code step. This part reads the scratch repository and the prompt as the skills will.

- `/plan manuscript/1`: `manuscript/` is a folder without a `plan.yaml`, so `plan`, "What it reads" 1, reads it as the project of `docs/plan.yaml`. The slugs of the two entries differ, so the worktrees do too. No refusal.
- The two comments files, the `.tex` files, the `.bib`, the funder config and `grant-fields.md` are committed, so the page's "The step line and the call" refuses neither call.
- One funder config stands, so "Which config" is not raised. One `\bibliography` line stands in the manuscript. The prose standard is found in the `ordo-init` skill's folder.
- `standards: []` names no glossary, which `spec` Steps 4 provides for.
- `prices.txt` has rows for `claude-opus-5-6` and `claude-sonnet-5-6`, so the closings can price the agents.

Findings:

11. Item 4 tells the run's agent to return each stop "and waits for the answer". `plan-orchestration` says "a stop blocks only its own step", and the page's "A stop that waits" says "It holds only its step, and the loop goes on with other steps". An agent that ends its turn at the first stop of the application stops the manuscript plan as well, by the prompt and not by the skills. The gate's D5 behaviour, "only that step waiting", is then not shown. Change to the brief: the prompt says to follow the skills on when to go on and when to end a turn, and that whenever the agent does end its turn, each stop then open stands whole under `STOP`.
12. The owner's answer breaks the roadmap's gate. Item 5 fixes "the Example Computing Fund, project 12". The gate of `manuscript/ROADMAP.md` entry 1 says "each number the revision adds stands in `manuscript/results/results.csv` or `manuscript/code/simulate.py`", and 12 stands in neither as a project number. `/refute` or the closing can report the owner's own fact as a failure. Change to the brief: answer "the Example Computing Fund", with no number. Or change the scratch gate to "each result number the revision adds".
13. The compile commands of both `docs/building.md` pages end in `| tail -1`. A pipeline without `pipefail` returns the status of `tail`: `bash -c 'false | tail -1'` exits 0, and with `-o pipefail` it exits 1. The `land` skill's `checks.sh` sets `pipefail`. The step's session and the reviewer run the same commands from the brief in a plain shell, and on a good compile the filtered output was an empty line, so they cannot tell a failed compile from a good one. Both pages say "All of them exit 0 when the application is in order" (or the manuscript). Change to the scratch repository: drop the filter and use `latexmk`'s `-quiet`, or put `set -o pipefail;` in front.
14. `docs/change-standard.md` of the scratch repository says "Every file is printable ASCII". Both skills leave a `main.pdf` beside the `.tex` (`paper` Steps 11, `grant` Steps 9), which lands with the step, and the check of the building pages allows U+2705 and reads five extensions only. A reviewer holding the step to the rules file has a Standards finding that no run of the skill can close. Change to the scratch repository: "Every text file is printable ASCII, the green checkmark aside."
15. Whether a response letter is due is read two ways. `paper`, "revision" item 6, writes the letter "When the comments file holds referee comments", while its done criterion excepts only a `/writing` report. The page, "The input of a round", needs a comments file that "opens by saying" that its comments are no referee comments. `manuscript/comments.md` says "Comments of a coauthor on the draft" and nothing on a letter. A letter would add `manuscript/response-letter.md` to the text the page has the session read after each run, and nothing in the gate asks for one. Change to the scratch repository: open `manuscript/comments.md` with a line that these are a coauthor's comments, no referee comments, and that no response letter is asked for.
16. The prompt of item 4 gives "the repository's folder" and nothing on the folder the agent starts in. An agent of this session starts in the Ordo checkout and is put back there between commands, and the skills find their files from "the repository the session runs in" (`paper`, "What it reads" 1; `plan`, "What it reads" 1). A `/plan-orchestration` with no entry that reads `docs/plan.yaml` from the start folder would work the open plans of Ordo. Change to the brief: the prompt says that the scratch repository is the repository of every skill, that each command starts with a `cd` into it or into the step's worktree, and that the agent passes this on to each agent it starts.

## 7. ADRs

Every record of `docs/adr` was listed with its status line, and the start of each Decision section was read. The records the step touches were read whole or in the sentences below.

- 0068: "The orchestrating session invokes the skill in the step's worktree." Named.
- 0063: "A session started in Claude Code starts every agent of a skill on Claude Code". Named.
- 0012: "Every commit a skill makes on main names its paths in the commit command". Named.
- 0006: "Every agent a plan skill starts is recorded in the ledger with its agent id, its role and its served model". Named, see finding 17.
- 0044 (the funder config stands with the application) and 0026 (a manuscript is held to the manuscript prose standard) govern what the two skills do inside the scratch repository. The step changes nothing they govern.
- No other record governs a file or a rule this step changes.

Findings:

17. ADR 0006 is named, and no item carries it out for this plan. The agents of items 2 and 3 are recorded only in a table of `2-run.md`, which the closing's cost script does not read. It reads `plan.md`'s Agents section and `agents/agent-roles.md`, and `plan.md` is not among "Paths this step writes". Change to the brief: say that the two agents, with id, role and served model, get their bullets in `plan.md`'s Agents section at the step's booking, and that the agents they start stand in the scratch ledgers and in the transcript's table.

## 8. Dictated text

- "the Example Computing Fund, project 12" (`grep -n 'Example Computing Fund' L/agents/briefs/2.md`, item 5): it is the words of an answer. It breaks no rule of the change standard or the prose standard. Its number is finding 12.
- `STOP` (`grep -n 'STOP' L/agents/briefs/2.md`, items 4 and 6): a heading that is a label. Holds.
- `v12.0.0-rc.1` (`grep -n 'v12.0.0-rc.1' L/agents/briefs/2.md`, item 1): a tag name fixed by the ruling "The step list". Holds.
- The two table shapes of items 6 and 7 are described and not worded.

Two checks under "Verify before you report" cannot be run as they stand:

18. Check 4 has each quoted line "found in the file it names, by `grep -F`". Messages copied from the runner's record cannot pass: the record is JSON lines, where a quotation mark and a line break are escaped, and item 6 has characters outside the set written by name. Change to the brief: the scratch script writes the extracted messages to a text file with the same replacements, and the transcript's messages are compared with that file. `grep -F` is kept for lines quoted from the scratch repository.
19. Check 2 describes the character-set check in place of giving it. `spec` Steps 4 says such a check "is written in the brief with that file list given as `printf '%s\0' <the files the step changes> |` in place of the git command, the rest of the command as the verify list has it". Change to the brief: write the command out with the two paths.

## Declined to judge

- Whether the runner lets the run's agent start agents of its own, wait for them and be resumed with an answer through a whole run: not tried, since this check starts no agent.
- Whether `paper`'s claim check can read the full texts of the two cited sources in the run: it depends on the network at the time. A source that cannot be read raises no stop (`paper` Steps 12).
- Whether the pin should wait for step 1a, whose builder is running and whose `/refute` and `/land` would then run on the release candidate: the ruling "The step list" orders the pin and `plan.md` lets the two steps run together, so it is the orchestrator's call.
- Whether the two made-up texts are good enough examples for the user: that is the user's reading at the closing.
- ADR texts beyond their status line and the start of their Decision section, for the records not named above.

Agent usage: aa6429eb1f32bd52c, claude-opus-5-6, 338805 tokens, 31 tool uses, 3.8 minutes.

## Closed

1. Item 7 now says that met or not met is the orchestrator's reading, and that the user's reading is booked as due at the closing.
2. The brief now cites D14 and D17 with "The step list" and "The user's readings".
3. The case on the two invocations now lets the brief's input file stand in place of the comments file, and the transcript shows both calls.
4. The case on the stops now says "the brief or the answers file".
5. The case on text changed outside a run now names the writes the skills have the session make.
6. The search now covers the inputs of the tool calls only, and each hit is read.
7. Item 4 now limits reading in the pinned worktree to `skills/` and `agents/`, and the search covers its other folders and the ledger's name.
8. `2-report.md` now has a second table, one row per case, with the first reading and the result.
9. A case on comment 5 is added.
10. A case on the served text of the skills is added.
11. Item 4 now leaves to the skills when the agent goes on and when it ends a turn.
12. The owner's answer has no number any more, and the scratch roadmap's gate now says "each result number".
13. The compile commands of the scratch repository now use `latexmk -quiet` with no filter, so that their exit status is the compile's.
14. The scratch repository's rule on characters now speaks of text files, with the green checkmark aside.
15. The scratch repository's `manuscript/comments.md` now says that its comments are no referee comments and that no response letter is asked for.
16. Item 4 now has the prompt name the scratch repository as the repository of every skill, with a `cd` in each command, passed on to each agent.
17. Item 6 now has every agent of the two runs recorded in this plan's Agents section, and `plan.md` is among the paths.
18. The check on quoted lines now compares messages with the text the scratch script extracted, and keeps `grep -F` for lines of the scratch repository.
19. The character-set check is now written out as a command.
