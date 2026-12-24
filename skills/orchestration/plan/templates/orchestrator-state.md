# Orchestrator state (read this first after any context compaction, or as a new orchestrator)

The catch-up note for <the roadmap entry>. Rewritten before every step commit of this plan, so it describes this plan as of its own last resume point (`plan-orchestration`, "Resuming, and handing the plan over"). Everything here is also derivable from `plan.md`, the roadmap, the repository's instruction file and `git log`, but slower. Read this, then `plan.md`, then the tail of the transcript when there is one. Nothing needed to continue lives anywhere but this folder: another session, under either runner, continues from these files alone.

```yaml
verify:                      # commands run once, at landing on main, in order; all must pass. The builder and the reviewer run the checks the brief names for the files the step changes before landing. Copied from the repository's verification page by /plan.
- <command>
rules: <path>                # the repository's change standard: the rules every builder works under; every brief points at it. Each path of this block is written as it reads from the repository root.
standards: []                # files every brief tells the builder to read in full.
worktree_root: <path>        # where a step's worktree is created, relative to the repository root; gitignored.
worktree_paths: []           # sparse-checkout paths for a step's worktree; empty means the whole tree.
executor: agent              # the plan's default for who builds a step: agent (a builder dispatched in the worktree) or inline (the orchestrating session writes the step itself). Chosen per step by the orchestrator and recorded in the dispatch block; whatever this default, a step of manuscript content is always built through paper and a step of grant-application content through grant, by the call on its line.
worker: <runner>:<model>     # the model a builder runs on, claude:<model> or codex:<model>: claude:opus by default.
reviewer: <runner>:<model>   # the model the first run of /refute, the brief check, the diagnosis agent and the lookups of /grill run on: claude:opus by default.
libraries: check|avoid       # the project's library policy from plan.yaml: check, /spec looks for libraries before a brief; avoid, no new dependency.
review: every                # every, or earned: under the loop, the reviewer runs unless the worker's record earns the skip (plan-orchestration, "The review, earned"); a small text step is always reviewed once.
refute_after_repair: yes     # yes: /refute runs again over each repair round, its findings fixed at landing or raised as open items, never sent back; no: the orchestrator's read of the round stands in.
repair_rounds: 1             # the most repair rounds a step gets; a refutation that finds nothing ends them early; the round cap in plan-orchestration's Rules allows one beyond it under its exception.
review_minutes: 0            # the reviewer's time box in minutes; 0 is none.
look:                        # where a changed view is opened at landing (a page, a command); empty means no look step.
bench: []                    # the binaries /spec stages and /land runs interleaved, base against new; empty means no A/B.
adr: docs/adr                # the ADR folder: grill writes the decision records into it, /plan, /spec and /refute read them.
design_bar: industry         # what grill's options are held to: industry, state-of-the-art or novel.
design_references: []        # the published standards a design is held to, such as WCAG 2.2 AA.
worker_effort: high          # the effort a builder runs at: low, medium, high, xhigh or max.
reviewer_effort: high        # the effort a reviewer, a brief-check agent, a diagnosis agent and a lookup agent of /grill run at: low, medium, high, xhigh or max.
self_rule: off               # on: the plan runs under self-rule; off: every open item waits for the user.
next_entry: off              # copied from plan.yaml; after the closing, next-entry mode reads plan.yaml itself, as plan-orchestration's references/self-rule.md, "Next-entry mode", says.
repair_reviewer: <runner>:<model>  # the model the run of /refute over a repair round runs on, at reviewer_effort; the reviewer value when plan.yaml leaves it out.
# When plan.yaml holds the block form, the five keys worker, worker_effort, reviewer, reviewer_effort and repair_reviewer above are left out and its blocks are copied here, each key written out:
# claude:
#   worker: <model>
#   worker_effort: high
#   reviewer: <model>
#   reviewer_effort: high
#   repair_reviewer: <model>
# codex:
#   worker: <model>
#   worker_effort: high
#   reviewer: <model>
#   reviewer_effort: high
#   repair_reviewer: <model>
```

