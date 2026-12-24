# Step 1 brief check (on main at 4b734be0)

Files are cited by section, code and grep hits by file:line. "PO" is `skills/orchestration/plan-orchestration/SKILL.md`. "Item n" is an item of the brief's "What to build". Nothing was written or changed.

The findings that matter most are 6.1 to 6.6 and 7.1.

## 1. Names

- `academic-paper`: `grep -rn 'academic-paper' skills/orchestration skills/ordo docs/glossary.md docs/figures/gen_figures.py docs/figures/orchestration README.md`. Every hit is in "Paths this step writes". Repository-wide, the other hits are ADRs, `docs/roadmap.md`, `docs/dev/scripts.md:30`, `docs/figures/academic/researcher/` and `skills/academic/paper/`. They name the source skill, or entry 33's own goal and gate, and the change makes none of them false.
- Executor: `grep -rnE '\bexecutor' skills docs README.md agents utils`. Outside the paths there is only ADR 0068 and the roadmap; both stay true.
- Counts: `grep -rnE 'seven kinds|first seven rows|first two rows|six kinds|five refusals|last five rows' skills docs README.md`.
  - "seven kinds of stop" and "five refusals" are at PO:549; "The first seven rows" is at `spec/SKILL.md`:464. Both files are in the paths.
  - "six kinds" also stands in `grill` (lines 20, 176-189, 389, 417) and `ordo-init/templates/shared-rules.md`:28. Both stay true, since item 8 adds no seventh kind.
- `builder`, `send-back`: `shared-rules.md`:8 says a builder's unfinished report "is sent back to the same builder". `inline` is already an exception that PO Steps 6 states, so the line is no more false than now.
- `small text step`: README lines 30, 86 and 89, and the plan skills. See finding 1.
- `text step` as the short term: see finding 2.

Findings:

1. **README line 30 becomes false, and item 15 does not ask for it.**
   - It says `spec` has a fresh agent check the brief "except for a small text step (fewer than 20 lines and no script, test or configuration file)". Under item 4, a ten-line manuscript step with no script is a full step and is checked.
   - Item 15 asks for only two README changes: line 105 and the section "The plan skills".
   - Change to item 15: add README line 30, and say that the glossary's definition of "small text step" excludes a step whose executor is `paper` or `grant`.
2. **"Text step" already has another meaning in the files this step edits.**
   - `spec`, Steps 4: "A case of a text or judgment step is checked by reading." `spec/templates/brief.md`:36-37 says the same. There it means any step that changes text, such as this one. "Small text step" is built on that sense.
   - Item 4 itself uses the old sense ("as cases of a text step") beside the new one ("A text step is always a full step"). Read literally, the second sentence abolishes the small text step.
   - The brief leaves the term to the builder, so the collision can land.
   - Change: say that the term is not "text step", and that "small text step" and "text or judgment step" keep their sense. For example, use "paper or grant step", defined in `plan-terms.md`.

## 2. The step line

- Executors in place of academic-paper: items 2, 15.
- The step line with its one call, and the stop on a mixed step: item 3.
- "The call" with the input file `/spec` writes: item 4.
- Early questions and later stops, self-rule off: item 5.
- The table of answers and the cases that wait, self-rule on: items 6, 7, 8.
- Repair round and small fix through the skill: items 10, 11.
- The report, and the agents in the Agents section: item 9.
- Glossary, figures, README: item 15.
- Rulings:
  - D1: item 2. D2 and D3: item 3. D4: item 4. D5: item 5. D6: items 6 to 8.
  - D8: item 11. D9: item 9. D11: items 1, 14, 15.
  - D10: item 10, except as finding 7.1 says.
- ADR 0068: every bullet is served, except as findings 7.1 and 7.2 say.

Findings: none under this heading. The two departures are under heading 7.

## 3. Premises

- `academic-paper` lines: rerun, all as stated (PO 93, 98, 117, 143, 624; `land` 133; `plan` 258; `orchestrator-state.md` 12; `spec` 271; `plan-terms.md` 39, 43; `docs/glossary.md` 44, 48; `gen_figures.py` 1920, 2276; the two `.svg`; README 56, 105).
- Versions: `grep -n 'version:'` prints the seven values stated; `diagnose` is 3.1.0.
- Stops tables of `paper` and `grant`: read. Each row has an answer in item 6 or 7, the refusals included.
- `unattended.md`, "The stops of `paper`": exists, in the form stated.
- `final.md`: `paper` Steps 14 writes it; `grant` Rules say "A run writes no `final.md`". Matches.
- `/paper edit` items 1 and 5, `/paper revision` item 6, `grant` Steps 6: match.
- ADRs 0006, 0007, 0011, 0012, 0020, 0026, 0043, 0063, 0068: titles and quoted sentences match.

