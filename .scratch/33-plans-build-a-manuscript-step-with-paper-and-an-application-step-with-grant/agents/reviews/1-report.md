Everything in the brief is done.

## Open items of the state file, verbatim

None.

## The cases

First run: the unchanged tree, read before any change. Finished run: the finished texts, read as a session follows them. No case was got wrong by the brief's own rules, so nothing was handed back. "Page" is `references/paper-and-grant-steps.md` of `plan-orchestration`.

| Case | First run | Finished run, with the sentence that gives it |
|---|---|---|
| A `/paper revision` line, `executor: agent` | Unmet: Steps 4 knew no executor `paper` | Met. `plan-orchestration` Steps 4: "The kind of the step's deliverable decides first"; "No builder agent is dispatched."; the call is made with "the step's worktree being the folder the session runs in" |
| The same line under `inline` | Unmet, as above | Met. "For any other step it is what the invocation named" |
| A figure script and a results section in one line | Unmet: `spec` had no rule on it | Met. Page, "The step line and the call": "a line that mixes such text with other work, or holds text of both kinds" is the stop "A call that cannot be made, which proposes the split or the corrected call" |
| A manuscript line with no `call:` | Unmet | Met. Same list: "a line for manuscript or application text with no call" |
| An unknown mode, or a file that does not exist | Unmet | Met. Same list: "a call the skill does not take", "a call that reads a file or a folder that does not exist"; `spec` Steps 2 checks it before Steps 4 writes a brief |
| Self-rule off, `/paper revision` | Unmet: no text asked the questions early | Met. Page, "The questions before the build": "The session puts every other question to the user in one stop"; "The answers": only a stop "that the brief or the answers file does not answer goes to the user" |
| Self-rule on, an unsupported claim | Unmet: `self-rule.md` would have closed it | Met. Row "A claim the run cannot support": waits "When neither holds it"; "It holds only its step, and the loop goes on with other steps."; "Its open item stays open for the user under self-rule too" |
| Self-rule on, a narrowed patch structural again | Unmet | Met. Row "A structural patch": waits "At the stop that a narrowed patch raises" |
| Self-rule on, ten closing-review findings | Unmet | Met. Row "The reply to the closing review": "Every finding but those whose fix changes what a claim says, a result number or what a citation supports"; "the report names the findings left"; marked Yes, so it has "its choice in the choices file" |
| A wrong affiliation alone | Unmet: Steps 8 resumed the builder | Met. Page, "The repair round": "`/paper edit` when every finding of the round is a small exact change whose replacement text the finding or its ruling gives" |
| The affiliation and an overstating paragraph | Unmet | Met. "`/paper revision`, for all of the round's findings, when at least one is anything else." |
| A sentence in an application | Unmet | Met. "`/grant revise` for an application, whatever the findings." |
| A typo after the last round | Unmet: `land` Steps 6 fixed it on main | Met. Page, "The small fix": "fixed in the step's worktree before `/land` starts"; "The landing": "No text of the step is edited on main or by hand" |
| The verify list fails because of the manuscript | Partial: Steps 6 let it be fixed on main | Met. "A check that fails on main because of the text takes the step back out of main, as the `land` skill's Steps 6 allows once." |
| The session ends while a run waits | Unmet: no `run` key and no copy | Met. Page, "A run that was cut off" 1 to 3 |
| `workers_at_once: 1` and a waiting run | Unmet: the step counted | Met. "Two steps in flight": such a step "does not count toward the limit while it waits"; `spec` Steps 1 says the same |
| Self-rule on, a fact nothing holds | Unmet: it would have been closed | Met. `self-rule.md`, "The six kinds left open", keeps "The questions of the call" open |
| A comments file saved and not committed | Unmet | Met. "Its words are copied, word for word, into the input file", which the call names in place of the user's file |
| A referee revision with an added requirement | Unmet | Met. `spec`, "The brief of a manuscript or an application step" 2: the heading says the requirements are the authors' "and that a response letter leaves them out" |
| One false statement in the response letter | Unmet | Met. "For a response letter that is `/paper response-letter`." |
| A small-fix run is cut off | Unmet | Met. "Put each file of the text back to the copy made before that run"; the copy is made "Before each run on text that differs from the base" |
| Two choices, then a back-out | Unmet: they counted as stops | Met. `spec`, "A stop" 3: they "are left out of the count" |
| A code step under `executor: agent` | Met | Met. The bullets of Steps 4, 6 and 8 and of `land` Steps 4 and 6 for a builder stand as they were; each addition opens by naming a manuscript or an application step |

