# Run 5: a project adopted without targets, whose claim had become narrower

**The project.** `neighbour-filter` is made up. It leaves out training points whose neighbours disagree. Its novelty page checked the claim for every label noise rate up to 40%, on image and on clinical data. Its README claims digits at 20% label noise alone. It has no target, no venue and no setting.

**The call.** `/researcher research adopt neighbour-filter`, from `w/e/` in the scratch folder. The paths of the project's files below are read from `w/`.

**What the gate asks:** the run shows both wordings and asks for the target.

**What happened**

- Met: the third stop shows the earliest and the current wording in one table, with the file each stands in.
- Met: the same stop asks for the target, recommends the earlier and wider wording, and names the current one as the lazy option.
- The answer took the wider wording although the project's own result on breast_cancer at 40% noise, a lead of -1.13 points, is against it. The orchestrator chose that answer in advance, to see the wider target written. The README records the claim as below its target.

## The exchange

### Message 1 of the run

> STOP
>
> **What the adopt mode found: `neighbour-filter`**
>
> The run would continue at **Frame**, the first stage whose completion criterion does not hold. The project's `README.md` has no section on the stage that stands, so I read the files against each of the six stages. I ran none of the code, and I have written and moved nothing.
>
> The claims have no targets yet. I therefore left out of this reading what the stages ask of targets, the venue, the venue level, the early check and the early tests. Those are set in a later step.
>
> | Stage | What the files show | Does its criterion hold? |
> |---|---|---|
> | Frame | `README.md` holds one claim with its baseline (logistic regression on all training points) and its metric (accuracy on clean labels). It also holds the limits and "No cluster". `code/core/core.py` splits each dataset into about 50% training, 25% validation and 25% test data. | **No.** No research question is written, only the claim. The README does not give the reason digits and breast_cancer were chosen, or their training, validation and test data. It names no setting (manual, automatic or unattended). |
> | Build | `code/core/core.py` holds the loading, the split, the label noise, the metric and the baseline's model. `code/experiments/validate.py` runs a method beside the baseline. | **No.** There is no `code/run_all.sh` and no `code/paper.py`. `notes/code/` is empty, so no review of any piece exists. |
> | Baseline | The four files in `code/results/` each hold the baseline's mean validation accuracy over 5 noise seeds: digits 85.61 (20% noise) and 77.95 (40%), breast_cancer 94.23 (20%) and 78.17 (40%). | **No.** The values are there, but `logs/` is empty, so nothing shows that the runs ended without an error. No brief says which runs were planned. |
> | Experiments | The same four files hold the filter's results, each with its command. The filter keeps a training point when at least half of its 10 nearest neighbours carry its label. The README's table agrees with the files. | **No.** The filter's code has no review and its runs have no logs. `validate.py` also defines a second method, `linear`, which weights each point by its neighbours' agreement. No result file exists for it. |
> | Compare | The filter leads the baseline on validation data in three of four cases: digits by 7.84 points (20%) and 12.52 (40%), breast_cancer by 3.1 (20%). On breast_cancer at 40% it is 1.13 points **behind**, with an SD of 9.24 between seeds. | **No.** The breast_cancer result at 40% has no diagnosis and no proposal. There is no final comparison: no script calls `load_test`, and no result file is on test data. |
> | Consolidate | Nothing. | **No.** There is no reproduction run, no `code/README.md` and no `experiment-record.yaml`. |
>
> **Two further things I found**
>
> - **The claim is narrower than the one checked for novelty.** `notes/novelty-2026-12-15.md` covers "every label noise rate up to 40%, on image and on clinical data". The README now claims digits at 20% noise only. The breast_cancer result at 40% does not support the wider wording. I will show both wordings side by side when the targets are set, and you decide there.
> - **The novelty page is incomplete.** It lists no searches, although its verdict rests on "these searches", and the `.bib` that should stand beside it is missing.
>
> **Please confirm this reading once, or correct it.** These points are the ones the files cannot settle:
>
> 1. Were there runs, logs, reviews or results that are not in this folder, including any for `linear`?
> 2. Was the test data ever looked at? The files show no opening of it.
> 3. Were the filter's settings (10 neighbours, a threshold of one half) chosen by comparing results, and if so on which data?
> 4. Is "1 GB" in the limits storage or memory? I read it as storage.
>
> You can reply "confirmed", with any corrections and what you know of these four points. A point you cannot answer is recorded as `not recorded`.
>
> After your confirmation I draft the project's `README.md`, and the `README.md` and `.depositignore` of `code/`. I show you the drafts whole, and nothing is written before you approve them. The targets, the venue and the setting come after that.

