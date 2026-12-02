# Report: step 1 of plan 30, a builder's report holds every item built

Everything in the brief is done.

## Open items of the state file

- none

## The cases' first run (unchanged tree, at base 1f45eab)

No case the brief's rules get wrong was found, so there was no hand-back and no ruling.

1. **The grep for the old phrases prints nothing.** Run before any change: `grep -rn -e 'not done with the reason' -e 'stop with the evidence and the rest still lands' -e 'handed back with the reason' skills docs/dev docs/glossary.md` printed four lines, so the case was unmet:
   ```
   skills/academic/researcher/agents/research_builder_agent.md:45:- Each item of "What to build": <done, or not done with the reason>.
   skills/ordo/ordo-init/templates/docs/dev/change-standard.md:38:12. **Nothing inside the brief is left undone.** A miss is fixed before the report is written, or it is a stop with the evidence and the rest still lands. A miss is never reported as a known limit, a gap, a sharp edge or a later item.
   skills/orchestration/plan-orchestration/SKILL.md:108:     - That a shortcut is a finding, a narrower reading of an item and work inside the step called outside it among them, and that such work is done or handed back with the reason before the report.
   docs/dev/change-standard.md:39:12. **Nothing inside the brief is left undone.** A miss is fixed before the report is written, or it is a stop with the evidence and the rest still lands. A miss is never reported as a known limit, a gap, a sharp edge or a later item.
   ```
2. **The phrase "cannot be built as written" stands in the eight files and the roadmap only.** Run before any change: `grep -rl 'cannot be built as written' skills docs` printed `docs/roadmap.md` alone. Unmet.
3. **A report with every item built goes on to `/refute`.** Read on the unchanged tree: old rule 7 sets no condition on writing the report, and Steps 6 goes on to Steps 7 (`/refute`). Met before the change.
4. **A report that leaves an item unbuilt "because it was too large" is sent back.** Read on the unchanged tree: old rule 7 has no such condition. Old rule 12 allows "or it is a stop with the evidence". `shared-rules.md` has no bullet on it. Steps 6 has no send-back, and the researcher's item 7 ends at "Done when the builder's report stands." Such a report went on to review. Unmet.
5. **A second unfinished report after the send-back is not reviewed, and the step stops.** Read on the unchanged tree: there is no send-back, so there is no count and no stop. Unmet.
6. **An `inline` session that finds an item unbuilt builds it, and writes no send-back file.** Read on the unchanged tree: Steps 4 "`inline`" reads "the builder" as the session. Nothing says the session builds an unbuilt item before the report is read. Unmet.
7. **A hand-back with the run proving the item cannot be built as written is ruled on, and is not sent back.** Read on the unchanged tree: the term "hand-back" covered "work it did not do ... with the reason and the run", and the orchestrator ruled on it. A hand-back with proof was ruled on, but so was one that gave any other reason. Partial.
8. **A repair-round reply with an item of the round unbuilt is sent back inside the same round.** Read on the unchanged tree: Steps 8 "After each reply" has no such bullet. Unmet.
9. **The round cap at line 516 is unchanged.** Read on the unchanged tree: line 516 reads "- The round cap: a step gets at most `repair_rounds` repair rounds, and one more only when the delta leaves a verification command red or an acceptance item of the brief unbuilt and the fix is too large for landing." This is the reference text for the check after the change.
10. **A rule 3 stop is still a stop.** Read on the unchanged tree: rule 3 ends "or stop and report the check red with the reason", and old rule 12 also allowed a stop. Met.
11. **A researcher report sent back under item 7 does not count toward "at most twice".** Read on the unchanged tree: there is no send-back, and line 312 reads "A piece goes back to a builder at most twice after its first review." Unmet.

## The cases after the change

