Everything in the brief is done

## Open items of the state file

None.

## The cases, first run on the unchanged tree

Read on the unchanged `SKILL.md` and its pages, line numbers of that text. No case shows the brief's own rules to be wrong, so the build went on.

- Case 1: "research" item 4 (line 314) offers manual or automatic only. The targets, the early check and "The dataset" each wait. Not met.
- Case 2: A line not met is the stop of line 567, which waits. No approval exists. Partly met.
- Case 3: Item 5 (lines 327 to 338) waits for the user's pick, and there is no list. Not met.
- Case 4: Item 5 waits for every dataset and has no rule on a signature. It stops, for another reason. Partly met.
- Case 5: Item 10 (lines 405 and 406) stops at "The jobs submitted". `slurm.md` lines 26 and 27 poll on request, at most 36 times. Not met.
- Case 6: `slurm.md` keeps each script inside Frame's limits. Nothing sums what was used and no stop exists. Not met.
- Case 7: "pivot" item 6 (line 629) stops for the user in either setting. Not met.
- Case 8: The same stop. The new draw needs the user's word (line 632). Not met.
- Case 9: The run waits at "The choice of a pivot" in either setting. The permission does not exist. Partly met.
- Case 10: `targets.md`, "The count of methods", stops after 3 in a row with ways to win the claim back, under automatic. No third setting. Partly met.
- Case 11: Item 15 (line 460) runs the gap's campaign. The intake and the outline of `paper` wait. Not met.
- Case 12: Item 18 ends `research` with no list and no asked end. Partly met.
- Case 13: Item 18 gives the `/researcher manuscript` lines and runs none. Not met.
- Case 14: No approval exists, and the intake asks the funding. Not met.
- Case 15: "The checkpoint after Stage 2.5" (line 936) waits, and "The parsed comments" (line 938) offers no way back. Not met.
- Case 16: "A FAIL of an integrity check" (line 948) waits at each round, and the third failed round waits (line 949). First half not met.
- Case 17: "The compliance block" (line 951) waits and offers the override. The wait is met.
- Case 18: "The review decision" (line 937) waits for the choice at Reject. Met.
- Case 19: `paper`'s stop waits at once and offers a lower-tier journal. Not met.
- Case 20: `checkpoints.md` line 8 waits, and shows no claim beside a target. Partly met.
- Case 21: No checkpoint compares a claim with its target. Not met.
- Case 22: The run goes on and nothing is said on targets. Partly met.
- Case 23: The split (line 863) shows ids, commitments, types and test data marks only. Not met.
- Case 24: Item 2 resumes and stops at "The jobs submitted". No list. Not met.
- Case 25: The setting changes in words (line 442) between two values, with no approval. Not met.
- Case 26: "idea" item 7 waits at each round, and "pivot" item 7 calls it for the open choices. Not met.
- Case 27: No rule for a pending job but the 36 polls. Not met.
- Case 28: "The dataset" waits at every dataset cause, with no count. The wait is met.
- Case 29: Only `full` records modes in `## Next`. `research` at its end resumes at item 18. Not met.
- Case 30: No approval exists, and "The run's configuration" waits. Not met.
- Case 31: `targets.md`, "A stronger claim", raises the target only on the user's yes. No end message of an unattended run. Partly met.

## The cases on the changed text

Each was read on the changed text and gives its expected result. Files are under `skills/academic/researcher/`.

- Case 1: met.
  - SKILL.md, line 565: "- When the user names a rank such as A*, propose two or three venues of that rank that fit the topic, each with its reason, and the user picks one before any level is written."
  - SKILL.md, line 336: "- Under the unattended setting with no approval standing, then ask for the one approval, the stop "The approval of an unattended run" (`references/unattended.md`, "The one approval"), and make the list of choices."
  - references/unattended.md, line 25: "The stop "The approval of an unattended run" is the last wait before the run goes on alone."
- Case 2: met.
  - references/unattended.md, line 39: "- The result of each early check. A line not met is shown here in place of the stop "A line of the early check not met", with what that stop shows and the answers it takes."
  - references/unattended.md, line 66: "- A line of the early check not met needs the user's own answer, and the run does not go on alone without it."
- Case 3: met.
  - references/unattended.md, line 97: "- The run picks the dataset it would recommend, among those that fit every limit and that it can obtain with no signature, no payment and no account of the user."
  - references/unattended.md, line 98: "- It fills "Confirmed on" and the data of the early test in each target, which completes the target and is no change of it."
  - references/unattended.md, line 229: "- It holds each choice made in the user's place: each stop passed, the dataset, each method, each pivot, each opening of test data, and each answer given to the paper's skills."
