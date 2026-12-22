# The unattended setting

Under the unattended setting, `researcher` takes a project from the claims the user approved once to its results or to a finished draft. This page holds the setting's rules: the approval, what the run does at each stop, what it never does, the list of choices and the end. The session reads it when the user names the setting, and at each stop of a run under it. "item" with a number is an item of the subsection "research" of `SKILL.md` unless another subsection is named, and a stop, a step or Rules named in quotes is that of `SKILL.md` unless another skill is named.

## Where the setting holds

- The unattended setting does what the automatic setting does wherever this page states nothing else.
- The user names it at Frame, or in words at any time in any mode. No command option sets it.
- It takes effect once the user has given the approval of "The one approval".
- It binds `research`, `research adopt`, `full`, `manuscript`, `integrity` and `revision` on a project while two conditions hold:
  - The README names unattended as the setting that stands.
  - The README's approval is neither ended nor replaced by a new one.
- For a run on a project with no README, the `setting` and the `unattended_approval` of its `state.json` are read in the README's place.
- It binds `idea` only when a pivot calls it, and it never binds `novelty` or `readme` called by the user.
- Each stop raised before the approval waits, so a new project, an adopted project and a project with no targets wait as under the other settings until then.
- The user's word for another setting takes effect at the next stop. That setting is then written as the one that stands, and the approval gets its `Ended` line ("The record of the approval").
- An approval whose end is reached is used up, and gets its `Ended` line too ("The end of the run").
- A later call that this setting could bind, on a project whose README still names unattended while its approval is used up, asks before any stage or campaign runs whether the run is to be unattended. A yes asks a new approval, and a no asks which other setting holds.
- That question belongs to the stop "The run's configuration" in a mode that has it, and to "The approval of an unattended run" in the others.
- A later return to the unattended setting asks a new approval too.
- A new approval takes the place of the old one and starts its own list of choices. The compute used and the pivots made are carried over.

## The one approval

The stop "The approval of an unattended run" is the last wait before the run goes on alone.

When it comes:

- In a new project it comes at Frame, after the targets, the venue level and the early check, and before the dataset.
- In a project whose targets are asked by "targets" item 4, it comes once that item has set them, with the venue level and the early check where that item runs them.
- In a call of `manuscript`, `integrity` or `revision` on a project with no such approval, it is part of the stop "The run's configuration".
  - When a claim has no target, "targets" item 4 runs before it in a call of `revision`, and in a call of `manuscript` on a project folder with results and no draft.
- After the user names the setting in words later on, it comes at once.

What it shows:

- Each claim with its target. At Frame the README holds each proposed target with `Proposed` in place of `Approved` until this stop is answered, and the proposal is no message of its own.
- Each paper with its venue and its venue level.
- The result of each early check. A line not met is shown here in place of the stop "A line of the early check not met", with what that stop shows and the answers it takes.
- The four limits, with the most compute the run may use.
- The two counts of methods.
- The permission to pivot, yes or no, with the most pivots it covers, two unless the user changes the number. It says that a pivot leaves the old question and drops each claim that depends on it.
- Where the run ends: at the results, or at a finished draft.
- For a draft, the papers in their order, with the `--manuscript` name of each further one.
- For a draft, each fact of the list below that no file holds.
- What the setting does, that it can use the whole of each limit and still give a result or a draft the user rejects, and that it submits nothing.

The facts, each settled by an answer, "none" included:

- The authors, with their affiliations, their contributions and the corresponding author.
- The funding, with the grant numbers.
- The conflicts of interest.
- The ethics approvals and the data permissions.
- The authors' earlier papers whose passages the paper may repeat.
- The claims the paper must not make.
- The user's own use of AI tools.
- Any wish on the paper's form, such as its length, its output format or samples of the user's style.
- Whether the draft may replace a `main.tex` that already stands in a paper's folder.

How it is asked and answered:

