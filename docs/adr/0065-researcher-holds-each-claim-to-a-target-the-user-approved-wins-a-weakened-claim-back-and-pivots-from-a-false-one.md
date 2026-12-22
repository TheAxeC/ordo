# 0065. researcher holds each claim to a target the user approved, wins a weakened claim back and pivots from a false one

Status: proposed; superseded by 0066 for the unattended setting in the stop for the user's choice at a pivot

## Context

ADR 0053 has Frame set one value of what counts as good enough for the whole project, and has only the stage Compare read a result against it. Evidence that arrives earlier, such as a reviewer's report that a guarantee holds only under a narrower condition, reaches no stop. Under the automatic setting a result that beats the baseline and misses what was set goes on to Consolidate (`skills/academic/researcher/SKILL.md`, "research" item 15). The README holds only the current wording of a claim, so several small weakenings are never compared with the claim as approved. No rule says on which data the choice between methods is made, and more methods tried on the same test data favour a lucky result: "Testing multiple models on the holdout set and choosing the one with the best performance on the holdout set can result in an over-optimistic estimate of performance" (REFORMS, https://arxiv.org/pdf/2308.07832). ADR 0054 lets Compare alone reopen the research question.

## Decision

- Each claim has a target the user approves at Frame: its approved wording, the lead or the guarantee it needs, the result that would show it false, and whether it is a main or a supporting claim. The approved text stays, and a change the user approves is added beside it. Targets take the place of the one value of what counts as good enough.
- Each paper has a venue and a venue level, written at Frame from the venue's reviewer guidelines and three to five of its recent papers closest to the topic. It is written for one named venue: for a rank such as A* the run proposes two or three venues of that rank and the user picks one. The example papers are the ones the user names, or else the ones the run finds. It is a table of six lines, each with its source: the kind of contribution, the difference from the closest work, the size and reliability of the lead, the breadth of evidence, the supporting analysis, and the theory where the venue expects it. The level judge, a fresh agent that took no part in the work, gives each line met, partly met or not met with its evidence, and no overall score.
- At Frame, before anything is built, the level judge judges the lines on the contribution and on the difference from the closest work as if every claim held. A line not met is a stop that shows ways to strengthen the idea.
- Before Consolidate the level judge compares the results with every line and lists what a reviewer would miss. The gaps become campaigns. This comparison runs at most twice, and gaps left after that are a stop.
- The first piece of Build is a small test of each claim's riskiest assumption, a proof check or a search for a counterexample for a theoretical claim. No other piece is briefed until its result is read against the target. A failed early test changes the method first.
- Every report and result of any stage is read against the targets. A claim below its target is one stop, "A claim below its target". The manual setting raises it at once. The automatic setting writes the weakening into the README and tries to win the claim back, by a better method and then by another method, and raises the stop when its methods run out or when a claim or a target would have to change. A main claim shown false starts the pivot under the automatic setting, and is the stop under the manual one. A narrower claim is only the user's decision.
- The automatic setting tries methods until the target is reached, and stops after 3 methods in a row that bring the claim no closer to it, or after 10 in total. Both numbers can be changed at Frame and extended at the stop. An improvement counts only when it exceeds the variation between seeds, and a fix of faulty code uses up no method.
- Validation data decides between methods. The test data is opened once per claim, for the final comparison, after the method is fixed, and opening it again needs the user's word. The README records every opening and how many methods were tried. A small dataset uses nested cross-validation, and a simulation fresh seeds or settings.
- A pivot starts from any stage, once the evidence shows a main claim false or the diagnosis names the research question. It writes a page in `notes/` with what was learned and three to five alternatives, fewer when the evidence supports fewer, checks each with `novelty`, tests the strongest two or three small, and stops for the user's choice. `idea` then writes the chosen question into the README, and Frame sets its target.
- A pivot's new claim is confirmed on evidence that did not suggest it: test data not yet opened, another dataset, or fresh seeds or settings for a simulation. A theorem needs only its proof.
- Evidence stronger than a target brings a proposal for a stronger claim at the next stop, and the target rises only when the user agrees.
- A project without targets has its earliest claim wording recovered from the novelty pages, the `idea` files, the README's git history and any manuscript, shown beside the current wording, and its targets asked once before any further work.
- `revision` compares its new results with the targets.
- This supersedes a part of four records, and the rest of each stands:
  - ADR 0053 in what counts as good enough, in what the setting does after a result, and in where the adopt mode continues a project without targets.
  - ADR 0054 in the sentence that Compare can reopen `idea`, and in the words "below what was set as good enough" of its second paragraph.
  - ADR 0055 in the words "Frame is not run again.", for the targets of a project that has none.
  - ADR 0057 in what a result reaches in `## Results and how to reproduce`.

## Alternatives rejected

- One project-wide value kept, with the original wording added: a weaker guarantee has nothing to be measured against.
- A venue for each claim: a venue judges a paper, so a supporting claim's level would mean little.
- A new stage for the early test: it needs the data loading that Build makes.
- Every weakening a stop under both settings: the automatic setting halts at each setback, and trying to win a claim back needs no decision of the user.
- A fixed count of methods: it stops work that still improves and spends every method on work that does not.
- Each method run on the test data, with the count reported: the best of several is favoured by luck, which a count does not remove.
- The level judged only once the results exist: a contribution too small for the venue is then found after the experiments are paid for, and more experiments do not enlarge it.
- An overall score of the level: it reads as more precise than the judgment is.
- The session judging its own results against the venue: the one who made the results grades them.
- The pivot held in `idea` alone: `idea` runs no code and starts no agent, so the user would choose between alternatives with no test behind them.
- A pivot's claim confirmed on the data that suggested it: the main claim becomes a tentative one, below the level the user approved.

## Consequences

A project's level drops only by an answer of the user, and a weakening is known when its evidence arrives. Frame asks more, a project needs validation data beside its test data, and one more agent role runs before Consolidate. A claim that is false stays false: when no alternative reaches the target, the run says so and shows the strongest ones. The pages that name what counts as good enough, the setting and the stops of `research` change with it.