- Case 4: met.
  - references/unattended.md, line 104: "- With no dataset the run may pick, the stop "The dataset" waits and names each candidate with the act or the fact it needs."
- Case 5: met.
  - references/unattended.md, line 108: "- The run polls its own jobs at the interval of `references/slurm.md`, "Submitting", until each has ended. The number of polls has no limit, since each running job has a time limit."
  - references/slurm.md, line 29: "- Under the manual and the automatic setting it also stops after 36 polls, and says that it stopped and why."
  - references/unattended.md, line 109: "- Off a cluster, the session ends a run that passes the time its brief gives in the line "Time of a run" (`references/research_brief.md`, "The form")."
  - references/research_brief.md, line 32: "- Time of a run: <the most time each run of the piece needs, on a cluster and off one; for a piece that computes nothing, none, with the reason>."
- Case 6: met.
  - references/unattended.md, line 118: "- It submits nothing that would pass a limit, and raises the stop "A limit reached"."
- Case 7: met.
  - references/unattended.md, line 141: "2. Take the strongest alternative that the judge finds at or above the original target, with neither line of the early check not met."
  - references/unattended.md, line 150: "- No stop of `idea` or of Frame waits, except for a limit or a fact."
- Case 8: met.
  - references/unattended.md, line 142: "- With no such alternative, make the new draw of "pivot" item 6 once for each pivot, with items 3 to 5 of "pivot" for the new alternatives, and then item 1 here for them."
  - references/unattended.md, line 143: "- With none after that draw, the stop "The choice of a pivot" waits."
- Case 9: met.
  - references/unattended.md, line 153: "- Without the permission, or once the approved number of pivots is made, the run draws, checks and tests the alternatives, and the stop "The choice of a pivot" waits."
- Case 10: met.
  - references/targets.md, line 123: "- The run does what the automatic setting does, and takes the choice of a pivot as `references/unattended.md`, "The pivot", gives."
  - references/targets.md, line 150: "- It stops after 3 methods in a row that bring the claim no closer to its target, or after 10 methods in total."
  - references/unattended.md, line 318: "...| A claim below its target | It tries to win the claim back as the automatic setting does, before this stop is raised | Always once it is raised |..."
- Case 11: met.
  - SKILL.md, line 472: "- Each gap that more experiments can supply becomes a campaign (item 12), which counts as no method."
  - references/unattended.md, line 341: "...| The intake confirmation | It confirms the record once each row is filled from the approval, the project's files, the venue's pages or the default of `paper` | When a row needs a fact that nothing holds, before anything is written |..."
  - references/unattended.md, line 343: "...| The outline's approval | It approves an outline that states each claim at its target, and sends any other back once with the claims named | When the second outline still states a claim off its target |..."
  - references/unattended.md, line 195: "- An answer comes from the approval, the project's files or the venue's own pages, and each one goes into the list of choices."
- Case 12: met.
  - references/unattended.md, line 160: "- A run whose approval ends at the results ends there, a run of `full` included."
- Case 13: met.
  - references/unattended.md, line 161: "- A run whose approval ends at a draft goes on by "full" items 5 and 6, whether it was called as `full` or as `research`."
  - SKILL.md, line 747: "- Under the unattended setting, run this item in turn for each paper of the approval whose `manuscript` run has not ended, with the `--manuscript` name of each further one, also after a call of `research`."
  - references/unattended.md, line 162: "- It does so in the approved order, for each paper of the approval whose `manuscript` run has not ended."
- Case 14: met.
  - references/unattended.md, line 219: "- The stop "A fact only the user has" names the fact and what waits on it. The run first does all work that does not need the fact."
  - references/unattended.md, line 196: "- A fact that none of them holds waits. At the intake it waits before anything is written."
- Case 15: met.
  - references/unattended.md, line 172: "- **A checkpoint that passed.** The run goes on without waiting, at a MANDATORY one too. The checkpoint is still made: its content is shown, `state.json` names the setting as what passed it, and the list of choices gets its line."
  - references/unattended.md, line 283: "...| The parsed comments | It confirms the list as parsed | When a comment asks for less than a target |..."
  - references/checkpoints.md, line 67: "- **More evidence.** The work goes back to `research`, and the session sets `pipeline_state: paused`."
  - references/checkpoints.md, line 68: "- In a project whose README names a stage or the end of `research`, the session writes a `To do:` line for the claim (`references/targets.md`, "Work to do on a finished project") and gives the line `/researcher research <project folder>`."
  - references/checkpoints.md, line 69: "- A project with no such README has no place for that line. The session writes the claim, its target and what the evidence must show into `way_back` of `state.json` (`agents/state_tracker_agent.md`, "The keys of the setting and the targets"), and gives the line `/researcher research adopt <project folder>`."