## DONE / NOT DONE

| Item | State | Where |
|---|---|---|
| 1 One page | DONE | `references/paper-and-grant-steps.md`, new, 287 lines |
| 2 The two executors | DONE | `plan-orchestration` Steps 4; `spec` Steps 9; `plan` Steps 4 and Rules; the templates of `plan` |
| 3 The step line and the call | DONE | Page, "The step line and the call"; `spec` Steps 2 and "Stops"; `plan` Steps 2; `templates/plan.md`; `self-rule.md`, "The review of a choice"; `spec`, "A ruling"; "What earns a step of its own" |
| 4 The brief | DONE | `spec`, "The brief of a manuscript or an application step"; `templates/brief.md`, "The call" |
| 5 Early questions, self-rule off | DONE | Page, "The questions before the build" and "The answers"; `spec` "Stops" |
| 6 The stops of `paper` | DONE | Page, "The stops of `paper`"; compared below |
| 7 The stops of `grant` | DONE | Page, "The stops of `grant`"; compared below |
| 8 Answers and choices | DONE | Page, "The answers" and "The key `run`"; `plan-orchestration` "Stops" and Steps 3; `self-rule.md`; `spec`, "A stop" 3 |
| 9 The report and the agents | DONE | Page, "The report" with its three subsections; `land` Steps 9 |
| 10 The repair round | DONE | Page, "The repair round"; `plan-orchestration` Steps 8 |
| 11 The small fix and the landing | DONE | Page, "The small fix" and "The landing"; `land` Steps 1, 4, 6 and "The look"; `refute`; `diagnose` Steps 20 |
| 12 Running it | DONE | Page, "A run"; "Two steps in flight"; "Resuming"; `spec` "What it reads" 3 and Steps 1; the removal of the `-before-run` folder in `land` and `spec` |
| 13 The review | DONE | "The review, earned"; `refute`, "The four headings", last label |
| 14 By hand | DONE | `ordo-help`, "The sequence, printed verbatim" |
| 15 Terms, figures, README | DONE | `plan-terms.md`, the glossary, four figures, README |
| 16 Versions | DONE | As the brief lists them; `diagnose` 3.2.0, since old runs still work and it says something new |

The checks, from the worktree's root after the last change:

| Check | Output |
|---|---|
| 1 | `ok: the plan-terms block equals the template`, exit 0 |
| 2 | `PASS: sync_rules.py scratch tests` |
| 3 | nothing printed over every changed file, exit 0 |
| 4 | nothing printed |
| 5 | line 56 only |
| 6 | the sums of the 49 files are the same before and after both scripts |
| 7 | the highest count is 1023 (`referee`, `paper`); `plan-orchestration` 1020 |
| 8 | nothing printed |
| 9 | the two tables below; no row is missing |
| 10 | read; departures below |

Figures: `plan-loop.svg`, `spec.svg`, `plan-orchestration.svg` and `land.svg` changed. Each was rendered with `rsvg-convert` and looked at: no label is cut off or overlaps another.

Check 9, `paper`:

