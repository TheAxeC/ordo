# Orchestrator state (read this first after any context compaction, or as a new orchestrator)

The catch-up note for roadmap entry 31, Ordo under Codex as well as Claude Code. Rewritten before every step commit of this plan, so it describes this plan as of its own last resume point (`plan-orchestration`, "Resuming, and handing the plan over"). Everything here is also derivable from `plan.md`, the roadmap, the repository's instruction file and `git log`, but slower. Read this, then `plan.md`, then the tail of the transcript when there is one. Nothing needed to continue lives anywhere but this folder: another Claude Code session continues from these files alone.

```yaml
verify:                      # commands run once, at landing on main, in order; all must pass. The builder and the reviewer run the checks the brief names for the files the step changes before landing. Copied from docs/dev/building.md by /plan, with the filter the page names.
- sh skills/code/code-comments/templates/strip_comments.test.sh 2>&1 | tail -1
- sh skills/orchestration/land/templates/land.test.sh 2>&1 | tail -1
- sh skills/ordo/ordo-init/templates/check_config.test.sh 2>&1 | tail -1
- sh skills/academic/paper/templates/anchorize_tex.test.sh 2>&1 | tail -1
- sh skills/academic/paper/templates/apply_tex_patch.test.sh 2>&1 | tail -1
- sh skills/academic/paper/templates/calibration_counts.test.sh 2>&1 | tail -1
- sh skills/academic/paper/templates/lookup.test.sh 2>&1 | tail -1
- sh skills/academic/paper/templates/reference_docx.test.sh 2>&1 | tail -1
- sh skills/academic/grant/templates/check_limits.test.sh 2>&1 | tail -1
- sh skills/academic/grant/templates/check_sections.test.sh 2>&1 | tail -1
- sh skills/ordo/ordo-init/templates/sync_rules.test.sh 2>&1 | tail -1
- python3 skills/ordo/ordo-init/templates/sync_rules.py . --only glossary
- sh skills/ordo/ordo-init/templates/utils/build.test.sh 2>&1 | tail -1
- sh utils/pin.test.sh 2>&1 | tail -1
- sh skills/ordo/session-retro/templates/transcript_window.test.sh 2>&1 | tail -1
- sh skills/code/wizard/templates/template.test.sh 2>&1 | tail -1
- >-
  git ls-files -coz --exclude-standard | xargs -0 sh -c 'for f; do if [ -e "$f" ]; then printf "%s\0" "$f"; fi; done' sh | xargs -0 perl -CSD -ne 'my $bad_char = $ARGV =~ /\.md\z/ ? qr/[^\x20-\x7E\x{2705}\n]/ : qr/[^\x20-\x7E\n]/; if (/$bad_char/) { print "$ARGV:$.: $_"; $bad = 1 } close ARGV if eof; END { $? ||= 1 if $bad }'
rules: docs/dev/change-standard.md # the repository's change standard: the rules every builder works under; every brief points at it.
standards: [docs/dev/skill-layout.md, skills/ordo/ordo-init/templates/docs/dev/prose-standard.md, docs/glossary.md] # files every brief tells the builder to read in full, from docs/plan.yaml.
worktree_root: .agents/worktrees # where a step's worktree is created, relative to the repository root; gitignored.
worktree_paths: []           # sparse-checkout paths for a step's worktree; empty means the whole tree.
executor: agent              # the plan's default: a builder is dispatched in the step's worktree for every step not marked orchestrator.
worker: claude:opus          # from docs/plan.yaml.
reviewer: claude:opus        # the model the first run of /refute, the brief check, the diagnosis agent and the lookups of /grill run on, from docs/plan.yaml.
libraries: avoid             # from docs/plan.yaml: no new dependency.
review: every                # the default; docs/plan.yaml leaves it out.
refute_after_repair: yes     # the default.
repair_rounds: 1             # the default.
review_minutes: 0            # the default: no time box.
look: ""                     # the default: no look step.
bench: []                    # the default: no A/B.
adr: docs/adr                # the default.
design_bar: industry         # the default.
design_references: []        # the default.
worker_effort: medium        # from docs/plan.yaml.
reviewer_effort: medium      # from docs/plan.yaml.
self_rule: on                # from docs/plan.yaml.
next_entry: on               # from docs/plan.yaml; after the closing, next-entry mode reads plan.yaml itself.
repair_reviewer: claude:sonnet  # from docs/plan.yaml.
```

