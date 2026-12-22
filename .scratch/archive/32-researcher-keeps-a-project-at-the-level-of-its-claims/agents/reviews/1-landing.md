# Landing of step 1

Roadmap entry 32 (researcher keeps a project at the level of its claims). Plan step 1 of 5: the claims held to their targets. Next: step 2, the unattended setting.

## Open items

None. The user's reading of this step's diff, the step's check, is open and holds no step.

## The check of Steps 1

The runner's agent listing showed one agent of the step, the reviewer over round 1, as completed, and the builder and the first reviewer had each ended with its completion notice.

## NOT DONE

- The user has not yet read the diff.
- The two SLURM lookups of `references/slurm.md`, `squeue --name` and `sacct --name --starttime`, were not run, since no scheduler is installed here.

## What landed

22 files changed, 1662 insertions(+), 825 deletions(-) against base 6ee0666c.

- Each claim has a target the user approves at Frame: its wording, the lead or guarantee it needs, the result that would show it false, its riskiest assumption with an early test, and the evidence that will confirm it.
- Each paper has a venue and its level, a table of six lines with a source for each. The level judge, an agent of its own, checks the first two lines before a dataset is chosen and all of them before Consolidate.
- Build starts with the early test of each claim.
- Every report and result is read against the targets when it arrives. A claim below its target is won back or is the one stop "A claim below its target". No claim is narrowed without the user's answer.
- The automatic setting tries methods until the target is reached, 3 in a row bring no gain, or 10 are tried.
- Methods are chosen on validation data. The test data is opened once per claim, and again only on the user's word.
- A main claim shown false starts a pivot: three to five alternatives, a novelty check, a small test of the strongest, and the user's choice.
- A project without targets gets them once, from the earliest wording of its claims.

## Decisions taken beyond the rulings

- One stop, "A claim below its target", replaces three old ones.
- The methods are counted per claim. A better form of a method counts as a method, and a campaign for a gap of the venue level does not.
- A pivot starts by itself under the automatic setting and on the user's word under the manual one, and only for a main claim. A false supporting claim is a stop.
- At the stop "A gap in the venue level", each answer of more campaigns brings one more comparison.
- A partly met line of the early check is shown and stops nothing.
- An analysis asked for by a gap, such as an ablation, goes on with its claim even when it shows no lead. A claim itself still needs a result that beats the baseline.
- Two sentences of ADR 0065's Decision say when the stop is raised and when a pivot starts, as the text does.

## What was found

- The first review found 16 Spec findings and one Standards finding, closed in round 1.
- The run over round 1 found eleven Spec findings and one Standards finding, fixed at landing. No reviewer has read those fixes.
- Each finding stands with its place under the Closed heading of `agents/reviews/1-refuter.md`.

## Verification on main

`sh ~/.claude-backup/skills/land/templates/checks.sh .scratch/32-researcher-keeps-a-project-at-the-level-of-its-claims/orchestrator-state.md`, from the repository root, after the fixes at landing:

```
checks: 17 commands passed
```

## Usage

The first report did not pass its bar. The fixes at landing are the twelve above.

- builder a1c5b8bf410cd40c2 532390 tokens, 112 tool uses, 30.0 minutes (the build 212313, 88, 22.0; round 1 320077, 24, 8.0).
- brief check a373608c441f4b2d6 237565 tokens, 28 tool uses, 7.6 minutes.
- reviewer a5daaeae89be8a6a8 272705 tokens, 37 tool uses, 5.8 minutes.
- reviewer over round 1 a17c41cdb07dc63ae 249044 tokens, 40 tool uses, 6.6 minutes.

## Next

Step 2, the unattended setting.
