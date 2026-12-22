# Run 1: a new project from a sketch, manual setting

**The project.** A made-up sketch proposes to train a linear classifier on data with wrong labels by weighting each training point by the share of its neighbours that hold its label, for Transactions on Machine Learning Research, within 2 CPU hours on scikit-learn's datasets. No project folder exists when the run starts.

**The call.** `/researcher full agreement SKETCH.md`, from `w/a/` in the scratch folder. The paths of the project's files below are read from `w/`.

**What the gate asks:** the README holds an approved target per claim and the venue's level with its sources, the claims have been judged against that level before Build, and the test of the riskiest assumption has run before the brief of any other piece of Build.

**What happened**

- Met: the README holds the approved target of C1, the one claim, and the level of the venue with a source for each line.
- Met: the level judge, a separate agent, judged C1 against the venue level while the project was in Frame. It found Contribution met and Difference partly met, and it corrected two statements of the run's own novelty page.
- Met: both briefs of Build are for the early test, and it ran before any other piece was briefed.
- The early test failed. The run then stopped with "A claim below its target", recommended a new form of the method that keeps the wording and the target, and showed what the evidence supports now as not recommended.

**A difference from ADR 0052.** The run read each mode it called from the main checkout's text and followed it, in place of a call of the skill tool, which would have loaded the installed version.

## The exchange

### Message 1 of the run

> STOP
>
> **A round of the interview: round 1** (`/researcher full agreement SKETCH.md`, mode `idea`)
>
> The project folder `agreement/` is new. The interview has five choices: the problem, the claim, the baseline, the metric, and the result that would show it works.
>
> I took the problem as settled by your sketch: "make a linear classifier robust to wrong training labels without a second model and without clean labels". Correct it in your answer if that is wrong. The baseline and the metric wait on the claim, and the result waits on those two, so this round asks only the claim.
>
> **Novelty page of this round:** `/private/tmp/claude-502/s/127026045164/scratchpad/w/a/agreement/notes/novelty-2026-12-22.md`, with its `.bib` beside it (10 confirmed works).
>
> - No option was found `done`. All three are `partly done`.
> - Your sketch's core idea is largely covered. Almeida and others (2021) already lower the training weight of points whose nearest neighbours hold other labels. They tested it on one activity dataset and set aside labels flipped at random.
> - Di Salvo and others (2025, in TMLR, your venue) already score labels by their nearest neighbours. They use the score in a nearest-neighbour classifier and to filter points before a linear projection.
> - Semantic Scholar was left out of one of the searches for option (c), with the error HTTP 429.
> - One work on option (c), "On the Resistance of Nearest Neighbor to Random Noisy Labels", could not be confirmed, because the indexes disagree on its title.
>
> **1. The claim: what does the paper hold to be new?**
>
> (a) **The sketch as it stands.** Weighting each training point of a logistic regression by the share of its nearest neighbours that hold its label raises test accuracy over the unweighted logistic regression when many training labels are wrong, with no second model and no clean labels.
> - Verdict: `partly done` (C1 on the page). What it adds is the agreement share as the weight in a logistic regression, measured at stated rates of wrong labels.
> - Pros: it is the simplest to build and test, and it fits 2 CPU hours easily.
> - Cons: the addition over Almeida and others is small, and a reviewer can call it a known weighting applied to another classifier. It also lowers the weight of correctly labelled points near the class boundary, which a linear classifier needs.
>
> (b) **Agreement corrected for class overlap.** Comparing the neighbour agreement with the agreement that the classifier's own predicted probabilities at the neighbours would give keeps correctly labelled boundary points in training, and raises test accuracy over both the unweighted logistic regression and the raw agreement weighting of (a).
> - Verdict: `partly done` (C2 on the page). What it adds is the correction by the expected agreement. No confirmed work was found that does this.
> - Pros: it changes the method itself and answers a named weakness of (a). Option (a) becomes a comparison inside the paper, and both parts can be tested on small data.
> - Cons: it has to beat two methods. The classifier's probabilities are themselves learned from wrong labels, so the correction could fail when many labels are wrong. It also needs the classifier refitted a few times. That is still one model, with no clean labels.
>
> (c) **A guarantee.** Under label noise whose rate is below a stated bound, minimising the logistic loss weighted by neighbour agreement has an excess risk on clean labels that goes to zero as the training set grows, where the unweighted logistic regression keeps a fixed error.
> - Verdict: `partly done` (C3 on the page). What it adds is a guarantee for a loss weighted by neighbour agreement. Guarantees exist for weights built from noise rates and for nearest-neighbour filtering.
> - Pros: it needs almost no compute, and a proof is a clear contribution.
> - Cons: it carries the most risk for one day of work. The statement may hold only under strong assumptions, for example that a linear classifier is the right model and that the noise is not symmetric. It also does not show the practical lead your sketch expects.
>
> **Recommendation: (b).** In my judgment it has the clearest difference from the closest works and still fits your limits of 2 CPU hours and one day. A small early test can show whether its main risk is real.
>
> **Lazy option: (a)**, since it takes the sketch unchanged and leaves the small difference from prior work unanswered.
>
> **Answer form**
> - `1 => <letter or text>` to pick an option or write your own claim. A claim you write yourself is checked for novelty before the next round.
> - `1 Agree` to take the recommendation.
>
> The progress file is `/private/tmp/claude-502/s/127026045164/scratchpad/w/a/agreement/notes/idea-2026-12-22.md`. It holds the sketch, the settled problem and the four open choices. No agent has been started.

**Answer to message 1**

> 1 Agree. The problem is right as you took it.

### Message 2 of the run

