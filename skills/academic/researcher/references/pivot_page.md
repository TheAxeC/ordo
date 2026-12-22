# The pivot page

The session writes one page in this form for each pivot of `research`, at "pivot" item 2 of `SKILL.md`, to `notes/pivot-<YYYY-MM-DD>.md` of the project folder, with `-2`, `-3` and so on when that file exists. Items 3 to 7 of "pivot" fill it. Its readers are the user, who chooses an alternative from it or checks the choice an unattended run made, and `idea`, which takes it as its reopening evidence. "targets" in quotes and a stop named in quotes are those of `SKILL.md`.

## The form

```markdown
# Pivot: <the claim left, in a few words>

Date: <YYYY-MM-DD>. Started <by the automatic or the unattended setting, on the user's word at the stop "<its name>", or on the user's word in a call of `research`>. Stage that stood: <the stage and the campaign>.

## The claim and its target

<the claim with every line of its target, quoted from the README>

## Why the question is left

<the evidence that shows the claim false, with its file and the reviewer's report of the piece it comes from; or, for a claim that is not false, the level judge's report, the evidence of the stop where the user asked for the pivot, or the user's words in the call, quoted, with a sentence that says the claim is not shown false>

## What was learned

- <one thing the evidence shows, with its file>

## The alternatives

<the count of alternatives, and for fewer than three the reason>

### A1. <the alternative in a few words>

- Kind: <what it changes, such as the problem, the setting, the measure or the kind of claim>.
- Question: <its research question>.
- Claim: <its claim, a positive one>.
- Evidence that points to it: <the evidence, with its file>.
- Proposed target: <each part of the form of a target>.
- Level: <at, above or below the original target, with the reason>.
- Evidence that would confirm it: <data, seeds, settings or a proof that did not suggest it, or that the project has none>.
- Cost against the limits: <its storage, compute, time and access against `## Constraints and limits`>.
- Other claims: <each claim of the project that stands under it, and each that is dropped with the old question>.
- Novelty: <the verdict of its claim, with the novelty page>.

## The small tests

| Alternative | What was tested | On which data | Result, with its file |
|---|---|---|---|
| A1 | <its riskiest assumption> | <data that is no test data> | <the result, and the reviewer's report> |

## The choice

<the recommendation shown, then the user's answer as quoted lines, with its date; or, for an unattended run, the level judge's report on the alternatives, the alternative taken with its reason and its date, and the list of choices that holds it>
```

- The page has three to five alternatives, of more than one kind, and fewer only when the evidence supports fewer.
- An alternative never reports the failed claim, or a result that does not beat the baseline, as a finding.
- An alternative dropped after `novelty` or its small test stays on the page with the reason.
- The `Level` lines are the session's own reading, and the level judge of an unattended run is not given them (`references/unattended.md`, "The pivot").
- A new draw of alternatives goes on with the next numbers, under the same heading.

## An example

The project, its claims, files and numbers below are made up for this example, which shows one alternative of three:

```markdown
### A2. Agreement as a signal for relabelling

- Kind: the use of the measure, from training weights to the choice of what is labelled again.
- Question: does label agreement find the sentences whose relabelling helps a tagger most?
- Claim: relabelling the 5% of sentences with the lowest agreement gives a higher macro F1 than relabelling a random 5%.
- Evidence that points to it: low-agreement sentences held 31% label errors against 6% elsewhere, notes/code/early-test-c1-review-1.md.
- Proposed target: main. Needs: 2 points of macro F1 over random relabelling, beyond the seed interval. Shown false by: a lead of 0 or less at every budget. Riskiest assumption: corrected labels change the model. Early test: 200 corrected sentences against 200 random ones. Confirmed on: the test data of dataset B.
- Level: at the original target, with the same lead on the same metric.
- Evidence that would confirm it: dataset B, whose test data is not opened. Dataset A suggested the claim.
- Cost against the limits: 40 GPU hours of the 200 left, and one week of labelling.
- Other claims: C2 is dropped with the old question.
- Novelty: `partly done`, notes/novelty-2031-05-12.md.
```