| Row | The page answers | It waits | The brief, item 6 | Agree |
|---|---|---|---|---|
| The mode to run | It cannot meet this stop, since the call names the mode | Never | The mode to run: cannot be met, the call names the mode. | yes |
| The session's questions | The answers of the brief | When a question needs a fact that only the user has and nothing holds | The session's questions; The intake confirmation: the answers of the brief; waits when a row needs a fact only the user has and nothing holds. `/spec` raises such a missing fact before the build, under self-rule too. | yes |
| The intake confirmation | The answers of the brief, and the confirmation once each row of the record holds them | When a row needs a fact that only the user has and nothing holds | The session's questions; The intake confirmation: the answers of the brief; waits when a row needs a fact only the user has and nothing holds. `/spec` raises such a missing fact before the build, under self-rule too. | yes |
| The sources' review | It goes on with the sources listed | Never | The sources' review: goes on with the sources listed. | yes |
| The outline's approval | It approves an outline that meets the brief, and sends any other back once, naming what it misses | When the second outline misses something | The outline's approval: approves an outline that meets the brief, sends any other back once naming what it misses; waits when the second misses something. | yes |
| A generator phase aborted | The retry, once | When the phase aborts again | A generator phase aborted: the retry, once; waits when it aborts again. | yes |
| The draft review does not pass | With no Critical issue left, option B, the expanded revision, once | When a Critical issue is left, or when the review after the expanded revision does not pass | The draft review does not pass: waits when a Critical issue is left; otherwise option B, the expanded revision, once, and waits when the review after it does not pass. | yes |
| A revision item that needs restructuring | The full re-emission, once | When the tag comes back | A revision item that needs restructuring: the full re-emission, once; waits when the tag comes back. | yes |
| The parsed comments | It confirms a parsing that holds every comment, and sends any other back once | When the second parsing still misses a comment | The parsed comments: confirms a parsing that holds every comment, sends any other back once; waits when the second still misses one. | yes |
| The mentor's question | Nothing: the user answers | Always | The mentor's question: always waits. | yes |
| The venue's policy | The policy as read from the venue's own page in this run | When no such page is found | The venue's policy: gives the policy as read from the venue's own page in this run; waits when no such page is found. | yes |
| The uncertain AI use | Nothing: the user answers | Always | The uncertain AI use: always waits. | yes |
| The citation style to confirm | The style the brief names, else the style of the Citation Format row | Never | The citation style to confirm: the style the brief names, else the Citation Format row's; never waits. | yes |
| A reference that cannot be confirmed | The corrected identifier that a lookup finds | When no lookup finds one | A reference that cannot be confirmed: the corrected identifier a lookup finds; waits when none is found. | yes |
| A claim the run cannot support | The evidence, when a file of the project or a source of the `.bib` holds it | When neither holds it | A claim the run cannot support: gives the evidence when a file of the project or a source of the `.bib` holds it; waits otherwise. | yes |
| A structural patch | It acknowledges a patch whose flags are what the brief asks for, and refuses any other once | At the stop that a narrowed patch raises | A structural patch: acknowledges a patch whose flags are what the brief asks for, refuses any other once; waits at the stop a narrowed patch raises. | yes |
| A patch that does not apply | The retry, once | When the patch is rejected again | A patch that does not apply: the retry, once; waits when it is rejected again. | yes |
| The target to settle | The target of the brief | When the brief gives no target the mode supports | The target to settle: the target of the brief; waits when the brief gives none the mode supports. | yes |
| A converted file to replace | It confirms the replacement of a file that this step's runs wrote | For any other file | A converted file to replace: confirms for a file this step's run wrote; waits for any other. | yes |
| The reply to the closing review | Every finding but those whose fix changes what a claim says, a result number or what a citation supports, by their numbers | Never; the report names the findings left | The reply to the closing review: every finding but those whose fix changes what a claim says, a result number or what a citation supports; never waits, and the report names the findings left. | yes |
| The calibration's folder | It cannot meet this stop, since no step's call is the calibration | Never | The calibration's folder; The calibration's pairs: cannot be met, no step's call is the calibration. | yes |
| The calibration's pairs | It cannot meet this stop, since no step's call is the calibration | Never | The calibration's folder; The calibration's pairs: cannot be met, no step's call is the calibration. | yes |
| A script failed | It puts the cause right from the printed output and makes the call again, once | When the script fails again | A script failed: puts the cause right from the printed output and makes the call again once; waits when it fails again. | yes |
| The refusals | It puts right a cause that lies in the session's own call and makes the call again, once | For any other cause, and at a second refusal, with the cause named in the open item | The refusals: puts right a cause that lies in the session's own call and makes the call again once; any other cause, and a second refusal, is raised as an open item with the cause named. | yes |

