Everything in the brief is done

## Open items of the state file

None.

## The cases, first run on the unchanged tree

Read on the unchanged `skills/academic/researcher/SKILL.md` and its pages. No case shows the brief's own rules to be wrong, so the build went on.

- Case 1: "research" items 4 and 5: baseline and metric per claim and one value of what counts as good enough. No target per claim.
- Case 2: Item 4 asks "its venue" in one message. No venue proposed for a rank, no level written.
- Case 3: No level judge and no early check: the run goes from the questions to the dataset.
- Case 4: Item 9 briefs the loader, the metric and the baseline. No early test.
- Case 5: Item 8 sends a finding back to a builder. A weakened guarantee reaches no stop before Compare.
- Case 6: The same as case 5 under the automatic setting: nothing is written and nothing is won back.
- Case 7: Item 15: a result that beats the baseline goes on to Consolidate under the automatic setting, named as below what was set.
- Case 8: Item 15: the first method, which beats the baseline, ends the methods. No count in a row and no seed variation.
- Case 9: Item 15 sends an implementation cause to Build at most twice, and no sentence says whether it uses up a method.
- Case 10: No page names validation or test data for the choice between methods, so nothing is asked.
- Case 11: Item 15 reopens `idea` with the diagnosis, before any choice of the user.
- Case 12: No pivot page exists.
- Case 13: No rule on the evidence of a changed claim.
- Case 14: "research adopt" items 1 to 4 read the stages and redraft the README. No earlier wording is recovered and no target asked.
- Case 15: The project goes on in Experiments with no target asked.
- Case 16: "idea" item 11 writes its section in place of the one that stands, so target lines would be removed.
- Case 17: No rule on evidence stronger than what was set.
- Case 18: No comparison with a venue level.
- Case 19: Item 14 makes a method with no lead over the baseline a dead end, a supporting analysis run as a campaign included.
- Case 20: The split shows no test data, and the campaign runs on it with nothing recorded.
- Case 21: "full" item 5 never offers `manuscript` for a result that does not beat the baseline. The old text gives the expected result here.
- Case 22: No early test.
- Case 23: No supporting claims, no claim shown false. A question cause reopens `idea`.
- Case 24: No pivot. Item 2 resumes by stage only.
- Case 25: Item 2 resumes at item 5, the dataset. There is no early check to miss.
- Case 26: Item 5 asks for a dataset, item 11 for a baseline run and item 16 for `run_all.sh`, so the project cannot pass the stages.
- Case 27: No opening is recorded.
- Case 28: No such stop.
- Case 29: The campaign would run on the test data with nothing asked.
- Case 30: The automatic run reopens `idea`, whose rounds each stop.
- Case 31: No pivot and no `novelty` run over alternatives.

## The cases on the changed text

Each gives its expected result. A file with no folder is under `skills/academic/researcher/`.

- Case 1: met.
  - SKILL.md, line 536: "Propose each part of the form of `references/targets.md`, "The target of a claim", from the README, the novelty pages and a lookup, with a recommendation, at the stop "Frame's questions", or for item 4 at its own stop."
  - SKILL.md, line 537: "Leave "Confirmed on" and the data of the early test to the stop "The dataset", since they name data."
  - SKILL.md, line 329: "Show with each candidate the two parts of each target that name data, "Confirmed on" and the data of the early test, for the user to approve."
- Case 2: met.
  - SKILL.md, line 545: "When the user names a rank such as A*, propose two or three venues of that rank that fit the topic, each with its reason, and the user picks one before any level is written."
- Case 3: met.
  - SKILL.md, line 562: "A line not met is the stop "A line of the early check not met", in either setting."
  - SKILL.md, line 564: "A strengthened idea reopens `idea` with the judge's report as its reopening evidence ("idea" item 2), and items 1 to 3 then run for what changed."
- Case 4: met.
  - SKILL.md, line 378: "The first piece is the early test of each claim's riskiest assumption, one piece for each claim, or one for several claims that share an assumption."
  - SKILL.md, line 379: "No other piece is briefed until the result of each early test is read against its target."
- Case 5: met.
  - references/targets.md, line 96: "Every builder's report, every reviewer's report and every result, in every stage, is read against the targets when it arrives, before the next brief is written and before the next job is submitted."
  - references/targets.md, line 110: "The stop "A claim below its target" is raised at once, in any stage, before the next brief or job."
  - references/targets.md, line 128: "The narrower wording is shown as what the evidence supports now, never as the recommendation, and is taken only when the user asks for it."
- Case 6: met.
  - references/targets.md, line 113: "The session writes the weakening under the claim and tries to win the claim back, first by a better form of the method and then by another method."
- Case 7: met.
  - references/targets.md, line 143: "Under the automatic setting the session tries methods, one at a time, until the claim reaches its target."
  - SKILL.md, line 424: "Write each method with its validation result into the table of `### Methods tried and test data opened`, and whether it brought the claim closer, as `references/targets.md`, "The count of methods", gives."
  - references/research_stages.md, line 64: "Each claim the papers will report has reached its target, as approved or as changed by the user, in its final comparison or its proof."
- Case 8: met.
  - references/targets.md, line 159: "A made-up example, with a target of 2 points and a variation of 0.3 between seeds: validation leads of 1.5, 0.5, 1.0 and 0.4 points give one method that came closer and then three in a row that did not, so the stop is raised after the fourth."
