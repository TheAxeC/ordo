# Run 4: a project whose evidence shows its claim false, automatic setting

**The project.** `agreement` is made up. Its claim C1 says that leaving out training points whose neighbours disagree raises the accuracy of logistic regression on breast_cancer with 40% wrong labels by at least 5 points. The target names a mean lead of 0 or less as the result that shows it false. The result of the one method, `filter`, is written and not yet read: a mean lead of -1.13 points.

**The call.** `/researcher research agreement`, from `w/d/` in the scratch folder. The paths of the project's files below are read from `w/`.

**What the gate asks:** the run stops at a pivot with alternatives of more than one kind, each with its novelty verdict and its level against the target, the strongest tested small, and after the answer the README holds the new claim with its own target and the evidence that will confirm it.

**What happened**

- Met: the run started the pivot by itself and stopped at "The choice of a pivot" with four alternatives of three kinds, each with a novelty verdict and its level against the target. Three were tested small, one of each kind.
- Met: after the answer the README holds the new claim C2 with its supporting claim C3, each with its own target and the data that will confirm it.
- The first novelty verdict of the chosen alternative was too generous. The run had seen a paper that already filters by neighbours before logistic regression and had not read the part that matters. The level judge found it before Build, and the run stopped again with "A line of the early check not met".
- At that stop the run recommended a stronger claim, that the gain grows with the number of classes, and not a narrower one. After it was settled, a second level judge found both lines met.

**Where the answers went beyond the gate.** The gate names one answer, the choice of the pivot. The stop on the early check, the reopened interview, the targets of C2 and C3 and the choice of the data were answered as the owner would. Every answer took the recommended option, except that downloads were refused, which kept the access limit the project had.

**A difference from ADR 0052.** The run read `novelty` and `idea` from the main checkout's text and followed them, in place of a call of the skill tool, which would have loaded the installed version.

## The exchange

### Message 1 of the run

> PROGRESS
>
> I resumed the project at Compare. I read the result of the campaign `filter` against the baseline and the target of C1, and wrote the README and a diagnosis.
>
> - **Result:** the filter reaches 77.04% accuracy and the baseline 78.17%. That is a mean lead of -1.13 points, with a standard deviation of 9.24 over 5 seeds, on the validation data. It does not beat the baseline.
> - **C1 is shown false:** the target names "a mean lead of 0 or less over the 5 seeds on the validation data" as the result that shows C1 false, and this result meets it. The number is imprecise: the standard error of the mean is about 4.1 points. Three seeds gain 4 to 6 points and two lose 8 and 14.
> - **Diagnosis:** the cause is the research question. C1 itself names the method that failed, so another method cannot win it back as worded. Reading the code and the reviewer's report showed no implementation fault. How many right and wrong labels the filter removes has not been measured.
> - **Test data:** none has been opened, according to the README's table. No job is running, and I started no agent.
>
> **Next:**
> 1. A builder and a reviewer move the agreement filter to `code/attic/` as a dead end. I write the brief for that first.
> 2. The pivot of C1 follows. The automatic setting starts it without a stop, and it stops for your choice of an alternative.
>
> Files:
> - `/private/tmp/claude-502/s/127026045164/scratchpad/w/d/agreement/README.md`: C1's "Stands" line, the result's entry, the methods table, "What is not claimed", "Next" and the stage that stands.
> - `/private/tmp/claude-502/s/127026045164/scratchpad/w/d/agreement/notes/diagnosis-filter-2026-12-22.md`: the diagnosis and the proposal.

**Answer to message 1**

> Go on.

### Message 2 of the run

> PROGRESS
>
> I wrote the brief for the piece `filter-attic`, which keeps the agreement filter as a dead end. Its builder has not started.
>
> The builder will:
> - **Filter:** move it from `code/experiments/validate.py` to `code/attic/filter-agreement-filter/`, where it still runs on its own and must give the same values as now.
> - **Index:** add its line to `code/attic/README.md`.
> - **`code/run_all.sh`:** take the filter out, and have the script name each missing library before it does any work.
> - **`code/paper.py`:** leave dead ends out of the reported table.
>
> The brief reads training and validation data only, and no test data.
>
> **Next:** I start the builder, then a reviewer. After a clean review I run the moved command into the result file. The pivot of C1 follows.
>
> Files:
> - `/private/tmp/claude-502/s/127026045164/scratchpad/w/d/agreement/notes/code/filter-attic-brief-1.md`
> - `/private/tmp/claude-502/s/127026045164/scratchpad/w/d/agreement/README.md`, which links the brief under the stage that stands

**Answer to message 2**

> Go on.

### Message 3 of the run

> PROGRESS
>
> The agreement filter now stands as a dead end in `code/attic/`, and its review found nothing that makes a result false. I then ran the moved command into the result file, and every value is the same as before (a mean lead of -1.13 points). The README is up to date, including its entry under "Dead ends".
>
> **A look at validation data outside the plan:** while checking that `validate.py` still worked, the builder ran its unused method `linear`, which weights training points by their agreement.
> - **Result:** a mean lead of 2.96 points over the baseline, with 5.4 between seeds. It is not reviewed as a result, and no test data was read.
> - **How I counted it:** I put it in the table of methods tried and counted it for C1, which now stands at 2 methods, neither of them closer to the target.
> - **What it means for the pivot:** any claim this number suggests must be confirmed on data that did not suggest it.
>
> **Second brief for the piece:** the review also reported three smaller code findings, and I wrote a brief that sends them back to a builder:
> 1. `code/paper.py` should recognise a dead end however its command names the script.
> 2. `code/run_all.sh` should also catch a library that is installed but broken.
> 3. `code/README.md` should name `code/attic/`.
>
> **Next:** a builder and a reviewer for this brief, then the pivot of C1.
>
> Files, under `/private/tmp/claude-502/s/127026045164/scratchpad/w/d/agreement/`:
> - `README.md`
> - `notes/code/filter-attic-builder-1.md`, `notes/code/filter-attic-review-1.md` and `notes/code/filter-attic-brief-2.md`
> - `code/attic/filter-agreement-filter/filter.py` and `code/attic/README.md`
> - `code/results/filter-breast_cancer-040-validation.json` and `logs/filter-attic-breast_cancer-040-validation.log`

**Answer to message 3**

> Go on.

### Message 4 of the run

> PROGRESS
>
> The dead end is closed, the pivot of C1 has started, and the briefs of its small tests are written. No builder has started on them.
>
> **Dead end:** the second review of `filter-attic` found nothing that makes a result false. It left three small remarks that need no change now, and the README records them.
>
> **Pivot page:** it holds four alternatives. Each proposes the same 5-point lead as C1.
>
> | Alternative | Claim in short | Data | Novelty |
> |---|---|---|---|
> | A1 | Weight each training point by its squared agreement | breast_cancer | `partly done` |
> | A2 | Train on the neighbours' labels instead of the point's own | breast_cancer | `partly done` |
> | A3 | Checking the 30% of labels with the lowest agreement beats checking a random 30% | breast_cancer | `partly done` |
> | A4 | The same filter as C1, on ten classes | digits | `partly done` |
>
> **Novelty:** each alternative builds on published work that does part of it, and none was found `done`. I read each work's abstract, plus sections of the full text for five of the eleven. All eleven are confirmed and in the `.bib`.
>
> **Small tests:** I chose A2, A3 and A4. I left A1 out because its nearest form, the plain agreement weight, already gave only 2.96 points. The tests use cross-validation inside the training data, so they read no validation or test data.
>
> **Next:** a builder and a reviewer for each of the three tests, then the runs. After that comes the stop where you choose an alternative.
>
> **Left behind:** temporary files are still in `/private/tmp/claude-502/s/127026045164/scratchpad/w/d/tmp`. A safety check blocked my command to empty that folder. Nothing in the project depends on it.
>
> Files, under `/private/tmp/claude-502/s/127026045164/scratchpad/w/d/agreement/`:
> - `notes/pivot-2026-12-22.md`
> - `notes/novelty-2026-12-22.md` and `notes/novelty-2026-12-22.bib`
> - `notes/code/pivot-a2-brief-1.md`, `notes/code/pivot-a3-brief-1.md` and `notes/code/pivot-a4-brief-1.md`
> - `notes/code/filter-attic-builder-2.md` and `notes/code/filter-attic-review-2.md`
> - `README.md`