```yaml
dispatch: none               # or the block /spec writes (a list when plan.yaml's workers_at_once is above 1 or another entry of the plan stands in the block; an entry in the one-entry form becomes the list's first item, its keys unchanged, before a second is added). /spec writes the entry at the end of its preflight with step and `landing: preparing`, writes `"running: <agent id>"` into brief_check while the brief-check agent runs, base after its preparation commit and worktree before it creates the worktree, and fills the entry at its Steps 9, so that it holds: step, executor, worker, worktree (<worktree_root>/<slug>-<step>), base, launched, report (the builder's report, at the path the brief names), brief_check (the brief check's report path, with the agent's id, its served model, tokens, tool uses and time, or `none, a small text step` for a small text step), landing, round. `landing` is `preparing` while /spec runs, then `not-started`, `cherry-picking` while /land cherry-picks, and `backed-out` after a red line took the step back out of main. The orchestrator adds session_id, the builder's agent id followed by the model the runner served it (<agent id> (<served model>)), as soon as the builder is dispatched and its model read, or paper or grant for a step built through that skill, run for such a step (which run it is, its run folder, and working, waiting or ended, as plan-orchestration's references/paper-and-grant-steps.md, "The key `run`", says), builders_before (the agent id and served model of each builder it replaced, as <agent id> (<served model>, stopped) or <agent id> (<served model>, dead), one after another), builder_usage (the builder's tokens, tool uses and time, read as plan-orchestration's "Launching an agent", the usage, says, or for a step built through paper or grant the sum over that skill's agents with their number) beside report when the builder's report is saved, and reviewer_report (the refuter report's path, with each reviewer's agent id, served model, tokens, tool uses and time, or, for a reviewer stopped for another model, its agent id, served model and stopped) at the review. A value that holds `: ` (brief_check while its agent runs, builder_usage after a repair round, reviewer_report after a run over a round) is written in double quotes, so the block stays valid YAML. A diagnosis agent has no key here: the session that starts it writes its id and role into plan.md's Agents section, as the diagnose skill's Rules say. A step dispatched while another in flight, of this plan or of another open plan, names a file its brief also names carries shared_paths: each shared file, the other step's plan and step, and why the merge at landing is simple, as plan-orchestration's "Two steps in flight" says; with no shared file the key is left out.
```

## Open items (only what the user must rule on: a stop, and a proposal of the recurring-findings pass; repeated verbatim after the position line of the orchestrator's reports and the landing report until ruled or, under `self_rule: on`, until the orchestrator closes it as `plan-orchestration`'s `references/self-rule.md`, "Closing an open item", says)

A finding that is neither closed in the repair rounds nor fixed at landing is an open item here, and goes where `plan-orchestration`'s "What earns a step of its own" says; what is settled belongs in the closed list.

- <a stop awaiting the user's ruling, or a proposal of the recurring-findings pass, with its options, the pros and cons of each, what each would need approved later, and one recommendation, as plan-orchestration's Stops section says; or "none">. An item is booked here the moment it is raised; it leaves only when the user has ruled or, under `self_rule: on`, when the orchestrator closes it as `plan-orchestration`'s `references/self-rule.md`, "Closing an open item", says, and then goes to the closed list.

## Closed items (the log of what was raised and how it ended; no report carries it)

- <date>: <what was raised>: <how it ended>.

## The standing demands (from <the user>, in force)

- <the repository's instruction file>, the sections <...>. The ones that bite here: <the two or three rules this plan keeps hitting>.
- Commits: <the user's message shape>. No attribution of any kind. Never push. A worktree's branch is deleted with the worktree; a diff kept for the record is a patch file under `agents/reviews/`.

## Verification, every step

- A landing runs the `land` skill's `templates/land.sh` from the repository root as `sh <the land skill's folder>/templates/land.sh <state file> <slug>-<step> <base> <plan.yaml>`, the last argument the path of the `plan.yaml` the call reads. It commits the step's work in its worktree, cherry-picks the range onto main, runs the `verify` list on main through `templates/checks.sh` and prints the booking data. It exits 0 when the step landed and every check passed, 1 on a failed check or a stop, 2 on a conflict and 64 on a refusal, 127 when `python3` is not installed, or with git's own status when a git step fails; the `land` skill's `templates/land.test.sh` proves it.
- <the commands, each written as it runs from the repository root>.
- The `verify` list above runs through the `land` skill's `templates/checks.sh <state file>` from the root of main's checkout, once, at landing. It prints `$ <command>` and the output of each command, then `checks: <n> commands passed`, and the lines it prints are what the booking quotes. The builder and the reviewer run the checks the brief names for the files the step changes before landing.
- Every step: `LC_ALL=C grep -n '[^ -~]'` over every file the diff touches finds nothing new, and `git status --short` shows nothing of the step's.

## Where things are

- Design: <path>. Ledger: `<ledger_root>/<slug>/`, with `agents/briefs/` and `agents/reviews/`.
- Plan configuration: <the path of the `plan.yaml` this plan reads, from the repository root>. In a call, in front of the entry: <the folder that holds that file, as a path from the repository root, when a call that names no folder would not read this file, with the project after it in the `projects:` form, such as `apps/web`, `.agents`, `tools/a` or the project `x` alone; or "nothing">.
- The data the steps read, and who may change it: <paths>.
- Anything running that a step must not disturb: <the service, its port, and why>.

## Current position (rewritten before every step commit of this plan)

- <date>. <what has landed, with its commit hashes>. <state of the working tree>.
- Verified: <the command and the result it printed>.
- Next step: <n>, because <why it is next>; or PAUSED, until <the user> says otherwise, written here for each plan a pause holds; or, at the closing, "Plan step <m> of <m>: the closing. Next: <the closing's next part>." (the position line of `plan-orchestration`, "Reports").
- Open on <the user>'s side: <none, or the decision owed>.