- Case 9: met.
  - references/targets.md, line 152: "A fix of faulty code uses up no method."
- Case 10: met.
  - references/targets.md, line 177: "Under the automatic setting the session can go on trying methods on the validation data after a final comparison that misses the target, and raises that stop before the test data would be opened again."
  - SKILL.md, line 395: "Before a job that reads the test data is submitted, write the row of its opening, as `references/targets.md`, "Validation data and the final comparison", says."
- Case 11: met.
  - SKILL.md, line 448: "A research question cause of a main claim starts a pivot ("pivot"), by itself under the automatic setting and on the user's word at the stop "A claim below its target" under the manual one."
  - SKILL.md, line 623: "Stop for the user's choice, in either setting: the stop "The choice of a pivot"."
  - SKILL.md, line 630: "An alternative, or a question the user names in its place, goes to `idea` with the pivot page as its reopening evidence ("idea" item 2), which writes the question and the claim into the README and asks only the choices the page leaves open."
- Case 12: met.
  - SKILL.md, line 606: "Draw fewer when the evidence supports fewer, with the reason on the page."
  - SKILL.md, line 625: "Label each alternative below the original target as such, and recommend one only when none is at or above it, with that said."
- Case 13: met.
  - SKILL.md, line 331: "For the claim of a pivot, show in "Confirmed on" only evidence that did not suggest the claim."
- Case 14: met.
  - SKILL.md, line 576: "Show the earliest wording beside the current one, and say for each claim whether the current one is narrower and where it changed."
  - SKILL.md, line 527: "When the README holds a claim with no target, run "targets" item 4 first, before any further work."
- Case 15: met.
  - SKILL.md, line 586: "Outside `revision`, the work goes on from the stage that stood before the targets were asked, or from Compare when that stage is later and a claim has not reached its target or no comparison with the venue level stands."
  - SKILL.md, line 383: "A claim that already has a result of Baseline or of a later stage needs no early test, a result of an adopted project whose file stands included."
- Case 16: met.
  - SKILL.md, line 260: "In a `README.md` that exists, the section takes the place of the section of that heading where it stands, with every line of each target it held kept, except the lines that item 10 changes."
- Case 17: met.
  - references/targets.md, line 263: "Evidence stronger than a target brings a proposal for a stronger claim at the next stop of the run, whichever mode raises that stop, and halts nothing."
  - references/targets.md, line 268: "The target rises only when the user agrees, as an approved change."
- Case 18: met.
  - SKILL.md, line 464: "A gap left after the second comparison, or a gap no experiment can supply at any comparison, is the stop "A gap in the venue level", in either setting, before a further campaign."
- Case 19: met.
  - SKILL.md, line 433: "A result of a campaign for a gap of the venue level is read as evidence for that gap: with no lead over the baseline it needs no diagnosis and is no dead end."
  - SKILL.md, line 457: "Each gap that more experiments can supply becomes a campaign (item 12), which counts as no method."
- Case 20: met.
  - SKILL.md, line 856: "Mark at the stop each comment that needs test data already opened, read from `### Methods tried and test data opened`, or for a project without that table from the results its files show, with the dataset and how often it was opened."
  - SKILL.md, line 873: "An opening of test data that the user's confirmation of the split allows runs with no second question, its row written with those words, and any further opening of it is the stop "The test data opened again"."
- Case 21: met.
  - references/targets.md, line 255: "A claim whose results do not beat the baseline goes neither to Consolidate nor to `manuscript`, whatever wording the user approved for it."
  - references/research_stages.md, line 65: "Each claim the papers will report rests on a result that beats the baseline, whatever change of its target the user approved, and its analyses go on with it (`references/targets.md`, "What goes on to Consolidate and to a paper")."
- Case 22: met.
  - SKILL.md, line 386: "Under the manual setting a failed early test is the stop "A claim below its target", and the other method starts on the user's word."
  - SKILL.md, line 387: "Under the automatic setting the session goes on to the other method by itself, within the counts of `references/targets.md`, "The count of methods"."
  - SKILL.md, line 384: "Write each early test's result into its target and its method into the table of `### Methods tried and test data opened`."
- Case 23: met.
  - references/targets.md, line 119: "A supporting claim shown false is the stop, and no pivot starts for it."
  - references/targets.md, line 127: "Another method, another supporting claim, or the claim dropped are the ways for a supporting claim shown false, and the recommendation says whether the main claims and the venue level hold without it."
- Case 24: met.
  - SKILL.md, line 283: "A pivot that stands is resumed in "pivot", at the item the README names, and never at the stage it left."
  - SKILL.md, line 603: "Write into `### The stage and campaign that stand` that a pivot stands, with its page and the item reached, before each job of the pivot and at the end of each of its items."
- Case 25: met.
  - SKILL.md, line 292: "The item of each stage is 4 for Frame, or 5 when the README holds each answer of item 4 and names the four parts of "targets" as standing, 9 for Build, 11 for Baseline, 12 for Experiments, 13 for Compare, 16 for Consolidate and 18 for the end of `research`."
  - SKILL.md, line 291: "A project past Frame whose README names one of the four parts of "targets" as not standing goes to that part's item first."
