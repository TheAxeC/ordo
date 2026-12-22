# Step 2 refuter report

Short names used below, all inside the worktree `/Users/axelfaes/workspace/ordo/.agents/worktrees/32-researcher-keeps-a-project-at-the-level-of-its-claims-2`: S is `skills/academic/researcher/SKILL.md`, U is `skills/academic/researcher/references/unattended.md`, C is `references/checkpoints.md` and T is `references/targets.md` of the same skill.

Verification lines ("Verify before you report" of the brief):

1. The character check over the changed files, U and the builder's report: prints nothing, `exit 0`.
2. `python3 skills/ordo/ordo-init/templates/sync_rules.py . --only glossary`: `ok: the plan-terms block equals the template`, `exit 0`.
3. `python3 docs/figures/gen_figures.py`: no error. The output was piped through `tail`, so the exit code 0 I saw is the pipe's. Last lines:
   - `wrote docs/figures/ordo/ordo-help.svg (4191 bytes)`
   - `wrote docs/figures/ordo/ordo-init.svg (18116 bytes)`
   - `wrote docs/figures/ordo/session-retro.svg (11029 bytes)`
   - `git status --short docs/figures` then lists ` M` for `docs/figures/academic/researcher/lifecycle.svg`, `manuscript.svg`, `research.svg` and `revision.svg` of the same folder, and `docs/figures/gen_figures.py`, nothing else.
   - The checksum of the `researcher` figures is the same before and after the run.
4. The description and version command: `1010 4.0.0`.
5. The grep on the settings: 34 lines, at the places the builder's report lists. Each was read and is true with three settings.
6. The stop tables against the three Stops tables (rows in SKILL.md, stops, refusals, same names in the same order, empty cells): `researcher 70 56 14 True 0`, `paper 28 23 5 True 0`, `paper-review-panel 11 8 3 True 0`.
7. `git status --short skills/academic/paper skills/academic/paper-review-panel`: prints nothing.
8. References in the changed files: every section, stop and page name resolves. S1 to S6 below are places where the text on the two sides differs.
9. List items and sentence length: read. One departure not named in the builder's report, T1 below.

The commands quoted as evidence in the builder's report were rerun. One differs: `grep -c "The one approval"` on U prints 2 where the report gives 1. No decision rests on it.

## Items

1. holds: S "research" item 4; U "Where the setting holds".
2. holds: U "Where the setting holds", first bullet, written once.
3. holds: U whole; S names its sections in the introductions of Steps and Stops.
4. holds: U "Where the setting holds"; S Steps 3 and "targets" item 4. See findings 4.4, 4.5 and 4.6.
5. holds: U "The one approval"; S Stops, "The approval of an unattended run".
6. holds: U "The record of the approval"; `references/project_layout.md`, "The README".
7. holds: U "Where the setting holds"; S "targets" item 4.
8. holds: U "The dataset"; S "research" item 5; T, the `Changed` form.
9. violated: off a cluster the time limit rests on a line the brief's form does not hold (finding 1.2).
10. holds: U "The limits"; S Stops, "A limit reached".
11. holds: U "The jobs".
12. holds: U "The pieces".
13. holds: T "A claim below its target" and "The count of methods"; U, the `researcher` table.
14. holds: U "The test data".
15. holds: U, the `researcher` table, "A gap in the venue level".
16. holds: U "The pivot"; `agents/level_judge_agent.md`, "The three kinds of run"; S "pivot" item 6.
17. holds: U, the `researcher` table, "The searches did not run".
18. holds: U, the `researcher` table, "A number that does not reproduce".
19. holds: U "From the results to the draft"; S "research" item 18 and "full" items 5 and 6. See finding 4.3.
20. holds: U "The checkpoints"; `agents/pipeline_orchestrator_agent.md`, "Writing the run's state". See finding 1.5 on one row.
21. holds: U "The checkpoints", "A decision".
22. holds: U "The checkpoints", "A failed check", "A block" and "A CONDITIONAL ethics verdict".
23. holds: U "The checkpoints", "Coaching".
24. violated: the wording departs from "for those dimensions alone"; the level is kept (finding 1.7).
25. holds: U "The checkpoints", "The split of the comments" and "A comment the results do not answer yet".
26. holds: U "The answers to the paper's skills" and its two tables; verification line 7.
27. holds: the same tables.
28. holds: U "What no unattended run does".
29. holds: S Stops, "A fact only the user has"; U "A stop that waits".
30. holds: U "A stop that waits"; the key `waiting` of `agents/state_tracker_agent.md`.
31. holds: U "The list of choices".
32. holds: U "The end of the run".
33. holds: C "Each claim beside its target"; the templates of `agents/pipeline_orchestrator_agent.md`.
34. holds: C "Each claim beside its target"; S "manuscript" item 12. See finding 4.1.
35. violated: "More evidence" is limited to a project with a README (finding 1.1).
36. holds: S "revision" items 2, 3 and 9. See finding 1.6 on the Stops row.
37. holds: S Stops, the introduction and the rows of the three new stops.
38. holds: U, the three tables; verification line 6.
39. violated: a Rules sentence and a Stops row are made false or incomplete (findings 1.3 and 1.4).
40. violated: T holds the same bullet twice (finding 3.1). The eleven pages are otherwise changed only where the setting or the targets call for it.
41. holds: `1010 4.0.0`; the trigger phrases equal those of the base.
42. holds: `docs/glossary.md`, "Ordo's own terms".
43. holds: the four figures, read as images, show no cut or overlapping text and agree with the pages; `README.md`.
44. holds: ADR 0066 and the status lines of 0053, 0054, 0055 and 0065; 0052 already names 0066.

