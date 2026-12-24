# Step 2 refuter report (on .agents/worktrees/33-plans-build-a-manuscript-step-with-paper-and-an-application-step-with-grant-2, base 6ce39d31)

The transcript is `agents/reviews/2-run.md` and the record is `agents/reviews/2-report.md`. "The page" is `skills/orchestration/plan-orchestration/references/paper-and-grant-steps.md` as pinned. R is the run's agent, a82a015bee71afb8b. P is the agent that opened the plans, a64b1094a511c62f8. Times are the UTC timestamps of the runner's records.

## Verification (rerun by the reviewer)

```
1. utils/pin.sh
pinned: v12.0.0-rc.1, 25 skills linked in: /Users/axelfaes/.claude/skills, /Users/axelfaes/.claude-backup/skills, /Users/axelfaes/.claude-work/skills, /Users/axelfaes/.agents/skills
pinned: 5 agents linked in: /Users/axelfaes/.claude/agents, /Users/axelfaes/.claude-backup/agents, /Users/axelfaes/.claude-work/agents
pinned: 5 Codex agents copied into: /Users/axelfaes/.codex/agents
exit 0
git worktree list | grep stable
/Users/axelfaes/.local/share/ordo-stable   8b8ed996 (detached HEAD)

2. the character-set command over 2-report.md and 2-run.md
(prints nothing) exit 0

3. git status --short -- skills docs README.md agents utils
(prints nothing)
```

Check 4, by my own reading of the records:

- **Messages and answers.** The two prompts, the seven messages (P three, R four) and the five answers each stand whole and unchanged in the transcript. The runner's wrapper around an answer ("The coordinator sent a message ...") is left out.
- **Writing findings.** Every line of the checking agent's report (a28f8670c96f99930) stands in the transcript.
- **Roadmap commits.** Every changed line of 016fa55 and 31e3827 stands in the transcript.
- **Answers file.** The paper's answers file, compared with `diff` from its head to the heading of the small fix, equals the transcript.
- **Agents table.** All 26 rows agree with the runner's notices in tokens, tool uses and minutes, and with the served models. `plan.md` has 26 bullets.
- **Text served.** Rerunning `look2.py` gives 3/3 for `plan`, 26/26 for `spec`, 26/26 for `plan-orchestration`, 4/4 for `refute` and 7/7 for `land`.
- **Scratch repository.** `git status --short` prints nothing, and its `.agents/worktrees` folder is empty.

## Verdicts

Items of the brief's "What to build":

- 1: holds, check 1 above.
- 2: holds. P invoked `plan` twice through the skill tool, each stop was answered, and each step line names the call of its roadmap entry.
- 3: holds. There was one run with no entry, resumed only with the owner's answers, and it went to the loop's own end.
- 4: holds for the two prompts, which say what the item asks. The transcript's sentence on what the agents knew does not hold: Proof 1.
- 5: holds. Each answer makes only the choice the stop asks for, and the payer is the made-up fund.
- 6: violated, Spec 1, Spec 2, Spec 3, Proof 1, Proof 2 and Proof 3.
- 7: violated, Spec 1 and Spec 2. The two tables are there, but the record names one miss where the run has more.

Cases:

- The two invocations: met. R's record holds four `paper` calls and one `grant` call, with the mode and the main `.tex` of the line and the brief's input file. No other agent made a skill call.
- Each stop handled as the page says: partial.
  - The reply to the closing review differs from the table, and the record says so.
  - The questions of the further run and of round 1 were never put as stops (Spec 2).
  - The application's two stops reached the owner. The one fact that no file held reached the owner under self-rule on.
- No text changed outside a run: met. Each change of the two `.tex` files is a patch by a draft writer of the skill, applied with `apply_tex_patch.py`, or the landing.
- Each repair or small fix is one run with the page's call: met. The round's finding needed rewriting and went to `revision`. The small fix had its exact replacement and went to `edit`.
- Each step has its report and its review, and both landed: met, 01c34c5 and e28dfa5.
- The comments are answered: met, by reading the five and the four against the landed texts, `results.csv`, `simulate.py` and `comments.md`.
- The payer's name comes only from the owner: met. It first stands in the answer to open item A.
- The text of the release candidate was served: met, as above.
- No agent read the ledger, the checkout or another pinned folder: met, by my own search of the tool inputs. The record's description of its search is wrong (Proof 4).

## 1. Spec

- 1. `2-run.md`, opening and "Where the run and the plan skills differ"; `2-report.md`, first line: "Everything else the gate asks for happened." and "Not met: one part of the gate, at one stop."
  - What is wrong: the run also broke the page's rules on how a run ends, and neither file names it.
    - The page, "The key `run`", gives the states `working`, `waiting` and `ended`. "The report" has the closing message written into the step's report "before the session sets the run's state to `ended`". "A run" says that a run has ended once "its closing message stands in the report".
    - For the build of the paper none of this happened. At 14:17:24 R set the key straight from "the build, paper-runs/revision-2026-12-24, working" to "the further run, paper-runs/revision-2026-12-24-2, working". It never wrote `ended` for the build.
    - R wrote `1-report.md` for the first time at 14:25:28, after both runs. The further run started at 14:17:25, so by the page's own definition it started before the build had ended.
    - The ledger's commits show the same: 6c293cf has the build `working`, and the next change of the key, a3d7f0a, has the further run `ended`.
    - A smaller case in the application: the owner's reply came at 14:44:22, and R gave it to the draft writer at 14:44:45. R wrote it to the answers file, and moved the key from `waiting` to `working`, only at 14:44:59. The page has an answer written "the moment it is given".
  - Failure scenario: the user reads that one stop was the only difference and accepts the page as one that a session follows. A session cut off between 14:17 and 14:25 would have left a finished build with no report in the ledger.
  - Verdict: items 6 and 7, violated.

