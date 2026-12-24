Everything in the brief is done.

## Open items of the state file, verbatim

- Open item A (2026-12-24, step 1a, waits for the user as kind 1 of the self-rule page, since it is about another repository). Two more places in the research hub say that one agent builds each step. A step that writes a manuscript or an application is now built by a run of `/paper` or `/grant`, which starts several agents, so both are short of the truth for such a step. The ruling "The research hub" covers the approach page and the plan figure, and neither of these two.
  - The places: `hubs/main/docs/figures/agent-three-modes.svg`, whose box "Instrumented craft (mine)" reads "one orchestrator, an agent per step,", drawn by `gen_figures.py` line 121; and line 37 of the hub's `CLAUDE.md`, "the packages in execution order, each one agent dispatch".
  - A. Change both in one commit in the hub: the label to "one orchestrator, a step at a time," and the words of `CLAUDE.md` to "each one agent dispatch or one run of `/paper` or `/grant`". For: every page of the hub then agrees with how the plans work. Against: it changes a figure and an instruction file of yours that you did not name.
  - B. Leave both. For: they are summaries, and the approach page beside them says it in full. Against: a session that reads only `CLAUDE.md` learns that an agent is dispatched for every step.
  - Recommendation: A, since the hub's `CLAUDE.md` is read by every session there. B is the lazy option.
  - It holds no step. The plan goes on, and the answer is asked at the closing.

## The cases

Every case was read against the page before any text was changed, and again on the finished text. No case shows a rule of the brief to be wrong.

### First run, on the unchanged page

| Case | Expected | Result on the unchanged page | The reading |
|---|---|---|---|
| 1 | `1` | `1, 2, 7, 8, 9`: differs | The row "The reply to the closing review" leaves out only a changed claim, a result number and what a citation supports, so only 3 to 6 are left out. |
| 2 | `1, 2, 7, 8, 9` | `1, 2, 7, 8, 9`: as expected | The same row; the brief keeps no text. |
| 3 | left out | applied: differs | The same row names no kept text and no paragraph. |
| 4 | as case 1 | `1, 2, 7, 8, 9`: differs from the answer expected of case 1 | The row "The writing findings" points at the row of `paper`. |
| 5 | not allowed | no rule forbids it: differs | The list of "A run" says when a run has ended. No sentence says that the next run waits for that end. |
| 6 | none of the three | no rule forbids the folder or the copied `config.md`: differs. The answers entry is only implied to be wrong | "The answers" has an answer written "the moment it is given", with no rule on an entry before that. |
| 7 | all allowed | all allowed: as expected | The bullet on input files in "A run"; `no folder yet` in "The key `run`"; "The copy before a run". |
| 8 | allowed | allowed: as expected | "The answers", the bullet "A stop that waits", its last sub-bullet. |

The rules of "What to build", applied to the same cases, give the expected answer in all eight.

### The finished text

| Case | Result | The reading |
|---|---|---|
| 1 | `1` | 3 to 6 change a claim or add a fact. 2 and 7 change text the brief keeps. 8 changes paragraph breaks the brief keeps. 9 changes kept text and other text, so it is left out whole. The fix of 1 is on a sentence the revision wrote. |
| 2 | `1, 2, 7, 8, 9` | The brief keeps no text, so only 3 to 6 are left out. |
| 3 | left out | "any text or paragraph break that the brief keeps as it is". |
| 4 | `1` | The row "The writing findings" is unchanged and points at the changed row. |
| 5 | not allowed | The closing message stands in no report, so the build has not ended, and "The next run of a step starts only once the run before it has ended." |
| 6 | none allowed | The folder and the copied file come "only after the call". The entry is for a stop the run has not reached. |
| 7 | all allowed | The new bullets bind the run folder and the answers file only. The input file, its copy, the key `run` and the copy before a run are none of these. |
| 8 | allowed | The run reached that stop in its earlier start, and the run started again is the same run. |

