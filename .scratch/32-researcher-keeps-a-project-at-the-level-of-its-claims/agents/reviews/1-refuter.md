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
