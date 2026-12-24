# Orchestrator state (read this first after any context compaction, or as a new orchestrator)

The catch-up note for roadmap entry 33, plans build a manuscript step with paper and an application step with grant. Rewritten before every step commit of this plan, so it describes this plan as of its own last resume point (`plan-orchestration`, "Resuming, and handing the plan over"). Everything here is also derivable from `plan.md`, the roadmap, the repository's instruction file and `git log`, but slower. Read this, then `plan.md`, then the tail of the transcript when there is one. Nothing needed to continue lives anywhere but this folder: another session, under either runner, continues from these files alone.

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
dispatch:                    # or the block /spec writes (a list when plan.yaml's workers_at_once is above 1). /spec writes the entry at the end of its preflight with step and `landing: preparing`, writes `"running: <agent id>"` into brief_check while the brief-check agent runs, base after its preparation commit and worktree before it creates the worktree, and fills the entry at its Steps 9, so that it holds: step, executor, worker, worktree (<worktree_root>/<slug>-<step>), base, launched, report (the builder's report, at the path the brief names), brief_check (the brief check's report path, with the agent's id, its served model, tokens, tool uses and time, or `none, a small text step` for a small text step), landing, round. `landing` is `preparing` while /spec runs, then `not-started`, `cherry-picking` while /land cherry-picks, and `backed-out` after a red line took the step back out of main. The orchestrator adds session_id, the builder's agent id followed by the model the runner served it (<agent id> (<served model>)), as soon as the builder is dispatched and its model read, builders_before (the agent id and served model of each builder it replaced, as <agent id> (<served model>, stopped) or <agent id> (<served model>, dead), one after another), builder_usage (the builder's tokens, tool uses and time, read as plan-orchestration's "Launching an agent", the usage, says) beside report when the builder's report is saved, and reviewer_report (the refuter report's path, with each reviewer's agent id, served model, tokens, tool uses and time, or, for a reviewer stopped for another model, its agent id, served model and stopped) at the review. A value that holds `: ` (brief_check while its agent runs, builder_usage after a repair round, reviewer_report after a run over a round) is written in double quotes, so the block stays valid YAML. A diagnosis agent has no key here: the session that starts it writes its id and role into plan.md's Agents section, as the diagnose skill's Rules say. A step dispatched while another in flight, of this plan or of another open plan, names a file its brief also names carries shared_paths: each shared file, the other step's plan and step, and why the merge at landing is simple, as plan-orchestration's "Two steps in flight" says; with no shared file the key is left out.
- step: 2
  executor: inline
  worker: claude:opus
  session_id: inline
  worktree: .agents/worktrees/33-plans-build-a-manuscript-step-with-paper-and-an-application-step-with-grant-2
  base: 6ce39d31
  launched: 2026-12-24
  report: .scratch/33-plans-build-a-manuscript-step-with-paper-and-an-application-step-with-grant/agents/reviews/2-report.md
  round: 1
  reviewer_report: .scratch/33-plans-build-a-manuscript-step-with-paper-and-an-application-step-with-grant/agents/reviews/2-refuter.md (a4936ed01edc629e0, claude-opus-5-6, 352132 tokens, 45 tool uses, 5.9 minutes)
  landing: not-started
  brief_check: .scratch/33-plans-build-a-manuscript-step-with-paper-and-an-application-step-with-grant/agents/reviews/2-brief-check.md (aa6429eb1f32bd52c, claude-opus-5-6, 338805 tokens, 31 tool uses, 3.8 minutes)