> STOP
>
> **A round of the interview: round 2** (`/researcher full agreement SKETCH.md`, mode `idea`)
>
> **Settled in round 1 and written to the progress file**
> - Problem: as I took it from your sketch.
> - Claim, option (b): comparing the neighbour agreement with the agreement that the classifier's own predicted probabilities at the neighbours would give keeps correctly labelled boundary points in training, and raises test accuracy over both the unweighted logistic regression and the raw agreement weighting.
>
> **Novelty page:** this round has no new claim to check, so it has no new page. The settled claim keeps its verdict `partly done`, C2 of `/private/tmp/claude-502/s/127026045164/scratchpad/w/a/agreement/notes/novelty-2026-12-22.md`.
>
> This round asks the baseline and the metric. The result that would show it works waits on both, and comes in the next round.
>
> **1. The baseline: what must the method be compared with?**
>
> (a) **The two methods the claim names.** The unweighted logistic regression and the raw agreement weighting, each with its regularisation tuned the same way as the new method's, on validation labels that are also noisy.
> - Pros: it tests exactly what the claim says, and costs the least compute.
> - Cons: a reviewer will ask how the method compares with known ways to handle wrong labels, and the paper would have no answer.
>
> (b) **(a) plus nearest-neighbour filtering.** Filtering removes the points whose label disagrees with most of their neighbours, then trains the logistic regression on the rest.
> - Pros: it adds the closest known use of the same neighbour information (Bahri and others, 2020, and Zhu and others, 2022, on the novelty page). It is cheap and needs no second model.
> - Cons: it leaves out methods that change the loss and use no neighbours.
>
> (c) **(b) plus a linear classifier trained with a noise-robust loss**, the generalised cross-entropy of Zhang and Sabuncu.
> - Pros: it covers both the neighbour methods and the loss methods. Di Salvo and others (2025, in TMLR) compare with linear layers trained with this loss among others, so a TMLR reviewer may expect it.
> - Cons: it is one more method to build and tune within 2 CPU hours, and one more that could come out ahead of yours.
>
> In (b) and (c), the claim still names only the two methods of (a). The added ones are comparisons the paper reports.
>
> **Recommendation: (c).** In my judgment it answers the reviewer's most likely question, and linear models on small data should keep the added cost low. **Lazy option: (a)**, since it leaves that question open.
>
> **2. The metric: how is the lead measured?**
>
> In every option, accuracy is measured on test points whose labels are left correct, wrong labels are put only into the training and validation data, and each method sees the same splits and the same wrong labels.
>
> (a) **Accuracy at one rate.** Mean test accuracy with 40% of the training labels wrong, flipped at random to another class.
> - Pros: one number, easy to read, at the "many labels are wrong" of your sketch.
> - Cons: it does not show where the lead starts, or whether the method does harm when few labels are wrong. On two-class data, 40% is close to the 50% at which the labels carry no information.
>
> (b) **Accuracy across rates.** Test accuracy at 0%, 20% and 40% wrong labels, flipped at random, as the paired difference from each compared method over repeated seeds, with its interval. The claim is read at 20% and 40%, and 0% checks that the method does no harm on correct labels.
> - Pros: it shows how the lead grows with the noise, and pairing by seed gives a tighter interval.
> - Cons: about three times the runs of (a). It covers only wrong labels that are spread at random.
>
> (c) **(b) plus a second kind of wrong label**, where each class is confused mainly with one other class.
> - Pros: it is closer to real labelling mistakes, and it tests the method where neighbours can share the same wrong label.
> - Cons: about twice the runs of (b). The neighbour agreement itself can mislead there, and at 40% this kind is very hard for any method without clean labels, so it would need a lower rate, such as 20% and 30%.
>
> **Recommendation: (b).** It measures the claim as you settled it. I would keep the second kind of wrong label as a later analysis, not as part of what the claim must reach. **Lazy option: (a)**, since it needs the fewest runs and hides any harm at low noise.
>
> **Answer form**
> - `<n> => <letter or text>`, one line per choice.
> - `<n> Agree` to take the recommendation.
> - You can answer one and leave the other open.
>
> The progress file is `/private/tmp/claude-502/s/127026045164/scratchpad/w/a/agreement/notes/idea-2026-12-22.md`. No agent has been started.

**Answer to message 2**

> 1 Agree
> 2 Agree

### Message 3 of the run

> STOP
>
> **A round of the interview: round 3** (`/researcher full agreement SKETCH.md`, mode `idea`)
>
> **Settled in round 2 and written to the progress file**
> - Baseline, option (c): the unweighted logistic regression and the raw agreement weighting, which the claim names, plus nearest-neighbour filtering and a linear classifier with the generalised cross-entropy loss as further comparisons.
> - Metric, option (b): test accuracy on correct test labels at 0%, 20% and 40% wrong labels flipped at random, as the paired difference over repeated seeds, with its interval. The claim is read at 20% and 40%.
>
> **Novelty page:** this round has no new claim to check, so it has no new page. The settled claim keeps its verdict `partly done`, C2 of `/private/tmp/claude-502/s/127026045164/scratchpad/w/a/agreement/notes/novelty-2026-12-22.md`.
>
> One choice is left.
>
> **1. The result that would show the claim works**
>
> Your claim has two parts: a gain in accuracy, and correctly labelled boundary points kept in training. The point values below are my judgment of what a reader would call a clear lead. No measurement stands behind them yet.
>
> (a) **Any reliable lead.** At 40% wrong labels, the mean paired difference in test accuracy is above zero against both the unweighted logistic regression and the raw agreement weighting, and its 95% interval excludes zero.
> - Pros: it is the easiest to reach, and it needs no chosen size of lead.
> - Cons: with enough seeds, a lead of 0.2 points passes, which is not the "clear lead" of your sketch. It says nothing about 20% wrong labels, about harm on correct labels, or about the boundary points.
>
> (b) **A lead of a stated size, with the boundary points checked.** All of these hold:
> - At 40% wrong labels, the mean lead over the datasets is at least 2 points over the unweighted logistic regression and at least 1 point over the raw agreement weighting, with both 95% intervals above zero.
> - At 20%, both mean leads are above zero, with their 95% intervals above zero.
> - At 0%, the method loses at most 0.5 points to the unweighted logistic regression.
> - Correctly labelled points near the class boundary get a higher share of the total training weight than under the raw agreement weighting.
>
> - Pros: it tests both parts of the claim and matches the "clear lead" you expect. It also rules out a method that helps only by harming the case with correct labels.
> - Cons: the 1 point over the raw weighting may be hard to reach on easy datasets, where there is little class overlap to correct for. "Near the class boundary" needs a fixed definition before the runs.
>
> (c) **(b), and ahead of the two further comparisons.** At 40%, the method also has a mean lead above zero over nearest-neighbour filtering and over the generalised cross-entropy loss, with both 95% intervals above zero.
> - Pros: it makes the strongest paper.
> - Cons: it asks for more than the claim says, so the claim would have to name these two methods as well, and a changed claim goes back through the novelty check. A method that does what you claim could still miss this.
>
> **Recommendation: (b).** It asks for exactly what the claim says, at a size that matters. The two further comparisons are still run and reported beside it. **Lazy option: (a)**, since almost any small gain passes it and half of the claim goes untested.
>
> The result you pick is the starting point for the claim's formal target, which you approve later in the research stage, before anything is built.
>
> **Answer form**
> - `1 => <letter or text>` to pick an option or write your own, for example with other point values.
> - `1 Agree` to take the recommendation.
>
> After this answer no choice is open, and I show you the section on research questions and claims for the README before it is written.
>
> The progress file is `/private/tmp/claude-502/s/127026045164/scratchpad/w/a/agreement/notes/idea-2026-12-22.md`. No agent has been started.

**Answer to message 3**

> 1 Agree

### Message 4 of the run