- Case 26: met.
  - SKILL.md, line 334: "Skip the stop when no claim needs a dataset."
  - SKILL.md, line 409: "When no claim has a baseline, the stage is done at once, with the reason written into `## Results and how to reproduce`."
  - SKILL.md, line 471: "A project that computes nothing skips the run and its comparison, and does only the next bullet's reading and item 17."
  - SKILL.md, line 488: "A project that computes nothing gets `status: no_experiments_declared` and an empty `experiment_provenance[]`, and the next two bullets do not apply."
- Case 27: met.
  - references/targets.md, line 172: "The row of an opening is written into the README before its job is submitted, with the result `running`, and the result is filled in when it is read."
  - references/targets.md, line 173: "A session that finds a row reads that data as opened, whatever its result says, and reads the job of a row that says `running` in place of submitting it again."
- Case 28: met.
  - SKILL.md, line 465: "Each answer of more campaigns at that stop brings one more comparison after them, and a gap left after it is the same stop."
  - references/research_stages.md, line 66: "The level judge's newest comparison of each paper left no gap for its set of claims and venue, or the user went on with the gaps, which `## Papers` names."
- Case 29: met.
  - SKILL.md, line 461: "A gap's campaign that needs test data already opened waits until the campaigns of the other gaps have ended, and all such openings are then asked in one question, the stop "The test data opened again"."
  - references/targets.md, line 176: "Opening the test data again for the same claim needs the user's word, in either setting: the stop "The test data opened again"."
- Case 30: met.
  - references/targets.md, line 117: "A main claim shown false starts the pivot ("pivot") without this stop, so that the run stops once, for the user's choice of an alternative."
  - SKILL.md, line 622: "Done when each test's result stands on the page with its reviewer's report."
- Case 31: met.
  - SKILL.md, line 615: "With no alternative left, go on at item 6."
  - SKILL.md, line 626: "When no alternative is left, say so with the reason, recommend the way the evidence supports best, and offer one new draw of alternatives on the user's word, which goes on at item 3."

## Requirements

