# Landing of step 1a

Roadmap entry 33 (Plans build a manuscript step with paper and an application step with grant). Plan step 2 of 4: the research hub (step 1a). Next: step 2, the gate's run.

## Open items

- Open item A (2026-12-24, step 1a, waits for the user as kind 1 of the self-rule page, since it is about another repository). Two more places in the research hub say that one agent builds each step. A step that writes a manuscript or an application is now built by a run of `/paper` or `/grant`, which starts several agents, so both are short of the truth for such a step. The ruling "The research hub" covers the approach page and the plan figure, and neither of these two.
  - The places: `hubs/main/docs/figures/agent-three-modes.svg`, whose box "Instrumented craft (mine)" reads "one orchestrator, an agent per step,", drawn by `gen_figures.py` line 121; and line 37 of the hub's `CLAUDE.md`, "the packages in execution order, each one agent dispatch".
  - A. Change both in one commit in the hub: the label to "one orchestrator, a step at a time," and the words of `CLAUDE.md` to "each one agent dispatch or one run of `/paper` or `/grant`". For: every page of the hub then agrees with how the plans work. Against: it changes a figure and an instruction file of yours that you did not name.
  - B. Leave both. For: they are summaries, and the approach page beside them says it in full. Against: a session that reads only `CLAUDE.md` learns that an agent is dispatched for every step.
  - Recommendation: A, since the hub's `CLAUDE.md` is read by every session there. B is the lazy option.
  - It holds no step. The plan goes on, and the answer is asked at the closing.

The user's reading of the figure is due at the closing and holds no step.

## The check of Steps 1

The builder and both reviewers had each ended with its completion notice, and the runner's agent listing showed none of them.

## NOT DONE

- The user has not yet read the figure.
- The commit in `research-hub` is not pushed.

## What landed

Commit 854d1138e on the main branch of `research-hub`: `hubs/main/docs/AGENT-APPROACH.md`, `hubs/main/docs/figures/gen_figures.py` (the plan figure's function and its constants only) and `hubs/main/docs/figures/plan-loop.svg`, 57 insertions(+), 51 deletions(-). The other uncommitted changes of that repository stand as they stood.

- The page names four executors, `paper`, `grant`, `agent` and `inline`, and says that a `paper` or a `grant` step has no builder agent: the session runs the skill itself, and each repair round is one run of it.
- The figure says the same at "build it", "close them" and in the strip at the bottom.
- The figure's box "a refusal" says what becomes of a red line on main: a fix inside the brief closes it there, and any other, and any red line in the text of a `paper` or a `grant` step, takes the step back out of main.

## What was found

- The first review found two Standards findings. Round 1 closed the first, and most of the second.
- The run over round 1 found one Proof and three Standards findings, fixed at landing. No reviewer has read those fixes.
- Each finding stands under the Closed heading of `agents/reviews/1a-refuter.md`.

## Verification

In `research-hub`, `python3 hubs/main/docs/figures/gen_figures.py`, run in the step's clone, exits 0 and changes no figure but `plan-loop.svg`. `grep -rn 'academic-paper' hubs/main/docs` and `LC_ALL=C grep -n '[^ -~]'` over the three files print nothing.

On Ordo's main, `land.sh` printed:

```
nothing to copy: 2f1df9ae..33-plans-build-a-manuscript-step-with-paper-and-an-application-step-with-grant-1a holds no commit
checks: 17 commands passed
```

## Usage

The first report did not pass its bar. The fixes at landing are four: the wording of the box "a refusal" (two findings), `inline` set as code on line 11, and the open item given in the builder's report.

- builder ab457ca4e5100afa8 331904 tokens, 29 tool uses, 3.2 minutes (the build 152289, 22, 2.1; round 1 179615, 7, 1.1)
- brief check a10a5858b86759ed3 232076 tokens, 41 tool uses, 2.9 minutes
- reviewer ac490d128d1820435 175622 tokens, 24 tool uses, 2.5 minutes
- reviewer over round 1 a6f299255eb5cc7c9 156928 tokens, 25 tool uses, 2.0 minutes