- Case 16: met.
  - references/unattended.md, line 177: "- **A failed check.** A FAIL runs its correction round without waiting. The stop "The third correction round failed" waits."
  - references/integrity_check.md, line 50: "- At most 3 correction rounds run at a stage. A check that has not passed after the third is the stop "The third correction round failed"."
- Case 17: met.
  - references/unattended.md, line 178: "- **A block.** The failure-mode block, the compliance block and a BLOCKED ethics verdict wait, always."
  - references/unattended.md, line 296: "...| The compliance block | It raises the stop, and gives no override | Always |..."
- Case 18: met.
  - references/unattended.md, line 176: "- **A decision.** Accept, Minor and Major go on as the decision says. Reject waits."
- Case 19: met.
  - references/unattended.md, line 199: "- A target journal is never lowered, an unresolved Critical issue is never accepted as a limitation, and an override is never given."
  - references/unattended.md, line 345: "...| The draft review does not pass | It takes option B, the expanded revision, once | When the review after it does not pass |..."
- Case 20: met.
  - references/checkpoints.md, line 8: "- A MANDATORY checkpoint is never skipped and waits for the user's explicit answer, even when the stage's result has no issue, except where `references/unattended.md`, "The checkpoints", lets an unattended run pass it."
  - references/checkpoints.md, line 32: "From Stage 2 on, each checkpoint of `manuscript` and of `revision`, whatever its type, shows this table, with one row for each claim the paper reports. `integrity` shows it at its result when the project has targets, and `revision` also shows it at the split of the comments and at the end of each campaign."
- Case 21: met.
  - references/checkpoints.md, line 43: "- A claim whose results reach its target and that the paper states below it is brought back to the target."
  - references/checkpoints.md, line 45: "- The session writes such a claim as a comment, with the sentence, its place and the target, into the comments file of the next `/paper revision` the run makes, that of a correction round included."
  - references/checkpoints.md, line 46: "- In a file that holds the comments of a referee or of a review, it stands in a section of its own after the last of them, in the form below."
  - references/checkpoints.md, line 47: "- `paper` writes the response letter for each referee point, so a comment of that section gets no entry in the letter, and it is no item of the completeness check."
- Case 22: met.
  - references/checkpoints.md, line 41: "- A manuscript with no target in either place gets one line in place of the table: `No target is recorded for the claims of this paper.`"
- Case 23: met.
  - SKILL.md, line 892: "- Show each claim beside its target there, and mark each text comment that asks for less than a target (`references/checkpoints.md`, "Each claim beside its target")."
  - SKILL.md, line 893: "- Confirming the split is no word for such a comment, which gets one of the answers of `references/checkpoints.md`, "The way back to `research`"."
- Case 24: met.
  - SKILL.md, line 286: "- Under the unattended setting, poll such a job by `references/unattended.md`, "The jobs", and go on with the list of choices that `### The unattended run` names."
  - references/unattended.md, line 227: "- One list serves one approval, across sessions and modes."
- Case 25: met.
  - references/unattended.md, line 8: "- The user names it at Frame, or in words at any time in any mode. No command option sets it."
  - references/unattended.md, line 33: "- After the user names the setting in words later on, it comes at once."
- Case 26: met.
  - SKILL.md, line 240: "- In an `idea` that a pivot of an unattended run calls, no round waits: the run settles each choice as `references/unattended.md`, "The pivot", gives."
- Case 27: met.
  - references/unattended.md, line 110: "- A job that has not started three days after its submission, or whose dependency failed, is the stop "A job that fails". The other jobs are left running and named in the README."
- Case 28: met.
  - references/unattended.md, line 103: "- A second change for the same claim waits."
- Case 29: met.
  - SKILL.md, line 293: "- A finished project with no `To do:` line, whose `## Next` names `manuscript` as the mode that stands under an approval that has not ended, goes on at "full" item 6 for the paper named there."
  - references/unattended.md, line 165: "- `## Next` records the papers in their order with the mode and the paper that stand, in the form `full` uses, so that a new session goes on in the draft."
