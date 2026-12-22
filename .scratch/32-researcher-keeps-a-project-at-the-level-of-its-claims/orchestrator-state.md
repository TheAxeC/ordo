# Orchestrator state (read this first after any context compaction, or as a new orchestrator)

The catch-up note for roadmap entry 32, researcher keeps a project at the level of its claims. Rewritten before every step commit of this plan, so it describes this plan as of its own last resume point (`plan-orchestration`, "Resuming, and handing the plan over"). Everything here is also derivable from `plan.md`, the roadmap, the repository's instruction file and `git log`, but slower. Read this, then `plan.md`, then the tail of the transcript when there is one. Nothing needed to continue lives anywhere but this folder: another session, under either runner, continues from these files alone.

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
- step: 3
  executor: inline
  worker: claude:opus
  session_id: inline   # the orchestrating session; run agents: 1 a09c4ee6a969c5a1d, 2 ae9fc140a3e81bd3d, 3 a798e5b6a58541c90, 4 a1fb357870262740d, 5 a8ff35a56454dd94a, 6 a2a04fea20a069ad8, 7 aedd4c6e5a8b1855f
  worktree: .agents/worktrees/32-researcher-keeps-a-project-at-the-level-of-its-claims-3   # holds nothing of the step, whose files are ledger files
  base: faf31112c367d1cfaaa0b5e71dcbd24be97ae859
  launched: 2026-12-22
  report: .scratch/32-researcher-keeps-a-project-at-the-level-of-its-claims/agents/reviews/3-report.md
  landing: not-started
  reviewer_report: ".scratch/32-researcher-keeps-a-project-at-the-level-of-its-claims/agents/reviews/3-refuter.md (a3dbc1b11ef7495f7, claude-opus-5-6, 325430 tokens, 42 tool uses, 5.2 minutes)"
  round: 1
  brief_check: ".scratch/32-researcher-keeps-a-project-at-the-level-of-its-claims/agents/reviews/3-brief-check.md (a601705aa754e79d2, claude-opus-5-6, 280881 tokens, 37 tool uses, 4.5 minutes)"
```

## Open items (only what the user must rule on: a stop, and a proposal of the recurring-findings pass; repeated verbatim after the position line of the orchestrator's reports and the landing report until ruled or, under `self_rule: on`, until the orchestrator closes it as `plan-orchestration`'s `references/self-rule.md`, "Closing an open item", says)

A finding that is neither closed in the repair rounds nor fixed at landing is an open item here, and goes where `plan-orchestration`'s "What earns a step of its own" says; what is settled belongs in the closed list.

- Open item A (2026-12-22), raised by the brief check of step 2a, kind 1 (outside this repository). The README of the research hub describes `researcher` as it was before this entry. Its section on what a project's README holds says that `## Constraints and limits` holds "what counts as good enough" and "the setting (manual or automatic)", and that a result is held against "what was set as good enough". Now each claim has a target under the research questions, and there is a third setting. A person who sets up a project from that page looks for the wrong thing in the wrong place. Your permission for step 2a covers three other files, so the README is not changed.
  - A. The two lines are brought to the new text in the commit of step 2a, which then holds four files. For it: the hub describes one skill in one way. Against it: the installed skills are still the version before this entry, so the README is ahead of them until you pin a new version. The figure of step 2a is ahead of them in the same way.
  - B. The two lines wait until you pin a new version. For it: the README matches the installed skill at every moment. Against it: nothing reminds anyone to change it, and the figure and the README disagree until then.
  - Recommended: A, since the figure and the page beside it already move now. The lazy option is B.

- Open item B (2026-12-22), raised by the brief check of step 3. When you keep your sketch inside the new project's folder, as in `/researcher full my-project my-project/sketch.md`, the skill takes the folder for a project already underway, because it holds a file that `researcher` did not write. The run then goes to `research adopt`, which looks for finished stages in place of starting at Frame. The rule was there before this entry.
  - A. The sketch file the call names no longer counts as a file of a project underway. For it: the most natural place for the file works. Against it: it is a change of `researcher` outside this entry's goal, so it needs a small roadmap entry of its own.
  - B. It stays, and the sketch is kept beside the folder. For it: no work. Against it: nobody learns this before the run goes the wrong way.
  - Recommended: A. The lazy option is B.

