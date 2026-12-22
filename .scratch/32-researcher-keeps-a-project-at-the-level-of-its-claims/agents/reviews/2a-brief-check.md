# Step 2a brief check (on main at 1663fe18; hub clone at e826e7866)

The report of the fresh agent of the `spec` skill's "Steps / The brief check", on `agents/briefs/2a.md`. Nothing was changed in either tree. The generator was run only on a copy of the clone in the scratch folder, since deleted. "SKILL" below is `skills/academic/researcher/SKILL.md`.

The findings that matter most:
- The brief leaves out what step 2 changed in `manuscript` and `revision` (check 2).
- It leaves out the final comparison on test data (check 3).
- It gives an incomplete trigger for the pivot (check 3).
- It does not name the hub's own rule on editing `AGENT-APPROACH.md` (check 4).

## 1. Names

- `researcher_lifecycle_svg`, `researcher-lifecycle.svg`: `grep -rnI -i 'researcher-lifecycle\|researcher_lifecycle' .` in the clone.
  - `gen_figures.py:9` (head comment, the list of figures by document) and `gen_figures.py:1511` (the output list). Both lie outside lines 1281-1338. Neither is made false, since the name and the document stay.
  - `AGENT-APPROACH.md:140`, the image line. Its alt text stays true.
- The same names in Ordo: `git grep -nI 'researcher-lifecycle\|researcher_lifecycle'`.
  - Hits in the ledger and its archive, `docs/roadmap.md:26-27`, and `docs/figures/gen_figures.py:1422` and `:2701` (Ordo's own figure). None is made false.
- The modes and settings the figure describes: `git grep -n -I -i 'good enough\|good-enough\|reopens idea\|automatic setting\|manual setting\|unattended' HEAD -- hubs/main/docs README.md CLAUDE.md agent-config/rules` in the clone.
  - `README.md:69`: "`## Constraints and limits`: what counts as good enough, the limits on storage, compute, time and access, and the setting (manual or automatic) with its count of methods."
  - `README.md:71`: "... whether it beats the baseline and reaches what was set as good enough."
  - `gen_figures.py:1329` and `researcher-lifecycle.svg:178`, inside the step's paths.
  - The other hits are about the plan loop or `run_all.sh` and stay true.
- `gen_figures.py:1134`, the one-line entry of `researcher` in the figure of all skills, "takes an idea to results and a paper": stays true.
- `projects/ideas/cr-geometry-kspace/project.yml:23`: "starting at Frame (good-enough levels, ...)". It is a project's own next action in the old term, and this step does not make it false.

Findings:
- 1a. The hub's `README.md:69` and `:71` describe the README layout with "what counts as good enough" and two settings. Steps 1 and 2 made both lines false, not this step. The brief does not mention them. The ruling "The commit in the research hub" limits the commit to the figure, `gen_figures.py` and `AGENT-APPROACH.md` alone, so the builder cannot fix them. They need the user's word to join this step, or a booking elsewhere. `README.md` is not in the sparse checkout.

## 2. The step line

- "`researcher_lifecycle_svg` of `gen_figures.py`, the figure it writes": "What to build" 1.
- "the text of `AGENT-APPROACH.md` beside it": item 2.
- "brought to the text steps 1 and 2 landed": items 1 and 2, in part (finding 2a).
- "with no other figure changed": item 3, and Verify 2.
- "a commit of its own in that repository": no requirement of the builder. "Decisions" 1 leaves it to the landing, which fits the rule that a builder makes no commit.
- "the check: the user reads the redrawn figure and accepts it": Verify 4 covers the builder's own look.

Findings:
- 2a. One half of what step 2 landed has no requirement: each claim beside its target in `manuscript` and `revision`, and the way back to `research`.
  - SKILL, "manuscript" item 1: "Each checkpoint shows each claim beside its target, and offers the way back to `research` where a claim would drop below its target". The same is in "revision" items 2 and 3, `references/checkpoints.md` and ADR 0066.
  - The plan's Goal says "`revision` and the checkpoints of `manuscript` show each claim beside its target".
  - `grep -n -i 'checkpoint\|beside its target\|way back' <brief>` finds no line.
  - The brief's bullet "the other modes stay, apart from a fact the skill's text now makes false" steers the builder away from it, since the present boxes are incomplete and not false.
  - Ordo's `researcher_lifecycle`, the wording model, leaves it out too.
- 2b. The targets of a project that has none have no requirement ("research adopt" item 4, "targets" item 4, ruling D9).
  - The present note says "research adopt continues a project underway from the first stage not done".
  - The text now has adopt set the targets first. The work then goes on from the stage that stood, or from Compare when that stage is later and a claim has not reached its target or no venue-level comparison stands.

## 3. Premises

Commands rerun:
- `wc -l hubs/main/docs/figures/gen_figures.py`: 1522. Matches.
- `grep -n 'def researcher_lifecycle_svg'`: 1281. Matches. The function ends at 1336 and the next section starts at 1339, so the range 1281-1338 holds.
- `grep -n 'FIG_W, FIG_PAD'`: `951:FIG_W, FIG_PAD = 900, 25`. Matches. Computed from the module: frame width 123.33, 15 characters per line. Matches.
- `python3 hubs/main/docs/figures/gen_figures.py` on a copy: 18 "wrote" lines, exit 0, `git status --short` empty. Matches.
- `grep -n -i researcher hubs/main/docs/AGENT-APPROACH.md`: lines 124, 138, 140 and 152. Line 152 holds "researchers", not the skill. Matches.
- `LC_ALL=C grep -n '[^ -~]'` over the generator and the page: nothing. Matches.
- `grep -n 'def researcher_lifecycle' docs/figures/gen_figures.py` in Ordo: line 1422. Matches.
- Titles of ADRs 0065 and 0066: match, apart from a comma left out of 0066's title.

Statements about the skill, read against its text:
- Target at Frame ("research" item 4, "targets" item 1): right. Two parts, "Confirmed on" and the data of the early test, are filled at the dataset choice (item 5).
- Venue level and early check ("targets" items 2 and 3): right. The early check comes before the dataset is chosen, and the level judge makes it.
- Early test first in Build: right. It is item 9.
- Results read against the target (item 13), level judge (item 15): right, but incomplete (3a).
- Three settings (item 4): right.
- Pivot: incomplete (3b).
- ADR 0053 for the six stages, ADR 0055 for `revision`: right.

Findings:
- 3a. The brief never mentions the final comparison on test data. `grep -n -i 'test data\|final comparison' <brief>` finds no line.
  - `references/targets.md`, "Validation data and the final comparison": validation data decides between methods. Once a claim's validation result reaches its target, the test data is opened once per claim, for the baseline and the one fixed method, in Compare.
  - The level judge runs only "Once every claim a paper reports has reached its target" (item 15), so after that comparison.
  - A figure built from the brief says jobs run on validation data, and then that Compare judges the claims. A reader concludes that claims are settled on validation data, which is false.
- 3b. "a pivot starts from any stage once a main claim is shown false" leaves out part of the trigger. SKILL, "pivot", also gives:
  - the start when a diagnosis names the research question of a main claim. This is the case the present note calls "A research question cause", so the builder could drop it as gone;
  - under manual, the start on the user's word; under automatic and unattended, by itself;
  - the user's own request at two stops, or in a call of `research` on a finished project;
  - no pivot in `revision`, and none for a supporting claim.
- 3c. The brief does not say who chooses the alternative or what happens before that. Three to five alternatives are drawn, checked with `novelty` and the strongest tested small. The user then chooses under manual and automatic. An unattended run chooses only with the permission to pivot, and only at or above the original target. `idea` then writes the question, and Frame runs again.
- 3d. "Baseline and Experiments say that their jobs run on validation data, unless the skill's text says otherwise" leaves open what the text settles.
  - Baseline: validation data (item 11).
  - Experiments: validation data, with one exception, the first opening of a dataset added for a gap of the venue level (item 12).
- 3e. "the gap of the venue level that sends the work to Experiments" is right for a gap more experiments can supply. A gap that needs data the project does not hold goes first to Frame's choice of the dataset (item 15).
- 3f. The present box of Frame names "the cluster's facts", which Frame still asks (item 4). The brief's list for Frame leaves them out, so the builder could drop a fact that holds.

## 4. Cases and checks

- Case 1 (target in Frame): consistent.
- Case 2 (early test in Build): consistent.
- Case 3 (pivot): consistent.
- Case 4 (unattended setting, one approval, two ends): consistent.
- Case 5 (generator and `git status`): consistent.
- No case asks the builder to check or explain a place the step does not change.
- Verify 1 to 6: consistent. `rsvg-convert` is at `/opt/homebrew/bin/rsvg-convert`, and the command of Verify 4 worked on the clone's figure with the output in the scratch folder.

Findings:
- 4a. Item 2 against the prose standard, section D: "Paragraphs cover one idea and stay under roughly four sentences". The present paragraph has 140 words and six sentences (`sed -n 138p ... | wc -w`). Item 2 adds seven topics, each explained at first use, and allows at most two paragraphs. The two cannot both hold. The brief should allow as many paragraphs as the ideas need, each one source line.
- 4b. The hub holds a rule for this page that the brief does not name: `agent-config/memory/workspace-research-hub/feedback-keep-his-wording-in-his-docs.md`, read with `git show HEAD:<path>` in the clone.
  - It says: "edit a sentence of his only when a fact in it is wrong now, or he asks", and for a figure's labels "change a description to fit the facts, keep the name".
  - The brief says only that the paragraph "keeps what still holds", which allows a full rewrite of true sentences. The brief should say that a sentence still true stays word for word.
- 4c. Item 1 asks that no text overlap a line, and item 3 forbids changing a helper's output for another figure. The wording of Ordo's figure breaks the first.
  - `_lanes_figure` starts a way-back label 8 units right of the target frame's centre. The line down from Compare is 145.3 units from the centre of Experiments. About 25 characters fit, judged from the drawn width of "a method cause".
  - Ordo's label "a method cause, or a gap of the level" has 37 characters and would cross that line.
  - "a gap of the venue level" (24 characters) as a second entry `(4, 3, ...)` just fits. The brief should say so, since it names Ordo's wording as the model.

## 5. The question

- Case 1: yes, it could pass without the goal. A Frame box can name the target while nothing says results are read against it.
- Case 2: no, for its own fact.
- Case 3: yes. It passes with the incomplete trigger of 3b.
- Case 4: yes. It passes without saying where the unattended run waits. The settings bullet of item 1 asks for that, so the brief as a whole covers it.
- Case 5: yes, by nature. It checks files, not content.
- The step line's check, "the user reads the redrawn figure and accepts it": yes for the paragraph. The step changes the text of `AGENT-APPROACH.md` too, and this check reads only the figure.
- Item 1, the figure: yes. Every bullet can be met with no final comparison (3a), no claims beside their targets in `manuscript` and `revision` (2a), and a wrong account of `research adopt` (2b).
- Item 2, the paragraph: yes, for the same reasons, since its list of topics has the same gaps.
- Item 3, nothing else changed: not a check of the goal.

Findings:
- 5a. No case covers the venue level, the level judge, the reading of results against the target, the ways back from Compare, or the manual and automatic settings. All are in "What to build". A reader-case for each would close this.
- 5b. No case covers the facts of 2a, 2b and 3a.
- 5c. The user's check should name the paragraph beside the figure. The plan's step line belongs to the orchestrator, so this is a point for the landing report.

## 6. Implied inputs

- The oculus vocabulary, `~/workspace/oculus/config/catalogs/vocab.yml`, or the repository `OCULUS_DIR` names: missing from "Cases" and from "What is on the tree".
  - The generator reads it from outside the clone for the chip colours. It exists today.
  - With `OCULUS_DIR=/nonexistent` the run prints "gen_figures: no /nonexistent/config/catalogs/vocab.yml; set OCULUS_DIR to oculus's repository" and exits 1.
  - Expected result: the builder reads it and never changes it. If it has changed since the check, other figures can change too, and the builder reports that instead of keeping those files.
- The hub's registries under the clone, which other figures are drawn from: covered by the unchanged run that prints no status.
- The hub's main moving past `e826e7866` before landing: missing. The step's figure takes nothing from the registries, so the risk is a conflict in the three files. Expected result: the landing regenerates on the hub's then-current main and checks that only the three files differ.
- A word longer than the 15 characters of a frame's box: covered by "No text is cut, overlaps ... or leaves its box" and Verify 4. `wrap` never splits a word, so such a word would leave its box.

Findings:
- 6a. The dependency on oculus's `vocab.yml`, with its expected result.
- 6b. The state of the hub's main at landing. This is for the orchestrator, not the builder.

## 7. ADRs

Read: the decisions of 0052 to 0057, 0060, 0065 and 0066, and the title and status line of every other record. Named by the brief: 0053, 0055, 0065, 0066.

- 0065, touches: "Each claim has a target the user approves at Frame"; "Validation data decides between methods. The test data is opened once per claim, for the final comparison, after the method is fixed"; "A pivot starts from any stage, once the evidence shows a main claim false or the diagnosis names the research question."
- 0066, touches: "`researcher` has a third setting, unattended, for `research`, `full`, `manuscript`, `integrity` and `revision`"; "the existing checkpoints of `manuscript` also show each claim as the paper states it beside its target, and offer the way back to `research`".
- 0053, touches: "It goes through six named stages". Superseded in part by 0056, 0057, 0065 and 0066.
- 0055, touches: "Each comment that needs results work is one campaign of the project's Experiments stage".
- 0052, touches the `manuscript` frame. Superseded by 0066 in the point of 2a. Not named.
- 0054, touches the note's sentence on reopening `idea`. Its sentence "The Compare stage of `research` can reopen it" is superseded by 0065, "now a pivot from any stage". Not named.
- 0057, touches the row on the project's README: "A project's `README.md` holds, in this order: ...". Superseded by 0065 in what a result reaches. Not named.
- 0056, on the one job submitted before its review: no part of the figure shows it. Does not touch.
- 0060, "one engine draws Ordo's figures and every documented repository's diagrams": the hub's figures use the hub's own drawing code and the hub is not documented by `handbook`. Does not touch, though its title says "draws every figure".
- Every other record concerns the plan skills, `paper`, `writing`, `grant` and other skills. By title and status line, none touches the step.

Findings:
- 7a. The brief's pivot premise is narrower than ADR 0065's sentence, which adds "or the diagnosis names the research question" (3b).
- 7b. The brief's instruction for the other modes works against the last quoted sentence of ADR 0066 (2a).
- 7c. ADRs 0052, 0054 and 0057 touch the step and are not named.

## 8. Dictated text

The brief dictates no text for the generator, the figure or the page. `grep -n '"' <brief>` shows only section names, quotes of present text, and one dictated line for the report:

- "Everything in the brief is done": brief line 117. Holds.

Findings: none.

## Declined to judge

- Whether the hub's `README.md:69` and `:71` are fixed in this step: the ruling limits the commit to three files, so it is the user's call.
- Whether the redrawn figure reads well and fits: it does not exist yet, and the user judges it.
- Whether the owner's checkout of the hub matches the clone's base or holds edits to the three files: that folder was not to be read.
- Whether the chips' project stages are right for each mode: the brief keeps them, and they are oculus's vocabulary and not the skill's text.
- Whether the step's Ordo worktree matches the brief: `git worktree list` shows only main and the pinned stable worktree, so it does not exist yet.

Agent usage: a0252051e164b5306, claude-opus-5-6, 215145 tokens, 30 tool uses, 2.8 minutes.

## Closed (the session's change to the brief for every finding above, and each dictated line added after the check, made before the preparation commit)

- 1a: outside the step, since the ruling limits the commit to three files. Booked as an open item in the state file, for the user.
- 2a: a bullet under "What is on the tree", one in item 1 of "What to build", one in item 2, and a case.
- 2b: a bullet under "What is on the tree", one in item 1, and a case.
- 3a: a bullet under "What is on the tree", the Compare bullet of item 1, item 2, and a case.
- 3b, 3c and 7a: the pivot's bullets under "What is on the tree", the pivot bullet of item 1, and its case.
- 3d: item 1 says that Baseline and Experiments run on validation data. The exception, the first opening of a dataset added for a gap, is left to the skill's text, since the figure holds short phrases.
- 3e: the way back to Experiments stays as the usual case, and the figure does not draw the exception.
- 3f: "the cluster's facts" stands in the Frame bullet of item 1.
- 4a: item 2 asks for as many paragraphs as there are ideas.
- 4b: the hub's page on its owner's wording is named under "What is on the tree", and items 1 and 2 keep what is still true word for word.
- 4c: item 1 gives the gap a way back of its own, with the room its label has.
- 5a and 5b: seven cases added.
- 5c: the landing report asks the user to read the paragraph beside the figure.
- 6a: the vocabulary stands under "What is on the tree", and the cases say what a change of it means.
- 6b: for the landing, which runs the generator again on the hub's main as it then stands.
- 7b: closed with 2a.
- 7c: ADRs 0052, 0054 and 0057 named under "What is on the tree".
- No dictated line was added.
