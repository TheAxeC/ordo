---
name: plan-orchestration
description: "Run every open plan unattended in one session, or the plan named, step by step, from its ledger folder: pick the next unblocked step, prepare its brief and worktree, have it built in the worktree by one builder agent, or through paper or grant, have a reviewer refute it, have its findings repaired in the rounds plan.yaml allows, read the delta, land the step with the small fixes made at landing, book it, and repeat, and under self_rule: on and next_entry: on go on to the next roadmap entry after a closing; stop only where a decision is for the user. Every project specific comes from plan.yaml and the ledger, so the same skill runs a code tool, a research project or a manuscript under Claude Code or Codex, and one orchestrator session can hand the plans to another mid-way. Triggers on: run every open plan, run the plan, next step, orchestrate the plan, plan orchestration, dispatch the next step, continue the plan, resume the plan, C<n> Agree, C<n> => <ruling> (the review of a choice taken under self-rule)."
metadata:
  version: "11.0.0"
---

# Plan orchestration

The unattended loop that runs the steps of every open plan, or of the one plan named, one after another, until a pause of every plan it runs or until none has an unblocked step left; a stop blocks only its own step. It leaves behind each landed step on main, its landing report in its plan's ledger, and a state file per plan that says where that plan stands. Under `self_rule: on` and `next_entry: on`, the orchestrator goes on after a closing to the next roadmap entry (`references/self-rule.md`, "Next-entry mode").

## Quick start

```
/plan-orchestration                  run the steps of every open plan unattended until a pause of every open plan, or until no open plan has an unblocked step; with no plan open, under self_rule: on and next_entry: on, take the next roadmap entry
/plan-orchestration <entry>          the same for the plan of that entry alone
/plan-orchestration <entry> inline   the same, with the orchestrating session building every code step itself
/plan-orchestration <folder>         the first line, for the open plans of the plan.yaml in <folder>, a path from the repository root
/plan-orchestration <folder>/<entry>   the second line, for a plan of the plan.yaml in <folder>
continue the plan                    the same as /plan-orchestration with no entry, resuming from the state files after a compaction or in another session
```

## Use instead

| When | Use |
|---|---|
| One step by hand, stopping after each skill | `/spec`, then "build it", `/refute` and `/land`, the sequence `/ordo-help` prints |
| The plan is not open yet | `/plan <entry>` |
| Where a plan stands and which command comes next, or where every open plan stands | `/ordo-help <entry>`, or `/ordo-help` |
| The repository has no plan configuration | `/ordo-init` |
| A finding, a red line or a brief-check finding whose cause is not known, or a cause a step's text asks to have found, diagnosed by hand | `/diagnose <entry> <step> <finding>`, `red line`, `brief check <n>` or `premise` |
| What the reviews keep finding across plans | `/plan-retro` |
| What went well and what went wrong in the sessions of a plan, under either runner | `/session-retro <entry>` |

## What it reads