## Cases

1. met: S "targets" item 2 and "research" item 4; U "The one approval".
2. met: U "The one approval", "How it is asked and answered".
3. met: U "The dataset" and "The list of choices".
4. met: U "The dataset".
5. met: U "The jobs".
6. met: U "The limits".
7. met: U "The pivot".
8. met: U "The pivot".
9. met: U "The pivot", last bullet.
10. met: T "The count of methods"; U, the `researcher` table.
11. met: S "research" item 15; U, the `paper` table.
12. met: U "From the results to the draft", first bullet.
13. met: U "From the results to the draft", second bullet.
14. met: U "A stop that waits" and "The answers to the paper's skills".
15. partial: with a project README the run waits with the way back; with no README the way back is not offered (finding 1.1).
16. met: U "The checkpoints", "A failed check".
17. met: U "The checkpoints", "A block"; "The answers to the paper's skills", last rules.
18. met: U "The checkpoints", "A decision".
19. met: U, the `paper` table, "The draft review does not pass".
20. met: C, the MANDATORY bullet and "Each claim beside its target".
21. met: C "Each claim beside its target". See finding 4.1 for the letter that follows.
22. met: C "Each claim beside its target", the line for a manuscript with no target.
23. met: S "revision" item 2.
24. met: S "research" item 2; U "The list of choices".
25. met: U "The one approval", "When it comes", last bullet.
26. met: S "idea" item 7; U "The pivot".
27. met: U "The jobs".
28. met: U "The dataset".
29. met: S "research" item 2; U "From the results to the draft".
30. met: U "The one approval" and "The checkpoints", for a call that gives the manuscript.
31. met: U "From the results to the draft" and "The end of the run".

## 1. Spec

1. C, "The way back to `research`" (requirement 35, violated; case 15, partial).
   - Quoted: "**More evidence.** The work goes back to `research`, for a paper whose project has a README."
   - Wrong: requirement 35 has the checkpoint offer the way back with no such limit, and none of the 14 judgment calls names the limit.
   - Failure: an unattended `/researcher manuscript <main.tex> <comments file>` runs on a finished manuscript whose project has no README, and one comment asks for less than a main claim. The run waits, and the user is offered only a lower target or a disagreement. Getting more evidence is never named, so the claim is likely to be lowered.
   - Fix: for a project with no README, give `/researcher research adopt <project folder>` as the way back, with the run paused and the claim named in `state.json`.

2. U, "The jobs" (requirement 9, violated).
   - Quoted: "Off a cluster, the brief of a piece also gives the time each of its runs needs, and the session ends a run that passes it."
   - Wrong: `references/research_brief.md`, "The form", has no line for that time. It holds only the time of the small local test. S "research" item 6 does not mention it either, and its "Done when" checks the form's sections alone. U is read when the setting is named and at each stop, and writing a brief is no stop.
   - Failure: off a cluster, a brief is written by its form without the time. A run hangs, and the session polls it with no limit on the number of polls, so the unattended run never ends.
   - Fix: add the line to the form of `research_brief.md`, or a bullet to S "research" item 6.

