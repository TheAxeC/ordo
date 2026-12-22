# Targets, venue levels and what they are read against

The `research` mode of `researcher` holds each claim to its target and each paper to its venue level by this page, and the campaigns of `revision` hold each claim to its target by it. The session reads it at "targets" items 1 to 4 of `SKILL.md` and at each item of "research", "pivot" and "revision" that names one of its sections. "item" with a number is an item of `SKILL.md`'s subsection "research" unless another subsection is named. Rules and a stop named in quotes are those of `SKILL.md`. Under the unattended setting, `references/unattended.md` says which of the user's answers below the run gives itself.

## The target of a claim

A target stands under its claim in the README's `## Research questions and claims`, in this form:

```markdown
- C1 (main). <the claim as it stands, with its baseline, its metric and the novelty page that covers it>
  - Approved <YYYY-MM-DD>: "<the approved wording>"
  - Needs: <the lead on the metric, or the guarantee>
  - Shown false by: <the result>
  - Riskiest assumption: <the assumption>; early test: <the test, and its result once it ran>
  - Confirmed on: <the evidence that will confirm it>
  - Stands: <not tested yet | on the way | reached | below its target | shown false | dropped by the user>, <the evidence, by its file>
  - Changed <YYYY-MM-DD>, approved by the user: "<the new wording or need>", <the reason>
```

- A claim is `main` when the paper is about it, and `supporting` when it adds to a main claim.
- A claim keeps its id, and a new claim takes the next number that no claim of the README has had.
- The approved wording is never edited.
- Each approved change adds one `Changed` line with its date, and a target with no approved change has no such line.
- Two lines have another form in an unattended run, and `references/unattended.md` says when each is written:
  - `Approved <YYYY-MM-DD>, under the permission to pivot: "<the wording>"` for the claim of a pivot the run chose.
  - `Changed <YYYY-MM-DD>, under the approval of the unattended run: "<the new Confirmed on>", <the reason>` for a dataset the run changed.
- A target that waits for the user at the approval of an unattended run has `Proposed <YYYY-MM-DD>` in place of `Approved <YYYY-MM-DD>`, and nothing is built on it.
- An approved change of the wording also brings the claim's first line to the new wording.
- A claim is read against its target as its newest `Changed` line leaves it.
- "Shown false by" names a result that a run or a proof can give, and it differs from a result that only misses "Needs".
- "Confirmed on" for a claim that a pivot wrote names evidence that did not suggest the claim: test data not yet opened, another dataset, or fresh seeds or settings for a simulation.
- "Confirmed on" for a theorem names its proof, whether or not a pivot wrote the claim.
- "Stands" takes one of the six values:
  - `not tested yet`: no evidence bears on the claim.
  - `on the way`: the evidence so far supports the claim, and its final comparison or its proof is not there yet.
  - `reached`: the final comparison or the proof meets the target.
  - `below its target`: "Reading against the targets" says when.
  - `shown false`: the evidence is the result "Shown false by" names, or a diagnosis that names the research question as the cause.
  - `dropped by the user`: the user dropped the claim, by an answer or by the permission to pivot, and the paper no longer reports it.
- A claim that a pivot replaced is one line in place of its target: `- C1 (main), replaced <YYYY-MM-DD>: "<the approved wording>". See [the pivot page](notes/pivot-<YYYY-MM-DD>.md).` It needs no target, since the pivot page quotes its whole target.

A made-up example, with its claims and values taken from no real project:

```markdown
- C1 (main). Weighting each training sentence by its label agreement raises the macro F1 of the tagger over the unweighted baseline. Baseline: the unweighted tagger. Metric: macro F1. Novelty page: notes/novelty-2031-03-02.md.
  - Approved 2031-03-04: "Weighting each training sentence by its label agreement raises the macro F1 of the tagger over the unweighted baseline."
  - Needs: 2 points of macro F1 over the baseline, beyond the seed interval
  - Shown false by: a lead of 0 or less on both datasets
  - Riskiest assumption: sentences with low agreement hold most of the label errors; early test: the error rate by agreement on 200 relabelled training sentences, 31% against 6%, notes/code/early-test-c1-review-1.md
  - Confirmed on: the test data of datasets A and B
  - Stands: on the way, a lead of 2.4 points on the validation data, code/results/weighted-validation.json
- C2 (supporting). The weighted tagger trains in half the memory of the ensemble at equal macro F1. Baseline: the ensemble. Metric: peak memory. Novelty page: notes/novelty-2031-03-02.md.
  - Approved 2031-03-04: "The weighted tagger trains in half the memory of the ensemble at equal macro F1."
  - Needs: at most 0.5 of the ensemble's peak memory at equal macro F1
  - Shown false by: equal macro F1 only above 0.8 of the ensemble's peak memory
  - Riskiest assumption: the weights need no second model in memory; early test: one training epoch with the memory logged
  - Confirmed on: the test data of dataset A
  - Stands: not tested yet
```