- Case 30: met.
  - references/unattended.md, line 64: "- A manuscript that exists and has no recorded target has each main claim, as the manuscript states it at the start, shown as its target for that run."
  - references/unattended.md, line 175: "- **A claim below its target.** A correction, a review item or a comment that asks for less than a target waits at the checkpoint that shows it ("The way back to `research`" of `references/checkpoints.md`). Nothing below a target goes to `/paper revision` without the user's word."
  - agents/state_tracker_agent.md, line 273: "- `targets`: when the project's README holds no target for the paper's claims, or the project has no README, one entry for each claim with its target as approved and each change the user approved. It is left out when the README holds the targets."
- Case 31: met.
  - references/unattended.md, line 166: "- A proposal for a stronger claim is never taken by the run. It goes into the list of choices and the last message, and the target stays."
  - references/unattended.md, line 263: "- It shows each proposal for a stronger claim, and each file that was not replaced."


## The requirements

`U` is `references/unattended.md`, `S` is `SKILL.md`, both of `skills/academic/researcher/`.

| Requirement | State | Place |
|---|---|---|
| 1 | DONE | S "research" item 4; U, "Where the setting holds" |
| 2 | DONE | U, "Where the setting holds", first bullet |
| 3 | DONE | U; pages name its sections, S Steps introduction and Stops introduction |
| 4 | DONE | U, "Where the setting holds", "The one approval" and "The end of the run"; S Steps 3 and 5, "targets" item 4; `agents/state_tracker_agent.md`, "The keys of the setting and the targets" |
| 5 | DONE | U, "The one approval"; S Stops, "The approval of an unattended run"; S "research" item 4, "targets" items 1 and 3 |
| 6 | DONE | U, "The record of the approval"; `references/project_layout.md`, "The README" |
| 7 | DONE | U, "Where the setting holds"; S "targets" item 4 |
| 8 | DONE | U, "The dataset"; S "research" item 5; the `Changed` form in `references/targets.md` |
| 9 | DONE | U, "The jobs"; `references/research_brief.md`, "The form", the line "Time of a run"; `references/slurm.md`, "Submitting"; S "research" items 2 and 10 |
| 10 | DONE | U, "The limits"; S Stops, "A limit reached" |
| 11 | DONE | U, "The jobs" |
| 12 | DONE | U, "The pieces" |
| 13 | DONE | `references/targets.md`, "A claim below its target" and "The count of methods"; U, "The stops of `researcher`" |
| 14 | DONE | U, "The test data" |
| 15 | DONE | U, "The stops of `researcher`", "A gap in the venue level" |
| 16 | DONE | U, "The pivot"; `agents/level_judge_agent.md`, "The three kinds of run"; the `Approved` form in `references/targets.md`; S "pivot" item 6 |
| 17 | DONE | U, "The stops of `researcher`", "The searches did not run" |
| 18 | DONE | U, "The stops of `researcher`", "A number that does not reproduce" |
| 19 | DONE | U, "From the results to the draft"; S "research" items 2 and 18, "full" items 5 and 6 |
| 20 | DONE | U, "The checkpoints"; `agents/pipeline_orchestrator_agent.md`, "Writing the run's state" |
| 21 | DONE | U, "The checkpoints" |
| 22 | DONE | U, "The checkpoints" |
| 23 | DONE | U, "The checkpoints" and the tables |
| 24 | DONE | U, "The checkpoints"; `references/checkpoints.md`, "The files of the added revision runs"; S Steps 5 and Rules |
| 25 | DONE | U, "The checkpoints" |
| 26 | DONE | U, "The answers to the paper's skills", "The stops of `paper`", "The stops of `paper-review-panel`" |
| 27 | DONE | The same tables; U, "The stops of `researcher`" for the routine confirmations |
| 28 | DONE | U, "What no unattended run does" |
| 29 | DONE | S Stops, "A fact only the user has"; U, "A stop that waits" |
| 30 | DONE | U, "A stop that waits"; the key `waiting` in `agents/state_tracker_agent.md` |
| 31 | DONE | U, "The list of choices" |
| 32 | DONE | U, "The end of the run" and "A stop that waits" |
| 33 | DONE | `references/checkpoints.md`, "Each claim beside its target"; the three templates of `agents/pipeline_orchestrator_agent.md`; S "integrity" item 2 |
| 34 | DONE | `references/checkpoints.md`, "Each claim beside its target" and "The files of the added revision runs"; S "manuscript" item 9; S "manuscript" item 12, Steps 5, Rules |
| 35 | DONE | `references/checkpoints.md`, "The way back to `research`"; the key `way_back` in `agents/state_tracker_agent.md`; S "targets" item 4 and "research adopt" item 4; `references/targets.md`, "Work to do on a finished project" |
| 36 | DONE | S "revision" items 2 and 3, S Stops, "The split of the comments", and item 9, which runs "manuscript" item 9 with its checkpoint |
| 37 | DONE | S Stops, introduction and three rows |
| 38 | DONE | U, the three tables |
| 39 | DONE | S introduction, Stops, "A skill not installed", Quick start, "What it reads" 7, 23 and 28, Steps 5, "idea", "full", Anti-patterns, Rules |
| 40 | DONE | The eleven pages named, each changed, and `references/research_brief.md` (round 1) |
| 41 | DONE | S frontmatter |
| 42 | DONE | `docs/glossary.md`, "Ordo's own terms" |
| 43 | DONE | `docs/figures/gen_figures.py`, the four figures, `README.md` |
| 44 | DONE | `docs/adr/0066-*.md`, the Status lines of 0053, 0054, 0055 and 0065; 0052's line already named 0066 |

