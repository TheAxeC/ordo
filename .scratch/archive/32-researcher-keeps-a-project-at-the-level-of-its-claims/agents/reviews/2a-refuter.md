# Step 2a refuter report (on /Users/axelfaes/workspace/ordo/.agents/worktrees/32-researcher-keeps-a-project-at-the-level-of-its-claims-2a-hub, base e826e7866)

A page this report cites (the rules file, a standard, a skill's text) is named with its section, never with a line number, since a page's lines move and a section's name does not. A finding in code keeps its `file:line`.

The report is written in the rules file's character set. A character outside it in a quoted line is written by its name in angle brackets, such as `<tab>` or `<em dash>`.

## Verification (rerun by the reviewer)

```
1. python3 hubs/main/docs/figures/gen_figures.py   (run on a copy of the clone in scratchpad/r2a/copy)
exit 0
   diff -r -x .git <the copy> <the clone>
(no output: every file of the copy equals the clone's, the regenerated figures included)
2. git status --short   (in the clone)
 M hubs/main/docs/AGENT-APPROACH.md
 M hubs/main/docs/figures/gen_figures.py
 M hubs/main/docs/figures/researcher-lifecycle.svg
3. printf ... | xargs -0 env LC_ALL=C grep -n '[^ -~]'   (the three files)
(no output)
4. rsvg-convert -w 1800 -o fig.png hubs/main/docs/figures/researcher-lifecycle.svg
PNG image data, 1800 x 3406; opened in three parts and read whole
5. the character-set check over 2a-report.md
(no output) exit 0
6. read by hand, see "Standards"

Quoted by the report:
git diff --numstat e826e7866
23 <tab> 1 <tab> hubs/main/docs/AGENT-APPROACH.md
53 <tab> 19 <tab> hubs/main/docs/figures/gen_figures.py
258 <tab> 154 <tab> hubs/main/docs/figures/researcher-lifecycle.svg
wc -l
1556 gen_figures.py, 292 researcher-lifecycle.svg, 192 AGENT-APPROACH.md
```

- The six old sentences of line 138 were compared with the new page by a string search: all six stand word for word.
- Frames looked at: `novelty`, `idea`, the six stages, the ways back, the setting, the pivot, `manuscript`, `revision`, the two README frames, the note and the legend. No text is cut, overlaps a text or a line in a way that hides it, or leaves its box or the figure. The two ways back to Experiments share one arrowhead, and both labels are readable.

## Verdicts

Items of the brief's "What to build", in its numbering:

- 1: holds. Each bullet of the item was found in the rendered figure and read against the skill's text, and no new label is false.
- 2: violated, Spec 1, 2, 3 and 4. Each fact the item lists is present and every old sentence stands. One new sentence is false as worded, one points at the wrong thing, one list of waits is incomplete, and several terms are not explained where they first stand.
- 3: holds. Three files changed, the generator's diff lies inside `researcher_lifecycle_svg`, no other figure differs, and no other line of `AGENT-APPROACH.md` changed.

Cases of the brief's "Cases":

- Where a claim's target is set: met, Frame, "Each claim's target, approved by you", and the paragraph that opens "At Frame".
- What is built first: met, Build, "Before any other piece: the early test of each claim".
- What the venue asks and who checks it: met, Frame, boxes 3 and 4, and Compare, box 3.
- Which data decides: met, Baseline and Experiments, "They run on validation data", and Compare, box 2.
- What happens to a result that misses its target: met, the four ways back from Compare.
- When the skill waits: partial. Manual and automatic are told apart, but the prose list of waits leaves out stops that hold under every setting, Spec 3.
- What protects a claim while the paper is written: met, the last boxes of `manuscript` and `revision`.
- What `research adopt` does first with no targets: met, the note and the last new paragraph.
- What happens when a main claim proves false: met, the pivot frame and its two paragraphs.
- Whether the skill can run alone: met, the last two boxes of the setting's frame and two paragraphs. The closing sentence on submission is Spec 1.
- The generator's run: met, exit 0 and the three files.

## 1. Spec

1. `AGENT-APPROACH.md`, the paragraph that opens "An unattended run still waits for me": "It submits nothing."
   - What is wrong: false as worded. An unattended run submits its own cluster jobs (`references/unattended.md`, "The jobs" and "The limits"). The skill's rule is that it does not "submit a paper, a dataset or a form, or send anything to a person" ("What no unattended run does"). Two paragraphs earlier the page uses the same verb for jobs: "after submitting jobs".
   - Failure scenario: a newcomer reads that the run submits nothing, concludes that it starts no jobs on the cluster, and approves it without thinking about the compute it can use.
   - A wording that holds: it submits no paper, dataset or form.
   - Verdict: item 2 violated.
2. `AGENT-APPROACH.md`, the paragraph that opens "Each paper gets a venue level": "Before the dataset is chosen, the level judge makes an early check against it."
   - What is wrong: the nearest noun before "it" is "the dataset", and the check is against the venue level (SKILL.md, "targets" item 3).
   - Failure scenario: a reader who does not know the skill takes the early check to be a check of the dataset.
   - Verdict: item 2 violated.
3. `AGENT-APPROACH.md`, the paragraph that opens "One setting, asked at Frame": "One setting, asked at Frame, decides when the skill waits for me" and "Both also wait for me at the choice of the dataset, after submitting jobs and at each checkpoint of `manuscript` and `revision`".
   - What is wrong: the list reads as whole, and it leaves out stops that the skill raises whatever the setting.
     - A line of the early check not met (SKILL.md, "targets" item 3).
     - A gap of the venue level left after the second comparison, or one that no experiment can supply ("research" item 15).
     - A supporting claim shown false (`references/targets.md`, "A claim below its target").
   - The two paragraphs on the level judge do not say either that an early check can stop the work, or that a gap can end in a stop. The page says only that a gap "also goes back to Experiments".
   - Failure scenario: a reader who chose automatic expects no stop between the dataset and the count of methods. They learn nowhere on the page that a claim too small for its venue stops the run before anything is built, which is what the early check is for.
   - Verdict: item 2 violated, and the case "when the skill waits" partial.
4. `AGENT-APPROACH.md`, the new paragraphs: "the lead or the guarantee it needs", "the limits", "after submitting jobs".
   - What is wrong: the brief asks that each term the text brings in is explained where it first stands.
     - "the lead" comes before any mention of a baseline, and nothing says it is a lead over the baseline on the metric. "the guarantee" does not say that it is for a claim that is proved.
     - "the limits" stands with no word that they are storage, compute, time and access (SKILL.md, "research" item 4), and "when a limit is reached" then rests on it.
     - "jobs" stands with no word that they are the runs on the cluster.
   - Failure scenario: a reader who has never seen the skill cannot tell what a target asks of a claim, or which limit halts an unattended run.
   - Verdict: item 2 violated.

## 2. Proof

- none. Each command the report quotes was reproduced, and its counts are right.

## 3. Standards

1. `AGENT-APPROACH.md`, two sentences:
   - "It can start at any stage of `research`, once a main claim proves false or a diagnosis names its research question as the cause of a result that falls short: by itself under automatic and unattended, on my word under manual." (about 40 words)
   - "Under automatic, it tries methods by itself until the claim reaches its target, and stops for me after 3 methods in a row that bring the claim no closer or after 10 in total, two counts I can change." (about 39 words)
   - What is wrong: `prose-standard.md`, "E. Sentence shapes", asks for under roughly 20 words unless the mechanism needs more. Each of these joins two or three separate facts: when a pivot starts and who starts it; what automatic does, when it stops, and that the counts can change.
   - Failure scenario: a newcomer must hold the condition and both ways of starting at once, and can attach "by itself" to the result that falls short.
   - Verdict: none.

## 4. Behaviour

- none. The report's table of reader-visible changes matches the diff.

## Declined to judge

- The hub's `README.md` lines 69 and 71, and the old sentence "Every mode leaves what the next session needs in the project's `README.md`": known to the orchestrator.
- `projects/ideas/cr-geometry-kspace/project.yml:23` in the clone names "good-enough levels" as something Frame asks, which targets have replaced. It is a note of the owner's own project, outside the paths of this step, so whether to change it is the user's call.
- Whether the figure is accepted: the plan gives that check to the user.
- Whether the generator's output changes with a later vocabulary of oculus: only the vocabulary on disk now was used.

Reviewer usage: af52d0387263a202a, claude-opus-5-6, 187498 tokens, 25 tool uses, 2.2 minutes.

## Repair round 1, refuted

```
(clone = /Users/axelfaes/workspace/ordo/.agents/worktrees/32-researcher-keeps-a-project-at-the-level-of-its-claims-2a-hub)

1. python3 hubs/main/docs/figures/gen_figures.py   (run on a copy, /private/tmp/claude-502/s/127026045164/scratchpad/r2b/copy)
exit 0
   diff -r -x .git -x __pycache__ <the copy> <the clone>
same
2. git status --short   (in the clone)
 M hubs/main/docs/AGENT-APPROACH.md
 M hubs/main/docs/figures/gen_figures.py
 M hubs/main/docs/figures/researcher-lifecycle.svg
3. printf ... | xargs -0 env LC_ALL=C grep -n '[^ -~]'   (the three files)
(no output; xargs exit 1, grep found nothing)
4. rsvg-convert -w 1800 -o r2b/fig.png <copy>/hubs/main/docs/figures/researcher-lifecycle.svg
PNG image data, 1800 x 3530; opened in four parts and read whole
5. the character-set check over 2a-report.md
(no output) exit 0
6. read by hand, see Findings

Quoted by the report:
git diff --numstat e826e7866
31 <tab> 1 <tab> hubs/main/docs/AGENT-APPROACH.md
55 <tab> 19 <tab> hubs/main/docs/figures/gen_figures.py
262 <tab> 154 <tab> hubs/main/docs/figures/researcher-lifecycle.svg
wc -l
1558 gen_figures.py, 296 researcher-lifecycle.svg, 200 AGENT-APPROACH.md
```

- The six old sentences of the base's line 138 are each found word for word in the new page (string search).
- No paragraph of the section has more than four sentences.
- The delta of the generator is inside the setting's frame of `researcher_lifecycle_svg`: the unattended box reworded and one box added.
- Frames looked at: `novelty`, `idea`, the six stages, the ways back, the setting (six boxes), the pivot, `manuscript`, `revision`, the two README frames, the note and the legend. No text is cut, overlaps a text or a line, or leaves its box or the figure.

The six points of the round: 1 and 2 are closed. 6 is closed. 3 is closed as to which stops are named, with the defects of findings 2, 3 and 4 in the new wording. 4 is closed for the guarantee, the limits and the jobs; the sentence on the lead is finding 1. 5 is closed for the pivot and only partly for the automatic sentence, finding 5. No check was removed to close anything. The one rewrite beyond adding the new box is the unattended box, finding 2.

### Verdicts

Items of the brief's "What to build":

- 1: violated, Findings 2.
- 2: violated, Findings 1, 3 and 4.
- 3: holds. Three files changed, the generator's diff lies in `researcher_lifecycle_svg`, a rerun changes no other figure, and in `AGENT-APPROACH.md` only the old line 138 changed (numstat 31 added, 1 removed).

Cases of the brief's "Cases":

- Where a claim's target is set: met, Frame box 2 and the paragraph that opens "At Frame".
- What is built first: met, Build boxes 1 and 2 and the paragraph that opens "Build".
- What the venue asks and who checks it: met, Frame boxes 3 and 4, Compare box 3.
- Which data decides: met, Baseline and Experiments "They run on validation data", Compare box 2.
- What happens to a result that misses its target: met, the four ways back.
- When the skill waits: met, the manual and automatic boxes and their paragraphs are told apart, and the stops of every setting are named.
- What protects a claim while the paper is written: met, the last boxes of `manuscript` and `revision`.
- What `research adopt` does first: met, the note and the last paragraph.
- What happens when a main claim proves false: met, the pivot frame and its two paragraphs.
- Whether the skill can run alone: partial. The approval and the two ends are right; where the run still waits is stated wrongly in the figure, Findings 2.
- The generator's run: met, exit 0 and the three files.

### Findings

1. `hubs/main/docs/AGENT-APPROACH.md`, paragraph "At Frame": "What it needs is a lead, the margin on the metric by which it must beat the baseline, the method it is compared with."
   - What is wrong: two appositions are chained with commas, so the sentence reads as a list of three things a claim needs: a lead, a margin and a method. The last phrase is meant to define "baseline". Round point 4 asked for the lead to be explained in a few words.
   - It is also too wide: a claim with no baseline needs a value, not a lead (`references/targets.md`, "A claim with no baseline or no dataset": "reaches the value or the guarantee of its target"), and the next sentence excepts only proved claims.
   - Under: spec.
   - Failure scenario: a newcomer reads that each claim needs a lead, a margin and "the method it is compared with" as three separate items, and cannot tell that the baseline is that method.
   - A wording that holds: "What it needs is a lead over the baseline, the method it is compared with: the margin on the metric by which the claim must beat it."
   - Verdict: item 2 violated.

2. `hubs/main/docs/figures/gen_figures.py`, the unattended box of the setting's frame: "unattended still waits where a claim would drop below its target or an integrity check keeps failing, at a limit and for a fact only you have".
   - What is wrong: under unattended, a claim whose result falls below its target does not make the run wait. The run does what automatic does and tries to win the claim back, and it waits only at the count of methods or when a claim or target would have to change (`references/targets.md`, "A claim below its target"; `references/unattended.md`, the row "A claim below its target": "It tries to win the claim back ... before this stop is raised"). "would drop below its target" is true of a correction or comment at a paper checkpoint (`references/unattended.md`, "The checkpoints"), and the box does not say it speaks of the paper. The page's paragraph has it right: "a claim it cannot bring to its target".
   - The box before the round said "where the level or the integrity is at risk". The rewrite also narrows the integrity stops to a check that keeps failing, though a failure-mode block, a compliance block and a BLOCKED ethics verdict always wait ("The checkpoints", "A block").
   - Under: spec.
   - Failure scenario: a reader concludes that an unattended run halts at the first method that misses its target, directly under the boxes that say it goes on as automatic, which tries methods by itself.
   - A wording that holds: "where a claim cannot be brought to its target or the integrity of the work is at risk".
   - Verdict: item 1 violated; the case "can run alone" partial.

3. `AGENT-APPROACH.md`, the new paragraph: "When the early check finds that the contribution or the difference does not meet what the venue asks for, the work stops for me before anything is built."
   - What is wrong: too wide in two ways.
     - Only a line judged "not met" stops. "A line partly met is no stop" (SKILL.md, "targets" item 3). A partly met line also does not meet what the venue asks for, and the page never says there is a middle reading. "shortfall", used here and in the next two paragraphs, carries the same width.
     - "before anything is built" holds at Frame only. A new set of claims or a new venue approved after Frame gets its check "before the next brief is written" (same item), and on an adopted project code already exists.
   - Under: spec.
   - Failure scenario: a reader expects a stop whenever the judge finds the paper somewhat short of the venue, and expects no such stop once code exists. A run with a partly met line goes on, and a claim added later can stop it in Experiments.
   - A wording that holds: "When the early check finds that the contribution or the difference falls clearly short ('not met', as against 'partly met') of what the venue asks for, the work stops for me. At Frame this is before anything is built."
   - Verdict: item 2 violated.

4. `AGENT-APPROACH.md`, the paragraph on the level judge's comparison: "names each gap, which is what a reviewer of the venue would miss."
   - What is wrong: "what a reviewer would miss" reads as what the reviewer would overlook. SKILL.md, "research" item 15, means what the reviewer would find lacking ("at a line partly met or not met").
   - Under: spec.
   - Failure scenario: a newcomer takes a gap to be a weakness that reviewers will not notice, and so one that needs no action, then reads that it stops the work.
   - A wording that holds: "names each gap, something a reviewer of the venue would find missing."
   - Verdict: item 2 violated.

5. `AGENT-APPROACH.md`, sentences written or rewritten in this round that still join facts:
   - "It stops for me after 3 methods in a row that bring the claim no closer, or after 10 in total, and I can change both counts." (when it stops; that the counts can be changed)
   - "Manual and automatic also wait for me at the choice of the dataset and after submitting jobs, which are the runs on the cluster, or on my own computer when there is no cluster." (where they wait; what a job is; 34 words)
   - "When every claim a paper reports has reached its target, the level judge reads the results against the venue level and names each gap, which is what a reviewer of the venue would miss." (when the judge reads; what it names; what a gap is; 34 words)
   - What is wrong: round point 5 asked for sentences that hold one fact each, and `prose-standard.md`, "E. Sentence shapes", asks for under roughly 20 words unless the mechanism needs more.
   - Under: standards.
   - Failure scenario: a newcomer meets a definition inside the sentence that lists the waits and loses which clause it belongs to.
   - Verdict: none.

### Declined to judge

- "I then ask for more experiments" after "A gap that no experiment can close": it reads oddly, but the stop's row in SKILL.md "Stops" offers more campaigns as an answer.
- "Every mode leaves what the next session needs in the project's `README.md`", the hub's `README.md` and the owner's `project.yml`: known from the builder's report and the first review.
- The builder's own image at `b2a/round1.png`: not opened; the figure was rendered and read again instead.
- Whether the figure is accepted: the plan gives that check to the user.

Reviewer usage: acc8aca32a33a632a, claude-sonnet-5-6, 164502 tokens, 30 tool uses, 1.9 minutes.

## Closed

First run, closed by the builder in repair round 1 (`agents/briefs/2a-round-1.md`):

- Spec 1: the sentence says that the run submits its own jobs, and never a paper, a dataset or a form.
- Spec 2: the check is named as made against the venue level.
- Spec 3: the stops that hold under every setting have a paragraph and a box of the figure, and the stops after the early check and after the level judge's readings are described.
- Spec 4: the lead, the guarantee, the limits and the jobs are explained where they first stand.
- Standards 1: both sentences are split.

Run over round 1, closed by the session at landing, read by no reviewer:

- Finding 1: the sentence on the lead is three sentences, with the value a claim with no baseline needs.
- Finding 2: the figure's box says that an unattended run waits where a claim cannot be brought to its target or the integrity is at risk.
- Finding 3: the page names the three readings of the early check, says that only "not met" stops, and says "at Frame before anything is built".
- Finding 4: a gap is something a reviewer of the venue would find lacking.
- Finding 5: the three sentences are split.
