# 0066. researcher's unattended setting runs from the approved claims to a draft, and stops where the level or the integrity is at risk

Status: proposed

## Context

`researcher` takes research from an idea to a paper, and its two settings, manual and automatic, decide only what follows a result that falls short. Under both, a run waits for the user at Frame's questions, the dataset, each submission of jobs and a pivot, and `manuscript`, a copy of academic-pipeline (ADR 0052), waits at every mandatory checkpoint, a passed one included. A project cannot go from its claims to a draft without the user at each of these points. The writing can also soften a claim: a correction or a review can ask for less than the target ADR 0065 records.

## Decision

- `research` has a third setting, unattended. The user approves once the claims, their targets, the venue, the limits, the authority to pivot and the facts only the user has, such as authors, funding and conflicts of interest, and chooses whether the run ends at the results or goes on through `manuscript` to a finished draft.
- In the research, the run picks the dataset, polls its own jobs and tries methods within the limits. It pivots without waiting only to a question whose target is at or above the original.
- In the writing, the run takes the recommended answer at each routine confirmation and at each checkpoint that passes, follows the review's revision requests, and runs the correction rounds the skill allows.
- The run stops for the user when an integrity check still fails after its correction rounds; when an ethics, compliance or failure-mode check blocks; when a claim would drop below its target or nothing reaches the target; when the limits run out; and when it needs a fact only the user has.
- The run ends with a list of every choice it made, each with its reason. It submits nothing.
- Under every setting, the existing checkpoints of `manuscript` also show each claim as the paper states it beside its target, and offer the way back to `research` when a correction or a review would push a claim below it. No checkpoint is added or removed.
- This supersedes ADR 0052 in two points, the list of differences from academic-pipeline: the unattended setting passes a mandatory checkpoint that succeeded without waiting, and the checkpoints show the targets. It supersedes ADR 0053 in the sentence that the session stops after submitting jobs and polls only when asked, and the stop for the user's choice at a pivot of ADR 0065, both for the unattended setting only. Manual and automatic keep them.

## Alternatives rejected

- Unattended up to the results only: the path to a draft stays broken at `manuscript`. The user can still choose that end.
- Every checkpoint passed, a failed one included: a draft with a failed integrity or ethics check would reach the user as finished.
- No unattended setting: the run keeps waiting at points where the recommended answer is known and nothing is at risk.
- A target the run may lower to finish: the level would drop without the user.

## Consequences

A project can run from its approved claims to a draft without the user, who then reads the draft and the list of choices. A wrong turn can use the whole compute limit and give a draft the user rejects. `manuscript` differs from its source under one setting. Submission stays with the user.