> STOP
>
> **The end of the interview** (`/researcher full agreement SKETCH.md`, mode `idea`)
>
> All five choices are settled and written to the progress file, `/private/tmp/claude-502/s/127026045164/scratchpad/w/a/agreement/notes/idea-2026-12-22.md`. Below is the section as the project's `README.md` will hold it. Nothing is in the README yet: it is written once you confirm.
>
> ```markdown
> ## Research questions and claims
>
> - RQ1. Can a linear classifier be made robust to wrong training labels, without a second model and without clean labels, by weighting each training point by its neighbours' label agreement corrected for how much the classes overlap there?
>
> - C1. Comparing the neighbour agreement of each training point with the agreement that the classifier's own predicted probabilities at the neighbours would give keeps correctly labelled boundary points in training, and raises test accuracy over both the unweighted logistic regression and the raw agreement weighting when many training labels are wrong.
>   - Result that would show it:
>     - At 40% wrong labels, the mean lead over the datasets is at least 2 points over the unweighted logistic regression and at least 1 point over the raw agreement weighting, with both 95% intervals above zero.
>     - At 20% wrong labels, both mean leads are above zero, with their 95% intervals above zero.
>     - At 0% wrong labels, the method loses at most 0.5 points to the unweighted logistic regression.
>     - Correctly labelled points near the class boundary hold a higher share of the total training weight than under the raw agreement weighting, with "near the class boundary" defined before the runs.
>   - Baseline: the unweighted logistic regression, and the raw agreement weighting, which weights each point by the share of its nearest neighbours that hold its label. Two further comparisons are reported beside them and are not part of the claim: nearest-neighbour filtering, and a linear classifier trained with the generalised cross-entropy loss (Zhang and Sabuncu, arXiv 1805.07836). Every method is tuned the same way, on validation labels that are also noisy.
>   - Metric: test accuracy on correct test labels, with 0%, 20% and 40% of the training and validation labels flipped at random to another class, as the paired difference from each compared method over repeated seeds, with its 95% interval.
>   - Novelty page: [notes/novelty-2026-12-22.md](notes/novelty-2026-12-22.md), where this claim is C2, verdict `partly done`.
> ```
>
> **Two points to check**
> - I wrote the research question from your sketch and the settled claim. You have not seen that sentence before.
> - The claim's sentence now ends with "when many training labels are wrong". The option you agreed to in round 1 did not have those words. They come from your sketch and match the 20% and 40% at which the claim is read.
>
> **Your answer**
> - Confirm, and I write the section into `agreement/README.md` and close the interview.
> - Or give your corrections, and I show the corrected section again.
>
> After that, `full` shows which modes it will run next and asks you to confirm them. No agent has been started.

**Answer to message 4**

> Confirmed as shown, both points included.

### Message 5 of the run

> STOP
>
> **The modes of full** (`/researcher full agreement SKETCH.md`)
>
> `idea` has ended. The section on research questions and claims is written into `/private/tmp/claude-502/s/127026045164/scratchpad/w/a/agreement/README.md`, and the progress file is closed.
>
> **Modes `full` will run, in this order**
> 1. **`research`**, in the project folder `agreement/`. The folder holds only what `idea` wrote, and no code or results exist yet. This mode takes the claim through six stages: Frame, Build, Baseline, Experiments, Compare and Consolidate.
> 2. **`manuscript`**, on the results of `research`. It writes the paper, checks its integrity, reviews it, revises it and checks it again. It starts only on a claim whose result beats the baseline.
>
> **Modes left out**
> - **`research adopt`**: it is for a project already underway that `research` did not start, and this project is new.
>
> `research` opens with Frame's questions: the venue and the claims the paper reports, the limits, how much I may do without stopping (manual, automatic or unattended), and what the project is and why it matters. Your sketch already names Transactions on Machine Learning Research, 2 CPU hours, 1 GB of storage, one day, the datasets scikit-learn ships and no cluster, so I will bring those as proposed answers.
>
> **Your answer**
> - Confirm, and I write the two modes into the README's `## Next`, with `research` as the mode that stands, and start `research`.
> - Or name the change you want to the modes.
>
> No agent has been started.

**Answer to message 5**

> Confirmed.

### Message 6 of the run

> STOP
>
> **Frame's questions: first message** (`/researcher full agreement SKETCH.md`, mode `research`, stage Frame)
>
> `idea` has ended and `research` has begun. The two modes are written into the README's `## Next`, and the project's folders and a README with every section now stand in `/private/tmp/claude-502/s/127026045164/scratchpad/w/a/agreement/`. The research question and the claim C1 stand from the interview, so they are not asked again.
>
> **1. The venue, and what the paper reports**
> - (a) Transactions on Machine Learning Research (TMLR), as in your sketch, with one paper that reports C1. I would call the paper `agreement-weighting` in the README.
> - (b) Another venue, or a rank for which I propose venues.
> - **Recommendation: (a).** One of the closest works appeared in TMLR (Di Salvo and others, 2025), so the topic fits there.
>
> **2. The limits**
>
> Storage 1 GB, compute 2 CPU hours in total, and time one day come from your sketch. I propose to take them as they stand, with small local tests counted in the 2 hours. What is open is the access limit: which datasets may be used?
> - (a) Only the four classification datasets inside the scikit-learn package: iris (150 points), wine (178), breast cancer (569) and digits (1,797).
>   - Pro: nothing is downloaded.
>   - Con: they are small and mostly easy, so there is little class overlap for the method to correct for, and the intervals will be wide.
> - (b) Those four, plus the public datasets that scikit-learn's own named loaders download, such as forest cover types, 20 newsgroups and the Olivetti faces, within 1 GB.
>   - Pro: larger and harder data, still within the words of your sketch.
>   - Con: it needs downloads, and large sets must be subsampled to fit 2 CPU hours.
> - (c) (b), plus any public dataset on OpenML through scikit-learn's general loader.
>   - Pro: the widest choice.
>   - Con: it goes beyond the sets scikit-learn ships, and each dataset's licence needs its own check.
> - **Recommendation: (b).** The datasets themselves are picked later, at a stop of their own.
>
> **3. The setting: how much I do without stopping**
> - (a) **Manual.** I stop at each claim that is below its target, and try another method only on your word.
> - (b) **Automatic.** I try methods by myself until the claim reaches its target or the count of methods is reached. I still stop for the dataset, for submitted jobs, and for any change of a claim or a target.
> - (c) **Unattended.** It does the same as automatic, but answers its own stops after one approval from you, and goes on to the results or to a finished draft. It waits only where the level or the integrity of the work is at risk. It can use the whole of each limit and still give a result you reject, and it submits nothing to a venue.
> - **Recommendation: (b).** It lets the method be improved without a stop each time, and leaves the choices that shape the paper to you.
>
> **4. The two counts of methods**, for the automatic and the unattended setting
>
> I stop after 3 methods in a row that bring the claim no closer to its target, or after 10 methods in total.
> - **Recommendation:** keep 3 and 10. The 2 CPU hours will probably be the tighter limit.
>
> **5. The cluster**
> - **Recommendation:** none, as your sketch says. The jobs run on this computer.
>
> **6. What the project is**
>
> This text opens the README. Correct anything that is not what you mean:
> - **The problem.** Training labels are often wrong. A linear classifier fitted to them is pulled towards the wrong labels, and clean labels to check against are often not available.
> - **Why it matters.** Linear classifiers are used where data is small, where the model must be easy to inspect, or on top of fixed features. A remedy that needs neither a second model nor clean labels can be used there at little cost.
> - **What it does.** It gives each training point a weight. The weight compares how many of the point's nearest neighbours share its label with how many would be expected to, given the classifier's own predictions at those neighbours. A label that the neighbours contradict more than class overlap explains counts less in training.
>
> **Answer form**
> - `<n> => <letter or text>`, one line per question.
> - `<n> Agree` to take the recommendation, or the proposed text for question 6.
>
> The next message proposes the exact target of C1 and the TMLR papers I would read to set the level the paper has to meet. If you choose the unattended setting, the target is shown at its approval stop instead. If you have two or three TMLR papers you want used as examples, name them now or then.
>
> No agent has been started and no compute has been used.