1. The grep prints nothing (exit 1), as quoted in the table below.
2. The grep lists the eight files and `docs/roadmap.md`, and no SVG and no figure label, as quoted below.
3. New rule 7 is met when every item is built. Steps 6's send-back bullet applies only to a report that leaves an item unbuilt with no proof, so the report goes on to Steps 7 `/refute`. Met.
4. New rule 7 says "a report that gives one is sent back". `shared-rules.md` has "**An unfinished report is sent back, never reviewed.**" Steps 6 "**The send-back.**" sends it back before `/refute` runs, and says "Write no `round:`" and "Write the message ... to `agents/briefs/<step>-send-back.md`" and "Commit it ... as a resume point". The researcher's item 7 sends it back once through the runner's message tool before item 8. Met.
5. Steps 6 says "A report is sent back once, and the file's existence is the count" and "A second report that still leaves an item unbuilt with no such proof is not reviewed, and is the stop "A finding that is the user's"". Rules has "each report of a builder, the first one and each round's reply, gets at most one send-back (Steps 6 and 8)". The researcher's item 7 says "the session tells the user and the piece waits, the stop "A builder's report still unfinished"". Met.
6. Steps 6 says "Under the executors `inline` and `academic-paper` there is no builder to resume: the session, or the session through that skill, builds the item before the report is read, and writes no send-back file." Met.
7. New rule 7 allows a hand-back "for one reason: the item cannot be built as written". The term "hand-back" covers "an item of the brief that cannot be built as written, with the run or the reference that proves it", and the orchestrator rules on the item. Steps 6 says "An item handed back with its proof is not sent back: it is read as a hand-back". Met.
8. Steps 8 "After each reply" says "A reply that leaves an item of the round unbuilt ... is a send-back inside the same round, by the bullets of Steps 6, with its file `agents/briefs/<step>-round-<n>-send-back.md`, before the delta is reviewed". The Steps 6 bullets say no `round:` is written and no round cap is spent. Met.
9. `diff <(git show HEAD:skills/orchestration/plan-orchestration/SKILL.md | sed -n 516p) <(sed -n 529p skills/orchestration/plan-orchestration/SKILL.md) && echo "round cap unchanged"` printed `round cap unchanged`. The line moved from 516 to 529 because 13 lines were added above it. Met.
10. Rule 3 is unchanged. New rule 12 now covers only a miss ("A miss is handed back only when its item cannot be built as written"), and a red check with no fix the brief would approve is still rule 3's stop. Met.
11. Line 316 (old 312) reads "A piece goes back to a builder at most twice after its first review, and a report sent back under item 7 does not count toward these two." Met.

## DONE / NOT DONE

| Item | State | Proof |
|---|---|---|
| 1. Rule 7 opening, both change standards | DONE | dictated text in both files. `diff <(sed -n 33p skills/ordo/ordo-init/templates/docs/dev/change-standard.md) <(sed -n 34p docs/dev/change-standard.md) && echo same7` printed `same7` |
| 2. Rule 12 sentence, both change standards | DONE | the same diff for lines 38 and 39 printed `same12`. Line 38 now reads "12. **Nothing inside the brief is left undone.** A miss is fixed before the report is written. A miss is handed back only when its item cannot be built as written, with the run or the reference that proves it, and the rest still lands. A miss is never reported as a known limit, a gap, a sharp edge or a later item." |
| 3. Two bullets after line 6 of `shared-rules.md` | DONE | lines 7 and 8 hold the dictated bullets, and line 6 is unchanged (diff) |
| 4. hand-back, send-back and resume point in `plan-terms.md` and `docs/glossary.md` | DONE | `python3 skills/ordo/ordo-init/templates/sync_rules.py . --only glossary` printed `ok: the plan-terms block equals the template`, exit 0 |
| 5. `plan-orchestration/SKILL.md`: line 108, the Steps 6 send-back bullets and their done line, Steps 8 bullet, resume-point list, Anti-patterns row, Rules count; line 516 unchanged | DONE | diff, and case 9's command printed `round cap unchanged` |
| 6. `research_builder_agent.md` lines 45 and 47, and the sentence before the code block | DONE | diff |
| 7. Researcher `SKILL.md`: item 7 bullets and done line, and item 8's line 312 | DONE | diff |
| 8. Figures: self-loops on B and F in `plan_orchestration`, and on B in `researcher_research` and `researcher_revision`; the script run; three SVGs kept | DONE | `python3 docs/figures/gen_figures.py` exit 0. `git status --short docs/figures` lists only the three SVGs and `gen_figures.py`, so no SVG needed restoring. The loops were checked visually with `rsvg-convert` |
| Verify 1: sync_rules test | DONE | `sh skills/ordo/ordo-init/templates/sync_rules.test.sh 2>&1 \| tail -1` printed `PASS: sync_rules.py scratch tests` |
| Verify 1: glossary sync | DONE | printed `ok: the plan-terms block equals the template`, `exit 0` |
| Verify 1: character-set check over the 12 changed files | DONE | printed nothing. `echo "charset exit $?"` printed `charset exit 0` |
| Verify 2: old-phrase grep | DONE | printed nothing, `grep2 exit 1` |
| Verify 3: `grep -rl 'cannot be built as written' skills docs` | DONE | printed `skills/academic/researcher/SKILL.md`, `skills/academic/researcher/agents/research_builder_agent.md`, `skills/ordo/ordo-init/templates/shared-rules.md`, `skills/ordo/ordo-init/templates/plan-terms.md`, `skills/ordo/ordo-init/templates/docs/dev/change-standard.md`, `skills/orchestration/plan-orchestration/SKILL.md`, `docs/glossary.md`, `docs/roadmap.md`, `docs/dev/change-standard.md` |
| Verify 4: `git status --short` | DONE | lists the 12 changed paths as ` M` and this report as `?? .scratch/30-a-builder-s-report-holds-every-item-built/agents/reviews/1-report.md`, all 13 of "Paths this step writes", and no other path |

