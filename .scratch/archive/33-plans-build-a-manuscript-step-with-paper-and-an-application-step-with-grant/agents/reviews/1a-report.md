Everything in the brief and in round 1 is done.

## Open items of the state file

- Open item A (2026-12-24, step 1a, waits for the user as kind 1 of the self-rule page, since it is about another repository). Two more places in the research hub say that one agent builds each step. A step that writes a manuscript or an application is now built by a run of `/paper` or `/grant`, which starts several agents, so both are short of the truth for such a step. The ruling "The research hub" covers the approach page and the plan figure, and neither of these two.
  - The places: `hubs/main/docs/figures/agent-three-modes.svg`, whose box "Instrumented craft (mine)" reads "one orchestrator, an agent per step,", drawn by `gen_figures.py` line 121; and line 37 of the hub's `CLAUDE.md`, "the packages in execution order, each one agent dispatch".
  - A. Change both in one commit in the hub: the label to "one orchestrator, a step at a time," and the words of `CLAUDE.md` to "each one agent dispatch or one run of `/paper` or `/grant`". For: every page of the hub then agrees with how the plans work. Against: it changes a figure and an instruction file of yours that you did not name.
  - B. Leave both. For: they are summaries, and the approach page beside them says it in full. Against: a session that reads only `CLAUDE.md` learns that an agent is dispatched for every step.
  - Recommendation: A, since the hub's `CLAUDE.md` is read by every session there. B is the lazy option.
  - It holds no step. The plan goes on, and the answer is asked at the closing.

## The cases' first run, on the unchanged clone at 0bfbc3c53

| Case | How it was run | Result |
|---|---|---|
| Who builds a step that writes a manuscript section | Read line 86 and the box "build it" | Not met: both name `academic-paper`, and the paragraph does not say who invokes the skill |
| Who builds a step that writes part of a grant application | Read the same places | Not met: `grant` is in neither |
| Who builds a step of analysis code | Read the same places | Met: `agent`, or `inline` when named |
| How a finding in manuscript text is repaired | Read the paragraph and the box "close them" | Not met: neither speaks of a run of the skill |
| The strip, and lines 11 and 134 | Read the three | Not met: each names a builder agent for every step |
| The box "a refusal" | Read | Not met: "fixed at landing when small" with no exception for the text |
| The page and the figure read whole | Read both whole | Not met: lines 11, 86 and 134, the strip and the box "a refusal" |
| `grep -rn 'academic-paper' hubs/main/docs` | Run | Not met: 3 hits, `AGENT-APPROACH.md:86`, `figures/plan-loop.svg:50` and `figures/gen_figures.py:677` |
| The generator | Run | Exit 0, and `git status --short` prints nothing, as expected on the unchanged clone |

No case shows a rule of the brief to be wrong.

## Items and checks

| Item | State | Proof |
|---|---|---|
| 1. The paragraph on the executor | DONE | `git diff --word-diff` on line 86, quoted under "Reader-visible changes" |
| 2. The two sentences on who builds | DONE | The same diff on lines 11 and 134 |
| 3. The figure | DONE | The generator's run and the rendered image, below |
| 4. Nothing else | DONE | `git status --short`, below; `git diff --numstat` gives 3 changed lines in `AGENT-APPROACH.md`, lines 11, 86 and 134 |

1. `python3 hubs/main/docs/figures/gen_figures.py`: exit 0. The line for the figure: `wrote hubs/main/docs/figures/plan-loop.svg (19327 bytes)`.
2. `git status --short`:

   ```
    M hubs/main/docs/AGENT-APPROACH.md
    M hubs/main/docs/figures/gen_figures.py
    M hubs/main/docs/figures/plan-loop.svg
   ```

3. `grep -rn 'academic-paper' hubs/main/docs`: no output, exit 1.
4. `LC_ALL=C grep -n '[^ -~]'` over the three files: no output, exit 1.
5. `rsvg-convert -w 1800` exits 0, and the image was opened and read whole:
   - ".agents/plan.yaml", "/plan <entry>", "the ledger" and "/ordo-help <entry>": as before the change, 8 units free under the last line.
   - "/spec", "/refute" (both) and "/land": the same text as before, in boxes 16 units higher.
   - "build it": five lines, all inside the padding. The widest, "inline, paper or grant", leaves about 14 units to the right border.
   - "close them": six lines, 20 units free under the last one, which is what the five-line boxes had before the change. The widest line, "repair_rounds; each", leaves about 18 units to the right border.
   - The arrows of the row stand at the boxes' middle and touch no text. The dashed repair arrow and its label "one more round only under the exception" stand clear between the row and the boxes below.
   - "a stop": the same four lines, in a box as high as "a refusal", so more space stands free under them.
   - "a refusal": seven lines, 16 units free under the last one, as before the change. The widest line leaves about 52 units to the right border.
   - "/plan-orchestration <entry>": two lines inside the strip. The longer one ends about 161 units before the right border.
   - No text is cut, overlaps or leaves its box, and the strip ends 21 units above the panel's lower edge, as before.