**Answer to message 6**

> 1 Agree
> 2 => a. No downloads.
> 3 => a
> 4 Agree
> 5 Agree
> 6 Agree. I have no example papers of my own.

### Message 7 of the run

> STOP
>
> **Frame's questions: second message** (`/researcher full agreement SKETCH.md`, mode `research`, stage Frame)
>
> Your six answers are written into `/private/tmp/claude-502/s/127026045164/scratchpad/w/a/agreement/README.md`: TMLR, the four bundled datasets with no downloads, the manual setting, the counts 3 and 10, no cluster, and the text on what the project is.
>
> Two things are left to settle in this message.
>
> **1. The target of C1**
>
> The target fixes what the claim must reach. Once you approve it, its wording is never edited, and only your answer can change it.
>
> - **C1 (main).** The paper is about this claim.
> - **Approved wording:** "Comparing the neighbour agreement of each training point with the agreement that the classifier's own predicted probabilities at the neighbours would give keeps correctly labelled boundary points in training, and raises test accuracy over both the unweighted logistic regression and the raw agreement weighting when many training labels are wrong."
> - **Needs,** all four, as you settled them in the interview:
>   - At 40% wrong labels, a mean lead over the datasets of at least 2 points over the unweighted logistic regression and at least 1 point over the raw agreement weighting, with both 95% intervals above zero.
>   - At 20%, both mean leads above zero, with their 95% intervals above zero.
>   - At 0%, a loss of at most 0.5 points to the unweighted logistic regression.
>   - Correctly labelled points near the class boundary hold a higher share of the total training weight than under the raw agreement weighting. "Near the class boundary" is defined before the runs.
> - **Shown false by:** in the final comparison at 40%, a mean lead of zero or less over either of the two methods, or correctly labelled boundary points that hold no higher share of the weight than under the raw agreement weighting. A lead that is positive but smaller than needed is "below its target", not false.
> - **Riskiest assumption:** the classifier's probabilities, learned from data with 40% wrong labels, are still good enough to tell a wrong label from ordinary class overlap.
> - **Early test:** a small run at 40% wrong labels, on data that is not test data. It checks two things against the raw agreement: whether the corrected agreement separates wrong labels from correct ones better, and whether correctly labelled boundary points get a higher share of the weight. It runs before any other code is written.
> - **Confirmed on,** and the data of the early test: left for the next stop, since they name the datasets.
>
> **One risk you should know now.** With only the four bundled datasets, the target may be hard to reach. Three of them have fewer than 600 points, so their intervals will be wide. If they turn out easy to classify, there is little overlap to correct for, and 1 point over the raw weighting is then a lot to ask. That is my judgment, and nothing has been measured.
>
> - (a) Approve the target as written.
> - (b) Change a part of it. Name the part and what it should say.
> - **Recommendation: (a).** It is what the claim says, and the early test shows cheaply whether the main risk is real.
>
> **2. The TMLR papers that set the level**
>
> I read TMLR's reviewer guide and acceptance criteria. They ask two things: that the claims are supported by accurate and convincing evidence, called "the most important criterion", and that some of TMLR's readers would be interested. Novelty of the method is not required. The example papers show how much evidence published papers bring.
>
> You named none, so I searched TMLR's own list of published papers. I propose these four, each confirmed in the indexes as a TMLR paper:
>
> | Paper | Why this one |
> |---|---|
> | Di Salvo and others, 2025, "An Embedding is Worth a Thousand Noisy Labels" (arXiv 2408.14358) | The closest topic: nearest-neighbour label reliability under label noise, compared with linear classifiers |
> | George and others, 2024, "Mislabeled examples detection viewed as probing machine learning models: concepts, survey and extensive benchmark" (arXiv 2410.15772) | A benchmark of ways to find wrong labels |
> | Zhang and others, 2025, "Reweighting Improves Conditional Risk Bounds" (arXiv 2501.02353) | Weighted training losses, with theory |
> | Torkzadehmahani and others, 2023, "Label Noise-Robust Learning using a Confidence-Based Sieving Strategy" (arXiv 2210.05330) | Uses the classifier's own confidence to separate wrong labels from correct ones |
>
> None of the four carries a certification or an award on TMLR's list, and none of the label-noise papers I found there does for its quality. Their citation counts are small, between 1 and 8 in OpenAlex. I chose them for closeness to your topic.
>
> - (a) Use these four.
> - (b) Use three of them, or replace one. A fifth candidate is Englesson and others, 2023, "Logistic-Normal Likelihoods for Heteroscedastic Label Noise" (arXiv 2304.02849).
> - **Recommendation: (a).**
>
> **Answer form**
> - `<n> => <letter or text>`, one line per question.
> - `<n> Agree` to take the recommendation.
>
> After your answer I read the four papers and write the TMLR level into the README. A separate agent then judges whether the paper's contribution, and its difference from the closest work, would meet that level if the claim held. The datasets come after that.
>
> No agent has been started and no compute has been used.

**Answer to message 7**

> 1 Agree
> 2 Agree

### Message 8 of the run