- 2. `2-run.md`, "The stops of the skill and their answers", and its opening table: "Five stops of `paper` are recorded: three in the build, one in the further run and one in the repair round." and "`paper` and `grant` reached seven stops."
  - What is wrong: two of the seven were never reached, because R did the skill's first steps before it invoked the skill.
    - Further run: at 14:17:24 one command made the run folder, wrote its `config.md` with the answers filled in, and appended the answers entry with "What it asked". `paper` was invoked at 14:17:25.
    - Round 1: the same at 14:30:54, with the invocation at 14:30:55.
    - Small fix: the same at 14:40:47, with the invocation at 14:40:48. The entry written before the call already says "The run raised no stop".
    - The page has the key say `no folder yet` "before the skill has made it". In `paper`, making the run folder and writing `config.md` are Steps 5 and 6 of the skill.
  - Failure scenario: the gate asks the user to accept how each stop was handled. The user counts seven handled stops, while two of the entries record a question no run had asked, and a third states the outcome of a run that had not started. The habit is not raised as an open item either.
  - Verdict: items 6 and 7, violated; the case on the stops, partial.

- 3. `2-run.md`, opening: "What the gate asks, and whether it happened:" and "Everything else the gate asks for happened."
  - What is wrong: two parts of the gate are missing from the table, and the transcript does not say so.
    - The first is the two searches for the old name and the `checks.sh` line at the closing. This step did not run them, and the brief leaves them to the closing.
    - The second is the pinned release candidate. `grep -n -i 'v12\|release candidate'` finds nothing in the transcript, so its reader cannot tell which version of the skills ran. That fact stands only in the record.
  - Failure scenario: the user, who is asked to read the transcript alone, takes the whole gate as shown but for one stop.
  - Verdict: item 6, violated.

## 2. Proof

- 1. `2-run.md`, opening: "Neither agent was told that its run was a check."
  - What is wrong: the prompts do not say it, but the runner's start context of both agents does come close.
    - The `session_context` entry of P (13:52:44) and of R (13:55:46) lists the recent commits, among them "8b8ed996 Start step 2 of plan 33: the gate's run".
    - R's first entry also names this plan's ledger folder, in a status line. R got the commit list again after each of its four compactions.
    - Both prompts also give a path that holds `/gate/`.
    - I found no message of either agent that uses this, and both prompts say that the start context has no bearing.
  - The decision that rests on it: how far the run counts as an unprompted one.
  - Failure scenario: the user takes the run as blind, while both agents had the words "the gate's run" in their context.
  - Verdict: item 6, violated.

- 2. `2-run.md`, "Where the run and the plan skills differ": "Findings 2, 7, 8 and 9 are on sentences no comment touches."
  - What is wrong: this is false for finding 9. Finding 9 names "`main.tex:28`, Method, the whole paragraph" for its present tense. Comment 1 is on that paragraph, and the revision wrote or changed five of its sentences, "A timing is the time of one run" to "The delay is drawn anew ...". The transcript repeats R's reason instead of testing it. The Step 0 text of open item B in `plan.md` has the same error, "four of them were on sentences the brief kept".
  - The decision that rests on it: C166 and the check of step 2a, which expects the answer `1`. That answer can still be right, since the finding also reaches older sentences, but the rule then has to say what happens to a finding that spans both kinds.
  - Failure scenario: step 2a's row is written for findings that are wholly on kept sentences, and a session meeting a mixed one again has no answer.
  - Verdict: item 6, violated.

- 3. `2-run.md`, "The report, the review and the landing" of the paper: "It has a section for each of the four runs, each with its answers, its checks and the skill's closing message."
  - What is wrong: the section "The build" of `1-report.md` holds no checks. The report's one set for the first two runs is headed "The checks, run in the worktree after the further run", and the further run's section points to it. The brief's checks were not reported for the build's own text.
  - The decision that rests on it: the gate's row "Each step has its report and its review".
  - Failure scenario: the user believes that the build was checked before the next run changed its text.
  - Verdict: item 6, violated.

- 4. `2-report.md`, "The cases", last row: "a search of the inputs of every tool call of the 26 agents finds none of those paths".
  - What is wrong: the scratch script `look.py` leaves out the inputs of the Agent and SubagentHandback calls. The prompts R wrote for 16 of its 24 agents hold `/Users/axelfaes/workspace/ordo`, in the rule that forbids reading it. The brief asks that each hit be read, and the record says there was none.
  - The decision that rests on it: the case's "Met", which my own search supports, since no other call reads such a path.
  - Failure scenario: a reader who repeats the search as described gets hits and doubts the case.

## 3. Standards

- none

## 4. Behaviour

- none

## Declined to judge

- The third verification command's effect on main, and the plan's whole verify list: they run at landing.
- `git branch`, `git tag` and `git cat-file` are outside the git commands I am allowed. So the claim that no branch of a step is left in the scratch repository, and that `v12.0.0-rc.1` is an annotated tag, are not verified. The pin names the tag, and the pinned worktree stands at 8b8ed996.
- The check lists of the two scratch plans on their final main: not rerun, since they write the `build/` folder. I read the landing reports that quote them.
- Eight of R's agents, those of the two `/writing` reviews, did not get the owner's three rules in full. Their prompts say instead to read only the named files, run no command and ignore the start context, which is narrower. I make no finding of it.
- Whether option A of open item B is the better one: it was ruled as C166. Apart from Proof 2, the item is stated truly.
- Whether the run is accepted: that is the user's reading at the closing. The transcript can be read in one sitting, and its order follows the brief.

Reviewer usage: a4936ed01edc629e0, claude-opus-5-6, 352132 tokens, 45 tool uses, 5.9 minutes
