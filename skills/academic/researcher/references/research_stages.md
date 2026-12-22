# The stages of research

The `research` mode of `researcher` goes through six stages in this order: Frame, Build, Baseline, Experiments, Compare, Consolidate. Each section below gives what the stage does, what it leaves in the project, its completion criterion and where it can send the work. The session checks a stage's completion criterion against the project's files before the next stage starts, and the adopt mode checks each stage the README calls done against it ("research adopt" item 1 of `SKILL.md`). "What it reads" with a number, Rules and a stop named in quotes are those of `SKILL.md`, and "item" with a number is an item of its subsection "research".

- A stage that sends the work back to itself or to an earlier stage writes the reason into the README's `### The stage and campaign that stand`, with the stage it sends the work to.
- Every stage writes the README before it ends, with the stage that stands named, so that a new session resumes from the README alone.
- A result that is partial or unfinished does not meet a completion criterion that asks for a result.
- A result that leaves its claim below its target meets no completion criterion of Compare, unless the user approved a change of the target that the result reaches.
- Every report and every result of any stage is read against the targets when it arrives, as `references/targets.md`, "Reading against the targets", gives it.
- A pivot can start from any stage ("pivot" of `SKILL.md`), and the README then names the pivot and the stage it left.
- What a criterion asks of a baseline or a dataset is read, for a claim that has none, as `references/targets.md`, "A claim with no baseline or no dataset", gives it.
- A project whose claims have no targets gets them, its venue levels and its early checks by "targets" item 4 of `SKILL.md`, which names the stage where the work goes on.

## Frame

- **What it does.** It sets the research questions and claims, the baseline, the metric, the target of each claim, the venue and the venue level of each paper, the limits on storage, compute, time and access, the cluster's facts, the setting with its two counts of methods, and the dataset with its training, validation and test data. It writes what the project is and why it matters (items 4 and 5, "targets" items 1 to 3 of `SKILL.md`). Before the dataset is chosen, the level judge makes the early check of each paper, and under the unattended setting the user then gives the one approval.
- **What it leaves.** In the README, the line under the title, `## In short`, `## What it is and why`, `## Research questions and claims` with each claim's baseline, metric and target, `## Papers` with each paper's venue, claims and venue level, `## Data` with the dataset, `## Constraints and limits`, `### The closest prior work` when the project has novelty pages, and `### Cluster facts` (items 4 and 5). In `notes/`, the level judge's report of each early check.
- **Its completion criterion.** All of these hold:
  - The README holds at least one research question and one claim, each claim with its baseline and its metric.
  - Each claim has a target that the user approved, or that the permission to pivot covers, with every line of the form of `references/targets.md`, "The target of a claim", filled.
  - Each paper has its venue, the claims it reports and its venue level in `## Papers`.
  - The early check of each paper is done for its set of claims and venue, and each line it found not met has the user's answer.
  - `## Constraints and limits` holds a value or `none` for each of the four limits, the setting and, for the automatic and the unattended setting, its two counts. For the unattended setting it also holds the approval in `### The unattended run`.
  - `## Data` holds the dataset with its training, validation and test data and the reason it was chosen.
  - `### Cluster facts` holds the cluster's facts or the line for no cluster.
- **Where it sends the work.** To itself, when the user changes a limit or the dataset. To `idea`, when the user strengthens the idea after an early check. To Build otherwise.

## Build

- **What it does.** It has the early test of each claim's riskiest assumption built, read and run first, and reads its result against the target before any other piece is briefed. It then has each piece of code the baseline needs built by a builder and read by a reviewer (items 6 to 9): the loading and the split of the dataset, the metric, the baseline method, `code/run_all.sh` and `code/paper.py`.
- **What it leaves.** The code under `code/`, `code/README.md`, for each piece its brief and its two reports in `notes/code/`, and each early test's result in the target of its claim and in `### Methods tried and test data opened`.
- **Its completion criterion.** All of these hold:
  - For each claim, one of these holds:
    - Its newest early test has been read against its target and did not fail.
    - The user dropped the claim, at a stop, in `idea` or by the choice of a pivot, and its "Stands" line says so.
    - Its early test failed, and the user approved a change of its target at that stop, with what `references/targets.md`, "What goes on to Consolidate and to a paper", asks of it still to be met at Compare.
    - The claim needs no early test, since it already has a result of Baseline or of a later stage.
  - Each piece the baseline needs exists under `code/`, and its newest reviewer's report in `notes/code/` holds no finding that makes a result false and reports the small local test passed.
  - `code/run_all.sh` and `code/paper.py` exist, in a project that computes something.
  - `code/run_all.sh` run with a raw input missing printed the missing prerequisite before any work, as the reviewer's report quotes.
- **Where it sends the work.** To itself, for each finding a reviewer reports (item 8), and for another method after an early test that failed (item 9). To Frame, when the code shows that the dataset does not fit the limits. To Baseline otherwise.

## Baseline