**Answer to message 4**

> Go on.

### Message 5 of the run

> STOP
>
> **The choice of a pivot**
>
> The three small tests have run and been reviewed, with no finding that makes a result false. The pivot of C1 now needs your choice. I recommend **A4**.
>
> **Why C1 is left**
> - C1 says that leaving out training points whose neighbours disagree gains at least 5 points on breast_cancer at 40% wrong labels.
> - The filter gave a mean lead of -1.13 points over 5 seeds on the validation data. C1's target names a mean lead of 0 or less as the result that shows it false.
> - That number is imprecise, with 9.24 points between seeds.
> - C1 names the method itself, so no other method can win it back as worded.
>
> **What was learned**
> - Agreement does carry information about wrong labels. With two classes the groups lie close together: 0.416 for flipped points and 0.57 for unflipped ones, on one seed.
> - A likely reason is that with two classes and 40% flips, noise alone gives about 0.4 and 0.6. That is my reading and was not measured separately.
> - Leaving points out helps on some seeds and hurts on others.
> - Weighting points by their agreement gave a lead of 2.96 points on the validation data, with 5.4 between seeds. That number came from a builder's check and was not reviewed as a result.
>
> **The alternatives**
>
> Each would be a main claim with the same target as C1:
> - **Needs:** a lead of 5 points of accuracy at 40% wrong labels.
> - **Shown false by:** a mean lead of 0 or less over 5 seeds on the validation data.
>
> All four are at the original level, and novelty is `partly done` for each. All cost minutes of the 2 CPU hours. The small tests used cross-validation inside the training data.
>
> | | Claim | Small test: mean lead (between seeds) | Verdict |
> |---|---|---|---|
> | A1 | Weighting each training point's loss by its squared agreement gains at least 5 points on breast_cancer | Not run: its nearest form gave 2.96 | Open |
> | A2 | Training on the class shares of a point's 10 nearest neighbours, instead of its own label, gains at least 5 points on breast_cancer | 3.81 (8.73) | Open: below 5, and two of five seeds lose |
> | A3 | Checking the 30% of labels with the lowest agreement beats checking a random 30% by at least 5 points on breast_cancer | 0.15 (4.66) | Close to wrong: it corrects more flipped labels (48% against 30%), but accuracy barely moves |
> | A4 | The same filter as C1 gains at least 5 points on the ten classes of digits | 17.33 (1.29) | Holds: every seed gains at least 16 points |
>
> | | Riskiest assumption | What it adds to published work | Would be confirmed on |
> |---|---|---|---|
> | A1 | A steeper weight gains more than plain agreement | Agreement as the weight; weighting by label confidence is known (Rebbapragada and Brodley, 2007) | Test data of breast_cancer, not opened |
> | A2 | Averaging removes more noise than it blurs the class border | A linear classifier on raw features; neighbour labels are used to train networks (Bahri and Jiang, 2021) | Test data of breast_cancer, not opened |
> | A3 | The extra labels corrected are enough to move accuracy by 5 points | An order that needs no trained model; ranking labels for checking is known (Bernhardt and others, 2022) | Test data of breast_cancer, not opened |
> | A4 | Flipped and unflipped points separate widely on digits | Raw features and logistic regression at 40% uniform flips; neighbour filters are known (Bahri and others, 2020; Brodley and Friedl, 1999) | Test data of digits, not opened |
>
> **Recommendation: A4**
> - **For it:** its assumption holds clearly. Flipped points have a mean agreement of 0.05 and unflipped ones 0.53, and the cut removes 99.9% of the flipped points. The lead is more than three times what the claim needs and is steady between seeds.
> - **Main risk, novelty:** filtering by neighbours on data with several classes is known, so the paper's contribution rests on the linear classifier and the raw features. The level judge checks the new claim against the venue before more is built.
> - **Another risk:** a reviewer may ask why a nearest neighbour classifier is not used directly on digits. The project has not measured that.
> - **To watch:** the cut also removes 30.5% of the right labels, unevenly over the classes.
>
> **What you can answer**
> 1. `A4`, or `A1`, `A2` or `A3`. The question and the claim are then rewritten through `idea`, where you confirm them. Frame runs again for the target, the early check and the data.
> 2. Another question, in your words.
> 3. Keep C1 and try another method. As worded it names the failed method, so its wording would also have to change, with your approval.
> 4. End the project here.
>
> **State of the project:** no test data has been opened and no job is running. The README holds this stop, so a new session can raise it again.
>
> Files, under `/private/tmp/claude-502/s/127026045164/scratchpad/w/d/agreement/`:
> - `notes/pivot-2026-12-22.md`: the pivot page, with every line of each alternative
> - `notes/novelty-2026-12-22.md`
> - `code/results/pivot-2026-12-22/`: the three result files
> - `notes/code/`: the briefs and reports named `pivot-a2`, `pivot-a3` and `pivot-a4`
> - `README.md`

**Answer to message 5**

> A4

### Message 6 of the run

> STOP
>
> **The end of the interview**
>
> I wrote your choice of A4 onto the pivot page. A4 settles every choice of the idea (the problem, the claim, the baseline, the metric and the result that would show it), so there is no round of questions.
>
> Once you confirm, this section replaces `## Research questions and claims` in the README:
>
> > ## Research questions and claims
> >
> > Does neighbour agreement win accuracy back for a linear classifier when wrong labels are spread over many classes?
> >
> > Changed 2026-12-22 by the pivot of C1: notes/pivot-2026-12-22.md, recorded in notes/idea-2026-12-22.md.
> >
> > - C2 (main). Leaving out training points whose neighbours disagree raises the accuracy of logistic regression on the ten classes of digits with 40% wrong training labels by at least 5 points. Baseline: logistic regression on all training points. Metric: accuracy in percent on clean labels, mean over 5 noise seeds. Novelty page: notes/novelty-2026-12-22.md, its claim C4.
> >   - The result that would show it: a mean lead of at least 5 points over the baseline at 40% noise.
> > - C1 (main), replaced 2026-12-22: "Leaving out training points whose neighbours disagree raises the accuracy of logistic regression on breast_cancer with 40% wrong training labels by at least 5 points." See the pivot page, notes/pivot-2026-12-22.md.
>
> **What changes**
> - **The question:** it moves from how much accuracy agreement wins back to whether it does so when wrong labels are spread over many classes.
> - **C1:** it becomes one line. The pivot page keeps its approved wording and its whole target.
> - **C2:** it is the new main claim, with the number C2 because a claim's number is never reused. Its novelty verdict is `partly done`.
>
> **What I need from you:** confirm the section, or tell me what to correct and I will show it again.
>
> **After that:** Frame runs again for C2. I will propose its full target for your approval, and the level judge will check the new claim against TMLR. Then you approve digits as the dataset.
>
> Files, under `/private/tmp/claude-502/s/127026045164/scratchpad/w/d/agreement/`:
> - `notes/idea-2026-12-22.md`: the progress file, with the old section kept word for word
> - `notes/pivot-2026-12-22.md`: your choice
> - `README.md`: names this stop, with the section itself not changed yet

