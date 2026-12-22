# Landing of step 2

Roadmap entry 32 (researcher keeps a project at the level of its claims). Plan step 2 of 5: the unattended setting. Next: step 2a, the figure in the research hub, with step 3, the seven runs of the gate.

## Open items

None. The user's reading of this step's diff, the step's check, is open and holds no step.

## The check of Steps 1

The runner's agent listing showed one agent of the step, the reviewer over round 1, as completed. The builder and the first reviewer had each ended with its completion notice.

## NOT DONE

- The user has not yet read the diff.
- No real unattended run has been made. Runs 6 and 7 of step 3 make two, and the stretch from outline to finished draft is judged by reading (ruling D18).

## What landed

26 files changed, 982 insertions(+), 413 deletions(-) against base 2cd4c82b.

- The setting unattended, beside manual and automatic. The user approves the claims, targets, venues, limits, permission to pivot, end and facts once, and the run goes on alone to the results or to a finished draft.
- It picks the dataset, polls its jobs, tries methods within the counts, pivots only to a question the level judge finds at or above the original, and passes each checkpoint that succeeded.
- It waits at a claim that would drop below its target, a check that fails after its rounds, an ethics, compliance or failure-mode block, a Reject, a limit reached and a fact only the user has. It submits nothing.
- Each choice stands with its reason in `notes/choices-<date>.md`.
- Under every setting, each checkpoint of a manuscript shows each claim beside its target. A review comment that asks for less gets the user's answer: more evidence, a change of the target or a reasoned disagreement.

## Decisions taken beyond the rulings

- Two pivots are the default when the user permits pivots.
- A job that has not started after three days is a stop. A fault in the code is repaired at most twice for one job, and a failure of the machine or a time limit is run again once.
- A Reject and a Critical issue left standing wait for the user.
- An approval is used up once its end is reached. A later unattended run needs a new one, and the compute used and the pivots made are carried over.
- A return to the unattended setting after another setting asks a new approval.
- A project with no README goes back for evidence through `research adopt`, which takes over the claims, the targets and the approval.
- A wording brought back to its target is written as the author's own comment and gets no entry in the response letter.
- The other judgment calls stand in `agents/reviews/2-report.md`, "The judgment calls the brief left open". Call 19 holds except when new results answer an item: the file then holds every item with its answer.

## What was found

- The first review found 14 findings. Round 1 closed 13, and one was accepted as built.
- The run over round 1 found six Spec findings and three Standards findings, fixed at landing. No reviewer has read those fixes.
- Each finding stands with its place under the Closed headings of `agents/reviews/2-refuter.md`.

## Verification on main

`land.sh` printed after the cherry-pick:

```
checks: 17 commands passed
```

After the fixes at landing, each of the 17 commands of the verify list ran again from the repository root, five at a time, and each exited 0.

## Usage

The first report did not pass its bar. The fixes at landing are the nine above.

- builder ad269eb7bf821f5d7 608735 tokens, 113 tool uses, 19.2 minutes (the build 369849, 91, 13.9; round 1 238886, 22, 5.3).
- brief check a16fdeef67b166bd8 256414 tokens, 36 tool uses, 4 minutes.
- reviewer a425f0d0be0c77174 117586 tokens, 46 tool uses, 6.2 minutes.
- reviewer over round 1 a0e884aa2fa1a89f9 216856 tokens, 38 tool uses, 4.2 minutes.

## Next

Step 2a and step 3.
