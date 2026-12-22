# Step 1 refuter report (on .agents/worktrees/32-researcher-keeps-a-project-at-the-level-of-its-claims-1, base 6ee0666c)

`SKILL.md`, `references/` and `agents/` below are those of `skills/academic/researcher/`. "item" with a number is an item of "research" unless another subsection is named.

## Verification (rerun by the reviewer)

```
1. character-set check over the changed and new files: printed nothing, exit 0
2. python3 skills/ordo/ordo-init/templates/sync_rules.py . --only glossary
   ok: the plan-terms block equals the template
3. python3 docs/figures/gen_figures.py, on a copy of the tree: exit 0
   diff -r of the copy's docs/figures against the worktree's: no difference
   git status --short docs/figures (worktree):
    M docs/figures/academic/researcher/lifecycle.svg
    M docs/figures/academic/researcher/research.svg
    M docs/figures/academic/researcher/revision.svg
    M docs/figures/gen_figures.py
4. description length and version: 1015 4.0.0
5. grep "good enough|what was set|...": two lines, SKILL.md:540 and references/project_layout.md:61, both on an older README's value (requirement 35)
6. own pointer check (item numbers against each subsection's item count, stop names against the Stops table, quoted sections against the headings of the named page): nothing left but <its name> (a placeholder), the page of `paper`, and two pointers this step did not write
Report's quotes: 106 "file, line N" quotes compared with the files, 0 mismatches
Report's git diff --numstat and wc -l tables: equal to the rerun (the report's total leaves out the report itself)
```

The three figures were rendered with rsvg-convert. No label overlaps another, and each can be read at full size.

## Verdicts

Items of the brief's "What to build":

- 1: holds, `references/targets.md` "The target of a claim", "targets" item 1, item 5.
- 2: holds, item 4 and "targets" item 1.
- 3: holds, `references/targets.md` "The target of a claim".
- 4: holds, `references/project_layout.md` "The README" 6.
- 5: holds, item 4 and "The count of methods".
- 6: violated, Spec 14.
- 7: holds, `references/targets.md` "The venue level of a paper".
- 8: holds, "targets" item 2.
- 9: holds, the sentence under the table in the venue level's form.
- 10: holds, "targets" item 3.
- 11: holds, `agents/level_judge_agent.md`, "targets" item 3, item 15.
- 12: violated, Spec 2 and Spec 3.
- 13: holds, item 9.
- 14: holds, item 9.
- 15: holds, item 6, `references/research_brief.md`, both agent pages (Spec 13 is a gap beside it).
- 16: holds, "Reading against the targets", named by items 6, 7, 8, 10 and 13.
- 17: holds, "The report" of both agent pages.
- 18: holds, item 6 and the brief's form.
- 19: holds, "Reading against the targets".
- 20: violated, Spec 5.
- 21: holds, the Stops row and "A claim below its target".
- 22: holds, the Rules bullet "No session writes a narrower claim".
- 23: holds, "The count of methods".
- 24: holds, "Validation data and the final comparison".
- 25: holds, the same section and item 11.
- 26: violated, Spec 7 and Spec 9.
- 27: holds, the brief's line "Data read", the reviewer's list, the two tables, "A claim with no baseline or no dataset".
- 28: violated, Spec 1.
- 29: holds, item 5 and "Confirmed on".
- 30: holds, the replaced-claim line.
- 31: holds, the form is the brief's.
- 32: holds, the `### <paper>` form.
- 33: holds, the two tables.
- 34: holds, `references/project_layout.md` "The README".
- 35: violated, Spec 8.
- 36: violated, Spec 11.
- 37: violated, Spec 10.
- 38: holds, "idea" item 10.
- 39: violated, Spec 4 and Spec 12.
- 40: holds, "full" item 5.
- 41: violated, Spec 6 and Spec 15.
- 42: holds. The fourteen refusals counted, and the level judge is named in Rules.
- 43: holds, 4.0.0 and 1015 characters; `references/novelty_page.md` and `references/slurm.md` read.
- 44: holds, the entries read against the pages.
- 45: violated, Spec 16.
- 46: holds, ADR 0065's last bullet and the four status lines agree.