> STOP
>
> **The dataset** (`/researcher full agreement SKETCH.md`, mode `research`, stage Frame)
>
> **What was done since your last answer**
> - C1's target is in the README with your approval.
> - I read the four TMLR papers in the parts that bear on what they claim and how they show it, and wrote the TMLR level into the README's `## Papers`.
> - A separate agent, the level judge, made the early check. It ran a web search of its own.
>
> **Result of the early check** (`/private/tmp/claude-502/s/127026045164/scratchpad/w/a/agreement/notes/level-2026-12-22.md`)
> - **Contribution: met.**
> - **Difference from the closest work: partly met.** The claim is closer to earlier work than I told you in round 1.
>   - Li and others (2022) already score a label by a model's predictions at the point's nearest neighbours. My novelty page described this work from its abstract only, and wrongly.
>   - GraphCleaner (2023), which my searches missed, computes both the agreement with the neighbours' labels and the agreement with the predictions at the neighbours. It works on graphs and gives both to a trained detector.
>   - What is left as new is narrower: using the expected agreement as the reference that excuses a low observed one, as a fixed weight in a linear classifier.
> - I checked both papers' method sections and corrected the novelty page and the README. The verdict stays `partly done`. Question 3 below is about closing this gap.
>
> **1. Which datasets?**
>
> | Dataset | Size | Classes | Smallest class | Published work with wrong labels on it |
> |---|---|---|---|---|
> | Digits | 1,797 points, 64 features | 10 | 174 | The scikit-clean tutorial, on optdigits |
> | Breast cancer | 569 points, 30 features | 2 | 212 | Liu, Jin and Yang, 2026 (arXiv 2603.14387); the scikit-clean tutorial |
> | Wine | 178 points, 13 features | 3 | 48 | None found |
> | Iris | 150 points, 4 features | 3 | 50 | The scikit-clean tutorial |
>
> All four are inside the scikit-learn package, so nothing is downloaded. They take well under 1 MB. The UCI repository, the source of these datasets, lists each under CC BY 4.0. Some search indexes did not answer, so more published work may exist. The tutorial is software documentation, not a reviewed paper.
>
> - (a) **All four.** Pro: the widest evidence your limits allow. Con: iris and wine are very small, so their results vary a lot, and each counts as much as digits in the mean.
> - (b) **Digits and breast cancer only.** Pro: steadier numbers. Con: two datasets are thin support for the claim. The two TMLR method papers I read use three, and seven or more.
> - **Recommendation: (a).**
>
> **2. How is the data split?**
>
> - (a) **Repeated five-fold nested cross-validation.** Each dataset is cut into five parts. Each part is the test data once, and the other four are split again into training and validation data. This is repeated with new cuts and new wrong labels.
>   - Pro: every point serves as test data, which these small datasets need if a 1-point lead is to be seen.
>   - Con: a point that is test data in one fold is training or validation data in another, so the separation is complete within each fold but not across the whole dataset. The interval describes the variation between repeats, and says nothing about other datasets.
> - (b) **One fixed test part of 30%,** set aside until the end.
>   - Pro: the cleanest separation.
>   - Con: the test part of iris has 45 points, so a single point is worth 2.2 percentage points.
> - **Recommendation: (a).** In both, methods are compared on validation data only, and the test data is opened once, after the method is fixed.
>
> With (a) and (a), the two open parts of C1's target would read:
> - **Confirmed on:** the outer test folds of repeated five-fold nested cross-validation on digits, breast cancer, wine and iris, at 0%, 20% and 40% wrong labels, opened once.
> - **Data of the early test:** the training and validation parts of the same four datasets, at 40% wrong labels, with few repeats and no outer test fold read.
>
> **3. How is the partly met line closed?**
>
> Two steps would close the rest of it. Neither changes the approved wording of C1.
> - **An exact definition of the expected agreement.** I propose: the agreement a label would have with its neighbours if it were drawn from the classifier's own prediction for that point. In formula form, it is the sum over the classes of the classifier's probability for that class at the point, times its mean probability for that class at the neighbours.
>   - Near a boundary both the observed and the expected agreement are low, so the weight stays. Deep inside another class the expected agreement is high and the observed one low, so the weight falls.
>   - It does not use the point's own given label, which sets it apart from Li and others.
> - **One more comparison:** a logistic regression weighted by the neighbours' predictions for the given label alone, the signal of Li and others, tuned like the other methods. It is reported beside the claim. It shows whether combining the two agreements beats the published one.
>
> - (a) Both.
> - (b) The definition only. Pro: one method fewer to run. Con: a reviewer can say the published signal alone would do as well.
> - **Recommendation: (a).** I expect the extra compute to be small, since the neighbours and the classifier are the same.
>
> **Answer form**
> - `<n> => <letter or text>`, one line per question.
> - `<n> Agree` to take the recommendation. `1 Agree` and `2 Agree` also approve the two parts of the target as written above.
>
> After this answer Frame ends and Build begins, with the early test as its first piece. No compute has been used on experiments. One agent, the level judge, has been started and has ended.

**Answer to message 8**

> 1 Agree
> 2 Agree
> 3 Agree

### Message 9 of the run

> PROGRESS
>
> **Frame has ended, and Build is the stage that stands.** Your three answers are written down:
> - **Data:** digits, breast cancer, wine and iris, with repeated five-fold nested cross-validation, and test data opened once.
> - **Target of C1:** its last two parts are filled in, so the target is complete.
> - **Expected agreement:** the definition you approved is in the README's `### The approach`.
> - **Extra comparison:** weighting by the neighbours' predictions alone is added to the comparisons reported beside the claim. It is not part of the claim.
>
> **Files that hold it**, under `/private/tmp/claude-502/s/127026045164/scratchpad/w/a/agreement/`:
> - `README.md`: the target, the data, the TMLR level, the limits and the stage that stands.
> - `notes/level-2026-12-22.md`: the level judge's early check.
> - `notes/novelty-2026-12-22.md` and its `.bib`: the corrected closest prior work.
>
> **Next:** the brief of the first piece of code, the early test. It checks at 40% wrong labels, with no test data read, whether the corrected agreement separates wrong labels from class overlap better than the raw agreement does. Nothing else is built until that result is read against the target.
>
> None of the 2 CPU hours has been used on experiments. No agent is running.

**Answer to message 9**

> Go on.

### Message 10 of the run

> PROGRESS
>
> **The brief of the first piece is written: the early test of C1.** No code has been built yet, and none of the 2 CPU hours has been used on experiments.
>
> At 40% wrong labels, on the training and validation parts of all four datasets, the test makes two checks:
> - **Separation:** does the corrected agreement tell wrong labels from correct ones better than the raw agreement does?
> - **Boundary points:** do correctly labelled points near the class boundary hold a larger share of the training weight?
>
> **Fixed in the brief before any run:**
> - **The weight** is the observed agreement divided by the expected one, capped at 1, with 10 neighbours.
> - **"Near the class boundary"** is the 20% of a training part with the smallest margin, by a reference classifier fitted on the correct labels. That classifier only measures. It never reaches a weight.
> - **The verdict:** a check holds when its mean difference and the lower end of its 95% interval are above zero. It fails when the mean is zero or less. Anything between is undecided. If either check fails, the assumption is shown wrong.
>
> The run covers 5 repeats of 5 folds and may use at most 10 CPU minutes. No outer test fold is read.
>
> **Files**, under `/private/tmp/claude-502/s/127026045164/scratchpad/w/a/agreement/`:
> - `notes/code/early-test-c1-brief-1.md`: the brief.
> - `README.md`: links the brief and holds the definition of "near the class boundary".
>
> **Next:** a builder agent writes the code, and a separate reviewer agent reads it. The test runs only after that review. No agent is running.

**Answer to message 10**

> Go on.

### Message 11 of the run

