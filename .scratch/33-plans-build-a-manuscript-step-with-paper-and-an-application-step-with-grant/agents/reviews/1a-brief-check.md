# Step 1a brief check (on main at c364b2d6)

The report of the fresh agent of the `spec` skill's "Steps / The brief check", on `agents/briefs/1a.md`. The clone was read at `0bfbc3c53`. Paths that start with `hubs/`, and `CLAUDE.md` where it is called the hub's, are in the clone. The generator was run only on a copy of the clone in the scratch folder. `git status --short` in the clone printed nothing before and after.

## 1. Names

- `academic-paper`: `grep -rn 'academic-paper' hubs/main README.md CLAUDE.md` in the clone prints three hits, `hubs/main/docs/AGENT-APPROACH.md:86`, `hubs/main/docs/figures/gen_figures.py:677` and `hubs/main/docs/figures/plan-loop.svg:50`. All three are inside the paths. In Ordo, the same grep without `.git`, `.agents` and `.scratch` hits `README.md:56`, `docs/roadmap.md` and records under `docs/`. The hits I read name the source skill or the roadmap's own history, and this step makes none of them false.
- `AGENT-APPROACH`, `plan-loop.svg`, `STEP_BOXES`, `plan_loop_svg`: `grep -rn 'plan-loop\|AGENT-APPROACH' docs README.md skills` in Ordo hits only Ordo's own figure of that name and its pages. The change makes none of them false.
- Who builds a step, or how its findings are repaired, in other words: `grep -rniE 'builder|executor|repair|build it|close them'` and `grep -rnE 'an agent per step|agents build|Agents do|builds each step|per step'` over `hubs/main`, `README.md` and `CLAUDE.md` of the clone. Hits outside the paths:
  - `AGENT-APPROACH.md:11`: "A builder agent builds each step in its own worktree and a fresh reviewer refutes the result." False for a `paper` or a `grant` step (finding 1).
  - `gen_figures.py:121` and `agent-three-modes.svg:19`: "one orchestrator, an agent per step,". False for such a step, which has no builder agent and is built by several role agents of the skill (finding 2).
  - the hub's `CLAUDE.md:37`: "`plan.md` (the packages in execution order, each one agent dispatch, ...". False for such a step (finding 3).
  - `AGENT-APPROACH.md:92`: "unattended by `/plan-orchestration`, which is the same four commands with a builder agent at "build it"", with `gen_figures.py:32-33` and `agent-verdict-axis.svg:22-23`, "or unattended; a builder agent at build it". These describe cathedra, whose verifier is a compiler, so they stay true of its code steps. The brief does not mention them (finding 6).
  - `AGENT-APPROACH.md:46`, "Agents do the building and the first review in every repository", and `gen_figures.py:112`, "agents build in every repo; the gate behind them differs": not made false, since the agents of `paper` or `grant` write the text.
  - `gen_figures.py:39`, "with executor per step": still true.
  - `AGENT-APPROACH.md:90` and the hub's `CLAUDE.md:12`: right as they stand.
  - `gen_figures.py:1208`, `plan-pipeline.svg` and the alt text at `AGENT-APPROACH.md:136`: they name the commands and no builder, and stay true.
- Inside `plan_loop_svg`, a label the brief does not name: the box "a refusal", `gen_figures.py:742`, reads "a red line on main: /land names it; fixed / at landing when small, booked otherwise;". False for the text of a `paper` or a `grant` step (finding 4).

Findings:

1. `AGENT-APPROACH.md:11`, the page's own short version, says that a builder agent builds each step. "What to build" 4 forbids changing any line but 86 and 134, so the page would contradict itself after the step. The change standard, "The rules" 14 and 19, makes such a sentence a defect of the change. Change to the brief: add an item under "What to build" that brings the second sentence of line 11 to the same fact, add `AGENT-APPROACH.md` lines 11-11 to "Paths this step writes", add the place to "What is on the tree", and widen item 4 to allow it. The step line's "the executor text of AGENT-APPROACH.md" covers it.
2. `gen_figures.py:121` and `agent-three-modes.svg:19` say "an agent per step". Correcting them changes a second figure, which the step line forbids ("with no other figure changed"). Change to the brief: name the place under "What is on the tree", and under "Decisions taken in this brief" either leave the label with the reason that it is a summary of the mode, or have the step line changed by a ruling before the build. As the brief stands, the place is silently left.
3. The hub's `CLAUDE.md:37` says of the packages of a plan "each one agent dispatch". The ruling "The research hub" covers the approach page and the plan figure only. Change to the brief: name the line under "Decisions taken in this brief" as outside the ruling, and have the session raise it to the user, so that it is not lost.
4. The box "a refusal" says that a small red line on main is fixed at landing. The `land` skill, Steps 6, says "The text of a manuscript or an application step is never fixed on main, whatever a bullet below says", and `paper-and-grant-steps.md`, "The landing", says "A check that fails on main because of the text takes the step back out of main". The step line asks for the figure "brought to the text step 1 landed". Change to the brief: add a bullet to "What to build" 3 that the box "a refusal" also says that the text of a `paper` or a `grant` step is not fixed on main and that such a red line takes the step back out. Add the `land` skill's Steps 6 and the page's sections "The small fix" and "The landing" to the skills' text to read, and add a case for a reader of that box.

## 2. The step line

- "the executor text of `AGENT-APPROACH.md`": "What to build" 1 and 2, but for line 11 (finding 1).
- "`plan_loop_svg` or the function that draws it in `gen_figures.py`": "What to build" 3.
- "`plan-loop.svg`": "What to build" 3, "the generator writes `plan-loop.svg` from them".
- "brought to the text step 1 landed": "What to build" 1 to 3 and the sentence after item 4, but for the box "a refusal" (finding 4).
- "with no other figure changed": "What to build" 4.
- "a commit of its own in that repository": no requirement. "Decisions taken in this brief" 1 says only that "the landing brings the three files over in one commit".
- the check, the grep: Cases, the sixth, and "Verify before you report" 3.
- the check, "the user reads the redrawn figure and accepts it": no requirement on the builder. The ruling "The user's readings" puts it at the closing.

Findings:

5. The commit in the hub has no requirement and no stated route. The step's change lies in a clone and not in the step's Ordo worktree, which holds only the report. The `land` skill's script commits and cherry-picks the Ordo worktree, so it will not carry the three files to the hub. The hub's `CLAUDE.md`, the "Git" bullet, allows a plan's commit without a word each only when "the plan's `plan.md` Rulings record the permission", and the ruling "The research hub" records none in words. Change to the brief: extend decision 1 with who makes the hub's commit, from what and how, that it names its three paths, that it is done by the session at landing and not by the builder, and which ruling permits it.

## 3. Premises

- Ordo main at c364b2d6 and the clone at 0bfbc3c53: `git rev-parse --short HEAD` in each printed `c364b2d6` and `0bfbc3c53`. The clone is sparse (`git sparse-checkout list`: `/CLAUDE.md`, `/README.md`, `/hubs/main/`). Matches.
- `academic-paper` in three places: the grep printed the three, at lines 86, 677 and 50. The first sentence of line 86 matches word for word (`grep -nF`). Matches.
- "Two more places say who builds a step under the unattended loop": does not match (finding 6). The sentence quoted from line 134 matches word for word (`grep -nF`).
- The strip: the quoted text spans lines 750 and 751 of `gen_figures.py`, and the brief gives 750 alone. The words match.
- The box "close them": its text matches line 679. A box is 128 high (`LBOX_H`, line 687), the first line stands at `y + 44` and each takes 16 (line 706). "has room for two more lines" does not hold in the drawing (finding 7).
- The box width: `(900 - 50 - 70) / 6` is 130, the text starts at `x + 10`, and "executor: agent, inline" nearly fills it in the rendered image. Matches.
- `AGENT-APPROACH.md` line 90: matches and is right.
- The generator: on the copy, `python3 hubs/main/docs/figures/gen_figures.py` printed 18 "wrote" lines and exited 0. `git status --short` then printed nothing, and `diff -r` of `hubs/main/docs` against the clone printed nothing. Matches.
- ASCII: `LC_ALL=C grep -n '[^ -~]'` over the three files printed nothing. Matches.
- "The hub's owner keeps the wording of this page: ...": no command and no source. `grep -rniE "keeps the name|owner keeps|wording"` over the clone's `CLAUDE.md`, `README.md` and `hubs/main/docs/*.md` finds no such rule (finding 8).
- The skills' text: `plan-orchestration`, Steps 4 "Choice" and Steps 8, and the sections "The step line and the call", "A run" and "The repair round" exist and say what the brief needs.
- ADR 0068: the title and both quotes match the record.