Cases of the brief's "Cases":

- 1: met, "targets" item 1 and item 5.
- 2: met, "targets" item 2.
- 3: met, "targets" item 3.
- 4: met, item 9.
- 5: met, "A claim below its target", manual setting.
- 6: met, the same section, automatic setting.
- 7: met, "The count of methods" and Compare's completion criterion.
- 8: met, the count read on the four leads stops after the fourth.
- 9: met, "A fix of faulty code uses up no method".
- 10: met, "Validation data and the final comparison".
- 11: met, item 15 and "pivot" items 6 and 7.
- 12: met, "pivot" items 3 and 6.
- 13: met, item 5.
- 14: met, "targets" item 4.
- 15: met, "targets" item 4 and item 9.
- 16: met, "idea" item 11.
- 17: met, "A stronger claim" (inside `research`; `full` is Spec 11).
- 18: met, item 15.
- 19: partial, it is no dead end and no method, but its result cannot go on to Consolidate: Spec 3.
- 20: partial, no second question from the session, but the reviewer's page reports the allowed opening as a finding: Spec 6.
- 21: met, "What the user's answer does", last bullet, and Compare's criterion.
- 22: met, item 9.
- 23: met for the stop and the offer. What follows a replacement is Spec 5.
- 24: met, item 2 and "pivot" item 2.
- 25: met, item 2.
- 26: met, items 5, 9, 11, 12, 16 and 17 with "A claim with no baseline or no dataset".
- 27: met, the row written before the submission (Spec 9 is the interruption between the two).
- 28: met, item 15.
- 29: met, item 15 and "Opening the test data again".
- 30: met, "A claim below its target", automatic setting.
- 31: met, "pivot" items 4 and 6.

## 1. Spec

1. SKILL.md, "research" item 2: "16 for Consolidate and 18 for the end of `research`"; what is wrong: a finished project always resumes at item 18, which only sends the closing message. Yet `revision` item 4 and `references/targets.md`, "A claim below its target", offer `/researcher research <project folder>` as the way to a pivot or a changed dataset, and "revision" item 5 keeps the end of `research` as the stage that stands. Failure scenario: in `revision` a main claim is shown false, the user types the offered line, item 2 finds the end of `research`, and the run closes with no pivot and no Compare. The same happens when the user agrees to a stronger claim at item 18: the target rises, and no text sends the claim back to Compare. Serious: it leads a run wrong. Verdict: 28 violated.

2. SKILL.md, "research" item 15: "Each gap that more experiments can supply becomes a campaign (item 12), which counts as no method."; what is wrong: a gap in the breadth of evidence usually needs a dataset the project does not hold, and no text sends it to item 5. The Stops row "The dataset" lists its occasions and a gap is not one, while `revision` has a rule for exactly this. Failure scenario: the judge says the venue's papers use three datasets and the project has one (the glossary's own example). The session starts a campaign on a dataset it chose itself, with no licence or limits shown and no training, validation and test data named, or it has no next move. Serious: it leads a run wrong. Verdict: 12 violated.

3. SKILL.md, "research" item 15: "A result that does not beat the baseline goes neither to Consolidate nor to `manuscript`."; what is wrong: item 14 says a gap campaign's result with no lead over the baseline needs no diagnosis and is no dead end. Item 15 then bars that same result from Consolidate. "full" item 5 is done only when "each result the paper reports beats the baseline", or on the user's word for a partial or unfinished result that beats it. Failure scenario: an ablation closes the gap in "Supporting analysis" and shows no lead over the baseline, as an ablation does. Item 15 forbids consolidating it, and `full` offers only the way back to Experiments, so the paper cannot hold the analysis the venue asks for. The brief's requirement 39 has the same tension with its requirement 12, so the wording may need the orchestrator's ruling. Serious: two different next moves. Verdict: 12 violated, case 19 partial.

