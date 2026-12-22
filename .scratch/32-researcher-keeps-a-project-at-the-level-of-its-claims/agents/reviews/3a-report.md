Everything in the brief is done.

Open items of the state file: "None."

## Items

| Item | State | Where it stands |
|---|---|---|
| 1. The sketch in the project folder | DONE | `SKILL.md`, "research" item 1, the bullet "What those modes write is ...", and "idea" item 3, the bullet on the path |
| 2. What a correction round changes | DONE | `references/integrity_check.md` item 6, the bullets "The round changes only ..." and "The agent also checks each citation ..."; `agents/integrity_verification_agent.md`, "Correction Process on FAIL" item 3 |
| 3. The prose review, once, after the last round | DONE | `references/integrity_check.md` item 6, the three bullets from "Once at a stage ..." and the done line |
| 4. What a proposed wording rests on | DONE | `agents/integrity_verification_agent.md`, "Wording of corrections and records", second paragraph; `references/integrity_check.md` item 6, first bullet; `references/unattended.md`, the row "A FAIL of an integrity check" |
| 5. The version | DONE | `SKILL.md` frontmatter, 4.0.1 |

## The cases, read before and after

| Case | On the unchanged text | On the finished text |
|---|---|---|
| 1. `full` with the sketch alone in the folder | Not met: the sketch is on neither list, so the folder is the stop "A project underway" | Met: the call names the sketch, so the folder is a new project |
| 2. `research` later on the same folder | Not met: the same stop | Met: the progress file names the sketch, so the run starts at item 3 |
| 3. The same folder with a script | Met: the stop "A project underway" | Met: the script is on no list |
| 4. A FAIL with two corrections | Not met: `/writing` runs by the default of Closing review, and the agent reads the corrected items only | Met: the three rows are no, the two passages change, and the agent checks them and the citations changed |
| 5. The check passes after the second round | Not met: `/writing` runs in each round, and nothing checks what it changed | Met: one `/writing`, then each passage that differs from the copy is checked before the done line holds |
| 6. The check passes at once | Met: item 6 does not run | Met: the prose review needs a correction round |
| 7. A passage changed by the prose review fails | Not met: no such check exists | Met: it goes back to its checked wording, with no round or prose review after it |
| 8. The preprint and the published version | Not met: no rule names the version | Met: the version of the `.bib` entry, with its passage quoted |
| 9. A fact only the author has | Not met: no rule for the wording, and the unattended row waits only for a target | Met: a question and no wording, and the unattended row waits |

The brief's rules get no case wrong.

## Checks

`git diff --numstat`, 14 added and 5 removed, 19 in all:

```
3<tab>2<tab>skills/academic/researcher/SKILL.md
3<tab>1<tab>skills/academic/researcher/agents/integrity_verification_agent.md
7<tab>1<tab>skills/academic/researcher/references/integrity_check.md
1<tab>1<tab>skills/academic/researcher/references/unattended.md
```

The character check of the brief over the four files printed nothing and exited 0.

## Visible changes

| Surface | Before | After |
|---|---|---|
| A folder with the call's sketch in it | The stop "A project underway" | A new project |
| The progress file of `idea` | The sketch as quoted text | The path of the sketch file as well, when the call gave one |
| A correction round | `/paper revision` asks Closing review, Claim check and Incremental checks, each yes by default | The session answers the three with no, and the integrity agent checks the citations changed |
| The prose review | In each round | Once at a stage, after the last round, its changes checked |
| A correction that needs a fact of the user | No rule | A question at the stop, and an unattended run waits |

## Glossary terms in a new place

"setting, of `researcher`", "stop" and "finding" (the sense of `/writing`) in `references/integrity_check.md` item 6. Each is used in the sense `docs/glossary.md` gives.

## Judgment calls

1. An interview that is continued skips "idea" item 3, so a sketch file named in that call would never be recorded. The new bullet of item 3 says that such an interview adds the path to the file it continues. It serves "for that call and for every later call" of item 1.
2. "Under every setting" stands in the bullet on the three rows, since `references/unattended.md`, "The answers to the paper's skills", otherwise gives a row the default of `paper`, which is yes.
3. "Once at a stage": Stage 2.5 and Stage 4.5 each get their own prose review when a round ran there.
4. The limit of lines left these whole, each with more than one instruction: in `references/integrity_check.md` item 6 the bullets "The round changes only ...", "Once at a stage ...", "Send the findings ..." and "Resume the integrity agent to check ...", in `SKILL.md` the bullet of "idea" item 3, and in `agents/integrity_verification_agent.md` the new paragraph.

## What the brief does not cover

The diff stands at its limit of 19 lines, and none of these is changed:

1. `references/unattended.md`, "The checkpoints", says "A FAIL runs its correction round without waiting." The row "A FAIL of an integrity check" now waits for a fact as well as for a target. The exception for a target has its own bullet in that section, and the one for a fact stands only in the row and in "A fact only the user has". This is a stop for the orchestrator under rule 19 of the change standard. The smallest change is to end that sentence with ", except where its row in "The stops of `researcher`" waits".
2. The brief names no place for the copy of the manuscript, for the file of the picked findings or for the record of the last check, and `SKILL.md`, Rules, lists the files of the run folder one by one. The text names no place either.
3. The user's pick of the prose findings has no row in the Stops table of `SKILL.md`. Its unattended answer is the row "The reply to the closing review", as the brief says.