- For a draft, the folders of `paper` and `paper-review-panel` are checked before the stop ("What it reads" 5 to 7), so that a missing one ends the run before the experiments.
- At "The run's configuration" it shows only the parts the mode uses: the claims, the venue, the facts and the end, and for `revision` also the limits and the two counts.
- A manuscript that exists and has no recorded target has each main claim, as the manuscript states it at the start, shown as its target for that run.
- Before a draft is written from results that stand, a claim whose results do not reach its target is named as such. The user answers it by more evidence or by a change of the target, as `references/checkpoints.md`, "The way back to `research`", gives them.
- A line of the early check not met needs the user's own answer, and the run does not go on alone without it.
- A claim, a target or a venue the user changes here goes through "targets" items 1 to 3 again for what changed, and the stop then shows the changed parts once more.
- An answer that leaves a part open is asked for that part again.
- A later mode that needs a part the approval does not hold raises the stop for that part alone.

## The record of the approval

The approval stands in the README's `## Constraints and limits`, under this heading:

```markdown
### The unattended run

- Approved <YYYY-MM-DD>: "<the user's words>". Choices: [the list of choices](notes/choices-<YYYY-MM-DD>.md).
- Claims: <each id, approved with its target as `## Research questions and claims` holds it>.
- Papers: <each paper in its order, with its venue, and the `--manuscript` name of each further one>.
- Early check: <each report, with each line not met and the user's answer>.
- Compute: at most <the amount>. Used: <the amount so far, with the last job counted>.
- Limits and counts: <the other three limits and the two counts of methods, as approved>.
- Permission to pivot: <no, or at most <n>>. Pivots made: <n>, <each pivot page>.
- Ends at: <the results, or a finished draft>.
- Facts: <each fact with the user's answer>.
- Ended <YYYY-MM-DD>: <the end it reached, or the setting the user named in its place>.
```

- The `Ended` line is written only once the approval has ended.
- A run of `manuscript`, `integrity` or `revision` writes the setting, the approval and the path of the list of choices into its `state.json` (`agents/state_tracker_agent.md`, "The keys of the setting and the targets").
- When the approval is given in such a run and the project has a README, the README gets the section and the setting too.
- When the project gets its README later, "research adopt" item 4 writes the section and the setting from that `state.json`. The approval and its list of choices stay the same, and the stop "The approval of an unattended run" asks only for the parts that `research` needs and the approval lacks.
- The approved targets of a manuscript with no recorded target, and those of a project with no README, stand in `state.json` alone.

## The dataset

- The run picks the dataset it would recommend, among those that fit every limit and that it can obtain with no signature, no payment and no account of the user.
- It fills "Confirmed on" and the data of the early test in each target, which completes the target and is no change of it.
- The run changes the dataset once for each claim, for a dataset cause (item 15) or for a claim whose test data is spent ("The test data").
- In a campaign of `revision` that count is once for each comment.
- The changed "Confirmed on" is written as the `Changed` line `references/targets.md`, "The target of a claim", gives for the run.
- The claim, its needs and its breadth of evidence stay at least what they were.
- A second change for the same claim waits.
- With no dataset the run may pick, the stop "The dataset" waits and names each candidate with the act or the fact it needs.

## The jobs

- The run polls its own jobs at the interval of `references/slurm.md`, "Submitting", until each has ended. The number of polls has no limit, since each running job has a time limit.
- Off a cluster, the session ends a run that passes the time its brief gives in the line "Time of a run" (`references/research_brief.md`, "The form").
- A job that has not started three days after its submission, or whose dependency failed, is the stop "A job that fails". The other jobs are left running and named in the README.
- A fault in the code goes through items 6 to 8, at most twice for one job.
- A failure of the machine or of a time limit is submitted again once, with the time its log supports.
- After these the stop "A job that fails" waits.

## The limits

- Before each submission the run adds what the job asks for to what it has used and to what its unfinished jobs asked for. The small local tests count too.
- It submits nothing that would pass a limit, and raises the stop "A limit reached".
- It writes the compute used into `### The unattended run` when a job has ended.

## The pieces

