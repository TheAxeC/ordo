# Landing of step 2a

Roadmap entry 33 (Plans build a manuscript step with paper and an application step with grant). Plan step 4 of 5: the reply to a closing review and the start of a run (step 2a). Next: step 3, the closing.

## Open items

- Open item A (2026-12-24, step 1a, waits for the user as kind 1 of the self-rule page, since it is about another repository). Two more places in the research hub say that one agent builds each step. A step that writes a manuscript or an application is now built by a run of `/paper` or `/grant`, which starts several agents, so both are short of the truth for such a step. The ruling "The research hub" covers the approach page and the plan figure, and neither of these two.
  - The places: `hubs/main/docs/figures/agent-three-modes.svg`, whose box "Instrumented craft (mine)" reads "one orchestrator, an agent per step,", drawn by `gen_figures.py` line 121; and line 37 of the hub's `CLAUDE.md`, "the packages in execution order, each one agent dispatch".
  - A. Change both in one commit in the hub: the label to "one orchestrator, a step at a time," and the words of `CLAUDE.md` to "each one agent dispatch or one run of `/paper` or `/grant`". For: every page of the hub then agrees with how the plans work. Against: it changes a figure and an instruction file of yours that you did not name.
  - B. Leave both. For: they are summaries, and the approach page beside them says it in full. Against: a session that reads only `CLAUDE.md` learns that an agent is dispatched for every step.
  - Recommendation: A, since the hub's `CLAUDE.md` is read by every session there. B is the lazy option.
  - It holds no step. The plan goes on, and the answer is asked at the closing.

## The check of Steps 1

The builder and the reviewer had each ended with its completion notice, and the runner's agent listing showed the reviewer as completed and the builder no more.

## NOT DONE

- The new sentences have been read against the gate's run and not run again in a plan.

## What landed

`skills/orchestration/plan-orchestration/references/paper-and-grant-steps.md`, 6 insertions(+), 1 deletion(-).

- The reply to a closing review, in `paper` and in `grant`, also leaves out a finding whose fix, in whole or in part, changes text or a paragraph break that the step's brief keeps.
- The next run of a step starts only once the run before it has ended.
- The run folder and the entries of the answers file come after the call.
- For a run the user gives up at a stop, the user's reply and the skill's last output stand in the report in place of a closing message.

## What was found

The review found one Standards finding, two sentences in a table cell, and one Behaviour finding, a run the user gives up that never counts as ended. Both are fixed at landing, and stand under the Closed heading of `agents/reviews/2a-refuter.md`.

## Verification

On main, after the fixes, `checks.sh` ended with:

```
checks: 17 commands passed
```

## Usage

The first report passed its bar. The fixes at landing are three: the two findings, and tab characters in the two review records written by name. No reviewer has read them.

- builder a5a8501ab4ce929c2 117677 tokens, 11 tool uses, 1.8 minutes
- reviewer a1ef6487a5224697f 154504 tokens, 22 tool uses, 1.9 minutes
