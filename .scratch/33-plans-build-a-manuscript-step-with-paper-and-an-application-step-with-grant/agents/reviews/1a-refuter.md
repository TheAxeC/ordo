# Step 1a refuter report (on /Users/axelfaes/workspace/ordo/.agents/worktrees/33-plans-build-a-manuscript-step-with-paper-and-an-application-step-with-grant-1a-hub, base 0bfbc3c53; Ordo worktree on base 2f1df9ae)

A page this report cites (the rules file, a standard, a skill's text) is named with its section, never with a line number, since a page's lines move and a section's name does not. A finding in code keeps its `file:line`.

The report is written in the rules file's character set. A character outside it in a quoted line is written by its name in angle brackets, such as `<tab>` or `<em dash>`.

## Verification (rerun by the reviewer)

```
1. python3 hubs/main/docs/figures/gen_figures.py   (run in a copy of the clone, /private/tmp/claude-502/s/281110032535/scratchpad/refute1a/clone)
     wrote hubs/main/docs/figures/plan-loop.svg (19086 bytes)
   (18 "wrote" lines in all)
   exit 0
   diff -r <clone>/hubs/main/docs <copy>/hubs/main/docs: no difference, so plan-loop.svg and every other figure equal the clone's
2. git status --short   (clone's root)
    M hubs/main/docs/AGENT-APPROACH.md
    M hubs/main/docs/figures/gen_figures.py
    M hubs/main/docs/figures/plan-loop.svg
3. grep -rn 'academic-paper' hubs/main/docs: no output, exit 1
4. LC_ALL=C grep -n '[^ -~]' <the generator, plan-loop.svg, AGENT-APPROACH.md>: no output, exit 1
5. rsvg-convert -w 1800 -o <scratch>/new.png hubs/main/docs/figures/plan-loop.svg: image opened and every box read; the base's figure rendered and compared
6. the character-set check over agents/reviews/1a-report.md (Ordo worktree): no output, exit 0
7. AGENT-APPROACH.md and the rendered figure read for each sentence and label on who builds or repairs a step, or on a fix at landing: see the verdicts and Standards 1 and 2
8. each new sentence read against the standards: Standards 1 and 2

Commands the report quotes:
git diff --numstat 0bfbc3c53
3<tab>3<tab>hubs/main/docs/AGENT-APPROACH.md
9<tab>8<tab>hubs/main/docs/figures/gen_figures.py
42<tab>38<tab>hubs/main/docs/figures/plan-loop.svg
git diff --word-diff 0bfbc3c53 -- hubs/main/docs/AGENT-APPROACH.md: changes in lines 11, 86 and 134 only, as the report quotes them
wc -l: 202 AGENT-APPROACH.md, 1572 gen_figures.py, 112 plan-loop.svg
The first run on the unchanged tree, over base copies of the three files (git show 0bfbc3c53:<path>): generator exit 0, git status --short empty, and 'academic-paper' at AGENT-APPROACH.md:86, gen_figures.py:677 and plan-loop.svg:50
```

The image, box by box (units of the figure):

- ".agents/plan.yaml", "/plan <entry>", "the ledger" and "/ordo-help <entry>" are the same as the base. Their last line stands 8 above the lower border, as before.
- "/spec", both "/refute" and "/land" have the same text in higher boxes, with nothing cut.
- "build it" has five lines. The widest, "inline, paper or grant", ends about 14 before the right border.
- "close them" has six lines. The last stands 20 above the lower border, and the widest line ends about 18 before the right border.
- The row's arrows stand at the new middle of the boxes (y 222), inside the gaps, and touch no text.
- The dashed repair arrow and its label "one more round only under the exception" moved down with the boxes. They keep their distance to the row and are clear of "a refusal".
- The two stop arrows end on the upper borders of "a stop" and "a refusal".
- "a stop" has its four lines unchanged and empty space below them.
- "a refusal" has six lines. The last stands 16 above the lower border, and the widest line ends about 53 before the right border.
- The strip's first line ends about 117 before its right border. The strip ends 21 above the figure's lower edge.

## Verdicts

Items of the brief's "What to build", in its numbering:

- 1: holds. Line 86 names `paper`, `grant`, `agent` and `inline` as `plan-orchestration`, Steps 4, "Choice", does. The two added sentences agree with Steps 4, "`paper` and `grant`" ("No builder agent is dispatched.") and with `references/paper-and-grant-steps.md`, "The repair round" ("A round is one run of the skill in the step's worktree"). The word diff shows the rest of the paragraph unchanged.
- 2: holds. Lines 11 and 134 each give a builder agent, or the session's run of `paper` or `grant` for a step that writes such text, and the rest of each paragraph is unchanged. Standards 1 is about a third executor that the item's own wording leaves out.
- 3: holds. "build it" names the four executors, "close them" and "a refusal" carry the added facts, the strip names a builder agent or `paper` or `grant`, the box names are unchanged, and the rendered image shows no text cut or overlapping. Standards 1 and 2 are about the strip and about older words in "a refusal".
- 4: holds. `git status --short` names three files. The generator's run in the copy equals the clone for every figure, and only lines 11, 86 and 134 of the page changed.

Cases of the brief's "Cases":

- A step that writes a manuscript section: met. Line 86 and the box "build it" name `paper`, and line 86 says that the orchestrating session invokes it.
- A step that writes part of a grant application: met, `grant` in the same places.
- A step of analysis code: met. Line 86 says "`agent` for the rest unless the plan or I name `inline`", and the box names both.
- How a finding in manuscript text is repaired: met, line 86 and the box "close them".
- The strip and the sentences of lines 11 and 134: met. None says that a builder agent writes manuscript or application text.
- The box "a refusal": met. It says "the text of a paper or grant step is not fixed on main", which agrees with `land`, Steps 6, and `references/paper-and-grant-steps.md`, "The landing".
- The page and the figure read whole: met.
  - No sentence or label says that a builder agent builds or repairs every step, or that such text is fixed on main.
  - The builder agent of line 46 and of line 92 is cathedra's alone.
  - "landing or open items" in the second "/refute" box holds, since the glossary's entry "fix at landing" covers the run for the small fixes.
- `grep -rn 'academic-paper' hubs/main/docs`: met, no output.
- The generator exits 0 and `git status --short` names three files: met, by the run in the copy and the status of the clone.

## 1. Spec

none

## 2. Proof

none

## 3. Standards

1. `hubs/main/docs/AGENT-APPROACH.md`, "How I work with agents" (line 11) and "The skills are a program" (line 134), and `hubs/main/docs/figures/gen_figures.py:751`:
   - The quoted hunks:
     - "A builder agent builds each step in its own worktree, or the session runs `paper` or `grant` there when the step writes manuscript or grant-application content";
     - "with a builder agent at the build, or its own run of `paper` or `grant` when the step writes manuscript or grant-application content";
     - "a builder agent, or paper or grant, at build it and close them by executor:".
   - What is wrong: the three places now list who builds a step, and each list leaves out `inline`.
     - `plan-orchestration`, Steps 4, "`inline`", says that the orchestrating session "then builds the step itself in the worktree", under the unattended loop too.
     - The lists contradict line 86 of the same page and the box "build it" of the same figure, which both name `inline`. That breaks `docs/dev/change-standard.md`, "The rules", 19 (no two statements that contradict each other).
     - The base left `inline` out as well, and the wording follows items 2 and 3 of the brief. The change rewrote these three passages into lists of the executors and left the omission in.
   - Failure scenario: a reader of the strip, or of line 134, has a plan with `executor: inline`. The reader concludes that `/plan-orchestration` starts a builder agent for each code step, and looks for an agent and its report where the session itself builds and repairs.
   - Verdict: none changed, since items 2 and 3 do not ask these places to name `inline`.
2. `hubs/main/docs/figures/gen_figures.py:743`, the box "a refusal":
   - The quoted hunk: "at landing when small, booked otherwise;", "then /land again; the text of a paper or", "grant step is not fixed on main: a red line", "in it takes the step back out of main".
   - What is wrong: the kept words "booked otherwise; then /land again" are false for a red line of any executor.
     - `land`, Steps 6, says that a red line no fix inside the brief closes "takes the step back out of main", with the failure recorded in Step 0, and that `/spec` prepares the step again before the next `/land`.
     - The added clause states that outcome for the text of a `paper` or `grant` step only, so it now reads as the exception to a rule that does not exist.
     - The brief's "Conventions" say that a figure's label changes its description to fit the facts, and its item 3 keeps only "every label still true".
     - The brief's "What is on the tree" names this label as false for manuscript and application text only. The builder's report states the wider fact in its last part and leaves the label.
   - Failure scenario: a code step has a red line on main that is too large to fix at landing. The reader of the box books it and runs `/land` again, where the step has to come out of main and go through `/spec` first.
   - Verdict: none changed, since item 3 asks only for the added clause.

## 4. Behaviour

none

## Declined to judge

- Whether the owner accepts the wording of the page and the redrawn figure: the plan keeps that reading for the user at the closing.
- Whether two older texts should also speak of a run of `paper` or `grant` that waits for the user. They are the box "a stop" ("no brief written; the user types Ruled: ... and /spec runs again") and line 134's "A step leaves the row only at a stop, which is a premise wrong on the tree or a choice that is mine".
  - `references/paper-and-grant-steps.md`, "The answers", has such a run wait in the middle of the build, and the user's reply goes to the skill, with no new `/spec`.
  - The box hangs under `/spec` and is true for the stops of `/spec`. No item or case of the brief covers stops, so whether the figure should show this one is the owner's call.
- The label "one orchestrator, an agent per step," in `agent-three-modes.svg` and "each one agent dispatch" in the hub's `CLAUDE.md`: the brief's Decision 3 leaves both to the hub's owner.
- That the three files have no uncommitted change in the owner's checkout, and that its main equals the clone's base for them: that checkout was not to be read. The landing's own check, as Decision 1 of the brief gives it, settles it.
- How the figure looks in a browser with the first fonts of its font list: only `rsvg-convert`'s rendering was read.

Reviewer usage: ac490d128d1820435, claude-opus-5-6, 175622 tokens, 24 tool uses, 2.5 minutes.

## Repair round 1, refuted

```
Brief's "Verify before you report":
1. python3 -B hubs/main/docs/figures/gen_figures.py   (run in a copy of the clone, /private/tmp/claude-502/s/281110032535/scratchpad/r1a/run.jvSP/clone)
     wrote hubs/main/docs/figures/plan-loop.svg (19327 bytes)     (18 "wrote" lines in all)
   exit 0
   diff -r <clone>/hubs <copy>/hubs : no difference, exit 0
2. git status --short   (clone root)
    M hubs/main/docs/AGENT-APPROACH.md
    M hubs/main/docs/figures/gen_figures.py
    M hubs/main/docs/figures/plan-loop.svg
3. grep -rn 'academic-paper' hubs/main/docs : no output, exit 1
4. LC_ALL=C grep -n '[^ -~]' <generator> <plan-loop.svg> <AGENT-APPROACH.md> : no output, exit 1
5. rsvg-convert -w 1800 -o <scratch>/new.png hubs/main/docs/figures/plan-loop.svg : exit 0; image opened; the base figure rendered and compared
6. character-set check over agents/reviews/1a-report.md (Ordo worktree) : no output, exit 0
7. AGENT-APPROACH.md lines on who builds or repairs, and the rendered figure, read: see verdicts and findings
8. new sentences read against the standards: findings 2 to 4

Commands and figures the report quotes:
git diff --numstat 0bfbc3c53
3<tab>3<tab>hubs/main/docs/AGENT-APPROACH.md
11<tab>10<tab>hubs/main/docs/figures/gen_figures.py
43<tab>38<tab>hubs/main/docs/figures/plan-loop.svg
git diff --word-diff 0bfbc3c53 -- hubs/main/docs/AGENT-APPROACH.md : changes in lines 11, 86 and 134 only
wc -l : 202 AGENT-APPROACH.md, 1572 gen_figures.py, 113 plan-loop.svg
round-1 snapshot gen_figures.py: LW, LH = 900, 593; LEXIT_H = 140 (the report's "from 140 to 156" and "593 to 609" hold)
cmp of the report in the Ordo worktree and in the main ledger : 0
```

The image, box by box (figure units):

- ".agents/plan.yaml", "/plan <entry>", "the ledger", "/ordo-help <entry>": same as the base, nothing cut.
- "/spec", both "/refute", "/land": same text as the base in higher boxes, nothing cut.
- "build it": five lines. The widest ends about 14 from the right border.
- "close them": six lines. The widest ends about 18 from the right border, and the last line stands 20 above the lower border.
- Row arrows and the dashed repair arrow with its label touch no text.
- "a stop": four lines, about 64 free under the last one, level with "a refusal".
- "a refusal": seven lines. The widest ends about 52 from the right border, the last stands 16 above the lower border.
- The strip: both lines inside, the longer ends about 161 from the right border. The strip ends 21 above the figure's lower edge.
- No text is cut, overlaps, or sits tight against a border.

### Verdicts

Items of the brief's "What to build", for the whole diff since the base:

- 1: holds. Line 86 names `paper`, `grant`, `agent` and `inline`, says there is no builder agent and that a round is one run, as `plan-orchestration`, Steps 4, and `references/paper-and-grant-steps.md`, "The repair round", say. The rest of the paragraph is unchanged.
- 2: holds. Lines 11 and 134 give a builder agent, the session for `inline`, or a run of `paper` or `grant`. See finding 4 on line 11.
- 3: holds for what the item asks (four executors, the round as one run, the text not fixed on main, the strip, box names, no text cut). Findings 2 and 3 are about the box "a refusal".
- 4: holds. Three files change, the generator's run equals the clone for every figure, and only lines 11, 86 and 134 of the page changed.

Cases:

- A manuscript section step: met, line 86 and the box "build it".
- A grant application step: met, the same places.
- An analysis code step: met, line 86 and the box.
- A finding in manuscript text: met, line 86 and the box "close them".
- The strip and lines 11 and 134: met. None says a builder agent writes manuscript or application text.
- The box "a refusal": met. It says the text of a paper or grant step is never fixed on main.
- The page and the figure read whole: met, subject to the point on line 92 under "Declined to judge".
- `grep -rn 'academic-paper' hubs/main/docs`: met, no output.
- Generator exits 0 and three files changed: met.

Items of the round:

- Round 1, item 1 (`inline` in the three lists): closed. Line 11, the last sentence of line 134 and the strip (`gen_figures.py:751-753`) each name the session for an `inline` step, which agrees with Steps 4, "`inline`", and "Steps 5 and 8 read "the builder" as itself". The paper and grant wording stays true. The fix reaches nothing beyond the three passages.
- Round 1, item 2 (the box "a refusal"): not fully closed. "booked otherwise" is gone, the rule of `land`, Steps 6, is stated, the refused-finding clause and the box name stay, and the heights leave room. The sentence as built still disagrees with the skills' text (findings 2 and 3). The fix reaches nothing beyond the box, `LEXIT_H` and `LH`.

### Findings

**Spec**

none

**Proof**

1. `agents/reviews/1a-report.md`, "Open items of the state file" and the last part:
   - The quoted hunks: "## Open items of the state file" / "None."; "## Anything in the brief that was wrong or impossible" / "Nothing."
   - What is wrong: the state file at the step's Ordo base already holds an open item. `git show 2f1df9ae:.scratch/33-.../orchestrator-state.md` contains "Open item A" (1 match), and its text is "step 1a, waits for the user as kind 1 of the self-rule page", about `agent-three-modes.svg` and line 37 of the hub's `CLAUDE.md`. `docs/dev/change-standard.md`, "The rules", 7, asks for the open items verbatim. The brief's "Report" says "none", which is wrong on the tree, and the report repeats it and says nothing in the brief was wrong.
   - Failure scenario: a reader of the step's report concludes that nothing about step 1a waits for the user, while the two places that still say one agent builds each step are waiting for a ruling.

**Standards**

2. `hubs/main/docs/figures/gen_figures.py:743`, the box "a refusal":
   - The quoted hunk: "any other takes the step", "back out of main, and /spec prepares it", "again; then /land again".
   - What is wrong: two statements are false against the skills' text.
     - "/spec prepares it again" is not unconditional. `land`, Steps 6: "a second failure of its landing always goes to the user as an open item, and the step waits for the ruling". `spec`, "Steps / A step taken back out of main": such a step "is not prepared again before it". `land`, "Stops", "A red line for the user", also waits for a ruling.
     - "then /land again" does not follow `/spec`. `spec` writes a new brief and makes a new worktree, and the step is then built and refuted again. `land`, "Stops", "The step not ready", refuses a `/land` with no new report and review.
     - A smaller case of "any other": `land`, Steps 6, has a red line in an uncommitted ledger record that the session wrote fixed in place on disk, with no back-out, although it is not a fix inside the brief.
   - The words "then /land again" are older text. The round moved them behind the new `/spec` clause, so they now read as the step that follows `/spec`. The round brief asks for agreement with `land`, Steps 6.
   - Failure scenario: after a back-out the reader runs `/spec` and then `/land`, and is refused. After a second red line the reader expects `/spec` to prepare the step again, while it waits for the reader's own ruling.
   - Verdict: round item 2 not fully closed.

3. `hubs/main/docs/figures/gen_figures.py:743`, the same sentence:
   - The quoted hunk: "a red line that a fix inside the brief closes is fixed on main, never in the text of a paper or grant step; any other takes the step back out of main".
   - What is wrong: the sentence does not say what happens to a red line in the text of a `paper` step that a fix inside the brief would close. It is not fixed on main, and "any other" reads as any red line other than one "a fix inside the brief closes", which this one is. The round brief says "a red line in it always takes that way", and `references/paper-and-grant-steps.md`, "The landing", says "A check that fails on main because of the text takes the step back out of main". The text the round replaced said this outright ("a red line in it takes the step back out of main"). This is a reading of the sentence, so it is a judgment.
   - Failure scenario: a reader has a small compile error on main in manuscript text. The box says it is not fixed on main and does not clearly say that the step is backed out, so the reader may repair it by a run on main or wait.
   - Verdict: round item 2.

4. `hubs/main/docs/AGENT-APPROACH.md:11`:
   - The quoted hunk: "or the session builds it there itself, inline or by running `paper` or `grant`".
   - What is wrong: `inline` is an executor value and is in plain text here, while `paper` and `grant` beside it and `inline` on lines 86 and 134 are in code. `prose-standard.md`, "F. Emphasis and formatting": "Inline code for paths, identifiers, literals".
   - Failure scenario: a reader of the short version reads "inline" as an English word and not as the executor named `inline` further down.

**Behaviour**

none

### Declined to judge

- `AGENT-APPROACH.md` line 92, "unattended by `/plan-orchestration`, which is the same four commands with a builder agent at "build it"", and the label of `gen_figures.py` lines 32 and 33. The brief rules they stay because "Every step there is code". A code step can still be `inline` (`plan-orchestration`, Steps 4, "Choice"), so the sentence has the omission that round item 1 closed elsewhere unless no cathedra step is ever inline. cathedra's `plan.yaml` was not read; its `executor:` value and the owner's practice settle it.
- "one repair round per step" in the strip, older text, which a small text step (no round) does not get. No item or case of the brief covers it.
- The box "a refusal" counts a red line as a refusal, while `land`, "Stops", says refusals come before main is touched. The brief keeps the box's name.
- Line 134's length (one sentence of about 75 words): the brief's item 2 puts the fact inside the existing sentence, and the owner keeps the page's wording.
- The wording and the figure as the owner will accept them: kept for the owner's reading at the closing.
- Whether the owner's checkout matches the clone's base: it was not to be read.
- The figure in a browser with the first fonts of its font list: only the `rsvg-convert` rendering was read.

Reviewer usage: a6f299255eb5cc7c9, claude-sonnet-5-6, 156928 tokens, 25 tool uses, 2.0 minutes.

## Closed

First run:

1. Standards 1 (`inline` missing from three lists): closed in round 1, in lines 11 and 134 of the page and in the strip of the figure.
2. Standards 2 (the box "a refusal" on a red line not fixed at landing): closed in round 1 for "booked otherwise", and at landing for what findings 2 and 3 of the run over round 1 say.

Run over round 1:

1. Proof 1 (the report says that no open item stands): fixed at landing. The report now gives open item A, and says that the brief's "none" was wrong.
2. Standards 2 (`/spec` prepares the step again without a condition, and "then /land again"): fixed at landing. The box now says that `/spec` prepares the step again once and that the user rules on a second time, and "then /land again" is gone. A red line in a ledger record of another step is left out of the box, since it is no red line of the step.
3. Standards 3 (what becomes of a red line in the text of a `paper` or a `grant` step): fixed at landing. The box now names it beside every other red line that takes the step back out of main.
4. Standards 4 (`inline` in plain text on line 11): fixed at landing.
