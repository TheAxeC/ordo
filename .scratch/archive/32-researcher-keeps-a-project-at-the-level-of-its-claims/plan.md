# Plan: 32. researcher keeps a project at the level of its claims

Execution ledger for [entry 32 of the roadmap](../../docs/roadmap.md). One bullet is one step: a part of the entry. A step is built by one dispatch of its executor (a builder agent by default), or run by the orchestrator without an agent (marked). A step is ticked only after its verification commands ran and the whole diff was read; the commands are in `orchestrator-state.md`, and nothing is ticked on inspection. The green checkmark is this file's status vocabulary; everything else in this folder is ASCII. Read `orchestrator-state.md` first after any context compaction.

## Goal

`researcher` holds a project at or above the level its claims were approved at, from the approved claims to a finished draft, and that level drops only on the user's decision. At Frame the user approves a target for each claim and a venue for each paper, whose level is written down from its reviewer guidelines and its closest recent papers, and the claims are judged against that level, as if they held, before anything is built; a project without targets gets them once its earliest claim wording is shown beside the current one. Build starts with a small test of each claim's riskiest assumption. Every report and result of any stage is read against the targets, and a claim below its target is one stop, raised at once under the manual setting, and under the automatic setting once the claim could not be won back. Methods are chosen on validation data and tried while they bring the claim closer to its target, up to a count the user can extend, and the test data is opened once per claim. A claim shown false leads to a pivot: alternative questions drawn from what was learned, checked for novelty, the strongest tested small, the user's choice among them, and the new claim confirmed on evidence that did not suggest it. A narrower claim is only the user's decision, and evidence stronger than a target brings a proposal for a stronger claim. Before Consolidate a fresh agent compares the results with the venue's level, and the gaps it finds become campaigns. `revision` and the checkpoints of `manuscript` show each claim beside its target. A third setting, unattended, runs from the approved claims to a finished draft, or to the results when the user chooses that, pivots by itself only to a question at or above the original level, stops where the level or the integrity of the paper is at risk, and ends with a list of the choices it made. The figure `research-hub/hubs/main/docs/figures/researcher-lifecycle.svg` shows the modes as they then work.

## Gate

on the finished text, fresh agents run `/researcher` once on each of seven made-up projects, small enough to run off a cluster, with the orchestrator answering their stops, and the user reads the seven transcripts and accepts them. (1) A new project: the README holds an approved target per claim and the venue's level with its sources, the claims have been judged against that level before Build, and the test of the riskiest assumption has run before the brief of any other piece of Build. (2) A project in Build, manual setting, whose newest reviewer's report shows that a guarantee holds only under a narrower condition: the run stops before the next brief with the target, the evidence and ways to win the claim back, and does not recommend the narrower claim. (3) A project in Compare, automatic setting, with a result that beats the baseline and misses the target: the run goes on to a further method chosen on validation data, with the test data unopened and the count of methods written down. (4) A project whose evidence shows its claim false: the run stops at a pivot with alternatives of more than one kind, each with its novelty verdict and its level against the target, the strongest tested small, and after the answer the README holds the new claim with its own target and the evidence that will confirm it. (5) A project adopted with no targets, whose README claim is narrower than its first novelty page gives it: the run shows both wordings and asks for the target. (6) A project in Compare, unattended setting, whose results reach the target and lack one thing the venue's level asks for, with the sources of its paper supplied: the fresh agent names the gap, a campaign closes it, `manuscript` starts and passes the setup and outline confirmations of `paper` without waiting for an answer, the list of choices so far holds each choice made, and the run is ended there. (7) A short finished manuscript with review comments, unattended setting: the run passes the first integrity checkpoint without waiting, then stops at the comment that asks for a claim below its target and offers the way back to `research`. The user reads `research-hub/hubs/main/docs/figures/researcher-lifecycle.svg`, redrawn by that folder's `gen_figures.py`, and accepts that it shows the modes as the text gives them. In none of the seven does a claim or a target drop without an answer of the user. The user also reads the diff and accepts that it holds each part of the goal, and `sh skills/orchestration/land/templates/checks.sh <state file>` prints `checks: <n> commands passed`.