- A piece that does not pass its third review, or whose builder's second report is still unfinished, gets one new brief that builds it another way, with its own reviews by item 8.
- A second failure of that piece waits.

## The test data

- Test data already opened for a claim is opened again only on the user's own word.
- The run takes data not yet opened when it can serve the claim. That is the one change of its dataset ("The dataset").
- Otherwise it goes on with all work that needs no such opening, and the stop "The test data opened again" waits when nothing else is left.

## The pivot

With the permission to pivot, the run takes the choice of "pivot" item 6 itself, in this order:

1. Start the level judge for the third kind of run of `agents/level_judge_agent.md`, "The three kinds of run", once for the alternatives that are left.
   - Give it the original claim with its target, the venue level with its sources, the novelty pages, and the alternatives with their small tests as the pivot page holds them.
   - Leave out each `Level` line and any recommendation.
   - Save its report as "targets" item 3 gives it, linked from the pivot page.
   - Done when the report stands.
2. Take the strongest alternative that the judge finds at or above the original target, with neither line of the early check not met.
   - With no such alternative, make the new draw of "pivot" item 6 once for each pivot, with items 3 to 5 of "pivot" for the new alternatives, and then item 1 here for them.
   - With none after that draw, the stop "The choice of a pivot" waits.
   - Done when an alternative is taken, or the stop is raised.
3. Write the choice onto the pivot page and into the list of choices, and carry it out by "pivot" item 7.
   - Take the proposed target as the page holds it, with the approval line `references/targets.md`, "The target of a claim", gives for the permission to pivot.
   - The judge's report is the early check of the new claim.
   - `idea` writes the question and the claim, each choice settled by the page or by the run's own recommendation.
   - Frame runs for what the claim still lacks.
   - No stop of `idea` or of Frame waits, except for a limit or a fact.
   - Done when the README names the stage that "pivot" item 7 gives.

- Without the permission, or once the approved number of pivots is made, the run draws, checks and tests the alternatives, and the stop "The choice of a pivot" waits.

## From the results to the draft

Item 18 and "full" item 5 go on by these rules:

- A run of `manuscript` or `revision` that was paused for work in `research` goes on first, from its stage, once that work is done.
- A run whose approval ends at the results ends there, a run of `full` included.
- A run whose approval ends at a draft goes on by "full" items 5 and 6, whether it was called as `full` or as `research`.
- It does so in the approved order, for each paper of the approval whose `manuscript` run has not ended.
- A partial or unfinished result goes back once to the stage that finishes it, and waits when it is still partial.
- A claim below its target waits.
- `## Next` records the papers in their order with the mode and the paper that stand, in the form `full` uses, so that a new session goes on in the draft.
- A proposal for a stronger claim is never taken by the run. It goes into the list of choices and the last message, and the target stays.

## The checkpoints

These rules answer the checkpoints and decisions of `manuscript`, `integrity` and `revision`:

- **A checkpoint that passed.** The run goes on without waiting, at a MANDATORY one too. The checkpoint is still made: its content is shown, `state.json` names the setting as what passed it, and the list of choices gets its line.
- **A checkpoint that waits.** The checkpoint waits when its self-check finds the output worse than that of the stage before (`references/checkpoints.md`). The checkpoint after Stage 4' also waits when a Critical or a P0 issue is left.
- **The count of "continue".** A pass by the setting is no "continue" of the user and turns no checkpoint SLIM.
- **A claim below its target.** A correction, a review item or a comment that asks for less than a target waits at the checkpoint that shows it ("The way back to `research`" of `references/checkpoints.md`). Nothing below a target goes to `/paper revision` without the user's word.
- **A decision.** Accept, Minor and Major go on as the decision says. Reject waits.
- **A failed check.** A FAIL runs its correction round without waiting, except where its row in "The stops of `researcher`" waits. The stop "The third correction round failed" waits.
- **A block.** The failure-mode block, the compliance block and a BLOCKED ethics verdict wait, always.
- **A CONDITIONAL ethics verdict.** It goes on when no fix needs a fact of the user, and waits otherwise.
- **Coaching.** The coaching of the review, of the re-review and of comments in hand is skipped with "just fix it".
- **An incomplete revision.** The items left are revised once more, once in a run of the mode, from `left-items-comments.md` in the run folder.
  - `references/checkpoints.md`, "The files of the added revision runs", gives what that file holds.
  - When the completeness check found the items, it is made once more after that run.
  - Items still left are named, and the run goes on.
  - It waits when an item left needs a fact of the user or leaves a Critical or a P0 issue standing.