4. `references/research_stages.md`, "Build": "Each claim's early test has been read against its target and did not fail, or the claim needs none because it already has a result of Baseline or of a later stage."; what is wrong: the brief asks only that each early test is read against its target. The added "did not fail" has no exception for a claim the user dropped or went on with, although `references/targets.md`, "What the user's answer does", allows both. Failure scenario: a supporting claim's early test shows it false in Build and the user drops it. Its test still failed and it has no later result, so Build never completes. The same holds when the user goes on with a claim as an approved change. Serious: read word for word, the run cannot leave Build. Verdict: 39 violated.

5. `references/targets.md`, "A claim below its target": "Another supporting claim in place of a dropped one gets its target by "targets" item 1."; what is wrong: this is the only next move given. "targets" item 1 leaves "Confirmed on" and the early test's data to the stop "The dataset", which nothing raises again. Only item 9 (in Build) and "targets" item 4 (projects without targets) order an early test. Item 15 has no bullet for a claim that is not tested yet and has no campaign. Failure scenario: in Compare a supporting claim is shown false and the user names another. The new claim gets an incomplete target, no early test and no campaign. Compare's criterion cannot hold, and no item sends the work on. Serious: no next move. Verdict: 20 violated.

6. `agents/research_reviewer_agent.md`, "How you work" 5: "Test data read outside a final comparison or an opening the README records."; what is wrong: item 10 writes the opening's row before the job is submitted, which is after the review of item 8. For a referee comment, the user's word stands in `state.json` (`test_data: open_again`), which the reviewer is not given. For a gap, no text writes the word into the README or the brief before the review. Failure scenario: a comment's opening was confirmed at the split. The reviewer finds no row in the README and reports a finding that makes a result false. The builder cannot fix it, and after the third review the run stops at "A piece of code that does not pass its review". Serious: it can block a permitted run. Verdict: 41 violated, case 20 partial.

7. `references/research_brief.md`, "The small local test": "the one command that runs the piece on a small input"; what is wrong: for a final comparison the brief's "Data read" names the test data, and the builder's rule allows reading what that line names. No text says the small local test of such a piece reads no test data. The builder may run it 3 times and the reviewer again, before the opening's row is written and before the code is reviewed. The list in item 8 of jobs that wait for the review also leaves out the final comparison, although `references/slurm.md` says "every other job". Failure scenario: the small input is a slice of the test set. The builder sees test scores on it and changes the code, and the README records no opening. Serious: test data is read without a record or the user's word. Verdict: 26 violated.

8. SKILL.md, "targets" item 4: "The work goes on from the stage that stood before the targets were asked, or from Compare when that stage is later and a claim has not reached its target or no comparison with the venue level stands."; what is wrong: the bullet has no exception for `revision`, where no level judge runs, so no comparison ever stands. "revision" item 5 says the end of `research` stays the stage that stands, and the Stops row says the run goes on to the campaigns. Failure scenario: `revision` on an older finished project sets the targets, and the item then writes Compare as the stage where the work goes on. The README and the revision name different stages, and a session that resumes with `/researcher research` starts at Compare in the middle of a revision. Moderate. Verdict: 35 violated.

9. `references/targets.md`, "Validation data and the final comparison": "reads the job of a row that says `running` in place of submitting it again"; what is wrong: the row is written before the submission and the job id after it, so a row can stand with no job. Failure scenario: the session ends between the two. The next one finds `running`, no job id and no log. It may not submit, and it has nothing to read. Minor, rare: no next move. Verdict: 26 violated.

10. SKILL.md, "pivot" item 7: "and each other claim the choice drops as `dropped by the user`", against "idea" item 10: "`idea` changes no other line of a target"; what is wrong: "pivot" item 7 has `idea` write a "Stands" line that "idea" items 10 and 11 forbid it to change. A user who drops a claim with a target in an interview ("idea" item 7 offers "the claim dropped") has no way to have it written either. Failure scenario: alternative A2 drops C2, `idea` keeps every line of C2's target as its own items say, and Frame, Build and Compare go on asking for C2. Moderate. Verdict: 37 violated.