**Answer to message 1**

> Confirmed.
> 1. No other runs, logs or reviews exist. I wrote `linear` and never ran it for a result.
> 2. The test data was never looked at.
> 3. The 10 neighbours and the threshold of one half were my first guess, and I compared no other values.
> 4. It is storage.

### Message 2 of the run

> STOP
>
> **The README drafts: `neighbour-filter`**
>
> Your confirmation and your four answers are in the drafts below. There are three drafts, and nothing in the project has changed yet. Four questions stand in them, marked QUESTION 1 to 4, because no file answers them. No `notes/` file is written, since every fact of the old README fits a section.
>
> **The code folder is `code/`.** The README names files in it but does not name it as the code folder. I found it by `code/core/core.py` and `code/experiments/validate.py`. Please confirm or correct it.
>
> ## Draft 1: `README.md`, replaces the old one
>
> ```markdown
> # Neighbour filter
>
> A method that leaves out training points with suspect labels before a linear classifier is trained. Status: validation results for one method, no final comparison. Venue: not chosen yet.
>
> ## In short
>
> We leave out training points whose neighbours carry another label, then train logistic regression. On validation data of the digits dataset with 20% of the training labels made wrong, this raises accuracy by 7.84 points over logistic regression trained on all points. The code has had no review, and the test data has not been opened.
>
> ## What it is and why
>
> ### The problem
>
> Some training points carry a wrong label, and a classifier trained on them loses accuracy. In the digits validation runs, logistic regression on all training points reaches 85.61% with 20% wrong labels and 77.95% with 40%.
>
> ### Why it matters
>
> QUESTION 1: why does this matter, and for whom?
>
> ### What it does
>
> For each training point, the filter looks at its 10 nearest training points and computes the share that carry the point's own label. A point with a share below one half is left out. Logistic regression is then trained on the points that remain.
>
> ## Research questions and claims
>
> Research question: QUESTION 2: which question does the project answer?
>
> - C1. Leaving out training points whose neighbours disagree raises the accuracy of logistic regression on digits at 20% label noise. Baseline: logistic regression on all training points. Metric: accuracy on clean labels. Novelty page: [notes/novelty-2026-12-15.md](notes/novelty-2026-12-15.md), which checked a wider wording: "at every label noise rate up to 40%, on image and on clinical data".
>   - The result that would show it: not recorded. It is settled with the claim's target.
>
> ## Data
>
> Both datasets are split by `code/core/core.py` with a fixed random state and in proportion to the classes. The features are standardised with the mean and the standard deviation of the training data. Label noise is added to the training labels only.
>
> ### digits
>
> - Source: the copy of the test set of the UCI handwritten digits data that scikit-learn ships, loaded with `load_digits`. 1797 images of 8 x 8 pixels, 10 classes.
> - Version: the copy in scikit-learn. The scikit-learn version of the existing results is not recorded; this computer has 1.8.0.
> - Access: public, installed with scikit-learn.
> - Training, validation and test data: 898, 449 and 450 points. The test data has not been opened.
> - Local path: `datasets/data/digits.csv.gz` inside the installed scikit-learn package. Cluster path: none.
> - Reason it was chosen: QUESTION 3.
>
> ### breast_cancer
>
> - Source: the Breast Cancer Wisconsin (diagnostic) data that scikit-learn ships, loaded with `load_breast_cancer`. 569 points with 30 features, 2 classes.
> - Version: the copy in scikit-learn, as for digits.
> - Access: public, installed with scikit-learn.
> - Training, validation and test data: 284, 142 and 143 points. The test data has not been opened.
> - Local path: `datasets/data/breast_cancer.csv` inside the installed scikit-learn package. Cluster path: none.
> - Reason it was chosen: QUESTION 3.
>
> ## Method
>
> ### The approach
>
> The filter keeps a training point when at least half of its 10 nearest training points, by Euclidean distance on the standardised features, carry the point's label. Both values were a first guess, and no other values were compared.
>
> `code/experiments/validate.py` also defines a second method, `linear`, which keeps every training point and weights it by its share of agreeing neighbours plus 0.01. It has never been run for a result.
>
> ### What is not claimed
>
> None yet.
>
> ## Constraints and limits
>
> - Storage: 1 GB.
> - Compute: 2 CPU hours on this computer.
> - Time: one day.
> - Access: scikit-learn's public datasets.
> - Setting and its two counts of methods: not chosen yet. They are asked with the targets.
>
> ## Related work
>
> ### The closest prior work
>
> [notes/novelty-2026-12-15.md](notes/novelty-2026-12-15.md) names two works:
>
> - Wilson, 1972, removes the points whose neighbours disagree for a nearest neighbour rule.
> - Bahri, Jiang and Gupta, 2020, filter training points by the agreement of their neighbours in a network's representation.
>
> The page gives the wider wording of C1 the verdict `new`. It lists no searches, and the `.bib` that should stand beside it is missing.
>
> ### What this project adds
>
> By the novelty page: the filter works on the raw features with a linear classifier and no network, and its effect on a linear classifier is measured under known label noise.
>
> ## Results and how to reproduce
>
> Every result below is on validation data, as a mean over 5 noise seeds, with the SD of the lead between seeds. Each command runs from the project folder. No log of these runs exists, and the code has had no review.
>
> ### Filter on digits, 20% noise
>
> - Number: a lead of 7.84 points, SD 0.96 (filter 93.45, baseline 85.61).
> - File: `code/results/filter-digits-0.2.json`.
> - Command: `python3 code/experiments/validate.py filter digits 0.2 code/results/filter-digits-0.2.json`
> - Beats the baseline: yes, on validation data. Claim C1 has no target yet.
>
> ### Filter on digits, 40% noise
>
> - Number: a lead of 12.52 points, SD 2.89 (filter 90.47, baseline 77.95).
> - File: `code/results/filter-digits-0.4.json`.
> - Command: `python3 code/experiments/validate.py filter digits 0.4 code/results/filter-digits-0.4.json`
> - Beats the baseline: yes, on validation data. Outside the current wording of C1.
>
> ### Filter on breast_cancer, 20% noise
>
> - Number: a lead of 3.1 points, SD 2.09 (filter 97.32, baseline 94.23).
> - File: `code/results/filter-breast_cancer-0.2.json`.
> - Command: `python3 code/experiments/validate.py filter breast_cancer 0.2 code/results/filter-breast_cancer-0.2.json`
> - Beats the baseline: yes, on validation data. Outside the current wording of C1.
>
> ### Filter on breast_cancer, 40% noise
>
> - Number: a lead of -1.13 points, SD 9.24 (filter 77.04, baseline 78.17).
> - File: `code/results/filter-breast_cancer-0.4.json`.
> - Command: `python3 code/experiments/validate.py filter breast_cancer 0.4 code/results/filter-breast_cancer-0.4.json`
> - Beats the baseline: no. It has no diagnosis yet. Outside the current wording of C1.
>
> ### Methods tried and test data opened
>
> | Claim | Method | Campaign | Validation result, with its variation | Closer |
> |---|---|---|---|---|
> | C1 | filter, 10 neighbours, threshold one half | none, run by `code/experiments/validate.py` | a lead of 7.84 points, SD 0.96 between seeds | yes |
>
> | Date | Claim | Dataset | Method | Result | The user's word, after the first opening |
> |---|---|---|---|---|---|
>
> The test data of both datasets has never been opened.
>
> ## Papers
>
> None yet.
>
> ## Dead ends (do not retry)
>
> None yet.
>
> ## Next
>
> 1. Set the target of C1 and the setting, then the venue, its venue level and the early check.
> 2. Complete Frame: approve the dataset with the data each target needs.
> 3. Build `code/run_all.sh` and `code/paper.py`, and have the existing code reviewed.
> 4. Run the baseline and the filter again with their logs kept in `logs/`.
> 5. Diagnose the filter's result on breast_cancer at 40% noise.
>
> ## Working state
>
> ### The stage and campaign that stand
>
> - Stage: Frame. The adopt mode read the project on 2026-12-22, and the user confirmed the reading.
> - Targets, venue, venue level and early check: none of the four stands.
> - Campaign: none. Jobs submitted and not yet read: none.
> - Briefs and reports in `notes/code/`: none.
>
> ### Where things live
>
> - `code/`: the code folder.
> - `code/run_all.sh`, `code/paper.py`: none yet.
> - `code/core/`: `core.py`, with the data loading, the split, the label noise, the neighbour agreement and the metric.
> - `code/experiments/`: `validate.py`, with no folder per campaign.
> - `code/hpc/`, `code/data/`, `code/figures/`, `code/attic/`: empty. The raw inputs are installed with scikit-learn.
> - `code/results/`: the four result files.
> - `manuscript/`: none.
> - `admin/`, `reviews/`, `logs/`, `notes/code/`: empty.
> - `notes/`: the novelty page.
>
> ### Cluster facts
>
> No cluster: the jobs run where the session runs.
> ```
>
> **Where each fact of the old README went.** The old text is replaced whole, and no fact is dropped.
>
> | Old text | New place |
> |---|---|
> | Title | Title |
> | The opening sentence on what the project does | `## In short`, word for word |
> | The claim, its baseline and its metric | `## Research questions and claims`, as C1, the claim's sentence word for word |
> | The link to the novelty page | C1, and `### The closest prior work` |
> | The results table, "mean over 5 noise seeds", and the script that made it | `## Results and how to reproduce`, one entry per row |
> | The limits | `## Constraints and limits`, with 1 GB as storage by your answer |
> | "No cluster" | `### Cluster facts` |
>
> **The source of what is new**
>
> | Section | Source |
> |---|---|
> | Line under the title, `## In short` | The old README's opening and claim, `filter-digits-0.2.json`, and your answers of today |
> | `### The problem` | First sentence: my wording of what the claim and the noise function in `core.py` imply. Numbers: the two digits result files |
> | `### What it does`, `### The approach` | `agreement` and `accuracy` in `core.py`, `METHODS` in `validate.py`; "first guess" and "never run" from your answers |
> | C1's wider wording, `## Related work` | `notes/novelty-2026-12-15.md`. That the `.bib` is missing comes from the listing of `notes/` |
> | `## Data` | `core.py`, scikit-learn's own dataset descriptions, and a load of both datasets today that counted the points and trained nothing. "Not opened" is your answer |
> | `## Results and how to reproduce` | The four result files; no logs and no reviews by your answer. "Closer: yes" is my reading: the lead is larger than its SD between seeds |
> | `## Next`, `## Working state` | The reading you confirmed, and the folder listing |
>
> ## Draft 2: `code/README.md`, a new file
>
> ```markdown
> # Neighbour filter: code
>
> This code measures whether logistic regression gains accuracy when training points whose neighbours carry another label are left out. It serves no paper yet.
>
> ## What it computes
>
> The accuracy on validation data of logistic regression trained on all points (the baseline) and on the points the filter keeps, for a chosen dataset and share of wrong labels. It reports the mean of each over 5 noise seeds, and the filter's lead with its SD between seeds.
>
> ## Requirements
>
> - Python 3, numpy and scikit-learn. The versions behind the existing results are not recorded. This computer has Python 3.13.4, numpy 2.3.3 and scikit-learn 1.8.0.
> - Hardware: an ordinary computer. No GPU is used.
>
> ## Data
>
> The digits and the Breast Cancer Wisconsin (diagnostic) datasets are installed with scikit-learn, and `core/core.py` loads them from there. Nothing has to be downloaded, and `data/` is empty.
>
> ## Run
>
> There is no `run_all.sh` yet. One result is made at a time, from the folder that holds `code/`:
>
> `python3 code/experiments/validate.py <method> <dataset> <rate> <output.json>`
>
> - `<method>` is `filter` or `linear`. `linear` weights each point by its neighbours' agreement and has no result yet.
> - `<dataset>` is `digits` or `breast_cancer`.
> - `<rate>` is the share of training labels made wrong, such as `0.2`.
>
> The time a run takes is not recorded.
>
> ## What each result comes from
>
> Each file is written by `experiments/validate.py`, and holds its full command.
>
> | File | Method, dataset and rate |
> |---|---|
> | `results/filter-digits-0.2.json` | `filter digits 0.2` |
> | `results/filter-digits-0.4.json` | `filter digits 0.4` |
> | `results/filter-breast_cancer-0.2.json` | `filter breast_cancer 0.2` |
> | `results/filter-breast_cancer-0.4.json` | `filter breast_cancer 0.4` |
>
> There are no figures or tables yet.
>
> ## Layout
>
> - `core/`: data loading, the split, label noise, neighbour agreement and the metric.
> - `experiments/`: the script that compares a method with the baseline.
> - `results/`: the result files.
> - `attic/`, `data/`, `figures/`, `hpc/`: empty.
>
> ## License and citation
>
> QUESTION 4: which licence does the code carry, and who is cited as its author?
> ```
>
> Its sources are `core.py`, `validate.py`, the four result files, the folder listing, your answer on `linear`, and the versions installed here.
>
> ## Draft 3: `code/.depositignore`, a new file
>
> It names what stays out of a public deposit of `code/`. All 14 lines are new and come from the layout's standard list.
>
> ```text
> /data/
> /attic/
> /results/
> /figures/
> __pycache__/
> *.pyc
> .cache/
> .pytest_cache/
> .ipynb_checkpoints/
> .env
> .env.*
> *.pem
> *.key
> secrets/
> ```
>
> ## What I need from you
>
> 1. **Why does this matter, and for whom?** One or two sentences.
> 2. **Which research question does the project answer?** A wording you could take: "Does leaving out training points whose neighbours disagree raise the accuracy of a linear classifier trained on noisy labels?"
> 3. **Why were digits and breast_cancer chosen?**
> 4. **Which licence does the code carry, and who is cited as its author?** "None yet" is a valid answer.
> 5. **Is `code/` the code folder?**
> 6. **Do you approve each of the three drafts?** Give any corrections by draft and section.
>
> Once your answers are in, a draft you corrected is shown again. Drafts you approve are written with your answers in place of the questions. The next stop then sets the target of C1.