Findings:

1. **The premise on the run folder omits `lit-review`.**
   - The brief says a `paper` run keeps its records "in the parent of the manuscript's folder", with `revision-coach` and `rebuttal-audit` as the exceptions.
   - `paper`, Steps 5: "Lit-review has no manuscript, and its run folder is `paper-runs/lit-review-<date>/` in the folder the session runs in."
   - The orchestrating session runs in the main checkout. The output of a `/paper lit-review` step would land there, outside the worktree, and reach neither the review nor the landing.
   - Change: correct the premise. Add to item 2 that the session's working directory is the step's worktree while it makes the call and while the run goes on.

## 4. Cases and checks

- All sixteen cases were read against `docs/dev/change-standard.md` and the standards. They are cases of a step checked by reading, and each checks a text the step changes. The last one (a code step reads as before) checks preserved behaviour of changed files, which is consistent.
- "Verify before you report" 1 to 10 are consistent with the rules file.

Findings:

1. **The case "other steps go on" is false at the default configuration.** "Self-rule on, a revision whose citation check finds a claim ...: the run waits, the open item stays open, other steps go on" fails with `workers_at_once: 1`. The rule is missing; see finding 6.1.

## 5. The question

- The check on the step's line: no. `/refute` judges each item against the brief, and the user reads the table of answers.
- Each case: no, as long as the report quotes the sentences that give the result, which the brief requires.
- Verify 4 and 5 (searches): alone, yes, since the name can go while the rule replacing it is wrong. `/refute`'s item verdicts cover that.
- Verify 1, 2, 3, 6, 7, 8: facts only (sync, tests, character set, figures, description length, no academic change). They do not claim to show the goal.
- Verify 9: yes; see finding 1.
- Verify 10: a reading, no.

Findings:

1. **Verify 9 passes with a wrong answer in every row.** It asks only that "the report names the row of the new tables that answers it, and no row is missing".
   - Change: for each row, the report gives the new table's answer and its "waits when" beside the words of item 6 or 7, and says whether they agree.

## 6. Implied inputs

This is a text step, so no input list for code is due. The situations below are ones that a session following items 1 to 14 would meet and find no answer for, or two answers.

Findings:

1. **A waiting run blocks the whole loop when `workers_at_once` is 1, which is the default** (`plan/templates/plan.yaml`:21).
   - Items 5 and 12 say a waiting run "holds only its step, and the loop goes on with other steps".
   - PO, "Two steps in flight": the limit is "counted over the dispatch blocks of every open plan", and a step is in flight from the start of its `/spec`. The waiting step keeps its dispatch entry, so no other step can start.
   - Change to item 12: say whether a step whose run waits for the user counts toward the limit. The only reading that keeps D5 is that it does not count while it waits. Name PO "Two steps in flight" and `spec` "What it reads" 3 and Steps 1 as places to change. Add a case with `workers_at_once: 1`.
2. **"One run at a time" and a waiting run contradict each other.**
   - Item 12 says "The session makes one run of `paper` or `grant` at a time" and also "A run that waits for the user holds only its own step". It does not say whether a second run may start while the first waits, or what happens when the reply to the first arrives during the second.
   - Change: a run that waits does not count as the one run, and a reply that arrives while another run works is given once that run waits or ends.
3. **Nothing on disk says whether a run ended, waits or was cut off.**
   - PO, "Resuming", checks the builder "by its agent id in `session_id`"; here that value is `paper` or `grant`. From round 1 on, a report already exists, so its presence proves nothing. `grant` writes no `final.md`.
   - Item 12 covers only "the end of its session". A compaction inside the same session is not covered, although the skill's agents may still be running.
   - `paper` shows its final message before the stop "The reply to the closing review", so "once the run has ended" (item 9) is ambiguous too.
   - Change: the session writes to `agents/briefs/<step>-answers.md` a line when each run starts (the call, the run folder, which run it is: build, further run, round n or small fix) and a line when it ends, the reply to the closing review included. Add to PO "Resuming" how these lines are read, and what is done after a compaction.
