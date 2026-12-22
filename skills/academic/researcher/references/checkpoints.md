# Checkpoints

The mode `manuscript` of `researcher` holds a checkpoint after each stage, as `revision` does for the stages it runs, and `integrity` and `manuscript` hold one at each stop of `references/integrity_check.md`, which the text below names "The integrity check". `novelty` and `idea` do not read this page. "Steps" with a number is an item of `SKILL.md`'s Steps, and a section named in quotes is a section of the page its sentence names.

After each stage of `manuscript`, and at each stop of "The integrity check", the session holds a checkpoint as `agents/pipeline_orchestrator_agent.md`, "3. Checkpoint Management", gives its types (FULL, SLIM and MANDATORY), its type rules, its user engagement tracking and its templates.

- Stage 2.5 and Stage 4.5, an integrity FAIL and the decisions of Stage 3 and Stage 3' are MANDATORY checkpoints.
- A MANDATORY checkpoint is never skipped and waits for the user's explicit answer, even when the stage's result has no issue, except where `references/unattended.md`, "The checkpoints", lets an unattended run pass it.
- At a FULL or MANDATORY checkpoint, the user can change the mode or the settings of the next step, within the runs Steps 5 fixes.
- The user can pause at any checkpoint and continue later, from the run's state (Steps 2).
- After the user says "just continue" or "fully automatic", the next checkpoints that are not MANDATORY are SLIM: one line of status and the explicit prompt to continue or pause.
- After 2 or more consecutive "continue" answers given without a look at the deliverables, the checkpoint is SLIM and asks whether the user wants to review the progress.
- After 4 or more consecutive "continue" answers, the checkpoint is SLIM with the awareness prompt of that page's "User Engagement Tracking".
- The user's answers act as that page's "Checkpoint Confirmation Semantics" gives them, and a stage is skipped only where its "Skippable vs Non-Skippable Stages" allows.
- A FULL checkpoint shows the decision dashboard of that page's FULL template, with the data its "Decision Dashboard Data Requirements" names.
- Each checkpoint ends with the simplified dashboard of `agents/state_tracker_agent.md`, "7. generate_dashboard", and the round-trip count of the run so far beside the stage's status.
- A run whose round-trip count passes the worst case of Steps 5 says so at the checkpoint, since a loop the caps do not cover is running.
- The round-trip count is advisory and never blocks the run.
- The full Progress Dashboard is shown whenever the user says "status", from `state.json`, in the form of `references/progress_dashboard_template.md` and `templates/pipeline_status_template.md`.
- Each checkpoint is written to `state.json`, with its type, as `agents/pipeline_orchestrator_agent.md`, "Writing the run's state", gives.

Before a FULL checkpoint is shown, the session asks itself five questions, and each answer that raises a concern is shown at the checkpoint:

1. Citation integrity: are there any unverified citations in the latest output?
2. Sycophantic concession: did the latest stage accept all feedback without pushback?
3. Quality trajectory: is the latest output at least as good as the previous stage's? If it is worse, the run pauses and the checkpoint says so.
4. Scope discipline: did the latest stage add content that neither the user nor the revision roadmap asked for?
5. Completeness: are all the deliverables of the stage present?

## Each claim beside its target

From Stage 2 on, each checkpoint of `manuscript` and of `revision`, whatever its type, shows this table, with one row for each claim the paper reports. `integrity` shows it at its result when the project has targets, and `revision` also shows it at the split of the comments and at the end of each campaign.

```markdown
| Claim | As the paper states it, with its place | Its target | The paper states it |
|---|---|---|---|
| <id> | "<the sentence>", <the section> | <the wording and the need> | <at, above or below its target> |
```