### The checks

Run from the worktree's root.

1. Characters, over the changed and new files, the three files of the ledger included: printed `nothing`, exit 0.
2. `ok: the plan-terms block equals the template`, exit 0.
3. `gen_figures.py`: exit 0. `git status --short docs/figures`:

```
 M docs/figures/academic/researcher/lifecycle.svg
 M docs/figures/academic/researcher/manuscript.svg
 M docs/figures/academic/researcher/research.svg
 M docs/figures/academic/researcher/revision.svg
 M docs/figures/gen_figures.py
```

4. `1010 4.0.0`.
5. 34 lines, each read and true with three settings. The "Wait for user confirmation" rows of `pipeline_state_machine.md` are true by the sentence above their table. The line of `docs/glossary.md` on open items is of the plan skills. The lines, cut at 150 characters:

```
skills/academic/researcher/SKILL.md:285:   - A job whose log in `logs/` does not show its end has not ended: name it with its id at the stop "The jobs
skills/academic/researcher/SKILL.md:401:   - Under the manual setting a failed early test is the stop "A claim below its target", and the other method
skills/academic/researcher/SKILL.md:417:    - Once the job ids are written, stop at "The jobs submitted", and under the manual and the automatic setti
skills/academic/researcher/SKILL.md:650:   - Under the manual and the automatic setting, stop for the user's choice.
skills/academic/researcher/SKILL.md:919:   - It arises under the manual setting when the user, at the stop "A claim below its target", stops trying me
skills/academic/researcher/SKILL.md:920:   - It arises at once under the manual setting when a result does not beat the baseline and weakens no claim.
skills/academic/researcher/SKILL.md:956:The checkpoints wait for the user, and so does every other row but the fourteen refusals at the end, which nam
skills/academic/researcher/SKILL.md:1013:| A comment the results do not answer yet | In `revision`, a diagnosis of a results comment names the dataset
skills/academic/researcher/SKILL.md:1037:| Moving past a MANDATORY checkpoint with no answer | The user loses the decision the checkpoint exists for |
skills/academic/researcher/SKILL.md:1051:| Polling the scheduler by default | The session is held open for hours, and its state is lost if it dies | W
skills/academic/researcher/SKILL.md:1067:| `full` going on to `manuscript` on a partial result | The paper then reports work that is not done | Name t
skills/academic/researcher/SKILL.md:1082:- A stop of `research` that waits for the user is written into `### The stage and campaign that stand` before
skills/academic/researcher/references/pipeline_state_machine.md:138:The writing, the review, the revision and the re-review are runs of other skills,
skills/academic/researcher/references/pipeline_state_machine.md:146:| Stage 2 | **checkpoint** | Stage 2 completed, Paper Draft produced | Wait for us
skills/academic/researcher/references/pipeline_state_machine.md:148:| Stage 2.5 | **checkpoint** | PASS | Wait for user confirmation |
skills/academic/researcher/references/pipeline_state_machine.md:151:| Stage 3 | **checkpoint** | Decision produced | Wait for user confirmation |
skills/academic/researcher/references/pipeline_state_machine.md:154:| Stage 4 | **checkpoint** | Stage 4 completed | Wait for user confirmation |
skills/academic/researcher/references/pipeline_state_machine.md:157:| Stage 3' (completeness check) | **checkpoint** | Check completed | Wait for user
skills/academic/researcher/references/pipeline_state_machine.md:158:| Stage 3' | **checkpoint** | Decision produced | Wait for user confirmation |
skills/academic/researcher/references/pipeline_state_machine.md:162:| Stage 4' | **checkpoint** | Stage 4' completed | Wait for user confirmation |
skills/academic/researcher/references/pipeline_state_machine.md:164:| Stage 4.5 | **checkpoint** | PASS (zero issues) | Wait for user confirmation |
skills/academic/researcher/references/pipeline_state_machine.md:238:This stop waits for the user under every setting.
skills/academic/researcher/references/targets.md:27:- A target that waits for the user at the approval of an unattended run has `Proposed <YYYY-MM-DD>
skills/academic/researcher/references/targets.md:123:  - The run does what the automatic setting does, and takes the choice of a pivot as `references/
skills/academic/researcher/references/project_layout.md:51:    - `### The stage and campaign that stand`: the stage that stands, the campaign that sta
skills/academic/researcher/references/slurm.md:29:- Under the manual and the automatic setting it also stops after 36 polls, and says that it stopped
skills/academic/researcher/references/integrity_check.md:38:   - Choice (b), manual handling, waits for the user's own edit of the manuscript, and the
skills/academic/researcher/references/unattended.md:7:- The unattended setting does what the automatic setting does wherever this page states nothing
skills/academic/researcher/references/unattended.md:318:| A claim below its target | It tries to win the claim back as the automatic setting does, bef
skills/academic/researcher/references/checkpoints.md:8:- A MANDATORY checkpoint is never skipped and waits for the user's explicit answer, even when t
skills/academic/researcher/agents/pipeline_orchestrator_agent.md:110:4. Wait for user response, or pass the checkpoint where the unattended setting al
docs/glossary.md:62:- **kind, of an open item**: one of the six numbered cases that `plan-orchestration`'s `references/self-rule.md` lists under "The
docs/glossary.md:202:- **setting, of `researcher`**: manual, automatic or unattended, asked at Frame, recorded in the README's `## Constraints and lim
docs/figures/gen_figures.py:1388:        "manual setting such a result that weakens no claim. The arrow text alone is a comment "
```

6. First cells, compared by an inline command that prints whether the lists are equal in order, and whether a cell is empty:

```
researcher: 70 rows in SKILL.md; page 56 stops and 14 refusals; equal in order: True; empty cells: 0
paper: 28 rows in SKILL.md; page 23 stops and 5 refusals; equal in order: True; empty cells: 0
paper-review-panel: 11 rows in SKILL.md; page 8 stops and 3 refusals; equal in order: True; empty cells: 0
```

7. Printed `nothing`.
8. Read against their places. The 177 section names that follow a page's path in the pages of `researcher` were also checked by an inline command for a heading of that name. One has none: "Communication format when recommending" of `agents/pipeline_orchestrator_agent.md`, a bold label that the unchanged text already named.
9. Read. The places that depart from the rules on length, with the reason:
   - The introduction of `SKILL.md` and its Steps introduction gained sentences in paragraphs that were long before.
   - Cells of the Stops table and of the three tables of `unattended.md` hold more than one sentence where a stop has more than one condition.
   - Steps 5's caps bullet for `revision` stays one sentence, since it is one list of caps.
   - The bullets of "The checkpoints" in `unattended.md` carry a bold label, since each answers one named checkpoint or decision.

The four figures were rendered with `qlmanage` and viewed whole. No text overlaps or is cut.

## The terms

Each use in the diff was read against its entry.

- Added: **approval, of an unattended run**; **list of choices, of `researcher`**, told apart from **choices file**.
- Changed: **setting, of `researcher`** (named "of `research`" before; `grep -rn "setting, of" docs skills README.md` finds it in the glossary alone), **pivot**, **level judge**, **early check**, **split, of the comments**, **target, of a claim**.
- Used in new places with no change of meaning: **opening, of the test data**, **venue level**, **early test**, **campaign**, **results comment**, **text comment**, **completion criterion**, **panel review**.
- "permission to pivot" is used in place of "authority", which the plan terms define otherwise.

"Stated in" of the added and changed entries, by `grep -c`:

- approval: `references/unattended.md`, "The one approval": 2, its heading and the mention in "Where the setting holds"
- approval: `references/unattended.md`, "The record of the approval": 1
- approval: `SKILL.md`, "The approval of an unattended run": 1
- list of choices: `references/unattended.md`, "The list of choices": 1
- setting: `references/unattended.md`, "Where the setting holds": 1
- early check, level judge: `agents/level_judge_agent.md`, "The three kinds of run": 1
- pivot, level judge, early check: `references/unattended.md`, "The pivot": 1
- split: `SKILL.md`, "Confirming the split is no word": 1
- target: `references/targets.md`, "The target of a claim": 1

## The rules of the old text that were moved or replaced

| Old rule | New place, or the requirement that replaces it |
|---|---|
| "in either setting" at the stops of a dataset cause, a supporting claim, a third implementation cause, a gap, an early check and test data | "whatever the setting", in the same items; U gives the answer of each stop |
| "pivot" item 6 stops in either setting | Manual and automatic: the first bullet of the item. Unattended: requirement 16 |
| `slurm.md`: polls only on request, at most 36 times | Kept for manual and automatic. Unattended: requirement 9 |
| "research" item 7: the session tells the user and the piece waits | The stop "A builder's report still unfinished", whose row says it waits. Unattended: requirement 12 |
| "The two kinds of run" of the level judge | "The three kinds of run", the two kept word for word |
| "The user's choice" of the pivot page | "The choice", which holds the user's answer or the run's choice |
| `checkpoints.md`: a MANDATORY checkpoint waits | Kept, with the exception requirement 20 gives |
| "no further revision run" of the revision loop | Kept, with the added revision runs of Steps 5 named: requirements 24, 34 and 35 |
| "The last three keep a run folder" in the description | Removed for room. "What it reads" 15 and Steps 3 hold it |

## The files, with line counts

```
     173 README.md
      37 docs/adr/0053-researcher-s-research-mode-is-directed-by-the-session-through-six-stages-that-can-loop-with-a-brief-and-a-reviewer-for-each-builder-and-the-project-s-readme-as-its-entry-file.md
      23 docs/adr/0054-researcher-s-idea-mode-forms-the-research-question-in-rounds-with-a-novelty-check-between-them-and-full-starts-with-it.md
      31 docs/adr/0055-researcher-s-revision-mode-runs-each-comment-that-needs-new-results-as-a-campaign-of-the-research-stages-then-paper-s-revision.md
      46 docs/adr/0065-researcher-holds-each-claim-to-a-target-the-user-approved-wins-a-weakened-claim-back-and-pivots-from-a-false-one.md
      32 docs/adr/0066-researcher-s-unattended-setting-runs-from-the-approved-claims-to-a-draft-and-stops-where-the-level-or-the-integrity-is-at-risk.md
     143 docs/figures/academic/researcher/lifecycle.svg
     200 docs/figures/academic/researcher/manuscript.svg
     273 docs/figures/academic/researcher/research.svg
     325 docs/figures/academic/researcher/revision.svg
    2725 docs/figures/gen_figures.py
     214 docs/glossary.md
    1118 skills/academic/researcher/SKILL.md
      70 skills/academic/researcher/agents/level_judge_agent.md
     438 skills/academic/researcher/agents/pipeline_orchestrator_agent.md
     466 skills/academic/researcher/agents/state_tracker_agent.md
      88 skills/academic/researcher/references/checkpoints.md
      51 skills/academic/researcher/references/integrity_check.md
     275 skills/academic/researcher/references/pipeline_state_machine.md
      75 skills/academic/researcher/references/pivot_page.md
     176 skills/academic/researcher/references/project_layout.md
      66 skills/academic/researcher/references/research_brief.md
      74 skills/academic/researcher/references/research_stages.md
      44 skills/academic/researcher/references/slurm.md
     281 skills/academic/researcher/references/targets.md
     376 skills/academic/researcher/references/unattended.md
    7820 total
