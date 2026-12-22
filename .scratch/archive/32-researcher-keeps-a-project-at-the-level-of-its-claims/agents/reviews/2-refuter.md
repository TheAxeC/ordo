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

## Repair round 1, refuted

Short names, all in `/Users/axelfaes/workspace/ordo/.agents/worktrees/32-researcher-keeps-a-project-at-the-level-of-its-claims-2`: S is `skills/academic/researcher/SKILL.md`, U is `skills/academic/researcher/references/unattended.md`, C is `references/checkpoints.md` and T is `references/targets.md` of the same skill.

### Verification lines

1. Character check over the changed and new files, U and the builder's report: prints nothing, `exit 0`.
2. `ok: the plan-terms block equals the template`, `exit 0`.
3. `python3 docs/figures/gen_figures.py`, not piped: `exit 0`, last lines `wrote docs/figures/ordo/ordo-help.svg (4191 bytes)`, `wrote docs/figures/ordo/ordo-init.svg (18116 bytes)`, `wrote docs/figures/ordo/session-retro.svg (11029 bytes)`. `git status --short docs/figures`:
   ` M docs/figures/academic/researcher/lifecycle.svg`
   ` M docs/figures/academic/researcher/manuscript.svg`
   ` M docs/figures/academic/researcher/research.svg`
   ` M docs/figures/academic/researcher/revision.svg`
   ` M docs/figures/gen_figures.py`
   The checksums of the `researcher` figures are the same before and after the run.
4. `1010 4.0.0`
5. 34 lines (`wc -l`), each true with three settings.
6. `researcher 70 56 14 True True 0`, `paper 28 23 5 True True 0`, `paper-review-panel 11 8 3 True True 0` (rows, stops, refusals, same order, refusals all named, empty cells).
7. `git status --short skills/academic/paper skills/academic/paper-review-panel`: prints nothing.
8. The names the round added resolve. Places where the two sides differ are in the findings.
9. Read; no finding.

### The round's items

1. not closed: the way back is offered, but findings Spec 1, 2 and 3.
2. not closed: the line is in the form, but manual and automatic now use it (Spec 5).
3. closed: S, Rules, names the reading of a pivot's alternatives.
4. closed: S, the row "A skill not installed", holds the case and its moment (see Standards 3).
5. closed: U, the row "The checkpoint after Stage 4.5", has the correction round and "As "The checkpoints" gives".
6. closed: S, the row "The split of the comments", has all three points.
7. closed: no change asked, none made to "A regression".
8. closed: T holds the bullet once.
9. closed: C, `## Comments of the session`; `paper` writes the letter "for each referee point", and the section says no referee made these.
10. closed: C, "The files of the added revision runs", named from U (see Standards 1).
11. not closed: the question after a used-up approval is missing from the path of most modes (Spec 6).
12. closed: S Steps 3 and U "Where the setting holds".
13. closed: S "research" item 2 names the approval.
14. closed: U "The one approval", S "targets" item 4, Steps 5 and "What it reads" 27 (see Standards 2).

### Requirements

1. holds: S "research" item 4; U "Where the setting holds".
2. holds: written once in U.
3. holds: U is the page; others name it.
4. holds: U "Where the setting holds", "The one approval".
5. holds: U "The one approval"; S Stops.
6. holds: U "The record of the approval"; `project_layout.md`.
7. holds: U; "targets" item 4.
8. holds: U "The dataset".
9. holds: U "The jobs"; the line "Time of a run" exists.
10. holds: U "The limits"; the stop row.
11. holds: U "The jobs".
12. holds: U "The pieces".
13. holds: T; the U table.
14. holds: U "The test data".
15. holds: U table, "A gap in the venue level".
16. holds: U "The pivot"; the judge's third run.
17. holds: U table.
18. holds: U table.
19. holds: U "From the results to the draft".
20. holds: U "The checkpoints"; the orchestrator page.
21. holds: "A decision".
22. holds: "A failed check", "A block", CONDITIONAL.
23. holds: "Coaching".
24. holds: with judgment call 4 accepted.
25. holds: "The split of the comments".
26. holds: U's answers; check 7.
27. holds: U's two tables.
28. holds: "What no unattended run does".
29. holds: stop row; "A stop that waits".
30. holds: "A stop that waits"; key `waiting`.
31. holds: "The list of choices".
32. holds: "The end of the run".
33. violated: approved targets are not shown after the setting changes (Spec 4).
34. holds: C, "Each claim beside its target".
35. violated: the way back through `research adopt` loses work or claims (Spec 1 and 2).
36. holds: S "revision" items 2, 3; the split row.
37. holds: rows of the new stops and the introduction.
38. holds: check 6.
39. holds: the Rules sentence and the refusal row are now right.
40. holds: the duplicate bullet is gone; `research_brief.md` is permitted by the round.
41. holds: check 4.
42. holds: glossary entries, "approval" updated.
43. holds: figures unchanged by the round; check 3.
44. holds: ADR 0066 and the status lines.

