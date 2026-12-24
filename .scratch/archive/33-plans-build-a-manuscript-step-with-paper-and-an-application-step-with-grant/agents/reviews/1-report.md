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
| Self-rule on, an unsupported claim | Unmet: `self-rule.md` would have closed it | Met. Row "A claim the run cannot support": waits "when neither holds the evidence"; "It holds only its step, and the loop goes on with other steps."; "Its open item stays open for the user under self-rule too" |
| Self-rule on, a narrowed patch structural again | Unmet | Met. Row "A structural patch": waits "At the stop that a narrowed patch raises" |
| Self-rule on, ten closing-review findings | Unmet | Met. Row "The reply to the closing review": "Every finding but those whose fix changes what a claim says, a result number or what a citation supports"; "the report names the findings left"; marked Yes, so it has "its choice in the choices file" |
| A wrong affiliation alone | Unmet: Steps 8 resumed the builder | Met. Page, "The repair round": "`/paper edit` when every finding of the round is a small exact change whose replacement text the finding or its ruling gives" |
| The affiliation and an overstating paragraph | Unmet | Met. "`/paper revision`, for all of the round's findings, when at least one is anything else." |
| A sentence in an application | Unmet | Met. "`/grant revise` for an application, whatever the findings." |
| A typo after the last round | Unmet: `land` Steps 6 fixed it on main | Met. Page, "The small fix": "fixed in the step's worktree before `/land` starts"; "The landing": "No text of the step is edited on main or by hand" |
| The verify list fails because of the manuscript | Partial: Steps 6 let it be fixed on main | Met. "A check that fails on main because of the text takes the step back out of main, as the `land` skill's Steps 6 allows once." |
| The session ends while a run waits | Unmet: no `run` key and no copy | Met. Page, "A run that was cut off" 1 to 3 |
| `workers_at_once: 1` and a waiting run | Unmet: the step counted | Met. "Two steps in flight": the waiting step "does not count toward the limit while it waits", so the next step is picked. `spec` Steps 1 then writes its entry: "When another entry stands in the block, whatever `workers_at_once` is, the entry is appended to the list of entries", and the waiting entry in the one-entry form "is first turned into the first item of the list, its keys unchanged". Both entries stand, with the waiting run's base, worktree, report path and `run`, so the reply can still be given to it. A next pick that must run alone is passed over, and the slot goes to the pick after it |
| Self-rule on, a fact nothing holds | Unmet: it would have been closed | Met. `self-rule.md`, "The six kinds left open", keeps "The questions of the call" open |
| A comments file saved and not committed | Unmet | Met. "Its words are copied, word for word, into the input file", which the call names in place of the user's file |
| A referee revision with an added requirement | Unmet | Met. `spec`, "The brief of a manuscript or an application step" 2: the heading says the requirements are the authors' "and that a response letter leaves them out" |
| One false statement in the response letter | Unmet | Met. "A round whose findings all lie in a response letter is one run of `/paper response-letter`." |
| A small-fix run is cut off | Unmet | Met. "Put each file of the text back to the copy made before that run"; the copy is made "Before each run on text that differs from the base" |
| Two choices, then a back-out | Unmet: they counted as stops | Met. `spec`, "A stop" 3: they "are left out of the count" |
| A code step under `executor: agent` | Met | Met. The bullets of Steps 4, 6 and 8 and of `land` Steps 4 and 6 for a builder stand as they were; each addition opens by naming a manuscript or an application step |

## DONE / NOT DONE