```

No file outside the brief's list of paths and `references/research_brief.md` was changed.

## The judgment calls the brief left open

1. `unattended.md` has a sentence in the Steps introduction of `SKILL.md` that puts every stop and every user's answer of an item under it. Items get a pointer only where their own words named a setting, a poll or a wait.
2. The added revision runs have a file each: `left-items-comments.md`, `target-wording-comments.md`, `new-results-comments.md`.
3. After a completeness check, the run for the items left is followed by one more completeness check, since that check found them.
4. A regression after a Minor or a Major decision is one Stage 4' run with the decision's items in it, so that no second run is needed. The orchestrator accepted this in round 1.
5. A wording found after Stage 4.5 with no correction round left is the stop "The third correction round failed".
6. In a campaign of `revision` the one change of dataset is counted for each comment, since a campaign answers a comment.
7. The approval also asks whether a draft may replace a `main.tex` that stands, since requirement 26 leaves such a file alone otherwise.
8. A return to the unattended setting after another setting asks a new approval, and carries the compute used and the pivots made.
9. Two forms were added for lines a target can hold in an unattended run: `Proposed <date>` before the approval, and the `Changed` line of a dataset the run changed.
10. "A fact only the user has" also covers a signature, a payment and an account.
11. The small local tests count in the compute used.
12. The level judge calls a target below the original when it asks for less in the lead or guarantee, the scope or the confirming evidence.
13. `docs/adr/0052-*.md` is unchanged, since its Status line already names what 0066 replaces.
14. A comment of the session stays in the shared comments file, in the section `## Comments of the session`. `paper`'s "response-letter" item 1 writes "for each referee point", its check reads "every referee point", and both are given the comments file, so a section that says no referee made it gets no entry with `paper` unchanged.
15. The way back by `research adopt` is given for every project whose README names no stage of `research`, a README of another layout included, since `research` refuses both.
16. After an approval is used up, the question on the setting is asked once: a "no" writes the other setting into the README.
17. In an unattended `manuscript` on results with no draft, "targets" item 4 sets the targets alone, as in `revision`. A claim whose results miss its target is answered at the approval, before a draft is written.
18. A new approval after a used-up one also carries the compute used and the pivots made.
19. The files `minor-revision-comments.md` and `re-revision-comments.md` keep their content under every setting. They belong to no added run, and the brief leaves manual and automatic unchanged there.
20. ADR 0066 says "permission to pivot" where it said "authority", and names a Reject and a Critical issue left among its stops (decision 4 of the brief).