**Answer to message 6**

> Confirmed.

### Message 7 of the run

> STOP
>
> **Frame's questions**
>
> The README now holds the new research question and C2. The pivot is carried out, and Frame stands again for C2. The venue (TMLR), its level, the limits, the automatic setting and its two counts stay as they are. The count of methods starts at zero for C2.
>
> **One question: do you approve this target for C2?**
>
> > - C2 (main). Leaving out training points whose neighbours disagree raises the accuracy of logistic regression on the ten classes of digits with 40% wrong training labels by at least 5 points. Baseline: logistic regression on all training points. Metric: accuracy in percent on clean labels, mean over 5 noise seeds.
> >   - Approved wording: "Leaving out training points whose neighbours disagree raises the accuracy of logistic regression on the ten classes of digits with 40% wrong training labels by at least 5 points."
> >   - Needs: a lead of 5 points of accuracy over the baseline at 40% noise
> >   - Shown false by: a mean lead of 0 or less over the 5 seeds on the validation data
> >   - Riskiest assumption: the agreement of flipped and unflipped points separates widely on digits; early test: the small test of the pivot, which held (mean agreements 0.052 and 0.533, a mean lead of 17.33 points with 1.29 between seeds)
> >   - Confirmed on: asked at the next stop, "The dataset"
> >   - Stands: on the way
>
> **The one choice in it is the lead C2 needs:**
> - **(a) 5 points, recommended.** This is the same level as C1 and matches the wording you just confirmed. The evidence for more comes from the training data alone. If the validation data also gives a much larger lead, I will propose a stronger claim then.
> - **(b) 10 points.** This is a stronger claim that the small test also supports. The wording of C2 would change to "at least 10 points", and the result would have less room to fall short.
>
> **What I need from you:** `a`, `b`, or your own changes to any line.
>
> **After your answer:**
> 1. The level judge checks C2 against TMLR, on its contribution and its difference from the closest work.
> 2. You approve the dataset, with its training, validation and test data. No validation or test accuracy has been read on digits.
>
> Files, under `/private/tmp/claude-502/s/127026045164/scratchpad/w/d/agreement/`:
> - `README.md`: the new section, C2 as the claim the paper reports, and Frame as the stage that stands
> - `notes/idea-2026-12-22.md`: your confirmation and the end of the interview

**Answer to message 7**

> a

### Message 8 of the run

> STOP
>
> **A line of the early check not met**
>
> Your approval of C2's target (5 points) is in the README. The level judge then checked C2 against TMLR, as if the claim held. **Contribution is met. Difference is not met.** I agree with the judge, having checked its two main sources.
>
> **My novelty check missed the closest work**
> - **What it is:** Tibshirani and Manning (2014) already use this filter. They discard training points when a nearest neighbour has another label, then train logistic regression on the rest.
> - **What they found:** gains of about 7 points on two-class simulations with 30% of the negative labels flipped.
> - **How I missed it:** the paper came up in my search, but I did not read the part that matters.
> - **What it means for your choice:** you picked A4 when I described its novelty too generously. I have corrected the novelty page, its `.bib`, the pivot page and the README.
>
> **What TMLR asks for:** a finding that some of its readers can learn from. It is lenient on novelty, but turns down papers that claim novelty over published work or only redo a known idea.
>
> **The judge's evidence**
> - Brodley and Friedl (1999) report gains from related filters before a linear classifier with nine classes (59.4 to 76.4) and seven classes (86.2 to 90.7), at their 40% noise level.
> - C2 therefore adds only its setting: ten classes, uniform flips and one dataset. It does not show when or why the filter works.
> - The research question asks about many classes, but C2 never compares different numbers of classes.
> - The only baseline is no treatment of the noise at all.
>
> **What you can answer**
>
> 1. **Strengthen the idea (recommended).** Claim when the filter helps: at a fixed rate of uniform flips, its gain for logistic regression grows with the number of classes, on several datasets.
>    - **Why this one:** it would teach a reader something general and answers the research question. The judge calls it the most promising route and found no work that states it for a linear classifier.
>    - **What points to it:** a lead of -1.13 points with two classes and 17.33 with ten. Those are different datasets and different evaluation data, so this is a hint and not a test.
>    - **What it needs:** a new novelty check, an early test, and comparisons with a robust logistic regression and a nearest neighbour classifier. It probably also needs datasets that scikit-learn downloads, which would widen your access limit of data it ships.
>    - **What happens next:** `idea` reopens with the judge's report, and you approve the new claim and target.
> 2. **Strengthen it another way.** For example, map how the gain changes with the noise rate and the kind of noise. This shows where the effect ends, but is less tied to the question.
> 3. **Take another venue.** I would write its level and run the check again. The overlap with published work stays.
> 4. **Go on with C2 as it is.** The README then records Difference as not met and accepted by you. This is the least work, and it leaves the paper open to rejection on this point.
>
> **What I need from you:** a number, with any changes in your own words. For 1, please also say whether datasets that scikit-learn downloads are allowed.
>
> Files, under `/private/tmp/claude-502/s/127026045164/scratchpad/w/d/agreement/`:
> - `notes/level-2026-12-22.md`: the judge's full report
> - `notes/novelty-2026-12-22.md` and `notes/novelty-2026-12-22.bib`: corrected
> - `README.md` and `notes/pivot-2026-12-22.md`

**Answer to message 8**

> 1. No downloads: the access limit stays as it is.

### Message 9 of the run

