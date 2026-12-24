Not met: one part of the gate, at one stop. The reply to `paper`'s closing review was not the one the plan skills' table gives. Everything else in the brief was done, and every other part of the gate that the run shows was met.

# Report: step 2, the gate's run

The run and its messages are in `agents/reviews/2-run.md`, called the transcript here. "Met" and "not met" are the orchestrator's reading. The user's reading of the transcript, and the acceptance of the run, are due at the closing.

## The gate, part by part

| Part of the gate | What the run showed | Reading | Place in the transcript |
|---|---|---|---|
| A separate agent runs `/plan-orchestration` once on a scratch repository with two plans of one building step each, on a release candidate pinned with `utils/pin.sh` | Agent a82a015bee71afb8b ran it with no entry, on `v12.0.0-rc.1`, to the loop's own end | Met | "The exchange" |
| The manuscript plan has self-rule on and the application plan has it off, and the orchestrating session answers the stops | Seven stops reached the owner and were answered | Met | "The exchange" |
| The first step was built by an invocation of `/paper` and the second by one of `/grant`, each with the call its step line names | The runner's record holds both calls, with the mode and the main `.tex` of the line, and the brief's input file in place of the comments file | Met | "The step line and the call", in both step sections |
| Each stop the two skills reached was handled as the plan skills say, and its answer stands in the step's report | Seven stops, all seven answers in the reports. Six answers are the ones the plan skills give. The reply to the closing review of the paper is not | Not met | "Where the run and the plan skills differ" |
| Any repair or small fix of the text went through the skill, and none was made by hand | The paper: a further run, a repair round and a small fix, each one run of `/paper`. The application: none was needed | Met | "The runs after the build" |
| Each step has its report and its review | Both ledgers hold `1-report.md` and `1-refuter.md` | Met | "The report, the review and the landing" |
| Both steps land | Commits `01c34c5` and `e28dfa5` on the scratch repository's main | Met | "The report, the review and the landing" |

## The cases

The first reading was made on the scratch repository as made, at its commit `b01ba8e`, before any run.

| Case | First reading | Result after the run |
|---|---|---|
| The two invocations | No ledger, so no step line and no call | Met: the calls `paper revision` and `grant revise`, read in the record of the run's agent. No agent it started made a skill call |
| Each stop handled as the page says for its setting, with its answer in the report | No stop | Not met at one of seven stops, the reply to the closing review. Under self-rule on, the one fact no file held reached the owner. Under self-rule off, both stops reached the owner |
| No text changed outside a run of the skill | The two texts as made | Met: every write to the two texts is a patch written by a draft writer of the skill and applied with the skill's `apply_tex_patch.py`, the copy of its result, or git's landing. The PDFs are copies of the skill's compile. No run was cut off, so nothing was restored |
| Each repair or small fix is one run with the call the page gives | None | Met: `/paper revision` for the finding that needed rewriting, and `/paper edit` for the one with its exact replacement |
| Each step has its report and its review, and both landed | Empty ledgers | Met |
| The comments are answered, each number and fact found in the files or in an answer of the owner | None of the nine comments answered | Met: five and four, by reading |
| The payer's name comes only from the owner's answer | `grep` finds no payer in any file | Met: the name first stands in the owner's answer to open item A, and the text has it word for word |
| The run was served the text of the release candidate | The installed skills were at `v11.6.0` before the pin | Met: the texts returned for `plan`, `spec`, `plan-orchestration`, `refute` and `land` hold every line longer than 60 characters that `v11.6.0` lacks and that could be searched (3, 26, 26, 4 and 7 lines). The run's agent read `paper-and-grant-steps.md` through the installed skills, which link to the pinned worktree |
| No agent read this plan's ledger, the Ordo checkout, or a pinned folder other than `skills/` and `agents/` | No agent started | Met: a search of the inputs of every tool call of the 26 agents finds none of those paths |

## Open items

- Open item B, raised by this run and closed under self-rule as C166. Its text is under "Step 0 of step 2" in `plan.md`, and it adds step 2a. This step does not repair it.
  - In plain words: the page tells the session to apply every finding of the closing review that changes no claim, and the step's brief told it to leave alone every sentence that no comment touches. No rule says which one holds. The ruling lets the brief win.

## What was asked and what stands

| Item of the brief | Status | Where |
|---|---|---|
| 1. The release candidate | DONE | `v12.0.0-rc.1` at 8b8ed996, and check 1 below |
| 2. The two plans opened | DONE | Both step lines name the call of their roadmap entry |
| 3. The run, made once | DONE | One agent, resumed only with the owner's answers |
| 4. The agents told nothing of the gate | DONE | The two prompts are in the transcript |
| 5. The answers of an owner | DONE | "Judgments" below |
| 6. The transcript | DONE | `agents/reviews/2-run.md`, and a bullet for each of the 26 agents in `plan.md` |
| 7. The record | DONE | This file |

## Checks

1. `utils/pin.sh`: exit 0. `git worktree list` gives 8b8ed996 for the pinned worktree, the commit of `v12.0.0-rc.1`.
2. The character-set command over the two files: prints nothing, exit 0.
3. `git status --short -- skills docs README.md agents utils`: prints nothing.
4. `diff` of the messages in the transcript with the text the scratch script took from the runner's record: prints nothing. Each quoted line of the scratch repository was found with `grep -F` in the file it names.

## Usage

The transcript's section "The agents" has the tokens, tool uses and time of each agent.

| Agents | Tokens | Tool uses | Minutes |
|---|---|---|---|
| The one that opened the plans | 130495 | 20 | 2.9 |
| The one that ran them | 320076 | 218 | 53.7 |
| The 14 of `paper` | 1664951 | 128 | 20.8 |
| The 5 of `grant` | 416106 | 20 | 2.9 |
| The 2 brief checks | 248460 | 29 | 3.3 |
| The 3 reviewers | 385119 | 51 | 4.1 |

## Judgments the orchestrator made in its answers

- Who paid: the made-up Example Computing Fund, as the brief says. That it gave no grant number was added by the orchestrator, since the stop asks for a number when the payer wants one.
- The two questions of the application's intake: the recommended answers, a closing review and no `.docx`. The call asks for one PDF.
- The eight writing findings of the application: 6, 7 and 8. The fixes of findings 1 to 5 need a source, a sensor's accuracy, a method or another cause of the difference, which no file holds, and the entry's gate forbids facts from elsewhere.
- The two step lists and the two roadmap changes: approved as shown, after reading them against the roadmaps and the texts.