## The changes a user sees

| Before | After |
|---|---|
| Frame offers manual or automatic | Frame offers manual, automatic or unattended |
| No run goes on alone | Under unattended, one approval, then the run goes on to the results or to a finished draft |
| No record of what a run decides | `notes/choices-<date>.md`, and `### The unattended run` in the README |
| A checkpoint of `manuscript` and `revision` shows no target | Under every setting it shows each claim beside its target, or says that none is recorded |
| A claim worded below or above its target stays so | Under every setting it is brought to the target in the next revision run, or in one added run |
| A correction or comment that asks for less has no way back | Under every setting the checkpoint offers `research`, a change of the target, or a reasoned disagreement |
| The split shows results and text comments | It also shows each claim beside its target and marks a text comment that asks for less |
| Jobs are polled on request, 36 times at most | The same under manual and automatic; under unattended until they end |
| The level judge judges a paper twice in kind | It also judges a pivot's alternatives in an unattended run |

| A claim that would drop below its target in a project with no README has no way back | The checkpoint gives `/researcher research adopt <project folder>`, and the adopted project takes up the claim with its target |
| A brief holds no time for a run | Under every setting it holds "Time of a run", which only an unattended run off a cluster enforces |
| No rule on a wording comment beside referee comments | Under every setting it stands in a section of its own, with no entry in the response letter |
| An approval has no end | It is used up at its end, and a later call asks for a new approval or another setting |

