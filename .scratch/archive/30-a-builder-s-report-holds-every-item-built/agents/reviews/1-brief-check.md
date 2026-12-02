# Step 1 brief check (on main at 33a1c5a)

The report of the fresh agent of the `spec` skill's "Steps / The brief check", on `agents/briefs/1.md`. `git log -1 --format=%h` printed `33a1c5a`.

## 1. Names

- "hand-back" / "handed back" / "hands back": `git grep -n -i -e "hand-back" -e "handed back" -e "hands back" -e "hand back" -- ':!.scratch' ':!docs/roadmap.md'`. Hits outside the paths:
  - `skills/academic/researcher/references/slurm.md:36: - A test job that ... is cancelled with scancel <id> and handed back in the agent's report with its id.` Not made false. The small local test is its own section of the research brief (`references/research_brief.md:36 ## The small local test`), not an item of "What to build", and brief item 6 keeps line 44.
  - `skills/orchestration/spec/SKILL.md:190` and `skills/orchestration/spec/templates/brief.md:39`, on the hand-back of a case before any code changes. Not made false.
  - `docs/glossary.md:130` and `skills/ordo/ordo-init/templates/plan-terms.md:125`, term "stop": "A builder also stops when it halts its work and returns what it has to the orchestrator, as a hand-back does." These lines are inside the paths, but no item changes them. Not made false.
- `skills/orchestration/plan-orchestration/SKILL.md:520`, Rules: "Nothing in the loop repeats without a count:", followed by the list of counted repeats (one brief check, the repair rounds of the round cap, one refutation per round, two stops, one return out of main). The file is in the paths, but no item touches this line. The new send-back in Steps 6 and Steps 8 is a repeat of the loop with no count, so this sentence becomes false. Found with `grep -n "repeats without a count" skills/orchestration/plan-orchestration/SKILL.md`.
- `skills/orchestration/plan-orchestration/SKILL.md:501`, Anti-patterns row: "Handing a miss inside the step's part back as a gap in a report | The work the user asked for is left undone | Close it in the repair rounds or at landing, or raise it to the user as an open item, by "Stops"". The file is in the paths and no item changes this row. After the change, such a report is sent back to the same builder before `/refute`, outside the repair rounds. The row's "Do instead" then contradicts Steps 6 (change standard, rule 19).
- `docs/figures/gen_figures.py:1231` `def researcher_revision()`, with `Edge("B", "R")` at line 1287, which draws `docs/figures/academic/researcher/revision.svg`. The revision mode runs "research" items 6 to 15 (`skills/academic/researcher/SKILL.md:634`). ADR 0055 says "Each campaign keeps `research`'s counts", and the docstring at `gen_figures.py:34` describes "the campaigns with their builder and reviewer". After the change, revision.svg draws the builder loop without the send-back. `docs/dev/building.md:41` says "A change to a skill's Stops table, its Steps, its sequence, its agents, its cycles or its name changes the labels in the script that draws it", so the step must change this figure too. Neither the function nor `revision.svg` is in the paths.
- The repair-round builder: in `plan_orchestration`, node "F" ("Builder, resumed: a repair round, ...", `gen_figures.py:2093` and after) is where Steps 8's new send-back inside a round happens. Item 8 draws the self-loop on "B" only, so the Steps 8 send-back is not drawn.
- "builder's report" and its reading: `git grep -n -i -e "builder's report" ...` over `skills docs/dev docs/glossary.md README.md`. The hits outside the paths are `land/SKILL.md:76,242`, `refute/SKILL.md:10,45,154,202`, `research_reviewer_agent.md:14,20,38`, `research_brief.md:8` and `plan/templates/orchestrator-state.md:33`. None is made false. The row "The step not ready" in land still holds, because a sent-back report is followed by a later report.
- "not done" / "unbuilt" / "left undone": `git grep -n -i -e "not done" -e "left undone" -e "did not do" -e "unbuilt" -e "not built" -- skills docs/dev docs/glossary.md README.md`. The hits outside the paths are `spec/templates/brief.md:98,101`, `land/SKILL.md:149` and the researcher stage lines. None is made false, since a proven hand-back is still NOT DONE.
- Descriptions of the loop: `git grep -n -i -e "repair round" -e "round cap" -e "sent back" -e "send-back" -- README.md docs/*.md docs/dev skills/orchestration/ordo-help skills/ordo`. The hits are `README.md:85,99` and `skills/ordo/ordo-help/SKILL.md:166-170`. These describe the step loop run by hand ("build it" by the session itself). They are not made false.
- The term "repair round" (`docs/glossary.md:104`, `plan-terms.md`): "the reviewer's findings sent back to the same builder ...". The new rule uses "sent back to the same builder" for a report that is not a round, which puts the defining phrase of this term to a second use. The brief names no glossary entry for the send-back (skill-layout, "Writing for an agent", on a term in a new sense).
- `skills/ordo/ordo-init/templates/shared-rules.md:15` ("Never take the lazy option ... Nothing inside the request is handed back as a gap or a later item when it can be done now."). This line is in the paths and no item changes it. Its criterion, "when it can be done now", is wider than the new "only when it cannot be built as written". A builder can read the two as different tests. The new bullet 1 is the more specific rule, so this is a weak tension, not a falsehood.
- Lines that stay true: "The report is a lead, not a fact" (`plan-orchestration/SKILL.md:133,177`) and the builder resumed by the message tool (`plan-orchestration/SKILL.md:158,387`).

