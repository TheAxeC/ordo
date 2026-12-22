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
| Built first | Build, "Before any other piece: the early test of each claim", and paragraph 5 |
| Venue level and its judge | Frame, boxes 3 and 4, Compare, box 3, and paragraphs 3, 4 and 7 |
| Data | Baseline and Experiments, "They run on validation data", Compare, box 2, and paragraph 5 |
| A missed target | The four ways back from Compare, and paragraphs 6 and 7 |
| When it waits | The frame "The setting, asked at Frame", and paragraphs 8 to 12 |
| The claims in the paper | The last boxes of `manuscript` and `revision`, and paragraph 15 |
| `research adopt` | The note, and paragraph 16 |
| Main claim false | The frame "A pivot: another research question", and paragraphs 13 and 14 |
| Running alone | Boxes 4 to 6 of the setting's frame, and paragraphs 10 to 12 |
| The generator's run | Exit 0 and three files, below |

## DONE / NOT DONE

| Item | State | Proof |
|---|---|---|
| 1. The figure | DONE | Checks 1 and 4 |
| 2. The paragraph | DONE | Sixteen paragraphs, each one line; every old sentence stands word for word |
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

Check 4, the image `/private/tmp/claude-502/s/127026045164/scratchpad/b2a/round1.png`, read whole:

- `novelty` and `idea`: as before.
- Frame: five boxes, of one to three lines.
- Build: three boxes, of four, four and five lines. The five-line box is the old label, unchanged.
- Baseline and Experiments: two boxes each.
- Compare: three boxes, of five, four and four lines.
- Consolidate: the old label as two boxes.
- The ways back: four dotted lines. "a method cause" and "a gap of the venue level" both end at Experiments on one arrowhead, and the longer label ends before the line down from Compare.
- The setting: six boxes across the frame, of one to three lines.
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
| `hubs/main/docs/figures/gen_figures.py` | 55 | 19 | 1558 |
| `hubs/main/docs/figures/researcher-lifecycle.svg` | 262 | 154 | 296 |
| `hubs/main/docs/AGENT-APPROACH.md` | 31 | 1 | 200 |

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
| `AGENT-APPROACH.md`, line 138 | One paragraph of six sentences | Sixteen paragraphs that hold those six sentences word for word and the new facts |

## Wrong or impossible in the brief

