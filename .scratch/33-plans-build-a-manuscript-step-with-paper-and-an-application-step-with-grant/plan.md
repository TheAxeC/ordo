# Plan: 33. Plans build a manuscript step with paper and an application step with grant

Execution ledger for [entry 33 of the roadmap](../../docs/roadmap.md). One bullet is one step: a part of the entry. A step is built by one dispatch of its executor (a builder agent by default), or run by the orchestrator without an agent (marked). A step is ticked only after its verification commands ran and the whole diff was read; the commands are in `orchestrator-state.md`, and nothing is ticked on inspection. The green checkmark is this file's status vocabulary; everything else in this folder is ASCII. Read `orchestrator-state.md` first after any context compaction.

## Goal

`plan-orchestration` builds a step whose deliverable is manuscript content through `paper` and a step whose deliverable is grant-application content through `grant`, in place of academic-paper, which Ordo does not ship, and no step mixes such text with other work. The step line names the one call the step makes, with its mode, and the brief hands the skill that call, its input files and the answers to its questions. With self-rule off, the questions that can be foreseen go to the user in one stop before the build and every later stop goes to the user; with self-rule on, the orchestrator answers the skill's stops and waits for the user in the cases ADR 0068 names. A finding of `/refute`, and a small fix before the landing, is repaired through the same skill, and the session writes the step's report from the skill's run and records the agents it started. Every text and figure these rules reach says the same: `plan-orchestration` with its self-rule page and a page with the table of stops, `plan` with its state file template, `spec` with its brief template, `refute`, `land`, `ordo-help`, the plan terms, the glossary, the figures whose labels change and the README's description of them.

## Gate

At the closing on main, `grep -rn 'academic-paper' skills/orchestration skills/ordo docs/glossary.md docs/figures/gen_figures.py docs/figures/orchestration` prints nothing, and `grep -n 'academic-paper' README.md` prints only the paragraph that names the sources of the academic skills. On a release candidate pinned with `utils/pin.sh <tag>`, a separate agent runs `/plan-orchestration` once on a scratch repository with two plans of one building step each, its stops answered by the orchestrating session: the revision of a small made-up manuscript for given comments, with self-rule on, and the revision of a small made-up grant application for given comments, with self-rule off. The user reads the transcript and accepts that the first step was built by an invocation of `/paper` and the second by one of `/grant`, each with the call its step line names; that each stop the two skills reached was handled as the plan skills say and its answer stands in the step's report; that any repair or small fix of the text went through the skill and none was made by hand; that each step has its report and its review; and that both landed on the scratch repository's main. `sh skills/orchestration/land/templates/checks.sh <state file>` prints `checks: <n> commands passed`.

- The gate: could this pass without the goal being reached? No: the run shows both skills building, stopping, reporting and landing under a plan, judged by the user from the transcript, and the searches show that the old name is gone. A repair, when the reviews find nothing, and each skill under the other self-rule setting rest on the reading of step 1. Is it checked once, on the finished work? Yes.
- Step 1: could this pass without the goal being reached? No: `/refute` reads each rule against rulings D1 to D11, and the user reads the table that decides what is answered without them; that the rules work in a run is step 2's part.
- Step 1a: could this pass without the goal being reached? No: the search shows the old executor is gone from the three files, and the user reads the figure.
- Step 2: could this pass without the goal being reached? No: a step built by hand, a stop answered against the table or a text edited outside the skill shows in the transcript the user reads.
- Step 2a: could this pass without the goal being reached? No: the reading gives one answer for each of the two briefs, and the user reads the page at the closing.

## Steps, in execution order

