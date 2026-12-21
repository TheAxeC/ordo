# Landing: step 3 of plan 31

Roadmap entry 31 (Ordo under Codex as well as Claude Code). Plan step 4 of 5: the gate's checks. Next: step 5, the closing.

Open items: none.

- The check of Steps 1: the runner's agent listing showed neither the builder nor the reviewer of step 3; both had ended with their completion notices.
- NOT DONE: nothing of step 3.
- Landed: `skills/orchestration/plan-orchestration/SKILL.md` and `skills/academic/paper/SKILL.md`, 10 insertions and 5 deletions against base 26599ba. Under Codex, "Launching an agent" stops an agent with `interrupt_agent` on its task name as `target`; the runner's agent listing shows a recorded agent, and the agent is listed, only with the status `running` or `pending_init`; an agent can be resumed with the status `running`, `pending_init`, `completed` or `interrupted`, and one that cannot is gone. `paper` Steps 8 starts a new role agent when the agent to resume is gone.
- Found: the review's two Behaviour findings, both fixed at landing (`agents/reviews/3-refuter.md`, "Closed").
- Verify list on main, after the fixes: `checks: 17 commands passed`; `grep -rn 'stop_agent' skills agents utils docs/glossary.md README.md` prints nothing.
- Usage: builder a72212cc25d014778 (claude-opus-5-5), 120099 tokens, 14 tool uses, 1.7 minutes; reviewer ab75fc5fdfacd9e51 (claude-opus-5-5), 100336 tokens, 14 tool uses, 2.2 minutes; no brief-check agent, a small text step. The builder's first report passed its bar; two fixes at landing.
- Next: step 4, the gate's checks: a new release candidate tagged on main and pinned, then the Codex `/spec` check, whose brief-check agent is listed, resumed once with `followup_task`, stopped with `interrupt_agent` and then listed as `interrupted`.