- Nothing in the brief was impossible.
- The brief does not list one old sentence that is too wide: "Every mode leaves what the next session needs in the project's `README.md`". `novelty` writes no README (SKILL.md "novelty"; the figure's note says so), and `integrity` and `manuscript` keep their run's state in `state.json` of the run folder (SKILL.md Steps 3). The sentence was already too wide before this plan and none of the new facts changes it, so it stands word for word, and whether to narrow it is the orchestrator's to rule.

## Repair round 1

Every point of the round is done. The six old sentences stand word for word, and the figure was rendered and read whole again: `/private/tmp/claude-502/s/127026045164/scratchpad/b2a/round1.png`. The parts above state the files as they stand after this round.

### 1. Spec 1, what the run never submits

- Before: "It submits nothing."
- After: "It submits its own jobs, and never a paper, a dataset or a form."
- Source: `references/unattended.md`, "What no unattended run does" and "The limits".

### 2. Spec 2, the early check

- Before: "Before the dataset is chosen, the level judge makes an early check against it."
- After: "Before the dataset is chosen, the level judge makes an early check against the venue level."

### 3. Spec 3, the waits

- The early check, a new paragraph: "When the early check finds that the contribution or the difference does not meet what the venue asks for, the work stops for me before anything is built. I then strengthen the idea, take another venue or go on with the shortfall written in the README." Source: SKILL.md "targets" item 3.
- Under unattended, that stop is part of the approval, so its paragraph gained: "It also holds my answer to each shortfall of the early check." Source: `references/unattended.md`, "The one approval".
- Compare, before: "When every claim a paper reports has reached its target, the level judge reads the results against the venue level. A gap it finds that more experiments can close also goes back to Experiments."
- Compare, after, a paragraph of its own: "When every claim a paper reports has reached its target, the level judge reads the results against the venue level and names each gap, which is what a reviewer of the venue would miss. A gap that more experiments can close goes back to Experiments, and the level judge then reads the results a second time. A gap that no experiment can close, or that is left after the second reading, stops the work for me. I then ask for more experiments, take another venue, change the research question or go on with the gap named in the README." Source: SKILL.md "research" item 15, and the row "A gap in the venue level" of its Stops.
- The setting, before: "One setting, asked at Frame, decides when the skill waits for me: manual, automatic or unattended."
- The setting, after: "One setting, asked at Frame, decides what the skill does by itself and where it waits for me: manual, automatic or unattended."
- A new paragraph: "Some stops hold under every setting. Among them are a shortfall the early check finds, a gap of the venue level that experiments do not close, a supporting claim shown false and test data that would have to be opened again. A main claim is one the paper is about, and a supporting claim adds to a main claim." Sources: those above, and `references/targets.md`, "A claim below its target", "Validation data and the final comparison" and "The target of a claim".
- The figure, a new box: "every setting: stops at an early check not met, a gap left open, a supporting claim shown false and test data to be opened again".
- The figure, the unattended box, so that the two do not repeat each other. Before: "unattended still waits where the level or the integrity is at risk, at a limit and for a fact only you have". After: "unattended still waits where a claim would drop below its target or an integrity check keeps failing, at a limit and for a fact only you have".

### 4. Spec 4, the terms

- The lead and the guarantee, before: "its wording, the lead or the guarantee it needs, the result that would show it false and the evidence that will confirm it."
- After: "its wording, what it needs, the result that would show it false and the evidence that will confirm it. What it needs is a lead, the margin on the metric by which it must beat the baseline, the method it is compared with. A claim that is proved needs a guarantee in its place, the statement the proof must establish."
- The limits, before: "the venues, the limits and whether the run may change the research question."
- After: "the venues, the limits on storage, compute, time and access, and whether the run may change the research question."
- A limit reached, before: "It also waits when a limit is reached and when it needs a fact only I have."
- After: "It also waits when its next job would pass a limit and when it needs a fact only I have, such as the funding."
- The jobs, before: "Both also wait for me at the choice of the dataset, after submitting jobs and at each checkpoint of `manuscript` and `revision`, the stop after each of their stages."
- After: "Manual and automatic also wait for me at the choice of the dataset and after submitting jobs, which are the runs on the cluster, or on my own computer when there is no cluster. In `manuscript` and `revision`, both wait at each checkpoint, the stop after each stage."

### 5. Standards 1, the two long sentences

- Automatic, before: "Under automatic, it tries methods by itself until the claim reaches its target, and stops for me after 3 methods in a row that bring the claim no closer or after 10 in total, two counts I can change."
- After: "Under automatic, it tries methods by itself until the claim reaches its target. It stops for me after 3 methods in a row that bring the claim no closer, or after 10 in total, and I can change both counts."
- The pivot, before: "It can start at any stage of `research`, once a main claim proves false or a diagnosis names its research question as the cause of a result that falls short: by itself under automatic and unattended, on my word under manual. I can also ask for one. `revision` runs no pivot."
- After: "It can start at any stage of `research`, once a main claim proves false or a diagnosis names its research question as the cause of a result that falls short. Under automatic and unattended, the skill starts the pivot by itself, and under manual the pivot waits for my word. I can also ask for one, except in `revision`, which runs no pivot."

### 6. The paragraphs read again

There are sixteen, none of more than four sentences. The early check's outcome, the level judge's reading of the results, the waits of manual and automatic, and the stops of every setting each have a paragraph of their own.

### The checks

```text
python3 hubs/main/docs/figures/gen_figures.py
exit 0
git status --short
 M hubs/main/docs/AGENT-APPROACH.md
 M hubs/main/docs/figures/gen_figures.py
 M hubs/main/docs/figures/researcher-lifecycle.svg
```

- The search for a character outside ASCII over the three files printed nothing.
- The character-set check over this report printed nothing and exited 0.
- In the image, the setting's frame holds six boxes and every other frame is as described above. No text is cut, overlaps, or leaves its box or the figure.