- [x] 1 the rules of a manuscript step and an application step, in every text and figure they reach: the executors `paper` and `grant` in place of academic-paper, the step line that names its one call and the stop on a mixed step, the brief's section "The call" with the input file `/spec` writes, the early questions and the later stops with self-rule off, the table of the orchestrator's answers and of the cases that wait with self-rule on, the repair round and the small fix through the skill, the step's report and the skill's agents in the Agents section, with the glossary, the figures and the README; the check: `/refute` gives every item of the brief as met, the gate's two searches print what the gate says, both figure scripts run again leave `git status --short docs/figures` with no change, the verify list passes on main, and the user reads the page with the table of stops and accepts it (1 commit) (approved)
  - Booking (2026-12-24): landed on main, 21 files changed, 953 insertions(+), 364 deletions(-) against base 69e82dba. The executors `paper` and `grant` replace `academic-paper` in `plan-orchestration` 11.0.0, `plan` 8.0.0, `spec` 9.0.0, `land` 7.0.0, `refute` 6.2.0, `diagnose` 3.2.0, `ordo-help` 5.4.0 and `ordo-init` 7.2.0, with the new page `skills/orchestration/plan-orchestration/references/paper-and-grant-steps.md`, the glossary, four figures and the README. The first report did not pass its bar: the first review found 14 Spec, one Proof and two Standards findings, closed in round 1 except Spec 6. The run over round 1 found four Spec, one Proof and one Standards finding, all fixed at landing, which also closed Spec 6. No finding lies outside the brief. The plan's verify list did not change. Verification on main: `checks: 17 commands passed` at the cherry-pick, and the 17 commands again after the fixes, run through `checks.sh` in four parts that all passed. No look (`look` is empty) and no A/B (`bench` is empty). The user's reading of the page with the table of stops is due at the closing. Usage: builder ab62c257d36a70b9a 328359 tokens, 96 tool uses, 19.1 minutes (the build 217879, 73, 13.3; round 1 110480, 23, 5.8); brief check aecd4b41fb728335e 317025 tokens, 39 tool uses, 4.2 minutes; reviewer a6abb1565c68b3b1e 131959 tokens, 47 tool uses, 24.8 minutes; reviewer over round 1 a9a4ee73204cbe76a 312041 tokens, 59 tool uses, 6.2 minutes.
- [x] 1a the research hub: the executor text of `research-hub/hubs/main/docs/AGENT-APPROACH.md`, `plan_loop_svg` or the function that draws it in `research-hub/hubs/main/docs/figures/gen_figures.py`, and `research-hub/hubs/main/docs/figures/plan-loop.svg`, brought to the text step 1 landed, with no other figure changed and a commit of its own in that repository; the check: `grep -rn 'academic-paper'` over those three files prints no line that names it as an executor, and the user reads the redrawn figure and accepts it (1 commit in `research-hub`) (ruling The research hub)
  - Booking (2026-12-24): landed as commit 854d1138e on the main branch of `research-hub`, 3 files changed, 57 insertions(+), 51 deletions(-), not pushed. Lines 11, 86 and 134 of the page and five labels of the plan figure say that `paper` or `grant` builds and repairs a manuscript or an application step, in a run the session makes itself, and that the text of such a step is never fixed on main. The box "a refusal" now says for every step that a red line no fix inside the brief closes takes the step back out of main. The first report did not pass its bar: the first review found two Standards findings, closed in round 1 except for a part of the second. The run over round 1 found one Proof and three Standards findings, all fixed at landing. One matter lies outside the ruling, open item A. The plan's verify list did not change. Verification: in the hub, the generator exits 0 and changes no other figure, `grep -rn 'academic-paper' hubs/main/docs` prints nothing, and the other uncommitted changes there stand as they stood; on Ordo's main, `checks: 17 commands passed`. No look (`look` is empty) and no A/B (`bench` is empty). The user's reading of the figure is due at the closing. Usage: builder ab457ca4e5100afa8 331904 tokens, 29 tool uses, 3.2 minutes (the build 152289, 22, 2.1; round 1 179615, 7, 1.1); brief check a10a5858b86759ed3 232076 tokens, 41 tool uses, 2.9 minutes; reviewer ac490d128d1820435 175622 tokens, 24 tool uses, 2.5 minutes; reviewer over round 1 a6f299255eb5cc7c9 156928 tokens, 25 tool uses, 2.0 minutes.
