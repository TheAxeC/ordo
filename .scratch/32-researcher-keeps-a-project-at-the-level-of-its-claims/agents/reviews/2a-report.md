Everything in the brief is done.

# Report: step 2a, the figure of `researcher` in the research hub, and the text beside it

## Open items of the state file

None.

## The cases' first run, on the unchanged clone at e826e7866

The figure was rendered with `rsvg-convert -w 1800` and read whole, with line 138 of `AGENT-APPROACH.md`.

| Case | Result on the unchanged clone |
|---|---|
| Where a claim's target is set | Not found. Frame held one box: "The questions, the limits, the cluster's facts and the dataset" |
| What is built first | Not found. Build held "Each piece of code by a builder, checked by a reviewer" |
| What the venue asks and who checks it | Not found. No venue level and no level judge in the figure or the paragraph |
| Which data decides | Not found. Baseline and Experiments named jobs and no data |
| What happens to a result that misses its target | Partly found. The ways back stood for three causes, with no target and no gap of the venue level |
| When the skill waits | Not found. No setting was named |
| What protects a claim while the paper is written | Not found. No checkpoint was named |
| What `research adopt` does first with no targets | Not found. The note said only that it continues from the first stage not done |
| What happens when a main claim proves false | Wrong. The note said "A research question cause in Compare reopens idea." |
| Whether the skill can run alone | Not found |
| The generator's run | `python3 hubs/main/docs/figures/gen_figures.py` exited 0 and `git status --short` printed nothing, so no other figure changes with the vocabulary |

No case showed a rule of the brief to be wrong.

After the change:

| Case | Where the reader finds it |
|---|---|
| Target | Frame, "Each claim's target, approved by you", and paragraph 2 |
| Built first | Build, "Before any other piece: the early test of each claim", and paragraph 4 |
| Venue level and its judge | Frame, boxes 3 and 4, Compare, box 3, and paragraphs 3 and 5 |
| Data | Baseline and Experiments, "They run on validation data", Compare, box 2, and paragraph 4 |
| A missed target | The four ways back from Compare, and paragraph 5 |
| When it waits | The frame "The setting, asked at Frame", and paragraphs 6 to 8 |
| The claims in the paper | The last boxes of `manuscript` and `revision`, and paragraph 11 |
| `research adopt` | The note, and paragraph 12 |
| Main claim false | The frame "A pivot: another research question", and paragraphs 9 and 10 |
| Running alone | The last two boxes of the setting's frame, and paragraphs 7 and 8 |
| The generator's run | Exit 0 and three files, below |

## DONE / NOT DONE

| Item | State | Proof |
|---|---|---|
| 1. The figure | DONE | Checks 1 and 4 |
| 2. The paragraph | DONE | Twelve paragraphs, each one line; every old sentence stands word for word |
| 3. Nothing else | DONE | Check 2: three files. The diff of the generator lies inside `researcher_lifecycle_svg`, and no drawing helper changed |

Check 1, `python3 hubs/main/docs/figures/gen_figures.py`:

```text
exit 0
```

Check 2, `git status --short`:

```text
 M hubs/main/docs/AGENT-APPROACH.md
 M hubs/main/docs/figures/gen_figures.py
 M hubs/main/docs/figures/researcher-lifecycle.svg
```

Check 3, the search for a character outside ASCII over the three files, printed nothing.

Check 4, the image `/private/tmp/claude-502/s/127026045164/scratchpad/b2a/final.png`, read whole:

- `novelty` and `idea`: as before.
- Frame: five boxes, of one to three lines.
- Build: three boxes, of four, four and five lines. The five-line box is the old label, unchanged.
- Baseline and Experiments: two boxes each.
- Compare: three boxes, of five, four and four lines.
- Consolidate: the old label as two boxes.
- The ways back: four dotted lines. "a method cause" and "a gap of the venue level" both end at Experiments on one arrowhead, and the longer label ends before the line down from Compare.
- The setting: five boxes across the frame, of one or two lines.
- The pivot: six boxes in two columns.
- `manuscript`: eight boxes in three columns. `revision`: four boxes.
- The two README frames, the note and the legend: whole.
- No text is cut, overlaps a text or a line, or leaves its box or the figure.

Check 5, the character-set check over this report, printed nothing and exited 0.

Check 6: each new sentence was read against the prose standard and the hub's "Writing docs".

## Where the skill says each new fact

SKILL.md is `skills/academic/researcher/SKILL.md`.

