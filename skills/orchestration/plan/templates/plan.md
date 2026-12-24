# Plan: <roadmap entry number and title>

Execution ledger for <the roadmap entry, linked>. One bullet is one step: a part of the entry. A step is built by one dispatch of its executor (a builder agent by default, the skill `paper` or `grant` for a step of manuscript or application text, whose line names its `call:`), or run by the orchestrator without an agent (marked). A step is ticked only after its verification commands ran and the whole diff was read; the commands are in `orchestrator-state.md`, and nothing is ticked on inspection. The green checkmark is this file's status vocabulary; everything else in this folder is ASCII. Read `orchestrator-state.md` first after any context compaction.

## Goal

<the roadmap entry's text, verbatim>

## Gate

<the roadmap entry's completeness contract: what must hold, and the command or check that proves each part>

- The gate: could this pass without the goal being reached? <no or yes>, <the reason>
- Step <1>: could this pass without the goal being reached? <no>, <the reason, for the part of the goal the step delivers>

## Steps, in execution order

- <1> <the part the step builds, in one line; the check that proves it> (<n> commit) (approved)
- <2> <a part the orchestrator runs with the user, such as a real run read by the user, in one line; the check that proves it> (<n> commit; orchestrator, no agent) (approved)
- <2a> <a part a ruling added, in one line; the check that proves it> (<n> commit) (ruling <L>)
- <3> <a part that is manuscript or application text, in one line>; call: `/<paper or grant> <mode> <its arguments, each path from the repository root>`; the check: <the check that proves it> (<n> commit) (approved)
- <last> the closing: the closing report written (the cost script's output, or that the plan started no agent), the roadmap entry ticked with the gate's output, this folder moved to the archive (orchestrator, no agent) (approved)

## Could run in parallel

Independent of each other; the standing rule of one agent at a time still serialises them unless `plan.yaml`'s `workers_at_once` allows more.

- <1> with anything after <0>.

## Rulings (<date>)

- Open item <L> (<date>): <the user's decision in one line, and what it unblocks> (the user).
- Open item <L> (<date>): <the option taken under self-rule, in one line, and what it unblocks> (self-rule).

## Agents

Each agent a plan skill started for this plan has one bullet, with its agent id, its role and the model the runner served it, except an agent the plan leaves unpriced, which has a numbered item under the heading "Agents the cost script leaves unpriced:"; `/land` writes a step's agents at its booking and when it takes a step back out of main, `/grill` writes its lookup agents, `/spec` writes a brief-check agent it stopped for another model or found dead when it took a run over, the orchestrator writes a brief-check agent it stopped under "The review of a choice", the session that starts a diagnosis agent writes its numbered item right after the start, the session that runs `paper` or `grant` for a step writes a bullet for each agent of that skill right after the agent's start, and `/plan` copies the bullets of a rulings file.

- <agent id>: <role, such as builder of step <n>>, <served model>
- <agent id>: grill lookup, <served model>
- <agent id>: <paper or grant> <role> of step <n>, <served model>

## Blocked, and by what

- <3>: <what it waits for, and whether that is a decision the user owes or a moment that has not come>.