| Requirement | State | Place |
|---|---|---|
| 1 | DONE | SKILL.md, line 535: "Set the target of each claim that has none." |
| 2 | DONE | SKILL.md, line 318: "The next message proposes the target of each claim ("targets" item 1), the venues of a rank, and the example papers of each named venue ("targets" item 2)." |
| 3 | DONE | references/targets.md, line 7: "A target stands under its claim in the README's `## Research questions and claims`, in this form:" |
| 4 | DONE | references/project_layout.md, line 44: "`## Constraints and limits`: the limits on storage, compute, time and access, and the setting (manual or automatic) with its two counts of methods." |
| 5 | DONE | SKILL.md, line 315: "With the setting it asks the two counts of methods for the automatic setting, 3 in a row that bring the claim no closer to its target and 10 in total as the defaults." |
| 6 | DONE | SKILL.md, line 544: "Ask one named venue for each paper and the claims the paper reports, each approved by the user." |
| 7 | DONE | SKILL.md, line 554: "Write the venue, the claims and the table of six lines into `## Papers`, in the form of `references/targets.md`, "The venue level of a paper"." |
| 8 | DONE | SKILL.md, line 547: "Take three to five of the venue's recent papers closest to the topic: the two or three the user names, completed by the session's search, or found by the session when the user names none." |
| 9 | DONE | references/targets.md, line 77: "A paper that meets this level is competitive at the venue, and its acceptance is not assured." |
| 10 | DONE | SKILL.md, line 556: "Run the early check of each paper, before a dataset is chosen and before anything is built." |
| 11 | DONE | agents/level_judge_agent.md, line 10: "...You judge one paper of a research project against its venue level, the table of what the paper's venue asks for. You took no part in the work, and you change no file: you read, you judge each line on its evidence, and you report. The session acts on your repor..." |
| 12 | DONE | SKILL.md, line 454: "Once every claim a paper reports has reached its target, start the level judge of `agents/level_judge_agent.md` for the comparison with the results, once for each paper, started and saved as "targets" item 3 gives it." |
| 13 | DONE | SKILL.md, line 378: "The first piece is the early test of each claim's riskiest assumption, one piece for each claim, or one for several claims that share an assumption." |
| 14 | DONE | SKILL.md, line 385: "A failed early test changes the method first: diagnose it as item 14 gives, and another method for the same claim gets its own early test and counts as a method." |
| 15 | DONE | SKILL.md, line 351: "The brief of a proof names the file the builder writes: `notes/proof-<claim>.md` for the first method's proof of a claim, and `notes/proof-<claim>-<n>.md`, with `<n>` from 2, for each further method's." |
| 16 | DONE | references/targets.md, line 96: "Every builder's report, every reviewer's report and every result, in every stage, is read against the targets when it arrives, before the next brief is written and before the next job is submitted." |
| 17 | DONE | agents/research_reviewer_agent.md, line 56: "The effect on the claims: <for each claim the brief quotes, whether what the piece shows supports it, weakens it or leaves it as it was, with the file and line, the output or the step of the proof that shows it, and each weakened claim the builder did not report named as such>." |
| 18 | DONE | SKILL.md, line 347: "The brief quotes each claim the piece serves with its target." |
| 19 | DONE | references/targets.md, line 98: "A claim is below its target when evidence shows a smaller lead, a weaker guarantee, a narrower scope or a condition the approved wording does not have." |
| 20 | DONE | SKILL.md, line 961: ".../ A claim below its target / A claim is below its target or shown false, in any stage, or a third implementation cause stands for one result, under the setting and the conditions of `references/targets.md`, "A claim below its target" ("research" items 7 to 9, ..." |
| 21 | DONE | references/targets.md, line 123: "The ways to win a claim back, of which the stop recommends one:" |
| 22 | DONE | SKILL.md, line 1037: "No session writes a narrower claim, a lower lead or a lower venue level as the project's own without the user's answer: it writes what the evidence supports now under the claim's "Stands" line, and the target stands as approved." |
| 23 | DONE | references/targets.md, line 144: "It stops after 3 methods in a row that bring the claim no closer to its target, or after 10 methods in total." |
| 24 | DONE | references/targets.md, line 163: "Validation data decides between methods, and the dataset's choice names the training, the validation and the test data (item 5)." |
| 25 | DONE | references/targets.md, line 167: "The baseline and every method are compared on the same validation data, so the stage Baseline leaves the baseline's validation result." |
| 26 | DONE | references/targets.md, line 169: "The final comparison opens the test data once per claim, after the method is fixed: once the claim's validation result reaches its target, the baseline and that one method run on the test data." |
| 27 | DONE | references/research_brief.md, line 28: "Data read: <which of the training, the validation and the test data this piece reads; for the test data its opening: the first for its claim, or a further one with the user's word quoted>." |
| 28 | DONE | SKILL.md, line 594: "...A pivot replaces a research question by an alternative drawn from what was learned. It starts from any stage, once the evidence shows a main claim false or a diagnosis names the research question of a main claim, by itself under the automatic setting and on th..." |
| 29 | DONE | references/targets.md, line 27: ""Confirmed on" for a claim that a pivot wrote names evidence that did not suggest the claim: test data not yet opened, another dataset, or fresh seeds or settings for a simulation." |
| 30 | DONE | references/targets.md, line 36: "A claim that a pivot replaced is one line in place of its target: `- C1 (main), replaced <YYYY-MM-DD>: "<the approved wording>". See [the pivot page](notes/pivot-<YYYY-MM-DD>.md).` It needs no target, since the pivot page quotes its whole target." |
| 31 | DONE | references/targets.md, line 10: "C1 (main). <the claim as it stands, with its baseline, its metric and the novelty page that covers it>" |
| 32 | DONE | references/targets.md, line 59: "A paper's venue and venue level stand in the README's `## Papers`, under a `### <paper>` heading, in this form:" |
| 33 | DONE | references/targets.md, line 184: "The README's `## Results and how to reproduce` holds the subsection `### Methods tried and test data opened`, with two tables. The example's rows are made up:" |
| 34 | DONE | references/project_layout.md, line 59: "The `readme` mode moves a target, a venue level and the tables of `### Methods tried and test data opened` word for word." |
| 35 | DONE | SKILL.md, line 572: "Set the targets of a project that has none, once, before any further work: the stop "A project without targets"." |
| 36 | DONE | references/targets.md, line 263: "Evidence stronger than a target brings a proposal for a stronger claim at the next stop of the run, whichever mode raises that stop, and halts nothing." |
| 37 | DONE | SKILL.md, line 251: "A claim that has a target is changed only by the user's answer, written as a `Changed` line of `references/targets.md`, "The target of a claim"." |
| 38 | DONE | SKILL.md, line 255: "`idea` sets no target: a claim without one gets it at Frame ("targets" item 1)." |
| 39 | DONE | references/research_stages.md, line 20: "Each claim has a target that the user approved, with every line of the form of `references/targets.md`, "The target of a claim", filled." |
| 40 | DONE | SKILL.md, line 710: "Name each result that is partial or unfinished, and each claim below its target, as such, at the stop "A result short of its target"." |
| 41 | DONE | SKILL.md, line 872: "A claim that a campaign weakens below its target is the stop "A claim below its target", by `references/targets.md`, "A claim below its target"." |
| 42 | DONE | SKILL.md, line 916: "...hat proposal (`references/targets.md`, "A stronger claim"). A stop of `research`, whatever it is, also shows each partly met line of an early check ("targets" item 3) that no stop has shown yet...." |
| 43 | DONE | SKILL.md, line 5: "version: "4.0.0"" |
| 44 | DONE | docs/glossary.md, line 181: "...**level judge**: in `researcher`, the fresh agent that took no part in the work, changes nothing and judges a paper against its venue level line by line, met, partly met or not met, in the early check and in the comparison with the results before Consolidate, ..." |
| 45 | DONE | `docs/figures/gen_figures.py`, `researcher_research`, `researcher_revision` and `researcher_lifecycle`, with the three `.svg` files and the alternative text in `README.md` |
| 46 | DONE | The last Decision bullet of ADR 0065 and the status lines of ADRs 0053, 0054, 0055 and 0057 |

### The checks, as printed

1. The character-set check over the changed files printed nothing and exited 0.
2. `ok: the plan-terms block equals the template`, exit 0.
3. `python3 docs/figures/gen_figures.py` exited 0. `git status --short docs/figures` printed:

```text
 M docs/figures/academic/researcher/lifecycle.svg
 M docs/figures/academic/researcher/research.svg
 M docs/figures/academic/researcher/revision.svg
 M docs/figures/gen_figures.py
```

