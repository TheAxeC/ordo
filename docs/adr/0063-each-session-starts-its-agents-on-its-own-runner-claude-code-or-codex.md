# 0063. Each session starts its agents on its own runner, Claude Code or Codex

Status: proposed

## Context

Ordo's skills carry no project name and no path, so that one set of skills runs any repository from its `plan.yaml` (`README.md`, the introduction). A session that runs them is a runner's session: Claude Code or Codex. Both runners start agents with a tool of their own: Claude Code's agent tool with an agent definition from `~/.claude/agents`, and Codex's `spawn_agent` with an agent definition from `~/.codex/agents/<name>.toml`, which takes the model and the reasoning effort (learn.chatgpt.com/docs/agent-configuration/subagents). With that tool the runner tracks the agent, resumes it with a message, stops it and lists it, which the plan skills rely on to record, repair, stop and find a dead agent.

An agent on the other runner can be started only as a process of that runner's command-line tool, `codex exec` or `claude -p` (learn.chatgpt.com/docs/non-interactive-mode; `claude --help`). Ordo once did so through `launch.sh`, which detached the process, watched a pid file and an exit file and read the report and the usage from files of its own, since a shell command is cut off at ten minutes; it and its test were 2,832 lines (`git show --stat f821291`).

## Decision

- A session started in Claude Code starts every agent of a skill on Claude Code, with its agent tool, and a session started in Codex starts every agent on Codex, with `spawn_agent`.
- No skill starts an agent on the other runner, and no skill runs `codex exec` or `claude -p` to start one.
- Each effort agent `ordo-<level>` exists in both runners' forms, `agents/ordo-<level>.md` and `agents/codex/ordo-<level>.toml`, installed by `utils/pin.sh` into each runner's agent folder.

## Alternatives rejected

- Every role on either runner, from a session on either: the plan skills would keep two ways of tracking, resuming and stopping an agent, one of them a detached process watched through files, so that every rule on an agent's record, repair and death holds twice.
- The builder on either runner and the reviewers on the session's: the same second way of starting an agent, for one role.

## Consequences

A repository runs under either runner, and a plan opened in one runner's session can be continued in the other's, its later agents then started on that runner. A step's builder and its reviewer always run on one runner. The rules on an agent's record, repair and stop name the runner's tools by role, and each skill reads which runner it is on before it starts an agent.