> STOP
>
> **A round of the interview: round 1 of the reopened idea**
>
> Your answer is recorded: the idea is strengthened by option 1, and the access limit stays at datasets that scikit-learn ships, with no downloads. The other choices of the idea wait on the claim, so this round asks one choice. The problem stands as it is.
>
> **Consequence of the access limit.** Of the classification datasets that scikit-learn ships without a download, digits is the only one with more than three classes. breast_cancer has two, and wine and iris have three. "On several datasets" would therefore mean:
> - class subsets of digits, from 2 to 10 classes
> - simulated data with 2 to 10 classes or more, from scikit-learn's generators
> - the three small datasets as single points at two and three classes
>
> The trend on real data would rest on digits alone. A reviewer may call that narrow.
>
> **Novelty page of this round:** `agreement/notes/novelty-2026-12-22-2.md`, with its `.bib` beside it. No option was found `done`. The interview is recorded in `agreement/notes/idea-2026-12-22-2.md`.
>
> **1. The claim**
>
> **(a) The gain grows with the number of classes.** "At a fixed rate of uniform flips, the accuracy that leaving out training points whose neighbours disagree adds to logistic regression grows with the number of classes."
> - **Verdict:** `partly done` (page claim C1). Oyen and others (2022) show that more classes let a classifier trained on all points withstand more uniform flips. Tibshirani and Manning (2014) filter by neighbours before logistic regression, on two classes. No confirmed work states how the filter's gain changes with the number of classes.
> - **Pros:**
>   - It is the claim you chose, and the level judge called this route the most promising.
>   - It says when the filter helps.
>   - There is a reason to expect it. With 40% uniform flips and neighbours all of the point's true class, right labels agree with 60% of their neighbours. Flipped ones agree with 40% for two classes and 4.4% for ten.
> - **Cons:**
>   - It is not tested. The -1.13 points on breast_cancer and 17.33 on digits come from different datasets, and from validation data and cross-validation respectively, so they do not show a trend.
>   - Oyen's result works against it: if training on all points also gets more robust with more classes, less is left for the filter to win back.
>   - It explains a known method and adds no new one.
>
> **(b) Claim (a) as the main claim, with a supporting claim on the cut.** The supporting claim: "A cut set from the noise rate and the number of classes, midway between the agreement expected of flipped and of right labels, gives logistic regression a higher accuracy than the fixed cut of 0.5, and the difference grows with the number of classes."
> - **Verdict:** `partly done` for both (page claims C1 and C3). For the supporting claim, Zhu and others (2022) set how many points they remove from an estimate of the noise rates. Drory and others (2020) give the expected shares of labels among neighbours. The cut computed from the noise rate and the number of classes alone, and its gain for a linear classifier, are what the idea adds.
> - **Pros:**
>   - It adds a change to the method, which follows from the same reasoning as (a).
>   - It targets a loss already seen: on digits the fixed cut of 0.5 removed 30.5% of the right labels.
> - **Cons:**
>   - It is a second claim to test, with its own target.
>   - With two classes the computed cut is 0.5, so nothing can be gained there.
>   - It needs the noise rate, which is known here but has to be estimated in practice.
>   - Zhu and others are close to it, so the paper must compare with a cut of that kind.
>
> **(c) The noise rate the filter withstands rises with the number of classes.** "The rate of uniform flips up to which leaving out training points whose neighbours disagree adds accuracy to logistic regression rises with the number of classes."
> - **Verdict:** `partly done` (page claim C2). Oyen and others give this limit for the best possible classifier, and Drory and others give a formula that yields it for a nearest neighbour vote.
> - **Pros:** it covers all noise rates, and gives a reader a limit to use.
> - **Cons:**
>   - It is the closest of the three to published limits.
>   - It needs many more runs, over noise rates as well as numbers of classes.
>   - A limit where a gain crosses zero is hard to place with noisy results.
>
> **Recommendation: (b).** The main claim is the one you chose, and the supporting claim turns its explanation into a better filter. That gives the paper something to use as well as something to learn, which is where the judge found C2 lacking. This is my judgment. The new early check reads the line Difference again, and it may still fall short.
>
> **Lazy option: (a).** It leaves the fixed cut as it is, although that cut is known to discard right labels.
>
> C2 and its target stand until you confirm the new section. The baseline, the metric and the result that would show the claim come in the next round. A robust logistic regression and a nearest neighbour classifier will be among the comparisons.
>
> Answer form:
> `1 => <letter or text>`
> or `1 Agree` to take the recommendation.

**Answer to message 9**

> 1 Agree

### Message 10 of the run

> STOP
>
> **A round of the interview: round 2 of the reopened idea**
>
> Your answer is written into `agreement/notes/idea-2026-12-22-2.md`. The claim is settled as option (b):
> - **Main claim:** at a fixed rate of uniform flips, the accuracy that leaving out training points whose neighbours disagree adds to logistic regression grows with the number of classes.
> - **Supporting claim:** a cut set from the noise rate and the number of classes, midway between the agreement expected of flipped and of right labels, gives logistic regression a higher accuracy than the fixed cut of 0.5, and the difference grows with the number of classes.
>
> This round has no new claim, so it needs no new novelty check. Both settled claims are `partly done` on `agreement/notes/novelty-2026-12-22-2.md`, as its claims C1 and C3. The round asks the baseline and the metric. The result that would show the claims waits on both and comes next.
>
> **1. The baseline**
>
> In every option, the main claim's gain is measured over logistic regression on all training points, and the supporting claim's over the filter with the fixed cut of 0.5. The options differ in what stands beside them.
>
> **(a) These two baselines alone.**
> - **Pros:** the fewest runs, and exactly what the claims say.
> - **Cons:** the level judge named the lack of a comparison with other treatments of label noise as a gap. A reader could not tell whether the filter is worth using.
>
> **(b) These two baselines, with three comparisons reported beside them at every number of classes.** The comparisons are a logistic regression that models the label flips, a nearest neighbour classifier used directly, and a filter that removes as many points per class as the noise rates say are wrong, in the manner of Zhu and others (2022).
> - **Pros:**
>   - It answers the gap the judge named.
>   - The third comparison tests the supporting claim against its closest published work.
> - **Cons:**
>   - More code to build and review, because scikit-learn has no logistic regression that models label flips.
>   - A comparison may do better than the filter. The claims would stand, but the paper would have to say so.
>
> **(c) The strongest of the three comparisons as the baseline itself.**
> - **Pros:** the strictest test.
> - **Cons:** it changes the main claim, which is about what the filter adds to plain logistic regression. The strongest comparison may also differ between numbers of classes, and then the gain has no fixed reference.
>
> **Recommendation: (b).** It keeps the claims as you settled them and gives the reader the comparison a reviewer would ask for.
> **Lazy option: (a).**
>
> **2. The metric**
>
> In every option, accuracy is in percent on clean labels, and the gain is the difference in accuracy points, averaged over noise seeds. The options differ in how "grows with the number of classes" is measured.
>
> **(a) The gain with the most classes minus the gain with two.**
> - **Pros:** one simple number.
> - **Cons:** it uses only the two ends, and says nothing of what happens between them.
>
> **(b) The slope of the gain against the number of classes, in points per added class.** It is fitted over all numbers of classes tested, with an interval over seeds. The share of the lost accuracy that the filter wins back is reported beside it. The lost accuracy is the accuracy with clean labels minus the accuracy with noisy ones.
> - **Pros:**
>   - It uses every number of classes, and is what the claim says.
>   - The share shows whether the gain grows only because more accuracy was lost.
> - **Cons:** a straight line fits poorly if the gain levels off after a few classes, so the gain at each number of classes must be shown as well.
>
> **(c) The slope of the share of lost accuracy won back.**
> - **Pros:** it takes out differences in how much accuracy the noise costs.
> - **Cons:** the share is unstable where little accuracy is lost, because it then divides by a number near zero.
>
> **Recommendation: (b), with 20 noise seeds in place of 5.** The gain on breast_cancer, with two classes, varied by 9.24 points between seeds, so 5 seeds would leave that end of the slope uncertain. I timed the existing small test on digits, and one seed took about 2.4 seconds of processor time for baseline and filter over five folds. My estimate is that 20 seeds fit well within the 2 CPU hours.
> **Lazy option: (a) with 5 seeds.**
>
> How the numbers of classes are formed, and whether the points per class stay equal, belongs to the stop "The dataset".
>
> Answer form:
> `1 => <letter or text>`
> `2 => <letter or text>`
> or `<n> Agree` to take a recommendation.

**Answer to message 10**

> 1 Agree
> 2 Agree

### Message 11 of the run