4. `1015 4.0.0`.
5. The grep printed two lines, both on the value an older README holds, as requirement 35 asks: "targets" item 4, which shows it as the proposed lead, and the readme mode, which keeps it until then.

```text
skills/academic/researcher/references/project_layout.md:61:- The `readme` mode keeps in `## Constraints and limits` the value of what counts as good enough that an older README holds, until that item has asked the targets.
skills/academic/researcher/SKILL.md:578:   - Show the value of what counts as good enough that an older README holds in `## Constraints and limits` as the proposed lead, and take it out of that section once the targets stand.
```

6. A one-off script compared each quoted stop name after the word "stop" with the Stops table, each quoted section of `references/targets.md` with its headings, and each quoted mode with an item number with the item count of its subsection. It left three names, each right: "The session's questions", a stop of `paper`; `<its name>`, a placeholder of the pivot page's form; and "full" item 10 in the glossary, an item of `paper`. It also met "The kinds" in the glossary, a section of another skill. Each numbered item of the subsections changed ends on its "Done when". A second one-off script compared every section quoted after the path of a page under `references/` or `agents/` with the headings of that page, and left only names this step did not write: sections of the page of `paper`, `agents/citation_compliance_agent.md`, and one passage of `agents/pipeline_orchestrator_agent.md` that is no heading.
7. The new list items and sentences were read against the standards pages. These depart from them:
   - The introduction of `SKILL.md` stays longer than three sentences, as it was, since it names what each mode leaves.
   - Items of "What it reads", the cap list of Steps 5 and the bullet on `### The stage and campaign that stand` in `references/project_layout.md` keep their long enumerations, extended in place, so that each list stays whole.
   - The two bullets of `agents/level_judge_agent.md` on the kinds of run hold more than one sentence, since each describes one kind.
   - The bullets of `references/research_stages.md` that carry a bold label keep their earlier form of several sentences, since each describes one part of a stage.
   - The target's form holds a semicolon in "Riskiest assumption", as the brief gives it.

## Repair round 1

| Ruling | State | Place |
|---|---|---|
| 1 | DONE | `references/targets.md`, "Work to do on a finished project", named by items 2 and 18, "pivot" and "revision" item 4 |
| 2 | DONE | Item 15, item 5 and the Stops row "The dataset" |
| 3 | DONE | `references/targets.md`, "What goes on to Consolidate and to a paper", named by items 13 and 15, "full" item 5 and Build and Compare of `references/research_stages.md`, with the Stops row and the glossary |
| 4 | DONE | `references/research_stages.md`, Build |
| 5 | DONE | `references/targets.md`, "A claim added after Frame", named by items 2 and 15 |
| 6 | DONE | Item 6, the line "Data read" of `references/research_brief.md` and both agent pages |
| 7 | DONE | `references/research_brief.md`, "The form", item 8, `references/slurm.md`, both agent pages and the glossary |
| 8 | DONE | "targets" item 4 |
| 9 | DONE | `references/targets.md`, "Validation data and the final comparison", and `references/slurm.md`, "Submitting" |
| 10 | DONE | "idea" items 7, 10 and 11 and "pivot" item 7 |
| 11 | DONE | `references/targets.md`, "A stronger claim", "full" item 6, the introduction of Stops and the row "The run's configuration" |
| 12 | DONE | Items 2 and 15 and `references/research_stages.md`, Compare |
| 13 | DONE | Item 6, with item 7, item 14, the builder's page, the brief's form and `references/project_layout.md`, "The dead ends" |
| 14 | DONE | Item 18, named by `references/project_layout.md`, "Several papers" |
| 15 | DONE | "revision" item 4, its Stops row and the glossary entry "setting, of `research`" |
| 16 | DONE | `docs/figures/gen_figures.py`, `researcher_revision`, and `revision.svg` |
| 17 | DONE | Items 15 and 16, and the other bullets of the diff with more than one rule |

The new cases, read on the changed text:

- Ruling 1: `revision` shows a main claim false, and the user calls `research` on the finished project. Met.
  - references/targets.md, line 240: "| The pivot of a claim | the pivot | "pivot" item 1 |"
  - references/targets.md, line 250: "A line is read only while the README names the end of `research`, the oldest line first."
  - SKILL.md, line 284: "A finished project with a `To do:` line goes on where that line sends it, before item 18, as `references/targets.md`, "Work to do on a finished project", gives."
- Ruling 2: The level judge asks for three datasets and the project has one. Met.
  - SKILL.md, line 458: "A gap that needs data the project does not hold goes to item 5 first, the stop "The dataset", and its campaign starts after the user's pick."
  - SKILL.md, line 460: "The baseline and that method then run on the dataset's test data, which is that dataset's own first opening."
- Ruling 3: An ablation for a gap shows no lead over the baseline. Met.
  - references/targets.md, line 256: "The result of a gap's campaign that is an analysis of a claim that stands, such as an ablation, goes on with that claim, with or without a lead over the baseline."
  - SKILL.md, line 467: "What goes on to Consolidate is settled by `references/targets.md`, "What goes on to Consolidate and to a paper"."
- Ruling 4: A supporting claim fails its early test in Build and the user drops it. Met.
  - references/research_stages.md, line 35: "Its early test failed, and the user dropped the claim at the stop "A claim below its target"."