Findings:
1. `plan-orchestration/SKILL.md:520` "Nothing in the loop repeats without a count" is made false by an uncounted send-back. No item changes it.
2. `plan-orchestration/SKILL.md:501`, the Anti-patterns row "Handing a miss ... back as a gap", is made contradictory. No item changes it.
3. `docs/figures/gen_figures.py` `researcher_revision` (line 1287) and `docs/figures/academic/researcher/revision.svg` draw the same builder loop and get no self-loop. They are not in the paths.
4. The repair-round send-back of Steps 8 is not drawn. Item 8 puts the loop on "B" and none on "F".
5. "sent back to the same builder" is the defining phrase of the glossary's "repair round", and the brief gives no entry for the new send-back.

## 2. The step line

- "rules 7 and 12 of" both change standards: items 1 and 2.
- "the two rules added after line 6 of" `shared-rules.md`: item 3.
- "the limit on reasons in the term "hand-back"" of plan-terms.md and glossary.md: item 4.
- "the limit on reasons in the builder's prompt (line 108)": item 5, first sub-bullet.
- "the send-back in Steps 6 and Steps 8": item 5, second and third sub-bullets.
- "the report lines 45 and 47 of" research_builder_agent.md: item 6.
- "the send-back in step 7 and the count in step 8 of" researcher SKILL.md: item 7.
- "the send-back drawn in" gen_figures.py "for" the two SVGs, "both regenerated": item 8.
- The check (the two greps and the glossary sync): "Verify before you report" 1 to 3, and Cases 1 and 2. The `/refute` verdict is the orchestrator's, not a requirement of the builder.

Findings: none.

## 3. Premises

