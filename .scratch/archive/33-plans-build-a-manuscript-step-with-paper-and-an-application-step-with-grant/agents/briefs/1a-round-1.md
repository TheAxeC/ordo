# Round 1 of step 1a: two findings of the review

The brief `1a.md` stands, and so do its paths, its conventions and its checks. The report of the review is `agents/reviews/1a-refuter.md` in the main ledger. Its two findings, under Standards, are both accepted. Line numbers are those of the clone as it stands.

1. **`inline` is missing from three lists of who builds a step.** `hubs/main/docs/AGENT-APPROACH.md` line 11 and the last sentence of line 134, and the strip at the bottom of the plan figure (`gen_figures.py` line 751).
   - Each of the three says who builds a step as line 86 and the box "build it" have it: a builder agent, the session itself for an `inline` step, or the session's run of `paper` or `grant` for a step that writes such text.
   - `skills/orchestration/plan-orchestration/SKILL.md`, Steps 4, "`inline`", is the text they must agree with: the orchestrating session builds and repairs such a step itself, under the unattended loop too.
   - Line 11 is the page's short version, so it stays short. The words "inline" or "the session itself" are enough there.
2. **The box "a refusal" says a wrong thing of a red line that is not fixed at landing** (`gen_figures.py` lines 742 and 743). It reads "booked otherwise; then /land again".
   - `skills/orchestration/land/SKILL.md`, Steps 6, is the text it must agree with: a red line that a fix inside the brief closes is fixed on main; any other takes the step back out of main, for every executor, and `/spec` prepares the step again. The text of a `paper` or a `grant` step is never fixed on main, so a red line in it always takes that way.
   - The box says so in one rule, with the text of a `paper` or a `grant` step as the case that is never fixed on main.
   - What it says of a finding neither closed nor booked, which `/land` refuses, stays true and stays in the box.
   - The name of the box stays. The boxes "a stop" and "a refusal" and everything below them take the height the lines need, with the free space under the last line that the other boxes have.

Run every check of the brief's "Verify before you report" again. Rewrite `1a-report.md` so that it states the end state of the whole step, with a section "Round 1" that gives each of the two items as done or not done, its before and after, and the skill's text it rests on.