The brief's constraint "Under manual and automatic, nothing a run does changes but requirements 33 to 36" is violated (Spec 5).

### Cases

1. met: "targets" item 2; U "The one approval".
2. met: "How it is asked and answered".
3. met: "The dataset"; the list.
4. met: "The dataset".
5. met: "The jobs".
6. met: "The limits".
7. met: "The pivot".
8. met: "The pivot", new draw.
9. met: "The pivot", last bullet.
10. met: T "The count of methods".
11. met: "research" item 15; the `paper` table.
12. met: "From the results to the draft".
13. met: the same, approved order.
14. met: "A stop that waits".
15. met: with and without a README the way back is offered for the one comment.
16. met: "A failed check".
17. met: "A block".
18. met: "A decision".
19. met: `paper` table, draft review.
20. met: C, MANDATORY and the table.
21. met: C, the wording brought to the target.
22. met: the no-target line.
23. met: "revision" item 2.
24. met: "research" item 2.
25. met: "When it comes".
26. met: "idea" item 7; "The pivot".
27. met: "The jobs".
28. met: "The dataset".
29. met: "research" item 2; "From the results to the draft".
30. met: "The one approval"; "The checkpoints".
31. met: "The end of the run".

### Spec

1. `way_back` holds one claim only. C line 69 and `agents/state_tracker_agent.md` line 277: "holds `way_back` at the top level: `claim`, `target` and `evidence`".
   - Wrong: a checkpoint "also names each correction, review item or comment that asks for less than a target", so the user can choose more evidence for two or more of them. A README takes one `To do:` line for each; `state.json` has one slot.
   - Failure: on a project with no README, two comments ask for less than C1 and C2 and the user picks more evidence for both. The second write replaces the first. `research adopt` takes up C2 only, and C1's recorded target and needed evidence are gone without the user's answer.
   - Fix: make `way_back` a list with one entry for each claim, and word C, "research adopt" item 4, "targets" item 4 and "What it reads" 27 for every entry.

2. The adopted project gets no work item for the evidence. S "targets" item 4, line 600: "what its evidence must show goes under its "Stands" line as work for its next campaign."
   - Wrong: nothing starts that campaign. "research" item 2 sends a finished project back to work only through a `To do:` line, and T "Work to do on a finished project" lists no such case.
   - Failure: a project whose results reach C1 by its files, but whose referee wants a further experiment, is adopted. Every stage counts as done, so the run ends at item 18 with a sentence under "Stands" and no experiment. The paused `manuscript` run waits for work that never runs.
   - Fix: once the adopted README names its stage, write a `To do:` line for each `way_back` claim (or name the stage Experiments for it).

3. A paused unattended run loses its setting after `research adopt`. U line "For a run on a project with no README, the `setting` and the `unattended_approval` of its `state.json` are read in the README's place."
   - Wrong: `research adopt` writes a README, so this sentence stops applying. That README names no unattended setting and holds no approval, and nothing carries them over from `state.json`. Both binding conditions then fail for the paused run.
   - Failure: an unattended `manuscript` run pauses for evidence, the user runs `research adopt`, then continues. The adopt run asks the setting again and, if unattended is picked, a new approval with a new list of choices. The continued `manuscript` run is bound by an approval it did not record, or by none.
   - Fix: have "research adopt" carry the setting, the approval and the list of choices of that `state.json` into the new README.

4. Approved targets drop out of sight when the user leaves the setting. C line 40: "from the README, or from `state.json` for an unattended run whose project has no README that holds it."
   - Wrong: once the user names manual or automatic, the run is no longer unattended, so the targets the user approved in `state.json` are not read.
   - Failure: unattended `manuscript` on a draft with no README; the user says "manual" after Stage 2.5. The next checkpoint prints "No target is recorded for the claims of this paper.", and a review item that narrows a claim goes to `/paper revision` with no way back and no answer from the user about the claim.
   - Fix: read the targets of `state.json` whenever it holds them and no README does, under every setting. Say the same in the state tracker's key.