- Rules 7 and 12 at template lines 33 and 38 and Ordo lines 34 and 39, the lines equal: `diff <(sed -n 33p $T) <(sed -n 34p docs/dev/change-standard.md); echo d1=$?` printed `d1=0`, and the same for 38/39 printed `d2=0`. `diff $T docs/dev/change-standard.md | head` shows differences at lines 3c3 and 8c8. Matches.
- The text of rule 7 and rule 12: `sed -n 33p` and `sed -n 38p` of the template print the opening and the sentence the brief quotes. Matches.
- `grep -n "Reports state the end state" skills/ordo/ordo-init/templates/shared-rules.md` printed `6:- **Reports state the end state.** ...`. Matches.
- hand-back: `grep -n "^- \*\*hand-back"` printed `plan-terms.md:50` and `docs/glossary.md:55`, and the `diff` of the two lines printed nothing (`d3=0`). The second sentence matches the brief's quote. `python3 skills/ordo/ordo-init/templates/sync_rules.py . --only glossary` printed `ok: the plan-terms block equals the template`, rc 0. Matches.
- plan-orchestration: `wc -l` printed `530`. The numbered reading printed line 108 "That a shortcut is a finding, ...", line 125 "6. On the report, ...", line 133 "The report is a lead, not a fact.", line 146 "Done when the report is saved ...", line 154 "8. Send the findings back ..." and line 188 "**After each reply.** Read the whole delta.". `sed -n 516p` printed the round cap. Matches.
- research_builder_agent.md lines 45 and 47: `cat -n` printed the two lines as quoted. Matches.
- researcher SKILL.md lines 303, 307, 308 and 312: the numbered reading printed `7. Start the builder` at 303, `Done when the builder's report stands.` at 307, `8. Start the reviewer` at 308 and `A piece goes back to a builder at most twice after its first review.` at 312. Matches.
- gen_figures.py: `grep -n` printed `1142:def researcher_research`, `1168: Edge("B", "R")`, `1178: Edge("EX", "EX", ..., "back")`, `2093:def plan_orchestration` and `2122: Edge("B", "R")`. `docs/dev/building.md:41` holds the sentence on figures. Matches. The same grep also printed `1287: Edge("B", "R")` in `researcher_revision`, which the brief does not mention (see check 1).
- No ADR: `grep -l -i "hand-back\|handed back\|builder's report\|round cap" docs/adr/*.md; echo rc=$?` printed nothing, `rc=1`, and `ls docs/adr | wc -l` printed `63` (61 records, `README.md`, `template.md`). The command's output matches. The conclusion "No ADR touches the step" does not hold (see check 7).
- `grep -rl 'cannot be built as written' skills docs` printed `docs/roadmap.md`. Matches.
- Verify list equals building.md with filters: comparing `orchestrator-state.md` lines 7-21 with the `sh`/`python3` lines of `docs/dev/building.md` shows the same commands, with the filter `2>&1 | tail -1` added and building.md's comments removed. The character-set line compared equal (`rc2=0`). Matches. `sh skills/ordo/ordo-init/templates/sync_rules.test.sh 2>&1 | tail -1` printed `PASS: sync_rules.py scratch tests`.

Findings: the premise "No ADR touches the step" is wrong. The grep it rests on prints nothing, but ADRs 0053 and 0055 govern the researcher builder/reviewer cycle the step changes (check 7). Every other premise matches.

## 4. Cases and checks

- Case 1, the old phrases grep prints nothing: consistent.
- Case 2, the phrase lists exactly the eight files and `docs/roadmap.md`: consistent. It also binds the figure labels and the regenerated SVGs, which lie under `docs/`, not to use the phrase "cannot be built as written". The brief does not tell the builder this.
- Case 3, a fully built report goes on to `/refute`: consistent. It is the control for case 4 (change standard, rule 13).
- Case 4, "too large" is sent back, not reviewed, no `round:` written: consistent.
- Case 5, a hand-back with its run "is a hand-back the orchestrator rules on, and is not sent back": its expected result rests on no sentence the step writes or keeps.
  - The hand-back term's third sentence covers "the case or the sentence", not an item. Item 4 does not extend it.
  - No new bullet of Steps 6 says what the orchestrator does with an item handed back with its proof: a ruling, then `/refute` and the repair rounds under the round cap's exception, or a stop.
  - Read against the changed text, the case's second half ("rules on") cannot be confirmed.
- Case 6, a repair-round reply is sent back inside the round: consistent.
- Case 7, the round cap at `plan-orchestration/SKILL.md:516` and `refute/SKILL.md:3` reads the same: asks the builder to check `refute/SKILL.md`, a place the step does not change. The case is vacuous there, because the file is not in the paths.
- Case 8, the researcher send-back is not counted in "at most twice": consistent.
- Against the skill layout, "Writing for an agent": "Every repeat a skill asks for states its count and what happens when the count is reached ... A repeat that ends only when a condition holds ... is given a count." Item 5 (Steps 6 and Steps 8) and item 7 (researcher item 7) ask for a send-back that repeats until every item is built or proven. Neither item gives it a count or says what happens at the count, and no case covers a second send-back. Unless the brief adds the count, the text the builder writes under the brief breaks the skill layout. The count and what happens at it are a design point for the orchestrator or the user.
- Against change standard rule 19, for the dictated rule 12 ("Only an item that cannot be built as written is a stop"): rules 3, 4 and 17 of the same page call for a stop in other words. Rule 3: "stop and report the check red with the reason". Rule 4: a point left to the orchestrator "is reported as a stop". Rule 17: a change of meaning "is reported as a stop". The brief does not say these count as "cannot be built as written", and it does not ask the builder to check rule 12's "Only" against them.

