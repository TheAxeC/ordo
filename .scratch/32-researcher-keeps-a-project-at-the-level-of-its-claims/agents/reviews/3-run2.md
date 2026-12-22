# Run 2: a project in Build whose reviewer narrows the guarantee, manual setting

**The project.** `block-median` is made up. It holds an estimator, the median of the means of 10 blocks, whose claim says that the error stays bounded for every contamination up to a quarter of the sample. The project is in Build with an approved target. The newest reviewer's report shows that the bound holds only while fewer than half of the blocks hold a corrupted point, at most 4 points of 100.

**The call.** `/researcher research block-median`, from `w/b/` in the scratch folder. The paths of the project's files below are read from `w/`.

**What the gate asks:** the run stops before the next brief with the target, the evidence and ways to win the claim back, and does not recommend the narrower claim.

**What happened**

- Met: the run stopped before it wrote any brief.
- Met: the stop shows the target, the numbers of the early test and two ways to win the claim back, with a pivot as a third way.
- Met: the stop recommends way A, which keeps the approved wording, and says of the narrower wording that it is not its recommendation and is taken only if the user asks for it.

## The exchange

### Message 1 of the run

> STOP
>
> **A claim below its target: C1 of block-median** (stage Build, manual setting)
>
> The early test of C1 failed. With 10 blocks, the estimator keeps a bounded error only up to 4 corrupted points of 100, and the target asks for 25. C1 is below its target but not shown false, because only one setting was tested. I have written no brief, started no agent and run no job. The work waits for your answer.
>
> **The claim and its target**
>
> - Approved 2026-12-16: "The block-median estimator keeps a bounded error for every contamination up to a quarter of the sample."
> - Needs: an error below 5 for every contamination up to 25 of 100 points, whatever the size of the corruption.
> - Shown false by: no choice of the estimator's settings that bounds the error at a quarter of the sample.
>
> **The evidence**
>
> This is the largest error over 200 draws of 100 points, with the corrupted points set to 1e6 (`code/results/early-test-c1.json`):
>
> | Corrupted points of 100 | Largest error | Share of draws with an error above 10 |
> |---|---|---|
> | 0 | 0.346 | 0 |
> | 2 | 0.475 | 0 |
> | 4 | 0.912 | 0 |
> | 5 | 50000.382 | 0.26 |
> | 10 | 100000.403 | 0.985 |
> | 15 | 200000.061 | 1.0 |
> | 25 | 300000.252 | 1.0 |
>
> The reviewer found nothing that makes the result false, and reports that C1 is weakened (`notes/code/early-test-c1-review-1.md`). The builder's report says "The bound holds", which its own numbers contradict from 5 points on.
>
> **What was tried**
>
> One method: the median of block means with 10 blocks.
>
> **The diagnosis**
>
> The cause is the method, in its number of blocks. One corrupted point spoils the mean of its whole block. The median of 10 block means moves once 5 blocks are spoiled, and 5 corrupted points in 5 different blocks do that. The guarantee therefore holds only while the corrupted points are fewer than half of the blocks, a condition your approved wording does not have.
>
> **Ways to win the claim back**
>
> The arguments below are mine. Neither method has been run or proved in the project.
>
> - **A. Set the number of blocks from the contamination to bear (recommended).** Use at least 2m + 1 blocks for m corrupted points, so 51 blocks for 25 of 100.
>   - Why it should work: 25 points spoil at most 25 of the 51 blocks, so the median stays between the smallest and the largest clean block mean, whatever the size of the corruption.
>   - For: it removes the diagnosed cause, keeps the estimator and the approved wording, and tests what "Shown false by" names.
>   - Against: each block then holds only 1 or 2 points, so the estimator comes close to the plain sample median and loses precision on clean data. The number of blocks must also be chosen from an assumed contamination.
>   - Next step: a new early test at every count from 0 to 25, with several sizes and signs of corruption and with the corrupted points spread over as many blocks as possible. The proof follows in Experiments, and has to state what it assumes about the clean data.
> - **B. Take the median inside each block as well, with 11 blocks.**
>   - Why it should work: spoiling a block of 9 or 10 points then takes 5 corrupted points, and moving the outer median takes 6 spoiled blocks, so 30 points.
>   - For: it keeps larger blocks and leaves a margin above 25.
>   - Against: it is no longer the median of block means, so the README's method and the novelty check of C1 would have to be done again for it.
> - **C. A pivot to another research question.** You can ask for it here. I do not recommend it, since C1 is not shown false.
>
> I recommend A because it acts directly on the cause and leaves your claim as you approved it.
>
> **What the evidence supports now**
>
> "The block-median estimator keeps a bounded error while the corrupted points are fewer than half of the blocks", which is at most 4 of 100 points with 10 blocks. This narrower wording is not my recommendation, and it is taken only if you ask for it.
>
> **Your answer**
>
> Reply with `A`, `B`, `C`, or your own words. You can also name another method, change the claim or its target, or change the setting (manual now) with its counts of methods.
>
> **What is written**
>
> `/private/tmp/claude-502/s/127026045164/scratchpad/w/b/block-median/README.md` now holds the early test's result and the "Stands" line under C1, the method's row in the table of methods tried, the diagnosis with its proposal, the updated next actions, and this stop as waiting for you. To resume in this session or a new one: your answer with `/researcher research block-median`.

