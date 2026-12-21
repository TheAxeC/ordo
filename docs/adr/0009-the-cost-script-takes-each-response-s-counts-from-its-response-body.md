# 0009. The cost script takes each response's counts from its response body

Status: proposed

## Context

The cost script prices each agent role's usage of a plan (`docs/roadmap.md`, entry 2.E.A). A subagent's transcript, `subagents/agent-<id>.jsonl`, writes a response's entries while it streams, and the last entry of most responses carries an output count taken before the stream ended, with `stop_reason` null: 470 of the 498 responses of plan 2.E.A's first fifteen agents end that way, and one tool call of 59,564 characters is recorded with 4 output tokens. Its input and cache counts are final: none of 14,552 repeated entries differs in them from the entry before. With `CLAUDE_CODE_ENABLE_TELEMETRY=1` and `OTEL_LOG_RAW_API_BODIES=file:<folder>`, Claude Code writes each request's response body to `<folder>/<request id>.response.json`, subagents' requests included, with `index.jsonl` beside it, and the body's `usage` holds the final counts, the 5-minute and 1-hour cache writes apart (code.claude.com/docs/en/monitoring-usage; a probe on Claude Code 2.1.286). The `requestId` of a transcript entry names the body's file. The telemetry event `claude_code.api_request` carries the same counts without the two cache writes apart. A Codex agent's rollout records, after each model request, a `token_count` record whose `last_token_usage` holds that request's final input, cached input, cache write and output counts, and a record that repeats the one before it; it does not say whether a cache write was a 30-minute or a 12-hour write.

## Decision

The script takes a response's counts from its response body when the body's file exists in the folder `OTEL_LOG_RAW_API_BODIES` names, and from the last entry of its transcript otherwise. When the script's environment does not hold the variable, it reads the folder from the key `env.OTEL_LOG_RAW_API_BODIES` of Claude Code's settings files, the first that sets it of `<repository>/.claude/settings.local.json`, `<repository>/.claude/settings.json` and `~/.claude/settings.json`, the repository being the working folder's; a settings file that is not valid JSON is an error naming it. An agent with a response priced from its transcript has its row, its role's row and the total marked as a lower bound, with the number of such responses. A Codex agent's counts come from its rollout, one request per `token_count` record that does not repeat the one before it, each priced at its turn's model and at the long-context prices when its input is above 272,000 tokens; its row is exact, except that a request with a cache write is priced at the 30-minute write price and marks the rows as a lower bound in the same way, with the number of such requests.

## Alternatives rejected

- The transcript alone, its output marked as a lower bound: the output stays short by an amount nobody knows, which is most of what a builder writes.
- The response bodies alone, a response with no body an error: no plan run before the setting was turned on could be priced, plan 2.E among them, which the entry's gate names.
- The `claude_code.api_request` events: the documented exporters are `console`, `otlp`, `prometheus` and `none`, so a file of them needs a collector, and they do not split the cache writes the price table prices apart.

## Consequences

A plan run with the setting on is priced exactly, and a Codex agent is priced exactly unless a request of it wrote to the cache. A plan run before it is priced from its transcripts, as a lower bound the output shows. The setting is the user's, in the runner's settings. Claude Code passes `CLAUDE_CODE_ENABLE_TELEMETRY` to a tool's shell and leaves `OTEL_LOG_RAW_API_BODIES` out, so the closing, run through a tool, finds the folder in the settings files. The folder grows with every request and holds each request's prompt.