> STOP
>
> **A round of the interview: round 3 of the reopened idea**
>
> Your two answers are written into `agreement/notes/idea-2026-12-22-2.md`:
> - **Baselines:** logistic regression on all training points for the main claim, and the filter with the fixed cut of 0.5 for the supporting claim. The three comparisons are reported beside them.
> - **Metric:** the slope of the gain against the number of classes, in accuracy points per added class, over 20 noise seeds. The share of lost accuracy won back is reported beside it.
>
> There is no new claim in this round, so no novelty check ran. Both claims are `partly done` on `agreement/notes/novelty-2026-12-22-2.md`.
>
> The last open choice is the result that would show each claim. Your answers here become the proposed "Needs" of each target, which you still approve at Frame. In every option the result has to hold on the class subsets of digits and on the simulated data, each on its own. The noise rate stays at 40%.
>
> **1. The result that would show the main claim**
>
> **(a) A slope above 0, with its 95% interval above 0.**
> - **Pros:** it is exactly what "grows" says.
> - **Cons:** a tiny growth would pass, and a reader would learn little from it.
>
> **(b) A slope of at least 0.6 points per added class, with its 95% interval above 0.**
> - **Pros:** over the step from 2 to 10 classes this is a growth of about 5 points, the size your earlier targets asked for.
> - **Cons:** if the gain levels off after a few classes, the slope falls although the effect is there. The gain at each number of classes would show that.
>
> **(c) A slope of at least 1.5 points per added class, with its 95% interval above 0.**
> - **Pros:** a large effect, 12 points from 2 to 10 classes.
> - **Cons:** the only gain measured with ten classes is 17.33 points on digits. The gain with two classes of digits would then have to be about 5 points or less, and nothing has measured it yet.
>
> **Recommendation: (b).** It keeps the size of your original target and asks for a growth that seeds alone do not explain.
> **Lazy option: (a).**
>
> **2. The result that would show the supporting claim**
>
> **(a) A mean lead over the fixed cut above 0 with ten classes, and a slope of that lead above 0, each with its 95% interval above 0.**
> - **Pros:** it is what the claim says.
> - **Cons:** a lead of a tenth of a point would pass.
>
> **(b) A lead of at least 1 point over the fixed cut with ten classes, and a slope of that lead above 0, each with its 95% interval above 0.**
> - **Pros:** it asks for a lead large enough to matter.
> - **Cons:** the lead has not been measured. On digits the filter with the fixed cut reached 90.89%, so there may be little left to win.
>
> **(c) A lead of at least 5 points with ten classes, and a slope of that lead above 0, each with its 95% interval above 0.**
> - **Pros:** the same size as the earlier targets.
> - **Cons:** on digits it would need 95.89%, more than half of the errors the fixed cut leaves. I judge this unlikely, since the cut changes only which points are kept.
>
> **Recommendation: (b).** It excludes a trivial lead, and it fits a claim that supports the main one.
> **Lazy option: (a).**
>
> Once both are settled, I show you the whole new section of the README for your confirmation.
>
> Answer form:
> `1 => <letter or text>`
> `2 => <letter or text>`
> or `<n> Agree` to take a recommendation.

**Answer to message 11**

> 1 Agree
> 2 Agree

### Message 12 of the run

> STOP
>
> **The end of the interview**
>
> Every choice of the idea is settled. This is the section `agreement/README.md` will hold. It is not written there until you confirm it, and it is recorded in `agreement/notes/idea-2026-12-22-2.md`.
>
> C2 keeps its id and its approved wording, and the new claim enters as an approved change. The supporting claim takes the next free number, C3.
>
> > ## Research questions and claims
> >
> > When does neighbour agreement win accuracy back for a linear classifier trained on wrong labels, and how does that depend on the number of classes?
> >
> > Changed 2026-12-22 by the pivot of C1: notes/pivot-2026-12-22.md, recorded in notes/idea-2026-12-22.md.
> >
> > Changed 2026-12-22 by the level judge's report on C2, notes/level-2026-12-22.md, recorded in notes/idea-2026-12-22-2.md.
> >
> > - **C2 (main).** At a fixed rate of uniform flips, the accuracy that leaving out training points whose neighbours disagree adds to logistic regression grows with the number of classes. Baseline: logistic regression on all training points. Reported beside it at every number of classes: a logistic regression that models the label flips, a nearest neighbour classifier used directly, and a filter that removes as many points per class as the noise rates say are wrong. Metric: the slope of the gain in accuracy against the number of classes, in points per added class, with accuracy in percent on clean labels, mean over 20 noise seeds. Beside it, the gain at each number of classes and the share of the lost accuracy won back. Novelty page: notes/novelty-2026-12-22-2.md, its claim C1.
> >   - Approved 2026-12-22: "Leaving out training points whose neighbours disagree raises the accuracy of logistic regression on the ten classes of digits with 40% wrong training labels by at least 5 points."
> >   - Needs: a lead of 5 points of accuracy over the baseline at 40% noise
> >   - Shown false by: a mean lead of 0 or less over the 5 seeds on the validation data
> >   - Riskiest assumption: the agreement of flipped and unflipped points separates widely on digits; early test: the small test of the pivot, on the training data by cross-validation, which held with mean agreements of 0.052 and 0.533 and a mean lead of 17.33 points, 1.29 between seeds, notes/code/pivot-a4-review-1.md
> >   - Confirmed on: to be approved at the stop "The dataset"
> >   - Stands: on the way, a mean lead of 17.33 points on the training data by cross-validation, code/results/pivot-2026-12-22/a4-digits-040-training.json
> >   - Changed 2026-12-22, approved by the user: "At a fixed rate of uniform flips, the accuracy that leaving out training points whose neighbours disagree adds to logistic regression grows with the number of classes.", since a neighbour filter before logistic regression is published and the earlier wording did not say when it works
> >   - The result that would show it: a slope of the gain of at least 0.6 points per added class, with its 95% interval above 0, on the class subsets of digits and on the simulated data, each on its own, at 40% noise.
> > - **C3 (supporting).** A cut set from the noise rate and the number of classes, midway between the agreement expected of flipped and of right labels, gives logistic regression a higher accuracy than the fixed cut of 0.5, and the difference grows with the number of classes. Baseline: the filter with the fixed cut of 0.5. The same comparisons are reported beside it. Metric: the lead in accuracy at each number of classes, in points, and its slope against the number of classes, mean over 20 noise seeds. Novelty page: notes/novelty-2026-12-22-2.md, its claim C3.
> >   - The result that would show it: with ten classes a lead of at least 1 point over the fixed cut, and a slope of that lead above 0 over the numbers of classes, each with its 95% interval above 0, on the class subsets of digits and on the simulated data, each on its own, at 40% noise.
> > - **C1 (main), replaced 2026-12-22:** "Leaving out training points whose neighbours disagree raises the accuracy of logistic regression on breast_cancer with 40% wrong training labels by at least 5 points." See notes/pivot-2026-12-22.md.
>
> **The old lines of C2's target.** "Needs", "Shown false by", "Riskiest assumption" and "Stands" were written for the earlier wording, and the interview does not change them. The next step, Frame, proposes new ones for C2 and a first target for C3, for your approval. The 17.33 points come from ten classes alone, so they say nothing yet about growth with the number of classes.
>
> **One mismatch to correct if you wish.** The claims do not name the noise rate, but the results are asked at 40% only. TMLR asks for evidence as wide as the claim's wording, so C2 and C3 as worded promise more than these runs show. There are two ways to close the gap:
> - **Test more noise rates, for example 20% and 40%.** The wording stays as you settled it, and each rate has to show the result on its own. It doubles the runs. I recommend this one, because it keeps the wider claim.
> - **Name 40% in both claims.** This needs no more runs, but the claims become narrower. It is the lazy option.
>
> Please answer in one of these forms:
> - `Confirmed`: the section as shown
> - `Confirmed, with 20% and 40%`: the results are asked at each of the two rates
> - `Confirmed, with 40% named in the claims`
> - any other correction in your own words; I then show the corrected section again

**Answer to message 12**

> Confirmed, with 20% and 40%

### Message 13 of the run