11. SKILL.md, "Stops", introduction: "A stop of `research`, whatever it is, also shows each proposal for a stronger claim", with item 18: "Inside `full`, this item is left out"; what is wrong: in `full`, a proposal that arises at the last comparison has no stop to appear at. "full" item 5 stops only for a result that falls short, and the stops of `manuscript` are no stops of `research`. The brief says "at the next stop, whatever that stop is". Failure scenario: `full` under the automatic setting, the final comparison exceeds the target, the judge finds no gap, and the paper is written at the lower claim without the user seeing the proposal. Moderate. Verdict: 36 violated.

12. `references/research_stages.md`, "Compare": "To Experiments, for a final comparison and for a gap of the venue level", against SKILL.md item 6: "in Compare, a dead end to keep, the code of a final comparison"; what is wrong: two pages name different stages for the final comparison. Item 12, where Experiments resumes, also says "Run each method on the validation data." with no exception for it. Failure scenario: a session that resumes at Experiments with the final comparison's code reviewed and not submitted reads item 12 and runs the method on validation data. Minor. Verdict: 39 violated.

13. SKILL.md, "research" item 6: "The brief of a proof names `notes/proof-<claim>.md` as the file the builder writes."; what is wrong: every method for one claim writes the same file, and the way to keep a dead end (item 14) covers only code moved into `code/attic/`. Failure scenario: the second proof of C1 overwrites the first. The first table's row, the "Stands" line and a pivot page's "What was learned" then point at evidence that is gone. Minor: the brief gives the file name, so the orchestrator decides. Verdict: none.

14. SKILL.md, "research" item 18: "A further paper the user asks for in words is written in `manuscript-<name>/`"; what is wrong: a paper named at the end of the run gets no venue, no claims, no venue level, no early check and no comparison, although the introduction says each paper is held to the level of its venue. Failure scenario: the user asks for a second paper at item 18, runs the `manuscript --manuscript` line, and that paper is never read against a venue level. Minor to moderate. Verdict: 6 violated.

15. SKILL.md, "revision" item 4: "It arises under the manual setting when the user, at the stop "A claim below its target", stops trying methods for the comment."; what is wrong: the old stop was raised for any result that does not beat the baseline. The new one needs a claim below its target. Failure scenario: a referee asks for an analysis on a point no claim covers, under the manual setting, and its result does not beat the baseline. No claim is weakened, so no stop is raised, the comment does not count as answered, and no next move is given. Moderate. Verdict: 41 violated.

16. docs/figures/gen_figures.py, `researcher_revision`: `Edge("FC", "CO", "every results comment answered")`; what is wrong: the only drawn ways to Consolidate are through the final comparison or "text alone". In the text, a comment is answered by any result that beats the baseline ("revision" item 3), often with no final comparison. The box says "where a claim needs one", but no arrow shows the other way. Failure scenario: a reader concludes that every comment opens test data. It only reads badly. Verdict: 45 violated.

## 2. Proof

- none

## 3. Standards

- SKILL.md, "research" item 16: "A finding of that reading sends the work back to Experiments, and Consolidate then has the proof read once more. A second such reading with a finding is the stop "A number that does not reproduce"."; what is wrong: several rules in one bullet, against `docs/dev/skill-layout.md`, "Lists and tables", one rule per bullet. Item 15, "After those campaigns the comparison runs once more. It runs at most twice by itself ...", has the same form, and the report's list of departures names neither. Failure scenario: a reader checking the count of repeats can miss the second rule. It only reads badly. Verdict: none.

No private file, person, project or history was found in the changed shipped files.

## 4. Behaviour

- none

## Declined to judge

- Whether the README's lines 99 and 127, the figure's legend and its note had to change more for requirement 45: they are true of the figure as drawn, and leaving the pivot to the note is the orchestrator's call.
- How often a session would resolve Spec 4, 9 and 12 by common sense: only the runs of step 3 can settle it.