| Item | State | Where |
|---|---|---|
| 1 One page | DONE | `references/paper-and-grant-steps.md`, new, 377 lines |
| 2 The two executors | DONE | `plan-orchestration` Steps 4; `spec` Steps 9; `plan` Steps 4 and Rules; the templates of `plan` |
| 3 The step line and the call | DONE | Page, "The step line and the call"; `spec` Steps 2 and "Stops"; `plan` Steps 2; `templates/plan.md`; `self-rule.md`, "The review of a choice"; `spec`, "A ruling"; "What earns a step of its own" |
| 4 The brief | DONE | `spec`, "The brief of a manuscript or an application step"; `templates/brief.md`, "The call" |
| 5 Early questions, self-rule off | DONE | Page, "The questions before the build" and "The answers"; `spec` "Stops" |
| 6 The stops of `paper` | DONE | Page, "The stops of `paper`"; compared below |
| 7 The stops of `grant` | DONE | Page, "The stops of `grant`"; compared below |
| 8 Answers and choices | DONE | Page, "The answers" and "The key `run`"; `plan-orchestration` "Stops" and Steps 3; `self-rule.md`; `spec`, "A stop" 3 |
| 9 The report and the agents | DONE | Page, "The report" with its three subsections; `land` Steps 9 |
| 10 The repair round | DONE | Page, "The repair round" with its four subsections, "A deliverable in the run folder" and "The conversion run"; `plan-orchestration` Steps 8 and 9 |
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
| The intake confirmation | The answers of the brief, and the confirmation once each row of the record holds them | When a row needs a fact that only the user has and nothing holds, or when the run would replace a text, such as an existing `main.tex`, that this step's runs did not write and the replacement was not asked for | The session's questions; The intake confirmation: the answers of the brief; waits when a row needs a fact only the user has and nothing holds. `/spec` raises such a missing fact before the build, under self-rule too. | yes, with the waiting case of ruling 5 added |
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
| A claim the run cannot support | For a claim its source does not hold, the evidence, when a file of the project or a source of the `.bib` holds it. For a sentence that states a claim of the row Claims not to make, that the passage is revised: the sentence takes the wording the citation report suggests when that wording no longer states the claim, and is taken out otherwise | For a claim its source does not hold, when neither holds the evidence; never for a claim of the row Claims not to make, since the user's own list settles it, and the report names the sentence | A claim the run cannot support: gives the evidence when a file of the project or a source of the `.bib` holds it; waits otherwise. | yes, with the answer of ruling 6 added for a claim the user listed |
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
| The intake | The answers of the brief | When a question needs a fact that only the user has and nothing holds, or when a draft of a form field would replace a field's text that this step's runs did not write and the replacement was not asked for | The mode: cannot be met. The intake: the answers of the brief; waits as "The session's questions" does. | yes, with the waiting case of ruling 5 added for a form field |
| The config | Nothing: the user answers | Always | The config: always waits. A config that exists; A file of form-field texts that exists: wait, unless this step's run wrote the file. | yes |
| A config that exists | It says to replace a config that this step's runs wrote | For any other config | The config: always waits. A config that exists; A file of form-field texts that exists: wait, unless this step's run wrote the file. | yes |
| A file of form-field texts that exists | It says to replace a file that this step's runs wrote | For any other file | The config: always waits. A config that exists; A file of form-field texts that exists: wait, unless this step's run wrote the file. | yes |
| The form fields | It confirms a report in which every field's text stands as its source file has it | When a field is left open | The form fields: confirms a report in which every field's text stands as its source file has it; waits when a field is left open. | yes |
| Which config | The config the brief names | When the brief names none | Which config: the config the brief names; waits when it names none. | yes |
| The outline | As the row "The outline's approval" of `paper` | As that row says, and when the run would replace a section of `main.tex` that this step's runs did not write and the replacement was not asked for | The outline: as `paper`'s outline. The writing findings: as `paper`'s closing review, and never the autonomous writer pass, for both skills. | yes, with the waiting case of ruling 5 added |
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

- Added: answers file, application step, call, conversion run, further run, input file (of a step), manuscript step, run (of `paper` or `grant`), run folder.
- Changed: Agents section, bar, booking, brief, builder, dispatch block, dispatch entry, executor, finding, fix at landing, in flight, launch commit, ledger, open item, repair round, review cadence, send-back, small text step, stop, tiers, wip, worker, worktree.
- Each heading of the page that a changed file names was compared with the page's headings by a search, and none is missing. The new terms were searched in the page and in the sections their entries name.

## The files