## What was wrong or impossible in the brief

Nothing had to be handed back.

## Round 1

The items of `agents/briefs/2-round-1.md`. `C` is `references/checkpoints.md`, `T` is `references/targets.md`.

1. Done. C, "The way back to `research`", "More evidence"; the key `way_back` in `agents/state_tracker_agent.md`, "The keys of the setting and the targets"; S "What it reads" 27, "research adopt" item 4 and "targets" item 4. U names the way back by its section only, and stays true.
2. Done. `references/research_brief.md`, "The form", the line "Time of a run" and two bullets below the form; U, "The jobs".
3. Done. S, Rules, the bullet on the agents that a run of `research` starts.
4. Done. S, Stops, "A skill not installed".
5. Done. U, "The stops of `researcher`", "The checkpoint after Stage 4.5".
6. Done. S, Stops, "The split of the comments".
7. No change, as the item says.
8. Done. T, "Work to do on a finished project".
9. Done. C, "Each claim beside its target", with the form of the section; S "manuscript" item 9, which now compares every referee comment.
10. Done. C, "The files of the added revision runs", stated once; U, "The checkpoints", "An incomplete revision", names it.
11. Done. U, "From the results to the draft", "The end of the run", "Where the setting holds" and the `Ended` line of "The record of the approval"; S "research" item 2, "full" item 6 and Stops, "The approval of an unattended run".
12. Done. S Steps 3; U, "Where the setting holds".
13. Done. S "research" item 2.
14. Done. U, "The one approval"; S Steps 5, "What it reads" 27, "targets" introduction and item 4, and Stops, "A project without targets".

The diff was read again over the paths these items touch. Changed with them: the glossary's entry **approval, of an unattended run**, and ADR 0066, which both say that an approval is used up at its end. The labels and notes of the four figures stay true and are unchanged by this round.