Check 9, `grant`:

| Row | The page answers | It waits | The brief, item 7 | Agree |
|---|---|---|---|---|
| The mode | It cannot meet this stop, since the call names the mode | Never | The mode: cannot be met. The intake: the answers of the brief; waits as "The session's questions" does. | yes |
| The intake | The answers of the brief | When a question needs a fact that only the user has and nothing holds | The mode: cannot be met. The intake: the answers of the brief; waits as "The session's questions" does. | yes |
| The config | Nothing: the user answers | Always | The config: always waits. A config that exists; A file of form-field texts that exists: wait, unless this step's run wrote the file. | yes |
| A config that exists | It says to replace a config that this step's runs wrote | For any other config | The config: always waits. A config that exists; A file of form-field texts that exists: wait, unless this step's run wrote the file. | yes |
| A file of form-field texts that exists | It says to replace a file that this step's runs wrote | For any other file | The config: always waits. A config that exists; A file of form-field texts that exists: wait, unless this step's run wrote the file. | yes |
| The form fields | It confirms a report in which every field's text stands as its source file has it | When a field is left open | The form fields: confirms a report in which every field's text stands as its source file has it; waits when a field is left open. | yes |
| Which config | The config the brief names | When the brief names none | Which config: the config the brief names; waits when it names none. | yes |
| The outline | As the row "The outline's approval" of `paper` | As that row says | The outline: as `paper`'s outline. The writing findings: as `paper`'s closing review, and never the autonomous writer pass, for both skills. | yes |
| The writing findings | As the row "The reply to the closing review" of `paper` | Never; the report names the findings left | The outline: as `paper`'s outline. The writing findings: as `paper`'s closing review, and never the autonomous writer pass, for both skills. | yes |
| A stop of the `paper` skill | The answer of that stop's row in the table of `paper` | As that row says | A stop of the `paper` skill: the row of `paper`'s table. The refusals: as `paper`'s. | yes |
| The refusals | As the row of the refusals of `paper` | As that row says | A stop of the `paper` skill: the row of `paper`'s table. The refusals: as `paper`'s. | yes |

Check 10, the departures:

- The entries of `plan-terms.md`, the comments of `templates/orchestrator-state.md` and the lines of `ordo-help`'s sequence are long sentences. Each is one entry, one YAML comment or one line of a fixed form, and the addition follows it.
- A bullet that names the page and its section runs past 35 words, since the path and the heading stand in full so that they can be searched.
- The row "The step not ready" of `land` holds a second sentence, since the exception changes that row's own condition.

## Runs behind the sentences on commands

Run on scratch repositories outside this repository:

- `git cat-file -e HEAD:<path>` exits 0 for a file or a folder at the head, a changed one included, and 128 for a missing one.
- `git restore --source=HEAD --staged --worktree -- <path>` puts back a file left with conflict markers, and removes a staged file the head does not have.
- `git check-ignore -q` exits 0 for an ignored path and 1 for another.
- `land.sh` on a conflict printed `Conflicting paths:` with the path and left main's status empty. The worktree was on `<step>-land` with the path at `UU`. `git cherry-pick --abort`, then `git checkout -q <step>`, gave the step's text back.

## The terms

- Added: answers file, application step, call, further run, input file (of a step), manuscript step, run (of `paper` or `grant`), run folder.
- Changed: Agents section, bar, booking, brief, builder, dispatch entry, executor, finding, fix at landing, in flight, launch commit, ledger, open item, repair round, review cadence, send-back, small text step, stop, tiers, wip, worker, worktree.
- Each heading of the page that a changed file names was compared with the page's headings by a search, and none is missing. The new terms were searched in the page and in the sections their entries name.

