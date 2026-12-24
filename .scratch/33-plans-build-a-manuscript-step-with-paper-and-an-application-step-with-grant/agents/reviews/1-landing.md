# Landing of step 1

Roadmap entry 33 (Plans build a manuscript step with paper and an application step with grant). Plan step 1 of 4: the rules of a manuscript step and an application step. Next: step 1a, the research hub, and step 2, the gate's run.

## Open items

None. The user's reading of the page with the table of stops, `skills/orchestration/plan-orchestration/references/paper-and-grant-steps.md`, is due at the closing and holds no step.

## The check of Steps 1

The runner's agent listing showed one agent of the step, the reviewer over round 1, as completed. The builder and the first reviewer had each ended.

## NOT DONE

- The user has not yet read the page with the table of stops.
- No run of `paper` or `grant` has been made under these texts. Step 2 makes it.

## What landed

21 files changed, 953 insertions(+), 364 deletions(-) against base 69e82dba.

- A step whose deliverable is manuscript text is built by the orchestrating session through `/paper`, and one whose deliverable is application text through `/grant`. The step line names its one call.
- `/spec` stops on a line that mixes such text with other work or names no call it can make, and asks the questions it can foresee before the build.
- A new page holds how such a step runs: its calls, the answer to each stop with self-rule on and off, the cases that wait for the user, the report, the repair round, the small fix, the conversion run and the landing.
- The text of the step is changed only by a run of the skill, in the step's worktree.
- A step whose run waits for the user takes no slot, so other steps go on.
- `academic-paper` is no longer an executor anywhere. The README names it once, as a source `paper` was adapted from.

## What was found

- The first review found 14 Spec, one Proof and two Standards findings, closed in round 1 except Spec 6.
- The run over round 1 found four Spec, one Proof and one Standards finding, fixed at landing, which also closed Spec 6. No reviewer has read those fixes.
- Each finding stands with its place under the Closed heading of `agents/reviews/1-refuter.md`.

## Verification on main

`land.sh` at the cherry-pick:

```
checks: 17 commands passed
```

After the fixes at landing, the same 17 commands through `checks.sh` in four parts run at the same time:

```
checks: 5 commands passed
checks: 4 commands passed
checks: 4 commands passed
checks: 4 commands passed
```

## Usage

The first report did not pass its bar. The fixes at landing are the six above.

- builder ab62c257d36a70b9a 328359 tokens, 96 tool uses, 19.1 minutes (the build 217879, 73, 13.3; round 1 110480, 23, 5.8).
- brief check aecd4b41fb728335e 317025 tokens, 39 tool uses, 4.2 minutes.
- reviewer a6abb1565c68b3b1e 131959 tokens, 47 tool uses, 24.8 minutes.
- reviewer over round 1 a9a4ee73204cbe76a 312041 tokens, 59 tool uses, 6.2 minutes.

## Next

Step 1a, the research hub, and step 2, the gate's run.