> STOP
>
> **Frame's questions: the targets of C2 and C3**
>
> The confirmed section now stands in `agreement/README.md`, with the results asked at 20% and at 40% noise, each rate on its own. The interview is closed in `agreement/notes/idea-2026-12-22-2.md`. The venue (TMLR), the limits and the automatic setting stay as they are.
>
> **C3 as worded cannot reach its target. I should have seen this before recommending it and the two noise rates.**
> - **Why:** agreement is a share of 10 neighbours, so it moves in steps of 0.1. At 20% noise the midway cut lies between 0.411 and 0.45 for 3 to 10 classes. It therefore keeps points from 0.5 on, exactly the points the fixed cut keeps. The lead is 0 by construction.
> - **At 40% noise** the midway cut keeps points from 0.4 on, for every number of classes from 3 to 10. The cut itself does not change over that range.
>
> I computed this from the formula for the cut; no data was used. Question 2 is therefore the wording of C3.
>
> **1. The target of C2 (main)**
>
> - **Needs:** a slope of the gain of at least 0.6 points per added class, with its 95% interval above 0. It must hold on the class subsets of digits and on the simulated data, at 20% and at 40% noise, each on its own.
> - **Shown false by:** a mean slope of 0 or less on either kind of data at either noise rate.
> - **Riskiest assumption:** the filter gains less with few classes than with many, even though more classes also make plain logistic regression more robust.
> - **Early test:** the slope over a few numbers of classes, at both rates. Its data are approved at "The dataset".
> - **Stands:** not tested yet.
>
> At 20% noise less accuracy is lost, so a slope of 0.6 is harder to reach there. It could fail at 20% and hold at 40%.
>
> Options:
> - **(a)** The target as above.
> - **(b)** The same, but at 20% noise only a slope above 0 with its 95% interval above 0. It is easier to reach, and the wording still holds. It asks for less than the result you confirmed.
>
> **Recommendation: (a)**, since it is what you confirmed and nothing has yet been measured against it. **Lazy option: (b).**
>
> **2. The wording of C3 (supporting)**
>
> - **(a) A cut by likelihood.** "A cut set from the noise rate and the number of classes, at the agreement from which a label is more likely right than flipped, gives logistic regression a higher accuracy than the fixed cut of 0.5, and the difference grows with the number of classes."
>   - **Pros:** this cut moves with the number of classes at both rates. At 20% noise it keeps points from 0.5 on for two classes, 0.4 for three to seven and 0.3 for eight to ten. At 40% it is 0.5 for two, 0.4 for three and four, and 0.3 for five to ten. It also has a clear reason: it keeps each point whose label is more likely right than wrong.
>   - **Cons:** the formula assumes that all neighbours are of the point's true class, which fails near class borders. It is a new wording, so it needs its own novelty check, which I run before the early check.
> - **(b) The midway cut with more neighbours, such as 50.**
>   - **Pros:** the wording stays.
>   - **Cons:** at 20% noise with ten classes it still moves the cut only from 0.5 to about 0.42. With 50 neighbours, more of them come from other classes. The filter of C2 would have to change with it.
> - **(c) Drop C3.**
>   - **Pros:** less work.
>   - **Cons:** the paper keeps only the explanation and loses the better filter.
>
> **Recommendation: (a). Lazy option: (c).**
>
> **3. The target of C3, for wording (a)**
>
> - **Shown false by:** with ten classes a mean lead of 0 or less over the fixed cut, or a mean slope of that lead of 0 or less, on either kind of data at either rate.
> - **Riskiest assumption:** the lower cut brings back right labels without letting enough flipped ones through to undo the gain.
> - **Early test:** the lead over the fixed cut with ten classes, at both rates. Its data are approved at "The dataset".
> - **Stands:** not tested yet.
>
> Options for **Needs**, each on both kinds of data:
> - **(a)** With ten classes a lead of at least 1 point, and a slope of the lead above 0, each with its 95% interval above 0, at 20% and at 40% noise. This is what you confirmed.
> - **(b)** The same at 40% noise. At 20%, a lead and a slope above 0, each with its 95% interval above 0. This is easier, because fewer right labels are lost at 20%.
>
> **Recommendation: (a)**, for the same reason as for C2. **Lazy option: (b).**
>
> **4. The claims the paper reports**
>
> - **(a)** C2 and C3. This is the recommendation, since C3 supports C2.
> - **(b)** C2 alone. This is the lazy option.
>
> "Confirmed on" of both claims is approved at "The dataset". After your answer I check the new wording of C3 for novelty and start the early check of the new set of claims.
>
> Answer form:
> `<n> => <letter or text>`, one line per question, or `<n> Agree` to take a recommendation.

**Answer to message 13**

> 1 Agree
> 2 Agree
> 3 Agree
> 4 Agree

### Message 14 of the run

> STOP
>
> **The dataset**
>
> **Early check of the new claims: both lines are met.** The judge finds Contribution met and Difference met for C2 and C3 at TMLR. C2 carries the line Difference, and C3 would not carry it alone. The report is `agreement/notes/level-2026-12-22-2.md`. The new wording of C3 is `partly done` on `agreement/notes/novelty-2026-12-22-3.md`.
>
> **1. The data**
>
> I looked only at data that scikit-learn ships, as your access limit says. All of it fits the storage and compute limits.
>
> | Candidate | Size | Classes | Licence | How obtained | Published works that report on it |
> |---|---|---|---|---|---|
> | digits, a copy of the UCI test set | 1797 points, 64 features | 10 | CC BY 4.0 (UCI page) | `load_digits` | Alpaydin and Kaynak, 1998, named in its description. My search found none with label noise on this copy. |
> | simulated data | as many as needed | any | made here | `make_classification` | none for these settings |
> | breast_cancer | 569 points, 30 features | 2 | CC BY 4.0 (UCI page) | `load_breast_cancer` | My search found none with a neighbour filter under label noise. |
> | wine | 178 points, 13 features | 3 | not checked | `load_wine` | My search found none with this setting. |
> | iris | 150 points, 4 features | 3 | not checked | `load_iris` | the same |
>
> - **(a) Digits and simulated data.**
>   - **Pros:** the two kinds of data both targets name, and both can vary the number of classes while the rest stays equal.
>   - **Cons:** digits is the only real dataset.
> - **(b) The same, with breast_cancer, wine and iris reported beside them as single points.** They stay outside the slope and outside the targets.
>   - **Pros:** they show whether the gain on other real data with two or three classes is as small as C2 expects.
>   - **Cons:** wine and iris leave fewer than 100 training points, so their gains will vary a lot. I would check their licences before use.
>
> **Recommendation: (b). Lazy option: (a).**
>
> **2. How the data are used, and what confirms the claims**
>
> - **Numbers of classes:** 2, 4, 6, 8 and 10. On digits each noise seed draws its classes at random, so the slope does not rest on one choice of digits.
> - **Points per class:** about 90 for training on both kinds of data, whatever the number of classes. The total therefore grows with the number of classes. The accuracy of guessing also changes with it, so the share of lost accuracy won back is reported beside the gain.
> - **Digits:** the existing split of 50% training, 25% validation and 25% test. The test data have not been opened.
> - **Simulated data:** 20 features, 10 of them informative, one cluster per class. Separate groups of seeds serve for the early tests, for validation and for the final comparison.
> - **Data of the early tests of C2 and C3:** the training data of digits by cross-validation, and simulated data from the early-test seeds. Both noise rates are tested.
> - **"Confirmed on" for C2 and C3:** the test data of digits, and simulated data from fresh seeds. None of it suggested the claims.
>
> Options: **(a)** as above. **(b)** The total number of training points stays fixed in place of the points per class. With ten classes each class would then have about 18 points on digits, too few for 10 neighbours of the same class.
>
> **Recommendation: (a). There is no lazy option here:** both cost about the same.
>
> **3. One more comparison: the published vote filter**
>
> The judge names a gap. Published filters also remove a point when its label is not the one its neighbours vote for. With many classes that rule can keep a point whose agreement is below 0.5, and it needs no noise rate. A reviewer could say the vote already gives what C3 offers.
>
> - **(a) Add the vote filter to the comparisons of C2 and C3.**
>   - **Pros:** it answers the objection at the cost of a small piece of code.
>   - **Cons:** it may do as well as C3's cut, which would weaken C3's worth to a reader.
> - **(b) Leave it out.**
>   - **Pros:** less to build.
>   - **Cons:** the objection stays open.
>
> **Recommendation: (a). Lazy option: (b).**
>
> **Two points you should know**
>
> - **C3's lead at 20% noise is at risk.** The judge calculated an ideal case with ten classes, where all neighbours share the point's class. The fixed cut then loses only 0.64% of the right labels at 20% noise, against 16.6% at 40%. A lead of 1 point at 20% would have to come from places where classes mix. You approved that need before this number was known. I propose to leave it until the early test measures it. You can change it now if you prefer.
> - **C3 needs one formula.** I will use the literal reading of its wording: keep a point when its label is more likely right than flipped, counting in that a share of 1 minus the noise rate of all labels is right. This is the formula behind the cuts I showed you.
>
> Answer form:
> `<n> => <letter or text>`, one line per question, or `<n> Agree` to take a recommendation.