| Fact | Section |
|---|---|
| A target per claim, its parts, approved by the user | SKILL.md "targets" item 1; `references/targets.md`, "The target of a claim" |
| A target is never lowered without the user's word | `references/targets.md`, "A claim below its target"; `references/unattended.md`, "What no unattended run does" |
| The venue level, its table and its sources | SKILL.md "targets" item 2; `references/targets.md`, "The venue level of a paper" |
| The early check, before the dataset, on contribution and difference, as if every claim held | SKILL.md "targets" item 3 and "research" item 4 |
| The level judge is a fresh agent that took no part in the work | SKILL.md "targets" item 3; `agents/level_judge_agent.md` |
| The early test comes first and tries the riskiest assumption | SKILL.md "research" item 9 |
| Baseline and Experiments run on validation data, which decides between methods | SKILL.md "research" items 11 and 12; `references/targets.md`, "Validation data and the final comparison" |
| The final comparison, one opening per claim, the user's word for another | The same section of `references/targets.md`; SKILL.md "research" item 15 |
| Each result is read against the baseline and the target | SKILL.md "research" item 13 |
| The level judge after every claim of a paper has reached its target, and a gap becomes a campaign | SKILL.md "research" item 15 |
| The three settings and the two counts, 3 in a row and 10 in total | SKILL.md "research" item 4; `references/targets.md`, "A claim below its target" and "The count of methods" |
| Manual and automatic wait at the dataset, after submitting jobs, at a pivot's choice and at the checkpoints | SKILL.md "research" items 5 and 10, "pivot" item 6; `references/checkpoints.md` |
| Unattended: one approval, what it covers, its two ends, the list of choices, no submission | `references/unattended.md`, "The one approval", "The list of choices" and "The end of the run" |
| Unattended: where it still waits | `references/unattended.md`, "The limits", "The checkpoints", "What no unattended run does", "A stop that waits" and "The stops of `researcher`" |
| The pivot: when, both starts, the user's own request, none in `revision` | SKILL.md "pivot", its introduction |
| Three to five alternatives, or fewer, `novelty`, two or three tested small | SKILL.md "pivot" items 3 to 5 |
| Who chooses, and the permission to pivot | SKILL.md "pivot" item 6; `references/unattended.md`, "The pivot" |
| `idea` writes the question and Frame runs again | SKILL.md "pivot" item 7 |
| Each claim beside its target at the checkpoints, and the three answers | `references/checkpoints.md`, "Each claim beside its target" and "The way back to `research`" |
| `research adopt` sets the targets before further work | SKILL.md "research adopt" item 4 and "targets" item 4 |
| The README holds the targets and the venue levels | SKILL.md "targets" items 1 and 2 |

## Glossary terms used

Each was read against its entry in `docs/glossary.md`: target, of a claim; venue level; early check; early test; level judge; pivot; setting, of `researcher`; opening, of the test data; campaign; approval, of an unattended run; list of choices, of `researcher`; builder, reviewer and stage, of `research`. Each is used in its entry's sense.

## Files

`git diff --numstat` and `wc -l`:

| File | Added | Removed | Lines now |
|---|---|---|---|
| `hubs/main/docs/figures/gen_figures.py` | 53 | 19 | 1556 |
| `hubs/main/docs/figures/researcher-lifecycle.svg` | 258 | 154 | 292 |
| `hubs/main/docs/AGENT-APPROACH.md` | 23 | 1 | 192 |

## Judgment calls

1. The settings and the pivot stand in a row of two frames, "THE SETTING AND THE PIVOT", in place of a longer note. The note keeps the sentence that a pivot is not drawn as an arrow, and why.
2. The six stage frames have widths of their own, 114 to 140, in place of 123.3 each, so that Frame and Compare wrap at 17 or 18 characters. The sum is unchanged.
3. The labels of Frame and Consolidate are split into boxes with their words kept. In Frame the dataset stands last, since the early check comes before it.
4. The legend's line on the solid box and the note's sentence on what a frame is name the setting and the pivot, since both would otherwise be false.
5. "They run on validation data" in Experiments is the general rule. The one exception, the first opening of a dataset added for a gap of the venue level (SKILL.md "research" item 15), is not shown.
6. The figure says "the count of methods you set". The paragraph gives the two default counts.
7. The paragraph says "I" and "my", as its page does, and the figure says "you", as its labels did.

## Reader-visible changes

| Place | Before | After |
|---|---|---|
| Frame | One box | Five boxes: "The questions, the limits and the cluster's facts"; "Each claim's target, approved by you"; "The venue level of each paper: what its venue asks for"; "The early check against that level by the level judge"; "The dataset" |
| Build | One box | "Before any other piece: the early test of each claim" and "It tries the claim's riskiest assumption" above the old box |
| Baseline, Experiments | One box each | "They run on validation data" added to each |
| Compare | "Each result against the baseline, with a diagnosis" | "Each result against the baseline and its claim's target, with a diagnosis"; "The final comparison: test data opened once per claim"; "Then the level judge: the results against the venue level" |
| Consolidate | One box | Two boxes, the same words |
| Ways back | Three | "a gap of the venue level", to Experiments, added |
| Below the stages | Nothing | The row "THE SETTING AND THE PIVOT" with its two frames |
| `manuscript` | Six boxes | "Each checkpoint: each claim beside its target" and "A claim would drop below its target: you can go back to research" added |
| `revision` | Three boxes | "Each checkpoint: each claim beside its target, and you can go back to research" added |
| README box of `research` | "the working state a new session resumes from, and the results" | "the targets, the venue levels, the working state a new session resumes from, and the results" |
| Note | "A research question cause in Compare reopens idea." | Removed. Added: `research adopt` sets the targets first when the project has none, what a target is, who the level judge is, and why a pivot is not drawn as an arrow |
| Legend, solid box | "a part of the mode, the stage or the README named above it" | "a part of the mode, the stage, the setting, the pivot or the README named above it" |
| `AGENT-APPROACH.md`, line 138 | One paragraph of six sentences | Twelve paragraphs that hold those six sentences word for word and the new facts |

## Wrong or impossible in the brief

- Nothing in the brief was impossible.
- The brief does not list one old sentence that is too wide: "Every mode leaves what the next session needs in the project's `README.md`". `novelty` writes no README (SKILL.md "novelty"; the figure's note says so), and `integrity` and `manuscript` keep their run's state in `state.json` of the run folder (SKILL.md Steps 3). The sentence was already too wide before this plan and none of the new facts changes it, so it stands word for word, and whether to narrow it is the orchestrator's to rule.