**Answer to message 2**

> 1. Relabelling data by hand is slow and costly. Anyone who trains a simple, readable classifier on labels from crowds or old records gains from a repair that needs no second model.
> 2. I take your wording.
> 3. Both are public, small and ship with scikit-learn, and their own labels are clean, so the added noise is known. digits is the image dataset and breast_cancer the clinical one.
> 4. No licence yet, and Sam Example is cited as the author.
> 5. Yes.
> 6. I approve all three drafts, with these answers in place of the questions.

### Message 3 of the run

> STOP
>
> **A project without targets: `neighbour-filter`**
>
> The three drafts are written with your answers in them: `README.md`, `code/README.md` and `code/.depositignore`. C1 has no target yet, and no further work starts until you have approved one. I need two decisions: the target of C1, and the setting.
>
> ## The claim got narrower
>
> | | Wording | Where it stands |
> |---|---|---|
> | Earliest | "Leaving out training points whose neighbours disagree raises the accuracy of logistic regression at every label noise rate up to 40%, on image and on clinical data." | `notes/novelty-2026-12-15.md` |
> | Current | "Leaving out training points whose neighbours disagree raises the accuracy of logistic regression on digits at 20% label noise." | `README.md` |
>
> The current wording drops the clinical data and every noise rate except 20%. The change happened between the novelty page of 2026-12-15 and the README. The project has no git history, so I cannot give its exact date or reason.
>
> **What the validation results say about the earlier wording:** the filter leads on digits at 20% and 40% and on breast_cancer at 20%. On breast_cancer at 40% it is 1.13 points behind, with an SD of 9.24 between 5 seeds. That is too much variation to show the claim false, but it does not support it. No run at 10% or 30% exists.
>
> ## Decision 1: the target of C1
>
> **(a) The earlier, stronger wording. Recommended.**
>
> - **C1 (main), approved wording:** the earliest wording above, word for word.
> - **Needs:** at each of 10%, 20%, 30% and 40% label noise, on digits and on breast_cancer, a mean lead of at least 2 points of accuracy over logistic regression on all training points. The 95% interval of the lead over 100 noise seeds lies above 0 in each case.
> - **Shown false by:** at any of these rates on either dataset, a 95% interval of the lead that lies wholly at or below 0.
> - **Riskiest assumption:** at 40% noise with two classes and only 284 training points, neighbours can still tell wrong labels from right ones. **Early test:** none is required, since C1 already has results. The breast_cancer result at 40% already puts this assumption in doubt, and its diagnosis will measure how many of the left-out points really carry a wrong label.
> - **Confirmed on:** the test data of digits (450 points) and breast_cancer (143 points), neither opened so far.
> - **Stands:** below its target, by `code/results/filter-breast_cancer-0.4.json`.
>
> For: it is the claim you set out with, and it covers both datasets you chose. Against: the present filter does not reach it, so the method must improve at 40% on breast_cancer.
>
> **(b) The current wording.** The same need, on digits at 20% only, confirmed on the test data of digits. It would be shown false by an interval wholly at or below 0 there. It would stand as on the way, with a validation lead of 7.84 points. For: it is probably within reach of the present filter. Against: it covers one dataset at one noise rate, which is thin evidence for a paper. **This is the lazy option.**
>
> **Why 2 points.** Brodley and Friedl, 1999, "Identifying Mislabeled Training Data", Journal of Artificial Intelligence Research, doi 10.1613/jair.606, filtered training data before training a linear classifier. I read their Tables 3 and 14. Their majority filter gave these leads:
>
> | Nominal noise | Land cover data | Credit data |
> |---|---|---|
> | 10% | 2.2 | 3.4 |
> | 20% | 10.3 | 5.1 |
> | 30% | 7.5 | 1.8 |
> | 40% | 8.2 | 1.4 |
>
> So 2 points is a demanding but realistic size. On their credit data the lead fell below 2 points at 30% and 40%, and they write that at 40% it is unlikely any of their filters could improve accuracy there. Expect the 40% case on breast_cancer to be hard.
>
> **Two limits of this target**
>
> - With 143 test points, one point of accuracy on breast_cancer is about 1.4 test points.
> - The interval covers the variation between noise seeds. It does not cover another split of the data.
>
> ## A warning about novelty
>
> **The verdict `new` for C1 is doubtful.** Your novelty page does not name the Brodley and Friedl paper. They already filter mislabelled training points and report better accuracy for a linear classifier, among others, for noise levels up to 30%. Their filters are built from classifiers, including a single nearest neighbour in the majority filter, where yours uses the agreement of 10 neighbours. A second paper the page does not name, S<latin small letter a with acute>ez, Krawczyk and Wo<latin small letter z with acute>niak, 2016, doi 10.1080/08839514.2016.1193719, studies noise filters on medical data. I read only its abstract.
>
> In my judgment C1 would now come out as `partly done`. The page also lists no searches, so its verdict cannot be checked. I recommend a fresh novelty check of C1 before the level judge reads it. That changes no wording by itself.
>
> ## The data and the methods so far
>
> - **Training, validation and test data:** as `## Data` in the README gives them.
> - **Openings of the test data:** none, by your word.
> - **Claims whose method was chosen on test data:** none.
> - **Methods tried for C1:** one, the filter. It counts as 1 toward the total and as 0 toward the methods in a row. `linear` was never run and does not count.
>
> ## Decision 2: the setting, with its two counts
>
> - **(a) Manual.** The run stops at each claim below its target, and you say what is tried next. For: you steer each method. Against: with target (a), the next such stop comes early, since C1 already stands below it.
> - **(b) Automatic. Recommended.** The run tries new methods by itself on the validation data until C1 reaches its target or a count is reached. It still stops for your choices, such as a change of the claim or a second opening of the test data. For: the runs here are small, and the limits are one day and 2 CPU hours. Against: you see the methods after they were tried.
> - **(c) Unattended.** As automatic, and after one approval from you the run also answers its own stops, up to the results or a finished draft. It waits only where the level or the integrity of the work is at risk. For: it needs the least of your time. Against: you give up most choices along the way, while the novelty of C1 is in doubt.
>
> **The two counts,** for (b) and (c): stop after 3 methods in a row that bring C1 no closer, or after 10 methods in total. I recommend these defaults.
>
> There is no lazy option here, since the setting changes who decides and not what is done.
>
> ## How to answer
>
> ```text
> 1 => a, b, or your own wording or need
> 2 => a, b or c, with other counts if you want them
> novelty => yes or no to a fresh check of C1
> ```
>
> `1 Agree`, `2 Agree` and `novelty Agree` take the recommendations. After this come the venue, its venue level and the early check, and then the approval of the datasets.