1. The plan configuration and the ledger folder of each plan the invocation runs: every project specific comes from them.
   - The plan configuration is found and its paths are read as `/plan`'s "What it reads" 1 says, a folder named alone or in front of `<entry>` as a path from the repository root.
   - A call that names no folder reads the first `plan.yaml` found in the three places at the repository root.
   - The plans of a `plan.yaml` in a project folder are run by naming the folder.
   - No `plan.yaml` in any place of the order is a refusal ("Stops").
   - `/plan-orchestration` with no entry and `continue the plan` run every open plan.
   - `/plan-orchestration <entry>` runs that plan alone.
   - An open plan is a folder under `<ledger_root>/` (in the `projects:` form, under a project's `ledger_root`), outside `<archive_root>/`, whose `plan.md` opens with `# Plan: <entry>`.
     - A folder without such a `plan.md` is no plan.
   - The open plans of a call are the open plans under the `ledger_root` of the `plan.yaml` the call reads, in the `projects:` form under the `ledger_root` of each of its projects.
     - A plan under another `plan.yaml` of the repository is not among them.
     - "Every open plan" and "all open plans", in the text of every plan skill, are the open plans of the call.
2. The state file `orchestrator-state.md` of each of those plans first, then its `plan.md`, then the tail of the transcript when there is one: the reading order after any compaction, and for a new orchestrator.
   - The line of the state file's "Where things are" that names the plan configuration gives a resuming session the folder, and in the `projects:` form the project, to put in front of the entry in each call for that plan.
3. The dispatch block in the state file of every open plan, which "Resuming, and handing the plan over" reads.
4. The builder's report, the diff since the step's base, and the refuter reports of the step.
5. For the recurring-findings pass of a plan, the refuter reports of that plan written since its last pass.
6. Under `self_rule: on`, and for the review of a choice, the choices file `<ledger_root>/choices.md`.
7. For a step whose executor is `paper` or `grant`: `references/paper-and-grant-steps.md`, at the sections Steps and the later sections name.
8. Under `self_rule: on` and `next_entry: on`, after a closing: the roadmap file and the ledger folders under `<ledger_root>/` and `<archive_root>/`, for the next entry and its plan.

## Steps

The loop runs over the plans that `/plan` opened. Each step goes through the same skills a person runs by hand (`/spec`, `/refute`, `/land`, with `/ordo-help` printing the sequence); this skill adds what running unattended needs: picking the next step, dispatching and resuming a builder, sending a reviewer's findings back, the cadence of the review, two steps in flight, the stops and the reports.

1. Read the inputs in the order "What it reads" gives them.
   - Read the dispatch block of every open plan and resolve those of the plans the invocation runs before anything else, as "Resuming, and handing the plan over" says.
   - Before any dispatch, run the runner check, the configuration read of each plan the run runs, the effort variable check and the listing of the effort agents, as "Launching an agent" says, for `ordo-<worker_effort>` and `ordo-<reviewer_effort>` of each configuration block.
     - A refusal of those checks is a refusal of the run ("Stops"), and the loop dispatches nothing.
     - An effort agent the runner does not list is no refusal: the loop goes on, and each agent that would start as it is started with the warning of "Launching an agent".
2. Pick the next step that nothing blocks, for each free slot under the limit of "Two steps in flight".
   - Each free slot takes the next unblocked step of the earliest plan in the roadmap's order that has one.
     - In the `projects:` form, the projects stand in the order the plan configuration lists them, and each project's plans in its roadmap's order.
   - Each pair of the picked step with the steps in flight is judged under "Two steps in flight".
   - A step that waits because its shared file is not simple to merge is blocked, and the slot goes to the next pick.
   - A step that must run alone ("Two steps in flight"), when it is the next pick, holds the loop: no further step is dispatched until nothing else is in flight and it has been dispatched.
     - While the only steps in flight are ones whose run of `paper` or `grant` waits for the user, such a pick is blocked and does not hold the loop: the slot goes to the next pick.
     - It is picked once nothing is in flight.
   - The closing step is the last step of a plan, which `/plan` writes itself.
     - It runs without `/spec` and without a dispatch entry.
     - It takes no slot under the limit.
     - It starts only when every other step of its plan has landed.
     - It makes its commits outside any landing.
     - Another step marked "orchestrator, no agent" is not a closing step and is not covered by these bullets.
   - `/plan-orchestration <entry>` picks from that plan alone.
   - With no open plan, `/plan-orchestration` with no entry and `continue the plan` take the next roadmap entry under `self_rule: on` and `next_entry: on`, as `references/self-rule.md`, "Next-entry mode", says.
     - Otherwise they say that no plan is open and name `/plan <entry>`.
   - Done when a step is picked for each free slot, or none of the plans the invocation runs has an unblocked step.
3. Invoke `/spec <entry> <step>`, which writes the step's dispatch entry at the end of its preflight, checks the premises, writes the brief, runs for a full step the brief check before the preparation commit (the `spec` skill's "Steps / The brief check"), makes the worktree and fills the dispatch entry.
   - Before dispatching the builder of a full step, read the brief check's report and the changes to the brief its "Closed" heading names.
   - A stop it raises goes to the user by "Stops".
     - Under `self_rule: on`, the orchestrator closes it instead, as `references/self-rule.md`, "Closing an open item", says, unless its "The six kinds left open" leaves it open.
   - A stop, here or at any later step, blocks its own step.
     - The loop moves on to the next unblocked step.
   - Its refusal of a step without its authority (the `spec` skill's Steps 1) is raised as a stop of the kind "A finding that is the user's", since a step enters the plan only as "What earns a step of its own" says.
   - Done when `/spec` has written the brief and filled the dispatch entry and, for a full step, the brief check's report is read, or the step has stopped.
4. Choose the step's executor.
   - Write it into the dispatch block.
   - Then build by that choice.
   - **Choice.** The kind of the step's deliverable decides first: `paper` for manuscript content, which makes the step a manuscript step, and `grant` for grant-application content, which makes it an application step, always.
     - `/spec` has then written that executor into the dispatch entry, from the call on the step's line.
     - For any other step it is what the invocation named (`/plan-orchestration <entry> inline` runs every code step inline).
     - Otherwise it is the configuration block's `executor:`, which is `agent` by default and `inline` when the plan chose it.
   - **`agent`.** Dispatch one builder with the worktree path and the brief, as an effort agent of "Launching an agent" on the configuration key `worker`, at the level `worker_effort` names, with the role `builder` in its task name under Codex.
     - The moment it is launched, write its agent id into the dispatch block under `session_id`.
   - **The launch commit.** Under every executor, the dispatch entry is committed once its builder's identity is in it, and the commit is a resume point.
     - Under `agent` it comes right after the launch and the served-model read of "Launching an agent", since the builder's agent id exists only once it is launched.
     - Under `inline` it comes before the build starts.
     - Under `paper` and `grant` it comes before the skill is invoked.
     - The commit is made in the form "Resuming, and handing the plan over" states, with the state file and the session's own records of the step's plan since the last resume point.
       - The brief and the brief-check report of a `/spec` waiting on its brief check are not among those records (the `spec` skill's "Steps / The brief check" 1).
   - **The prompt.** It states, in its own words:
     - The worktree, and that it is the only place to work.
     - That the builder runs no git command that changes state (no `add`, `commit`, `stash`, `checkout`, `mv`, `restore`), that reading with `git status`, `git diff` and `git show` is fine, and that a file is moved with `mv`.
     - What is never touched: the ledger beyond the builder's report, the main checkout, the user's data.
     - The reading order: the rules file, the brief, the standards, the ADRs the brief names.
     - Every requirement the step is judged on.
     - That a shortcut is a finding, a narrower reading of an item and work inside the step called outside it among them, and that such work is done before the report, or handed back only when it cannot be built as written, with the run or the reference that proves it, and that the size of the work, the time it takes and "it did not fit" are not reasons.
     - That a sentence the brief or a round gives word for word about how a script behaves is run before it is written, and one the run shows false is left unwritten and handed back with the run.
     - That the builder runs the checks the brief names for the files the step changes, and that the lines they print are what the report quotes.
     - The report path and shape.
   - **The builder.** It runs no git command that changes state (no `add`, `commit`, `stash`, `checkout`, `mv`, `restore`); reading with `git status`, `git diff` and `git show` is fine; it moves a file with `mv`.
     - In the ledger it writes only its report, at the path the brief names in the worktree's copy of the ledger.
   - **`inline`.** The orchestrating session writes `inline` as the builder's identity under `session_id`.
     - It makes the launch commit.
     - It then builds the step itself in the worktree under the brief and the rules file.
     - Steps 5 and 8 read "the builder" as itself.
   - **`paper` and `grant`.** The session writes the skill's name, `paper` or `grant`, as the builder's identity under `session_id`.
     - No builder agent is dispatched.
     - It makes the launch commit.
     - It reads the brief's cases, then invokes the skill through the runner with the call of the brief's section "The call", the step's worktree being the folder the session runs in.
     - The run, its stops and its agents are handled as `references/paper-and-grant-steps.md`, "A run", "The answers" and "The skill's agents", say.
5. While the builder or the agents of a `paper` or `grant` run work, or a `/spec` waits on its brief check, do ledger work and the skills of other steps: the next step's premise checks, the bookings, and `/spec`, `/refute` and `/land` for other steps, as "Two steps in flight" says.
   - Never dispatch beyond the limit "Two steps in flight" states.
   - Never dispatch a step of a plan a pause holds ("Stops").
6. On the report, save it into the main ledger at the dispatch block's `report` path, on disk and not committed on its own.
   - Then read the whole diff.
   - Under the executors `paper` and `grant` the session writes the report itself, as `references/paper-and-grant-steps.md`, "The report", says, and then reads the whole diff. The bullets below on a builder's report, its send-back and its hand-back do not hold for such a step.
     - An item the run left unbuilt is handled as that page's "An item left unbuilt" says.
     - A case or an item that the brief gets wrong, found before the call or in the run, is ruled on as the bullets on a case below say, with no builder to resume: what the ruling asks of the text goes into the input file of the next run.
   - The orchestrator copies the report from where Steps 4 ("The builder") says the builder writes it.
   - When the builder wrote no report file, the orchestrator takes the report as "Launching an agent", the report, says, into the `report` path.
   - The saved report is checked with the character-set check before it is read.
     - A character outside the set is written in place by its name in angle brackets, such as `<tab>` or `<em dash>`.
   - The orchestrator writes the builder's tokens, tool uses and time, read as "Launching an agent", the usage, says, into the dispatch entry under `builder_usage`, beside `report`, on disk.
   - The next resume-point commit of its plan carries them.
   - The report is a lead, not a fact.
   - **The send-back.** A report that leaves an item of the brief unbuilt, with no run or reference proving that the item cannot be built as written, is sent back to the same builder before `/refute` runs.
     - Write the message, naming each such item, to `agents/briefs/<step>-send-back.md`.
     - Commit it, with the session's own records of the step's plan since the last resume point, as a resume point in the form "Resuming, and handing the plan over" states.
     - Copy it into the worktree's copy of the ledger at the same path, and name that path in the message that resumes the builder.
     - Resume the same builder by Steps 8's "How".
     - Write no `round:`: a send-back is not a repair round and spends none of the round cap.
     - The builder's tokens, tool uses and time for the send-back are added, or under Codex replaced, as "Launching an agent", the usage, says, in `builder_usage`.
     - The builder's next report is saved at the `report` path and read by this step from its start.
     - A report is sent back once, and the file's existence is the count.
     - A second report that still leaves an item unbuilt with no such proof is not reviewed, and is the stop "A finding that is the user's", by "Stops".
     - Under the executor `inline` there is no builder to resume: the session builds the item before the report is read, and writes no send-back file.
     - An item handed back with its proof is not sent back: it is read as a hand-back, and the orchestrator rules on it as the bullets on a case below say.
   - A builder whose first run of the brief's "Cases" finds a case the brief's rules get wrong stops before changing any code and hands back the first run and that case, with the rule and the result.
     - Read that hand-back the same way as a report.
   - Rule on such a case when the fix stays inside the step's part.
     - Write the ruling into the ledger as the round-0 ruling file `agents/briefs/<step>-cases.md`.
     - Hold the text the ruling gives the builder word for word as Steps 8's "Dictated text" says, before it is committed.
     - Commit it as a round sent, in the form "Resuming, and handing the plan over" states.
     - Copy that file into the worktree's copy of the ledger at the same path before the resume.
       - The message that resumes the builder names that path.
   - Then resume the same builder with it, by Steps 8's "How" and "Before the resume" with `round: 0`.
     - The builder's final report carries the ruling.
   - Such a case whose fix changes a public shape or an established decision is a stop of the kind "A finding that is the user's", by "Stops".
   - Such a case whose fix lies outside the step's part goes where "What earns a step of its own" sends it.
   - Done when the report is saved at the `report` path, `builder_usage` is written, the whole diff is read, and every item of the brief is built or handed back with its proof.
7. Invoke `/refute <entry> <step>` when the block's `review:` calls for it on this step (`every`; or `earned`, by "The review, earned").
   - A small text step is reviewed once under `every` and `earned` alike.
   - A manuscript or an application step is reviewed under `earned` as under `every`.
   - Read the diff yourself while it runs.
   - Save its report.
     - Write its path, with the reviewer's agent id, its served model and its tokens, tool uses and time read as "Launching an agent", the usage, says, into the dispatch entry under `reviewer_report` in the form of the `refute` skill's Steps 7, on disk.
     - The next resume-point commit of its plan carries them.
   - Done when the refuter report is saved and its record is under `reviewer_report`.
8. Send the findings back to the same builder, as a numbered list with a ruling per finding that stays inside the step's part and the written rules.
   - **A small text step.** It has no repair round, so no finding of its review is sent back.
     - Each finding is fixed at landing when it is small and inside the brief, or raised to the user as an open item, as the `refute` skill's "Finding dispositions" says.
     - A review that finds the step is not a small text step (the `refute` skill's "The four headings", Spec) makes it a full step, and the bullets below apply.
   - **A manuscript or an application step.** Its round is one run of the skill in place of a resumed builder, as `references/paper-and-grant-steps.md`, "The repair round", says.
     - That section gives the round's call and its input file, which is the round's brief.
     - The bullets "Dictated text", "Before the resume", "Only known fixes", "Sent back", "Not sent back", "Outside the part" and "The end of the rounds" hold for it, the run in place of the resume.
     - After the run the session reads the whole delta and adds the round's section to the report, and `/refute` runs over the round as "After each reply" says.
   - **How.** The builder is resumed on its agent id in `session_id` as "Launching an agent", the resume, says, the numbered list as the message.
   - **Dictated text.** Text a round's brief or a cases ruling gives the builder word for word is held line by line before the round's brief or the ruling is committed, as the `spec` skill's "Steps / The brief check" 2 "Dictated text" holds a brief's, since the brief check never reads those files.
     - A dictated sentence that says how a script behaves is run on the script before the round is committed, and the run is quoted in the round's brief.
   - **Before the resume.** Write `round: n` into the dispatch block.
     - Copy the round's brief into the worktree's copy of the ledger at the path it has in the main ledger.
       - The message that resumes the builder names that path.
     - For a repair round, snapshot the step's change as the round is sent.
       - `git status --porcelain --untracked-files=all`, run from inside the step's worktree, lists every changed path.
       - Each listed path outside the ledger root is copied into `<worktree_root>/<slug>-<step>-round-<n>/` at the same relative path.
       - The session writes the list itself, the lines `git status` printed for those paths, into that folder as `files.txt`.
       - A deleted path is named in `files.txt` and not copied.
       - The folder lies under the worktree root, which git ignores, so no check reads it and no commit carries it.
     - Commit the dispatch block as a resume point, in the form "Resuming, and handing the plan over" states, with the round's brief and the session's own records of the step's plan since the last resume point.
       - The brief and the brief-check report of a `/spec` waiting on its brief check are not among those records (the `spec` skill's "Steps / The brief check" 1).
   - **Only known fixes.** Each ruling says what to change.
     - A finding whose cause is not known (a failure that does not reproduce, a slow case, a fault seen once) is diagnosed, before the round is sent, with `/diagnose <entry> <step> <finding>` (`round <n>` before the name for a finding of the run over repair round <n>).
       - The diagnosis runs in a diagnosis agent, as the `diagnose` skill's "Rules" say.
       - It probes read-only on a scratch copy.
       - It leaves the step's worktree unchanged.
     - The orchestrator saves the diagnosis agent's final message as the record and reads it as a builder's report is read, as a lead and not a fact.
     - The orchestrator then rules on the round.
     - The round carries the found cause's fix.
     - A cause not found is not sent.
     - Such a cause is noted at landing, as the `land` skill's Steps 9 says.
     - Such a cause is raised to the user as an open item, the row "A finding that is the user's" of "Stops".
     - A round never asks the builder to find a cause, to reproduce a fault, or to measure until a condition holds.
   - **Sent back.** A finding inside the step's part goes back in the repair rounds, whatever files it reaches.
     - The round's brief widens the path list to those files.
   - **Not sent back.** A finding that changes a public shape or an established decision is raised as a stop, by "Stops".
   - **Outside the part.** A finding outside the step's part goes where "What earns a step of its own" sends it.
   - **After each reply.** Read the whole delta.
     - The builder's tokens, tool uses and time for the round are added, or under Codex replaced, as "Launching an agent", the usage, says, in `builder_usage` in the dispatch block, on disk.
     - A reply that leaves an item of the round unbuilt, with no run or reference proving that it cannot be built as written, is a send-back inside the same round, by the bullets of Steps 6, with its file `agents/briefs/<step>-round-<n>-send-back.md`, before the delta is reviewed.
     - When the block says `refute_after_repair: yes`, invoke `/refute <entry> <step>` again over the round, a fresh reviewer on the model "The two tiers, and the models" gives the run over a repair round, its run recorded under `reviewer_report` beside the first as the `refute` skill's "Steps / Over a repair round" 6 says.
   - **The end of the rounds.** A refutation that finds nothing, or the last round the round cap allows ("Rules"), ends the rounds, and the loop goes to step 9.
   - Done when each finding is closed in a round, left to landing or raised as a stop.
9. Invoke `/land <entry> <step>`, whose refusals are its own.
   - For a manuscript or an application step, first make the run for the small findings of the last review, as `references/paper-and-grant-steps.md`, "The small fix", says.
     - Then make the conversion run when a converted file is outdated, as that page's "The conversion run" says.
   - A red line the orchestrator cannot fix at landing takes the step back out of main.
     - Its failure is recorded in the step's Step 0 in `plan.md`.
   - The step keeps its line and its tag.
     - It is worked again as that step, with no new ruling, once.
   - The failure goes to the user as an open item only when what to do is a decision for the user, by "Stops".
   - A second failure of the step's landing always goes to the user, as the `land` skill's Steps 6 says.
   - A red line whose cause is not known is diagnosed with `/diagnose <entry> <step> red line`, once the step is out of main and before `/spec` prepares it again.
     - The diagnosis runs in a diagnosis agent, as the `diagnose` skill's "Rules" say.
   - The orchestrator writes the diagnosis's cause into the step's Step 0 for `/spec`, as the `diagnose` skill's Steps 20 says.
   - `/spec` then saves the step's work as a patch and prepares it again from main's head, as the `spec` skill's "Steps / A step taken back out of main" says.
   - At the landing of a step whose tag or Step 0 names a bullet ending "(self-rule, replaced by <name>).", for any name, the orchestrator adds its fix step, as `references/self-rule.md`, "The review of a choice", says.
   - Done when the step is on main with its booking, or is taken back out of main.
10. Continue with step 2.
    - The landing report is on disk at `agents/reviews/<step>-landing.md`, committed with the step, so the loop never ends its turn for a report.
    - Under `self_rule: on` and `next_entry: on`, the orchestrator goes on after the closing step as `references/self-rule.md`, "Next-entry mode", says.
    - The loop ends only at a pause of every plan the invocation runs or when none of them has an unblocked step.
    - Step 3 says what a stop does to the loop.
    - Under `self_rule: on` and `next_entry: on`, the run after a closing step ends in one of the cases `references/self-rule.md`, "Next-entry mode", lists.
    - The final message is the orchestrator's report as "Reports" says.
      - After a closing step, it also names the path of the closing report.
      - Under `self_rule: on`, it also says the choices are reviewed in `<ledger_root>/choices.md` with `C<n> Agree` or `C<n> => <ruling>`.
    - Done when the final message is written, or the loop is at step 2.

## The two tiers, and the models

- Two tiers take part: the orchestrator, and the agents it starts (the builders, the reviewers, the brief-check agents, the diagnosis agents and, in a manuscript or an application step, the agents of `paper` or `grant`).
- **Orchestrator.** It runs on the model of its own session.
  - It reads, decides, invokes the skills, lands and books.
  - It never writes step code itself beyond a fix at landing, unless the step's executor is `inline`.
  - The text of a manuscript or an application step is changed only through `paper` or `grant`.
- **Agents.** A builder, a reviewer, a brief-check agent and a diagnosis agent each run on the model the configuration block names for them on the session's runner, by the key the bullets below give, read as "Launching an agent", the configuration read, says.
  - An agent started with the warning of "Launching an agent" follows the session instead.
- **Builder.** One per step whose executor is `agent`, in the step's worktree, under the brief and the rules file, on the model the configuration block's `worker:` names, at the effort `worker_effort` names, launched as "Launching an agent" says.
- **Reviewer.** The model is set per run of `/refute`.
  - The first run of a step runs on the model the configuration block's `reviewer:` names.
  - Each run over a repair round runs on the model the configuration block's `repair_reviewer:` names, or on the `reviewer:` value when the block has no `repair_reviewer:` key.
  - Every run is at the effort `reviewer_effort` names, launched as the `refute` and `spec` skills say.
- **Brief-check agent.** One per full step, in the `/spec` run that first reaches the `spec` skill's "Steps / The brief check", read-only, on the model the configuration block's `reviewer:` names, at the effort `reviewer_effort` names, launched as the `refute` and `spec` skills say.
- **Diagnosis agent.** One per diagnosis run with no person present, started by the orchestrator or by the `/spec` session as the `diagnose` skill's "Rules" say, on the model the configuration block's `reviewer:` names, at the effort `reviewer_effort` names.
  - It changes no file of the main checkout or of the step's worktree.
- **The agents of `paper` and `grant`.** They run on the runner's default agent, as "A fresh agent on the runner's default agent" says, and none of the configuration block's keys sets their model or effort.
- **Runner.** The session's runner, Claude Code or Codex, runs both tiers, and no agent is started on the other runner (ADR 0063).
- Any combination of these models is chosen per step.
- A new combination is booked in the rulings with what decides it.
  - It is measured by the landing reports of the steps it ran: each agent's tokens, tool uses and time, whether the first report passed its bar, and the fixes at landing.
- The same skill runs a code tool, a research project or a manuscript.

## Resuming, and handing the plan over

The ledger is the whole handoff. An orchestrator may stop after any step, and another session continues from the files alone, under these rules:

- Nothing needed to continue lives only in a runner's memory, its transcript, its scratch folder or a machine-local temp file: every decision, ruling, path a step depends on, sharp edge and landing report is in the ledger folder of its plan in the main checkout.
- A step's commits are only the points another session resumes from: a stop (its open item and Step 0), the preparation commit, the dispatch entry once the builder's identity is in it, a repair round sent (its round brief and the round's entry), a send-back sent (its file), a step taken back out of main at its landing (its entry and Step 0), a choice taken under self-rule, a review of a choice, the landing, and a handover.
- Every other ledger record (a builder's report saved, the builder's usage under `builder_usage`, an answer given at a stop of `paper` or `grant`, the entry's `run`, a refuter report saved, a reviewer recorded, a ruling booked) is written to disk in the main checkout.
  - It is carried by the next of those commits of its plan.
- **The form of a commit.** Every commit the session makes on main names its paths, so that it records only what it names, whatever another skill has staged.
  - Each new or changed path is staged with `git add -- <path> ...`.
  - The commit is `git commit -m <message> -- <path> ...`, naming every path the commit records, a deleted path included.
- A resume-point commit carries the session's own records under its own plan's ledger folder, and the choices file when a choice of that plan changed it.
  - It holds only the paths the session itself wrote since the last one.
    - The brief and the brief-check report of a `/spec` waiting on its brief check are not among them (the `spec` skill's "Steps / The brief check" 1).
  - Another plan's records wait for that plan's next resume point.
  - A commit that names the choices file records the whole file, every plan's changes to it included, since the file is one for every plan.
- A ledger change the session did not make is listed by path.
  - It is left alone.
  - One on the `plan.md` or the state file of the plan a `/spec` run prepares a step of is a refusal of `/spec` (the `spec` skill's Steps 1).
    - The records of an interrupted `/spec` of that step are no such change: the run takes them over (the `spec` skill's "Steps / A `/spec` taken over").
- A session taking over reads the ledger in the working tree as well as at main's head, since a record not yet committed is on disk in the main checkout.
- Handing the plan over is a resume point.
- A session that stops, for a handover, a pause or its end, first commits the records it wrote since the last resume point, of every open plan, in the form above.
- A stop of one step blocks its own step and does not stop the session, so its resume-point commit carries the records of its own plan only.
- So a session taking over finds no uncommitted record of the session before it, other than the brief and the brief-check report of a waiting `/spec` (the `spec` skill's "Steps / The brief check" 1).
  - A ledger change it did not make is listed, as the bullets above say.
    - It is left alone, as the bullets above say.
- A plan's state file is rewritten before every step commit of that plan, so it describes that plan as of its own last resume point.
- A commit of one plan rewrites no other plan's state file.
- A dispatch in flight is recorded in the state file of its plan before the builder starts, so a new orchestrator can tell whether a builder is still running, finished, or died, before it does anything.

On resumption, the dispatch blocks are read this way:

- Every open plan's dispatch block is read for the count and the path comparison.
- Only the steps of the plans the invocation runs are resolved and worked.
- Another plan's running builder is left to the session that runs that plan.

For each step, a resolved block holds:

- A step whose `session_id` is `paper` or `grant` has no builder to look for, and its entry's key `run` (`references/paper-and-grant-steps.md`, "The key `run`") says where it stands:
  - No key `run`: the call has not been made yet, and the session makes it.
  - `ended`: the closing message stands in the report already. The rest of the report's section on that run is written when it is missing, and otherwise read, and the step goes on from there.
  - `working` or `waiting` after a compaction in the same session: the session reads the skill's `SKILL.md` and the run folder again and goes on with the run.
  - `working` or `waiting` found by another session: the run was cut off, and is started again as that page's "A run that was cut off" says.
- For any other step the builder is checked first, in the runner's agent listing of "Launching an agent", by its agent id in `session_id`.
- A builder still running is waited for.
- A finished builder resumes at the read of its report.
- A step at `landing: cherry-picking` is checked on main (`git status`, `git diff --cached`) before anything is applied again.
- A step at `landing: preparing` whose `brief_check` reads `"running: <agent id>"` and whose agent the runner still lists is a live `/spec` waiting on its brief check, and is waited for.
  - When that agent ends, its report is saved as "Launching an agent", the report, says, and the agent is never booked as dead, as the `spec` skill's "Steps / The brief check" 3 says.
  - When no `/spec` of the session is waiting on it, as after a compaction, the session then runs `/spec <entry> <step>` again, which takes the entry over (the `spec` skill's "Steps / A `/spec` taken over" 1).
- Any other step at `landing: preparing` is an interrupted `/spec`, one stopped by a compaction in the same session or one a session handed over after its handover commit.
  - It is resolved by running `/spec <entry> <step>` again, which takes over its dispatch entry.
  - The run goes on from where the interrupted run stopped, as the `spec` skill's "Steps / A `/spec` taken over" says.
- A step at `landing: backed-out` was taken back out of main by a red line at its landing.
  - Its worktree and its branches are kept.
  - It stays unticked in `plan.md`.
  - It is worked again as that step, its line keeping its tag, with no new ruling, unless its Step 0 records a second landing failure.
  - Its failure is in its Step 0 in `plan.md`.
- `/spec` of such a step saves its work as a patch and prepares it again from main's head, as the `spec` skill's "Steps / A step taken back out of main" says.
- A builder is dead when the runner's agent listing no longer shows it and no report arrived, by its completion notice under Claude Code or by its rollout's last assistant message under Codex.
- A builder is also dead when a later session does not find its agent id in its own listing and no report is at the dispatch block's `report` path in the worktree.
- A dead builder is reported to the user with the worktree's `git status --short` and the builder's last message when there is one.
- A fresh continuation builder takes over a dead builder's worktree when the user says so.
- The dead builder's record moves to `builders_before:` as "Launching an agent" says.

On every resumption, with a dispatch block or without one:

- A booking present in the working tree but not committed, with the step's files staged, is a landing interrupted before its commit, and is finished before anything else.
- A landed step whose worktree or branches are still there is named by its open item (the `land` skill's Stops row "A worktree that cannot be removed").
- The removal is run from that open item, on the worktree and branches it names, each only when it still exists.
  - The open item is then closed.
- After a compaction the next skill is invoked through the runner, as "Rules" says, and the compaction's summary of a skill's text never stands in for the skill.

## The review, earned

- Under `review: earned` the reviewer stage is decided per step from the landing reports of the builder's earlier steps and the diff, never from the builder's name.
- A small text step is reviewed once, as Steps 7 says.
- The reviewer runs on a builder's first step under this rule, and when any of the builder's last three landing reports shows a first report that did not pass the bar with at most one fix at landing.
- A manuscript or an application step is always reviewed, since no builder's record speaks for it.
- Whatever the record, the reviewer runs when the step's brief touches a public surface, a server module, a state layer or a wire shape.
- A failed bar puts the reviewer back for the builder's next three steps.
- The runs over the repair rounds follow `refute_after_repair`.
- Under `earned`, the runs over the repair rounds run only on a step whose first review ran.
- The landing report records which branch each step took.

## The recurring-findings pass

- The pass runs per plan: every tenth landed step of a plan, and at any pause of it, the orchestrator reads that plan's refuter reports written since that plan's last pass and groups their findings by cause.
- A cause that appears in three or more steps of that plan is booked in the open items, since the user rules on it unless `references/self-rule.md`, "Closing an open item", closes it, with the smallest change that would end it: a rule sentence in the rules file, or a change to the text that should have prevented it (a brief's wording, a skill's step, a standards page).
- For a rule already written that keeps being broken, what is proposed is a sharper sentence for the rule or a change to the text that should have prevented it.
- A check (a command in the verification list, or a script) is proposed under these limits:
  - It is proposed only for a fact a machine computes.
  - It comes after the rule sentence or the text change.
  - The proposal states what it computes.
- The user rules on each proposal whose change is a rule sentence in the rules file, a standards page or the shared rules, or a command added to the verification list, since such a proposal is kind 3 of `references/self-rule.md`, "The six kinds left open".
  - Under `self_rule: on`, any other proposal is closed as `references/self-rule.md`, "Closing an open item", says.

## Self-rule

- **Scope.** The section applies under `self_rule: on` in the configuration block, and to next-entry mode and to `/grill` and `/plan` run with `--self-rule`, where the `plan.yaml` found holds the keys, as `references/self-rule.md`, "Next-entry mode", says.
  - Otherwise, with `self_rule: off` or the key absent, every open item waits for the user, as "Stops" says.
- **The reference.** Under `self_rule: on`, and for the review of a choice, the session reads `references/self-rule.md`, which says which open items stay with the user, how the others are closed, how the choices file is kept and reviewed, and how next-entry mode runs.

## Two steps in flight

The orchestrator, still one, may have as many steps running at once as the limit allows, each through steps 3 to 9 on its own, across every open plan, under these rules:

- **The limit.** The plan configuration's `workers_at_once` is the most steps in flight at once, read at each pick and counted over the dispatch blocks of every open plan, which "What it reads" 1 defines for a call.
  - A step is in flight from the start of its `/spec`: its dispatch entry at `landing: preparing` counts toward the limit (the `spec` skill's Steps 1).
  - A step whose dispatch entry says that its run waits for the user (`run: ... waiting`) does not count toward the limit while it waits.
  - In the `projects:` form, the limit is the smallest `workers_at_once` among the projects that have an open plan.
  - A configuration block that holds a `workers_at_once` line is read as if the line were not there.
- Every rule below holds for a pair of steps from two plans as for a pair from one plan.
- Whether two steps can run at once is decided by how simply the second one's change lands on the first's, not by their paths alone.
- For each pair the orchestrator states what each changes in code the other reads or changes, and how the later landing takes it: nothing to merge, a mechanical rerun (a converter, a formatter, a generator), a hand merge of named functions, or a dependency that forces an order.
- A pair whose later landing needs more than a mechanical rerun or a hand merge of a few named functions runs in sequence.
- Each brief lists the paths its step writes under "Paths this step writes".
  - `/spec` compares the list with the briefs of the steps in flight of every open plan by reading them (the `spec` skill's Steps 5).
  - A step at `landing: preparing` is compared once its brief is written.
- While a `/spec` waits on its brief check, the session may run `/land`, `/refute` and another `/spec` for other steps, under the rules of the `spec` skill's "Steps / The brief check" 1.
- Two steps in flight may name the same file if and only if the orchestrator judges that merging them at landing is simple.
  - The orchestrator writes that judgment in the later step's dispatch entry as `shared_paths:`, naming each shared file, the other step's plan and step, and why the merge is simple.
  - With no shared file the key is left out.
- When the merge is not simple, the later step waits until the earlier one lands.
- No script checks that judgment.
- Two steps that change one manuscript or one application never run at once, whatever the judgment, and the runs of such steps are worked as `references/paper-and-grant-steps.md`, "Runs beside other work", says.
- A step that touches a configuration file or a rule file runs alone across all plans.
- Each step has its own worktree, base, builder, reviewer, rounds and dispatch entry.
- Each step is prepared, built and reviewed under its own plan's configuration block: worker, reviewer, efforts, review cadence and repair rounds.
- A later step is dispatched only after the earlier one's launch commit (Steps 4), whichever plan each belongs to, so its base holds the earlier brief and dispatch entry.
- Landings are one at a time across all plans, in the order the steps are verified.
  - A later one lands on the head the earlier left, its whole diff read again there.
  - A landing runs from its cherry-pick to its commit before any other commit or skill, as the `land` skill's Rules say.
- A file both steps changed means the later step goes back through step 6 on the new head before it lands.

## Launching an agent

This section states how every agent of every skill is started, under each runner. A skill that starts an agent names this section, and states only which agent it starts, on which configuration key, with which prompt, and what it records.

### The runner check

- The runner check comes first: before the first agent of a run starts, the session runs `env | grep -E '^(CLAUDECODE|CODEX_THREAD_ID)='` once, which prints each of the two variables that is set, with its value.
- `CODEX_THREAD_ID` set and `CLAUDECODE` unset is Codex.
- `CLAUDECODE` set and `CODEX_THREAD_ID` unset is Claude Code.
- A variable set to the empty string counts as unset.
- Both set, or neither, is the refusal "The runner is not known" ("Stops"), and no agent starts.
  - The refusal names the two variables.
  - It says how to start the session without the other runner's variable, such as `env -u CLAUDECODE -u CLAUDE_CODE_ENTRYPOINT codex` for a Codex session started from a Claude Code shell, since Codex keeps the variables of the shell it starts in, and `env -u CODEX_THREAD_ID claude` for a Claude Code session started from a Codex shell.
- The session's runner runs every agent the session starts, and no agent is started on the other runner (ADR 0063).

### An effort agent

An effort agent is a builder, a reviewer, a brief-check agent, a diagnosis agent or a lookup agent of `grill`. It is started on the effort agent `ordo-<level>` of the level its configuration key names, `high` when the configuration block has no such key, on the model its key names.

- **The configuration read.** It comes right after the runner check, before the first effort agent starts.
  - Under the flat form, the session reads the five keys `worker`, `worker_effort`, `reviewer`, `reviewer_effort` and `repair_reviewer` as they stand, and the prefix of `worker`, `reviewer` and `repair_reviewer` names the session's runner, as `claude:<model>` or `codex:<model>`.
  - Under the block form, the session reads the five keys of its own runner's block, `claude:` or `codex:`, the models written without a prefix (ADR 0064).
  - A flat form whose prefix names the other runner is the refusal "The configuration names another runner" ("Stops"), naming the runner the file is fixed to.
  - A block form without the session's block is the same refusal, naming the missing block.
- **The effort variable.** Under Claude Code, before the first effort agent starts, the session checks that `CLAUDE_CODE_EFFORT_LEVEL` is unset: `printenv CLAUDE_CODE_EFFORT_LEVEL` exits 1.
  - A variable that is set is the refusal "The configured effort cannot apply" ("Stops"), since it runs every agent at its level whatever the definition says, and no effort agent starts.
  - Under Codex there is no such check: the level comes from the start's `reasoning_effort` and the agent file's `model_reasoning_effort`.
- **The listing of the effort agent.** Before the first effort agent starts, the session checks that the runner lists `ordo-<level>` for each level it will start.
  - Under Claude Code, the effort agent is among the runner's agent types.
  - Under Codex, the effort agent is among the agent types the description of `spawn_agent`'s `agent_type` parameter lists, and the tool offers the parameters `agent_type`, `model` and `reasoning_effort`.
  - A missing effort agent, or under Codex a missing parameter, is no refusal: the agent is started with the warning below.
- **The start.**
  - Under Claude Code, the Agent tool, with `subagent_type: ordo-<level>`, the model the configuration names and the prompt.
  - Under Codex, `spawn_agent` with `agent_type: "ordo-<level>"`, `model` the configured model, `reasoning_effort` the configured level, `fork_turns: "none"`, the prompt as `message`, and the task name below as `task_name`.
  - The agent runs in the background, and the runner tracks it.
  - It works under the runner's own permission settings.
- **The task name, under Codex.** It is `<role>_<entry>_<step>_<n>`, which no other agent of the session holds.
  - Each part is written in lowercase letters, digits and underscores, any other character written as `_`.
  - `<role>` is one of `builder`, `reviewer`, `brief_check`, `diagnosis` and `lookup`, or the role name the skill gives its agent.
  - `<n>` is the lowest number from 1 for which no rollout of the session has the `agent_path` `/root/<task_name>`.
- **The warning.** When the runner lists no `ordo-<level>`, or under Codex the tool offers no `agent_type`, `model` or `reasoning_effort` parameter, the session prints a warning as plain text and starts the agent all the same.
  - The warning names the missing agent or parameter.
  - The warning says that the agent follows the session: under Claude Code it starts on the runner's default agent with no model named and no effort set, and under Codex it starts without the missing parameters.
  - The warning says that the configured model and effort are therefore not applied.
  - Such an agent's served model is read and recorded as for any agent.
  - Such an agent is not held to the configured model, and the stop "A model other than the configured one" is not raised for it.
- **The agent id.**
  - Under Claude Code, the agent id the Agent tool returns.
  - Under Codex, the subagent's thread id, read from its rollout: the one file under `$CODEX_HOME/sessions`, or `~/.codex/sessions` when `CODEX_HOME` is unset, whose `session_meta` has `parent_thread_id` equal to the session's `CODEX_THREAD_ID` and `agent_path` `/root/<task_name>`.
  - Under Codex, no such file, or more than one, is the refusal "No rollout of the agent" ("Stops"), naming the task name and the files found.
  - A Codex session resumed with `codex exec resume` keeps its thread id.
- **The task name of a recorded agent, under Codex.** The ledger records the agent id, the thread id. The task name of a recorded agent is read from its rollout, the file `rollout-*-<agent id>.jsonl` under the sessions root: it is the `agent_path` of the file's `session_meta` without the `/root/` in front. The listing and the stop below use that task name.
- **The served model.** Right after the start, the session reads the model the runner served the agent from the runner's own record of the agent, and the skill records it beside the agent id as `<agent id> (<served model>)`.
  - Under Claude Code, the record is the agent's transcript, `subagents/agent-<agent id>.jsonl` in the session's folder under `~/.claude/projects/`, or under `$CLAUDE_CONFIG_DIR/projects/` when that variable is set, and the served model is the `model` field of its assistant entries.
  - Under Codex, the record is the agent's rollout, and the served model is each `turn_context.payload.model` of it. A rollout writes its `session_meta`, a `task_started` record and several messages before its first `turn_context`, so the session waits until the rollout holds its first `turn_context` and reads the served model there, then again at each later turn.
  - The same read runs when the agent is resumed.
- **The stop on another model.** For an agent started as an effort agent, a served model that is not the configured one is the stop "A model other than the configured one" ("Stops"): the agent is stopped through the runner's stop tool, and nothing it wrote is used.
  - Under Codex, the stop is raised when the model of any turn is not the configured one.
- **A replaced builder.** A builder that is replaced keeps its record: its agent id and served model move to the dispatch entry's `builders_before:` key, one after another.
  - A builder stopped for another model is recorded as `<agent id> (<served model>, stopped)`.
  - A dead builder is recorded as `<agent id> (<served model>, dead)`.
  - `session_id` takes the new builder.
- **The wait.**
  - Under Claude Code, the runner reports when the agent ends, in its completion notice.
  - Under Codex, `wait_agent` on the agent.
- **The resume.** A repair round, a send-back or a cases ruling resumes the agent on its agent id with the message.
  - Under Claude Code, the runner's message tool.
  - Under Codex, `followup_task`, which gives an existing agent a new task and starts its turn when it is idle; `send_message` starts no turn.
  - A skill that resumes an agent it started earlier in the run can resume it under Claude Code while the runner's agent listing shows it.
  - Under Codex, such an agent can be resumed while `list_agents` gives its task name with the status `running`, `pending_init`, `completed` or `interrupted`, since `followup_task` resumes a completed or interrupted agent.
  - An agent that can no longer be resumed is gone.
- **The stop.**
  - Under Claude Code, the runner's stop tool on the agent id.
  - Under Codex, `interrupt_agent` with the agent's task name, read from its rollout as above, as `target`.
- **The listing.** The session tells whether an agent is still running from the runner's agent listing.
  - Under Claude Code, the runner's own agent listing.
  - Under Codex, `list_agents`, which lists the agents of the session's tree by task name with a status, and keeps an agent that ended.
  - Under Codex, the runner's agent listing shows a recorded agent, and the agent is listed, only while `list_agents` gives its task name, read from its rollout as above, with the status `running` or `pending_init`.
  - Under Codex, the runner's agent listing no longer shows an agent whose task name `list_agents` gives with the status `completed`, `interrupted` or `errored`, or does not give at all, and the agent is no longer listed.
- **The report.** The agent's report is read from the file its prompt names.
  - Under Claude Code, an agent that wrote no report file gives its report as the final message its completion notice carries.
  - Under Codex, `wait_agent` returns no content, so an agent that wrote no report file gives its report as the last assistant message of its rollout.
- **The usage.** The skill that records an agent writes its tokens, tool uses and time.
  - Under Claude Code, from the agent's completion notice.
  - Under Codex, from its rollout: the tokens are the last `token_count` record's `total_token_usage`, `input_tokens` and `output_tokens`, with `cached_input_tokens` named beside them; the tool uses are the count of `function_call` and `custom_tool_call` records; the time is the sum of the `duration_ms` of every `task_complete` record.
  - Under Codex, a rollout with no `task_complete` record gives the time from its first record's timestamp to its last, and the usage says so.
  - After a resume, under Claude Code the completion notice of the resume is added to the agent's usage record.
  - After a resume, under Codex the agent keeps one rollout, so its reading is the agent's whole usage since its start: the reading replaces the agent's usage record and is never added to it.

### A fresh agent on the runner's default agent

The agents of `writing`, `code-comments`, `codebase-design`, `referee`, `submit`, `paper-review-panel`, `paper`, `grant` and `researcher` are fresh agents on the runner's default agent, with the runner's defaults.

- The runner check of this section comes first; there is no configuration read and no effort variable check.
- **The start.**
  - Under Claude Code, the Agent tool with `subagent_type: general-purpose`, with no model and no effort.
  - Under Codex, `spawn_agent` with `agent_type: "default"`, `fork_turns: "none"` and the prompt as `message`, with no `model` and no `reasoning_effort`, so the agent starts without the parent's history; its `task_name` is written as the task name of an effort agent, with the skill's role name.
- Where the skill records the served model, it is read as for an effort agent.
- The wait, the resume, the stop, the report and the usage are as for an effort agent.

## What earns a step of its own

- A step is a part of the entry, as the `plan` skill's Steps 2 says.
- New work goes by its reason, listed below.
- **A finding inside the step's part.** It is sent back in the step's repair rounds, as Steps 8 says.
- **A fix in a file another step holds.** It is made at that step's landing.
- **The work the last round leaves undone inside the part.**
  - Small work is fixed at landing.
  - Other work is an open item, and a new step for it needs a reason of this list.
- **A ruling on a part not yet built.** It rewrites that step's line and brief, the line ending with `(ruling <name>)`, and adds no step.
- **A fix of what a run or a review of a step found, followed by that check again.** It is a repair round of that step, counted against the round cap ("Rules"), and never a new step.
  - When the cap is spent, the failure goes to the user as an open item on the approach, by "Stops".
  - No option of that open item offers more rounds, or a step that fixes and runs the check again.
- **A part the entry needs that no step builds, or a landed part found wrong or short.** It is a new step, a line ending with `(ruling <name>)`.
- **Work outside the entry's goal.** It is a new roadmap entry through `/roadmap add` and never a step of this plan.
- **A finding that changes a public shape or an established decision.** It is an open item, by "Stops".
- A new step and a new roadmap entry each need a ruling of the user or, under `self_rule: on`, a choice `references/self-rule.md`, "Closing an open item", books.
- The line of a new or rewritten step for manuscript or application text carries its `call:`, as `references/paper-and-grant-steps.md`, "The step line and the call", says.
- `/spec` refuses a step line without its tag.
- A report that asks for a step names the reason of this list that applies.

## Reports

- A position line belongs to one plan: the roadmap entry with its title, the plan step being worked as "step n of m" with its name, and the next step, in the form "Roadmap entry <n> (<title>). Plan step <k> of <m>: <step name>. Next: step <k+1>, <step name>."
  - A plan a pause holds ends its position line with "Next: PAUSED, until <the user> says otherwise." in place of the next step.
  - A plan whose step being worked is the closing takes the form "Roadmap entry <n> (<title>). Plan step <m> of <m>: the closing. Next: <the closing's next part>."
    - `<the closing's next part>` is one of:
      - the closing report;
      - the roadmap diff of `/roadmap done <n>`, for the user's approval;
      - the tag and the pin, for the user's approval, where the plan's rulings set them;
      - the move of the folder to `<archive_root>/`.
  - A plan whose folder has moved to `<archive_root>/` is not open and has no position line.
- The orchestrator's report opens with a line naming anything NOT DONE, or saying that everything is done.
  - Then come one position line per open plan, in the roadmap's order, each followed by that plan's open items verbatim.
  - Then come the steps landed since the loop began, grouped by plan, each with the path of its landing report.
  - Under `self_rule: on`, then come the choices taken since the loop began, by `C<n>` and heading.
- The landing report stays one per step, in its plan's ledger, and opens with its own plan's position line, in the order the `land` skill's Steps 11 gives.
- A builder's report keeps the shape of the repository's change standard.
- In the landing report, the state file's open items follow the position line, verbatim.
- The open items hold only what the user must rule on: a stop, and a proposal of the recurring-findings pass.
- A finding that is neither closed in the repair rounds nor fixed at landing is an open item, which goes where "What earns a step of its own" says.
- The other list, the closed one, is the log of what was raised and how it ended.
  - No report carries it.
- The orchestrator's report ends with a DONE / NOT DONE table, one row per step landed or stopped since the loop began.
  - Each row names the landing report and the command it quotes, or the open item that proves it.

## Usage

- The landing report states each agent's tokens, tool uses and time, read as "Launching an agent", the usage, says.
- The closing report holds the cost script's output, or the sentence that the plan started no agent, as the `plan` skill's Steps 2 says.
- A person runs the cost script by hand on any ledger folder, open or archived, as `python3 <this skill's folder>/templates/plan_cost.py <ledger folder> [<transcript root> [<codex sessions root>]]`.
- The script prices a Claude Code agent from its transcript and a Codex agent from its rollout, by the file it finds for the agent's id, as its head comment says.
- For a Claude Code agent, the script finds the response bodies in the folder `OTEL_LOG_RAW_API_BODIES` names, from its environment or else from the `env` key of Claude Code's settings files, as its head comment says.
  - With no such folder, the script prices from the transcripts and marks every Claude Code agent's cost as a lower bound.
- A Codex agent's cost is exact, except for a request with a cache write, which the script prices at the 30-minute write price and marks as a lower bound.

## The pace when a deadline is set

When the user sets a time by which no agent may run, the loop keeps a night rule and writes it into the state file of every open plan:

- The cut-off holds every agent of the session, whichever plan it works for.
- A builder is dispatched, or a run of `paper` or `grant` started, only while the longest step so far still fits before the cut-off.
- A reviewer or a repair round is dispatched only while its usual length fits before the cut-off.
- At the cut-off anything still running is stopped.
  - Its worktree is kept.
  - Each open plan's state file is rewritten with what was in flight.
  - Every open plan is paused.
- A one-shot wake-up at the cut-off does the stopping when the runner offers one.

## Stops

The table holds eight kinds of stop, each for a decision for the user, and five refusals, the last five rows, each of which names its cause and leaves no open item:

| Stop | When | What it shows | What resumes it |
|---|---|---|---|
| A shape nobody named | A user-visible shape nothing names | The stop message, below | The user's ruling |
| A wrong premise | A premise found wrong that the plan cannot absorb | The stop message, below | The user's ruling |
| A red check | A red check no fix within the plan covers | The stop message, below | The user's ruling |
| A rule clash | A contradiction between two established rules or decisions, an ADR among them, except a ruling of the user that replaces a bullet ending "(self-rule)", which is no clash | The stop message, below | The user's ruling |
| A finding that is the user's | A finding that changes a public shape or an established decision; or one that neither the repair rounds nor a fix at landing close (a finding outside the step's part, work the last round left undone, a report still unfinished after its send-back, a changed view not fixed at landing), which goes where "What earns a step of its own" says, by a ruling of the user or, under `self_rule: on`, a choice `references/self-rule.md`, "Closing an open item", books | The stop message, below | The user's ruling |
| The roadmap diff | The closing step's `/roadmap done`, which shows its diff of the roadmap | The diff, in the stop message | The user's approval of the diff |
| A model other than the configured one | The runner served a builder, a reviewer, a brief-check agent or a diagnosis agent launched as an effort agent a model that is not the configured one: a different model family, or an older version than the newest the configured alias names in the runner's model list ("Launching an agent") | The stop message, below, with the configured value, the served model and the runner's version | The user's ruling |
| A stop of `paper` or `grant` that waits | A run of a manuscript or an application step stops, and `references/paper-and-grant-steps.md`, "The answers", leaves the answer to the user | The stop as the skill shows it, word for word, with the skill's own reply form | The user's reply, given to the skill, whose run goes on |
| No configuration | A refusal: no `plan.yaml` is in the folder the call names or in the three places at the repository root ("What it reads" 1); a path of that file refused as `/plan`'s Stops row "A path refused" says is refused here too, and that row says what the refusal shows and what resumes it, with this skill's call in place of `/plan` | The places looked in, and `/ordo-init` | `/ordo-init`, then the invocation again |
| The configured effort cannot apply | A refusal (Steps 1): under Claude Code, the effort variable check of "Launching an agent" finds the variable set | The variable's value | The variable unset, then a new session |
| The runner is not known | A refusal (Steps 1): the runner check of "Launching an agent" finds both runners or neither | The two variables the check reads, and how to start the session without the other runner's, as that section says | A session started on one runner, then the invocation again |
| The configuration names another runner | A refusal (Steps 1): the configuration read of "Launching an agent" finds a flat form fixed to the other runner, or a block form without the session's block | The runner the file is fixed to, or the missing block | The plan configuration changed, or the session started on the runner it names, then the invocation again |
| No rollout of the agent | A refusal, under Codex: the agent id of "Launching an agent" finds no rollout of the agent, or more than one | The task name and the files found | The rollouts put right, then the invocation again |

- Fixing a defect in what the user asked for is never a stop, whatever the fix makes visible.
- A stop is booked in the state file's open items the moment it is raised, and under the step's Step 0 in `plan.md`.
  - Under `self_rule: on`, a stop that `references/self-rule.md`, "The six kinds left open", does not leave open, and that is not one of the stops its "The counts" names, is then closed as its "Closing an open item" says.
- The ledger files of the step's plan that the session wrote are then committed as a resume point, in the form "Resuming, and handing the plan over" states, so the stop survives the session.
- A ruling that adds or splits a step is booked as the `spec` skill's "Steps / A ruling" says: the new line in the step list ends with `(ruling <name>)`, naming the ruling's line in the Rulings section.
- A stop is repeated in every report until the user has ruled, or, under `self_rule: on`, until the orchestrator closes it as `references/self-rule.md`, "Closing an open item", says.
- The stop message of every row but "A stop of `paper` or `grant` that waits" is plain text in the report: an open item with its options inside the written rules, the pros and cons of each, and one recommendation with its reasons.
  - No stop, that row's included, goes through a question-box or multiple-choice tool.
  - An open item that offers options is raised only when each option costs something the user would weigh.
  - Each option meets every wish the user has stated, and an option that drops one is not offered.
  - Each option states in full every approval it would need later whose content exists when the option is written, such as a change to the configuration or the verification list.
  - The user's ruling on the item then approves those approvals too, with no second stop.
  - An approval of work not yet done when the option is written, such as the user's reading of a page a step will write, stays a stop of its own.
  - The option names that stop.
  - An option that runs a skill with an approval stop (`/plan`, `/roadmap`, `/ordo-init` or `/grill`) states the change in full, as that skill's text says a quoted ruling must state it, or names that skill's approval stop as a stop of its own.
  - After the user's ruling on an option that states the change, the session books the ruling as the `spec` skill's "Steps / A ruling" says.
  - It then runs the skill with `--ruling <ledger file> "<name>"`.
- A pause the user asks for holds every open plan unless the user names the plans it holds.
  - It holds until the user lifts it.
  - It is written in the position line of each plan it holds ("Reports").

## Anti-patterns

| Anti-pattern | Why it fails | Do instead |
|---|---|---|
| Relaunching a dead builder silently | Its partial work in the worktree is lost without the user knowing | Report it as "Resuming, and handing the plan over" says; a continuation builder takes over the worktree when the user says so |
| Sending a finding that changes a public shape or an established decision back to the builder | The builder then takes a decision for the user | Raise it as a stop |
| Raising a finding inside the step's part as a stop, or as a step of its own | The part is left unfinished, and the step list grows by a step per finding | Send it back in the repair rounds, as Steps 8 says |
| Handing a miss inside the step's part back as a gap in a report | The work the user asked for is left undone | Send an unfinished report back to the same builder before any review, as Steps 6 says; close a miss the review finds in the repair rounds or at landing, or raise it to the user as an open item, by "Stops" |
| Minting a step because the work is inconvenient now | The open step does not end what it exists to end | Widen the open step's path list; see "What earns a step of its own" |
| An option that breaks a written rule, in a stop | The user is asked to weigh something that is not allowed | Leave it out; do not mention it |
| Proposing a check for a recurring cause that is a matter of judgment | A script's output then stands in for a judgment that is made by reading | Propose a rule sentence or a change to the text that should have prevented it, and a check only for a fact a machine computes, as "The recurring-findings pass" says |
| Changing the rules file without the user's ruling | The builders then work under rules the user did not set | Book the proposal in the open items and wait for the ruling |
| Narrating wrong turns taken and backed out | The report no longer says what is true now | State the end state |
| Stating a measurement not taken | The number is a guess presented as a fact | Name the command behind each number, or leave the number out |
| Presenting partial work as complete | The user acts on work that is not there | Put anything NOT DONE first |
| Offering the user another repair round beyond the cap | The cap is a rule the user's yes does not extend, and the extra round only moves work that belongs to the user's ruling on an open item | Land the step with its small fixes and raise the rest as open items, as the round cap and the two bullets after it in "Rules" say |

## Rules

- The skill carries no project name, since that is in the plan configuration and the ledger.
  - The models it names are those in "The two tiers, and the models".
- A fix of a defect in delivered work needs no yes.
- The round cap: a step gets at most `repair_rounds` repair rounds, and one more only when the delta leaves a verification command red or an acceptance item of the brief unbuilt and the fix is too large for landing.
  - A new finding of a review never earns that round.
  - The user's yes never extends the cap.
  - No ruling adds a step that does what a repair round does: a fix of what a run or a review of a step found, followed by that check again.
- Nothing in the loop repeats without a count:
  - a full step gets one brief check (the `spec` skill's "Steps / The brief check" 4), the repair rounds of the round cap, one refutation before the first round and one over each round;
  - a small text step gets one refutation, no brief check and no repair round;
  - each report of a builder, the first one and each round's reply, gets at most one send-back (Steps 6 and 8);
  - a manuscript or an application step gets at most one further run in place of the send-back, one run per repair round, one run for the small fixes and one conversion run (`references/paper-and-grant-steps.md`, "A run");
  - every step gets two stops before its build (the `spec` skill's "Steps / A stop" 3) and one return out of main (the `land` skill's Steps 6).
- A step that cannot go on within those counts stops for the user by "Stops", and the loop moves to the next step.
- After its last round a step lands.
  - Its small findings, the last review's included, are fixed at landing, and those of a manuscript or an application step by a run before the landing starts (Steps 9).
- Everything else that the rounds left undone, or that lies outside the step's part, is raised to the user as an open item, by "Stops".
  - It is never sent back to the builder.
  - It goes where "What earns a step of its own" says.
- Every skill the orchestrator invokes (`/spec`, `/refute`, `/land`, `/paper` for a manuscript step and `/grant` for an application step, `/roadmap` at the closing, `/grill <entry> --self-rule` and `/plan <entry> --self-rule` in next-entry mode, and `/plan`, `/roadmap`, `/ordo-init` or `/grill` run under a quoted ruling) is invoked through the runner every time, after a compaction too, and never carried out from remembered text.