| File | Lines | Change |
|---|---|---|
| `skills/orchestration/plan-orchestration/references/paper-and-grant-steps.md` | 377 | new |
| `README.md` | 173 | +4 -4 |
| `docs/figures/gen_figures.py` | 2767 | +35 -12 |
| `docs/figures/orchestration/land.svg` | 64 | +2 -2 |
| `docs/figures/orchestration/plan-loop.svg` | 130 | +71 -54 |
| `docs/figures/orchestration/plan-orchestration.svg` | 127 | +125 -105 |
| `docs/figures/orchestration/spec.svg` | 89 | +87 -78 |
| `docs/glossary.md` | 223 | +32 -23 |
| `skills/code/diagnose/SKILL.md` | 419 | +2 -1 |
| `skills/orchestration/land/SKILL.md` | 284 | +12 -7 |
| `skills/orchestration/plan-orchestration/SKILL.md` | 655 | +53 -22 |
| `skills/orchestration/plan-orchestration/references/self-rule.md` | 181 | +9 -3 |
| `skills/orchestration/plan/SKILL.md` | 267 | +5 -4 |
| `skills/orchestration/plan/templates/orchestrator-state.md` | 83 | +2 -2 |
| `skills/orchestration/plan/templates/plan.md` | 45 | +4 -2 |
| `skills/orchestration/refute/SKILL.md` | 234 | +12 -2 |
| `skills/orchestration/spec/SKILL.md` | 551 | +57 -13 |
| `skills/orchestration/spec/templates/brief.md` | 123 | +14 -1 |
| `skills/ordo/ordo-help/SKILL.md` | 222 | +11 -5 |
| `skills/ordo/ordo-init/SKILL.md` | 602 | +1 -1 |
| `skills/ordo/ordo-init/templates/plan-terms.md` | 149 | +32 -23 |

## Judgment calls

- A form field of an application is read against the prose standard alone, since `grant`'s Rules hold it to that. The brief names the manuscript prose standard for every such step.
- The deliverables of `plan` are `chapter-plan.md` and `insights.md`: `paper`'s mode table gives the output "Chapter Plan + INSIGHT Collection", and `plan` item 6 shows both. The ruling names the first.
- A draft of a form field in `grant` replaces a field's text with no stop that asks for it, so the waiting case of ruling 5 stands in the row "The intake", the last stop before that replacement.
- With self-rule off, `/spec` asks in its one early stop whether a text may be replaced, so that the brief quotes the answer.
- A finding in `cover-letter.tex` goes to `/paper edit` or to the user, since `revision` patches the main `.tex`, its inputs and the `.bib` alone. A finding in a funder config or in a reference list made from a `.bib` alone goes to the user, since no mode takes it.
- A change by `edit`, `revision` or `revise` to the text it is given is no replacement. Without that sentence the full re-emission of brief item 6 would always wait.
- The conversion run also covers a file that the findings pass of its own run left outdated, since full mode makes its targets before the closing review. Its answers name no venue and no citation style, since a journal venue has `format-convert` write a cover letter and a style changes the main text.
- `land` refuses a step whose converted file is left outdated, so that the conversion run is not forgotten by hand.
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
| `ordo-help` prints one way to build, close and land | It adds what a manuscript or an application step does, and the lines "make the small fixes" and "convert again" |
| With `workers_at_once: 1` the dispatch block holds one entry | It holds a list when a second step is prepared beside another entry |
| A step that must run alone holds the loop | It is passed over while the only steps in flight wait for the user |

## Wrong or impossible in the brief

Nothing was impossible. Item 4 names the manuscript prose standard for every such step, which `grant`'s Rules contradict for a form field; the first judgment call says what was written. Where a ruling of the repair round differs from the brief, the ruling is what stands.

## Repair round 1

Every ruling is built. "Page" is `references/paper-and-grant-steps.md` of `plan-orchestration`.