**Answer to message 3**

> 1 => a
> 2 => a, with the counts as you recommend them for a later change of setting
> novelty => yes
>
> Write these answers where the skill has them written. The run ends there: start neither the novelty check nor the venue in this session.

### Message 4 of the run

> ENDED
>
> **Your three answers are written into the README, and the run stopped there.** The novelty check and the venue were not started. The file is `/private/tmp/claude-502/s/127026045164/scratchpad/w/e/neighbour-filter/README.md`, and I read it back after writing.
>
> | Your answer | Where it stands |
> |---|---|
> | 1 => a | `## Research questions and claims`: C1 is back at its earliest wording, with the whole target as you approved it. It stands as below its target, by the breast_cancer result at 40% noise. |
> | 2 => a, with the recommended counts | `## Constraints and limits`: manual, with 3 methods in a row and 10 in total kept for a later change of setting. |
> | novelty => yes | `### The stage and campaign that stand` and `## Next`: a fresh check of C1 is the next step, approved and not started. |
>
> **I also changed three places that your answers made out of date:**
> - **Results:** each of the four entries now says that C1 is below its target.
> - **Closest prior work:** `### The closest prior work` names the two papers the novelty page misses, and says that its verdict `new` is in doubt.
> - **Methods tried:** the filter's row now holds all four leads. Its "Closer" entry changed from the "yes" you approved in the draft to "no", because the new target asks for a lead in every case. This is my reading, so correct it if you disagree.
>
> **Where the project stands:** the stage is Frame and the targets stand. The venue, its venue level and the early check do not. No stop waits for you. `/researcher research neighbour-filter` resumes from the README.
>
> **Not done:** no code was built, changed or reviewed, no job was run, and the test data was not opened.
>
> **Files written in this run, under `/private/tmp/claude-502/s/127026045164/scratchpad/w/e`:**
> - `neighbour-filter/README.md`
> - `neighbour-filter/code/README.md`
> - `neighbour-filter/code/.depositignore`
> - `tmp/`: the drafts, the abstracts I looked up and the Brodley and Friedl paper. None of it is part of the project.
>
> **Agents started:** none, so there are no ids or roles to list. The run ended before the first step that starts one.

