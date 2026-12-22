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
23	1	hubs/main/docs/AGENT-APPROACH.md
53	19	hubs/main/docs/figures/gen_figures.py
258	154	hubs/main/docs/figures/researcher-lifecycle.svg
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
