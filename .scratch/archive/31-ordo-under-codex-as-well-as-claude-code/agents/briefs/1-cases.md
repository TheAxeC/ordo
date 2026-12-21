# Step 1, round 0: the ruling on the cases the first run handed back

This ruling replaces the parts of the brief `agents/briefs/1.md` it names. Every other part of the brief stands.

## 1. The price of a Codex agent

The brief's rule that a GPT row's cache-write columns hold the input price is wrong: OpenAI's pricing page (`https://developers.openai.com/api/docs/pricing`) gives a 30m write and a 12h write price above the input price, and long-context rates for a request above 272,000 input tokens. The rule is replaced by this one, which neither leaves an agent unpriced nor prints a guessed price as exact.

- `prices.txt` copies the page as it stands, with the page's URL in the head comment beside Claude's.
  - A GPT row holds ten prices: short-context input, 30m write, 12h write, cached input and output, then long-context input, 30m write, 12h write, cached input and output.
  - A Claude row keeps its five prices.
  - The head comment names both column lists and says the GPT row's two write columns are the page's 30m and 12h writes, where a Claude row's are the 5m and 1h writes.
- `plan_cost.py` prices a Codex agent per request: each `token_count` record's `last_token_usage`, a record that repeats the one before it skipped, at the model of the turn it stands in.
  - A request whose `input_tokens` is above 272,000 is priced at the long-context prices, all its tokens, as the page says.
  - Uncached input is `input_tokens - cached_input_tokens - cache_write_input_tokens`, cached input at the cached-input price, and output tokens at the output price.
  - A cache write is priced at the 30m write price, since the rollout does not record which write it was, and the 30m price is the lower one.
  - An agent with a request that holds a cache write has its row, its role's row and the total marked as a lower bound with `>=`, with the number of such requests, as ADR 0009 marks a Claude Code agent's row priced from its transcript.
  - Every other Codex agent's row is exact.
- Before relying on a `token_count` record being one request, read rollouts under `~/.codex/sessions` to check that `last_token_usage` changes once per model response. If it does not, hand that back with what you read, before building this part.
- ADR 0008 is refined to its current state with no dated note: the table's columns for a GPT row, as above. Its file `docs/adr/0008-*.md` (the one file of that number) is added to the step's paths.
- ADR 0009's refinement says what a Codex agent's row is: exact, except for a cache write, priced at the 30m price and marked as a lower bound.
- The plan term **cost script** says the same in one clause.
- The report quotes the page's `gpt-6.2-sol` row and the sentence on the 272,000 tokens.
- Cases, runs the report quotes, in place of the brief's usage cases where they differ:
  - one Codex agent of `gpt-6.2-sol` whose requests hold no cache write and stay under 272,000 input tokens: priced from the short-context prices, no lower-bound mark.
  - the same agent with one request of 300,000 input tokens: that request priced at the long-context prices.
  - the same agent with one request holding a cache write: priced at the 30m write price, its row, its role's row and the total marked `>=` with the count 1.
  - a rollout with a `token_count` record that repeats the one before it: counted once.

## 2. A tool call's output in the Codex reader

The Claude Code reader prints no tool output. The Codex reader prints a tool call with its arguments and prints no tool output either, so the two readers print the same kinds. The brief's words "and its output" in "What to build" 6 and in the retro test case are struck.

## 3. A subagent's prompt in the Codex reader

A Codex subagent's prompt, the `response_item` of type `agent_message` that opens its rollout, is printed under the label the Claude Code reader gives a subagent's first user entry, its prompt.

## The resume

Build the whole brief with these three rulings. The report's case list carries each ruling beside the case it changed.