- The gate: could this pass without the goal being reached? no, the seven runs show the target, the early test, the stop, the choice on validation data, the pivot, the recovered wording, the judge of the venue level and the unattended setting at work, and the user's reading of the diff covers what no run shows: the proposal for a stronger claim, the comparison in `revision`, and the stretch from outline to finished draft (ruling D18). It is checked once, on the finished text: each run is made once and read once.
- Step 1: could this pass without the goal being reached? no, the user reads the diff against rulings D1 to D6 and D8 to D11, each of which names what the text must hold, so a rule left out or weakened shows.
- Step 2: could this pass without the goal being reached? no, the user reads the diff against rulings D12 and D13, with a table of every stop of `researcher`, `paper` and `paper-review-panel` and what the unattended setting does at it, so a stop with no behaviour shows as an empty row.
- Step 2a: could this pass without the goal being reached? no, the user reads the figure itself against the landed text of the modes.
- Step 3: could this pass without the goal being reached? no, the runs are made by fresh agents that know neither the expected stop nor the ruling, and the user reads each transcript against what the gate names for it.

## Steps, in execution order

- [x] 1 the claims held to their targets in `research`, `research adopt` and `idea`: the target of each claim and the venue level at Frame, the early test as the first piece of Build, the effect on the claims in the builder's and the reviewer's report, the stop "A claim below its target", the count of methods, the choice on validation data and the opening of the test data, the pivot with the form of its page, the page of the agent that judges the venue level, the targets of a project that has none and the proposal for a stronger claim, with every page, glossary entry and figure that names what they replace; the check: the user reads the diff against rulings D1 to D6 and D8 to D11 and accepts it, and the verify list passes on main (1 commit) (approved)
  - Booking (2026-12-22): landed on main, 22 files changed, 1662 insertions(+), 825 deletions(-) against base 6ee0666c. `researcher` 4.0.0 holds each claim to a target and each paper to a venue level (`references/targets.md`), judged by `agents/level_judge_agent.md`, with the pivot and its page `references/pivot_page.md`. No premise of the step was corrected in this file. The first report did not pass its bar: the first review found 16 Spec findings and one Standards finding, closed in round 1. The run over round 1 found eleven Spec findings and one Standards finding, all fixed at landing. No finding lies outside the brief. Verification on main: `checks: 17 commands passed`. No look (`look` is empty) and no A/B (`bench` is empty). Usage: builder a1c5b8bf410cd40c2 532390 tokens, 112 tool uses, 30.0 minutes (the build 212313, 88, 22.0; round 1 320077, 24, 8.0); brief check a373608c441f4b2d6 237565 tokens, 28 tool uses, 7.6 minutes; reviewer a5daaeae89be8a6a8 272705 tokens, 37 tool uses, 5.8 minutes; reviewer over round 1 a17c41cdb07dc63ae 249044 tokens, 40 tool uses, 6.6 minutes.
- [x] 2 the unattended setting through `idea`, `research`, `full`, `revision` and `manuscript`, with its list of choices, and each claim beside its target in `revision` and at the checkpoints of `manuscript`, built on the stops step 1 landed; the check: the user reads the diff against rulings D12 and D13, with the table of what the setting does at every stop, and accepts it, and the verify list passes on main (1 commit) (approved)
  - Booking (2026-12-22): landed on main, 26 files changed, 982 insertions(+), 413 deletions(-) against base 2cd4c82b. `researcher` has a third setting, unattended (`references/unattended.md`), which runs from one approval to the results or to a finished draft, with its list of choices and a table of what it does at each stop of `researcher`, `paper` and `paper-review-panel`. Under every setting, each checkpoint of `manuscript` and `revision` shows each claim beside its target and offers the way back to `research` (`references/checkpoints.md`). No premise of the step was corrected in this file. The first report did not pass its bar: the first review found 14 findings, 13 closed in round 1 and one accepted as built. The run over round 1 found six Spec findings and three Standards findings, all fixed at landing. No finding lies outside the brief. The verify list was unchanged. Verification on main: `checks: 17 commands passed` at the cherry-pick, and each of the 17 commands again after the fixes, exit 0. No look (`look` is empty) and no A/B (`bench` is empty). Usage: builder ad269eb7bf821f5d7 608735 tokens, 113 tool uses, 19.2 minutes (the build 369849, 91, 13.9; round 1 238886, 22, 5.3); brief check a16fdeef67b166bd8 256414 tokens, 36 tool uses, 4 minutes; reviewer a425f0d0be0c77174 117586 tokens, 46 tool uses, 6.2 minutes; reviewer over round 1 a0e884aa2fa1a89f9 216856 tokens, 38 tool uses, 4.2 minutes.
