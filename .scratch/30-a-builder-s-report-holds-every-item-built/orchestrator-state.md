# Orchestrator state (read this first after any context compaction, or as a new orchestrator)

The catch-up note for roadmap entry 30, a builder's report holds every item built. Rewritten before every step commit of this plan, so it describes this plan as of its own last resume point (`plan-orchestration`, "Resuming, and handing the plan over"). Everything here is also derivable from `plan.md`, the roadmap, the repository's instruction file and `git log`, but slower. Read this, then `plan.md`, then the tail of the transcript when there is one. Nothing needed to continue lives anywhere but this folder: another Claude Code session continues from these files alone.

```yaml
verify:                      # commands run once, at landing on main, in order; all must pass. The builder and the reviewer run the checks the brief names for the files the step changes before landing. Copied from docs/dev/building.md by /plan, with the filters of docs/dev/change-standard.md.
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
- sh skills/code/wizard/templates/template.test.sh 2>&1 | tail -1
- >-
  git ls-files -coz --exclude-standard | xargs -0 sh -c 'for f; do if [ -e "$f" ]; then printf "%s\0" "$f"; fi; done' sh | xargs -0 perl -CSD -ne 'my $bad_char = $ARGV =~ /\.md\z/ ? qr/[^\x20-\x7E\x{2705}\n]/ : qr/[^\x20-\x7E\n]/; if (/$bad_char/) { print "$ARGV:$.: $_"; $bad = 1 } close ARGV if eof; END { $? ||= 1 if $bad }'
rules: docs/dev/change-standard.md # the repository's change standard: the rules every builder works under; every brief points at it.
standards: [docs/dev/skill-layout.md, skills/ordo/ordo-init/templates/docs/dev/prose-standard.md, docs/glossary.md] # files every brief tells the builder to read in full, from docs/plan.yaml.
worktree_root: .agents/worktrees # where a step's worktree is created, relative to the repository root; gitignored.
worktree_paths: []           # sparse-checkout paths for a step's worktree; empty means the whole tree.
executor: agent              # the plan's default: a builder is dispatched in the step's worktree for every step not marked orchestrator.
worker: claude:opus          # from docs/plan.yaml.
reviewer: claude:opus        # the model the first run of /refute, the brief check, the diagnosis agent, the lookups of /grill, run on.
libraries: avoid             # from docs/plan.yaml: no new dependency.
review: every                # every step is refuted.
refute_after_repair: yes     # /refute runs again over each repair round.
repair_rounds: 1             # the most repair rounds a step gets.
review_minutes: 0            # no time box.
look:                        # none: no view changes.
bench: []                    # no A/B.
adr: docs/adr                # the ADR folder: grill writes the decision records into it, /plan, /spec and /refute read them.
design_bar: industry         # what grill's options are held to: industry, state-of-the-art or novel.
design_references: []        # the published standards a design is held to, such as WCAG 2.2 AA.
worker_effort: medium        # the effort a builder runs at: low, medium, high, xhigh or max.
reviewer_effort: medium      # the effort a reviewer, a brief-check agent and a lookup agent of /grill run at: low, medium, high, xhigh or max.
self_rule: on                # the plan runs under self-rule.
next_entry: on               # copied from docs/plan.yaml; after the closing, next-entry mode reads docs/plan.yaml itself.
repair_reviewer: claude:sonnet  # the model the run of /refute over a repair round runs on, at reviewer_effort.
```

```yaml
dispatch: none               # or the block /spec writes.
```

## Open items (only what the user must rule on: a stop, and a proposal of the recurring-findings pass; repeated verbatim after the position line of the orchestrator's reports and the landing report until ruled or, under `self_rule: on`, until the orchestrator closes it as `plan-orchestration`'s `references/self-rule.md`, "Closing an open item", says)

A finding that is neither closed in the repair rounds nor fixed at landing is an open item here, and goes where `plan-orchestration`'s "What earns a step of its own" says; what is settled belongs in the closed list.