| Ruling | State | The sentence that does it |
|---|---|---|
| 1 The form of the dispatch block | DONE | `spec` Steps 1: "When another entry stands in the block, whatever `workers_at_once` is, the entry is appended to the list of entries."; `templates/orchestrator-state.md`, the dispatch comment; `plan-terms.md`, "dispatch block" |
| 2 A converted file and a form field | DONE | Page, "The conversion run": "It is one call, `/paper format-convert <main.tex> "<target>"`"; "A finding outside the main text": "one run of `/grant draft <application folder> field <field> <input file>`" and "A defect of the conversion alone, with the text right, is raised to the user"; "A run", "The key `run`", `plan-orchestration` Steps 9 and Rules, `land`, "The step not ready", `refute`, `ordo-help` and the glossary take the run in |
| 3 A deliverable in the run folder | DONE | Page, "A deliverable in the run folder": "Every run after the build is the step's own call."; `refute`, "The four headings"; `spec`, "The brief of a manuscript or an application step" 2 |
| 4 A run folder outside the worktree | DONE | Page, "The run folder": "When the run has ended, the session moves it into `paper-runs/` or `grant-runs/` at the worktree's root"; `spec`, the same section 3; `templates/brief.md` |
| 5 A text that would be replaced | DONE | Page, "The answers": "They bind every row of the tables below", with the rows "The intake confirmation" of `paper` and "The outline" and "The intake" of `grant`; `spec`, "The brief of a manuscript or an application step" 1, and `templates/brief.md`, "The call", have the brief quote what asks for the replacement |
| 6 A claim the paper must not make | DONE | Page, row "A claim the run cannot support": "that the passage is to be revised", and the first bullet under the table, added at landing, which makes the sentence a finding of the step that a later run revises |
| 7 Uncommitted changes | DONE | Page, "The step line and the call": the list from "the main `.tex`" to "every file of `grant-config/`"; `spec`, "Stops", row "A call that cannot be made" |
| 8 A question nothing answers | DONE | Page, "The stops of a later run": "is answered as "The questions before the build" says for the setting in force" |
| 9 The answers file | DONE | Page, "The answers": "Each entry names the run it was given in" and "Any other answer holds only for its run and for that run started again." |
| 10 An ignored run folder | DONE | Page, "The run folder": "A path that is taken there takes the next free number", "names the path of the copy" |
| 11 The closing message | DONE | Page, "The report": "written into it in full [...] before the session sets the run's state to `ended`"; `plan-orchestration`, "Resuming" |
| 12 The open item of a cut-off run | DONE | Page, "A run that was cut off" 4 |
| 13 A step that must run alone | DONE | `plan-orchestration` Steps 2: "such a pick is blocked and does not hold the loop: the slot goes to the next pick." |
| 14 The input files | DONE | Page, "A run": "Every input file the session wrote for a run is copied to the same path in the worktree's copy of the ledger before the call, and the call names that copy." |
| 15 The case `workers_at_once: 1` | DONE | Read again through the writing of the second entry; the row of "The cases" says what it shows |
| 16 The headings | DONE | Page: "The call of a round", "The input of a round", "A finding outside the main text", "The stops of a later run". The other bold labels of the change stand at the head of list items |
| 17 The label | DONE | `plan-orchestration.svg`: "a repair round, one run each: at most repair_rounds", rendered and looked at: nothing overlaps or is cut off |

What was read for rulings 3, 5 and 6:

- **Ruling 3.** `paper`'s mode items, and `agents/intake_agent.md`. All three modes take materials.
  - `lit-review` and `outline-only` run the full interview, whose Step 8 fills the row Existing Materials. Their items hand the strategist only the sources that row names, so the page also has the session's direction name the input file ("Agent prompts" allows it).
  - `plan` asks its second question, Materials, and its item 1 gives the mentor the files the row names.
- **Ruling 5.** The Stops tables, `full` items 5 to 7, `format-convert` item 8, `grant`'s `config` items 2 and 6, `draft` item 3 and "draft of a form field", and `grant`'s `references/intake.md`. A file may be replaced at "The intake confirmation", "A converted file to replace", "A config that exists", "A file of form-field texts that exists" and "The outline" of `grant`. The three of these that name an existing file already waited for a file the step's runs did not write.
- **Ruling 6.** `paper` Steps 12, its Stops row, and "Claims the paper must not make" of `agents/citation_compliance_agent.md`. The stop accepts the evidence, a revised passage or an override. The agent's issue quotes the sentence and suggests wording, and it writes no patch. The answer is therefore "revises the passage", and a later run of the step makes the change.