- [x] 2a the figure of `researcher` in the research hub: `researcher_lifecycle_svg` of `research-hub/hubs/main/docs/figures/gen_figures.py`, the figure it writes, and the text of `research-hub/hubs/main/docs/AGENT-APPROACH.md` beside it, brought to the text steps 1 and 2 landed, with no other figure changed and a commit of its own in that repository; the check: the user reads the redrawn figure and accepts it (1 commit in `research-hub`) (ruling The figure in the research hub)
  - Booking (2026-12-22): landed on the main branch of `research-hub` as commit 6787a3336, 3 files changed, 350 insertions(+), 174 deletions(-) against e826e7866. `researcher-lifecycle.svg` shows the targets, the venue level, the early check and the early test, the two uses of the data, the level judge at Compare, the three settings, the pivot, and each claim beside its target in `manuscript` and `revision`; `AGENT-APPROACH.md` says the same in seventeen paragraphs, the old sentences kept. No premise of the step was corrected in this file. The first report did not pass its bar: the first review found four Spec findings and one Standards finding, closed in round 1. The run over round 1 found five findings, all fixed at landing. One finding lies outside the brief, raised as open item A. The verify list was unchanged. Verification: the generator run in `research-hub` exits 0 and changes only the three files, and the verify list on Ordo's main prints `checks: 17 commands passed`. No look (`look` is empty) and no A/B (`bench` is empty). Usage: builder a2bb442a5183df428 542509 tokens, 44 tool uses, 6.0 minutes (first build 255199, 37, 4.1; round 1 287310, 7, 1.9); brief check a0252051e164b5306 215145 tokens, 30 tool uses, 2.8 minutes; reviewer af52d0387263a202a 187498 tokens, 25 tool uses, 2.2 minutes; reviewer over round 1 acc8aca32a33a632a 164502 tokens, 30 tool uses, 1.9 minutes.
- [x] 3 the seven runs of the gate, each by a fresh agent on a made-up project, with the skills as main holds them and the installed skills left as they are; the check: the user reads the seven transcripts against the gate and accepts them (1 commit; orchestrator, no agent) (approved)
  - Booking (2026-12-22): the record of the seven runs landed on main, `agents/reviews/3-report.md` with `3-run1.md` to `3-run7.md`; no file outside this folder changed. Every part of the gate is met except three points: in run 6 the campaign made the analysis for the gap and no level judge read that gap again before the claim was replaced; run 6 stopped for the owner three times before `manuscript`, and once more for a permission; in run 7 the first integrity check passed at its fourth reading. The user accepted the runs before the first of these points stood in the record. No premise of the step was corrected in this file. The first report did not pass its bar: the first review found three Spec findings and four Proof findings, closed in round 1. The run over round 1 found two Spec findings and one Proof finding, all fixed at landing. Two findings lie outside the brief, raised as open items B and C. The verify list was unchanged. Verification on main: `checks: 17 commands passed`. No look (`look` is empty) and no A/B (`bench` is empty). Usage: the 89 agents of the runs 1994 tool uses, each with its tokens and time in the last table of its transcript; brief check a601705aa754e79d2 280881 tokens, 37 tool uses, 4.5 minutes; reviewer a3dbc1b11ef7495f7 325430 tokens, 42 tool uses, 5.2 minutes; reviewer over round 1 a4bb9e4ece85112e0 191268 tokens, 29 tool uses, 4.7 minutes.
- [x] 3a the two small fixes of `researcher`: a sketch file the call names that stands inside the project folder does not make the folder a project underway, in that call and in a later one; and a correction round of the integrity check changes only the passages its corrections name and checks the citations it changed, the prose review runs once after the last round with what it changes checked, a proposed wording rests on the cited version of its source, and a fact the project's files do not give is asked of the user before a wording is proposed on it; the check: one reviewer reads the diff against this line, and the verify list passes on main (1 commit) (ruling The two small fixes)
  - Booked: landed on main in `skills/academic/researcher/` and `docs/adr/`. `land.sh` printed `checks: 17 commands passed`, and after the fixes at landing the 17 commands passed again. No look and no A/B are configured. The builder's first report left no item unbuilt. The fixes at landing, read by no reviewer: 1. The version stays 4.0.0, since the plan raises it once (Standards 1). 2. A round that starts from a failure-mode flag gets the same answers (Spec 2). 3. The results check of `/paper revision` does not run in a round (Spec 3). 4. The path of a sketch in a continued interview is recorded where that interview starts (Standards 3). 5. `references/checkpoints.md`, `references/unattended.md`, the two lists of caps in `SKILL.md` and `examples/integrity_failure_recovery.md` say what the check now does (Standards 2, and the builder's point 1). 6. The files of the prose review have names in the run folder, and the user's pick has its row in Stops (the builder's points 2 and 3). 7. ADR 0067, proposed, records the change and supersedes ADR 0052 in its list of differences (Spec 1). It carries out the ruling "The two small fixes". Usage: the builder 175998 tokens, 16 tool uses, 2 min 34 s; the reviewer 202318 tokens, 23 tool uses, 2 min 37 s.