- Open item C (2026-12-02), raised at the landing of step 1: the drawing engine `skills/code/handbook/templates/figures.py` places each loop label after the edge labels (`_route` calls `_route_loops(placed)` last) and appends its area to `placed` without testing it against the labels already there, so a loop label can overprint an edge label. It did so in `plan-orchestration.svg`, where the B loop label and the B to FU label overlapped; the landing changed the edge's wording, which moved the label clear, and did not change the engine. The engine is the `handbook` skill's, copied into repositories as `utils/figures.py`, so its fix is outside entry 30's goal. Option (a), recommended: a roadmap entry that places loop labels before edge labels, so `_put_label` moves an edge label clear of them, with the figures of `docs/figures/` regenerated and `handbook`'s `metadata.version` raised. Pro: ends the cause for every figure here and in every repository with the engine. Con: one more entry, and every figure with a loop near an edge label can move. Option (b): no entry; a figure whose labels overprint gets new wording when someone sees it. Pro: no work now. Con: nothing finds the next overprint, as nothing found this one before the review. The lazy option is (b). It is left to the user, not closed under self-rule, since the user asks that no roadmap entry is drafted that the user did not ask for.
- Open item D (2026-12-02), kind 4, the closing's roadmap diff: `/roadmap done 30` drafted entry 30 removed from the open order and the line `- [x] 30. A builder's report holds every item built: ...` added after entry 29 under "Done", with the gate's output run on main at 86b0df5. The draft is `/private/tmp/claude-502/-Users-axelfaes-workspace-ordo/63664fcd-f3b6-429e-a097-8144afbc2e25/scratchpad/roadmap-draft.md`. It waits for the user's approval; then the archive, the tag v11.4.0 and `utils/pin.sh v11.4.0`, which also wait for the user's approval.

## Closed items (the log of what was raised and how it ended; no report carries it)

- 2026-12-02: the drafted step list of two steps: approved by the user, with no design decision left unsettled.
- 2026-12-02: Open item A, the count of the send-back: closed under self-rule, C162.
- 2026-12-02: Open item B, the wording of the ruled sentences and a name for the send-back: ruled (1) (a) and (2) (a) by the user.
- 2026-12-02: step 1 landed; the findings of its review and of the run over round 1 closed in round 1 or at landing, listed under "Closed" in `agents/reviews/1-refuter.md`.

## The standing demands (from the user, in force)

- `CLAUDE.md`, "A shipped file names nothing private". The ones that bite here: the changed skills and templates name no file, folder or person of the user's own; the wording taken from another repository's commit is copied as rule text, never with that repository's name or paths.
- Commits: a capitalised imperative subject and `- Verb` bullets, every commit naming its paths. No attribution of any kind. Never push. A worktree's branch is deleted with the worktree; a diff kept for the record is a patch file under `agents/reviews/`.
- No breakage testing. A test is judged by reading it.

## Verification, every step

- A landing runs the `land` skill's `templates/land.sh` from the repository root as `sh <the land skill's folder>/templates/land.sh <state file> <slug>-<step> <base> <plan.yaml>`, the last argument the path of the `plan.yaml` the call reads. It commits the step's work in its worktree, cherry-picks the range onto main, runs the `verify` list on main through `templates/checks.sh` and prints the booking data. It exits 0 when the step landed and every check passed, 1 on a failed check or a stop, 2 on a conflict and 64 on a refusal, 127 when `python3` is not installed, or with git's own status when a git step fails; the `land` skill's `templates/land.test.sh` proves it.
- The step's own check, named on its line in `plan.md` and in its brief, run from the repository root.
- The `verify` list above runs through the `land` skill's `templates/checks.sh <state file>` from the root of main's checkout, once, at landing. It prints `$ <command>` and the output of each command, then `checks: <n> commands passed`, and the lines it prints are what the booking quotes. The builder and the reviewer run the checks the brief names for the files the step changes before landing.
- Every step: `LC_ALL=C grep -n '[^ -~]'` over every file the diff touches finds nothing new, and `git status --short` shows nothing of the step's.

## Where things are

- Design: the Rulings of `plan.md`. Ledger: `.scratch/30-a-builder-s-report-holds-every-item-built/`, with `agents/briefs/` and `agents/reviews/`.
- Plan configuration: `docs/plan.yaml`. In a call, in front of the entry: nothing.
- The data the steps read, and who may change it: the eight files of step 1's line in `plan.md`, changed by step 1's builder only.
- Anything running that a step must not disturb: nothing.

## Current position (rewritten before every step commit of this plan)

- 2026-12-02. Step 1 has landed. Step 2, the closing, is next.
- Verified: `checks.sh` on main, `checks: 16 commands passed`; the landing report `agents/reviews/1-landing.md`.
- Next step: 2, the closing: the closing report is committed (86b0df5); the roadmap diff waits on Open item D.
- Open on the user's side: Open items C and D; C162 for review.