3. S, Rules, line 1074 (requirement 39, violated).
   - Quoted: "The agents that a run of `research` starts are a builder and a reviewer for each piece, and the level judge for each early check and each comparison of a paper with its venue level".
   - Wrong: under the unattended setting a run also starts the level judge on the alternatives of a pivot, its third kind of run.
   - Failure: a session that holds to this Rules line judges the alternatives itself, which is what the design rules out, since the session wrote them.
   - Fix: name the reading of a pivot's alternatives in the sentence.

4. S, Stops, the row "A skill not installed", line 1014 (requirement 39, violated).
   - Quoted: "or for `manuscript` and `full` the `paper-review-panel` folder, with its `SKILL.md`, is in neither place of "What it reads" 5 (Steps 1)".
   - Wrong: "What it reads" 7 now also asks for that folder "for `research` and `research adopt` before the approval of an unattended run that ends at a draft", and U "The one approval" has it checked before the approval, not at Steps 1.
   - Failure: a session that works from the row lets a `research` run that ends at a draft start without `paper-review-panel`, and the missing folder ends it after all experiments have run.
   - Fix: add that case and its moment to the row.

5. U, the `researcher` table, "The checkpoint after Stage 4.5" (a rule stated in two places that differ; requirements 20 and 38 otherwise hold).
   - Quoted: "When the draft still marks a gap that only a fact of the user fills".
   - Wrong: the rows of the other checkpoints also say "As "The checkpoints" gives". That rule has a checkpoint wait when the self-check finds the output worse, or when something asks for less than a target. This row also omits the correction round that C gives for a wording found after Stage 4.5 has passed.
   - Failure: a session answering from the row ends the run on a draft its self-check found worse, or on a draft that states a claim below its target.
   - Fix: add "as "The checkpoints" gives" and the correction round to the row.

6. S, Stops, the row "The split of the comments", line 1007 (requirement 36 is met in "revision" item 2; the row differs from it).
   - Quoted: "each comment marked that needs test data already opened" and "confirms the split, which is also the word for each marked opening".
   - Wrong: the row does not show the claims beside their targets, nor the mark on a text comment that asks for less than a target, nor that confirming is not the user's word for such a comment.
   - Failure: a session that builds the message from the row shows no such mark, and the user confirms the split without seeing that a comment narrows a claim.
   - Fix: add the three points to the row.

7. U, "The checkpoints", "A regression" (requirement 24, violated in its wording; judgment call 4).
   - Quoted: "After a Minor or a Major decision, that same run also takes the items of the decision."
   - Wrong: the brief says a regression goes to Stage 4' "for those dimensions alone".
   - Failure: read literally, the brief's words would leave the items of a Major decision with no run, since Stage 4' runs once. The text keeps the level, and the departure is in the wording only.
   - Fix: none in the text; the orchestrator accepts the judgment call or changes the brief's words.

## 2. Proof

none

## 3. Standards

1. T, "Work to do on a finished project", lines 258 and 259 (requirement 40, violated).
   - Quoted, twice in a row: "- The way back of a checkpoint writes the line once the user has chosen it (`references/checkpoints.md`, "The way back to `research`")."
   - Wrong: the same bullet stands twice.
   - Failure: a reader looks for a difference between the two that does not exist, and a later edit changes one of them.
   - Fix: remove one.

## 4. Behaviour

1. C, "Each claim beside its target" (under every setting; bears on requirement 34 and case 21).
   - Quoted: "The session writes such a claim as a comment, with the sentence, its place and the target, into the comments file of the next `/paper revision` the run makes".
   - Wrong: with comments in hand, and in `revision`, that file is the file of referee comments. From it `/paper revision` item 6 writes the response letter, whose rule is "a response for each referee point", and the completeness check reads every comment in it. Nothing marks the added comment as the session's own. C guards only `target-wording-comments.md` ("The response letter stays as it stands, since the file holds no referee comment").
   - Failure: the checkpoint after Stage 2.5 finds a claim worded below its target, the comment goes into the referee comments file, and the letter to the referees answers a point no referee made.
   - Fix: put such comments in a marked section that is no referee comment, with no entry in the letter or the completeness check.