- The target is read as its newest `Changed` line leaves it, from the README, or from `targets` in the run's `state.json` when no README holds it, under every setting.
- A manuscript with no target in either place gets one line in place of the table: `No target is recorded for the claims of this paper.`
- A checkpoint of a correction, a review decision, the parsed comments or the split of the comments also names each correction, review item or comment that asks for less than a target.
- A claim whose results reach its target and that the paper states below it is brought back to the target.
- A claim that the paper states above its target is brought back to the target too.
- The session writes such a claim as a comment, with the sentence, its place and the target, into the comments file of the next `/paper revision` the run makes, that of a correction round included.
- In a file that holds the comments of a referee or of a review, it stands in a section of its own after the last of them, in the form below.
- `paper` writes the response letter for each referee point, so a comment of that section gets no entry in the letter, and it is no item of the completeness check.
- The table of the next checkpoint shows whether the comment was carried out.
- When no such run is left before Stage 4.5, the session makes one for it, once in a run of the mode, with the comments in `target-wording-comments.md` ("The files of the added revision runs").
- A wording found after Stage 4.5 has passed is corrected in a correction round of Stage 4.5, within its three rounds, so that the final check reads the corrected draft. With no round left it is the stop "The third correction round failed".
- `integrity` only shows such a wording, since after its check has passed it changes the manuscript only for the prose review of `references/integrity_check.md` 6.

The form of the section, with a comment made up for this example:

```markdown
## Comments of the session

These comments are the author's own. No referee and no reviewer made them.

- Section 5, "the weighted tagger can raise the macro F1 on one dataset": state the claim at its target, "Weighting each training sentence by its label agreement raises the macro F1 of the tagger over the unweighted baseline".
```

## The way back to `research`

A correction, a review item or a comment that asks for less than a target is answered by the user before it goes to `/paper revision`. The checkpoint that names it offers three answers:

- **More evidence.** The work goes back to `research`, and the session sets `pipeline_state: paused`.
  - In a project whose README names a stage or the end of `research`, the session writes a `To do:` line for the claim (`references/targets.md`, "Work to do on a finished project") and gives the line `/researcher research <project folder>`.
  - A project with no such README has no place for that line. The session writes each such claim, its target and what the evidence must show as an entry of `way_back` in `state.json` (`agents/state_tracker_agent.md`, "The keys of the setting and the targets"), and gives the line `/researcher research adopt <project folder>`.
  - The adopted project takes each entry up with its target and a `To do:` line ("research adopt" item 4 of `SKILL.md`).
  - The run is continued by Steps 2 from the stage it stood at.
  - The new results go to the next `/paper revision` of the run, written as the Rules bullet on a fact from code says.
  - When no such run is left, the session makes one for them, once in a run of the mode, with the comments in `new-results-comments.md` ("The files of the added revision runs").
- **A change of the target.** The user's word for less is an approved change, written as a `Changed` line, and `references/targets.md`, "What goes on to Consolidate and to a paper", still holds.
- **A reasoned disagreement.** For a review item or a comment, when the results support the claim, the response letter gives the reasons and the claim stays as it is.

A correction that brings the paper's sentence down to its claim's target asks for no less than the target, and goes on as any correction. Going on at the checkpoint without one of these answers changes no target, and the claim is kept at its target.

## The files of the added revision runs

Each added revision run of Steps 5 takes its comments from a file of the run folder: `left-items-comments.md` for the items an incomplete revision left, `target-wording-comments.md` for the wording of a claim, and `new-results-comments.md` for new results of `research`.

- `left-items-comments.md` and `new-results-comments.md` hold every item of the referee comments or of the review the run answers, each with its answer so far, so that a response letter written again answers each one.
- An item that is already answered asks for no further change, and the file says so beside its answer.
- New results that answer an item change that item's answer in the file.
- New results that answer no item stand in the section `## Comments of the session` ("Each claim beside its target").
- When a response letter stands and new results that answer an item go into a revision that is no added run, the file of that revision holds every item in the same way ("manuscript" items 10 and 11 of `SKILL.md`).
- `target-wording-comments.md` holds that section alone. It holds no referee comment, so `paper` writes no response letter from it and the one that stands is left as it is.
