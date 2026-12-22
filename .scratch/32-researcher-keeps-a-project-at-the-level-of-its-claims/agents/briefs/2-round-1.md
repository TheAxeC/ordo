# Repair round 1 of step 2

The review is `agents/reviews/2-refuter.md`; the numbers in brackets are its findings. The brief `agents/briefs/2.md` and the standards pages hold unchanged. S is `skills/academic/researcher/SKILL.md`, U is `references/unattended.md`, C is `references/checkpoints.md` and T is `references/targets.md` of the same skill. Each item says what must hold, and you word it.

1. (1.1) C, "The way back to `research`": the way back is offered for every manuscript. For a paper whose project has no README, it gives the line `/researcher research adopt <project folder>`, and the paused run keeps in `state.json` the claim, its target and what the evidence must show, since no README can hold the `To do:` line yet. The adopted project takes that claim and target up when its targets are asked. U and every other place that names the way back agree.
2. (1.2) `references/research_brief.md`, "The form", gets a line for the time each run of the piece needs, off a cluster too, with what the session does with it, so that every brief holds it under every setting. The session under the manual and the automatic setting does nothing new with it. U, "The jobs", names that line.
3. (1.3) S, Rules: the sentence on the agents of `research` names the reading of a pivot's alternatives in an unattended run.
4. (1.4) S, Stops, "A skill not installed": the row holds the case of "What it reads" 7 for an unattended run that ends at a draft, and its moment.
5. (1.5) U, the row "The checkpoint after Stage 4.5": it also waits as "The checkpoints" gives, and it runs the correction round C gives for a wording found after Stage 4.5.
6. (1.6) S, Stops, "The split of the comments": the row shows each claim beside its target, the mark on a text comment that asks for less than a target, and that confirming the split is not the word for it.
7. (1.7) No change. The orchestrator accepts judgment call 4: requirement 24 is read as "for those dimensions, with the items of the decision".
8. (3.1) T, "Work to do on a finished project": one of the two equal bullets goes.
9. (4.1) C, "Each claim beside its target": a comment the session adds to a file of referee comments is marked there as the session's own, no referee comment. It gets no entry in the response letter and is no item of the completeness check, and the next checkpoint's table shows whether it was carried out. Read `skills/academic/paper/SKILL.md`, "revision", for how the letter is written from the comments file, and choose a form that its text honours without a change of that skill. When no form in the shared file does, the comment goes into a run of its own, `target-wording-comments.md`, within its count.
10. (4.2) U, "An incomplete revision", and C, for `new-results-comments.md`: whatever the source of the items, the file of an added run holds every item with its answer so far, so that a response letter written again answers each one. With a letter in hand, new results that answer a referee's comment change that comment's answer in it. State it once and name it from the other place.
11. (4.3) U, "From the results to the draft": only a paper of the approval whose `manuscript` run has not ended is written. A run paused for work in `research` goes on first. An approval whose end is reached is used up, and the record says so with its date. A later call on the project then asks for a new approval when the user wants the run unattended, and otherwise asks for the setting that holds.
12. (4.4) S, Steps 3, and U, "Where the setting holds": the setting binds while the README names unattended as the setting that stands and its approval is neither ended nor replaced.
13. (4.5) S, "research" item 2: the condition for resuming at item 5 names the approval under the unattended setting.
14. (4.6) U, "The one approval": a call of `manuscript` on a project folder with results and no draft, whose claims have no target, sets the targets by "targets" item 4 before the approval, as for `revision`.

Then read the whole diff once more as an unattended run would follow it, over the paths these items touch, and close what they make false elsewhere, the glossary, ADR 0066 and the figures' labels included.

`references/research_brief.md` joins the paths this step writes. A cell of a table keeps its form: one cell, no list.

Run every check of the brief's "Verify before you report" again, check 3 without a pipe so that its own exit code shows. Bring `agents/reviews/2-report.md` to the state after the round: the requirements table, the cases these items change, the terms, the judgment calls and the user-visible changes, with a last part "Round 1" that gives each item above as done with its place, or handed back with its proof.