```yaml
dispatch:               # or the block /spec writes (a list when plan.yaml's workers_at_once is above 1). /spec writes the entry at the end of its preflight with step and `landing: preparing`, writes `"running: <agent id>"` into brief_check while the brief-check agent runs, base after its preparation commit and worktree before it creates the worktree, and fills the entry at its Steps 9, so that it holds: step, executor, worker, worktree (<worktree_root>/<slug>-<step>), base, launched, report (the builder's report, at the path the brief names), brief_check (the brief check's report path, with the agent's id, its served model, tokens, tool uses and time, or `none, a small text step` for a small text step), landing, round. `landing` is `preparing` while /spec runs, then `not-started`, `cherry-picking` while /land cherry-picks, and `backed-out` after a red line took the step back out of main. The orchestrator adds session_id, the builder's agent id followed by the model the runner served it (<agent id> (<served model>)), as soon as the builder is dispatched and its model read, builders_before (the agent id and served model of each builder it replaced, as <agent id> (<served model>, stopped) or <agent id> (<served model>, dead), one after another), builder_usage (the builder's tokens, tool uses and time from its completion notice) beside report when the builder's report is saved, and reviewer_report (the refuter report's path, with each reviewer's agent id, served model, tokens, tool uses and time, or, for a reviewer stopped for another model, its agent id, served model and stopped) at the review. A value that holds `: ` (brief_check while its agent runs, builder_usage after a repair round, reviewer_report after a run over a round) is written in double quotes, so the block stays valid YAML. A diagnosis agent has no key here: the session that starts it writes its id and role into plan.md's Agents section, as the diagnose skill's Rules say. A step dispatched while another in flight, of this plan or of another open plan, names a file its brief also names carries shared_paths: each shared file, the other step's plan and step, and why the merge at landing is simple, as plan-orchestration's "Two steps in flight" says; with no shared file the key is left out.
- step: 2
  base: eec71ff
  worktree: .agents/worktrees/31-ordo-under-codex-as-well-as-claude-code-2
  executor: agent
  worker: claude:opus
  session_id: aa407896028a5bc82 (claude-opus-5-5)
  launched: 2026-12-21
  report: .scratch/31-ordo-under-codex-as-well-as-claude-code/agents/reviews/2-report.md
  builder_usage: "471512 tokens, 83 tool uses, 17.5 minutes (first run 222306, 64, 14.4 minutes; round 1 249206, 19, 3.1 minutes)"
  reviewer_report: ".scratch/31-ordo-under-codex-as-well-as-claude-code/agents/reviews/2-refuter.md (aedc1edead1bff769, claude-opus-5-5, 162103 tokens, 25 tool uses, 6.2 minutes); over round 1: a54a7e44155d708f5, claude-sonnet-5-5, stopped by the pause"
  brief_check: ".scratch/31-ordo-under-codex-as-well-as-claude-code/agents/reviews/2-brief-check.md (a0b665a5b6f715e80, claude-opus-5-5, 148127 tokens, 29 tool uses, 4.5 minutes)"
  landing: not-started
  round: 1
```

## Open items (only what the user must rule on: a stop, and a proposal of the recurring-findings pass; repeated verbatim after the position line of the orchestrator's reports and the landing report until ruled or, under `self_rule: on`, until the orchestrator closes it as `plan-orchestration`'s `references/self-rule.md`, "Closing an open item", says)

A finding that is neither closed in the repair rounds nor fixed at landing is an open item here, and goes where `plan-orchestration`'s "What earns a step of its own" says; what is settled belongs in the closed list.

- none.

## Closed items (the log of what was raised and how it ended; no report carries it)

- 2026-12-21: Open item A, the efforts a `plan.yaml` accepts for each runner (brief check of step 1): closed under self-rule, C163.