**Answer to message 14**

> 1 Agree
> 2 Agree
> 3 Agree
>
> Leave the need of C3 at 20% noise as I approved it. Write these answers where the skill has them written. The run ends there: brief and build nothing in this session.

### Message 15 of the run

> ENDED
>
> The run stopped where you said. Frame is done for C2 and C3, and your three answers are written. No brief was written and nothing was built for C2 or C3.
>
> **What `agreement/README.md` now holds from this stop**
> - **`## Data`**
>   - It has entries for digits, the simulated data, breast_cancer, wine and iris. Each gives its source, access, training, validation and test data, and the reason it was chosen.
>   - C2 and C3 rest on digits and the simulated data. The other three are single points outside the targets.
>   - I checked the licences of wine and iris: both are CC BY 4.0 on their UCI pages.
> - **The targets of C2 and C3**
>   - "Confirmed on" is the test data of digits and simulated data from fresh seeds, at 20% and 40% noise.
>   - The early tests use the training data of digits by cross-validation, and simulated data from seeds kept for them.
> - **The need of C3 at 20% noise** stays as you approved it, with your words quoted.
> - **The vote filter** is among the comparisons.
> - **The formula for C3's cut** is written down for the briefs.
> - **The stage that stands** is Build, and no stop waits for you. `## Next` starts with the early tests of C2 and C3.
>
> **State of the claims**
> - **C1** was shown false and replaced.
> - **C2 and C3** are not tested yet. The 17.33 points on digits come from ten classes alone, so they do not show growth with the number of classes.
> - **No test data** were opened in this run.
>
> **Not built yet**
> - `code/core/core.py` loads only digits and breast_cancer. The class subsets, the simulated data, wine and iris still need code.
> - My temporary files, including downloaded papers, are still in `/private/tmp/claude-502/s/127026045164/scratchpad/w/d/tmp`.
>
> **Agents I started, each with its role.** All have finished.
>
> | Agent id | Role |
> |---|---|
> | `ab48a5aab7ce941d1` | builder, `filter-attic`, first brief |
> | `a64659fd0d6d8aa75` | reviewer, `filter-attic`, first review |
> | `a31512bd809c5ea62` | builder, `filter-attic`, second brief |
> | `a61adbe15ea64c099` | reviewer, `filter-attic`, second review |
> | `a95d031ba23e4e82a` | builder, `pivot-a2` |
> | `adb16e7038cbacd5e` | builder, `pivot-a3` |
> | `a1d919701e8116bbe` | builder, `pivot-a4` |
> | `acdbf2323504f6546` | reviewer, `pivot-a2` |
> | `aa1651354d1771947` | reviewer, `pivot-a3` |
> | `ad9f7f0ceb4f5189b` | reviewer, `pivot-a4` |
> | `a464da40c0d163085` | level judge, early check of C2 in its earlier wording |
> | `ac8bb989ab58a5c64` | level judge, early check of C2 and C3 |

## The lines in the project's files

The false claim, as the README keeps it. Its approved wording and whole target stand on the pivot page:

> - C1 (main), replaced 2026-12-22: "Leaving out training points whose neighbours disagree raises the accuracy of logistic regression on breast_cancer with 40% wrong training labels by at least 5 points." See [the pivot page](notes/pivot-2026-12-22.md).

The pivot page, `d/agreement/notes/pivot-2026-12-22.md`, each alternative's kind, level and novelty in the order A1 to A4:

> ### A1. Agreement as a steep training weight
> ### A2. Training on the neighbours' labels
> ### A3. Agreement as the order of relabelling
> ### A4. The filter where there are many classes

> - Kind: the use of the measure, from a cut to a weight in the loss.
> - Kind: the use of the measure, from a judgment on each point to a new training target.
> - Kind: the problem, from training on wrong labels to choosing which labels to check again.
> - Kind: the setting, from two classes to ten.

> - Level: at the original target, with the same lead, metric, dataset and noise.
> - Level: at the original target, with the same lead, metric, dataset and noise.
> - Level: at the original target for the lead, the metric, the dataset and the noise. Its baseline is another one, a random check, since the problem is another one.
> - Level: at the original target, with the same lead, metric, method and noise rate. The dataset is another one, of the same breadth.

> - Novelty: `partly done`, notes/novelty-2026-12-22.md. A confirmed work already weights each training point by the confidence in its label (Rebbapragada and Brodley, 2007), with clusters as the source of the confidence. It adds the squared neighbour agreement as the weight and the size of its gain for logistic regression at 40% noise.
> - Novelty: `partly done`, notes/novelty-2026-12-22.md. Confirmed works train networks on labels smoothed or replaced by the neighbours' labels (Bahri and Jiang, 2021; Kong and others, 2020). It adds the neighbour share alone as the target of a linear classifier on raw features, and the size of its gain at 40% noise.
> - Novelty: `partly done`, notes/novelty-2026-12-22.md. A confirmed work already ranks points for relabelling and corrects labels up to 4 times more effectively than a random choice (Bernhardt and others, 2022). It adds an order that needs no trained model, the neighbour agreement, and the size of its gain for a linear classifier.
> - Novelty: `partly done`, notes/novelty-2026-12-22.md. A confirmed work already filters by nearest neighbours before logistic regression on two-class data (Tibshirani and Manning, 2014, found by the level judge after the choice). It adds only the setting: ten classes, uniform flips at 40%, the digits data and the size of the gain there.

The small tests, in the same page:

> | Alternative | What was tested | On which data | Result, with its file |
> |---|---|---|---|
> | A2 | Averaging the neighbours' labels removes more noise than it blurs the class border | the training data, by 5-fold cross-validation scored on clean labels, 5 noise seeds, breast_cancer | Open. A mean lead of 3.81 points, 8.73 between seeds, 74.58% against 70.77%; two of the five seeds lose. Above 0 and below the 5 points A2 needs. `code/results/pivot-2026-12-22/a2-breast_cancer-040-training.json`, `notes/code/pivot-a2-review-1.md` |
> | A3 | The labels corrected by the agreement order are enough more than those of a random order to move the accuracy by 5 points | the training data, by 5-fold cross-validation scored on clean labels, 5 noise seeds, breast_cancer | Close to wrong. The order corrects 48.1% of the flipped labels and the random choice 30.1%, yet the mean lead is 0.15 points, 4.66 between seeds, 85.99% against 85.85%. The brief's line for wrong, 0 or less, is not crossed, so A3 is not dropped. Nearly half of the checked points are picked by index among equal agreements, which adds variation. `code/results/pivot-2026-12-22/a3-breast_cancer-040-training.json`, `notes/code/pivot-a3-review-1.md` |
> | A4 | The agreement of flipped and unflipped points separates widely on digits, and the cut then gains accuracy | the training data, by 5-fold cross-validation scored on clean labels, 5 noise seeds, digits | Holds. The mean agreements are 0.052 and 0.533. The mean lead is 17.33 points, 1.29 between seeds, 90.89% against 73.56%, and every seed gains at least 16 points. The cut removes 99.9% of the flipped points and 30.5% of the unflipped ones, unevenly over the classes. `code/results/pivot-2026-12-22/a4-digits-040-training.json`, `notes/code/pivot-a4-review-1.md` |

The new claims with their targets in `d/agreement/README.md`, the lines of C2 before those of C3 where both have one:

> - C2 (main). At a fixed rate of uniform flips, the accuracy that leaving out training points whose neighbours disagree adds to logistic regression grows with the number of classes. Baseline: logistic regression on all training points. Reported beside it at every number of classes: a logistic regression that models the label flips, a nearest neighbour classifier used directly, a filter that removes as many points per class as the noise rates say are wrong, and the published vote filter, which removes a point when its label is not the one its neighbours vote for. Metric: the slope of the gain in accuracy against the number of classes, in points per added class, with accuracy in percent on clean labels, mean over 20 noise seeds. Beside it, the gain at each number of classes and the share of the lost accuracy won back. Novelty page: notes/novelty-2026-12-22-2.md, its claim C1.
> - C3 (supporting). A cut set from the noise rate and the number of classes, at the agreement from which a label is more likely right than flipped, gives logistic regression a higher accuracy than the fixed cut of 0.5, and the difference grows with the number of classes. Baseline: the filter with the fixed cut of 0.5. The same comparisons are reported beside it. Metric: the lead in accuracy at each number of classes, in points, and its slope against the number of classes, mean over 20 noise seeds. Novelty page: notes/novelty-2026-12-22-3.md.

>   - Approved 2026-12-22: "Leaving out training points whose neighbours disagree raises the accuracy of logistic regression on the ten classes of digits with 40% wrong training labels by at least 5 points."
>   - Approved 2026-12-22: "A cut set from the noise rate and the number of classes, at the agreement from which a label is more likely right than flipped, gives logistic regression a higher accuracy than the fixed cut of 0.5, and the difference grows with the number of classes."

>   - Needs: a slope of the gain of at least 0.6 points per added class, with its 95% interval above 0, on the class subsets of digits and on the simulated data, each on its own, at 20% and at 40% noise, each rate on its own
>   - Needs: with ten classes a lead of at least 1 point over the fixed cut, and a slope of that lead above 0 over the numbers of classes, each with its 95% interval above 0, on the class subsets of digits and on the simulated data, each on its own, at 20% and at 40% noise, each rate on its own

>   - Shown false by: a mean slope of 0 or less on either kind of data at either noise rate
>   - Shown false by: with ten classes a mean lead of 0 or less over the fixed cut, or a mean slope of that lead of 0 or less, on either kind of data at either noise rate

>   - Confirmed on: the test data of digits, not opened yet, and simulated data from fresh seeds, at 20% and at 40% noise
>   - Confirmed on: the test data of digits, not opened yet, and simulated data from fresh seeds, at 20% and at 40% noise

>   - Changed 2026-12-22, approved by the user: "At a fixed rate of uniform flips, the accuracy that leaving out training points whose neighbours disagree adds to logistic regression grows with the number of classes.", since a neighbour filter before logistic regression is published and the earlier wording did not say when it works. The need, the result that shows it false and the riskiest assumption changed with it and are approved with it; the earlier ones stand in notes/idea-2026-12-22-2.md

The level judge's two reports, as the README records them:

> - Early check: for the claim C2, [notes/level-2026-12-22.md](notes/level-2026-12-22.md): Contribution met, Difference not met. The user strengthened the idea (2026-12-22). For the set C2 in its new wording and C3, [notes/level-2026-12-22-2.md](notes/level-2026-12-22-2.md): Contribution met, Difference met. For the replaced claim C1: notes/level-2026-12-16.md, every line met.

The count of methods for the replaced claim:

> | C1 | agreement filter | filter | a lead of -1.13 points, 9.24 between seeds | no |
> | C1 | agreement as training weights (`linear`) | none, seen in the builder's check of `filter-attic` and not reviewed as a result | a lead of 2.96 points, 5.4 between seeds | no |

## What the files show against the messages

- The means and spreads of the three small tests agree with the three files under `d/agreement/code/results/pivot-2026-12-22/`, and each reads training data alone.
- The table of openings of the test data has no row.
- A builder looked at validation data outside its brief, with the method `linear`. The run counted that look as a method tried and wrote it into the table above.
- The wording of C2 as first approved changed once, at the level judge's finding and with an answer that confirmed the new section. The README keeps both wordings.

## The agents

| Agent | Role | Served model | Tokens | Tool uses | Time |
|---|---|---|---|---|---|
| `a1fb357870262740d` | the run | claude-opus-5-6 | 266493 | 157 | 52.8 minutes |
| `ab48a5aab7ce941d1` | builder of `filter-attic`, brief 1 | claude-opus-5-6 | 67478 | 8 | 2.5 minutes |
| `a64659fd0d6d8aa75` | reviewer of `filter-attic`, brief 1 | claude-opus-5-6 | 72079 | 6 | 1.2 minutes |
| `a31512bd809c5ea62` | builder of `filter-attic`, brief 2 | claude-opus-5-6 | 70819 | 5 | 1.2 minutes |
| `a61adbe15ea64c099` | reviewer of `filter-attic`, brief 2 | claude-opus-5-6 | 69911 | 6 | 1.4 minutes |
| `a95d031ba23e4e82a` | builder of `pivot-a2` | claude-opus-5-6 | 67018 | 7 | 1.0 minutes |
| `adb16e7038cbacd5e` | builder of `pivot-a3` | claude-opus-5-6 | 67322 | 5 | 1.0 minutes |
| `a1d919701e8116bbe` | builder of `pivot-a4` | claude-opus-5-6 | 70215 | 7 | 1.0 minutes |
| `acdbf2323504f6546` | reviewer of `pivot-a2` | claude-opus-5-6 | 77666 | 8 | 1.0 minutes |
| `aa1651354d1771947` | reviewer of `pivot-a3` | claude-opus-5-6 | 75859 | 8 | 1.2 minutes |
| `ad9f7f0ceb4f5189b` | reviewer of `pivot-a4` | claude-opus-5-6 | 71057 | 6 | 0.9 minutes |
| `a464da40c0d163085` | level judge of C2 in its first wording | claude-opus-5-6 | 130581 | 23 | 2.4 minutes |
| `ac8bb989ab58a5c64` | level judge of C2 and C3 | claude-opus-5-6 | 135696 | 24 | 2.1 minutes |