4. **The state restored after a cut-off run is wrong for three kinds of run.** Item 12 restores "the base, or the round's snapshot".
   - For a small-fix run (item 11), the last snapshot predates the last round, so restoring it discards that round's repair.
   - For the further run of item 9, the base discards the first run.
   - For a step prepared again with its patch, the base lacks the patch.
   - Change: before every run after the first, and before the first run of a step prepared with a patch, the session copies the changed files aside as PO Steps 8 does for a round. A cut-off run is restored from the copy made before that run.
5. **The skill's stops use up `/spec`'s two-stop limit.**
   - `spec`, "Steps / A stop" 3: "A step stops at most twice before its build, counted as the open items under its Step 0." `self-rule.md`, "The counts": "An item closed under self-rule counts as a stop of its step".
   - Items 5 and 8 book each later stop, and each answer that chose between texts, as an open item. A run with an outline and a closing review already makes two.
   - When that step is taken back out of main and prepared again, any stop of `/spec` is then "A step that does not converge", and the step is refused.
   - Change to item 8: a stop raised by `paper` or `grant`, and an answer closed under self-rule, is not counted there. Name both places.
6. **The early questions have no Stops row, and under self-rule a missing fact would be answered by the orchestrator.**
   - Item 3 gives its stop a row in `spec`'s "Stops"; item 5's one stop gets none, nor does item 6's "`/spec` raises such a missing fact before the build, under self-rule too".
   - `self-rule.md`, "Closing an open item", closes any item outside the six kinds "whether a skill the loop invokes raised it or the loop's own "Stops" did". Item 8 exempts only "a stop that waits", a row of PO. So a missing fact raised by `/spec` would be closed with a made-up recommendation, against ADR 0068.
   - Change: add a `spec` Stops row for the questions of the call. Say that under self-rule it is raised only for a fact nothing holds, and that `self-rule.md` keeps it open. Name the other sentences that restate the closing rule: PO Steps 3, and the bullets under PO's "Stops" table at lines 568 and 571.
7. **A file the call reads may not be in the worktree.**
   - Item 3 checks that each file "exists", on main's checkout; item 4 gives each path "in the step's worktree". A comments file the user has just saved and not committed, or materials that git ignores, exist in the first and not in the second. The run then ends at "An argument that does not exist" or "A missing input".
   - Change: `/spec` checks each file at main's head. A manuscript, application or `.bib` not committed is a stop. A comments, edits or material file not committed is copied word for word into the ledger input file, or named by its absolute path in the main checkout and read only.
8. **Added requirements would be answered in the letter to the referees.**
   - Item 4 puts the brief's requirements after the user's input in one file. For `/paper revision` with referee comments, every comment becomes an item, and `response-letter` item 1 writes "a response for each referee point".
   - Item 10 guards the repair input against this; item 4 does not guard the first input.
   - Change to item 4: the added part stands under a heading of its own that says these are requirements of the authors, no referee comments, and that the response letter leaves them out.
9. **A finding in a response letter is repaired by a run that revises the manuscript again.**
   - Item 10 repairs it "by one run of the step's own call". For a revision step that is `/paper revision` over all referee comments, on text already revised for them.
   - `paper` has the mode for this: `/paper response-letter <main.tex> <comments file>`, "The letter for a revision already made", which changes no other manuscript file.
   - Items 10 and 11 also do not say what happens to an existing letter, `.docx` or other converted file when a repair or a small fix changes the text it was made from.
   - Change: a letter is repaired with `/paper response-letter`; a converted file or `grant-fields.md` with the step's own call. After a repair run or small fix that changes the text, the session checks whether such an output is stale and makes it again the same way. Decision 4 of the brief changes with it.
10. **Repair and small-fix runs ask the mode's questions again.**
    - `/paper revision` raises "The session's questions" and `/grant revise` raises "The intake" on every run. Item 10 sends these to "items 5 to 8", so with self-rule off the user is asked again at each round and each small fix, and a one-word fix by `/grant revise` starts a whole `/writing` review.
    - Change: these runs take the answers from the brief and the answers file, and only a question neither holds reaches the user. State what the row Closing review is for a repair run and for a small-fix run.