- Open item C (2026-12-22), raised by run 7 of step 3. When the integrity check of a manuscript finds a small mistake, the skill corrects it with a full `/paper revision`, which ends in a prose review of the whole text. In run 7 the third failure was one phrase about a cited paper. Its correction took a peer reviewer, a draft writer, a citation check and four prose reviewers. The three rounds took the test manuscript from 552 to 1725 words by `wc -w`: 514 words came with the corrections the check asked for, and 659 with the prose reviews. None of the three failures came from a prose review. Two of them held wording that the integrity check itself had proposed and that turned out wrong. The rule was there before this entry.
  - A. A correction round of the integrity check changes only what its corrections name and checks the citations it changed, the prose review runs once at the end, and the integrity check reads a wording against its source before it proposes it. For it: a small mistake costs a small round, correct text stays as it was, and the cause seen in run 7 is met. Against it: a prose fault brought in by a correction is seen later, and it needs a small roadmap entry of its own, since it lies outside this entry's goal.
  - B. The round stays as it is. For it: each round leaves reviewed prose. Against it: the cost, the rewriting nobody asked for and the wrong proposals stay.
  - Recommended: A. The lazy option is B.

## Closed items (the log of what was raised and how it ended; no report carries it)

None.

## The standing demands (from Axel, in force)

- `CLAUDE.md` (with `AGENTS.md` its link) and `docs/dev/change-standard.md`. The ones that bite here: a shipped file names nothing private; a rule is written once and named from elsewhere (`docs/dev/skill-layout.md`, "Where a rule goes"); no breakage testing; a test only for a script and only where a failure costs something.
- Commits: a plain subject naming what changed, each commit naming its paths. No attribution of any kind. Never push. A worktree's branch is deleted with the worktree; a diff kept for the record is a patch file under `agents/reviews/`.

## Verification, every step

- A landing runs the `land` skill's `templates/land.sh` from the repository root as `sh <the land skill's folder>/templates/land.sh <state file> <slug>-<step> <base> <plan.yaml>`, the last argument the path of the `plan.yaml` the call reads. It commits the step's work in its worktree, cherry-picks the range onto main, runs the `verify` list on main through `templates/checks.sh` and prints the booking data. It exits 0 when the step landed and every check passed, 1 on a failed check or a stop, 2 on a conflict and 64 on a refusal, 127 when `python3` is not installed, or with git's own status when a git step fails; the `land` skill's `templates/land.test.sh` proves it.
- The commands of the `verify` list above, each run from the repository root.
- The `verify` list above runs through the `land` skill's `templates/checks.sh <state file>` from the root of main's checkout, once, at landing. It prints `$ <command>` and the output of each command, then `checks: <n> commands passed`, and the lines it prints are what the booking quotes. The builder and the reviewer run the checks the brief names for the files the step changes before landing.
- Every step: `LC_ALL=C grep -n '[^ -~]'` over every file the diff touches finds nothing new, and `git status --short` shows nothing of the step's.

## Where things are

- Design: the Rulings of `plan.md`, ADR 0065 and ADR 0066 under `docs/adr/`. Ledger: `.scratch/32-researcher-keeps-a-project-at-the-level-of-its-claims/`, with `agents/briefs/` and `agents/reviews/`.
- Plan configuration: `docs/plan.yaml`. In a call, in front of the entry: nothing.
- The data the steps read, and who may change it: the tree; the made-up projects of step 3 are the orchestrator's.
- Anything running that a step must not disturb: the installed skills and agents, linked from the pinned worktree `~/.local/share/ordo-stable`, which the user's running research project uses; no step of this plan pins a new version.

## Current position (rewritten before every step commit of this plan)

- 2026-12-22. Steps 1 and 2 have landed on main, and step 2a on the main branch of `research-hub` (commit 6787a3336, not pushed).
- Verified: the verify list on main, `checks: 17 commands passed`, at the landing of step 2a.
- In flight: step 3, the seven runs of the gate. Its run agents are named in its dispatch entry, and the brief says how each run is answered and where it ends.
- Next: the closing, once step 3 has landed.
- Open on the user's side: the reading of step 1's diff against rulings D1 to D6 and D8 to D11, of step 2's against D12 and D13, and of the figure of step 2a with the paragraphs beside it, which hold no step.