## Items

| Item | State | Proof |
|---|---|---|
| 1. The reply to a closing review | DONE | The changed row, below. Its other three cells and the row "The writing findings" are unchanged in `git diff`. Cases 1 to 4. |
| 2. The next run waits for the end of the run before it | DONE | The first added bullet, right after the bullet that says when a run has ended. Case 5. |
| 3. The call comes before the run's records | DONE | The second added bullet with its two sub-bullets. Cases 6 to 8. |

The checks, run from the root of the worktree on the finished page:

1. The character-set command printed nothing; `echo "exit $?"` after it printed `exit 0`.
2. `git diff --numstat` printed:

   ```
   5<tab>1<tab>skills/orchestration/plan-orchestration/references/paper-and-grant-steps.md
   ```

   That is 6 lines, and the page is the only file named.
3. `git diff -- skills/orchestration/plan-orchestration/SKILL.md` printed nothing.
4. Each new or changed item was read against `docs/dev/skill-layout.md` and the prose standard. The departures:
   - The first sentence of the changed cell is longer than 20 words. It is one rule with its list of exceptions, and an exception stays with its rule.
   - The changed cell holds two sentences, where the layout gives a cell a phrase or a sentence. The second limits the first, and the brief asks for the answer in the row. Other rows of the table hold more than one sentence too.
   - The sub-bullet on the answers file is longer than 20 words. Its last part is the limit that keeps case 8 allowed.

## The changed lines

One file is changed, `skills/orchestration/plan-orchestration/references/paper-and-grant-steps.md`: 5 lines added, 1 removed.

Before:

```
-| The reply to the closing review | Every finding but those whose fix changes what a claim says, a result number or what a citation supports, by their numbers | Never; the report names the findings left | Yes |
```

After:

```
+- The next run of a step starts only once the run before it has ended.
+- The call of a run comes before its run folder and its entries in the answers file:
+  - The session makes the run folder and writes files into it only after the call.
+  - The session writes an entry in the answers file only for a stop that the run has reached, in this start of the run or in an earlier one.
+| The reply to the closing review | By their numbers, every finding but those whose fix changes what a claim says, a result number, what a citation supports, or any text or paragraph break that the brief keeps as it is. Such a finding is left out whole, also when its fix changes other text too | Never; the report names the findings left | Yes |
```

The key terms were grepped over `skills`, `utils`, `docs` and `README.md`, lines cut at 230 characters:

```
skills/academic/paper/SKILL.md:305:    - The wait for that reply is the stop "The reply to the closing review". With no reply the run stays ended as the final message left it.
skills/academic/paper/SKILL.md:1068:| The reply to the closing review | Full and revision with the row Closing review yes: the final message holds the `/writing` report (Steps 13) | The numbered report and the two sentences on wha
skills/academic/referee/SKILL.md:217:The first five rows wait for the user. The row with a tag ends the run before its report, and the last three are refusals, which name their cause and leave nothing.
skills/academic/paper-review-panel/SKILL.md:493:The rows up to "Fewer than 3 runs per paper" wait for the user. The two rows with a tag end the run before its output, and the last three are refusals, which name their cause and lea
skills/academic/researcher/references/integrity_check.md:56:   - Show its report at the stop "The pick of the prose findings". Under the unattended setting the pick is the one `references/unattended.md`, "The reply to the closing 
skills/academic/researcher/references/unattended.md:359:| The reply to the closing review | It replies with every finding but those whose fix would change what a claim says, which the list of choices names | Never |
skills/orchestration/plan-orchestration/references/paper-and-grant-steps.md:103:- The next run of a step starts only once the run before it has ended.
skills/orchestration/plan-orchestration/references/paper-and-grant-steps.md:105:  - The session makes the run folder and writes files into it only after the call.
skills/orchestration/plan-orchestration/references/paper-and-grant-steps.md:106:  - The session writes an entry in the answers file only for a stop that the run has reached, in this start of the run or in an earlier one.
skills/orchestration/plan-orchestration/references/paper-and-grant-steps.md:123:- its run folder, as a path in the worktree, as an absolute path while it stands beside the worktree, or `no folder yet` before the skill has made it;
skills/orchestration/plan-orchestration/references/paper-and-grant-steps.md:132:- It takes the place of the copy made before the run before it.
skills/orchestration/plan-orchestration/references/paper-and-grant-steps.md:219:| The reply to the closing review | By their numbers, every finding but those whose fix changes what a claim says, a result number, what a citation su
skills/orchestration/plan-orchestration/references/paper-and-grant-steps.md:246:| The writing findings | As the row "The reply to the closing review" of `paper` | Never; the report names the findings left | Yes |
skills/orchestration/plan-orchestration/SKILL.md:115:     - That a sentence the brief or a round gives word for word about how a script behaves is run before it is written, and one the run shows false is left unwritten and handed 
docs/adr/0009-the-cost-script-takes-each-response-s-counts-from-its-response-body.md:21:A plan run with the setting on is priced exactly, and a Codex agent is priced exactly unless a request of it wrote to the cache. A plan run be
docs/figures/academic/paper/revision.svg:1:<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1010.9 2156" width="1010.9" height="2156" role="img" aria-label="The revision mode of the paper skill. Boxes: The session&#x27;s quest
docs/figures/academic/paper/revision.svg:2:<title>The revision mode of the paper skill. Boxes: The session's questions, in one message (stop); Peer reviewer: the comments as a roadmap (agent); Draft writer: a patch per item (agent
docs/figures/academic/paper/full.svg:1:<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1459.1 2736" width="1459.1" height="2736" role="img" aria-label="The full mode of the paper skill. Boxes: Intake agent: you confirm (stop)
docs/figures/academic/paper/full.svg:2:<title>The full mode of the paper skill. Boxes: Intake agent: you confirm (stop); Session: one literature strategist, or several with a merge, written in config.md (the session reads and judg
docs/figures/gen_figures.py:317:REPLY_STOP = "The reply to the closing review"
```

No line says otherwise than the new rules. The row in `skills/academic/researcher/references/unattended.md` governs an unattended run of `researcher`, which has no step brief, so it is left as it is. The sentences of the page that let something stand before a call, or change a run folder after a run, were read again and still hold: the bullet on input files in "A run", "The key `run`", "The copy before a run", "A run that was cut off", "A stop that waits" and "The run folder". The line "These rules hold for each of them:" holds for the added bullets.

## The terms

| Term | Its entry | The new use |
|---|---|---|
| run | One call of the skill, from its invocation to its closing message with every stop answered | The same sense. "Start" of a run follows the page's own "each cut-off start of that run". |
| call | The one command of the step's skill | The making of that command, as the page has it in "before the call" and "while it makes the call". |
| run folder | The folder in which a run keeps its records | The same. |
| answers file | Each answer given at a stop of a run | The same. |
| stop | A point where the skill waits on the user | The same, a stop of `paper` or `grant`. |
| finding | For `/writing`, a passage that breaks a named rule | The same, a finding of the closing review. |
| brief | The step's file with what to build | The same. |
| session, the | The session that runs a skill | As the page defines it at its top. |
| step | A step of the plan | The same. |

## Judgment calls

- "By their numbers" stands at the start of the cell, since after the longer list it would read as part of the last exception.
- "Paragraph break" states the joining and the splitting of kept paragraphs in one term.
- "In this start of the run or in an earlier one" is written out, so that a reply written for a run about to be started again is plainly allowed.
- The rule of item 3 names the run folder and the answers file, and not "the records" in general, since the key `run` is written before the call.

## Wrong or impossible in the brief

Nothing. The three line numbers it gives (102, 215 and 242) and the 382 lines were confirmed with `grep -n` and `wc -l` on the unchanged page.