11. **The report is not kept up after the first run.**
    - D6 and the gate want every answer in the step's report. Item 9 writes the report once, after the first run. No item says that a round's run or a small-fix run adds its rows, answers, closing message and run folder.
    - `land`'s Stops row "The step not ready" compares the refuter report's age with the builder's report. With `repair_rounds: 0`, a report rewritten after the small fix makes the only review look old, and `/land` refuses.
    - Change to items 10 and 11: the session adds a section per run to the report, and `land`'s row says that a section added for a small fix does not make the review stale.
12. **The fix step of a replaced choice has no call.**
    - `self-rule.md`, "The review of a choice", dictates the line `- <k> <what changes to follow C<n>>; check: <the check> ...`. For a manuscript or application, item 3 makes `/spec` stop on it.
    - Change: item 3 names this line, and any other place that writes a step line (PO "What earns a step of its own"; `spec` "Steps / A ruling" 2), and has it carry `call:`.
13. **A red check on main caused by a run record has no repair.**
    - Item 9 lands the run folder. A verify list with a character-set check over all tracked files, as this repository's has, goes red on a non-ASCII character in a record. Item 11 covers only a check that fails "because of the text", and no `/paper edit` run changes a record.
    - Change: say who closes it. Also have `/spec` put the character-set check over the text and the run folder among the brief's checks, so that it shows before `/land`.
14. **`review: earned` has no reading for these steps.** PO, "The review, earned", decides from "the builder's last three landing reports", and here there is no builder.
    - Change: say that such a step is always reviewed, or whose record counts.
15. **Run by hand, `session_id` has two values.** `spec` Steps 9 says "Run by hand, the session writes itself as the identity", and that the executor is the configuration block's default until the orchestrator chooses. Item 2 says `session_id` holds `paper` or `grant`; by hand nobody chooses.
    - Change to item 2: `/spec` writes the executor `paper` or `grant` at its Steps 9 from the step's call, and the identity is the skill's name by hand too.
16. **`land` Steps 1 stops only "the step's builder and every reviewer".** An agent of the skill still listed is not covered.
    - Change to item 11: add the skill's agents to that step and its check.

Cases to add for the above: a waiting run with `workers_at_once: 1`; a fact missing at `/spec` with self-rule on; an uncommitted comments file; a finding in the response letter; a small-fix run cut off; a step prepared again after a run that made two choices.

## 7. ADRs

- Touched and named by the brief: 0006, 0007, 0011, 0012, 0020, 0026, 0043, 0063, 0068.
- Touched and not named: 0004, 0005 (finding 3).
- Read, no contradiction: 0010 (verify list kept equal), 0059 (rulings file name), 0062 (edit mode), 0064 (runner blocks), 0023 and 0031 (closing review of `paper`, unchanged here).
- The other records govern `paper`'s inner roles and literature search, `writing`, `researcher`, `handbook`, `submit`, `tutor`, `wizard`, `codebase-design` and the cost script. No file they govern changes.

Findings:

1. **Item 10 contradicts ADR 0068 and D10 on the number of runs in a round.**
   - ADR 0068: "A repair round is one run". D10: "one run of the skill in the step's worktree per round". Item 10 opens with "A round is one run", then says "An item `edit` refuses goes to one `/paper revision` run within the same round", and adds a further run of the step's own call for other outputs. One round can then hold three runs.
   - Change, following the ADR: a refused item is left to the next round or raised to the user, as item 11 already does for a small finding, and a finding in another output gets its own rule. If more than one run per round is wanted, that changes the ADR's sentence and D10, and it goes to the user.
2. **Item 4 lets a requirement reach the skill without an input file.** It allows added requirements to "stand as answers to its questions". ADR 0068: "every requirement of the brief reaches the skill through an input file of the form the mode reads".
   - Change: for a mode with no comments file, the requirements stand in the ledger input file, which is given as one of the materials.
3. **ADRs 0004 and 0005 are touched and not named.** Item 8 books answers as choices.
   - 0004: "A decision taken under self-rule is booked as a bullet whose first line ends "(self-rule)"."
   - 0005: "Every choice taken under self-rule ... is written to `<ledger_root>/choices.md`".
   - Item 8 writes the other answers only to the answers file and says they "are not open items". The brief should name both ADRs and say why those answers are not choices in their sense: D6 sends only an answer that chose between different texts to the choices file.