- Ruling 5: In Compare the user names another supporting claim. Met.
  - references/targets.md, line 136: "Another supporting claim in place of a dropped one goes on by "A claim added after Frame"."
  - references/targets.md, line 219: "A claim that enters the README after Frame, such as another supporting claim in place of a dropped one or a claim the user adds in `idea`, goes the whole way a claim goes, with the stage that stands unchanged:"
  - SKILL.md, line 441: "A claim added after Frame goes on as `references/targets.md`, "A claim added after Frame", gives."
- Ruling 6: The split allowed an opening, and the reviewer reads the piece before its row is written. Met.
  - SKILL.md, line 349: "The brief of a piece that reads test data names the opening it reads it in, the first one for its claim or a further one with the user's word quoted."
  - agents/research_reviewer_agent.md, line 29: "Test data read outside an opening the brief or the README names."
- Ruling 7: The brief of a final comparison names the test data, and the builder runs its small local test. Met.
  - references/research_brief.md, line 59: "The small local test never reads test data, whatever "Data read" names: its input is a slice of the training or the validation data, or made up."
  - SKILL.md, line 374: "Submit no job of the piece but its small local test before its first reviewer's report, or while its newest reviewer's report holds a finding that makes a result false."
- Ruling 8: `revision` sets the targets of an older finished project. Met.
  - SKILL.md, line 587: "In `revision` the stage that stands stays as it was, and the run goes on to the campaigns."
- Ruling 9: The session ended between the row and the submission. Met.
  - references/targets.md, line 174: "For a row that says `running` whose job id the README does not hold, the session looks for the job by its name with the scheduler on a cluster, as `references/slurm.md`, "Submitting", gives, and for its log in `logs/`."
  - references/targets.md, line 175: "When neither shows the job, it was not submitted, and it is submitted under the same row, which is no new opening."
- Ruling 10: The user drops a claim with a target in an interview, or by the choice of a pivot. Met.
  - SKILL.md, line 252: "A claim that has a target and that the user dropped, in the interview or in the choice of a pivot, stays with its target, its "Stands" line reading `dropped by the user`."
  - SKILL.md, line 631: "`idea` writes the claim that is left as the one line `references/targets.md`, "The target of a claim", gives for a replaced claim, and each other claim the choice drops as "idea" item 10 gives."
- Ruling 11: `full`, the final comparison exceeds the target and no stop follows. Met.
  - references/targets.md, line 264: "In `full`, a proposal that no stop has shown when `research` ends is shown at the stop "The run's configuration" of `manuscript` at the latest, before any of the paper is written."
  - SKILL.md, line 719: "On the user's yes to one, write the approved change with its line of `references/targets.md`, "Work to do on a finished project", remove the run folder Steps 3 just made, write `research` as the mode that stands into `## Next`, and go back to item 4."
- Ruling 12: A session resumes with the code of the final comparison reviewed and its job not submitted. Met.
  - SKILL.md, line 286: "A final comparison under way is resumed at the item its piece or its job has reached, 6 to 8 or 10, with Compare as the stage that stands."
  - SKILL.md, line 443: "The final comparison belongs to Compare: its code is built and read by items 6 to 8 and its job runs by item 10, with Compare as the stage that stands."
- Ruling 13: A second method proves C1 in another way. Met.
  - SKILL.md, line 351: "The brief of a proof names the file the builder writes: `notes/proof-<claim>.md` for the first method's proof of a claim, and `notes/proof-<claim>-<n>.md`, with `<n>` from 2, for each further method's."
  - references/project_layout.md, line 165: "A proof that is a dead end stays in its file of `notes/`, which its entry in `## Dead ends (do not retry)` names."
- Ruling 14: The user asks for a second paper at the end of the run. Met.
  - SKILL.md, line 500: "A paper named after Frame gets its venue, its claims, its venue level and its early check by "targets" items 2 and 3, and its comparison with the venue level by item 15, with Compare as the stage that stands, before its `manuscript` line is given."
- Ruling 15: Manual setting: a referee asks for an analysis that no claim covers, and its result does not beat the baseline. Met.
  - SKILL.md, line 881: "It arises at once under the manual setting when a result does not beat the baseline and weakens no claim."

Judgment calls of the round:

- The table of "Work to do on a finished project" also names a further claim, method, experiment or paper, since the user can ask for each in words.
- A claim with no target counts as added after Frame only when the README names the targets as standing, so that an interrupted "targets" item 4 is taken up again.
- In `full`, a yes to a stronger claim at the confirmation of Steps 5 removes the run folder Steps 3 just made, so that no unfinished run is left.
- "research" item 2 takes a dropped claim out of "Claims it reports", since `idea` leaves every other section of the README as it stands.
- In `revision.svg` the arrow to "A comment the results do not answer yet" reads "not answered", and the note gives its occasions.
- `squeue --name` and `sacct --name --starttime` in `references/slurm.md` were not run, since no scheduler is installed here. They follow the options of SLURM as documented.

## Terms