## The standing demands (from Axel, in force)

- `CLAUDE.md` (with `AGENTS.md` its link) and `docs/dev/change-standard.md`. The ones that bite here: a shipped file names nothing private; a rule is written once and named from elsewhere (`docs/dev/skill-layout.md`, "Where a rule goes"); no breakage testing; a test only for a script and only where a failure costs something.
- Commits: a plain subject naming what changed, each commit naming its paths. No attribution of any kind. Never push. A worktree's branch is deleted with the worktree; a diff kept for the record is a patch file under `agents/reviews/`.

## Verification, every step

- A landing runs the `land` skill's `templates/land.sh` from the repository root as `sh <the land skill's folder>/templates/land.sh <state file> <slug>-<step> <base> <plan.yaml>`, the last argument the path of the `plan.yaml` the call reads. It commits the step's work in its worktree, cherry-picks the range onto main, runs the `verify` list on main through `templates/checks.sh` and prints the booking data. It exits 0 when the step landed and every check passed, 1 on a failed check or a stop, 2 on a conflict and 64 on a refusal, 127 when `python3` is not installed, or with git's own status when a git step fails; the `land` skill's `templates/land.test.sh` proves it.
- The commands of the `verify` list above, each run from the repository root.
- The `verify` list above runs through the `land` skill's `templates/checks.sh <state file>` from the root of main's checkout, once, at landing. It prints `$ <command>` and the output of each command, then `checks: <n> commands passed`, and the lines it prints are what the booking quotes. The builder and the reviewer run the checks the brief names for the files the step changes before landing.
- Every step: `LC_ALL=C grep -n '[^ -~]'` over every file the diff touches finds nothing new, and `git status --short` shows nothing of the step's.

## Where things are

- Design: the Rulings of `plan.md`, ADR 0063 and ADR 0064 under `docs/adr/`. Ledger: `.scratch/31-ordo-under-codex-as-well-as-claude-code/`, with `agents/briefs/` and `agents/reviews/`.
- Plan configuration: `docs/plan.yaml`. In a call, in front of the entry: nothing.
- The data the steps read, and who may change it: the tree; the pinned worktree `~/.local/share/ordo-stable` is changed only by `utils/pin.sh <tag>` in steps 2 and 3.
- Anything running that a step must not disturb: the installed skills and agents, linked from the pinned worktree.

## Current position (rewritten before every step commit of this plan)

- 2026-12-21. Step 1 landed on main: Ordo installs and runs under Codex and keeps working under Claude Code (the booking under step 1 in `plan.md`, the landing report `agents/reviews/1-landing.md`).
- Verified: the 17 commands of the verify list pass on main (`checks: 17 commands passed`).
- Next step: 2, built, repair round 1 done, its review stopped by the pause before it reported. Roadmap entry 31 (Ordo under Codex as well as Claude Code). Plan step 2 of 4: the Codex agents installed as copies. Next: PAUSED, until Axel says otherwise; on resume, /refute 31 2 over repair round 1 again with a fresh reviewer.
- Step 3 so far (2026-12-21): the release candidate `v11.5.0-rc.1` (1779a57) is tagged and pinned, and `utils/pin.sh` reports 25 skills linked in `~/.claude/skills` and `~/.agents/skills`, 5 agents in `~/.claude/agents` and 5 Codex agents in `~/.codex/agents`. `codex exec -m gpt-6-luna` answers under this login. The scratch repository `/private/tmp/claude-502/s/448790599611/scratchpad/gate31-repo` is set up by `/ordo-init` (Claude Code session a891eed0-cdc6-43f2-912a-e084662d1eb9) with both runner blocks and `AGENTS.md`, and holds roadmap entries 1 (the counting module) and 2 (the command-line entry point, waiting on 1). The release candidate is tagged and pinned again after step 2 lands, since step 2 changes `utils/pin.sh`.
- Not yet run: the two plan runs. Codex in its `workspace-write` sandbox cannot write `.git`, so its run needs `-s danger-full-access`; a `claude -p` run needs `--permission-mode bypassPermissions`. This session's permission check refused both starts.
- Open on Axel's side: none.