## The venue level of a paper

A paper's venue and venue level stand in the README's `## Papers`, under a `### <paper>` heading, in this form:

```markdown
### <paper>

- Venue: <the named venue, approved by the user>.
- Claims it reports: <their ids>.
- Papers read: <each example paper, as `resolve` printed it>. Not read: <each source that could not be read, with the reason, or none>.

| Line | What the venue asks for | Source |
|---|---|---|
| Contribution | <the kind of contribution> | <the guidelines' address and section, or the paper and its section> |
| Difference | <the difference from the closest work> | <the source> |
| Lead | <the size and the reliability of the lead> | <the source> |
| Breadth | <the breadth of evidence> | <the source> |
| Supporting analysis | <the analysis beside the main results> | <the source> |
| Theory | <the theory the venue expects, or that it expects none> | <the source> |

A paper that meets this level is competitive at the venue, and its acceptance is not assured.

- Early check: <notes/level-<YYYY-MM-DD>.md, with each line partly met and what would make it met, and each line not met that the user went on with>.
- Comparison with the results: <each notes/level-<YYYY-MM-DD>.md, with each gap the user went on with>.
- Folder: <the paper's folder, once it is written>. Results: <the results it reports>.
```

- `<paper>` is a short name of the paper that the user approves with the venue.
- Each line of the table holds what the source says, with its place, and no judgment of the project.

A made-up example of two lines, for a venue and papers that do not exist:

```markdown
| Breadth | Each paper read reports three datasets or more | A. Example, 2030, "Agreement-aware tagging", section 5, and B. Sample, 2030, "Noisy labels in tagging", section 4 |
| Theory | The venue expects none: the guidelines ask for "a clear empirical or conceptual contribution" | The reviewer guidelines of the Made-Up Conference on Tagging, "What to look for" |
```

## Reading against the targets

- Every builder's report, every reviewer's report and every result, in every stage, is read against the targets when it arrives, before the next brief is written and before the next job is submitted.
- For each claim it bears on, the session compares what it shows with the target and writes the claim's "Stands" line with the evidence's file.
- A claim is below its target when evidence shows a smaller lead, a weaker guarantee, a narrower scope or a condition the approved wording does not have.
- A claim not tested yet is not below its target.
- A weakening that only a builder's report states goes to the piece's reviewer first, whose start is neither a brief nor a job.
- A weakening that rests on a finding that makes a result false waits for the piece's next review, since faulty code is no evidence about a claim.
- A claim below its target, or shown false, goes on by "A claim below its target".
- Evidence stronger than a target goes on by "A stronger claim".

## A claim below its target

The session first diagnoses the claim as item 14 gives it, whatever stage stands. What follows depends on the setting and the claim:

- **Manual setting.**
  - The stop "A claim below its target" is raised at once, in any stage, before the next brief or job.
  - A main claim shown false is this stop too, and its pivot starts on the user's word.
- **Automatic setting.**
  - The session writes the weakening under the claim and tries to win the claim back, first by a better form of the method and then by another method.
  - Each of them is counted as "The count of methods" says.
  - The stop is raised when the count of methods is reached.
  - The stop is raised when a claim or a target would have to change.
  - A main claim shown false starts the pivot ("pivot") without this stop, so that the run stops once, for the user's choice of an alternative.
- **Unattended setting.**
  - The run does what the automatic setting does, and takes the choice of a pivot as `references/unattended.md`, "The pivot", gives.
- **Every setting.**
  - A supporting claim shown false is the stop, and no pivot starts for it.
  - A third implementation cause for one result is the stop (item 15).
  - In `revision` no pivot runs, so a main claim shown false is the stop.

The ways to win a claim back, of which the stop recommends one:

- The next proposal of the diagnosis (item 14) is a way for a claim below its target.
- The pivot is the way recommended when the evidence shows a main claim false, except in `revision`, where the stop gives the line `/researcher research <project folder>` for it ("Work to do on a finished project").
- Another method, another supporting claim, or the claim dropped are the ways for a supporting claim shown false, and the recommendation says whether the main claims and the venue level hold without it.
- The narrower wording is shown as what the evidence supports now, never as the recommendation, and is taken only when the user asks for it.
- A narrower claim whose results do not beat the baseline is not offered.

What the user's answer does:

- Another method goes on as a campaign (item 12), or in Build as the next early test (item 9).
- A changed wording or need, going on with the claim as it stands included, is an approved change, written as a `Changed` line, and the claim is then read against its target once more.
- A dropped claim leaves "Claims it reports" of its paper, and its "Stands" line reads `dropped by the user`.
- Another supporting claim in place of a dropped one goes on by "A claim added after Frame".
- New counts of methods are written into `## Constraints and limits`, and the methods go on.
- A pivot goes on at "pivot" item 1.
- "What goes on to Consolidate and to a paper" holds for every claim, whatever the answer.

## The count of methods

- Under the automatic and the unattended setting the session tries methods, one at a time, until the claim reaches its target.
- It stops after 3 methods in a row that bring the claim no closer to its target, or after 10 methods in total.
- Both numbers are counted per claim.
- The user can change both numbers at Frame and at any time in words, and extend them at the stop.
- A method counts once, from its early test to its final comparison, and a better form of a method counts as a method.
- A method brings a claim closer only when its validation result is better than the best one so far for the claim, the baseline's included, by more than the variation between seeds.
- A result with no measured variation, from a step that is not deterministic, is no gain until its seeds are run.
- For a guarantee, a method brings the claim closer when it proves the claim under a condition strictly weaker than any proved before.
- A method whose early test failed brought the claim no closer.
- A fix of faulty code uses up no method.
- A campaign for a gap of the venue level uses up no method.
- A pivot's new claim starts both counts at zero.
- An older README that holds one count of methods keeps it as the total, with 3 in a row beside it.
- Methods that an older or an adopted README lists as tried or as dead ends count toward the total and not toward the methods in a row.
- A campaign of `revision` keeps its own count of the two numbers ("revision" item 3) and adds nothing to a claim's count, and its methods stand in the table all the same.

A made-up example, with a target of 2 points and a variation of 0.3 between seeds: validation leads of 1.5, 0.5, 1.0 and 0.4 points give one method that came closer and then three in a row that did not, so the stop is raised after the fourth.

## Validation data and the final comparison

- Validation data decides between methods, and the dataset's choice names the training, the validation and the test data (item 5).
- A small dataset uses nested cross-validation, with the outer folds as the test data.
- A simulation uses fresh seeds or settings as its test data.
- A theorem has no test data.
- The baseline and every method are compared on the same validation data, so the stage Baseline leaves the baseline's validation result.
- A project with no validation result of its baseline gets it before its next method runs, by items 6 to 8 and 10, with the stage that stands unchanged.
- The final comparison opens the test data once per claim, after the method is fixed: once the claim's validation result reaches its target, the baseline and that one method run on the test data.
- The claim is then read against its target from the final comparison's result.
- The final comparison holds every seed the reported number needs.
- The row of an opening is written into the README before its job is submitted, with the result `running`, and the result is filled in when it is read.
- A session that finds a row reads that data as opened, whatever its result says, and reads the job of a row that says `running` in place of submitting it again.
- For a row that says `running` whose job id the README does not hold, the session looks for the job by its name with the scheduler on a cluster, as `references/slurm.md`, "Submitting", gives, and for its log in `logs/`.
- When neither shows the job, it was not submitted, and it is submitted under the same row, which is no new opening.
- Opening the test data again for the same claim needs the user's word, whatever the setting: the stop "The test data opened again".
- Under the automatic and the unattended setting the session can go on trying methods on the validation data after a final comparison that misses the target, and raises that stop before the test data would be opened again.
- The first run on the test data of another dataset, for a claim whose method is fixed, is that dataset's own first opening.
- The rerun of Consolidate is no new opening, since it decides nothing.
- A rerun after a fault in the code, or after a job that failed, is no new opening, and it is written with the fault into the row of its opening.

## Methods tried and test data opened

The README's `## Results and how to reproduce` holds the subsection `### Methods tried and test data opened`, with two tables. The example's rows are made up:

```markdown
### Methods tried and test data opened

| Claim | Method | Campaign | Validation result, with its variation | Closer |
|---|---|---|---|---|
| C1 | weighted loss | weighted | a lead of 1.5 points, 0.3 between seeds | yes |
| C1 | weighted sampling | sampling | a lead of 0.5 points, 0.3 between seeds | no |

| Date | Claim | Dataset | Method | Result | The user's word, after the first opening |
|---|---|---|---|---|---|
| 2031-04-10 | C1 | dataset A | weighted loss | a lead of 1.2 points, code/results/weighted-test.json | |
| 2031-05-02 | C1 | dataset A | weighted loss, annealed | running | "open it once more", 2031-05-02 |
```