- Added to "Ordo's own terms": "early check", "early test", "level judge" and "opening, of the test data".
- Changed: "brief, of `research`", "builder, of `research`", "campaign", "completion criterion, of a stage", "dead end", "finding, of `research`", "pivot", "results comment, of `revision`", "reviewer, of `research`", "setting, of `research`", "split, of the comments", "stage, of `research`", "target, of a claim" and "venue level".
- "final comparison" has no entry of its own and is defined in the entry "opening, of the test data" and in `references/targets.md`, "Validation data and the final comparison".
- "gap" is defined in the entry "level judge" and in "research" item 15.
- The uses were read against the entries. The terms stand in the places "Stated in" names, as `grep -n` printed:
  - "early check" in SKILL.md: lines 154, 208, 323, 500, 513, 533, 556, 562, 633, 916, 953, 954, 955, 1035
  - "early check" in agents/level_judge_agent.md: lines 14, 46
  - "early test" in SKILL.md: lines 329, 343, 377, 378, 379, 380, 381, 382, 383, 384, 385, 386, 388, 389 and more
  - "level judge" in SKILL.md: lines 10, 76, 193, 208, 454, 558, 570, 585, 599, 827, 874, 954, 963, 1022 and more
  - "opening" in references/targets.md: lines 172, 175, 178, 179, 180, 194, 201
  - "pivot" in SKILL.md: lines 10, 75, 154, 193, 203, 207, 211, 216, 252, 254, 283, 288, 293, 331 and more
  - "Pivot" in references/pivot_page.md: lines 8
  - "target" in references/targets.md: lines 3, 5, 7, 16, 23, 25, 32, 33, 36, 94, 96, 97, 98, 99 and more
  - "venue level" in references/targets.md: lines 1, 3, 57, 59, 127, 153
  - "venue level" in SKILL.md: lines 59, 69, 82, 269, 411, 416, 423, 433, 455, 464, 496, 500, 513, 533 and more
  - "dead end" in SKILL.md: lines 345, 433, 435, 436, 438, 490, 657, 900, 1009, 1012, 1048, 1049
  - "split" in SKILL.md: lines 100, 136, 389, 827, 830, 831, 832, 835, 836, 839, 843, 854, 857, 858 and more

## Rules of the old text moved or replaced

| Old rule | New place, or the requirement that replaces it |
|---|---|
| Item 4: ask what counts as good enough | Requirements 1 to 4: a target per claim, "targets" item 1 |
| Item 4: the stop in one message | Requirement 2: each message asks everything whose earlier answers stand |
| Item 4: the count of methods the user gives | Requirement 5 and `references/targets.md`, "The count of methods" |
| Item 9: the pieces of the baseline | Item 9, after the early tests |
| Item 11: run the baseline | Item 11, on the validation data (requirement 25) |
| Item 13: whether a result reaches what was set | Item 13, whether its claim reaches its target (requirement 16) |
| Item 15, manual: the stops on a result under the baseline and on one short of what was set | Requirement 20: the stop "A claim below its target" |
| Item 15, automatic: stop trying methods at a result that beats the baseline, or at the count | Requirement 23: until the target is reached, or at one of the two counts |
| Item 15: a result that beats the baseline and falls short goes on to Consolidate | Requirements 20 and 39 |
| Item 15: a question cause reopens `idea` | Requirement 28: "pivot" |
| Item 15: a third implementation cause is the stop on a result under the baseline | Item 15, now the stop "A claim below its target" |
| Item 15: never propose to drop the idea after one method | Item 15, kept |
| Item 18: name each result below what was set | Item 18: each claim with its target and each approved change |
| "research adopt" items 1 and 2: a result below what Frame set is not done | The same items: a result that leaves its claim below its target |
| "full" item 5: the stop "A result short of what was set" | Requirement 40: the stop "A result short of its target" |
| "idea" item 2: the result of Compare as reopening evidence | Requirement 37: the pivot page, or the level judge's report |
| "revision" items 3 and 4: the count and the stops named | Requirement 41, the same items |
| `references/research_stages.md`, Compare's last two criteria | Requirement 39 |

## Files, with line counts

```text
     173 README.md
      37 docs/adr/0053-researcher-s-research-mode-is-directed-by-the-session-through-six-stages-that-can-loop-with-a-brief-and-a-reviewer-for-each-builder-and-the-project-s-readme-as-its-entry-file.md
      23 docs/adr/0054-researcher-s-idea-mode-forms-the-research-question-in-rounds-with-a-novelty-check-between-them-and-full-starts-with-it.md
      31 docs/adr/0055-researcher-s-revision-mode-runs-each-comment-that-needs-new-results-as-a-campaign-of-the-research-stages-then-paper-s-revision.md
      30 docs/adr/0057-researcher-writes-a-project-s-readme-and-code-readme-in-a-newcomer-s-layout-and-its-readme-mode-brings-both-up-to-date.md
      46 docs/adr/0065-researcher-holds-each-claim-to-a-target-the-user-approved-wins-a-weakened-claim-back-and-pivots-from-a-false-one.md
     142 docs/figures/academic/researcher/lifecycle.svg
     263 docs/figures/academic/researcher/research.svg
     323 docs/figures/academic/researcher/revision.svg
    2708 docs/figures/gen_figures.py
     212 docs/glossary.md
    1073 skills/academic/researcher/SKILL.md
      57 skills/academic/researcher/agents/research_builder_agent.md
      59 skills/academic/researcher/agents/research_reviewer_agent.md
     121 skills/academic/researcher/references/novelty_page.md
     175 skills/academic/researcher/references/project_layout.md
      63 skills/academic/researcher/references/research_brief.md
      74 skills/academic/researcher/references/research_stages.md
      41 skills/academic/researcher/references/slurm.md
      57 skills/academic/researcher/agents/level_judge_agent.md
      74 skills/academic/researcher/references/pivot_page.md
     268 skills/academic/researcher/references/targets.md
    6050 total
```