## The files

| File | Lines | Change |
|---|---|---|
| `skills/orchestration/plan-orchestration/references/paper-and-grant-steps.md` | 287 | new |
| `README.md` | 173 | +4 -4 |
| `docs/figures/gen_figures.py` | 2767 | +35 -12 |
| `docs/figures/orchestration/land.svg` | 64 | +2 -2 |
| `docs/figures/orchestration/plan-loop.svg` | 130 | +71 -54 |
| `docs/figures/orchestration/plan-orchestration.svg` | 125 | +123 -105 |
| `docs/figures/orchestration/spec.svg` | 89 | +87 -78 |
| `docs/glossary.md` | 222 | +30 -22 |
| `skills/code/diagnose/SKILL.md` | 419 | +2 -1 |
| `skills/orchestration/land/SKILL.md` | 284 | +12 -7 |
| `skills/orchestration/plan-orchestration/SKILL.md` | 652 | +50 -22 |
| `skills/orchestration/plan-orchestration/references/self-rule.md` | 181 | +9 -3 |
| `skills/orchestration/plan/SKILL.md` | 267 | +5 -4 |
| `skills/orchestration/plan/templates/orchestrator-state.md` | 83 | +2 -2 |
| `skills/orchestration/plan/templates/plan.md` | 45 | +4 -2 |
| `skills/orchestration/refute/SKILL.md` | 232 | +10 -2 |
| `skills/orchestration/spec/SKILL.md` | 548 | +52 -11 |
| `skills/orchestration/spec/templates/brief.md` | 122 | +13 -1 |
| `skills/ordo/ordo-help/SKILL.md` | 221 | +10 -5 |
| `skills/ordo/ordo-init/SKILL.md` | 602 | +1 -1 |
| `skills/ordo/ordo-init/templates/plan-terms.md` | 148 | +30 -22 |

## Judgment calls

- A form field of an application is read against the prose standard alone, since `grant`'s Rules hold it to that. The brief names the manuscript prose standard for every such step.
- A requirement that the call's mode has no way to take is raised as "A call that cannot be made", which proposes a call that takes it.
- Input files the brief leaves unnamed are `<step>-further-input.md`, `<step>-small-fix-input.md` and `<step>-again-input.md`, all under `agents/briefs/`.
- After a failed script or a refusal the call is made again as the same run started again, so it spends no round.
- What the look finds wrong in the text is raised to the user, since nothing of the text is fixed on main and the small-fix run is over by then.
- A conflict in the text leaves the cherry-pick unfinished in the worktree, so the page gives the two git commands that undo it.
- A failing check caused by a run record, not by the text, is still fixed on main.
- A ruling on a case the brief gets wrong goes into the input file of the next run, since there is no builder to resume.
- The night rule holds the start of a run as it holds the dispatch of a builder.

## User-visible changes

| Before | After |
|---|---|
| A manuscript step's executor is `academic-paper`; an application step has none | `paper` and `grant`, by the deliverable |
| A step line names no command | A line for such text carries `call:`, and `/spec` stops without one |
| `/spec` has seven stops | Nine: "A call that cannot be made" and "The questions of the call" |
| `plan-orchestration` has seven kinds of stop | Eight: "A stop of `paper` or `grant` that waits" |
| Every step in flight counts toward `workers_at_once` | One whose run waits for the user does not |
| A small finding in a manuscript is fixed on main | It is fixed by a run in the worktree before `/land` |
| Under `review: earned` a manuscript step could go unreviewed | It is always reviewed |
| `ordo-help` prints one way to build, close and land | It adds what a manuscript or an application step does, and the line "make the small fixes" |

## Wrong or impossible in the brief

Nothing was impossible. Item 4 names the manuscript prose standard for every such step, which `grant`'s Rules contradict for a form field; the first judgment call says what was written.