5. Manual and automatic now take the job time from the brief. `references/research_brief.md` line 60: "The session takes "Time of a run" on a cluster as the time the job's script asks for (`references/slurm.md`, "Job scripts")."
   - Wrong: the bullet holds under every setting. The round says "The session under the manual and the automatic setting does nothing new with it", and the brief leaves those settings unchanged. "Job scripts" says nothing of the brief's line. The report's table of user changes says only an unattended run off a cluster enforces the line.
   - Failure: under manual, a session now sets `#SBATCH --time` to the brief's "most time each run needs", where it chose the request inside Frame's limits before. For a job array or a short estimate, the job hits its limit.
   - Fix: limit the bullet to the unattended setting, or drop it and keep the off-cluster bullet.

6. The used-up approval question is not on the path of most modes. U lines 18 and 19: "A later call that this setting could bind ... asks before any work" and "That question belongs to the stop "The run's configuration" in a mode that has it".
   - Wrong: in S only "research" item 2 and the row "The approval of an unattended run" hold it. Steps 3, Steps 5, the row "The run's configuration" (line 964) and U's row for that stop (line 279) say nothing of it. A call after a used-up approval is not bound and the user has not named the setting, so "What it reads" 28 gives the session no reason to read U. The stop at Steps 5 also comes after the run folder and the experiment record, not "before any work".
   - Failure: the draft under an approval is finished. The user calls `/researcher revision`. No question is asked, the README still says unattended, and the campaigns of `revision` run the rules S writes "under the unattended setting" (items 7 to 10 of "research") with no approval standing.
   - Fix: add the question to S at Steps 3 or 5 and to both rows of "The run's configuration".

### Proof

none

### Standards

1. Two rules differ on the files of the other revision runs. C line 87: "When a response letter stands and new results that answer an item go into a revision that is no added run, the file of that revision holds every item in the same way." S "manuscript" items 10 and 11 (lines 841 and 845) give those files the minor items alone, and the new issues with the matrix. The report's judgment call 19 says both files "keep their content under every setting".
   - Failure: after a Minor decision with new results, one session writes only the minor items, as item 10 says, and the letter is rewritten without the other answers.
   - Fix: name the C rule in items 10 and 11 and correct call 19.

2. S, the row "A project without targets" (line 996): "A claim of the README has no target".
   - Wrong: this round added to "targets" item 4 the case "In a project with no README", which the row's condition never meets. T line 258, "The way back of a checkpoint writes the line once the user has chosen it", is likewise false for a project with no README stage, which writes `way_back` and no line.
   - Failure: a session working from the row does not raise the stop for results with no README.
   - Fix: add the case to the row and limit T's bullet to a README that names a stage.

3. S, "Stops", introduction (line 956): the fourteen refusals "name their cause and leave nothing".
   - Wrong: the row "A skill not installed" now holds a refusal raised after Frame has written the README, and says `/researcher` again "resumes a project from its README".
   - Failure: the two sentences tell the user opposite things about what the refused run left.
   - Fix: except this case in the introduction.

### Behaviour

One change that the report does not state correctly: the job time under manual and automatic on a cluster (Spec 5). No other.

### Declined to judge

- Whether `paper`'s agents in fact leave the "Comments of the session" items out of the letter: `paper` gives every comment of such a file an item id, and only the section's own sentence marks them. A real run would settle it.
- The figures as images: the round did not change them, and this review did not view them again.
- The report's first run of the cases on the unchanged tree: not read again against the base.
- The `grep -c` counts in the report's part on terms: some differ on rerun (for example "The approval of an unattended run" in S gives 6, the report 1), and no decision rests on them.
- The whole verify list of the plan: it runs at landing.

Agent usage: a0e884aa2fa1a89f9, claude-sonnet-5-6, 216856 tokens, 38 tool uses, 4.2 minutes.

### Closed

Every finding of this run is fixed at landing, on main, by the orchestrator:

- Spec 1 and 2: `way_back` is a list with one entry per claim, and `research adopt` turns each entry into a `To do:` line.
- Spec 3: `research adopt` carries the setting, the approval and the list of choices of the paused run into the README.
- Spec 4: the targets of `state.json` are read under every setting when no README holds them.
- Spec 5: the time of a run is used only under the unattended setting.
- Spec 6: the question after a used-up approval stands in Steps 3 and in both rows of the stop "The run's configuration".
- Standards 1: "manuscript" items 10 and 11 name the rule on the files of a revision.
- Standards 2: the row "A project without targets" and the bullet of `references/targets.md` hold the project with no README.
- Standards 3: the introduction of Stops names the refusal that leaves a README.