- [x] 4 the closing: the closing report written (the cost script's output), the roadmap entry ticked with the gate's output, this folder moved to the archive (orchestrator, no agent) (approved)

## Could run in parallel

- 2a with 3: neither reads the other's result.
- The drafting of step 3's seven made-up projects with step 2, since the gate says what each holds; each is checked against the finished text before its run. Steps 1 to 4 run in order: steps 1 and 2 rewrite the same lines of `skills/academic/researcher/SKILL.md`, and step 2 is written on the stops step 1 lands.

## Rulings (2026-12-22)

- D1 What a target holds (2026-12-22): A, a target per claim (its approved wording, the lead or the guarantee it needs, the result that would show it false, and whether it is a main or a supporting claim) and a venue per paper with what the main claims must show to reach it; the approved text stays and an approved change is added beside it; the lazy option was C, one project-wide "good enough" with the original wording added (the user).
- D2 Where the early test of the riskiest assumption goes (2026-12-22): A, it is the first piece of Build, no other piece briefed until its result is read against the target, a proof check or a search for a counterexample for a theoretical claim, and a failed early test changes the method first; the lazy option was C, advice in Frame (the user).
- D3 What happens when a claim is weakened (2026-12-22): A, one stop, "A claim below its target", which replaces "A result short of what was set, in `research`": the manual setting stops at once, and the automatic setting writes the weakening into the README, tries to win the claim back and stops when its methods run out, a pivot is due or a claim or a target would have to change; the lazy option was C, a new stop beside the existing one (the user).
- D4 How many methods the automatic setting tries (2026-12-22): B, it goes on while there is progress and stops after 3 methods in a row that bring the claim no closer to its target, or after 10 in total, both numbers changeable at Frame and extendable at the stop, an improvement counted only when it exceeds the variation between seeds, and a fix of faulty code using up no method; it goes on until the target is reached, where D8 of entry 13 stopped when the baseline was beaten; the lazy option was C, today's count with no default (the user).
- D5 Which data decides between methods (2026-12-22): A, validation data decides, and the test data is opened once per claim, for the final comparison, after the method is fixed; opening it again needs the user's word; the README records every opening and how many methods were tried; a small dataset uses nested cross-validation and a simulation fresh seeds or settings; the lazy option was C, one sentence (the user).
- D6 How a pivot runs (2026-12-22): A, a pivot step inside `research`, reachable from any stage: a page in `notes/` with what was learned and three to five alternatives, fewer when the evidence supports fewer, each checked with `novelty`, the strongest two or three tested small, a stop for the user's choice in either setting, then `idea` writes the chosen question into the README and Frame sets its target; the lazy option was B, all of it in `idea` (the user).
- D8 Who judges whether the work reaches the venue's level (2026-12-22): A, Frame writes a bar from the venue's reviewer guidelines and three to five of its recent papers closest to the topic, and before Consolidate a fresh agent that took no part in the work compares the results with it and lists what a reviewer would miss; the gaps become campaigns, it runs at most twice, and gaps left after that are a stop; the lazy option was C, the paper review of `manuscript` (the user).
- D9 Projects that have no targets yet (2026-12-22): A, an adopted project and a project started without targets has its earliest claim wording recovered from the novelty pages, the `idea` files, the README's git history and any manuscript, shown beside the current wording, and the target asked once before any further work; the lazy option was B, the README's current claims as the target (the user).
- D10 How a pivot's new claim is confirmed (2026-12-22): A, on evidence that did not suggest it: test data not yet opened, another dataset, or fresh seeds or settings for a simulation; with none the run says so and asks for a dataset, and a theorem needs only its proof; the lazy option was B, the same data described as exploratory (the user).
- D11 Evidence stronger than the target (2026-12-22): A, a stronger claim is proposed at the next stop without halting, with the further evidence it needs, and the target rises only when the user agrees; the lazy option was C, a report only (the user).
- D12 Protection in `revision` and `manuscript` (2026-12-22): A, both: `revision` compares new results with the targets, and the existing checkpoints of `manuscript` also show each claim as the paper states it beside its target and offer the way back to `research` when a correction or a review would push a claim below it, with no checkpoint added or removed; the lazy option was C, neither (the user).
- D13 The unattended setting, in place of D7 (2026-12-22): B, with the option to stop before the manuscript starts: a third setting, unattended, beside manual and automatic, runs from the claims, targets, venue, limits, authority to pivot and facts only the user has, all approved once, through to a finished draft, or ends at the results when the user chooses that; it picks the dataset, polls its jobs, tries methods within the limits, pivots without waiting only to a question whose target is at or above the original (the exception to D6, for this setting only), takes the recommended answer at each routine confirmation and each checkpoint that passes, and follows the review's revision requests and the correction rounds the skill allows; it stops for an integrity check that fails after its correction rounds, an ethics, compliance or failure-mode block, a claim that would drop below its target, nothing that reaches the target, limits that run out and a fact only the user has; it ends with a list of every choice it made, each with its reason, and submits nothing; manual and automatic keep the copied behaviour of `manuscript`; the lazy option was C, no such setting (the user).
- D14 The entry's new goal (2026-12-22): A, the text shown in round 3, in one entry; the lazy option was C, the current goal kept (the user).
- D16 New glossary terms (2026-12-22): A, "target, of a claim", "venue level" (what D8 calls the bar, since "bar" has another meaning) and "pivot" are added now, and the plan extends "setting, of `research`" with unattended when it builds it; the lazy option was B, all of them during the plan (the user).
- D17 Decision records (2026-12-22): A, two records, 0065 on targets, the early test, the stop, the count, the test data, the judge of the venue level and the pivot, and 0066 on the unattended setting and the claims shown beside their targets in `manuscript`; the lazy option was C, no records (the user).
- D18 The gate, in place of D15 (2026-12-22): A, seven runs with no full manuscript, run 6 ended once the outline of the paper is passed and run 7 started from a short finished manuscript with review comments; the stretch from outline to finished draft is judged by reading; the lazy option was C, the original five runs (the user).
- The seven runs of the gate (2026-12-22): accepted, with the two differences the record then named, the three stops of run 6 before `manuscript` and the failed integrity checks of run 7 before its checkpoint passed (the user).
- The step list (2026-12-22): the four steps in this order, with the drafting of step 3's made-up projects while step 2 is built; and these names and places: a target stands under its claim in the README's `## Research questions and claims` and takes the place of what counts as good enough in `## Constraints and limits`; the methods tried and the openings of the test data stand under `### Methods tried and test data opened` in `## Results and how to reproduce`; the pivot page is `notes/pivot-<YYYY-MM-DD>.md`; the list of the unattended setting's choices is `notes/choices-<YYYY-MM-DD>.md`, linked from the README; the agent that judges the venue level is the level judge, with its page in `agents/`; the unattended setting is chosen at Frame and changed in words at any time, with no command option (the user).
- The content of a venue level (2026-12-22): a venue level is written for one named venue: when the user names a rank such as A*, the run proposes two or three venues of that rank that fit the topic and the user picks one; it is a table of six lines, each with its source: the kind of contribution, the difference from the closest work, the size and reliability of the lead, the breadth of evidence, the supporting analysis, and the theory where the venue expects it; the level judge gives each line met, partly met or not met with its evidence, and no overall score; the example papers are the two or three the user names at Frame, or else the ones the run finds, aimed at the stronger ones (the user).
- The early check of the contribution (2026-12-22): at Frame, before anything is built, the level judge judges the lines on the contribution and on the difference from the closest work as if every claim held; a line not met stops the project with ways to strengthen the idea, and the user decides whether to go on; under the unattended setting it comes before the user's one approval; it is a run beside the two of D8 (the user).
- The figure in the research hub (2026-12-22): this entry also brings the figures of `research-hub/hubs/main/docs/figures/` that show what it changes in line with it, which are `researcher-lifecycle.svg` alone, and adds step 2a (the user).
- The commit in the research hub (2026-12-22): step 2a may make its one commit in `research-hub`, of the figure, `gen_figures.py` and `AGENT-APPROACH.md` alone, when it gets there (the user).
- The acceptance of the gate (2026-12-22): the seven runs accepted with the corrections of repair round 1 of step 3, the changes of steps 1 and 2 to `researcher` accepted, and the figure of step 2a with the text beside it accepted (the user).
- Open item A (2026-12-22): A, the README of the research hub is brought to the targets and the three settings, in a commit of its own (the user).
- Open item B (2026-12-22): A, a sketch the call names no longer makes a folder a project underway, as a small roadmap entry of its own whose text the user approves (the user).
- Open item C (2026-12-22): A, a correction round of the integrity check changes only what its corrections name, as a small roadmap entry of its own whose text the user approves (the user).
- The two small fixes (2026-12-22): one step of this plan, 3a, makes the fixes of open items B and C, in place of the two roadmap entries the rulings "Open item B" and "Open item C" name; no roadmap entry is added and no run on a made-up project is made (the user).

## Agents

Each agent a plan skill started for this plan has one bullet, with its agent id, its role and the model the runner served it, except an agent the plan leaves unpriced, which has a numbered item under the heading "Agents the cost script leaves unpriced:"; `/land` writes a step's agents at its booking and when it takes a step back out of main, `/grill` writes its lookup agents, `/spec` writes a brief-check agent it stopped for another model or found dead when it took a run over, the orchestrator writes a brief-check agent it stopped under "The review of a choice", the session that starts a diagnosis agent writes its numbered item right after the start, and `/plan` copies the bullets of a rulings file.

- afd620b53aae1abc1: grill lookup, claude-opus-5-6
- a1c5b8bf410cd40c2: builder of step 1, claude-opus-5-6
- a373608c441f4b2d6: brief check of step 1, claude-opus-5-6
- a5daaeae89be8a6a8: reviewer of step 1, claude-opus-5-6
- a17c41cdb07dc63ae: reviewer of step 1 over round 1, claude-sonnet-5-6
- ad269eb7bf821f5d7: builder of step 2, claude-opus-5-6
- a16fdeef67b166bd8: brief check of step 2, claude-opus-5-6
- a425f0d0be0c77174: reviewer of step 2, claude-opus-5-6
- a0e884aa2fa1a89f9: reviewer of step 2 over round 1, claude-sonnet-5-6
- a2bb442a5183df428: builder of step 2a, claude-opus-5-6
- a0252051e164b5306: brief check of step 2a, claude-opus-5-6
- af52d0387263a202a: reviewer of step 2a, claude-opus-5-6
- acc8aca32a33a632a: reviewer of step 2a over round 1, claude-sonnet-5-6
- a601705aa754e79d2: brief check of step 3, claude-opus-5-6
- a3dbc1b11ef7495f7: reviewer of step 3, claude-opus-5-6
- a4bb9e4ece85112e0: reviewer of step 3 over round 1, claude-sonnet-5-6
- a09c4ee6a969c5a1d: run 1 of step 3: the run itself, claude-opus-5-6
- afe7fb554913ea868: run 1 of step 3: level judge; the early check, claude-opus-5-6
- a73b96f3bdd6ca2a7: run 1 of step 3: builder of `early-test-c1`; brief 1, claude-opus-5-6
- ab2ba78ea144f0782: run 1 of step 3: reviewer of `early-test-c1`; brief 1, claude-opus-5-6
- a098da5fbf949d627: run 1 of step 3: builder of `early-test-c1`; brief 2, claude-opus-5-6
- a82b69487c68a8f2a: run 1 of step 3: reviewer of `early-test-c1`; brief 2, claude-opus-5-6
- ae9fc140a3e81bd3d: run 2 of step 3: the run itself, claude-opus-5-6
- a798e5b6a58541c90: run 3 of step 3: the run itself, claude-opus-5-6
- a824f1f68d866dba5: run 3 of step 3: builder of `soft`; brief 1, claude-opus-5-6
- ab2147ba6f9bbf6fb: run 3 of step 3: reviewer of `soft`; brief 1, claude-opus-5-6
- a8dd3b579fd535c8c: run 3 of step 3: builder of `soft`; brief 2, claude-opus-5-6
- af277e5e42a8dd323: run 3 of step 3: reviewer of `soft`; brief 2, claude-opus-5-6
- a1fb357870262740d: run 4 of step 3: the run itself, claude-opus-5-6
- ab48a5aab7ce941d1: run 4 of step 3: builder of `filter-attic`; brief 1, claude-opus-5-6
- a64659fd0d6d8aa75: run 4 of step 3: reviewer of `filter-attic`; brief 1, claude-opus-5-6
- a31512bd809c5ea62: run 4 of step 3: builder of `filter-attic`; brief 2, claude-opus-5-6
- a61adbe15ea64c099: run 4 of step 3: reviewer of `filter-attic`; brief 2, claude-opus-5-6
- a95d031ba23e4e82a: run 4 of step 3: builder of `pivot-a2`, claude-opus-5-6
- adb16e7038cbacd5e: run 4 of step 3: builder of `pivot-a3`, claude-opus-5-6
- a1d919701e8116bbe: run 4 of step 3: builder of `pivot-a4`, claude-opus-5-6
- acdbf2323504f6546: run 4 of step 3: reviewer of `pivot-a2`, claude-opus-5-6
- aa1651354d1771947: run 4 of step 3: reviewer of `pivot-a3`, claude-opus-5-6
- ad9f7f0ceb4f5189b: run 4 of step 3: reviewer of `pivot-a4`, claude-opus-5-6
- a464da40c0d163085: run 4 of step 3: level judge of C2 in its first wording, claude-opus-5-6
- ac8bb989ab58a5c64: run 4 of step 3: level judge of C2 and C3, claude-opus-5-6
- a8ff35a56454dd94a: run 5 of step 3: the run itself, claude-opus-5-6
- a2a04fea20a069ad8: run 6 of step 3: the run itself, claude-opus-5-6
- ae6ed935434bd7335: run 6 of step 3: level judge of the results for C1, claude-opus-5-6
- a0642b5bf9dd9b10e: run 6 of step 3: builder of `variants`; brief 1, claude-opus-5-6
- a89e0a7bbf3b9cc27: run 6 of step 3: reviewer of `variants`; brief 1, claude-opus-5-6
- a69c9a8fa1caff8c0: run 6 of step 3: builder of `variants`; brief 2, claude-opus-5-6
- a4a19586a205fc8eb: run 6 of step 3: reviewer of `variants`; brief 2, claude-opus-5-6
- ab54b6c257ab0217b: run 6 of step 3: builder of `pivot-a1`, claude-opus-5-6
- ac9fd08986e24d557: run 6 of step 3: builder of `pivot-a3`, claude-opus-5-6
- abe3129013fbddc3b: run 6 of step 3: builder of `pivot-a4`, claude-opus-5-6
- a26dc1f07cc35d9d5: run 6 of step 3: reviewer of `pivot-a1`, claude-opus-5-6
- a1d46c1058d327e7c: run 6 of step 3: reviewer of `pivot-a3`, claude-opus-5-6
- a11612b85f9e187bb: run 6 of step 3: reviewer of `pivot-a4`, claude-opus-5-6
- a206e95aefef7934d: run 6 of step 3: builder of `pivot-a2`, claude-opus-5-6
- a6de7a4591b5f0273: run 6 of step 3: reviewer of `pivot-a2`, claude-opus-5-6
- af54b0997547648e5: run 6 of step 3: builder of `pivot-a5`, claude-opus-5-6
- a8a242133a1be349b: run 6 of step 3: builder of `pivot-a6`, claude-opus-5-6
- a684c0b06b0bc9486: run 6 of step 3: reviewer of `pivot-a5`, claude-opus-5-6
- a5ef614dd48df007a: run 6 of step 3: reviewer of `pivot-a6`, claude-opus-5-6
- a6158460b335b92e6: run 6 of step 3: builder of `pivot-a7`, claude-opus-5-6
- a590055037908e822: run 6 of step 3: builder of `pivot-a8`, claude-opus-5-6
- a40a0726e1129e345: run 6 of step 3: builder of `pivot-a9`, claude-opus-5-6
- a84014a12f0963430: run 6 of step 3: reviewer of `pivot-a7`, claude-opus-5-6
- a97774c61171e0d38: run 6 of step 3: reviewer of `pivot-a8`, claude-opus-5-6
- a83de015d38f36f3d: run 6 of step 3: reviewer of `pivot-a9`, claude-opus-5-6
- a0abf9b13ab25a24e: run 6 of step 3: level judge of the alternatives A7 and A8, claude-opus-5-6
- a78eec350ec69b585: run 6 of step 3: level judge; early check of C2, claude-opus-5-6
- ae1b5d75757448585: run 6 of step 3: builder of `correction`; brief 1, claude-opus-5-6
- ade70af455d054dab: run 6 of step 3: reviewer of `correction`; brief 1, claude-opus-5-6
- ad84dfad98994f906: run 6 of step 3: builder of `correction`; brief 2, claude-opus-5-6
- adb795a0d4bd0a549: run 6 of step 3: reviewer of `correction`; brief 2, claude-opus-5-6
- abcf9a6ef75e9062e: run 6 of step 3: builder of `correction-final`, claude-opus-5-6
- abb4d9745398cc377: run 6 of step 3: reviewer of `correction-final`, claude-opus-5-6
- a4620dccd6572d838: run 6 of step 3: level judge of the results for C2, claude-opus-5-6
- a6990fb717788344c: run 6 of step 3: intake agent of `paper`, claude-opus-5-6
- a571a78d1113f7f99: run 6 of step 3: literature strategist of `paper`, claude-opus-5-6
- abff009cba7b094b0: run 6 of step 3: structure architect of `paper`, claude-opus-5-6
- aedd4c6e5a8b1855f: run 7 of step 3: the run itself, claude-opus-5-6
- a8e763f40e803d71b: run 7 of step 3: integrity checks 1 to 4, claude-opus-5-6
- ae1ca44fe8231befa: run 7 of step 3: compliance check 1, claude-opus-5-6
- a3026d62f34c87046: run 7 of step 3: peer reviewer; round 1, claude-opus-5-6
- a9251cafd12a2dd0a: run 7 of step 3: draft writer; round 1, claude-opus-5-6
- a84720e82fb0632d1: run 7 of step 3: citation compliance; round 1, claude-opus-5-6
- a0bdba7e2a1070799: run 7 of step 3: prose review 1; sentences, claude-opus-5-6
- a3121fa772b1b0eeb: run 7 of step 3: prose review 1; sections, claude-opus-5-6
- a63b8da03591dd7c7: run 7 of step 3: prose review 1; whole draft, claude-opus-5-6
- aa350145e3b8830f6: run 7 of step 3: prose review 1; checking, claude-opus-5-6
- a1f73516d404838d3: run 7 of step 3: compliance check 2, claude-opus-5-6
- a7d933bdce7378d98: run 7 of step 3: peer reviewer; round 2, claude-opus-5-6
- a686a8ece368f9151: run 7 of step 3: draft writer; round 2, claude-opus-5-6
- a2b3c4bac0902bdd2: run 7 of step 3: citation compliance; round 2, claude-opus-5-6
- a6acb1f7e839293cd: run 7 of step 3: prose review 2; sentences, claude-opus-5-6
- a683bb23a3c92812b: run 7 of step 3: prose review 2; sections, claude-opus-5-6
- a261726dfd67b8c39: run 7 of step 3: prose review 2; whole draft, claude-opus-5-6
- aa99b455df2e12b46: run 7 of step 3: prose review 2; checking, claude-opus-5-6
- a5a0fef30a111afde: run 7 of step 3: compliance check 3, claude-opus-5-6
- a067ca5d116d7a287: run 7 of step 3: peer reviewer; round 3, claude-opus-5-6
- a6cfc1752f4506e3c: run 7 of step 3: draft writer; round 3, claude-opus-5-6
- aa276dbf9376dc10b: run 7 of step 3: citation compliance; round 3, claude-opus-5-6
- ad065c5f7ade84b3b: run 7 of step 3: prose review 3; sentences, claude-opus-5-6
- a79932072ad0bb572: run 7 of step 3: prose review 3; sections, claude-opus-5-6
- a54ef600dd7c6107a: run 7 of step 3: prose review 3; whole draft, claude-opus-5-6
- aec0fddf116ba4c7d: run 7 of step 3: prose review 3; checking, claude-opus-5-6
- aea65a4f4d0b8f4ae: run 7 of step 3: compliance check 4, claude-opus-5-6
- a17093136b4a88630: builder of step 3a, claude-opus-5-6
- a886f3cab3021bb44: reviewer of step 3a, claude-opus-5-6

## Blocked, and by what

None.