## The terms

- **hand-back** (changed): the second sentence now allows only an item that cannot be built as written, with the run or the reference that proves it, or a dictated sentence its run shows false, with the run. A sentence is added that size, time and "it did not fit" are not reasons. The third sentence now names "the case, the item or the sentence". "Stated in: `plan-orchestration`, Steps 4 and 6" holds: `grep -n "hand-back\|handed back"` finds line 108 (Steps 4, "The prompt") and lines 145 and 147 (Steps 6). New uses: rule 7 ("only by a hand-back"), `shared-rules.md` ("a hand-back of an item") and Steps 6 ("it is read as a hand-back"). Each is a builder's return of an item before its report, as the entry defines it.
- **send-back** (new, dictated): placed between "self-rule" and "sequence, the" in both files. "Stated in: `plan-orchestration`, Steps 6 and 8" holds: `grep -n "send-back"` finds lines 134 to 144 (Steps 6, which runs to line 158) and line 202 (Steps 8, "After each reply"). Every use in `plan-orchestration`, in rule 7 ("is sent back") and in `shared-rules.md` is a builder's unfinished report returned before review. The researcher's text uses the verb "sent back" only and never the noun, since the entry is stated for `plan-orchestration` and the researcher's builder is the separate entry **builder, of `research`**. `grep -n "send-back"` over the researcher's two files and `gen_figures.py` prints nothing.
- **resume point** (changed): "a send-back sent" is added after "a repair round sent". "Stated in: `plan-orchestration`, "Resuming, and handing the plan over"" holds: line 257 in that section lists "a send-back sent (its file)".
- **repair round** (used): Steps 6, the Rules count and the term "send-back" say that a send-back is not a repair round. This agrees with the entry, which defines a repair round as review findings sent back with `round: n` written.
- **stop**, **builder**, **open item**, **finding** (used): Steps 6's stop "A finding that is the user's" uses the stop's sense in `plan-orchestration` "Stops". The new researcher stop row uses the sense "any point in a skill's Stops table where it waits on the user".

## Files with line counts

| File | Lines now | `git diff --numstat` (added, removed) |
|---|---|---|
| `skills/ordo/ordo-init/templates/docs/dev/change-standard.md` | 72 | 2, 2 |
| `docs/dev/change-standard.md` | 97 | 2, 2 |
| `skills/ordo/ordo-init/templates/shared-rules.md` | 33 | 2, 0 |
| `skills/ordo/ordo-init/templates/plan-terms.md` | 139 | 3, 2 |
| `docs/glossary.md` | 204 | 3, 2 |
| `skills/orchestration/plan-orchestration/SKILL.md` | 544 | 19, 5 |
| `skills/academic/researcher/agents/research_builder_agent.md` | 50 | 4, 2 |
| `skills/academic/researcher/SKILL.md` | 832 | 9, 4 |
| `docs/figures/gen_figures.py` | 2573 | 10, 2 |
| `docs/figures/orchestration/plan-orchestration.svg` | 100 | 65, 52 |
| `docs/figures/academic/researcher/research.svg` | 193 | 189, 177 |
| `docs/figures/academic/researcher/revision.svg` | 311 | 309, 297 |

## Judgment calls the brief left open

Each of the following changes lies inside a path of the step. Each is listed under rule 20 with the item it serves.