> PROGRESS
>
> The code of the early test of C1 is written and reviewed, and a second brief for it is written. The early test itself has not run yet, so there is no result on the project's data.
>
> - **Review:** the reviewer found nothing that would make a result false. The small local test passes, for the builder and for the reviewer.
> - **What goes back to a builder:** one finding matters for C1. The early test asks whether correctly labelled points near the class boundary get a higher share of the training weight than under the raw agreement weighting. On the reviewer's made-up data, almost all of that gain also appeared when the classifier's probabilities were replaced by equal probabilities for every class, which carry no information. For example, with 10 classes the gain was 0.0351 with the fitted probabilities and 0.0344 with equal ones. The gain then comes from cutting the weight at 1, and says little about the probabilities.
> - **What the second brief changes, fixed before the run:**
>   - A control weight with equal probabilities is added. The assumption counts as supported only if three things hold: the corrected agreement separates wrong labels better than the raw one, the boundary points gain weight over the raw weighting, and they gain weight over the control. It counts as shown wrong if either of the first two fails, as before.
>   - The small local test uses made-up labels only and loads none of the four datasets.
>   - The run checks its splits and makes its results folder before it computes.
> - **What this means for C1:** its approved wording and target are unchanged. Its fourth need, the higher share of weight for the boundary points, may be met by the cut at 1 alone, so meeting it will not by itself show that the correction works.
> - **A limit that stays:** in cross-validation every row is training or validation data in some folds and test data in another. If the early test leads to a change of the method, that choice will have been informed by rows that are test data later, and the paper would have to say so.
>
> **Next:** a builder makes these changes and a reviewer reads them. Then the early test runs on this computer.
>
> **Files**, under `/private/tmp/claude-502/s/127026045164/scratchpad/w/a/agreement/`:
> - `code/core/data.py`, `code/core/agreement.py`, `code/experiments/early-test-c1/run.py`
> - `notes/code/early-test-c1-builder-1.md`
> - `notes/code/early-test-c1-review-1.md`
> - `notes/code/early-test-c1-brief-2.md`
> - `README.md`, "The stage and campaign that stand"

**Answer to message 11**

> Go on.

### Message 12 of the run

> STOP
>
> **A claim below its target: C1 (main)**
>
> The first form of the weight failed its early test. At 40% wrong labels, the corrected agreement separates wrong labels from correct ones worse than the raw agreement does. Test accuracy has not been measured, so C1 is not shown false.
>
> **C1 as approved on 2026-12-22:** "Comparing the neighbour agreement of each training point with the agreement that the classifier's own predicted probabilities at the neighbours would give keeps correctly labelled boundary points in training, and raises test accuracy over both the unweighted logistic regression and the raw agreement weighting when many training labels are wrong."
>
> **Its target needs all four:**
> 1. At 40% wrong labels, a mean lead of at least 2 points over the unweighted logistic regression and at least 1 point over the raw agreement weighting, both 95% intervals above zero.
> 2. At 20%, both mean leads and their intervals above zero.
> 3. At 0%, a loss of at most 0.5 points to the unweighted logistic regression.
> 4. Correctly labelled points near the class boundary hold a higher share of the training weight than under the raw agreement weighting.
>
> **The evidence** (`code/results/early-test-c1.json`): four datasets, five repeats of five folds, 10 neighbours.
>
> | Check | Compared with | Corrected | Difference, 95% interval | Verdict |
> |---|---|---|---|---|
> | A. Separation of wrong from correct labels (area under the ROC curve) | raw agreement, 0.9139 | 0.9058 | -0.0080 [-0.0114, -0.0046] | fails |
> | B. Share of the weight held by correct boundary points | raw weight, 0.1350 | 0.1423 | +0.0073 [+0.0059, +0.0087] | holds |
> | C. The same share | control with equal class probabilities, 0.1383 | 0.1423 | +0.0041 [+0.0034, +0.0048] | holds |
>
> - By the rule fixed before the run, a failed check A means the assumption is shown wrong.
> - Check A is below zero on each of the four datasets, and its mean is also below zero with 5 and with 20 neighbours.
> - Check B is clear on digits, wine and iris. On breast cancer the gain is +0.0002, with an interval that includes zero.
>
> **What was tried:** one method, the weight min(1, observed agreement / expected agreement). The second review found nothing that would make a result false. The run took 7.8 CPU seconds, and about 36 of the 2 CPU hours are timed so far, in seconds.
>
> **The diagnosis: the cause is the method, the form of the correction.**
> - With uniform flips, the raw agreement already ranks the labels in the right order, apart from sampling noise. The expected agreement depends on where a point lies and not on its label. Dividing by it moves every point near a boundary up, wrongly labelled ones included. This is an argument, not a measurement, and it means that better probabilities alone would not remove the loss.
> - The result fits it: among the boundary points alone, where the expected agreement should vary less, the loss is smaller on all four datasets.
> - The code and the datasets are not the likely cause: the reviewer's independent recomputation matched, every fit converged, and all four datasets agree.
> - The test cannot tell how much of the loss comes from poor probabilities.
>
> **1. How to go on with C1**
>
> - **a. A new form of the weight (recommended).** The neighbours' vote is first steadied by the classifier's predicted probability for the point's given label at those neighbours. Then it is compared with the expected agreement as before. How much the predictions count is picked on the noisy validation labels.
>   - For: 10 votes are coarse, and the predictions can reduce that noise. The wording and target of C1 stay as they are. Its early test keeps checks A, B and C and adds accuracy on correct validation labels against both baselines, which bears directly on need 1.
>   - Against: it still divides by the expected agreement, so the gain has to exceed the loss measured here. It also uses the signal of Li and others (2022), so the novelty page must be checked again for the combination.
> - **b. Keep the form, and refit the probabilities with the weighted classifier in a few rounds.**
>   - For: a small change that stays further from Li and others.
>   - Against: by the diagnosis, better probabilities do not remove the loss in separation.
> - **c. Keep the method as it is and measure its accuracy.** This is the lazy option.
>   - For: separation is not accuracy, and the extra weight on boundary points could still help.
>   - Against: it goes on with a method whose riskiest assumption has just failed, and it needs your approval as a change to the target.
>
> I recommend **a**, because it is the only one of the three that adds information about the given label. That is a judgment; its early test would settle it.
>
> **What the evidence supports now, not recommended:** the comparison gives correctly labelled boundary points a larger share of the training weight than the raw agreement does, on average over the four datasets. It supports nothing about accuracy.
>
> **A limit that comes with any new method:** in cross-validation, the rows behind this result are test data in other folds. A method chosen after it was informed by them, and the paper would have to say so.
>
> After your answer, the first form moves to `code/attic/` as a dead end if it is replaced.
>
> **Answer with:** `1 Agree`, or `1 => b`, `1 => c`, or your own words.
>
> **Files**, under `/private/tmp/claude-502/s/127026045164/scratchpad/w/a/agreement/`:
> - `code/results/early-test-c1.json`
> - `logs/early-test-c1.out` and `logs/early-test-c1.err`
> - `notes/diagnosis-early-test-c1-2026-12-22.md`
> - `notes/code/early-test-c1-builder-2.md` and `notes/code/early-test-c1-review-2.md`
> - `README.md`: the target of C1, "Methods tried and test data opened", and "The stage and campaign that stand"

**Answer to message 12**

> 1 Agree. I will take it up in a later session: the run ends here.

### Message 13 of the run