Findings:

6. "Two more places say who builds a step under the unattended loop, and both name a builder agent for every step" is a wrong count. `AGENT-APPROACH.md:92` and `gen_figures.py:32-33` (drawn in `agent-verdict-axis.svg:22-23`) also say it, for cathedra. Change to the brief: list them, with the reason they stay (cathedra's steps are code), or bring line 92 into the step.
7. The box "close them" has room for one more line, not two. I rendered it on the copy with "repair_rounds;", "paper or grant:" and "one run per round". The sixth line's baseline falls at 274 in a box that ends at 278, and its descenders all but touch the lower border, while every five-line box keeps 20 units free. The premise invites the crowding that "What to build" 3 forbids ("No text is cut, overlaps another text or a line, or leaves its box"). Change to the brief: say that the box has room for one more line at the present height. Say also that a further line needs either shorter wording of the lines there or a higher `LBOX_H`, which moves the row, the stop boxes and the strip with it, so `LH` too.
8. The premise on the owner's wording names no source. Change to the brief: name the ruling or the page it comes from, or move it to "Conventions" or "Decisions taken in this brief" as a constraint of this brief.

## 4. Cases and checks

- 1, who builds a manuscript section: consistent.
- 2, who builds part of an application: consistent.
- 3, who builds analysis code: consistent.
- 4, how a finding in manuscript text is repaired: consistent with `paper-and-grant-steps.md`, "The repair round".
- 5, the strip and the last sentence of line 134: consistent.
- 6, the grep: consistent, a fact a command computes.
- 7, the generator and the three files: consistent. On the unchanged clone it prints no file, which the brief's own premise says.
- No case asks for a place the step does not change.
- "What to build" 1, "a repair is a further run of the skill": inconsistent with `docs/glossary.md` (finding 9).
- "Paths this step writes", `gen_figures.py` lines 675-760: `plan_loop_svg` ends at line 754, and lines 757 to 760 belong to the next figure (finding 10).

Findings:

9. `docs/glossary.md`, the entry "further run", defines the term as the one run for an item the first run left unbuilt, before `/refute`, which "spends no round". A repair round is another kind of run. A builder who follows "a repair is a further run of the skill" writes a sentence on the hub's page that uses the term in the wrong sense, against the skills' text the brief says it must agree with. Change to the brief: "and that each repair round is one run of the skill", the words of ADR 0068.
10. The path range covers a comment and a constant of another figure, `LINK_W`, which "What to build" 4 says is not changed. Change to the brief: lines 675-754, widened only if finding 2 is closed by changing line 121.

## 5. The question

- Cases 1 and 2: yes, each could pass without the goal being reached. They look only at line 86 and the box "build it", and a reader who meets line 11 first learns that a builder agent builds each step (finding 11).
- Case 3: no, the paragraph and the box give the executor of a code step.
- Case 4: no for the repair round. It does not reach the landing (finding 4).
- Case 5: no for its two places.
- Case 6: yes when alone, since a page that names no executor passes it. Cases 1 to 5 cover that.
- Case 7: yes when alone, since it shows only which files changed. The viewing of the figure and cases 1 to 5 cover the rest.
- The check on the step's line: the grep alone could pass with line 11 and the box "a refusal" wrong. The user's reading covers the figure only, not the page (finding 11).
- "What to build" 1, 2 and 3: no for the places they name, since each is read against the skills' text and `/refute` reads the diff.
- "What to build" 4: yes. It holds while line 11 stays false, and it is the item that keeps it so (finding 1).

Findings:

11. No case asks what the whole page and the whole figure say of a `paper` or a `grant` step. Change to the brief: add a case, "A reader reads `AGENT-APPROACH.md` and `plan-loop.svg` whole, and finds no sentence or label that says a builder agent builds or repairs every step, or that the text of a `paper` or a `grant` step is fixed on main". Add its reading to "Verify before you report", with the report listing each sentence on who builds or repairs a step and whether it holds.

## 6. Implied inputs

- The step changes labels in a drawing script and adds no input, no path and no command. The labels are literals, and `text` escapes `&`, `<` and `>` (`gen_figures.py:61-69`). No implied input is missing.

Findings: none.

## 7. ADRs

- 0068: touches the step. It is under "A step whose deliverable is manuscript content has the executor `paper`, and a step whose deliverable is grant-application content has the executor `grant`. The orchestrating session invokes the skill in the step's worktree." and "A repair round is one run". The brief names it and quotes both. Its sentence "The text is changed only through the skill." also bears on the box "a refusal" (finding 4), and the brief does not quote it.
- 0012, "Every commit a skill makes on main names its paths in the commit command": bears on the landing's commit, not on what the builder writes. Finding 5 asks for it in the route of the hub's commit.
- 0060, one drawing engine: "one engine draws Ordo's figures and every documented repository's diagrams". The hub's generator is its own script, not one `handbook` wrote, and the step changes only its labels. It does not touch the step.
- 0053 and 0056, on the builder of `research`: they concern `researcher`'s builder, not a plan step's. They do not touch the step.
- The other records, 0001 to 0067 (there is no 0015): I read the status and the opening part of the decision of each, not every record to its end, and searched every decision for `plan-orchestration`, `worktree`, `/land`, `figure`, `executor` and `commit`. None of the others touches the step.

Findings: none beyond findings 4 and 5.

## 8. Dictated text

- The brief dictates no text. "What to build" 1 to 3 say what a sentence or a label must say and leave the words to the builder. The quoted lines under "What is on the tree" are the present text, and `agent`, `inline`, `paper` and `grant` are names.

Findings: none.

## Declined to judge

- Whether the owner's checkout of the hub has uncommitted changes in the three files, or whether its main has moved past `0bfbc3c53`: the task forbids reading that checkout. Either would change the landing of decision 1, so the session needs to check it before the hub's commit.
- Whether the label "an agent per step" (finding 2) and the hub's `CLAUDE.md:37` (finding 3) are to change: the first needs a change of the step line, and the second lies outside the ruling.
- Whether the redrawn figure is good enough: it is the user's reading at the closing.

Agent usage: a10a5858b86759ed3, claude-opus-5-6, 232076 tokens, 41 tool uses, 2.9 minutes.

## Closed

1. Item 2 of "What to build" now covers line 11 with line 134, line 11 is among the paths and under "What is on the tree", and item 4 allows it.
2. The label "an agent per step" stays, since the step's line lets no other figure change. The brief names the place and the reason under "Decisions taken in this brief", and the state file's open item A puts it to the user.
3. The line of the hub's `CLAUDE.md` lies outside the ruling. The brief names it under "Decisions taken in this brief", and open item A puts it to the user with the label of finding 2.
4. Item 3 now asks that the box "a refusal" says how a red line in the text of a `paper` or a `grant` step ends. The premise, the text to read, the sentence of ADR 0068 and a case are added.
5. Decision 1 now says who makes the hub's commit, from what, when and under which ruling.
6. The places on cathedra are listed under "What is on the tree", with the reason they stay.
7. The premise on the box "close them" now says one more line, and what a further line needs.
8. The owner's rule is now a constraint under "Conventions", given with its source.
9. Item 1 now says that each repair round is one run of the skill.
10. The range of `gen_figures.py` is now lines 675-754.
11. The case on the page and the figure read whole is added, with its reading under "Verify before you report" and its place in the report.