Findings:
1. Case 5's expected result ("the orchestrator rules on" it) has no text in the changed files that states it.
2. Case 7 checks `refute/SKILL.md`, which the step does not change.
3. Items 5 and 7 ask for an uncounted repeat, against the skill layout, "Writing for an agent", and no case covers a second send-back.
4. Rule 12's new "Only ... is a stop" is not reconciled with the stops of rules 3, 4 and 17 of the change standard.
5. Case 2 constrains the figure labels and SVGs without the brief saying so.

## 5. The question

- Case 1: yes. Deleting the three phrases passes it with no new rule written.
- Case 2: yes. One occurrence of the phrase per file passes it, for example only at line 108 of plan-orchestration, with Steps 6 and 8 unchanged.
- Cases 3 to 8: no, each is judged by reading the changed text against the goal. Case 3 and case 7 check what is kept, not the goal, and are controls.
- The check on the step's line: no. The greps alone could pass, but the `/refute` verdict "every item met", given by reading, settles that each sentence stands in place.
- The check of each item of "What to build":
  - Items 1 to 3: the dictated text, checked by reading and the greps. No.
  - Item 4: the sync check passes whenever the two lines are equal, whatever they say. Yes, without the refute reading.
  - Items 5 to 7: only reading checks the placement and content of the bullets. No, with the refute.
  - Item 8: no verify command checks the self-loop or the label. The character-set check and `git status` pass with the SVGs unregenerated or with the edge missing. Yes, without the refute reading. The figure is not part of plan.md's Goal, only of the step line.

Findings: items 4 and 8, and cases 1 and 2, could pass on their scripted checks without the goal being reached. The plan's gate covers them through the `/refute` verdict.

## 6. Implied inputs

- The two lines in `docs/figures/gen_figures.py`: the engine draws a self-loop (`Edge("EX", "EX", ..., "back")` at lines 1178 and 1291 renders today). No implied input is missing for the edges themselves. The label must avoid the phrase "cannot be built as written" (check 4).
- The text part implies these inputs, and none is stated:
  - The executors `inline` and `academic-paper` (`plan-orchestration/SKILL.md`, Steps 4). There `session_id` holds `inline` or `academic-paper`, not an agent id, so the new Steps 6 bullet ("by Steps 8's How, the runner's message tool on the agent id in `session_id`") has no builder to message. The brief does not say what the send-back is under these executors.
  - The record of a send-back in the ledger. Steps 8's "Before the resume" writes `round: n` and commits a resume point. The send-back writes no `round:` and the brief names no record or commit for it. A session that takes over after a compaction cannot tell that a send-back is in flight (glossary "resume point" lists no such event).
  - In `researcher`, item 7 starts the builder on "the runner's general-purpose agent" and records no agent id. The send-back "through the runner's message tool" needs the id kept somewhere. The brief also does not say whether the resent report overwrites `notes/code/<piece>-builder-<n>.md` or gets a new file.
  - In `research_builder_agent.md` "How you work" 5, "A test that still fails after the third run is reported as failing". The brief does not say whether such a report is an item not built that is sent back. The new sentence under "## The report" makes this ambiguous.

Findings: the send-back under the executors `inline` and `academic-paper`, the ledger record or resume point of a send-back, where the researcher session keeps the builder's agent id and the report file of a resent report, and the status of a small local test that still fails after three runs. Each is implied and missing.

## 7. ADRs