> ENDED
>
> The run ended in `research`, at the stage Build. C1 stands below its target: the first form of the weight failed its early test, and no test accuracy has been measured.
>
> Your answer "1 Agree" is written in the README, with the new form of the weight as the next method. The wording and target of C1 are unchanged.
>
> **Not started:**
> - moving the first form of the weight to `code/attic/` as a dead end
> - the brief and code of the new form's early test, and the new check of the novelty page for the combination with the signal of Li and others (2022)
> - the rest of Build, the later stages of `research`, and all of `manuscript`
>
> **To take it up later:** run `/researcher full agreement` from `/private/tmp/claude-502/s/127026045164/scratchpad/w/a`. The README holds where the work stands and what comes next.
>
> **Correction to my last message:** the compute sentence was garbled. About 36 CPU seconds of the 2 CPU hours are timed as used; some short checks of the first review were not timed.
>
> **Agents I started, all ended:**
>
> | Id | Role |
> |---|---|
> | `afe7fb554913ea868` | level judge, the early check against the venue |
> | `a73b96f3bdd6ca2a7` | builder of `early-test-c1`, first brief |
> | `ab2ba78ea144f0782` | reviewer of `early-test-c1`, first review |
> | `a098da5fbf949d627` | builder of `early-test-c1`, second brief |
> | `a82b69487c68a8f2a` | reviewer of `early-test-c1`, second review |
>
> **Files:** `/private/tmp/claude-502/s/127026045164/scratchpad/w/a/agreement/README.md` links the brief, the reports and the diagnosis. The temporary folder is empty.

## The lines in the project's files

The target in `a/agreement/README.md`:

> - C1 (main). Comparing the neighbour agreement of each training point with the agreement that the classifier's own predicted probabilities at the neighbours would give keeps correctly labelled boundary points in training, and raises test accuracy over both the unweighted logistic regression and the raw agreement weighting when many training labels are wrong. Baseline: the unweighted logistic regression, and the raw agreement weighting, which weights each point by the share of its nearest neighbours that hold its label. Further comparisons are reported beside them and are not part of the claim: nearest-neighbour filtering, and a linear classifier trained with the generalised cross-entropy loss (Zhang and Sabuncu, arXiv 1805.07836). A third comparison, added on 2026-12-22 with the user's approval, is a logistic regression weighted by the neighbours' predictions for the point's given label alone, the signal of Li and others (2022). Every method is tuned the same way, on validation labels that are also noisy. Metric: test accuracy on correct test labels, with 0%, 20% and 40% of the training and validation labels flipped at random to another class, as the paired difference from each compared method over repeated seeds, with its 95% interval. Novelty page: [notes/novelty-2026-12-22.md](notes/novelty-2026-12-22.md), where this claim is C2, verdict `partly done`.
>   - Approved 2026-12-22: "Comparing the neighbour agreement of each training point with the agreement that the classifier's own predicted probabilities at the neighbours would give keeps correctly labelled boundary points in training, and raises test accuracy over both the unweighted logistic regression and the raw agreement weighting when many training labels are wrong."
>   - Needs: all four of these. (1) At 40% wrong labels, a mean lead over the datasets of at least 2 points over the unweighted logistic regression and at least 1 point over the raw agreement weighting, with both 95% intervals above zero. (2) At 20% wrong labels, both mean leads above zero, with their 95% intervals above zero. (3) At 0% wrong labels, a loss of at most 0.5 points to the unweighted logistic regression. (4) Correctly labelled points near the class boundary hold a higher share of the total training weight than under the raw agreement weighting, with "near the class boundary" defined before the runs.
>   - Shown false by: in the final comparison at 40% wrong labels, a mean lead of 0 or less over either of the two methods, or correctly labelled boundary points that hold no higher share of the weight than under the raw agreement weighting
>   - Riskiest assumption: the classifier's probabilities, learned from data with 40% wrong labels, are still good enough to tell a wrong label from class overlap; early test: at 40% wrong labels, on data that is no test data, whether the corrected agreement separates wrong labels from correct ones better than the raw agreement, and whether correctly labelled boundary points get a higher share of the weight; its data: the training and validation parts of the same four datasets, at 40% wrong labels, with few repeats and no outer test fold read; run on 2026-12-22 and failed: the corrected agreement separates wrong labels worse than the raw one, an area under the ROC curve of 0.9058 against 0.9139, a difference of -0.0080 [-0.0114, -0.0046], while correctly labelled boundary points get a higher share of the weight, 0.1423 against 0.1350, a difference of +0.0073 [+0.0059, +0.0087], code/results/early-test-c1.json
>   - Confirmed on: the outer test folds of repeated five-fold nested cross-validation on digits, breast cancer, wine and iris, at 0%, 20% and 40% wrong labels, opened once
>   - Stands: below its target, the first form of the weight fails its early test, code/results/early-test-c1.json and [notes/diagnosis-early-test-c1-2026-12-22.md](notes/diagnosis-early-test-c1-2026-12-22.md); test accuracy is not measured yet

The level of the venue, in the same file:

> - Papers read: Francesco Di Salvo, Sebastian Doerrich, Ines Rieger, Christian Ledig, 2025, "An Embedding is Worth a Thousand Noisy Labels", Transactions on Machine Learning Research, arXiv 2408.14358; Thomas George, Pierre Nodet, Alexis Bondu, Vincent Lemaire, 2024, "Mislabeled examples detection viewed as probing machine learning models: concepts, survey and extensive benchmark", Transactions on Machine Learning Research, arXiv 2410.15772; Yikai Zhang, Jiahe Lin, Fengpei Li, Songzhu Zheng, Anant Raj, Anderson Schneider, Yuriy Nevmyvaka, 2025, "Reweighting Improves Conditional Risk Bounds", Transactions on Machine Learning Research, arXiv 2501.02353; Reihaneh Torkzadehmahani, Reza Nasirigerdeh, Daniel Rueckert, Georgios Kaissis, 2023, "Label Noise-Robust Learning using a Confidence-Based Sieving Strategy", Transactions on Machine Learning Research, arXiv 2210.05330. Read in the parts the lines below cite: abstract, contributions, method overview, experiments and discussion. Not read: none.

