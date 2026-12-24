# Choices taken under self-rule

Each choice the orchestrator took under self-rule waits here for the user's review, grouped by roadmap entry. The user agrees with a choice by typing `C<n> Agree`, or replaces it by typing `C<n> => <ruling>`, in any session on the repository. A reviewed choice leaves this file.

Last number: C167

# Entry 33 Plans build a manuscript step with paper and an application step with grant

## C166. which findings of a closing review the session applies when the brief keeps some sentences as they are (2026-12-24)

- Open item B (2026-12-24, raised by the gate's run). The closing review of `paper`, and the writing findings of `grant`, under self-rule: two texts give the session two answers, and no rule says which holds.
  - What the run showed: in the gate's run the page `skills/orchestration/plan-orchestration/references/paper-and-grant-steps.md`, "The stops of `paper`", row "The reply to the closing review", told the session to apply every finding whose fix changes no claim, result number or citation. The step's brief said that the text changes only where a comment asks for it or where an answer makes another sentence wrong. Five findings met the page's row, and the fix of four of them changes sentences the brief kept, one of the four reaching the revision's own sentences too. The session applied the one that met both texts and did not name the clash.
  - What goes wrong: a coauthor sends five comments, and under the page's row the revision also changes the tense of two sections and joins paragraphs that nobody commented on, so the coauthor has to read the whole paper again. Another session can follow the page where this one followed the brief, so the owner cannot tell from the rules what will come back.
  - A. The brief wins. The row leaves out, beside the findings whose fix changes a claim, those whose fix changes text the brief keeps as it is. For: a revision for given comments stays inside them, and a step whose brief sets no such limit, such as a full draft, still gets every finding applied. Against: older sentences keep their breaks of the writing rules, which the report then names.
  - B. The page wins. The row says that it holds whatever the brief says of the rest of the text. For: the whole text comes nearer to the writing rules. Against: it changes sentences the user asked to keep, and `/refute` then reads those changes as ones no item of the brief asks for.
  - C. Leave the page as it is. For: nothing changes. Against: the next session has the same two answers. This is the lazy option.
  - Recommendation: A, since the brief carries what the user asked for, and the skill's own findings are advice on it.

Taken: A
Booked: `.scratch/archive/33-plans-build-a-manuscript-step-with-paper-and-an-application-step-with-grant/plan.md:75` (Open item B)
Builds on it: 2a

## C167. when the next run of a step starts, and what waits for the call of the skill (2026-12-24)

- Open item C (2026-12-24, raised by the review of step 2). The run ran together what the page keeps apart, at the end of one run of `paper` and at the start of three.
  - What the run showed: the further run of the paper started while the build was still marked `working` and stood in no report. The page has each run end, with its closing message in the report, before its state becomes `ended`, and nowhere says that the next run waits for that. Before the calls of the further run, of round 1 and of the small fix, the session made the run folder, wrote its `config.md` and wrote the answers entry, the entry of the small fix already saying that the run raised no stop. The first two are the skill's own first steps, and the page does not say that all three wait for the call.
  - What goes wrong: a session cut off between two runs leaves a finished build that no report holds, so the next session makes the build again. An answers file that is written before the skill has asked says that a question was asked and answered when nobody asked it.
  - A. Add two sentences to "A run" of the page: the next run of a step starts only once the run before it has ended, its closing message in the report; and the call comes first, the session making no run folder and writing no record or answer of a run before it. For: both follow from what the page already asks, and a session reads them where it starts a run. Against: the page grows by two lines.
  - B. Leave the page, since its rules on the key `run` and on the answers already imply both. For: nothing changes. Against: the session of this run read those rules and still did otherwise. This is the lazy option.
  - Recommendation: A.

Taken: A
Booked: `.scratch/archive/33-plans-build-a-manuscript-step-with-paper-and-an-application-step-with-grant/plan.md:76` (Open item C)
Builds on it: 2a