2. U, "The checkpoints", "An incomplete revision" (unattended; requirement 24).
   - Quoted: "With comments in hand, that file holds every comment with its answer so far, so that the response letter written again answers each one."
   - Wrong: the rule covers only comments in hand. After a Stage 3 panel review, `left-items-comments.md` holds the left items alone. The page does not say whether that run writes `response-letter.md` again. C, "The way back to `research`", leaves the same open for `new-results-comments.md` when the new results answer a referee's comment.
   - Failure: Stage 4 leaves two of twelve items. The added run writes the letter again from a file of two items, and the re-review is given a letter that answers two of the twelve.
   - Fix: have the file hold every item with its answer whatever its source, and say for `new-results-comments.md` what becomes of the letter.

3. U, "From the results to the draft" (unattended; requirements 4 and 19).
   - Quoted: "A run whose approval ends at a draft goes on by "full" items 5 and 6 for each paper in the approved order, whether it was called as `full` or as `research`."
   - Wrong: nothing leaves out a paper whose `manuscript` run has ended, and nothing says that an approval is used up once its end is reached. For a run that was paused for work in `research`, this bullet and the last one of the section ("goes on from its stage once that work is done") both apply, with no order between them.
   - Failure: the draft of the only paper is finished. The user later calls `/researcher research` for one `To do:` line. At item 18 the approval still ends at a draft, Steps 2 finds no unfinished `manuscript` run, and the run starts `/paper full` for a paper that is already written.
   - Fix: limit the bullet to approved papers whose `manuscript` run has not ended, and say that a paused run comes first.

4. S, Steps 3, line 126, and U, "Where the setting holds" (unattended; requirement 4; low).
   - Quoted: "When the project's README records the approval of an unattended run, write the setting into `state.json`" and "It binds ... on a project whose README records that approval."
   - Wrong: after the user changes to another setting, the approval still stands in the README, so both conditions stay true. Only the added line of `### The unattended run` says that the setting has ended.
   - Failure: the user changed to manual last week. A new session calls `manuscript`, finds the approval, writes `unattended`, and passes the checkpoints the user wanted to answer.
   - Fix: condition both sentences on the setting that stands now being unattended.

5. S, "research" item 2, line 301 (unattended; low).
   - Quoted: "4 for Frame, or 5 when the README holds each answer of item 4 and names the four parts of "targets" as standing".
   - Wrong: the condition does not name the approval, although item 5 is the dataset, which comes after it.
   - Failure: a session ends after the early check and before the approval is answered. The next session resumes at the dataset, and the approval is not asked where the design puts it.
   - Fix: add "and, under the unattended setting, the approval" to the condition.

6. U, "The one approval", "How it is asked and answered" (unattended; low).
   - Quoted: "A manuscript with no recorded target has each main claim, as the manuscript states it at the start, shown as its target for that run."
   - Wrong: a call of `manuscript` on a project folder with results and no draft has no manuscript to read, and no rule says what the approval then shows as targets.
   - Failure: the run confirms the outline of `paper` in the user's place with no target to hold it to, so the draft can state the claims at any strength.
   - Fix: for that entry, set the targets by S "targets" item 4 first, as the page does for `revision`.

The 14 judgment calls are inside the brief and keep the level and the integrity checks. Call 4 has finding 1.7, call 1 is limited by finding 1.2, since writing a brief is no stop, and call 8 is limited by finding 4.4.

## Declined to judge

- The builder's first run of the cases on the unchanged tree: its line numbers were not each read again against the base.
- Any git command the report quotes other than `git diff <base>`, `git status --short` and `git show <base>:<path>`, since the prompt allows only those.
- The plan's whole verify list, which the prompt says not to run.
- Whether the text works in a real unattended run: that is the plan's gate. Every verdict here is from reading.
- ADRs 0023, 0024, 0031 and 0043 beyond their status, context and the opening part of their decisions. No change of the step touches them.

Agent usage: a425f0d0be0c77174, claude-opus-5-6, 117586 tokens, 46 tool uses, 6.2 minutes.

## Closed

- 1.7: accepted as built, `agents/briefs/2-round-1.md` item 7.
- Every other finding: sent in round 1, `agents/briefs/2-round-1.md`.