- **A regression.** It goes to Stage 4' when Stage 4' has not run, for the regressed dimensions. After a Minor or a Major decision, that same run also takes the items of the decision. It waits when Stage 4' has run.
- **The early-stopping suggestion.** With no regression it is taken after an Accept or a Minor decision: no Stage 4' runs, and a Minor decision still gets its one run for the minor items. After a Major decision Stage 4' runs first.
- **The split of the comments.** It goes on as the coach's types give it. It waits when a comment needs test data already opened, or asks for less than a target.
- **A comment the results do not answer yet.** The next proposal of the diagnosis starts as a new campaign at "revision" item 3, which counts as a method of that comment. It waits when a count of methods is reached, or when the only proposal is another research question.

## The answers to the paper's skills

The session answers the stops of `paper` and `paper-review-panel` in the user's place, by the tables below and these rules:

- An answer comes from the approval, the project's files or the venue's own pages, and each one goes into the list of choices.
- A fact that none of them holds waits. At the intake it waits before anything is written.
- A fact that is first needed later is left as the `[GAP: ...]` the draft marks, and the run waits at the next checkpoint.
- A row of a configuration that the approval does not settle takes the default `paper` gives it, except the rows and the question `references/integrity_check.md` 6 answers, and the row Internal only stays "no".
- A target journal is never lowered, an unresolved Critical issue is never accepted as a limitation, and an override is never given.
- A file that the run did not write is not replaced unless the approval says so, and the last message names it.

## What no unattended run does

Whatever a stop recommends, the run does none of these, and waits where one of them is the only way on:

- lower a claim, a target, a lead or a venue level;
- name another venue;
- open test data again;
- override a block;
- pass a limit;
- submit a paper, a dataset or a form, or send anything to a person;
- make up a fact;
- delete a file it did not make.

## A stop that waits

- A stop that waits is written into the README's `### The stage and campaign that stand`, or into `state.json` in a run with a run folder, with everything the user needs to answer it.
- Its message names the list of choices by its path.
- The stop "A fact only the user has" names the fact and what waits on it. The run first does all work that does not need the fact.
- After the user's answer the run goes on under the setting.
- Each repeat this page allows with a count is a choice of the list, so that a new session reads there whether the count is reached.

## The list of choices

- The list is `notes/choices-<YYYY-MM-DD>.md` in the project folder, with `-2`, `-3` and so on when that file exists.
- It is made when the approval is given, and the README or `state.json` names it.
- One list serves one approval, across sessions and modes.
- Each choice is written when it is made, before what follows from it.
- It holds each choice made in the user's place: each stop passed, the dataset, each method, each pivot, each opening of test data, and each answer given to the paper's skills.
- A checkpoint passed with nothing to choose is one line.
- A correction of a choice is a new choice that names the earlier one.

The form, with a project, its choices, files and numbers made up for this example:

```markdown
# Choices of the unattended run approved 2031-03-05

Project: a tagger trained on noisy labels. Approval: README.md, "The unattended run".

## 1. The dataset, 2031-03-05

- Stop or item: "The dataset", item 5.
- Options: dataset A (12,000 sentences, open licence); dataset B (40,000 sentences, open licence); dataset C (needs a signed agreement).
- Taken: datasets A and B.
- Reason: both fit every limit, and the venue's papers report on two datasets or more, README.md, "Papers".
- What follows: "Confirmed on" of C1 names the test data of A and B.

## 2. A job submitted again, 2031-03-09

- Stop or item: "A job that fails", item 10, job 48213.
- Options: the job again with more time; a brief for a fault in the code.
- Taken: the job again with 6 hours in place of 4, its one repeat.
- Reason: the log ends at the time limit with the loss still falling, logs/weighted-48213.err.
- What follows: the compute used rises by at most 24 GPU hours.

## 3. The checkpoint after Stage 2.5, 2031-04-20: passed with PASS, nothing to choose.
```