6. The character-set check over this report: no output, exit 0.
7. The page and the rendered figure were read whole. The sentences and labels on who builds or repairs a step, or on a fix at landing:

   | Place | Says | Holds for a `paper` and a `grant` step |
   |---|---|---|
   | Line 11 | A builder agent, or the session itself, inline or by running `paper` or `grant` | Yes |
   | Line 46, "Agents do the building and the first review in every repository" | Agents, no builder agent named | Yes: the role agents of the two skills write the text |
   | Line 46, "a builder agent under an orchestrating session" | cathedra alone | Not concerned |
   | Line 86 | The four executors, no builder agent, the session invokes, a round is one run | Yes |
   | Line 86, "A builder never waits on the cluster" | A builder's code and jobs | Not concerned, since such a step has no builder |
   | Line 90 | Manuscript content goes through `paper` or `grant`, applied as patches | Yes |
   | Line 92 | "one repair round closes what it found", "a builder agent at "build it"" | cathedra alone, not concerned |
   | Line 134, "The step is built in its worktree", "A repair round closes its findings" | No builder named | Yes |
   | Line 134, last sentence | A builder agent, the session for an `inline` step, or the session's run of `paper` or `grant` | Yes |
   | Box "build it" | The four executors | Yes |
   | Box "close them" | A round is one run of the skill for paper or grant | Yes |
   | Second box "/refute", "its findings go to landing or open items" | The findings of the last review | Yes: a small one is closed by a run before `/land` and counted as a fix at landing |
   | Box "a refusal" | A red line that a fix inside the brief closes is fixed on main, never in the text of such a step; any other takes the step back out | Yes |
   | The strip | A builder agent, the session itself, or paper or grant, by executor: | Yes |

8. Each new sentence was read against the prose standard and the hub's "Writing docs": ASCII, no dash as punctuation, one name for each thing ("content" for what such a step writes, as on lines 86 and 90), and one line per paragraph. Lines 11 and 134 hold sentences over 20 words, since the brief asks for the fact inside the existing sentence.

## Sources of the new facts

| Fact | Section of the skills' text |
|---|---|
| `paper` for manuscript content, `grant` for grant-application content, else `agent` or `inline` | `plan-orchestration`, Steps 4, "Choice": "`paper` for manuscript content, which makes the step a manuscript step, and `grant` for grant-application content" |
| No builder agent, and the session invokes the skill in the worktree | `plan-orchestration`, Steps 4, "`paper` and `grant`": "No builder agent is dispatched." and "invokes the skill through the runner [...] the step's worktree being the folder the session runs in" |
| The session builds and repairs an `inline` step itself, under the unattended loop too | `plan-orchestration`, Steps 4, "`inline`": "It then builds the step itself in the worktree under the brief and the rules file." and "Steps 5 and 8 read "the builder" as itself." |
| A repair round is one run of the skill | `references/paper-and-grant-steps.md`, "The repair round": "A round is one run of the skill in the step's worktree"; `plan-orchestration`, Steps 8 |
| The text is not fixed on main | `land`, Steps 6: "The text of a manuscript or an application step is never fixed on main"; `references/paper-and-grant-steps.md`, "The landing" |
| A red line in the text takes the step back out of main | `references/paper-and-grant-steps.md`, "The landing": "A check that fails on main because of the text takes the step back out of main" |
| A red line that a fix inside the brief closes is fixed on main | `land`, Steps 6: "A red line that a fix inside the brief closes is fixed on main." |
| Any other red line takes the step back out of main, and `/spec` prepares it again | `land`, Steps 6: "Any other red line ends the landing there", "It takes the step back out of main" and "`/spec` then saves the step's work as a patch and prepares it again from main's head" |

## Glossary terms the diff uses

Read against their entries in `docs/glossary.md`, each used in its sense there: executor; builder; repair round; run, of `paper` or `grant`; red line; worktree; step; session, the. "Orchestrating session" is the page's own name for the entry orchestrator.

## Files

| File | Added | Removed | Lines now |
|---|---|---|---|
| `hubs/main/docs/AGENT-APPROACH.md` | 3 | 3 | 202 |
| `hubs/main/docs/figures/gen_figures.py` | 11 | 10 | 1572 |
| `hubs/main/docs/figures/plan-loop.svg` | 43 | 38 | 113 |

## Judgment calls

- The box "close them" needs six lines, so the row's boxes are 144 high in place of 128. "a stop" and "a refusal" are 156 high in place of 108, both so that the pair stays level. The figure is 609 high in place of 545, the sum of the two.
- The height of that pair has a name, `LEXIT_H`, with a comment, since the two boxes and the strip's place use it. It serves item 3.
- The words "one repair round per step," of the strip stand at the start of its second line, so that the first line keeps clear of the right border.