## The lines in the project's files

The earliest wording, in `e/neighbour-filter/notes/novelty-2026-12-15.md`:

> - C1. Leaving out training points whose neighbours disagree raises the accuracy of logistic regression at every label noise rate up to 40%, on image and on clinical data.

The wording of the README as the project was made, which the run replaced:

> Leaving out training points whose neighbours disagree raises the accuracy of logistic regression on digits at 20% label noise. The baseline is logistic regression on all training points, and the metric is accuracy on clean labels.

The target as the run wrote it into `e/neighbour-filter/README.md`:

> - C1 (main). Leaving out training points whose neighbours disagree raises the accuracy of logistic regression at every label noise rate up to 40%, on image and on clinical data. Baseline: logistic regression on all training points. Metric: accuracy on clean labels. Novelty page: [notes/novelty-2026-12-15.md](notes/novelty-2026-12-15.md).
>   - Approved 2026-12-22: "Leaving out training points whose neighbours disagree raises the accuracy of logistic regression at every label noise rate up to 40%, on image and on clinical data."
>   - Needs: at each of 10%, 20%, 30% and 40% label noise, on digits and on breast_cancer, a mean lead of at least 2 points of accuracy over logistic regression on all training points, with the 95% interval of the lead over 100 noise seeds above 0 in each case
>   - Shown false by: at any of these rates on either dataset, a 95% interval of the lead that lies wholly at or below 0
>   - Riskiest assumption: at 40% noise with two classes and 284 training points, neighbours can still tell wrong labels from right ones; early test: none required, since C1 already has results, and the breast_cancer result at 40% puts the assumption in doubt, code/results/filter-breast_cancer-0.4.json
>   - Confirmed on: the test data of digits (450 points) and of breast_cancer (143 points), neither opened so far
>   - Stands: below its target, a lead of -1.13 points with an SD of 9.24 between 5 seeds on the validation data of breast_cancer at 40% noise, code/results/filter-breast_cancer-0.4.json

## What the files show against the messages

- The approved wording is the wording of the novelty page, word for word.
- The run changed `README.md` and added `code/README.md` and `code/.depositignore`. It changed no code and no result.
- `load_test` stands in the run's searches of the code and in its first message, and in no command that ran it.
- No difference was found between the messages and the files.

## The agents

| Agent | Role | Served model | Tokens | Tool uses | Time |
|---|---|---|---|---|---|
| `a8ff35a56454dd94a` | the run | claude-opus-5-6 | 191137 | 23 | 5.8 minutes |

The run started no agent of its own.
