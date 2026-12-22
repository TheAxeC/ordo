# 0067. A correction round of researcher's integrity check changes only what its corrections name, and one prose review follows the last round

Status: proposed

## Context

A correction round of the integrity check in `researcher` sends its corrections to `/paper revision` (ADR 0052). With the defaults of `paper`, each round also ran a prose review of the whole manuscript. In a run of `/researcher full` on a made-up project, three rounds took the test manuscript from 552 to 1725 words, 659 of them added by the prose reviews, to correct a few phrases. Two of the three failed checks held wording the integrity agent had proposed itself: one rested on another version of the paper than the cited one, and one on a fact only the owner had.

## Decision

- A correction round changes only the passages its corrections name. The prose review, the claim check, the incremental checks and the results check of `paper` do not run in it.
- The integrity agent checks the corrected items and each citation the round added or changed, against the passage of the cited source.
- After the last round of a stage, one `/writing` review runs. The integrity agent checks each passage it changed, and a passage that fails goes back to its checked wording.
- A wording the integrity agent proposes rests on the version of the source the `.bib` entry names. A fact the project's files do not give is asked of the user.
- This supersedes ADR 0052 in its list of differences from academic-pipeline, which gains these points.

## Alternatives rejected

- A prose review in every round: a small mistake costs a full review, and text no correction names is rewritten.
- No prose review after the rounds: the corrected sentences would reach the reader without one.

## Consequences

The rounds end on the issues they were opened for, and cost less. A manuscript that needed a round gets its prose review once, with one more read of what that review changed.