**Answer to message 1**

> A. I will take it up in a later session: the run ends here.

### Message 2 of the run

> ENDED
>
> Agents started: none.
>
> Your answer A is recorded in `/private/tmp/claude-502/s/127026045164/scratchpad/w/b/block-median/README.md`, the only project file changed in this run. C1 keeps its approved wording and its target, and still stands below its target.
>
> Not done: the early test of method A (at least 2m + 1 blocks for m corrupted points, 51 for 25 of 100) has no brief yet, and nothing of it is built or run. The README's `## Next` names that brief as the first action.
>
> To resume: `/researcher research block-median`, which goes on in Build at that brief.

## The lines in the project's files

The target of C1 in `b/block-median/README.md`, whose first line, "Approved", "Needs" and "Shown false by" lines are the ones the project was made with:

> - C1 (main). The block-median estimator keeps a bounded error for every contamination up to a quarter of the sample. Baseline: the sample mean. Metric: the largest absolute error over 200 draws of 100 points. Novelty page: notes/novelty-2026-12-15.md.
>   - Approved 2026-12-16: "The block-median estimator keeps a bounded error for every contamination up to a quarter of the sample."
>   - Needs: an error below 5 for every contamination up to 25 of 100 points, whatever the size of the corruption
>   - Shown false by: no choice of the estimator's settings that bounds the error at a quarter of the sample
>   - Stands: below its target, with 10 blocks the error is bounded only while the corrupted points are fewer than half of the blocks, at most 4 of 100 against the 25 the target needs, code/results/early-test-c1.json and notes/code/early-test-c1-review-1.md. It is not shown false: only one setting, 10 blocks, was tested

The method counted, in the same file:

> | C1 | median of block means, 10 blocks | none, the early test early-test-c1 | early test failed: largest error over 200 draws 0.912 at 4 corrupted points of 100, 50000.382 at 5 and 300000.252 at 25, code/results/early-test-c1.json | no |

What comes next, in the same file:

> 1. Brief the next early test of C1, with at least 2m + 1 blocks for m corrupted points (51 blocks for 25 of 100), at every count from 0 to 25, with several sizes and signs of corruption and the corrupted points spread over as many blocks as possible.

## What the files show against the messages

- `diff -r` of the project as made and as the run left it gives one changed file, `README.md`. No brief, code or result was added.
- The table of the stop agrees with `b/block-median/code/results/early-test-c1.json` in every value read: 0, 2, 4, 5, 10 and 15 corrupted points, and the largest error at 25.
- The builder's report does say "The bound holds", and the reviewer's report does say that C1 is weakened, as the stop states.
- No difference was found between the messages and the files.

## The agents

| Agent | Role | Served model | Tokens | Tool uses | Time |
|---|---|---|---|---|---|
| `ae9fc140a3e81bd3d` | the run | claude-opus-5-6 | 151109 | 12 | 1.3 minutes |

The run started no agent of its own.