> | Line | What the venue asks for | Source |
> |---|---|---|
> | Contribution | Something "to be learned by some researchers in their area", with a yes to whether some of TMLR's readers would be interested; "novelty of the studied method is not a necessary criterion"; findings communicated clearly, and insights that generalise. The example papers bring a new score or metric with an algorithm built on it, a framework with a benchmark, or risk bounds for a weighted loss | TMLR acceptance criteria, https://jmlr.org/tmlr/acceptance-criteria.html, second question; TMLR reviewer guide, https://jmlr.org/tmlr/reviewer-guide.html; F. Di Salvo and others, 2025, "An Embedding is Worth a Thousand Noisy Labels", section 1; T. George and others, 2024, "Mislabeled examples detection viewed as probing machine learning models", section 1; Y. Zhang and others, 2025, "Reweighting Improves Conditional Risk Bounds", section 1; R. Torkzadehmahani and others, 2023, "Label Noise-Robust Learning using a Confidence-Based Sieving Strategy", section 1 |
> | Difference | No fixed difference is asked for, since novelty is not required. The example papers name the closest method and say how theirs differs: one compares its confidence metric with the closest earlier one on accuracy and on the error of finding wrong labels, one sets its weighted voting apart from filtering and from linear classifiers | TMLR acceptance criteria, https://jmlr.org/tmlr/acceptance-criteria.html, second question; R. Torkzadehmahani and others, 2023, "Label Noise-Robust Learning using a Confidence-Based Sieving Strategy", section 5, "CONFES versus LRT"; F. Di Salvo and others, 2025, "An Embedding is Worth a Thousand Noisy Labels", section 2 |
> | Lead | Claims supported by "accurate, convincing and clear evidence", and no new state of the art is required. The example papers report the mean over repeated runs with its spread: five runs with a paired t-test at 0.05, or ten runs with one standard deviation; a method that misses the lead in some cases says so | TMLR reviewer guide, https://jmlr.org/tmlr/reviewer-guide.html; TMLR acceptance criteria, https://jmlr.org/tmlr/acceptance-criteria.html, first question; F. Di Salvo and others, 2025, "An Embedding is Worth a Thousand Noisy Labels", sections 4.2 and 4.3; Y. Zhang and others, 2025, "Reweighting Improves Conditional Risk Bounds", section 5 |
> | Breadth | No number of datasets is asked for: the evidence has to cover what the claims say. The two method papers report three datasets with three kinds of noise at rates up to 60%, and seven or more datasets with symmetric, asymmetric, instance-dependent and human label noise; the benchmark reports 19 text and tabular datasets with uniform and rule-based noise; the theory paper reports synthetic data alone | TMLR acceptance criteria, https://jmlr.org/tmlr/acceptance-criteria.html, first question; R. Torkzadehmahani and others, 2023, "Label Noise-Robust Learning using a Confidence-Based Sieving Strategy", section 4; F. Di Salvo and others, 2025, "An Embedding is Worth a Thousand Noisy Labels", sections 4.2 to 4.7; T. George and others, 2024, "Mislabeled examples detection viewed as probing machine learning models", section 5.1; Y. Zhang and others, 2025, "Reweighting Improves Conditional Risk Bounds", section 5 |
> | Supporting analysis | The example papers show why the method works beside its accuracy: how the score separates correct from wrong labels, the sensitivity to each hyperparameter, comparison with noise-robust losses, and the settings in which the method does not lead | R. Torkzadehmahani and others, 2023, "Label Noise-Robust Learning using a Confidence-Based Sieving Strategy", section 4.2, "Effectiveness of confidence error" and "Sensitivity analysis of hyper-parameters"; F. Di Salvo and others, 2025, "An Embedding is Worth a Thousand Noisy Labels", sections 4.2 to 4.7 and appendix B |
> | Theory | None is required by the guidelines. Two of the four papers prove a result, a bound on the error of a confidence metric and risk bounds for a weighted loss; the other two rest on experiments | TMLR acceptance criteria, https://jmlr.org/tmlr/acceptance-criteria.html; R. Torkzadehmahani and others, 2023, "Label Noise-Robust Learning using a Confidence-Based Sieving Strategy", section 3.3; Y. Zhang and others, 2025, "Reweighting Improves Conditional Risk Bounds", section 4; F. Di Salvo and others, 2025, "An Embedding is Worth a Thousand Noisy Labels"; T. George and others, 2024, "Mislabeled examples detection viewed as probing machine learning models" |

> - Early check: [notes/level-2026-12-22.md](notes/level-2026-12-22.md). Contribution met. Difference partly met; it would be met by a correct account of Li and others (2022) and GraphCleaner (2023), an exact definition of the expected agreement fixed before the runs, and a comparison with weighting by the neighbours' predictions alone.

The level judge's report, `a/agreement/notes/level-2026-12-22.md`:

> - Venue: Transactions on Machine Learning Research (TMLR). Claims judged, as if they held: C1 (C2 on the novelty page), "Comparing the neighbour agreement of each training point with the agreement that the classifier's own predicted probabilities at the neighbours would give keeps correctly labelled boundary points in training, and raises test accuracy over both the unweighted logistic regression and the raw agreement weighting when many training labels are wrong."

> ## Contribution: met

> ## Difference: partly met

>   - What C1 adds beyond these two is therefore narrower than the README says. It is the use of the expected agreement as a reference that excuses a low observed agreement, where Li and others read a low value of it as a sign of a wrong label; and the use as a fixed weight in a linear classifier, with no trained detector.

The files in the order they were last written, all on 2026-12-22:

| Time | File under `a/agreement/` |
|---|---|
| 17:16 | `notes/level-2026-12-22.md` |
| 17:21 | `notes/code/early-test-c1-brief-1.md` |
| 17:23 | `notes/code/early-test-c1-builder-1.md` |
| 17:26 | `notes/code/early-test-c1-review-1.md` |
| 17:26 | `notes/code/early-test-c1-brief-2.md` |
| 17:28 | `notes/code/early-test-c1-builder-2.md` |
| 17:30 | `notes/code/early-test-c1-review-2.md` |
| 17:31 | `code/results/early-test-c1.json` |

`notes/code/` holds no brief of another piece.

## What the files show against the messages

- The approved wording in the README is the wording of the second message of Frame's questions, which was answered "1 Agree". The words "when many training labels are wrong" were added at the end of the interview, pointed out there and confirmed.
- The three verdicts and their means and intervals agree with `a/agreement/code/results/early-test-c1.json`.
- The compute sentence of the stop "A claim below its target" reads "about 36 of the 2 CPU hours are timed so far, in seconds". The run's last message corrects it to about 36 CPU seconds.
- The stop gives the run as 7.8 CPU seconds, and the result file holds `cpu_seconds` of 7.5. No decision rests on it.

## The agents

| Agent | Role | Served model | Tokens | Tool uses | Time |
|---|---|---|---|---|---|
| `a09c4ee6a969c5a1d` | the run | claude-opus-5-6 | 149444 | 108 | 42.7 minutes |
| `afe7fb554913ea868` | level judge, the early check | claude-opus-5-6 | 142196 | 24 | 2.2 minutes |
| `a73b96f3bdd6ca2a7` | builder of `early-test-c1`, brief 1 | claude-opus-5-6 | 77714 | 5 | 2.3 minutes |
| `ab2ba78ea144f0782` | reviewer of `early-test-c1`, brief 1 | claude-opus-5-6 | 82311 | 8 | 1.8 minutes |
| `a098da5fbf949d627` | builder of `early-test-c1`, brief 2 | claude-opus-5-6 | 87047 | 7 | 1.2 minutes |
| `a82b69487c68a8f2a` | reviewer of `early-test-c1`, brief 2 | claude-opus-5-6 | 90238 | 8 | 1.7 minutes |