Reviewer usage: a5daaeae89be8a6a8, claude-opus-5-6, 272705 tokens, 37 tool uses, 5.8 minutes.

## Repair round 1, refuted (step 1 of plan 32, worktree .agents/worktrees/32-researcher-keeps-a-project-at-the-level-of-its-claims-1, base 6ee0666c)

`SKILL.md`, `references/` and `agents/` are those of `skills/academic/researcher/`. "item" with a number is an item of "research" unless another subsection is named.

```
1. character-set check over the changed and new files: printed nothing, exit 0
2. python3 skills/ordo/ordo-init/templates/sync_rules.py . --only glossary
   ok: the plan-terms block equals the template      (exit 0)
3. python3 docs/figures/gen_figures.py, on a copy of the tree: exit 0
   cmp of every docs/figures svg, worktree against copy: no difference
   git status --short docs/figures:
    M docs/figures/academic/researcher/lifecycle.svg
    M docs/figures/academic/researcher/research.svg
    M docs/figures/academic/researcher/revision.svg
    M docs/figures/gen_figures.py
4. 1015 4.0.0
5. grep "good enough|what was set|...": two lines, SKILL.md:578 and references/project_layout.md:61, both on an older README's value (requirement 35)
6. the pointers of the round's delta, read against the places they name: no dead pointer found
7. read of the delta against the standards: see Standards
report's "file, line N" quotes: 134 compared; 133 found as printed, the other is a table row quoted with its cells joined
report's git diff --numstat and wc -l tables: equal to the rerun
revision.svg rendered with rsvg-convert: no overlapping or unreadable label
```

## The rulings

The scenario of the first review no longer happens for rulings 1 to 16, with the limits named here. No closure removed a rule in place of fixing it, and I found no fix that reaches beyond its finding.

- 1: built; the offered line now reaches the pivot. Gaps: Spec 5, 6, 8, 9, 10.
- 2: built (dataset stop, then campaign). The brief of its first opening contradicts it: Spec 1.
- 3: built as written.
- 4: built as written; a claim dropped outside that stop still blocks Build: Spec 3.
- 5: built in one place, "A claim added after Frame". Its steps move the stage: Spec 2, 4.
- 6: built; its two-value wording of the opening is wrong for another dataset: Spec 1.
- 7: built.
- 8: built; consequence for a later `research` call: Spec 7.
- 9: built.
- 10: built (see Spec 3).
- 11: built; one edge: Spec 11.
- 12: built.
- 13: built.
- 14: built; an interrupted further paper is lost: Spec 8.
- 15: built.
- 16: built.
- 17: not fully built: Standards 1.

## Verdicts

Requirements, over the whole diff, read with the rulings:

- 1: holds, targets.md "The target of a claim", "targets" item 1, item 5.
- 2: holds, item 4, "targets" item 1.
- 3: holds, the form in targets.md.
- 4: holds, project_layout.md "The README" 6.
- 5: holds, item 4, "The count of methods".
- 6: holds, "targets" item 2, item 18.
- 7: holds, "The venue level of a paper".
- 8: holds, "targets" item 2.
- 9: holds, the sentence under the venue level's table.
- 10: holds, "targets" item 3.
- 11: holds, agents/level_judge_agent.md.
- 12: violated, Spec 1.
- 13: holds, item 9.
- 14: holds, item 9.
- 15: holds with ruling 13, item 6, the brief's form, both agent pages.
- 16: holds, "Reading against the targets".
- 17: holds, "The report" of both agent pages.
- 18: holds, item 6, the brief's form.
- 19: holds, "Reading against the targets".
- 20: violated, Spec 2 (the way "another supporting claim").
- 21: holds, the Stops row, "A claim below its target".
- 22: holds, the Rules bullet "No session writes a narrower claim".
- 23: holds, "The count of methods".
- 24: holds, "Validation data and the final comparison".
- 25: holds, the same section, item 11.
- 26: violated, Spec 1.
- 27: holds, "Data read", the reviewer's list, the two tables.
- 28: holds, "pivot" items 1 to 7 (Spec 10 is the entry ruling 1 added).
- 29: holds, item 5, "Confirmed on".
- 30: holds, the replaced-claim line.
- 31: holds, the form.
- 32: holds, the `### <paper>` form.
- 33: holds, the two tables.
- 34: holds, project_layout.md.
- 35: violated, Spec 7.
- 36: holds, "A stronger claim" (Spec 5 is what follows the user's yes).
- 37: holds, "idea" items 10 and 11.
- 38: holds, "idea" item 10.
- 39: violated, Spec 3.
- 40: holds, "full" item 5.
- 41: holds, "revision" items 2 to 4.
- 42: holds, Stops, Anti-patterns, Rules.
- 43: holds, 4.0.0, 1015 characters.
- 44: holds, the glossary entries.
- 45: holds, the three figures and README.md.
- 46: holds, ADR 0065 and the four status lines.

Cases, by reading:

- 1: met, "targets" item 1, item 5.
- 2: met, "targets" item 2.
- 3: met, "targets" item 3.
- 4: met, item 9.
- 5: met, "A claim below its target", manual.
- 6: met, the same, automatic.
- 7: met, "The count of methods", Compare's criterion.
- 8: met, the count stops after the fourth method.
- 9: met, "A fix of faulty code uses up no method".
- 10: met, "Validation data and the final comparison".
- 11: met, item 15, "pivot" items 6 and 7.
- 12: met, "pivot" items 3 and 6.
- 13: met, item 5.
- 14: met, "targets" item 4.
- 15: met, "targets" item 4, item 9.
- 16: met, "idea" item 11.
- 17: met, "A stronger claim".
- 18: met, item 15.
- 19: met, item 14, "What goes on to Consolidate and to a paper".
- 20: met, item 6, the reviewer's page.
- 21: met, "What goes on to Consolidate and to a paper".
- 22: met, item 9.
- 23: met, "A claim below its target".
- 24: met, item 2, "pivot" item 2.
- 25: met, items 2 and 4.
- 26: met, "A claim with no baseline or no dataset".
- 27: met, item 2, the row and the job lookup.
- 28: met, item 15.
- 29: met, item 15.
- 30: met, "A claim below its target", automatic.
- 31: met, "pivot" items 4 and 6.

## 1. Spec

1. SKILL.md item 6, and references/research_brief.md "Data read": "The brief of a piece that reads test data names the opening it reads it in, the first one for its claim or a further one with the user's word quoted." followed by "A further opening with no word of the user yet is the stop "The test data opened again", before the brief is written."
   - What is wrong: the first opening of another dataset, for a claim already opened, is neither value. targets.md calls it "that dataset's own first opening" and item 15 sends a gap's campaign to it with no question. By item 6 it is "a further one" for the claim.
   - Failure scenario: claim C1 was opened on dataset A. The level judge asks for breadth, the user picks dataset B, the baseline and method pass validation, and the session writes the brief of the test run on B. Item 15 runs it; item 6 stops for the user's word before the brief. The same holds for a pivot-free second dataset named by a dataset cause.
   - Leads a run wrong (two next moves). Verdict: 12 and 26 violated.

2. references/targets.md "A claim added after Frame": "goes the whole way a claim goes, with the stage that stands unchanged" with "4. Have its early test built, read and run by item 9" and "5. Run its campaign by item 12."
   - What is wrong: item 9 ends "Done when Build's completion criterion holds and the README names Baseline as the stage that stands", item 12 ends "the README names Compare as the stage that stands". Only item 5 got the exception for a caller ("or the run is back at the item that called this one").
   - Failure scenario: in Build a supporting claim is replaced. Step 4 runs item 9, whose end names Baseline; or step 5 runs item 12, whose end names Compare while Build's pieces and the baseline are not done. In Compare, step 4 sends the README to Baseline.
   - Leads a run wrong. Verdict: 20 violated.

3. references/research_stages.md "Build": "For each claim, one of these holds:" ... "Its early test failed, and the user dropped the claim at the stop "A claim below its target"."
   - What is wrong: a claim dropped by a pivot's choice or in `idea` stays in the README with its target (ruling 10, "idea" item 10) and meets none of the four alternatives when it has no result and no failed test. Item 9 "each claim's riskiest assumption" does not exclude it either.
   - Failure scenario: a pivot in Build drops C2, not yet tested. Frame runs again, then item 9 briefs an early test for C2, or, if the session skips it, Build's criterion can never hold.
   - Leads a run wrong. Verdict: 39 violated.

4. SKILL.md item 2: "A claim with no target in a README that names the targets as standing is a claim added after Frame." and "A claim added after Frame that has not finished its steps is resumed at the step the README names"
   - What is wrong: a claim the user added in `idea` has no step in the README (`idea` writes none) and no `To do:` line. The item list still says "18 for the end of `research`".
   - Failure scenario: on a finished project the user adds a claim with `idea` and calls `research`. One reading goes to item 18 and closes, leaving the claim without target or test; the other starts "A claim added after Frame" at step 1.
   - Leads a run wrong (two next moves).

5. references/targets.md "Work to do on a finished project": "| A stronger claim the user agreed to | Compare | item 13 |"
   - What is wrong: "A stronger claim" says the proposal names "the further evidence it needs", and nothing runs that evidence. Items 13 to 15 act on a claim below its target, shown false, added, or whose validation result reaches the target. A claim raised to a wider scope that is not tested yet is none of these.
   - Failure scenario: the user agrees to "also holds under noisy labels". The run goes to Compare, finds no new result, Compare's criterion does not hold and item 15 names no move.
   - Leads a run wrong (no next move).

6. SKILL.md "revision" item 4: "Before that line is offered, the work it starts is written into the README" and targets.md "A line is removed once its work is done"
   - What is wrong: the line is written before the user answers, and nothing removes it when the answer is not to do that work.
   - Failure scenario: at "A comment the results do not answer yet" with a research question cause, the user has the comment answered in text alone. Weeks later a call of `research` on the finished project finds `To do:` and starts the pivot the user declined.
   - Leads a run wrong.

7. SKILL.md "targets" item 4: "In `revision` the stage that stands stays as it was, and the run goes on to the campaigns."
   - What is wrong: requirement 35 sends a project to Compare when a claim has not reached its target or no level comparison stands. After `revision` the targets stand, so item 4 never runs again, and no other item applies that rule.
   - Failure scenario: `revision` on an older finished project sets targets from the stronger wording; one claim no comment touches is below it. A later `research` call settles the venue and early check at most, then goes to item 18: the claim is never read against its target and the results are never compared with the venue level.
   - Leads a run wrong. Verdict: 35 violated.

8. targets.md "Work to do on a finished project": "| A further paper | Compare | "targets" item 2, as item 18 gives |" with "A line is read only while the README names the end of `research`, the oldest line first."
   - What is wrong: once Compare stands the line is not read, and the four parts of "targets" already stand from the first paper, so nothing resumes "targets" item 2 or 3 for the new one.
   - Failure scenario: the session ends after Compare is written and before the new paper's venue level. The next session resumes at item 13, and the further paper is forgotten or goes to item 15 with no venue level.
   - Leads a run wrong, narrow.

9. SKILL.md item 2: "A finished project with a `To do:` line goes on where that line sends it"
   - What is wrong: ruling 1's case of work asked in words stands only in targets.md, which the session reads "at each item of "research" ... that names one of its sections"; item 2 names it only inside the bullet conditional on a line existing.
   - Failure scenario: `research` on a finished project with "try one more method" and no line: the item list sends it to item 18, which closes the run.
   - Leads a run wrong, unless the session reads the page anyway.

10. SKILL.md "pivot" introduction: "or in a call of `research` on a finished project, and no claim is then called false" against item 1: "For a pivot the user asked for on a claim that is not false, the evidence is the level judge's report, or the evidence of the stop where the user asked."
    - What is wrong: the new entry has neither a level report nor a stop, and pivot_page.md's "Started" and "Why the question is left" have no form for it.
    - Failure scenario: item 1's "Done when the evidence stands with its file" cannot be met for a pivot asked for in words; the session invents a source or stalls.
    - Mostly reads badly: targets.md "To do" lets the user's quoted words stand as evidence.

11. SKILL.md "full" item 6: "On the user's yes to one, ... write `research` as the mode that stands into `## Next`, and go back to item 4."
    - What is wrong: item 4 runs "when the modes hold it", and item 3 can leave `research` out. A proposal left waiting in the README by an earlier run is then shown in such a `full`.
    - Failure scenario: yes to the stronger claim; items 4 and 5 are skipped; item 6 runs again and the manuscript is written with a raised target that nothing read in Compare.
    - Leads a run wrong, narrow edge.

## 2. Proof

- reviews/1-report.md "Repair round 1", row 17: "Items 15 and 16, and the other bullets of the diff with more than one rule" is not reproduced; see Standards 1. No other claim of the round failed to reproduce.

## 3. Standards

1. SKILL.md "full" item 6: "On the user's yes to one, write the approved change with its line of ..., remove the run folder Steps 3 just made, write `research` as the mode that stands into `## Next`, and go back to item 4." Item 15: "On such a dataset the campaign has the pieces of code the dataset needs built and read, and runs the baseline and the claim's fixed method on its validation data."
   - What is wrong: several rules in one bullet (skill-layout.md "Lists and tables", one rule per bullet), in bullets the round itself wrote.
   - Failure scenario: a reader misses the removal of the run folder or the build step. Reads badly. Verdict: ruling 17 not fully built.

No private file, person, project or history found in the delta.

## 4. Behaviour

- none

## Declined to judge

- The report's two one-off scripts of check 6: they are not given, so I read the delta's pointers instead.
- `squeue --name` and `sacct --name --starttime`: no scheduler to run them on; the report says they were not run.
- Under the manual setting, ruling 15 raises "A comment the results do not answer yet" "at once" also for an implementation cause that item 15 would send to Build: the ruling words it so.
- Whether `revision.svg`'s label "automatic: the methods run out" on the arrow to "A claim below its target" needs the qualifier its note gives to the other arrow: wording of a figure, no run depends on it.

Reviewer usage: a17c41cdb07dc63ae, claude-sonnet-5-6, 249044 tokens, 40 tool uses, 6.6 minutes.

## Closed

Paths are under `skills/academic/researcher/`.

First review:

- Spec 1 to 16 and Standards 1: closed in round 1 by rulings 1 to 17 of `agents/briefs/1-round-1.md`, at the places the table "Repair round 1" of `agents/reviews/1-report.md` names. The run over round 1 finds no scenario of Spec 1 to 16 left; what it finds beside them is below.

Run over round 1, each fixed at landing:

- Spec 1 (the first opening of another dataset): "research" item 6 and the line "Data read" of `references/research_brief.md` name it beside the two other openings.
- Spec 2 (an added claim moved the stage): `references/targets.md`, "A claim added after Frame", and the last bullets of items 9 and 12.
- Spec 3 (a dropped claim blocked Build): `references/research_stages.md`, Build, and item 9.
- Spec 4 (a claim added by `idea` had no step): item 2.
- Spec 5 (the further evidence of a stronger claim): `references/targets.md`, "A stronger claim" and the table of "Work to do on a finished project".
- Spec 6 (a `To do:` line for work the user declined): "revision" item 4 and the same section, which ask whether the work is wanted and remove the line on a no.
- Spec 7 (targets set in `revision` and never compared): "targets" item 4 and the table's row for it.
- Spec 8 (an interrupted further paper): item 18.
- Spec 9 (work asked for in words): item 2.
- Spec 10 (a pivot asked for in a call): "pivot" item 1 and `references/pivot_page.md`.
- Spec 11 (`full` without `research` among its modes): "full" item 6.
- Proof (row 17 of the report) and Standards 1 (several rules in one bullet): "full" item 6 and item 15 split.