4. **ADR 0012 is named by its title only.** The sentence that binds items 11 and 12 is "A landing runs from its cherry-pick to its commit before the session makes any other commit or starts any other skill."
   - Item 12's "a landing apart from the run's own applies" does not say how the two are kept apart.
   - Change: quote the sentence. Say that while a landing runs, the session makes no apply, no agent start and no answer of a `paper` or `grant` run.

## 8. Dictated text

- Item 3, ``the introduction revised for the coauthors' comments; call: `/paper revision paper/main.tex paper/comments.md`; the check: ...`` (brief, "What to build" 3): holds; marked as made up; the call matches `paper`'s Quick start.
- Item 9, `- <agent id>: <paper or grant> <role> of step <n>, <served model>`: holds. It fits the bullet form `plan_cost.py`:114 reads, under the role kind "other".
- Item 4, the section name "The call"; items 4, 8 and 10, the file names `<step>-input.md`, `<step>-answers.md`, `<step>-round-<n>-input.md`; item 1, `references/paper-and-grant-steps.md`: labels and paths, hold.
- Items 6 and 7: the brief says "their wording is the builder's", so they dictate no text.

Findings: none.

## Declined to judge

- That `gen_figures.py` and `gen_academic_pipeline.py` leave `docs/figures` unchanged on the unchanged tree: running them writes files. Settled by running both and `git status --short docs/figures`.
- The two test and sync commands of "Verify before you report" 1 and 2 were not run; they are checks of the finished step.
- Whether the answers of items 6 and 7 are the ones the user wants: the step's check gives that reading to the user. I checked only that they cover every row and agree with ADR 0068's waiting cases.
- The text of `research-hub` (step 1a) was not read.

Agent usage: aecd4b41fb728335e, claude-opus-5-6, 317025 tokens, 39 tool uses, 4.2 minutes.

## Closed (the session's change to the brief for every finding above, and each dictated line added after the check, made before the preparation commit)

- 1.1: "What to build" 15 names README line 30 and the glossary's "small text step".
- 1.2: the terms are "manuscript step" and "application step", given at the head of "What to build"; "small text step" and "text or judgment step" keep their sense.
- 3.1: the premise names `lit-review`'s run folder; item 2 has the call made with the worktree as the folder the session runs in.
- 4.1 and 6.1: item 12 leaves a waiting run out of the count; a case with `workers_at_once: 1` is added.
- 5.1: "Verify before you report" 9 compares each answer with the words of items 6 and 7.
- 6.2: item 12 says which run is worked and when a reply is given.
- 6.3: item 8 adds the entry's key `run`; item 12 says how "Resuming" reads it.
- 6.4: item 12 has a copy made before each run on text that differs from the base.
- 6.5: item 8 leaves the stops and answers of a run out of both counts.
- 6.6: item 5 gives the early questions a row in `spec`'s "Stops" and keeps a missing fact open under self-rule; item 8 names the sentences that restate the closing rule.
- 6.7: item 3 checks the files at main's head and says what happens to one that is not committed.
- 6.8: item 4 gives the added requirements a heading of their own that keeps them out of the response letter.
- 6.9: item 10 repairs a letter with `/paper response-letter` and has the session read such an output after a run that changes the text; decision 4 is changed.
- 6.10: item 10 takes the answers from the brief and the answers file, with no closing review.
- 6.11: item 9 adds a section per run to the report; item 11 says the small fix's section does not make the review stale.
- 6.12: item 3 names the other places that write a step line.
- 6.13: item 9 puts the character-set check before the landing and says who closes a hit.
- 6.14: item 13 reviews such a step under `review: earned` as under `every`.
- 6.15: item 2 has `/spec` write the executor from the call, by hand too.
- 6.16: item 11 adds the skill's agents to `land`'s Steps 1.
- The cases heading 6 asks for: added under "Cases".
- 7.1: item 10 holds a round to one run.
- 7.2: item 4 names the ledger input file among the materials.
- 7.3: ADRs 0004 and 0005 are named, with why the other answers are no choices.
- 7.4: ADR 0012's sentence is quoted; item 12 says what the session does not do during a landing.
- Dictated lines added after the check: none.