## Reader-visible changes

- Line 11. Before: "A builder agent builds each step in its own worktree and a fresh reviewer refutes the result." After: "A builder agent builds each step in its own worktree, or the session builds it there itself, inline or by running `paper` or `grant` for manuscript or grant-application content, and a fresh reviewer refutes the result."
- Line 86. Before: "The executor of a step is set per step: `academic-paper` for a step whose deliverable is manuscript content, and `agent` for the rest unless the plan or I name `inline`." After: "The executor of a step is set per step: `paper` for a step whose deliverable is manuscript content, `grant` for one whose deliverable is grant-application content, and `agent` for the rest unless the plan or I name `inline`. A `paper` or a `grant` step has no builder agent. The orchestrating session invokes the skill itself in the step's worktree, and each repair round is one run of the skill."
- Line 134. Before: "`/plan-orchestration` runs the same row unattended for every step, with a builder agent at the build and one repair round per step, and a stop still comes to me." After: "`/plan-orchestration` runs the same row unattended for every step, with a builder agent at the build, the session itself for an `inline` step, or the session's run of `paper` or `grant` for a step that writes manuscript or grant-application content, and one repair round per step, and a stop still comes to me."
- Box "build it". Before: "executor: agent, inline / or academic-paper". After: "executor: agent, / inline, paper or grant".
- Box "close them". Before: "the report; at most / repair_rounds". After: "the report; at most / repair_rounds; each / one run of the skill / for paper or grant".
- Box "a refusal". Before: "a finding neither closed nor booked, or / a red line on main: /land names it; fixed / at landing when small, booked otherwise; / then /land again". After: "a finding neither closed nor booked, or / a red line on main: /land names it; a red / line that a fix inside the brief closes is / fixed on main, never in the text of a paper / or grant step; any other takes the step / back out of main, and /spec prepares it / again; then /land again".
- The strip. Before: "the same row, unattended, for every step: a builder agent at build it and close them by executor:, one repair round per step, / a stop goes to the user; the landing report of every step is in agents/reviews/, committed with it". After: "the same row, unattended, for every step: a builder agent, the session itself, or paper or grant, at build it and close them by executor:, / one repair round per step, a stop goes to the user; the landing report of every step is in agents/reviews/, committed with it".
- The heights named under "Judgment calls".

## Round 1

"Before" is the text the review read.

| Item | State | The skill's text it rests on |
|---|---|---|
| 1. `inline` in the three lists of who builds a step | DONE | `plan-orchestration`, Steps 4, "`inline`" |
| 2. The box "a refusal" on a red line that is not fixed at landing | DONE | `land`, Steps 6, with `references/paper-and-grant-steps.md`, "The landing", for the text of a `paper` or a `grant` step |

- Item 1, line 11. Before: "A builder agent builds each step in its own worktree, or the session runs `paper` or `grant` there when the step writes manuscript or grant-application content, and a fresh reviewer refutes the result." After: "A builder agent builds each step in its own worktree, or the session builds it there itself, inline or by running `paper` or `grant` for manuscript or grant-application content, and a fresh reviewer refutes the result."
- Item 1, line 134. Before: "with a builder agent at the build, or its own run of `paper` or `grant` when the step writes manuscript or grant-application content, and one repair round per step, and a stop still comes to me." After: "with a builder agent at the build, the session itself for an `inline` step, or the session's run of `paper` or `grant` for a step that writes manuscript or grant-application content, and one repair round per step, and a stop still comes to me."
- Item 1, the strip. Before: "the same row, unattended, for every step: a builder agent, or paper or grant, at build it and close them by executor:, one repair round per step, / a stop goes to the user; the landing report of every step is in agents/reviews/, committed with it". After: "the same row, unattended, for every step: a builder agent, the session itself, or paper or grant, at build it and close them by executor:, / one repair round per step, a stop goes to the user; the landing report of every step is in agents/reviews/, committed with it".
- Item 2, the box. Before: "a finding neither closed nor booked, or / a red line on main: /land names it; fixed / at landing when small, booked otherwise; / then /land again; the text of a paper or / grant step is not fixed on main: a red line / in it takes the step back out of main". After: "a finding neither closed nor booked, or / a red line on main: /land names it; a red / line that a fix inside the brief closes is / fixed on main, never in the text of a paper / or grant step; any other takes the step / back out of main, and /spec prepares it / again; then /land again".
- Item 2, the heights. "a stop" and "a refusal" go from 140 to 156 and the figure from 593 to 609.

## Anything in the brief that was wrong or impossible

The brief's "Report" said that the state file holds no open item. It holds open item A, given above.