1. **A new researcher stop.** Item 7 says that after a second unfinished report "the session tells the user and the piece waits". Under `docs/dev/skill-layout.md` a wait for the user is a row of Stops. So `skills/academic/researcher/SKILL.md` gets the Stops row "A builder's report still unfinished", after "A piece of code that does not pass its review", and item 7 names that stop. `docs/dev/building.md` says a change to a Stops table changes the figure. So `researcher_research` and `researcher_revision` each get the stop node "US" and the edge `Edge("B", "US", "an item still unbuilt after it was sent back")`. The Stops intro sentence ("every other row but the thirteen refusals at the end") still holds, since the new row is no refusal and stands before them. Serves item 7 and item 8.
2. **The stop row of `plan-orchestration`.** The When cell of "A finding that is the user's" lists, in parentheses, the work neither the rounds nor landing close. It now includes "a report still unfinished after its send-back", so that the stop Steps 6 names lists the case. Serves item 5.
3. **The researcher's lists of counts.** Line 141 (Steps 5, the caps for `revision`) and line 646 ("revision" item 3, "Each campaign keeps the counts of `research`") list the counts of `research`. Both now include "each builder's report sent back once before its review". Without it they would contradict item 7 (rule 19), and ADR 0055's "Each campaign keeps `research`'s counts" holds the new count in `revision`. Serves item 7.
4. **The loop legend.** In `researcher_research` and `researcher_revision` the "loop" legend read "a campaign again from its start, with its cap". With the new loop on B that text no longer described every dotted loop. It now reads "Dotted loop on one box: a campaign again from its start, or a builder's report sent back, with its cap". `plan_orchestration` uses the generic `STEP_LOOP_LEGEND` ("a step repeated, with its cap"), which needed no change. Serves item 8.
5. **No edge to the stop in `plan-orchestration.svg`.** Item 8 asks for the two self-loops only. The node "A finding that is the user's" is already drawn. The figure holds the two loops and no edge from B or F to that stop.
6. **The wording of the researcher's builder page.** Item 6 says the report lines become "a hand-back allowed only for" an item that cannot be built as written. The page writes "handed back because it cannot be built as written, with the run or the reference that proves it", and before the code block "the report then hands it back with the run or the reference that proves it". It uses the verb, since the noun "hand-back" is a plan term stated for `plan-orchestration`, and the role page's builder is **builder, of `research`**.
7. **Where the researcher keeps the agent id.** Item 7 says "The session keeps the builder's agent id beside its report". The bullet is written in those words, with no further place named.
8. **`metadata.version` of `plan-orchestration` (9.0.1) and `researcher` (2.0.0) is not raised.** No item of the brief names it. `docs/dev/skill-layout.md` says "A plan that changes a skill raises one part of its `metadata.version` once", so it is the orchestrator's to place in the plan.

## Host- or user-visible changes

- **Rule 7, both change standards.** Before: "**The report states the end state only.** First line: ...". After: the dictated opening, then "First line: ..." unchanged.
- **Rule 12, both change standards.** Before: "A miss is fixed before the report is written, or it is a stop with the evidence and the rest still lands." After: "A miss is fixed before the report is written. A miss is handed back only when its item cannot be built as written, with the run or the reference that proves it, and the rest still lands."
- **`shared-rules.md`, which `/ordo-init` copies into each repository's rules file.** Before: no rule on an unfinished report. After: the two dictated bullets after "Reports state the end state".
- **The glossary and `plan-terms.md`.** "hand-back" and "resume point" are changed as above, and "send-back" is new.
- **`plan-orchestration`.** Before: an unfinished report went to `/refute`, and the prompt allowed work "handed back with the reason". After: such a report is a send-back with its file, its commit, no `round:`, a count of one and the stop "A finding that is the user's" at the second. In a repair round the file is `<step>-round-<n>-send-back.md`. The prompt allows a hand-back only for an item that cannot be built as written. The Anti-patterns row and the Rules count say the same.
- **The researcher's builder page.** Before: "<done, or not done with the reason>" and "Not done: ... with the reason". After: an item is handed back only when it cannot be built as written, with its proof. A report that gives size, time or "it did not fit" is sent back. A test still failing after its third run is a result the reviewer reads.
- **The researcher's `SKILL.md`.** Before: item 7 was done when the report stood. After: one send-back through the runner's message tool, the report file replaced, a second unfinished report not reviewed and the stop "A builder's report still unfinished". Item 8's "at most twice" does not count the send-back, and the caps lists include the new count.
- **The figures.** `plan-orchestration.svg` gains dotted self-loops on "Builder agent ..." and "Builder, resumed ...", each labelled "an item unbuilt with no proof: sent back once, not reviewed, not a round". `research.svg` and `revision.svg` gain the same loop on "Builder: ...", the stop "A builder's report still unfinished" with its edge, and the wider loop legend.

## Anything in the brief that was wrong or impossible

- Nothing. Every premise of "What is on the tree" checked out on the worktree before the change: the line equalities of rules 7 and 12 (`same7`, `same12`), `shared-rules.md` line 6, the lines of the term in `plan-terms.md` 50/100/112/113 and `docs/glossary.md` 55/105/117/118, `plan-orchestration/SKILL.md` at 530 lines with line 516 the round cap, the researcher's lines 303, 307, 312 and 634, and the figure functions at lines 1142, 1231 and 2093.
