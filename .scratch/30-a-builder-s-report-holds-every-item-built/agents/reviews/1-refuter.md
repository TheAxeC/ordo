# Step 1 refuter report (on /Users/axelfaes/workspace/ordo/.agents/worktrees/30-a-builder-s-report-holds-every-item-built-1, base 1f45eab)

A page this report cites (the rules file, a standard, a skill's text) is named with its section, never with a line number, since a page's lines move and a section's name does not. A finding in code keeps its `file:line`.

The report is written in the rules file's character set. A character outside it in a quoted line is written by its name in angle brackets, such as `<tab>` or `<em dash>`.

## Verification (rerun by the reviewer)

```
$ sh skills/ordo/ordo-init/templates/sync_rules.test.sh 2>&1 | tail -1
PASS: sync_rules.py scratch tests
$ python3 skills/ordo/ordo-init/templates/sync_rules.py . --only glossary; echo "exit $?"
ok: the plan-terms block equals the template
exit 0
$ printf '%s\0' <the 12 changed files of the brief> | xargs -0 perl -CSD -ne '<the character-set check>'; echo "charset exit $?"
charset exit 0
$ grep -rn -e 'not done with the reason' -e 'stop with the evidence and the rest still lands' -e 'handed back with the reason' skills docs/dev docs/glossary.md; echo "grep2 exit $?"
grep2 exit 1
$ grep -rl 'cannot be built as written' skills docs
skills/academic/researcher/SKILL.md
skills/academic/researcher/agents/research_builder_agent.md
skills/ordo/ordo-init/templates/shared-rules.md
skills/ordo/ordo-init/templates/plan-terms.md
skills/ordo/ordo-init/templates/docs/dev/change-standard.md
skills/orchestration/plan-orchestration/SKILL.md
docs/glossary.md
docs/roadmap.md
docs/dev/change-standard.md
$ git status --short
 M docs/dev/change-standard.md
 M docs/figures/academic/researcher/research.svg
 M docs/figures/academic/researcher/revision.svg
 M docs/figures/gen_figures.py
 M docs/figures/orchestration/plan-orchestration.svg
 M docs/glossary.md
 M skills/academic/researcher/SKILL.md
 M skills/academic/researcher/agents/research_builder_agent.md
 M skills/orchestration/plan-orchestration/SKILL.md
 M skills/ordo/ordo-init/templates/docs/dev/change-standard.md
 M skills/ordo/ordo-init/templates/plan-terms.md
 M skills/ordo/ordo-init/templates/shared-rules.md
?? .scratch/30-a-builder-s-report-holds-every-item-built/agents/reviews/1-report.md
```

The commands the builder's report quotes as evidence, rerun:

```
$ diff <(sed -n 33p skills/ordo/ordo-init/templates/docs/dev/change-standard.md) <(sed -n 34p docs/dev/change-standard.md) && echo same7
same7
$ diff <(sed -n 38p <template>) <(sed -n 39p docs/dev/change-standard.md) && echo same12
same12
$ diff <(git show 1f45eab:skills/orchestration/plan-orchestration/SKILL.md | sed -n 516p) <(sed -n 529p skills/orchestration/plan-orchestration/SKILL.md) && echo "round cap unchanged"
round cap unchanged
$ diff <(git show 1f45eab:skills/ordo/ordo-init/templates/shared-rules.md | sed -n 6p) <(sed -n 6p skills/ordo/ordo-init/templates/shared-rules.md) && echo line6same
line6same
$ wc -l <the 12 files>          (72, 97, 33, 139, 204, 544, 50, 832, 2573, 100, 193, 311: equal to the report's table)
$ git diff 1f45eab --numstat    (2/2, 189/177, 309/297, 10/2, 65/52, 3/2, 9/4, 4/2, 19/5, 2/2, 3/2, 2/0: equal to the report's table)
$ grep -n "send-back" skills/orchestration/plan-orchestration/SKILL.md     (lines 134, 135, 139, 140, 144, 202, 257, 480, 536)
$ grep -n "hand-back\|handed back" skills/orchestration/plan-orchestration/SKILL.md   (lines 108, 109, 145, 147, 158)
$ grep -n "send-back" skills/academic/researcher/SKILL.md skills/academic/researcher/agents/research_builder_agent.md docs/figures/gen_figures.py; echo "exit $?"
exit 1
```

`python3 docs/figures/gen_figures.py` was rerun on a copy of the worktree under the session scratchpad (`rsync -a --exclude .git --exclude .scratch --exclude .agents`), so the worktree was not written: it printed 44 `wrote ...` lines and exited 0. `cmp` found each of `plan-orchestration.svg`, `research.svg` and `revision.svg` byte-equal to the worktree's, and `diff -rq` of the copy's `docs/figures` against the worktree's printed nothing, so no other SVG differs. That matches the report's claim that no SVG needed restoring.

Dictated text, checked by `grep -cF` of the brief's dictated blocks: rule 7's opening and rule 12's sentence are found once in each change standard. `diff` of `shared-rules.md` lines 7 and 8 against the two dictated bullets prints nothing, and so does `diff` of the `send-back` line of `plan-terms.md` against its dictated text. `diff` of the `hand-back`, `send-back` and `resume point` lines between `plan-terms.md` and `docs/glossary.md` prints nothing for each. `send-back` sits between `self-rule` and `sequence, the` in both files (plan-terms.md 112 to 114, glossary 117 to 119).

Sample of the SVGs: `plan-orchestration.svg` was rendered to a scratch PNG with `rsvg-convert -w 1400` and read. Both self-loops are drawn and readable, on "Builder agent in the step's worktree ..." and on "Builder, resumed: a repair round ...". The label text was also read from `plan-orchestration.svg` lines 79 and 84 and from `research.svg` lines 117 and 172 ("sent back once,", "an item still unbuilt"). `revision.svg` was checked only through the byte-equal regeneration above.

## Verdicts

Items of the brief's "What to build", in its numbering:

- 1: holds. Rule 7's opening in both change standards is the dictated text (grep -cF 1 and 1), "First line:" onward is unchanged (diff), and `same7` prints.
- 2: holds. Rule 12's sentence is the dictated text in both files, the bold title and the last sentence are kept, and `same12` prints.
- 3: holds. `shared-rules.md` lines 7 and 8 equal the dictated bullets, and line 6 is unchanged (`line6same`).
- 4: holds. "hand-back" is reworded as the item asks: the proof-only return of an item, the reasons sentence, "the case, the item or the sentence", and "Stated in" unchanged. "send-back" is dictated and in order, and "resume point" gains "a send-back sent" after "a repair round sent". The glossary sync prints `ok`.
- 5: holds. Line 108 is reworded. Steps 6 gets the send-back bullets after "The report is a lead, not a fact.": the file, the commit, the copy, the resume by "How", no `round:`, `builder_usage`, once with the file as the count, the second report as the stop "A finding that is the user's", the `inline` and `academic-paper` executors, the hand-back with its proof, and the done line. Steps 8 gets its "After each reply" bullet. The resume-point list, the Anti-patterns row and the Rules count are changed, and the round cap is unchanged (diff).
- 6: holds. Lines 47 and 49 (old 45 and 47) are reworded. The sentence before the code block carries the condition, the reasons, the send-back and the third-run test. The cancelled test job line is unchanged.
- 7: holds. Item 7 gets the bullets: the agent id, one send-back through the message tool before item 8, the report replaced, and the second report not reviewed with the user told. The done line and item 8's "at most twice" sentence are changed.
- 8: holds. The self-loops are on B and F in `plan_orchestration` and on B in `researcher_research` and `researcher_revision`. No label holds the phrase (grep). The regeneration is byte-equal and no other SVG changed. The stop edge missing from `plan-orchestration.svg` lies outside the item's text (Standards 2).

Cases of the brief's "Cases":

- Old-phrase grep prints nothing: met. The rerun printed nothing and `grep2 exit 1`.
- `grep -rl 'cannot be built as written'` lists the eight files and `docs/roadmap.md`, and no SVG or figure label: met. The rerun printed exactly those 9 paths.
- A report with every item built goes on to `/refute`: met. By reading: Steps 6's send-back applies only to a report with an unbuilt item, and Steps 7 follows.
- A report that leaves an item unbuilt "because it was too large": met. By reading: rule 7 ("a report that gives one is sent back"), `shared-rules.md` line 8, Steps 6 "The send-back." (the file `agents/briefs/<step>-send-back.md`, its commit, "Write no `round:`") and researcher item 7.
- Second unfinished report after the send-back: met. By reading: Steps 6 ("A report is sent back once ...", and the stop "A finding that is the user's"), the Rules count bullet, and researcher item 7 with its Stops row "A builder's report still unfinished".
- `inline` step: met. Steps 6 bullet on the executors `inline` and `academic-paper`.
- A report that hands back an item with the run as proof: met. Rule 7, the term "hand-back", and Steps 6 ("An item handed back with its proof is not sent back ...").
- A repair-round reply with an item unbuilt: met. Steps 8 "After each reply", with the file `agents/briefs/<step>-round-<n>-send-back.md`, and Steps 6's "Write no `round:` ... spends none of the round cap".
- The round cap reads the same: met. `round cap unchanged`.
- A rule 3 stop is still a stop: met. Rule 3 is unchanged, and rule 12 now speaks of a miss only.
- A researcher report sent back under item 7 is not counted among "at most twice": met. Researcher item 8, line 316.

## 1. Spec

- none. Each of the eight changes outside the items' text was read against rules 19 and 20 of the change standard. Each is listed under the report's judgment calls with the item it serves, and each is either needed to keep a statement true or needed by a standard:
  - The researcher Stops row "A builder's report still unfinished": the skill layout's Stops row, and item 7's wait for the user. The Stops intro "every other row but the thirteen refusals at the end" still holds, since 13 refusal rows follow "A run that fails", counted by reading.
  - The US nodes and edges: `docs/dev/building.md`, the figures paragraph, "A change to a skill's Stops table ... changes the labels".
  - The `plan-orchestration` Stops When cell: rule 19, for the stop Steps 6 names.
  - The count lists at researcher lines 141 and 646: rule 19, and ADR 0055 "Each campaign keeps `research`'s counts".
  - The loop legend: item 8, so that the legend describes the new loop.
  - Calls 5 to 8 change nothing beyond the items.
  - No change contradicts the part in force of ADR 0053, 0055 or 0056. ADR 0056's "A test job that waits in the queue holds the builder until the job runs or is cancelled" is untouched, since the cancelled-job report line stays. ADR 0006 is not contradicted either, since the send-back resumes the same builder id.

## 2. Proof

- none. Every command the report quotes reproduced: same7, same12, round cap unchanged, line counts, numstat, the term greps, the two case greps and the figure regeneration. The one claim not rerun is the report's "checked visually with rsvg-convert" for all three figures, and no decision rests on it. `plan-orchestration.svg` was rendered and read here.

## 3. Standards

1. `skills/orchestration/plan-orchestration/SKILL.md:5`, `skills/academic/researcher/SKILL.md:5`, `skills/ordo/ordo-init/SKILL.md:5`: `version: "9.0.1"`, `version: "2.0.0"` and `version: "6.0.0"`, all unchanged.
   - What is wrong: `docs/dev/skill-layout.md`, "Frontmatter", says "A plan that changes a skill raises one part of its `metadata.version` once". This plan changes all three skills: the two `SKILL.md` files, and `ordo-init`'s `templates/` (change standard, `shared-rules.md`, `plan-terms.md`), which it copies into every repository.
   - Plan 30's only other step is the closing (`plan.md` step 2: the closing report, the roadmap tick, the archive), so no step raises them.
   - The builder's judgment call 8 names `plan-orchestration` and `researcher` and leaves `ordo-init` out.
   - Which part to raise is a reading of the "Frontmatter" bullets. A report with an unbuilt item that was reviewed before is now sent back or stopped, which reads as "its output is changed" (major) rather than minor; the orchestrator rules on it.
   - Failure scenario: researcher Steps 5 writes `pipeline_version` from `metadata.version` into `state.json`. A run folder written after this change records 2.0.0, the same as one written before it, although item 7 now behaves differently. A session resuming the run, or a user comparing installed versions after `utils/pin.sh`, cannot tell the send-back rule is in force. The same holds for a repository synced from `ordo-init` 6.0.0 before and after.
   - Verdict: no item, since no item of the brief names the versions. The work lies inside this step's paths for two of the three files. `skills/ordo/ordo-init/SKILL.md` is outside "Paths this step writes" and needs the path list widened or a fix at landing.
2. `docs/figures/gen_figures.py`, function `plan_orchestration`, the edges block: `Edge("B", "B", "an item unbuilt with no proof: sent back once, not reviewed, not a round", "back"),` and `Edge("F", "F", ...)`, with no edge from B or F to `FU`.
   - What is wrong: `docs/dev/building.md`, the figures paragraph, says "A change to a skill's Stops table ... changes the labels in the script that draws it". This diff changes the When cell of `plan-orchestration`'s Stops row "A finding that is the user's" to add "a report still unfinished after its send-back", but the figure reaches `FU` only from R, labelled "a finding that changes a public shape or a decision".
   - The two researcher figures draw the same path (`Edge("B", "US", "an item still unbuilt after it was sent back")`), so the three figures disagree.
   - The builder's judgment call 5 states the omission, with the reason that item 8 asks for the loops only.
   - Failure scenario: a reader of `plan-orchestration.svg` sees a send-back loop "sent back once" on the builder and only the plain arrow on to the report and `/refute`. They conclude that a second unfinished report goes to review, which Steps 6 forbids.
   - Verdict: none. Item 8 holds as written. This is a defect the figures paragraph makes part of the same change.

## 4. Behaviour

1. Report, "Host- or user-visible changes", the bullets on `shared-rules.md` and on the glossary and `plan-terms.md`: "Before: no rule on an unfinished report. After: the two dictated bullets after "Reports state the end state"."
   - What a host sees change: every repository set up by `/ordo-init` now has a shared-rules block in `CLAUDE.md` and a plan-terms block in its glossary that differ from the templates. Once the installed skills move to this tree, `sync_rules.py` exits 1 for them, and so does `--only glossary` where a verify list runs it. The fix is `/ordo-init`'s sync with `--write`. This follows from the `sync_rules.py` head comment's exit status.
   - The report gives the text before and after, but not this effect on configured repositories.
   - Failure scenario: a user whose own repository's verify list holds the glossary sync pins the next tag and sees a red check at their next landing, with nothing in the change to tell them a sync is due.
   - Verdict: none.

## Declined to judge

- The part of `metadata.version` to raise for each of the three skills (Standards 1): a reading of the skill layout's "Frontmatter" bullets that the orchestrator rules on.
- The figures' layout: only `plan-orchestration.svg` was rendered and read. `research.svg` and `revision.svg` were checked only as byte-equal to a fresh regeneration and by their label text.
- The label "not a round" in the two researcher figures: the researcher skill has no repair rounds, but brief item 8 asks for "the same self-loop on node "B"", so the wording follows the brief.
- Whether `.scratch/.../agents/reviews/1-report.md` being untracked in the worktree, rather than only in the main ledger, is as the plan intends: settled by `git -C <worktree> check-ignore -v .scratch/30-a-builder-s-report-holds-every-item-built/agents/reviews/1-report.md` and by `git log` on main, neither of which this reviewer may run.

Reviewer usage: a71ab241d52f5d0a5, claude-opus-5-5, 196903 tokens, 47 tool uses, 6.3 minutes.

## Repair round 1, refuted

```
$ sh skills/ordo/ordo-init/templates/sync_rules.test.sh 2>&1 | tail -1
PASS: sync_rules.py scratch tests
$ python3 skills/ordo/ordo-init/templates/sync_rules.py . --only glossary; echo "exit $?"
ok: the plan-terms block equals the template
exit 0
$ printf '%s\0' <the 12 files of the brief + skills/ordo/ordo-init/SKILL.md> | xargs -0 perl -CSD -ne '<the character-set check>'; echo "charset exit $?"
charset exit 0
$ grep -rn -e 'not done with the reason' -e 'stop with the evidence and the rest still lands' -e 'handed back with the reason' skills docs/dev docs/glossary.md; echo "grep2 exit $?"
grep2 exit 1
$ grep -rl 'cannot be built as written' skills docs
skills/academic/researcher/SKILL.md
skills/academic/researcher/agents/research_builder_agent.md
skills/ordo/ordo-init/templates/plan-terms.md
skills/ordo/ordo-init/templates/shared-rules.md
skills/ordo/ordo-init/templates/docs/dev/change-standard.md
docs/glossary.md
skills/orchestration/plan-orchestration/SKILL.md
docs/roadmap.md
docs/dev/change-standard.md
$ diff <(git show 1f45eab:skills/orchestration/plan-orchestration/SKILL.md | sed -n 516p) <(sed -n 529p skills/orchestration/plan-orchestration/SKILL.md) && echo "round cap unchanged"
round cap unchanged
$ same7 / same12
same7
same12
$ grep -n 'version:' over the three SKILL.md files: ordo-init "7.0.0", plan-orchestration "10.0.0", researcher "3.0.0"
$ grep -rn -E '(^|[^0-9])(9\.0\.1|10\.0\.0|3\.0\.0|7\.0\.0)([^0-9]|$)' README.md docs utils skills agents -I
  only SKILL.md line-5 versions of other skills plus the three raised ones
$ grep -rn pipeline_version skills
  skills/academic/researcher/agents/state_tracker_agent.md:66 and :263 read it from metadata.version
```

The round's delta: `gen_figures.py` (the two `FU` edges in `plan_orchestration`), `plan-orchestration.svg`, and line 5 of the three `SKILL.md` files. No check was removed and no change reaches beyond the findings.

### Verdicts

- Items 1 to 8 of "What to build": hold, as in the first run; the round changed none of their text beyond line 5 of the three skills and the two edges.
- Every case of "Cases": met, as in the first run; the second-report case is now also drawn (B to US in the researcher figures, B to FU and F to FU in `plan-orchestration.svg`).
- Round finding 1 (versions): closed. Round finding 4 (configured repositories): closed, in the round's report. Round finding 2 (the stop edges): drawn, the overlap handed back with proof, the proof reproduced. Round finding 3 (the researcher loop label): handed back with proof, the proof reproduced (`does not fit 104 px`, exit 1).

### Findings

- Standards: `docs/figures/orchestration/plan-orchestration.svg`, the loop label of node "B" (`<text x="763.1" y="348.6">not a round</text>`) and the first line of the B to FU label (`<text x="759.7" y="354.1">an item still unbuilt</text>`) overprint, 5.5 px apart at a 13 px leading. Cause: `skills/code/handbook/templates/figures.py`, `_route` puts the edge labels through `_put_label(..., placed, ...)` before `_route_loops(placed)`, which appends each loop label's area without testing it against the labels already placed. Failure scenario: a reader cannot read either label at the right of the first builder box. A wording of the B to FU label that fits ("unbuilt after a send-back") was found on a scratch copy; the engine fix ends the cause.
- Spec, Proof, Behaviour: none.

### Declined to judge

- Whether to widen the paths to `skills/code/handbook/templates/figures.py`, and the wording of the researcher loop label: the orchestrator's rulings.
- The round report's scratch-repository run for finding 4: not rerun.
- `research.svg` and `revision.svg` not rendered this round; byte-equal to the snapshot.

Reviewer usage: a952d76bbd9f17f1f, claude-sonnet-5-5, 110452 tokens, 22 tool uses, 2.7 minutes.

## Closed

- First run, Standards 1 (the versions not raised): closed in repair round 1; line 5 reads 10.0.0, 3.0.0 and 7.0.0.
- First run, Standards 2 (the stop not drawn in `plan-orchestration.svg`): closed in repair round 1 by the edges B to FU and F to FU; their label overprinted the B loop label, fixed at landing by the label "unbuilt after being sent back" on all five edges to the stop.
- First run, Behaviour 1 (the effect on configured repositories): closed in repair round 1, stated in the round's report.
- First run, declined point (the label "not a round" in the researcher figures): sent as round finding 3; the ruled label does not fit 104 px, fixed at landing by "an item unbuilt with no proof: sent back once, not reviewed, not a return".
- Round 1, Standards (the overprinted labels): fixed at landing as above; the count of overlapping text lines prints 0 for each of the three SVGs.
- Round 1, the engine's placement of loop labels (`skills/code/handbook/templates/figures.py`, `_route` and `_route_loops`): outside the entry's goal, raised as Open item C.