- Every method tried is one row of the first table, which its later results complete, and a method whose early test failed has its row with that test's result.
- Every opening is a row of the second table.
- A fact that no file holds is written as `not recorded`.

## A claim with no baseline or no dataset

A project or a claim with no baseline or no dataset goes through the same six stages:

- "Beats the baseline", in every place, reads for such a claim as "reaches the value or the guarantee of its target".
- A proof whose newest reviewer's report holds no finding meets it, as does a simulation result that reaches its approved value.
- The claim's first line holds `none`, with the reason, for a baseline or a metric it does not have.
- The stop "The dataset" asks nothing for a claim that needs no dataset, and "Confirmed on" of such a claim is approved with the rest of its target.
- `## Data` holds `none`, with the reason, when no claim needs a dataset.
- Baseline is done at once, with the reason in the README, when no claim has a baseline.
- A final comparison of a claim with no baseline runs its one method alone.
- A project that computes nothing has no `code/run_all.sh` and no `code/paper.py`, and its record of the experiments has the status `no_experiments_declared` (items 9, 16 and 17).

## A claim added after Frame

A claim that enters the README after Frame, such as another supporting claim in place of a dropped one or a claim the user adds in `idea`, goes the whole way a claim goes, with the stage that stands unchanged:

1. Set its target by "targets" item 1, and name it in "Claims it reports" of its paper once the user approves.
2. Have the parts of its target that name data approved at the stop "The dataset" (item 5).
3. Run the early check of the new set of claims by "targets" item 3, except in `revision`.
4. Have its early test built, read and run by item 9, before any other piece is briefed.
5. Run its campaign by item 12.

- `### The stage and campaign that stand` names the claim and the step it has reached until its campaign has a section there.
- Items 9 and 12 name no other stage for these steps, and the run then goes on with the stage that stands.
- In Build and in Baseline, step 5 waits, and the campaign runs with the others at Experiments.
- The claim of a pivot goes through Frame again in place of these steps ("pivot" item 7).

## Work to do on a finished project

A project at the end of `research` goes back to work by a line of `### The stage and campaign that stand`, in this form:

```markdown
- To do: <the work of the table below, with its claim or its paper>, <the evidence, by its file, or the user's words, quoted>
```

| Work | What the README then names as standing | Where the work goes on |
|---|---|---|
| The pivot of a claim | the pivot | "pivot" item 1 |
| A changed dataset | Frame | item 5 |
| A stronger claim that needs further evidence | Experiments | item 12 |
| A stronger claim that needs none | Compare | item 13 |
| A claim that has not reached its target, or a paper with no comparison with its venue level | Compare | item 13 |
| A further method or experiment for a claim | Experiments | item 12 |
| A further claim | Compare | "A claim added after Frame" |
| A further paper | Compare | "targets" item 2, as item 18 gives |

- A stop of `revision` that offers `/researcher research <project folder>` writes the line before it is shown, and asks whether the work is wanted.
- The way back of a checkpoint writes the line once the user has chosen it, or "research adopt" item 4 writes it for a project whose README could not hold it (`references/checkpoints.md`, "The way back to `research`").
- The line is removed when the user does not want the work.
- A stronger claim the user agrees to once the README names the end of `research` gets its line with the approved change.
- What the user asks for in words, in a call of `research` on a finished project, gets its line before the work starts.
- A line is read only while the README names the end of `research`, the oldest line first.
- A line is removed once its work is done, before the README names the end of `research` again.

## What goes on to Consolidate and to a paper

- A claim whose results do not beat the baseline goes neither to Consolidate nor to `manuscript`, whatever wording the user approved for it.
- The result of a gap's campaign that is an analysis of a claim that stands, such as an ablation, goes on with that claim, with or without a lead over the baseline.
- The analysis's entry in `## Results and how to reproduce` says which claim it analyses.
- An analysis is never written as a finding of its own.
- An analysis that weakens its claim is read against the target, as "Reading against the targets" gives.

## A stronger claim

- Evidence stronger than a target brings a proposal for a stronger claim at the next stop of the run, whichever mode raises that stop, and halts nothing.
- In `full`, a proposal that no stop has shown when `research` ends is shown at the stop "The run's configuration" of `manuscript` at the latest, before any of the paper is written.
- On the user's yes in `full`, the work goes back to `research` before `manuscript` starts ("full" item 6).
- The proposal names the evidence, the stronger wording and the further evidence it needs.
- The proposal waits in `### The stage and campaign that stand` until a stop has shown it.
- The target rises only when the user agrees, as an approved change, so an unattended run leaves it as it stands and shows the proposal at its end.
- The further evidence an agreed claim needs comes from a campaign (item 12), and an agreed claim that needs none is read against its new target at item 13.