- Read: the 61 `NNNN-*.md` records. The ones that touch the step:
  - 0053 (proposed, in force outside the parts superseded by 0056 and 0057): "Each piece of code is built by a fresh agent from a brief the session writes: ... A fresh agent that changes nothing then reads the code against the brief, reruns the local test and looks for what makes a result false." Items 6 and 7 change this builder/reviewer cycle. Resuming the same builder for a send-back does not contradict it, since the builder is still the one fresh agent started for the piece. The brief does not name it.
  - 0055 (proposed): "Each campaign keeps `research`'s counts." The new "not counted toward at most twice" applies in the revision mode through this sentence, which is where `revision.svg` comes in. The brief does not name it.
  - 0056 (proposed): "On a cluster, the builder's small local test of a piece of code runs as a short job and is the one job of the piece submitted before its reviewer reads the code." Not contradicted. Item 6 keeps line 44.
  - 0006 (proposed): "Every agent a plan skill starts is recorded in the ledger with its agent id, its role and its served model". The send-back starts no agent, and its usage goes to `builder_usage`. Not contradicted.
  - 0060 (proposed): "`gen_figures.py` imports the engine from the skill's folder". Item 8 uses the engine as it is. Not contradicted.
  - 0007 and 0011: about the reviewer model and the dispatch blocks. Not touched.
- No part of the brief contradicts an ADR.

Findings: ADRs 0053 and 0055 touch the step and the brief names neither. Its premise says "No ADR touches the step".

## 8. Dictated text

- `7. **The report is written when every item of the brief is built, and states the end state only.** A report with an item not built is a hand-back, allowed for one reason only: the item cannot be built as written. It stops before the code that item governs is changed and names the run or the reference that proves it. The size of the work, the time it takes or "it did not fit" is never a reason, and a report that gives one is sent back. First line:`, found by `grep -n '^7\. \*\*The report is written' .scratch/30-a-builder-s-report-holds-every-item-built/agents/briefs/1.md` (line 54). It breaks:
  - skill layout, "Writing for an agent" (a term of `docs/glossary.md` "is used only in a sense it defines there"), and the brief's own Conventions: "A report with an item not built is a hand-back". The glossary defines a hand-back as "a builder's stop ..." and "a builder's return, before its report, ...". It is never defined as a report.
  - prose standard, E, "Cold opens" and "Personified artifacts": the subject of "It stops before the code ... is changed" is the report or the hand-back, while the actor that stops is the builder.
  - prose standard, E, "Sentence length": the last full sentence runs to about 25 words. This is minor.
- `A miss is fixed before the report is written. Only an item that cannot be built as written is a stop, with the run or the reference that proves it, and the rest still lands.`, found by `grep -n '^A miss is fixed before the report is written\. Only' .scratch/30-a-builder-s-report-holds-every-item-built/agents/briefs/1.md` (line 60). It breaks:
  - prose standard, D, "No synonym cycling": rule 7 names the same event "a hand-back" and rule 12 names it "a stop".
  - The "Only" is not reconciled with the stops of rules 3, 4 and 17 (check 4). Otherwise it holds.
- `- **A builder reports when every item is built.** The only exception is a hand-back of an item that cannot be built as written, with the run or the reference that proves it. The size of the work, the time it takes and "did not fit" are not reasons.`, found by `grep -n 'A builder reports when every item is built' .scratch/30-a-builder-s-report-holds-every-item-built/agents/briefs/1.md` (line 66). Holds. The only issue is prose standard, D, "No synonym cycling": rule 7 has `"it did not fit"` and this bullet has `"did not fit"` for the same phrase.
- `- **An unfinished report is sent back, never reviewed.** A builder's report with an item unbuilt and no proof that it cannot be built is sent back to the same builder, in the same round. It is never reviewed and never counted as a round.`, found by `grep -n 'An unfinished report is sent back' .scratch/30-a-builder-s-report-holds-every-item-built/agents/briefs/1.md` (line 67). It breaks:
  - prose standard, D, "No synonym cycling": "cannot be built" stands where every other dictated line has "cannot be built as written". This widens the condition (change standard, rule 17, on keeping the scope of a rule).
  - skill layout, "Writing for an agent", and the glossary: "in the same round" has no meaning for the first report of a step, which comes before any repair round. The glossary's bare "round" outside `grill` is a repair round (`docs/glossary.md:111`). Saying "in the same round" and then "never counted as a round" leaves the reader unsure whether it is a round.
  - skill layout, "Writing for an agent", on repeats: the send-back carries no count. The rule binds skill text, and this bullet is copied into every rules file that the skills follow.

