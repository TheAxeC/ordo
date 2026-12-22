# Landing of step 2a

Roadmap entry 32 (researcher keeps a project at the level of its claims). Plan step 3 of 5: the figure in the research hub (step 2a). Next: step 3, the seven runs of the gate.

## Open items

- Open item A (2026-12-22), raised by the brief check of step 2a, kind 1 (outside this repository). The README of the research hub describes `researcher` as it was before this entry. Its section on what a project's README holds says that `## Constraints and limits` holds "what counts as good enough" and "the setting (manual or automatic)", and that a result is held against "what was set as good enough". Now each claim has a target under the research questions, and there is a third setting. A person who sets up a project from that page looks for the wrong thing in the wrong place. Your permission for step 2a covers three other files, so the README is not changed.
  - A. The two lines are brought to the new text in the commit of step 2a, which then holds four files. For it: the hub describes one skill in one way. Against it: the installed skills are still the version before this entry, so the README is ahead of them until you pin a new version. The figure of step 2a is ahead of them in the same way.
  - B. The two lines wait until you pin a new version. For it: the README matches the installed skill at every moment. Against it: nothing reminds anyone to change it, and the figure and the README disagree until then.
  - Recommended: A, since the figure and the page beside it already move now. The lazy option is B.

- Open item B (2026-12-22), raised by the brief check of step 3. When you keep your sketch inside the new project's folder, as in `/researcher full my-project my-project/sketch.md`, the skill takes the folder for a project already underway, because it holds a file that `researcher` did not write. The run then goes to `research adopt`, which looks for finished stages in place of starting at Frame. The rule was there before this entry.
  - A. The sketch file the call names no longer counts as a file of a project underway. For it: the most natural place for the file works. Against it: it is a change of `researcher` outside this entry's goal, so it needs a small roadmap entry of its own.
  - B. It stays, and the sketch is kept beside the folder. For it: no work. Against it: nobody learns this before the run goes the wrong way.
  - Recommended: A. The lazy option is B.

The user's reading of the figure and of the paragraphs beside it, the step's check, is open and holds no step.

## The check of Steps 1

The builder and both reviewers had each ended with its completion notice, and the runner's agent listing showed none of them.

## NOT DONE

- The user has not yet read the figure.
- The commit in `research-hub` is not pushed.

## What landed

Commit 6787a3336 on the main branch of `research-hub`, 3 files changed, 350 insertions(+), 174 deletions(-): `hubs/main/docs/figures/researcher-lifecycle.svg`, `hubs/main/docs/figures/gen_figures.py` (inside `researcher_lifecycle_svg` only) and `hubs/main/docs/AGENT-APPROACH.md`. The other uncommitted changes of that repository stand as they stood.

- The figure shows, at Frame, each claim's target, the venue level and the early check; at Build, the early test first; at Baseline and Experiments, the validation data; at Compare, the final comparison and the level judge, with the way back for a gap of the venue level.
- A row of its own shows the three settings with where each waits, and the pivot.
- `manuscript` and `revision` show each claim beside its target.
- The page says the same in short paragraphs. Every old sentence stands as it was.

## What was found

- The first review found four Spec findings and one Standards finding, closed in round 1.
- The run over round 1 found five findings, fixed at landing. No reviewer has read those fixes.
- Each finding stands under the Closed heading of `agents/reviews/2a-refuter.md`.
- An old sentence of the page, "Every mode leaves what the next session needs in the project's `README.md`", is wider than the skill: `novelty` writes no README, and `integrity` and `manuscript` keep the state of a run in its own folder. It was left word for word, as the brief asks.
- The page's sentence that Baseline and Experiments run on validation data leaves out one case: the first opening of the test data of a dataset added for a gap of the venue level.

## Verification

In `research-hub`, `python3 hubs/main/docs/figures/gen_figures.py` exits 0, and `git status --short` before and after the commit differs in none of the user's own changes. `LC_ALL=C grep -n '[^ -~]'` over the three files prints nothing.

On Ordo's main, `land.sh` printed:

```
nothing to copy: da1b071746942dbec67da14436497bf09f880fcf..32-researcher-keeps-a-project-at-the-level-of-its-claims-2a holds no commit
checks: 17 commands passed
```

## Usage

The first report did not pass its bar. The fixes at landing are the five above.

- builder a2bb442a5183df428 542509 tokens, 44 tool uses, 6.0 minutes (first build 255199, 37, 4.1; round 1 287310, 7, 1.9).
- brief check a0252051e164b5306 215145 tokens, 30 tool uses, 2.8 minutes.
- reviewer af52d0387263a202a 187498 tokens, 25 tool uses, 2.2 minutes.
- reviewer over round 1 acc8aca32a33a632a 164502 tokens, 30 tool uses, 1.9 minutes.

## Next

Step 3.