```

## Open items (only what the user must rule on: a stop, and a proposal of the recurring-findings pass; repeated verbatim after the position line of the orchestrator's reports and the landing report until ruled or, under `self_rule: on`, until the orchestrator closes it as `plan-orchestration`'s `references/self-rule.md`, "Closing an open item", says)

A finding that is neither closed in the repair rounds nor fixed at landing is an open item here, and goes where `plan-orchestration`'s "What earns a step of its own" says; what is settled belongs in the closed list.

- Open item A (2026-12-24, step 1a, waits for the user as kind 1 of the self-rule page, since it is about another repository). Two more places in the research hub say that one agent builds each step. A step that writes a manuscript or an application is now built by a run of `/paper` or `/grant`, which starts several agents, so both are short of the truth for such a step. The ruling "The research hub" covers the approach page and the plan figure, and neither of these two.
  - The places: `hubs/main/docs/figures/agent-three-modes.svg`, whose box "Instrumented craft (mine)" reads "one orchestrator, an agent per step,", drawn by `gen_figures.py` line 121; and line 37 of the hub's `CLAUDE.md`, "the packages in execution order, each one agent dispatch".
  - A. Change both in one commit in the hub: the label to "one orchestrator, a step at a time," and the words of `CLAUDE.md` to "each one agent dispatch or one run of `/paper` or `/grant`". For: every page of the hub then agrees with how the plans work. Against: it changes a figure and an instruction file of yours that you did not name.
  - B. Leave both. For: they are summaries, and the approach page beside them says it in full. Against: a session that reads only `CLAUDE.md` learns that an agent is dispatched for every step.
  - Recommendation: A, since the hub's `CLAUDE.md` is read by every session there. B is the lazy option.
  - It holds no step. The plan goes on, and the answer is asked at the closing.

## Closed items (the log of what was raised and how it ended; no report carries it)

- 2026-12-24: Open item B, which findings of a closing review the session applies when the brief keeps some sentences as they are: closed under self-rule, C166.
- 2026-12-24: Open item C, a run that was started before the run before it had ended, and first steps of the skill made before its call: closed under self-rule, C167.

## The standing demands (from Axel, in force)

- `CLAUDE.md` (with `AGENTS.md` its link) and `docs/dev/change-standard.md`. The ones that bite here: a shipped file names nothing private; a rule is written once and named from elsewhere (`docs/dev/skill-layout.md`, "Where a rule goes"); no breakage testing; a test only for a script and only where a failure costs something.
- Commits: a plain subject naming what changed, each commit naming its paths. No attribution of any kind. Never push. A worktree's branch is deleted with the worktree; a diff kept for the record is a patch file under `agents/reviews/`.

## Verification, every step

- A landing runs the `land` skill's `templates/land.sh` from the repository root as `sh <the land skill's folder>/templates/land.sh <state file> <slug>-<step> <base> <plan.yaml>`, the last argument the path of the `plan.yaml` the call reads. It commits the step's work in its worktree, cherry-picks the range onto main, runs the `verify` list on main through `templates/checks.sh` and prints the booking data. It exits 0 when the step landed and every check passed, 1 on a failed check or a stop, 2 on a conflict and 64 on a refusal, 127 when `python3` is not installed, or with git's own status when a git step fails; the `land` skill's `templates/land.test.sh` proves it.
- The commands of the `verify` list above, each run from the repository root.
- The `verify` list above runs through the `land` skill's `templates/checks.sh <state file>` from the root of main's checkout, once, at landing. It prints `$ <command>` and the output of each command, then `checks: <n> commands passed`, and the lines it prints are what the booking quotes. The builder and the reviewer run the checks the brief names for the files the step changes before landing.
- Every step: `LC_ALL=C grep -n '[^ -~]'` over every file the diff touches finds nothing new, and `git status --short` shows nothing of the step's.

## Where things are

- Design: the Rulings of `plan.md`, ADR 0068 under `docs/adr/`. Ledger: `.scratch/33-plans-build-a-manuscript-step-with-paper-and-an-application-step-with-grant/`, with `agents/briefs/` and `agents/reviews/`.
- Plan configuration: `docs/plan.yaml`. In a call, in front of the entry: nothing.
- The data the steps read, and who may change it: the tree; the scratch repository of step 2 is the orchestrator's; step 1a changes three files under `research-hub/hubs/main/docs/`, a repository that holds uncommitted work of other sessions, which no step touches.
- Anything running that a step must not disturb: the installed skills and agents, linked from the pinned worktree `~/.local/share/ordo-stable` at `v12.0.0-rc.1`, which every session on this machine uses.

## Current position (rewritten before every step commit of this plan)

- 2026-12-24. Steps 1 and 1a have landed. Step 2, the gate's run, is made: `v12.0.0-rc.1` is tagged and pinned, agent a64b1094a511c62f8 opened the two plans of the scratch repository, and agent a82a015bee71afb8b ran `/plan-orchestration` there to its end. Its transcript is `agents/reviews/2-run.md` and its record `agents/reviews/2-report.md`. The review found six more places where the transcript or the record is short or wrong, and repair round 1 corrects them. Open items B and C, closed under self-rule as C166 and C167, add step 2a.
- Verified: the verify list on main at the landing of step 1a, 17 commands passed.
- Next step: repair round 1 of step 2 by `agents/briefs/2-round-1.md`, its review and the landing, then step 2a, then step 3, the closing.
- Open on the user's side, all due at the closing: the reading of `skills/orchestration/plan-orchestration/references/paper-and-grant-steps.md`, the page with the table of stops; the reading of the research hub's plan figure; the reading of the gate's transcript; and open item A. None holds a step.