- 2 the gate's run: `v12.0.0-rc.1` tagged on main and pinned with `utils/pin.sh v12.0.0-rc.1`, then one run of `/plan-orchestration` by a separate agent on a scratch repository with the two made-up plans, the manuscript plan with self-rule on and the application plan with it off, its stops answered by the orchestrating session; the check: the user reads the transcript against the gate and accepts it (1 commit; orchestrator, no agent) (approved)
- 2a the reply to a closing review under a brief that keeps sentences: in `skills/orchestration/plan-orchestration/references/paper-and-grant-steps.md`, "The stops of `paper`", the row "The reply to the closing review", which the row "The writing findings" of `grant` points at, also leaves out the findings whose fix changes a sentence the brief keeps as it is; the check: the two rows are read against the brief and the nine findings of the gate's run and give the answer `1`, and against a brief that keeps no sentence and give every finding whose fix changes no claim, result number or citation (1 commit) (ruling B)
- 3 the closing: the closing report written (the cost script's output, or that the plan started no agent), the roadmap entry ticked with the gate's output, this folder moved to the archive (orchestrator, no agent) (approved)

### Step 0 of step 2

- Open item B (2026-12-24, raised by the gate's run). The closing review of `paper`, and the writing findings of `grant`, under self-rule: two texts give the session two answers, and no rule says which holds.
  - What the run showed: in the gate's run the page `skills/orchestration/plan-orchestration/references/paper-and-grant-steps.md`, "The stops of `paper`", row "The reply to the closing review", told the session to apply every finding whose fix changes no claim, result number or citation. The step's brief said that the text changes only where a comment asks for it or where an answer makes another sentence wrong. Five findings met the page's row, and four of them were on sentences the brief kept. The session applied the one that met both texts and did not name the clash.
  - What goes wrong: a coauthor sends five comments, and under the page's row the revision also changes the tense of two sections and joins paragraphs that nobody commented on, so the coauthor has to read the whole paper again. Another session can follow the page where this one followed the brief, so the owner cannot tell from the rules what will come back.
  - A. The brief wins. The row leaves out, beside the findings whose fix changes a claim, those whose fix changes a sentence the brief keeps as it is. For: a revision for given comments stays inside them, and a step whose brief sets no such limit, such as a full draft, still gets every finding applied. Against: older sentences keep their breaks of the writing rules, which the report then names.
  - B. The page wins. The row says that it holds whatever the brief says of the rest of the text. For: the whole text comes nearer to the writing rules. Against: it changes sentences the user asked to keep, and `/refute` then reads those changes as ones no item of the brief asks for.
  - C. Leave the page as it is. For: nothing changes. Against: the next session has the same two answers. This is the lazy option.
  - Recommendation: A, since the brief carries what the user asked for, and the skill's own findings are advice on it.
  - Taken: A, under self-rule, C166.

## Could run in parallel

- 1a with 2, both after 1: step 2 runs the text step 1 lands, and step 1a changes another repository.

## Rulings (2026-12-24)

- D1 The names of the two executors (2026-12-24): A, two values, `paper` for a step whose deliverable is manuscript content and `grant` for a step whose deliverable is grant-application content, the kind of deliverable deciding which one applies, and the orchestrating session invoking the skill (the user).
- D2 A step that mixes manuscript or application text with other work (2026-12-24): A, never mixed: `/plan` drafts them as separate steps, and `/spec` stops on a mixed step and proposes the split (the user).
- D3 Where a step names its call (2026-12-24): A, in the step line, one call per step, approved with the step list, `/spec` checking that the mode and the files exist (the user).
- D4 How the brief reaches the skill (2026-12-24): A, a brief section "The call" with the exact call, the input files and the answers to the questions the skill will ask; a requirement missing from the user's input file goes into an input file `/spec` writes in the ledger in the form the mode reads; the brief names the manuscript prose standard for `/refute` (the user).
- D5 The skill's stops with self-rule off (2026-12-24): A, `/spec` puts the questions it can foresee to the user in one stop before the build, and each later stop reaches the user as the skill shows it, only that step waiting (the user).
- D6 The skill's stops with self-rule on (2026-12-24): A, the orchestrator answers each stop by a table and waits for the user when a fact only the user has is missing, a claim would be dropped or weakened, a Critical review issue is left, a funder config needs approval, a file the run did not write would be replaced, or the same stop comes back after its one retry; the step's report lists every answer, and an answer that chose between different texts also goes to the choices file (the user).
- D8 Small fixes after the last review (2026-12-24): A, made in the step's worktree before `/land` starts, with one `/paper edit` or `/grant revise` run, read by the session and counted as a fix at landing; a check that then fails on main because of the text takes the step back out as the rules allow once (the user).
- D9 The step's report and its agents (2026-12-24): A, the session writes the step's report from the run, with one row per item of the brief, the answers given at stops, the skill's closing message in full and the path of the run folder, which lands with the step; the agents the skill started are listed in the plan's Agents section (the user).
- D10 The repair round after `/refute` (2026-12-24): A, one run of the skill in the step's worktree per round: `/paper edit` when every finding is a small exact change with its replacement given, `/paper revision` for all of them when at least one needs rewriting or changes a claim, a result number or what a citation supports, and `/grant revise` for a grant application (the user).
- D11 The texts and figures that change (2026-12-24): A, the goal's list kept, with the brief template, `refute`, the self-rule page, a new page with the table of stops, `ordo-help` and every other figure whose labels change added (the user).
- D12 Gate: the searches for the old name (2026-12-24): A, both kept (the user).
- D14 Gate: the user's reading of the transcript (2026-12-24): A, kept, with two points added: each answer given at a stop stands in the step's report, and any repair or small fix went through the skill, never by hand (the user).
- D15 Gate: the repository's checks (2026-12-24): A, kept (the user).
- D16 Record these decisions as an ADR (2026-12-24): A, one record covering who builds such a step, how its stops are answered, and that its text is repaired only through the skill (the user).
- D17 Gate: a run, or reading only (2026-12-24): A, one run by a separate agent over two small plans, the manuscript plan with self-rule on and the application plan with it off, its stops answered by the orchestrating session and its transcript read by the user (the user).
- D18 The changed text of entry 33 (2026-12-24): A, the goal and the gate replaced with the text shown, the title, the status and "Waits on" kept (the user).
- The step list (2026-12-24): approved as drafted, with the form of the call in a step line, `call:` followed by the command and placed before the check, and with `v12.0.0-rc.1` tagged and pinned in step 2 (the user).
- The research hub (2026-12-24): this plan also brings the approach page and the plan figure of `research-hub/hubs/main/docs/` in line with what step 1 lands, as step 1a (the user).
- The release (2026-12-24): once the whole entry is completed, a release is made (the user).
- The user's readings (2026-12-24): the page with the table of stops, the hub's figure and the transcript of the gate's run are all read at the closing, and the steps go on until then (the user).
- Open item B (2026-12-24): A, the reply to a closing review, in `paper` and in `grant`, also leaves out the findings whose fix changes a sentence the brief keeps as it is, which adds step 2a (self-rule).

## Agents

Each agent a plan skill started for this plan has one bullet, with its agent id, its role and the model the runner served it, except an agent the plan leaves unpriced, which has a numbered item under the heading "Agents the cost script leaves unpriced:"; `/land` writes a step's agents at its booking and when it takes a step back out of main, `/grill` writes its lookup agents, `/spec` writes a brief-check agent it stopped for another model or found dead when it took a run over, the orchestrator writes a brief-check agent it stopped under "The review of a choice", the session that starts a diagnosis agent writes its numbered item right after the start, and `/plan` copies the bullets of a rulings file.

- ab62c257d36a70b9a: builder of step 1, claude-opus-5-6
- aecd4b41fb728335e: brief check of step 1, claude-opus-5-6
- a6abb1565c68b3b1e: reviewer of step 1, claude-opus-5-6
- a9a4ee73204cbe76a: reviewer of step 1 over round 1, claude-sonnet-5-6
- ab457ca4e5100afa8: builder of step 1a, claude-opus-5-6
- a10a5858b86759ed3: brief check of step 1a, claude-opus-5-6
- ac490d128d1820435: reviewer of step 1a, claude-opus-5-6
- a6f299255eb5cc7c9: reviewer of step 1a over round 1, claude-sonnet-5-6
- a64b1094a511c62f8: agent of step 2, opened the two plans with /plan, claude-opus-5-6
- a82a015bee71afb8b: agent of step 2, ran /plan-orchestration, claude-opus-5-6
- a3a1c16b5f2b18e35: gate's run of step 2, manuscript, brief check of step 1, claude-opus-5-6
- a3caf017d86ee4927: gate's run of step 2, application, brief check of step 1, claude-opus-5-6
- a17f998e47d1a6f3b: gate's run of step 2, manuscript, paper peer reviewer of step 1, claude-opus-5-6
- a4a31310ce4710fdf: gate's run of step 2, manuscript, paper draft writer of step 1, claude-opus-5-6
- a39f26d5f98f3c8a0: gate's run of step 2, manuscript, paper citation compliance agent of step 1, claude-opus-5-6
- a0bbc53a094364db2: gate's run of step 2, manuscript, paper writing review, sentence agent of step 1, claude-opus-5-6
- a54ca5d7eca0f1e0f: gate's run of step 2, manuscript, paper writing review, section agent of step 1, claude-opus-5-6
- ab2c25fe7c19087cb: gate's run of step 2, manuscript, paper writing review, whole-draft agent of step 1, claude-opus-5-6
- a90a5cca778cb0ce7: gate's run of step 2, manuscript, paper writing review, checking agent of step 1, claude-opus-5-6
- a7fb250ce75fb224a: gate's run of step 2, manuscript, paper peer reviewer (the further run) of step 1, claude-opus-5-6
- a19f50e39c2393dcc: gate's run of step 2, manuscript, paper draft writer (the further run) of step 1, claude-opus-5-6
- a1917708d040995fa: gate's run of step 2, manuscript, paper citation compliance (the further run) of step 1, claude-opus-5-6
- a942eb3e2e81bb45c: gate's run of step 2, manuscript, reviewer of step 1, claude-opus-5-6
- ae9daeebb666db460: gate's run of step 2, application, grant draft writer of step 1, claude-opus-5-6
- a1530de7e0a47eeb8: gate's run of step 2, application, grant writing-review sentence agent of step 1, claude-opus-5-6
- a5ebb562c2a93db68: gate's run of step 2, application, grant writing-review section agent of step 1, claude-opus-5-6
- ac474605b39410344: gate's run of step 2, application, grant writing-review whole-draft agent of step 1, claude-opus-5-6
- a28f8670c96f99930: gate's run of step 2, application, grant writing-review checking agent of step 1, claude-opus-5-6
- a9d35abed3ca308b3: gate's run of step 2, manuscript, paper peer reviewer of the round 1 run of step 1, claude-opus-5-6
- a39226885729ca627: gate's run of step 2, manuscript, paper draft writer of the round 1 run of step 1, claude-opus-5-6
- a57747ff1f6796e1a: gate's run of step 2, manuscript, paper citation compliance agent of the round 1 run of step 1, claude-opus-5-6
- a32b95b227638dd30: gate's run of step 2, manuscript, reviewer of step 1 over round 1, claude-sonnet-5-6
- a75585f023bdbbd0a: gate's run of step 2, manuscript, paper draft writer of the small fix run of step 1, claude-opus-5-6
- a6e519d2334186d52: gate's run of step 2, application, reviewer of step 1, claude-opus-5-6

## Blocked, and by what

None.