## The end of the run

- The last message names the results or the draft by their paths, and the list of choices by its path.
- It shows the choices a user would most want to check: the dataset, each pivot, each method taken to the final comparison, each limit used, and each item left as a limitation.
- It shows each proposal for a stronger claim, and each file that was not replaced.
- It says that nothing was submitted.
- The end is written as the `Ended` line of the approval, which is then used up.
- An approval reaches its end with the results, or with the finished draft of the last of its papers.
- An approval given in a run of `manuscript`, `integrity` or `revision`, on a project that had none standing, reaches its end with that run.

## The stops of `researcher`

A cell that names a section in quotes stands for the rules of that section of this page. "Always" and "never" hold once the approval stands, since each stop before it waits.

| Stop | What the run does | When it waits |
|---|---|---|
| The entry point | It shows the line the request matches, since the mode is the user's choice | Always |
| A README in the old layout | It gives the line of `readme`, whose drafts the user approves | Always |
| An unfinished run | It continues that run from the stage its state names, with the same list of choices | When that run waited for an answer of the user, by raising that stop again |
| The record of the experiments | It uses the record that `research` wrote, and otherwise builds one from the project's result files, or writes that there are none for a manuscript that reports no experiments | When the manuscript reports experiments and no result file of them is found |
| The run's configuration | It confirms the recommended configuration and answers the compliance questions from the approval, with the AI tools of the run itself added | When no approval stands, a used-up one included, whose first question is whether the run is to be unattended, and for each part the mode needs that the approval lacks |
| The checkpoint after Stage 2 | It goes on to Stage 2.5 | As "The checkpoints" gives, and when the draft marks a gap that only a fact of the user fills |
| The checkpoint after Stage 2.5 | It goes on to Stage 3, or to Stage 4 with a comments file | As "The checkpoints" gives |
| The review decision | It follows Accept, Minor and Major | At Reject, and at an item that asks for less than a target |
| The parsed comments | It confirms the list as parsed | When a comment asks for less than a target |
| The strategic coaching | It answers "just fix it" | Never |
| An incomplete revision | It has the items left revised once more in a run, and then goes on with them named | When an item left needs a fact of the user or leaves a Critical or a P0 issue standing |
| The checkpoint after Stage 4 | It goes on to the next stage | As "The checkpoints" gives, and when the draft marks a gap that only a fact of the user fills |
| A regression after the re-review | It goes to Stage 4' for the regressed dimensions, as "The checkpoints" gives | When Stage 4' has run |
| The early-stopping suggestion | It takes the suggestion after an Accept or a Minor decision, and runs Stage 4' first after a Major one | Never |
| The re-review decision | It follows Accept, Minor and Major | At Reject, and at an item that asks for less than a target |
| The checkpoint after the completeness check | It goes on to Stage 4.5 | As "The checkpoints" gives, and when the draft marks a gap that only a fact of the user fills |
| The checkpoint after Stage 4' | It goes on to Stage 4.5 | When a Critical or a P0 issue is left, and as "The checkpoints" gives |
| The checkpoint after Stage 4.5 | It runs the correction round `references/checkpoints.md`, "Each claim beside its target", gives for a wording found here, and then ends the run or starts the next paper of the approval | As "The checkpoints" gives, and when the draft still marks a gap that only a fact of the user fills |
| A FAIL of an integrity check | It runs the correction round | When a correction asks for less than a target, or needs a fact only the user has |
| The third correction round failed | It raises the stop with the items still failing | Always |
| The failure-mode block | It raises the stop with each mode flagged | Always |
| The compliance block | It raises the stop, and gives no override | Always |
| A BLOCKED ethics verdict | It raises the stop with the resolution path | Always |
| A CONDITIONAL ethics verdict | It sends each fix to the correction round | When a fix needs a fact of the user |
| The searches did not run | It makes the searches again once, after ten minutes | When they did not run the second time |
| No claim to check | It drops the alternative of a pivot that states no claim | When the user's own call of `novelty` raises it |
| The sketch | It takes the pivot page in place of a sketch, so the stop does not arise | When the user's own call raises it, before any approval |
| The project folder | It cannot meet this stop, since the approval stands in a project folder | When the user's own call raises it, before any approval |
| A reopening | It takes the pivot page as the reopening evidence, so the stop does not arise | When the user's own call of `idea` raises it |
| A round of the interview | It settles each choice by the pivot page, or by its own recommendation where the page leaves one open | When the user's own call of `idea` raises it |
| A claim found done | It takes the next alternative of the pivot page that "The pivot" allows | When none is left, as the stop "The choice of a pivot", and in the user's own call of `idea` |
| The end of the interview | It confirms the section once it holds the alternative's question and claim with the approved target | When the user's own call of `idea` raises it |
| A project underway | It gives the line of `research adopt`, since no approval stands on such a project | Always |
| Frame's questions | For the claim of a pivot, it answers from the pivot page, the approval and the project's files | When a question needs a fact that none of them holds, and for the target of a claim or the venue of a paper the user adds |
| A line of the early check not met | For the claim of a pivot it does not arise, since "The pivot" takes no alternative with such a line | Always for any other claim, at the approval or on its own after it |
| The approval of an unattended run | It asks for the approval, for the part a later mode needs, or for the setting once an approval is used up | Always |
| A project without targets | It proposes the targets and then asks for the approval | Always |
| The dataset | It picks the dataset and completes the targets, by "The dataset" | When no dataset may be picked, and at a second change for one claim |
| A piece of code that does not pass its review | It has the piece built another way by one new brief | When the piece fails a second time |
| A builder's report still unfinished | It has the piece built another way by one new brief | When the piece fails a second time |
| The jobs submitted | It polls until each job has ended, by "The jobs" | Never |
| A job that fails | It repairs the code or submits the job again, by "The jobs" | When those repeats are used up, when a job has not started after three days, and when its dependency failed |
| A limit reached | It submits nothing and shows what was used, what stands and what the next job needs | Always |
| A claim below its target | It tries to win the claim back as the automatic setting does, before this stop is raised | Always once it is raised |
| The test data opened again | It takes data not yet opened, by "The test data" | When no such data serves and no other work is left |
| A gap in the venue level | It runs the campaigns and the second comparison of item 15 before this stop is raised | Always once it is raised |
| The choice of a pivot | It takes the alternative "The pivot" gives | When none is found after the new draw, without the permission, and once the approved number of pivots is made |
| A number that does not reproduce | It makes the second run of item 16 before this stop is raised | Always once it is raised |
| What the adopt mode found | It shows what it found, since no approval stands on such a project yet | Always |
| The README drafts | It shows the drafts, for the user to approve | Always |
| The modes of full | It confirms the modes as "full" item 3 gives them | When no approval stands |
| A result short of its target | It goes back once to the stage that finishes a partial result | When the result is still partial, and when a claim is below its target |
| The split of the comments | It confirms the split as the coach's types give it | When a comment needs test data already opened or asks for less than a target |
| A comment the results do not answer yet | It runs the next proposal as a new campaign | When a count of methods is reached, and when the only proposal is another research question |
| A fact only the user has | It does all work that does not need the fact | When nothing else is left, and in a run of `paper` as "The answers to the paper's skills" gives |
| A run that fails | It makes the run again once | When it fails a second time |
| The refusals: No manuscript, No project folder, No comments file, A skill not installed, lookup.py not found, No idea given, No sketch file, No paper for the novelty check, No lookup.py for the novelty check, Nothing to adopt, No manuscript name, No project of research, No paper to revise, The runner is not known | It names the cause and changes nothing, as under every setting | Always |

