# Orchestrator state (read this first after any context compaction, or as a new orchestrator)

The catch-up note for roadmap entry 29, paper edit. Rewritten before every step commit of this plan, so it describes this plan as of its own last resume point (`plan-orchestration`, "Resuming, and handing the plan over"). Everything here is also derivable from `plan.md`, the roadmap, the repository's instruction file and `git log`, but slower. Read this, then `plan.md`, then the tail of the transcript when there is one. Nothing needed to continue lives anywhere but this folder: another Claude Code session continues from these files alone.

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
dispatch: none               # step 1's entry removed once round 3 was copied into main's working tree (ruling L (3)).
```

## Open items (only what the user must rule on: a stop, and a proposal of the recurring-findings pass; repeated verbatim after the position line of the orchestrator's reports and the landing report until ruled or, under `self_rule: on`, until the orchestrator closes it as `plan-orchestration`'s `references/self-rule.md`, "Closing an open item", says)

A finding that is neither closed in the repair rounds nor fixed at landing is an open item here, and goes where `plan-orchestration`'s "What earns a step of its own" says; what is settled belongs in the closed list.


## Closed items (the log of what was raised and how it ended; no report carries it)

- 2026-11-28: the drafted step list of three steps: approved by the user, with the five design decisions `/plan` listed (the shape of the script's new refusals, the edits file's format, the refusal tag, the word-level diff command, whether `edit` asks the session's questions) left to the builder and judged by the reviewer.
- 2026-11-28: Open item G, three cases ADR 0062 does not cover (a gap and a change in one block, one marker in several places, a text wrapped across lines), raised by the brief check of step 1: ruled (1) (a), (2) (a), (3) (a) by the user.
- 2026-11-28: Open item I, a stated change applied by the writer retyping its whole block: ruled (a) by the user, the op kind `replace_text`, sent back to step 1 as repair round 2 through step 2's line.
- 2026-11-29: the user took the four commits from 385c39a to 6210006 off main, leaving their changes uncommitted on main.
- 2026-11-29: Open item J, which places a `replace_text` op may reach: ended by ruling K, which removes `replace_text`.
- 2026-11-29: ruling K (the original `apply_tex_patch.py` with `replace_block` for gaps and changes, `fill_gap` and `replace_text` removed, `--allowed-blocks` kept) and ruling L (one patch for a gap and a change in one paragraph, `--marker` removed, the fix copied into main's working tree uncommitted): given by the user.
- 2026-11-29: repair round 3 of step 1 (rulings K and L): refuted, its four findings fixed on main, copied into main's working tree and not committed; the worktree and branch removed.
- 2026-11-29: Open item M, entry 29's goal and gate naming `fill_gap`: ruled (a) by the user; the drafted diff approved by the user and written into `docs/roadmap.md` lines 26 and 27, not committed, and the same change made to the Goal and Gate of `plan.md`.
- 2026-11-29: Open item H, the user's reading of the diff of step 1: approved by the user.

## The standing demands (from the user, in force)

- `CLAUDE.md`, "A shipped file names nothing private". The ones that bite here: `skills/academic/paper/`, `docs/figures/`, `README.md`, `docs/glossary.md` and ADR 0062 name no file, folder, manuscript or person of the user's own, and an example in them is made up or public and says which.
- Commits: a capitalised imperative subject and `- Verb` bullets, every commit naming its paths. No attribution of any kind. Never push. A worktree's branch is deleted with the worktree; a diff kept for the record is a patch file under `agents/reviews/`.
- No breakage testing. The gate makes no run of `/paper edit` (Rulings, Open item E). The text on the other modes of a copied page stays as it is (Rulings, Open item F).

## Verification, every step

- A landing runs the `land` skill's `templates/land.sh` from the repository root as `sh <the land skill's folder>/templates/land.sh <state file> <slug>-<step> <base> <plan.yaml>`, the last argument the path of the `plan.yaml` the call reads. It commits the step's work in its worktree, cherry-picks the range onto main, runs the `verify` list on main through `templates/checks.sh` and prints the booking data. It exits 0 when the step landed and every check passed, 1 on a failed check or a stop, 2 on a conflict and 64 on a refusal, 127 when `python3` is not installed, or with git's own status when a git step fails; the `land` skill's `templates/land.test.sh` proves it.
- The step's own check, named on its line in `plan.md` and in its brief, run from the repository root.
- The `verify` list above runs through the `land` skill's `templates/checks.sh <state file>` from the root of main's checkout, once, at landing. It prints `$ <command>` and the output of each command, then `checks: <n> commands passed`, and the lines it prints are what the booking quotes. The builder and the reviewer run the checks the brief names for the files the step changes before landing.
- Every step: `LC_ALL=C grep -n '[^ -~]'` over every file the diff touches finds nothing new, and `git status --short` shows nothing of the step's.

## Where things are

- Design: ADR 0043 under `docs/adr/`, ADR 0062 added at step 1, and the Rulings of `plan.md`. Ledger: `.scratch/29-paper-edit/`, with `agents/briefs/` and `agents/reviews/`.
- Plan configuration: `docs/plan.yaml`. In a call, in front of the entry: nothing.
- The data the steps read, and who may change it: `skills/academic/paper/`, `docs/figures/`, `docs/adr/`, `README.md`, `docs/dev/building.md` and `docs/glossary.md`, changed by step 1's builder only.
- Anything running that a step must not disturb: nothing.

## Current position (rewritten before every step commit of this plan)

- 2026-11-29. Steps 1 and 2 are done: step 1's work stands in main's working tree at 277c29c, not committed, and the user approved its diff (Open item H).
- Next step: 3, the closing, once step 1's work is committed on main by the user or at the user's word.
- Open on the user's side: the commit of step 1's work.