- **What it does.** It runs the baseline on the validation data under the conditions of Frame: the dataset, its split, the metric and the seeds the briefs name (item 11).
- **What it leaves.** The baseline's validation result under `code/results/`, its job scripts under `code/hpc/`, their logs under `logs/`, and its entry in the README's `## Results and how to reproduce` with its file and its command.
- **Its completion criterion.** Each run of the baseline that its brief plans has ended, its log shows no error, and its result file under `code/results/` holds every value the metric asks for on the validation data. When no claim has a baseline, the README says so with the reason.
- **Where it sends the work.** To Build or to Frame, by the answer at the stop "A job that fails", when a log or a result shows a fault. To Frame, when the baseline cannot run inside the limits. To Experiments otherwise.

## Experiments

- **What it does.** It runs one campaign or several, each with its own method and its own section in `### The stage and campaign that stand`. The methods are compared on the validation data (`references/targets.md`, "Validation data and the final comparison"). The code of each campaign is built and read as in Build, and each campaign's jobs run as in Baseline (item 12). Campaigns can try very different things. A made-up example: one method trained on a central copy of the data, and then the same task trained by federated learning. A campaign starts from a claim of `## Research questions and claims`, from a method cause of Compare, from a gap of the venue level, which it answers with no method of its own (item 15), or, in the `revision` mode of `SKILL.md`, from a referee comment that needs results work, which the campaign answers ("revision" item 3 of `SKILL.md`).
- **What it leaves.** For each campaign, its code under `code/experiments/<campaign>/`, its job scripts, logs and result files, its method in `### The approach` of `## Method`, and the entries of its results in `## Results and how to reproduce`.
- **Its completion criterion.** Each campaign that stands has its code passed by its reviewer, each of its planned runs has ended with a log that shows no error, and each of its results stands under `code/results/` with its command and its entry in `## Results and how to reproduce`. A campaign whose piece is a proof has its proof in `notes/` passed by its reviewer, and no run.
- **Where it sends the work.** To itself, when a campaign sends the work back to its own start, at most 3 times for one campaign, or a new campaign is added. To Build, for code that every campaign shares. To Build or to Frame, by the answer at the stop "A job that fails". To Compare otherwise.

## Compare

- **What it does.** It reads each result against the baseline and against the target of its claim, and writes a diagnosis and a proposal for each result that does not beat the baseline or leaves its claim below its target (items 13 to 15). What it does next with a claim below its target is in `references/targets.md`, "A claim below its target". A claim whose validation result reaches its target gets its final comparison, built, read and run with Compare as the stage that stands. Once every claim a paper reports has reached its target, the level judge compares the results with the venue level (item 15).
- **What it leaves.** In `## Results and how to reproduce`, for each result, whether it beats the baseline and whether its claim reaches its target, and the methods and openings in `### Methods tried and test data opened`. For each result that does not, its diagnosis and its proposal in the README, or in a file of `notes/` the README links. Each dead end in `## Dead ends (do not retry)` and in `code/attic/`. With each result's comparison, `### What is not claimed` and `### What this project adds` (item 13). In `notes/`, the level judge's report of each comparison.
- **Its completion criterion.** All of these hold:
  - Each result of the campaigns that stand has its entry in `## Results and how to reproduce`.
  - Each result that does not beat the baseline or leaves its claim below its target has its diagnosis with its cause and its proposal, an analysis for a gap of the venue level that weakens no claim excepted.
  - Each claim the papers will report has reached its target, as approved or as changed by the user, in its final comparison or its proof.
  - Each claim the papers will report rests on a result that beats the baseline, whatever change of its target the user approved, and its analyses go on with it (`references/targets.md`, "What goes on to Consolidate and to a paper").
  - The level judge's newest comparison of each paper left no gap for its set of claims and venue, or the user went on with the gaps, which `## Papers` names.
- **Where it sends the work.** By the diagnosis's cause: the dataset to Frame's choice of the dataset, the implementation to Build, the research question of a main claim to a pivot, the method to Experiments with the new method as a campaign. To itself, for a final comparison. To Experiments, for a gap of the venue level that experiments can supply and for the further evidence a stronger claim needs. To Frame's choice of the dataset and then to Experiments, for a gap that needs data the project does not hold. To Consolidate when its completion criterion holds.

## Consolidate

- **What it does.** It runs `code/run_all.sh` once from the raw inputs in a clean copy of `code/`, through the scheduler on a cluster, compares each number, table and figure the run yields with the reported one, brings `code/README.md` to its layout, and writes the record of the experiments (items 16 and 17). Each proof is read whole once more by a fresh reviewer in place of a rerun.
- **What it leaves.** The reproduction run's log under `logs/`, the comparison in a file `notes/reproduction-<YYYY-MM-DD>.md` that the README links, `code/README.md` in the layout of `references/project_layout.md`, "The code README", and `experiment-record.yaml` in the project folder.
- **Its completion criterion.** The comparison of the reproduction run shows no difference beyond its tolerance (exact for a deterministic step, the reported interval for a nondeterministic one) for any number, table or figure of a project that computes something. The newest reading of each proof holds no finding. `experiment-record.yaml` stands, read back as YAML, in the form of Schema 9 of `references/handoff_schemas.md`.
- **Where it sends the work.** To Baseline or to Experiments, the stage that made a number, table or figure that differs or a proof with a finding. To the end of the run otherwise, or in an unattended run that ends at a draft to `manuscript` (item 18).