## The stops of `paper`

These are the stops of `paper` in a run that `manuscript` or `revision` makes. An answer that settles a stop goes into `config.md` as `paper` writes the user's answer.

| Stop | What the run does | When it waits |
|---|---|---|
| The mode to run | It cannot meet this stop, since each call names its mode | Never |
| The session's questions | It answers each question by "The answers to the paper's skills" | When a question needs a fact that nothing holds |
| The intake confirmation | It confirms the record once each row is filled from the approval, the project's files, the venue's pages or the default of `paper` | When a row needs a fact that nothing holds, before anything is written |
| The sources' review | It goes on with the sources listed | Never |
| The outline's approval | It approves an outline that states each claim at its target, and sends any other back once with the claims named | When the second outline still states a claim off its target |
| A generator phase aborted | It takes the retry once | When the phase aborts again |
| The draft review does not pass | It takes option B, the expanded revision, once | When the review after it does not pass |
| A revision item that needs restructuring | It takes the full re-emission once, and the next checkpoint reads each claim again | When the tag comes back in the same run |
| The parsed comments | It confirms the parsing, in a call of `revision-coach` by `revision` | When a comment asks for less than a target |
| The mentor's question | It cannot meet this stop, since only the mode `plan` raises it | Never |
| The venue's policy | It cannot meet this stop, since only the mode `disclosure` raises it | Never |
| The uncertain AI use | It cannot meet this stop, since only the mode `disclosure` raises it | Never |
| The citation style to confirm | It gives the style the venue asks for, and the Citation Format row's style when the venue names none | Never |
| A reference that cannot be confirmed | It gives the corrected identifier, or has the reference removed when no lookup finds one | When a claim with a target rests on that reference alone |
| A claim the run cannot support | It has the passage brought to what its source holds | When the passage states a claim with a target |
| A structural patch | It acknowledges a patch whose flags are what the comment asked for, and refuses any other once. A narrowed patch that is still more than that ends, and its item counts as left | Never here, and as "An incomplete revision" gives for the item left |
| A patch that does not apply | It takes the retry from a fresh manifest once. After that it aborts the patch, and its item counts as left | Never here, and as "An incomplete revision" gives for the item left |
| The target to settle | It cannot meet this stop, since only the mode `format-convert` raises it | Never |
| A converted file to replace | It leaves the file as it stands, unless the approval allows the replacement, and the last message names it | Never |
| The reply to the closing review | It replies with every finding but those whose fix would change what a claim says, which the list of choices names | Never |
| The calibration's folder | It cannot meet this stop, since only the calibration raises it | Never |
| The calibration's pairs | It cannot meet this stop, since only the calibration raises it | Never |
| A script failed | It puts the cause right from the printed output and makes the run again once | When the script fails again |
| The refusals: Unknown mode, An argument that does not exist, The `.bib` is not one file, No prose standard, The runner is not known | It raises "A run that fails" with the cause named | Always |

## The stops of `paper-review-panel`

| Stop | What the run does | When it waits |
|---|---|---|
| The Reviewer Configuration | It confirms the card as shown | Never |
| The coaching question | It answers "just fix it" | Never |
| The residual coaching question | It answers "just fix it" | Never |
| The guided review's question | It cannot meet this stop, since only the mode `guided` raises it | Never |
| A gold set with labels on one side | It cannot meet this stop, since only the calibration raises it | Never |
| Fewer than 3 runs per paper | It cannot meet this stop, since only the calibration raises it | Never |
| `[PANEL-SHRUNK]` | It starts the review again once | When the panel shrinks again |
| `[EXPRESSION-UNRECOGNISED]` | It starts the review again once | When the expression is not parsed again |
| The refusals: Unknown mode, A missing input, The runner is not known | It raises "A run that fails" with the cause named | Always |
