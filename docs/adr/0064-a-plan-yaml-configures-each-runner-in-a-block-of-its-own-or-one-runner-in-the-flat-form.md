# 0064. A plan.yaml configures each runner in a block of its own, or one runner in the flat form

Status: proposed

## Context

A session starts its agents on its own runner, Claude Code or Codex (ADR 0063), so a repository run from both needs a model and an effort for each role on each runner. Five keys of `plan.yaml` choose an agent's model and effort: `worker`, `worker_effort`, `reviewer`, `reviewer_effort` and `repair_reviewer` (`docs/plan.yaml`). An effort level is each vendor's own scale, and Codex takes `xhigh`, `max` and `ultra` only for a model that supports them (learn.chatgpt.com/docs/agent-configuration/subagents), so one effort shared by both runners can name a level one of them refuses. Every `plan.yaml` in use holds the five keys at the top level, each model written `claude:<model>`.

## Decision

- A `plan.yaml` holds the five keys in one of two forms, and a file that holds both is refused.
- The flat form holds them at the top level, each model written `<runner>:<model>`, `claude:<model>` or `codex:<model>`; it fixes the repository to that runner, and a model of the other runner in it is refused.
- The block form holds a top-level block per runner, `claude:` and `codex:`, each with the five keys, the models written without a prefix and each effort a level that runner takes.
- A session reads the keys of its own runner, which a command tells by the variable the runner sets in its shell, `CLAUDECODE=1` for Claude Code and `CODEX_THREAD_ID` for Codex; it refuses when both are set or neither, and when the file configures no model for its runner.

## Alternatives rejected

- A two-line value on each key (`worker: {claude: ..., codex: ...}`): one runner's settings are spread over five keys, and a file can configure a runner for one role and not for another, which is found only when that role's agent is due.
- The block form only: every repository's `plan.yaml` stops working until it is rewritten, while the flat form already says what a repository that runs under one runner needs.
- A shared effort for both runners: a level means a different thing on each vendor's models, and one runner may refuse a level the other takes.
- The runner judged by the model from its own instructions: a fact the runner sets in the environment is available, and a wrong block read by judgment gives no warning.

## Consequences

A repository runs under both runners once it holds both blocks, and a repository with the flat form runs as before under the runner it names. `check_config.py` checks both forms. Each skill that starts an agent reads its runner's keys through the variable check, and the configuration block of a plan copies whichever form the file holds.