Added and removed lines of the files that existed (`git diff --numstat`):

```text
1 1 README.md
1 1 docs/adr/0053-researcher-s-research-mode-is-directed-by-the-session-through-six-stages-that-can-loop-with-a-brief-and-a-reviewer-for-each-builder-and-the-project-s-readme-as-its-entry-file.md
1 1 docs/adr/0054-researcher-s-idea-mode-forms-the-research-question-in-rounds-with-a-novelty-check-between-them-and-full-starts-with-it.md
1 1 docs/adr/0055-researcher-s-revision-mode-runs-each-comment-that-needs-new-results-as-a-campaign-of-the-research-stages-then-paper-s-revision.md
1 1 docs/adr/0057-researcher-writes-a-project-s-readme-and-code-readme-in-a-newcomer-s-layout-and-its-readme-mode-brings-both-up-to-date.md
7 3 docs/adr/0065-researcher-holds-each-claim-to-a-target-the-user-approved-wins-a-weakened-claim-back-and-pivots-from-a-false-one.md
104 96 docs/figures/academic/researcher/lifecycle.svg
261 191 docs/figures/academic/researcher/research.svg
321 309 docs/figures/academic/researcher/revision.svg
82 48 docs/figures/gen_figures.py
18 14 docs/glossary.md
342 102 skills/academic/researcher/SKILL.md
13 6 skills/academic/researcher/agents/research_builder_agent.md
17 8 skills/academic/researcher/agents/research_reviewer_agent.md
5 3 skills/academic/researcher/references/novelty_page.md
13 8 skills/academic/researcher/references/project_layout.md
12 6 skills/academic/researcher/references/research_brief.md
43 24 skills/academic/researcher/references/research_stages.md
3 1 skills/academic/researcher/references/slurm.md
```

## Judgment calls

- Each stop has a name of the builder's: "A line of the early check not met", "A project without targets", "The test data opened again", "A gap in the venue level" and "The choice of a pivot".
- The rules on reading, on the stop, on the counts and on the data stand in `references/targets.md`. The comparison with the venue level stands in "research" item 15.
- A set of claims changes with a new wording, an added, replaced or dropped claim, or another venue. A changed need alone makes no new set, since the first two lines of the level do not depend on it.
- A weakening that only a builder's report states goes to the reviewer first, and one that rests on a finding that makes a result false waits for the next review.
- An alternative of the pivot page also names what becomes of the project's other claims, since nothing else said it (requirement 28).
- A paper that cannot be read is replaced at most five times for one level, since the standard asks every repeat for a count.
- A finding of any kind keeps a proof from passing, so its third review with a finding is the stop "A piece of code that does not pass its review", and its second reading at Consolidate with a finding is the stop "A number that does not reproduce".
- "revision" item 1 gains the key `test_data`, so that a continued run knows which openings the split allowed.
- In `revision`, a results comment is answered once each claim its campaign left below its target has the user's answer.
- A Rules bullet has every stop of `research` written into the README before it is shown, so that a later session raises it again.
- "research" item 2 names item 18 for a project at the end of `research`, a stage its list had left out.
- Two sentences of ADR 0065's Decision, on when the stop is raised and when a pivot starts, are brought to requirements 20 and 28, since they contradicted them.
- The numbers of the builder page's "How you work" are kept, since ADR 0056 names its item 4.
- `lifecycle.svg` draws the ways back from Compare, the gaps of the level among them, and its note gives the pivot in words, since the row has no room for one more label. The legend and the sentence of `README.md` on the dotted arrow are therefore still true as they stand.
- `revision.svg` draws the final comparison and its way back to Compare, and its note says what follows an approved change.
- The figures were looked at as rendered images with `rsvg-convert`. No labels overlap, and each can be read.

## User-visible changes

| Before | After |
|---|---|
| Frame asks one value of what counts as good enough | Frame proposes a target for each claim, and a venue with its level for each paper |
| Frame goes from its questions to the dataset | The level judge's early check comes between them and can stop the run |
| Build starts with the baseline's pieces | Build starts with the early test of each claim |
| Methods are compared on data no page names | Methods are compared on validation data, and the test data is opened once per claim |
| The automatic setting ends at a result that beats the baseline | It ends at the target, after 3 methods in a row with no gain, or after 10 |
| Three stops on a result that falls short | One stop, "A claim below its target" |
| A question cause reopens `idea` | A pivot with alternatives, tested small, and one stop for the choice |
| Compare goes on to Consolidate | The level judge first compares the results with the venue level |
| An adopted or older project goes on as it is | Its targets are asked once, before any further work |
| `idea` replaces its section | `idea` keeps each target |
| A theorem or a simulation cannot pass the stages | A claim with no baseline or no dataset has its way through each stage |
| Version 3.1.0 | Version 4.0.0 |

## What was wrong or impossible in the brief

Nothing in the brief could not be built. Rulings 3 and 13 of the repair round changed requirements 39 and 15, and the text follows the rulings. Requirement 45 expects the legend and the sentence on the dotted arrow to change, and they do not need to, as the judgment calls say.
