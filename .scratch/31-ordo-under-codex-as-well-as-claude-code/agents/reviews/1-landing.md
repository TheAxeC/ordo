# Landing of step 1

Roadmap entry 31 (Ordo under Codex as well as Claude Code). Plan step 1 of 3: Ordo under Codex, built. Next: step 2, the gate's runs.

## Open items

- none.

## The check of Steps 1

The builder (ade5a8462d16ee7c6), the first reviewer (ac34158dbfd57f9c9) and the reviewer over round 1 (a352a0c1d52856bb3) had each ended with its completion notice in this session before the landing began, so no agent of the step was running.

## NOT DONE

Nothing of step 1. The gate is not yet run: that is step 2, which runs a Codex session on the landed skills.

## What landed

55 files against base 17c8162, 1479 insertions and 586 deletions, one landing commit on main.

- `plan-orchestration/SKILL.md`, the section "Launching an agent", covers each runner: the runner check, the configuration read, the effort variable under Claude Code, the start of an effort agent and of a fresh agent on the runner's default agent, the served model, and under Codex the task name read from the agent's rollout, the resume with `followup_task`, the stop with `stop_agent`, the listing with `list_agents`, and the usage, which a resumed Codex agent's reading replaces. Every skill that starts an agent names this section.
- `check_config.py` accepts the flat form `<runner>:<model>` and the block form (a `claude:` or `codex:` block of the five keys), and only the five efforts `low` to `max`. The `plan` templates show both forms, and `grill` and the README read the required keys for both.
- `agents/codex/ordo-<level>.toml` are the five effort agents for Codex. `utils/pin.sh` links the skills into `~/.agents/skills` and the Codex agents into `$CODEX_HOME/agents` or `~/.codex/agents`.
- `plan_cost.py` prices Codex agents from their rollouts, using the GPT rows of `prices.txt`. `transcript_window.py` reads Codex rollouts, and its new test is in the verify list.
- `sync_rules.py --only agents` checks and creates `AGENTS.md` as a link to `CLAUDE.md`; `ordo-init` runs it and creates the link only when the user accepts it.
- The plan terms and ADRs 0008, 0009, 0027 and 0052 are refined. Each of the 20 changed skills' minor version rose once.

## User-visible changes

- Before, `pin.sh` left `~/.agents/skills` alone. Now it links the skills there, and it refuses a real Ordo skill folder there, such as one the skills CLI copied. `docs/dev/working-on-ordo.md` says how to clear such folders.
- Before, `pin.sh` never created `~/.codex/agents`. Now it creates that folder, or `$CODEX_HOME/agents`, for a tag that holds `agents/codex/`.
- Before, `check_config.py` accepted only `claude:<model>` for `worker`, `reviewer` and `repair_reviewer`. Now it also accepts `codex:<model>`, and the block form with a `claude:` or `codex:` block of the five keys; an existing `plan.yaml` in the flat form with `claude:<model>` is accepted as before.

## What was found

- The builder's first run handed back the brief's pricing rule; it was ruled in `agents/briefs/1-cases.md`.
- The first review found three Spec findings, one Standards finding and two Behaviour findings. All six were closed in round 1.
- The review over round 1 found two Standards findings, both fixed at landing:
  - `grill/SKILL.md` "What it reads" 1 now reads `reviewer` and `reviewer_effort` as the launch section's configuration read says.
  - A clause in the builder's report that named the step's earlier build was removed.
- Every finding and its disposition is under the Closed heading of `agents/reviews/1-refuter.md`.
- The verify list gained `sh skills/ordo/session-retro/templates/transcript_window.test.sh 2>&1 | tail -1`.
- There was no look (`look` is empty) and no A/B (`bench` is empty).

## Verification on main

`sh ~/.claude-backup/skills/land/templates/checks.sh .scratch/31-ordo-under-codex-as-well-as-claude-code/orchestrator-state.md`, from the repository root:

```
PASS: strip_comments.py scratch tests
PASS: land.sh scratch tests
PASS: check_config.py scratch tests
PASS: anchorize_tex.py ... (one line)
PASS: apply_tex_patch.py ... (one line)
PASS: calibration_counts.py ... (one line)
PASS: lookup.py ... (one line)
PASS: reference_docx.py ... (one line)
PASS: check_limits.py ... (one line)
PASS: check_sections.py ... (one line)
PASS: sync_rules.py scratch tests
ok: the plan-terms block equals the template
PASS: build.py scratch tests
PASS: pin.sh scratch tests
PASS: transcript_window.py scratch tests
PASS: template.sh scratch tests, 12 cases
(the character-set check: no output)
checks: 17 commands passed
```

## Usage

The builder's first report did not pass its bar. There were two fixes at landing.

- Builder ade5a8462d16ee7c6 (claude-opus-5-5):
  - first run, handed back: 291444 tokens, 51 tool uses, 8m 36s;
  - the build after the cases ruling: 368217 tokens, 138 tool uses, 30m 7s;
  - round 1: 161049 tokens, 53 tool uses, 8m 27s.
- Brief check a18b7dabc193f00f5 (claude-opus-5-5): 195452 tokens, 46 tool uses, 7m 37s.
- Reviewer ac34158dbfd57f9c9 (claude-opus-5-5): 325437 tokens, 65 tool uses, 8m 33s.
- Reviewer over round 1 a352a0c1d52856bb3 (claude-sonnet-5-5): 174573 tokens, 38 tool uses, 5m 40s.

## Next

Step 2, the gate's runs.
