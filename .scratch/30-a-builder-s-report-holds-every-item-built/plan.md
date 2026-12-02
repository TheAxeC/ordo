# Plan: 30. A builder's report holds every item built

Execution ledger for entry 30 of `docs/roadmap.md`. One bullet is one step: a part of the entry. A step is built by one dispatch of its executor (a builder agent by default), or run by the orchestrator without an agent (marked). A step is ticked only after its verification commands ran and the whole diff was read; the commands are in `orchestrator-state.md`, and nothing is ticked on inspection. The green checkmark is this file's status vocabulary; everything else in this folder is ASCII. Read `orchestrator-state.md` first after any context compaction.

## Goal

A builder reports only when every item of its brief is built; an item is handed back only when it cannot be built as written, with the run or the reference that proves it, and size, time or "did not fit" is never a reason. A report with an unbuilt item and no such proof is sent back to the same builder, unreviewed and not counted as a round. This is stated in rules 7 and 12 of the change standard (`skills/ordo/ordo-init/templates/docs/dev/change-standard.md` and `docs/dev/change-standard.md`), in `skills/ordo/ordo-init/templates/shared-rules.md`, in the term "hand-back" of `skills/ordo/ordo-init/templates/plan-terms.md` and `docs/glossary.md`, in `skills/orchestration/plan-orchestration/SKILL.md` (the builder's prompt, Steps 6 and Steps 8), and in `skills/academic/researcher/agents/research_builder_agent.md` and `skills/academic/researcher/SKILL.md` (steps 7 and 8); the round cap is unchanged.

## Gate

At the closing on main, `grep -rn -e 'not done with the reason' -e 'stop with the evidence and the rest still lands' -e 'handed back with the reason' skills docs/dev docs/glossary.md` prints nothing; `grep -rl 'cannot be built as written' skills docs` lists each of the eight files the goal names; the step's `/refute` report, or its run over the repair round when there is one, gives every item of the brief as met; and `sh skills/orchestration/land/templates/checks.sh <the plan's state file>` prints that every command passed.

- The gate: could this pass without the goal being reached? No: the two greps settle which files hold the old and the new wording, and the `/refute` verdict, given by reading, settles that each sentence stands in the right place and states the whole rule. Is it checked once, on the finished work? Yes, once at the closing.
- Step 1: could this pass without the goal being reached? No: its check is the gate's two greps, the glossary sync and a `/refute` report that gives every item of the brief as met, and the step delivers the whole goal.

## Steps, in execution order

- 1 The rule written in all eight files: rules 7 and 12 of `skills/ordo/ordo-init/templates/docs/dev/change-standard.md` and of `docs/dev/change-standard.md`; the two rules added after line 6 of `skills/ordo/ordo-init/templates/shared-rules.md`; the limit on reasons in the term "hand-back" of `skills/ordo/ordo-init/templates/plan-terms.md` and `docs/glossary.md`; the limit on reasons in the builder's prompt (line 108) and the send-back in Steps 6 and Steps 8 of `skills/orchestration/plan-orchestration/SKILL.md`; the report lines 45 and 47 of `skills/academic/researcher/agents/research_builder_agent.md`; the send-back in step 7 and the count in step 8 of `skills/academic/researcher/SKILL.md`; the check: `grep -rn -e 'not done with the reason' -e 'stop with the evidence and the rest still lands' -e 'handed back with the reason' skills docs/dev docs/glossary.md` prints nothing, `grep -rl 'cannot be built as written' skills docs` lists the eight files, `python3 skills/ordo/ordo-init/templates/sync_rules.py . --only glossary` passes, and the `/refute` report gives every item of the brief as met (1 commit) (approved)
- 2 the closing: the closing report written (the cost script's output, or that the plan started no agent), the roadmap entry ticked with the gate's output, this folder moved to the archive (orchestrator, no agent) (approved)

## Could run in parallel

Independent of each other; the standing rule of one agent at a time still serialises them unless `plan.yaml`'s `workers_at_once` allows more.

- Nothing: step 2 needs step 1 landed.

## Rulings (2026-12-02)

- Content (2026-12-02): the change is the seven items agreed in the session that opened this entry: (1) rule 7 of both change standards gains Cathedra's sentences of c05acbf8 (the report is written when every item is built; a hand-back only for an item that cannot be built as written, stopping before the code it governs changes, with the run or reference that proves it; size, time or "it did not fit" is never a reason, and a report that gives one is sent back), its first line keeping "anything NOT DONE"; (2) rule 12 of both: a miss is fixed before the report, and only an item that cannot be built as written is a stop, with its proof; (3) `shared-rules.md` gains Cathedra's `CLAUDE.md:55-56` word for word; (4) the term "hand-back" gets the same limit on reasons; (5) `plan-orchestration`: line 108 gets the limit, Steps 6 and Steps 8 send a report with an unbuilt item and no proof back to the same builder, unreviewed and not counted as a round; (6) `research_builder_agent.md:45,47`: handed back only with the proof that the item cannot be built as written; (7) `researcher/SKILL.md`: step 7 sends such a report back before the review, and the send-back does not count toward "at most twice" (the user).
- Round cap (2026-12-02): the round cap of `plan-orchestration/SKILL.md:516` and its copy in `refute/SKILL.md:3` stay unchanged, since an item handed back with its proof is still an unbuilt item that can need the extra round (the user).
- Glossary (2026-12-02): `docs/glossary.md` carries the plan-terms block that `sync_rules.py . --only glossary` keeps equal to the template, so the "hand-back" edit is made in both (the user, approving the roadmap entry).

## Agents

Each agent a plan skill started for this plan has one bullet, with its agent id, its role and the model the runner served it, except an agent the plan leaves unpriced, which has a numbered item under the heading "Agents the cost script leaves unpriced:"; `/land` writes a step's agents at its booking and when it takes a step back out of main, `/grill` writes its lookup agents, `/spec` writes a brief-check agent it stopped for another model or found dead when it took a run over, the orchestrator writes a brief-check agent it stopped under "The review of a choice", the session that starts a diagnosis agent writes its numbered item right after the start, and `/plan` copies the bullets of a rulings file.

## Blocked, and by what

- Nothing.
