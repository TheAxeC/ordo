# Choices taken under self-rule

Each choice the orchestrator took under self-rule waits here for the user's review, grouped by roadmap entry. The user agrees with a choice by typing `C<n> Agree`, or replaces it by typing `C<n> => <ruling>`, in any session on the repository. A reviewed choice leaves this file.

Last number: C164

# Entry 31 Ordo under Codex as well as Claude Code

## C163. The efforts a `plan.yaml` accepts for each runner (2026-12-21)

Raised at `/spec 31 1` from the brief check `.scratch/31-ordo-under-codex-as-well-as-claude-code/agents/reviews/1-brief-check.md`. Codex's `ReasoningEffort` holds `none`, `minimal`, `low`, `medium`, `high`, `xhigh`, `max`, `ultra`, `persistent` and model-defined values; ruling D8 ships five agent files, one per level `low` to `max`, and step 1's line had `check_config.py` refuse "an effort the runner does not take", which accepts `ultra` for a `codex:` block with no agent to start at that level.

- (a) Both runners accept exactly the five levels `low`, `medium`, `high`, `xhigh` and `max`, one per effort agent; any other value, `ultra` included, is refused naming the five. Pros: every accepted effort has an agent file, so a configured effort is always applied; one vocabulary on both runners; follows D8 and ADR 0064. Cons: a Codex user cannot configure `ultra` or `persistent`.
- (b) A sixth file `agents/codex/ordo-ultra.toml`, `ultra` accepted for a `codex:` block only. Pros: a Codex user reaches one more level. Cons: `ultra` is model dependent, so a configured `ultra` can fail at launch on a model without it, which `check_config.py` cannot see; it contradicts D8's five files, a reversal of a ruling of the user; `persistent` and `minimal` stay as under (a).
- Recommend (a): an effort Ordo accepts is an effort it can apply, on either runner.
- Lazy option: none; (a) and (b) cost about the same to build, and (a) is chosen because it never accepts a value it cannot apply.

Taken: (a)
Booked: `.scratch/31-ordo-under-codex-as-well-as-claude-code/plan.md:54` (Open item A)
Builds on it: step 1

## C164. Entry 31's Goal and Gate after the Codex agents became copies (2026-12-21)

Raised at `/spec 31 2` from the brief check `.scratch/31-ordo-under-codex-as-well-as-claude-code/agents/reviews/2-brief-check.md`, "1. Names" 2 and 3: entry 31's Goal says `utils/pin.sh` links the Codex agent definitions into `~/.codex/agents`, and its Gate asks for every agent linked in `~/.codex/agents` and `pin.test.sh` cases for the links there; step 2, under ruling C, makes them copies, so both become false and step 3's gate check could not be met as worded.

- (a) The Goal and the Gate say copied in place of linked for the Codex agents, the rest of each line unchanged, written through `/grill 31 --ruling`. Pros: the entry states what is built and the gate can be met. Cons: none beyond the edit.
- (b) Leave the entry as it stands. Pros: no edit. Cons: the entry states a false install and its gate cannot be met.
- Recommend (a): the roadmap states what the entry delivers.
- Lazy option: (b), which leaves the gate unmeetable.

Taken: (a)
Booked: `.scratch/31-ordo-under-codex-as-well-as-claude-code/plan.md` (Open item D)
Builds on it: the roadmap diff of entry 31