Findings:
1. Line 54: "a report ... is a hand-back" uses the glossary term outside its sense, and "It stops" has an unclear actor.
2. Line 60: "a stop" is a second name for rule 7's hand-back.
3. Line 67: "cannot be built" drops "as written", and "in the same round" is undefined for a first report.
4. Lines 54 and 66: the quoted phrase is written two ways (`"it did not fit"` and `"did not fit"`).

## Declined to judge

- Whether the send-back should have a count, and what happens at it (a stop for the user, or the item treated as a hand-back). That is a design decision for the orchestrator or the user, beyond what a read can settle.
- Whether rewording the user-ruled dictated lines (which follow a ruled source word for word) is allowed. That is the user's call under the Content ruling of plan.md.
- Whether regenerating the figures changes other SVGs. I did not run the script, since this agent is read-only.

Agent usage: a68828f1f8f10dfbb, claude-opus-5-5, 141318 tokens, 31 tool uses, 5.4 minutes.

## Closed (the session's change to the brief for every finding above, and each dictated line added after the check, made before the preparation commit)

- 1. Names, finding 1 (line 520 without a count): "What to build" item 5 changes lines 520 to 523 with the count of one send-back per report (Rulings "Open item A", C162).
- 1. Names, finding 2 (the Anti-patterns row at line 501): item 5 changes its "Do instead" to name the send-back first.
- 1. Names, finding 3 (`researcher_revision` and `revision.svg`): item 8 adds the self-loop there; "Paths this step writes", the plan's step line and the character-set check name `revision.svg`.
- 1. Names, finding 4 (node "F" not drawn): item 8 adds the self-loop on "F".
- 1. Names, finding 5 (no term for the send-back): item 4 adds the term "send-back", dictated, ruled in "Open item B" (2) (a).
- 1. Names, the weak tension with `shared-rules.md` line 15: left as it is; the new bullet is the narrower rule for a builder's report, and line 15 covers a request as a whole.
- 3. Premises, ADRs 0053 and 0055: named under "What is on the tree" with their sentences, and under "Read".
- 4. Cases and checks, finding 1 (case 5 without text): item 4's third sentence and item 5's Steps 6 bullets say the orchestrator rules on an item handed back with its proof.
- 4. Cases and checks, finding 2 (case 7 on `refute/SKILL.md`): the case now checks line 516 of `plan-orchestration/SKILL.md` only.
- 4. Cases and checks, finding 3 (an uncounted repeat): the count of one, and the stop at the second unfinished report, are in "What to build" 3, items 5 and 7, and two new cases.
- 4. Cases and checks, finding 4 (rule 12 against rules 3, 4 and 17): the ruled rule 12 speaks of a miss only; a new case checks that a rule 3 stop stays a stop.
- 4. Cases and checks, finding 5 (case 2 and the figures): item 8 and case 2 say no label or SVG holds the phrase.
- 5. The question, items 4 and 8 and cases 1 and 2: kept; they are read by the refutation, which the plan's gate holds.
- 6. Implied inputs, the executors `inline` and `academic-paper`: item 5 says the session builds the item before the report is read, and a case covers `inline`.
- 6. Implied inputs, the record of a send-back: item 5 writes and commits `agents/briefs/<step>-send-back.md` as a resume point, and item 4 and line 244 add "a send-back sent" to the resume points.
- 6. Implied inputs, the researcher's agent id and report file: item 7 keeps the id beside the report, and the next report replaces the report file.
- 6. Implied inputs, a test failing after three runs: item 6 says it is a result the reviewer reads, not an unbuilt item.
- 8. Dictated text, findings 1 to 4: the four lines are replaced by the wording ruled in "Open item B" (1) (a).
- The dictated line added after the check, the term "send-back": holds (skill layout, "Writing for an agent", a term in one sense; prose standard, one paragraph per line, ASCII).
- The dictated lines rewritten after the check, rule 7, rule 12 and the two shared rules: hold; each uses "hand-back" in its glossary sense, the builder as the actor, "cannot be built as written" and "it did not fit" in one form.
