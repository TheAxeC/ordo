# Landing of step 2

Roadmap entry 33 (Plans build a manuscript step with paper and an application step with grant). Plan step 3 of 5: the gate's run (step 2). Next: step 2a, the reply to a closing review and the start of a run.

## Open items

- Open item A (2026-12-24, step 1a, waits for the user as kind 1 of the self-rule page, since it is about another repository). Two more places in the research hub say that one agent builds each step. A step that writes a manuscript or an application is now built by a run of `/paper` or `/grant`, which starts several agents, so both are short of the truth for such a step. The ruling "The research hub" covers the approach page and the plan figure, and neither of these two.
  - The places: `hubs/main/docs/figures/agent-three-modes.svg`, whose box "Instrumented craft (mine)" reads "one orchestrator, an agent per step,", drawn by `gen_figures.py` line 121; and line 37 of the hub's `CLAUDE.md`, "the packages in execution order, each one agent dispatch".
  - A. Change both in one commit in the hub: the label to "one orchestrator, a step at a time," and the words of `CLAUDE.md` to "each one agent dispatch or one run of `/paper` or `/grant`". For: every page of the hub then agrees with how the plans work. Against: it changes a figure and an instruction file of yours that you did not name.
  - B. Leave both. For: they are summaries, and the approach page beside them says it in full. Against: a session that reads only `CLAUDE.md` learns that an agent is dispatched for every step.
  - Recommendation: A, since the hub's `CLAUDE.md` is read by every session there. B is the lazy option.
  - It holds no step. The plan goes on, and the answer is asked at the closing.

The user's reading of the transcript is due at the closing and holds no step.

## The check of Steps 1

The step had no builder agent. Both reviewers had ended, and the runner's agent listing showed each as completed.

## NOT DONE

- One part of the gate was not met: that each stop is handled as the plan skills say. At the reply to `paper`'s closing review the session applied one finding, where the page asks for every finding whose fix changes no claim.
- The user has not yet read the transcript, nor said whether the gate is accepted with that miss.

## What landed

Ledger files only: the transcript `agents/reviews/2-run.md` and the record `agents/reviews/2-report.md`. The tag `v12.0.0-rc.1` at 8b8ed996 is pinned.

## What was found

- A manuscript step was built by `/paper` and an application step by `/grant`, each with the call its step line names. Both have a report and a review, and both landed on the scratch repository. Every change of the two texts came from a run of the skill.
- The run broke three rules of the page. It started a run before the one before it had ended. In three runs it wrote records before the call. It wrote one answer of the owner down after using it.
- Open items B and C ask for the text that prevents the first two and the miss above. Both are closed under self-rule, as C166 and C167, and step 2a carries them out. The third rule stands in the page in plain words.
- The first review found three Spec and four Proof findings, closed in round 1 except part of one. The run over round 1 found six, all fixed at landing. Each stands under the Closed heading of `agents/reviews/2-refuter.md`.

## Verification

`land.sh` on main printed:

```
nothing to copy: 6ce39d31..33-plans-build-a-manuscript-step-with-paper-and-an-application-step-with-grant-2 holds no commit
checks: 17 commands passed
```

## Usage

The first report did not pass its bar. The fixes at landing are six, all in the wording of ledger files. No reviewer has read them.

- no builder agent, since the step is inline
- brief check aa6429eb1f32bd52c 338805 tokens, 31 tool uses, 3.8 minutes
- the gate's run, 26 agents: the one that opened the plans 130495 tokens, 20 tool uses, 2.9 minutes, the one that ran them 320076, 218, 53.7, and the 24 it started, whose figures stand in `agents/reviews/2-run.md`, "The agents"
- reviewer a4936ed01edc629e0 352132 tokens, 45 tool uses, 5.9 minutes
- reviewer over round 1 af2cbbcea3325b43e 195196 tokens, 30 tool uses, 5.3 minutes
