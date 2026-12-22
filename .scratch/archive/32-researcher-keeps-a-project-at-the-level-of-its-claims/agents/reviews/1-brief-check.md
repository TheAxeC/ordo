# Step 1 brief check (on main at b2b1f35c)

Paths are relative to `/Users/axelfaes/workspace/ordo`. "R" with a number is a requirement of the brief's "What to build". `R/` stands for `skills/academic/researcher/`. No file in the repository was changed.

The findings that would cost a run the most:
- **6.1**: the setting decides nothing at a false claim or a failed early test.
- **6.2**: a pivot, or a Frame with its early check open, cannot be resumed from the README.
- **6.3**: a false supporting claim has no way out.
- **6.4**: the target names its confirming evidence before the dataset is chosen.
- **6.5**: a claim with no baseline or no dataset cannot pass the stages.
- **6.6**: an adopted or older project fails the new completion criteria.
- **6.8**: the user's "more campaigns" at the gap stop leads nowhere.
- **6.9**: a gap campaign can need the test data opened again.
- **7.1**: ADR 0054 still requires what counts as good enough.

## 1. Names

The command for each name was `grep -rnoiE ".{0,60}(<name>).{0,60}" skills agents utils docs README.md --include='*.md' --include='*.py' --include='*.yaml' --include='*.sh'`, with the files under "Paths this step writes", the roadmap and ADRs 0053 to 0057, 0065 and 0066 filtered out. Those ADRs were read whole.

- "good enough", "what was set", "count of methods": run unfiltered as the brief gives it. Outside the paths it hits `docs/roadmap.md:27` (states this change), `docs/adr/0053...:3` and `:15` (status already covers it), and `docs/adr/0054...:13`, which the change makes false (finding 7.1).
- "beats the baseline", "A result short of", "methods reached", "research question cause", "automatic setting", "manual setting": no hit outside the paths.
- "reopening": hits only in `codebase-design` and `grill`, about ADRs. Not made false.
- "level judge", "early test", "early check", "venue level", "final comparison", "below its target": one hit, `docs/adr/0036...:44`, "a recency share below its target". Not made false.
- "Experiments stage", "Constraints and limits", "## Papers", "Research questions and claims": no hit outside the paths.
- "pivot": `R/agents/pipeline_orchestrator_agent.md:231` and `skills/academic/paper/references/failure_paths.md:248` ("pivot journal, not paper") use the plain word. Not made false.
- `research` mode: hits in `handoff_schemas.md`, `integrity_verification_agent.md`, `raise_framework.md`, ADR 0052 and `slurm.md:3`. None made false.

Two pages outside the paths were read whole, because the step gives them new callers: `R/references/novelty_page.md` and `R/references/slurm.md`.

Findings:
- **1.1 `R/references/novelty_page.md` is not in the paths, and R28 makes it false.** Line 10 of the form allows two makers of a page: `/researcher novelty`, or a round of the interview of `idea`. Lines 14 and 63 have "The idea" quote the user's words. A pivot's page is made by `research` from alternatives the session drew, so the form gives it a false maker and asks for user words that do not exist. "novelty" items 1 and 7 in `SKILL.md` also name only `idea` as an inside caller.
- **1.2 `R/references/slurm.md` is not in the paths, and its line 38 becomes incomplete.** It reads "The jobs of the baseline and of the experiments wait for a reviewer's report". R13 and R28 add jobs of Build and of a pivot that must wait too. `SKILL.md` item 8 and the two agent pages have the same wording and are in the paths. The builder and the reviewer are both given `slurm.md`, so they would read a rule that leaves these jobs out.
- **1.3 `README.md:99` is in a listed path, but no requirement names it.** It says a dotted arrow in the lifecycle figure "is the stage Compare of `/researcher research` sending the work back to an earlier stage". `RESEARCHER_LIFECYCLE_LEGEND` in `docs/figures/gen_figures.py:1371` and the figure's note ("A research question cause in Compare reopens idea") say the same. If the redrawn figure shows the pivot or the early test sending work back, all three are false. R45 names only the alternative text and the labels.

## 2. The step line

Parts of the step line:
- target of each claim: R1 to R5, R31. Venue level at Frame: R6 to R9, R32.
- early test as the first piece of Build: R13 to R15.
- effect on the claims in the two reports: R17.
- the stop "A claim below its target": R20 to R22.
- count of methods: R23. Choice on validation data and opening of the test data: R24 to R27, R33.
- pivot with the form of its page: R28 to R30.
- page of the level judge: R11, R12.
- targets of a project that has none: R35. Proposal for a stronger claim: R36.
- every page, glossary entry and figure that names what is replaced: R34, R37 to R46.

Rulings:
- D1: R1 to R4, R6, R7. D2: R13, R14. D3: R20 to R22. D4: R5, R23. D5: R24 to R27. D6: R28. D8: R7, R8, R11, R12. D9: R35. D10: R29. D11: R36.
- The step list (names and places): R3, R4, R11, R27, R28.
- The content of a venue level: R6, R7, R8, R11. The early check of the contribution: R10.

No part of the step line and no ruling is without a requirement.

Findings:
- **2.1 R12 leaves the end of D8 open.** D8 says "it runs at most twice, and gaps left after that are a stop". R12 lets the user answer that stop with "more campaigns" and gives nothing that follows them (finding 6.8).
- **2.2 R23 leaves D4's "bring the claim no closer" without a reference point for a lead.** It says what a method is compared with only for a guarantee ("than any proved before"). For a lead it could be the previous method or the best so far. Take validation leads of 1.5, 0.5, 1.0, 0.4 and 0.9. Against the previous method, progress keeps recurring and the count of 3 never fires. Against the best so far, it fires after the fourth method.
- **2.3 R20's "a better form of the method" has no count.** R23 counts methods and exempts a fix of faulty code. Whether a better form uses up a method is not said. If it does not, the repeat has no limit, against `docs/dev/skill-layout.md`, "Writing for an agent", on repeats.

Decision 2 of the brief (one stop in place of three, where D3 names one) goes further than D3 but agrees with the goal and with ADR 0065, "A claim below its target is one stop". It is not a contradiction.

## 3. Premises

- 833 lines, version `3.1.0`, description 1015: `wc -l`, the `yaml` command and `grep -rn '3\.1\.0'` printed `833`, `1015` and `SKILL.md:5`. Matches.
- One value at Frame, read only in items 13 to 15, on to Consolidate under the automatic setting: `SKILL.md:284`, `:346` to `:363`. Matches.
- Where the replaced thing is named: differs, finding 3.1.
- `validation` on the named files: one hit, `SKILL.md:525`, the schema step of `manuscript`. Matches.
- `idea` item 11 replaces the section, and item 2 takes Compare's result: `SKILL.md:246`, `:202`. Matches.
- `gen_figures.py` changes no committed figure: run in a scratch copy made with `git archive HEAD`. It exited 0 and `git status --short` there printed nothing. Matches.
- README shows `lifecycle.svg` with its boxes in the alternative text: `README.md:127`. Matches.
- Glossary holds "pivot", "target, of a claim" and "venue level", each stated in ADR 0065 alone: `docs/glossary.md:185`, `:201`, `:205`. Matches.
- The quotes from ADRs 0053, 0054, 0055, 0056 and 0057: each found word for word. Matches.
- ADR 0054 "stands except for the parts its status line names": true, and that is the problem in finding 7.1.

Findings:
- **3.1 The list of places leaves out Steps 5.** The brief's grep also prints `SKILL.md:141`, the caps shown to the user for `revision`, which ends "and the count of methods of the setting". Under R23 there are two counts, kept per claim. No requirement names Steps 5, so the budget the user confirms would state the old count.

## 4. Cases and checks

- Cases 1 to 7, 9, 11 to 14, 16 to 19 and 21: consistent with the rules file and the standards.
- Case 8 and case 10: consistent, but neither names its setting. The count exists only under the automatic setting. Under the manual setting the run has already stopped at the first miss.
- Case 15: conflicts with a rule the brief leaves standing (finding 4.1).
- Case 20: consistent with R41.
- No case asks about a place the step does not change.
- Checks 1 to 7 under "Verify before you report": consistent. Check 2 prints `ok: the plan-terms block equals the template` today.

Findings:
- **4.1 Case 15 contradicts "research adopt" items 1 and 2 as they stand.** They continue at "the first stage whose completion criterion fails". R39 adds targets, a venue, a venue level and an early check to Frame's criterion, and the early tests to Build's. R35 exempts only "an absent target" (finding 6.6).
- **4.2 "The three pages of `manuscript` and of the integrity check are not changed" names no page.** `SKILL.md`, "What it reads" 11 to 13, lists more than three such pages. The path list already protects them, so the sentence should name the pages or go.
- **4.3 R44 departs from the letter of `docs/dev/skill-layout.md`, "Writing for an agent".** That rule has a skill's new term added to `plan-terms.md` first. R44 puts four new terms in "Ordo's own terms" and leaves the block alone. The glossary's own practice supports R44: every existing `researcher` term stands there. The change standard tells a builder to stop where brief and tree disagree, so the brief should say that these are no plan terms.

## 5. The question

Cases (could this pass without the goal being reached?):
- 1: yes, finding 5.1.
- 2, 3, 5, 6, 7, 9, 11, 12, 13, 14, 16, 17, 19, 20, 21: no. Each names the behaviour the goal asks for, and a text without it gives another result.
- 4: no for the order. What follows a failed test is in no case (finding 5.5).
- 8: yes, finding 5.2. 10: yes, finding 5.3. 15: yes, finding 5.4. 18: yes, finding 5.6.

The check on the step's line: no for a ruling left out or weakened, since the user reads the diff against each one. It would not show the situations of section 6, since no ruling names them.

Requirements:
- R1 to R11, R13, R15 to R19, R21, R22, R24, R25, R27, R29 to R34, R36 to R38, R40, R42 to R46: no, each states a result that a reading can find present or absent. Gaps in what they cover are in section 6.
- R12, R14, R20, R23, R26, R28, R35, R39 and R41: yes, by the findings of section 6 that name them.

Findings:
- **5.1 Case 1** passes with "the evidence that will confirm the claim" filled by a guess, since it asks for all six parts before the dataset exists (6.4).
- **5.2 Case 8** passes under either reading of "closer" (2.2).
- **5.3 Case 10** passes in one session and fails after a resume, when the first opening was not yet in the README (6.7).
- **5.4 Case 15** passes when the project goes on in Experiments, though it then can never meet the later criteria (6.6).
- **5.5 No case covers a resumed run, a failed early test, a false supporting claim or a theoretical project.** These are the runs where the requirements are silent or contradict each other.
- **5.6 Case 18** passes when the run stops, with no way on from one of the answers it offers (6.8).

## 6. Implied inputs

Not a code step. These are the situations a real run meets for which the requirements give no behaviour or two.

Findings:
- **6.1 Manual setting, a claim shown false or a failed early test.**
  - R20 raises the stop "at once, in any stage, before the next brief or job".
  - R28 starts the pivot "once the evidence shows a claim false", and the pivot writes briefs and submits jobs.
  - R14 says a failed early test "changes the method first", with no setting named.
  - A manual run therefore either stops, or spends compute on pivot tests and a new method unasked. It is also open whether the user gets one stop or two at a pivot.
- **6.2 A session that ends inside a pivot, or between Frame's answers and the early check.**
  - "research" item 2 resumes by stage: "4 for Frame, or 5 when the README holds each answer of item 4". A project whose answers stand and whose venue level or early check does not would resume at the dataset and skip the early check.
  - A pivot's small tests are jobs, so on a cluster the run stops at "The jobs submitted" in the middle of the pivot. No requirement writes the pivot, its page or its step into `### The stage and campaign that stand`. The new session resumes the old stage on a claim shown false.
- **6.3 A supporting claim, or one of several main claims, shown false.** R28 pivots on "a claim". The user can pick an alternative, name another, keep the claim or end the project. Dropping that one claim and going on with the rest is not offered. R12 and R39 wait for "each claim the papers will report", so a false side claim blocks the paper.
- **6.4 The target against the dataset.** R1 puts "the evidence that will confirm the claim" and the early test in the target, approved at item 4. R10 and case 1 put that before the dataset is chosen at item 5. No requirement completes the target after item 5. Filling it in later is a change to an approved target under R3.
- **6.5 A project or claim with no baseline or no dataset (a theorem, a simulation).**
  - R24 says a theorem has no test data, and R39 accepts a proof in Compare. Nothing says what "The dataset" stop, the Baseline stage, item 13 ("beats the baseline") or Consolidate's `run_all.sh` do for it.
  - R39's last bullet blocks "a result that does not beat the baseline". Read literally, it blocks a proof and the brief's own simulation example ("coverage of at least 0.95").
  - R15 makes a proof a piece. The form of `references/research_brief.md` asks for a dataset, a baseline, seeds and a small local test command, and "research" item 6 is done only when each section is filled.
- **6.6 An adopted project, and an older `research` project that resumes.**
  - R39's criteria for the venue level, the early check, the early test, the final comparison and the level comparison all fail on it. R35 exempts only the target.
  - R13's exemption needs "a reviewed result", which an adopted project does not have.
  - "full" item 3 leaves `research` out when the adopt reading counts results as done, which can no longer happen.
  - An older README holds one count of methods. No requirement says what becomes of it, or whether methods already in `## Dead ends (do not retry)` count toward the 10.
  - Its baseline has no validation result (R25), so its next method has nothing to be compared with.
- **6.7 When an opening is recorded.** R33's table has a result column, which suggests the row is written after the run. On a cluster the session ends at submission. A new session that finds no row can open the test data again without the user's word. The row has to be written before the job is submitted.
- **6.8 "More campaigns" at the second gap stop.** The comparison may not run a third time (R12). R39 lets Compare end only when "the level judge's comparison left no gap, or the user went on with the gaps named". After more campaigns neither holds, and the run cannot reach Consolidate.
- **6.9 A gap that needs the opened test data,** such as more seeds for the reliability of the lead, or an ablation on the reported split. R12 makes it a campaign by itself. R26 needs the user's word for any second opening. Either the opening happens silently or the run halts where R12 says it goes on. R12 also does not say on which data a supporting analysis is run.
- **6.10 Which claims belong to which paper.** R12 compares "once every claim a paper will report reaches its target, once per paper". No question at Frame, no line of R31's form and no part of R32 records which claims a paper reports. With two papers the judge cannot be started correctly.
- **6.11 The early check with no novelty page.** `research` can start without `idea` or `novelty`, and `### The closest prior work` is written only "when the project has one". The judge is then asked about the difference from the closest work with no page that names that work. Nothing runs `novelty` first.
- **6.12 `research` on an empty folder.** Item 4 asks everything "in one message", the claims among them. R2 has the session propose a target per claim in that same message, before it has the claims. R6's venue proposals and R7's level also need earlier answers. No requirement splits the stop into its messages.
- **6.13 `idea` reopened by the early check.** R10 reopens `idea` when the user strengthens the idea. R37 gives the reopening evidence only for a pivot. "idea" item 2 would then raise the stop "A reopening" and ask the user for evidence the judge has just written.
- **6.14 The venue's papers cannot be read.** R8 covers guidelines that cannot be read, with the papers as the source. It says nothing for papers behind a paywall, for fewer than three close papers, or for both sources missing. A venue level would then rest on abstracts or on nothing.
- **6.15 A pivot with no usable alternative.** The evidence may support none, `novelty` may find each one `done`, or every small test may fail. R28 gives "fewer" with a reason, but no recommendation for these cases.
- **6.16 A pivot the user asks for at the gap stop.** The claim is then true. R28's first item and the page's "evidence that shows it false" do not apply, and the glossary defines a pivot by a claim "proved false".
- **6.17 The count in `revision`.** R23 counts per claim. R41 keeps `revision`'s counts, which "revision" item 3 gives per campaign. A claim that used 10 methods in `research` has either none left or 10 more for a referee's comment.
- **6.18 A new baseline a referee asks for.** "revision" item 3 reads the method against that new baseline. A target's lead is over the approved baseline. It is not said whether a smaller lead over the new one puts the claim below its target.
- **6.19 `full` item 5 on a claim below its target.** R40 keeps "only as today", which lets the user's word send a result that beats the baseline to `manuscript`. R22 allows a lower level only as an approved change. The brief does not say that this word is recorded as one.

## 7. ADRs

All records in `docs/adr/` were listed with their status lines. These touch the step:
- 0053, "The session directs the work and builds nothing itself." Named.
- 0054, "It ends with the research questions and claims written into the project's `README.md`." Named, but not for its second paragraph (7.1).
- 0055, "Frame is not run again." Named (7.2).
- 0056, "Every other job of the piece, of the baseline and of the experiments, is submitted only after a reviewer's report". Named. R13 agrees.
- 0057, the README's sections and order. Named. R32 and R33 keep the order, and R46 updates the status.
- 0063, "A session started in Claude Code starts every agent of a skill on Claude Code". Not named. It governs how the level judge is started, and R11 agrees with it.
- 0065, every bullet of its Decision. Named.
- 0066. Named as step 2's. No requirement writes anything of the unattended setting.
- 0052 covers `integrity` and `manuscript`, which the step leaves alone. 0060 covers the drawing engine, which the step does not change.

Findings:
- **7.1 ADR 0054 keeps a sentence the step makes false.** Its Decision says "A result that is partial, unfinished or below what was set as good enough is named as such, and `full` does not go on to `manuscript` on it without the user's word." Its status line, and ADR 0065's last bullet, supersede only the sentence on Compare reopening `idea`. R46 makes this repair for ADR 0057 alone, and ADR 0054 is not in the paths.
- **7.2 R35 asks for targets inside `revision`, against ADR 0055's "Frame is not run again."** Targets are part of Frame under ADR 0065. ADR 0065 also says targets are asked "before any further work", which supports R35, but no status line records the exception to 0055.
- **7.3 ADR 0053's adopt sentence, "the first that fails is where it continues", is contradicted by R35's last bullet and case 15.** Its status line does not cover this.

## 8. Dictated text

Found with `grep -nE '^    (```|- |  - )|"Needs'` on the brief, and `grep -n` for each stop name.
- Lines 142 to 149, the target's form: ASCII, no dash used as an aside, labels consistent. Holds against the prose standard. One finding on content, 8.1.
- Line 93, "A claim below its target": a noun-phrase label. Holds.
- Line 186, "A result short of its target": holds.
- Headings `### Methods tried and test data opened`, `### targets`, `### pivot`, `### <paper>`: labels. Hold.
- File names `notes/level-<YYYY-MM-DD>.md`, `notes/pivot-<YYYY-MM-DD>.md`, `notes/proof-<claim>.md`: hold.
- Lines 271 to 275, the five made-up examples: hold. Each leaves a range between "Needs" and "Shown false by" that reads as below its target, as intended. They must be marked as made up where they are written, as R31 says.
- `LC_ALL=C grep -n '[^ -~]'` on the brief printed nothing.

Findings:
- **8.1 The form drops a part `idea` writes.** "idea" item 10 and `references/project_layout.md`, "The README" 3, give each claim "with the result that would show it, the baseline and the metric". Line 142 holds the baseline, the metric and the novelty page. "Needs" is close to the result that would show it, but the brief does not say that it replaces it. The builder would either drop a line the user confirmed in `idea` or keep two that overlap.

## Declined to judge

- The ADRs not listed in section 7: judged by title, status line and a grep for `researcher`, the glossary and the figures. Their Decision sections were not read.
- Whether the redrawn figures will read well, and whether the description stays within 1024 characters: neither exists yet.
- Whether 3 and 10 are the right counts, and whether three replaced stops are better than one: the user's rulings and the orchestrator's decision.
- Whether the seven runs of the gate suffice: outside this step.
- The plan's whole verify list: it runs at landing.

Agent usage: a373608c441f4b2d6, claude-opus-5-6, 237565 tokens, 28 tool uses, 7.6 minutes.

## Closed

- 1.1: requirement 43 and the paths take `references/novelty_page.md`, with "novelty" items 1 and 7.
- 1.2: requirement 43 and the paths take `references/slurm.md`.
- 1.3: requirement 45 names the README's sentence on the dotted arrow, the figure's legend and its note.
- 2.1, 5.6, 6.8: requirement 12 gives one more comparison for each answer of more campaigns; case 28.
- 2.2, 5.2: requirement 23 measures a method against the best validation result so far; case 8 gives numbers.
- 2.3: requirement 20 counts a better form of a method as a method; decision 12.
- 3.1: Steps 5 is named under "What is on the tree" and in requirement 23.
- 4.1, 5.4, 6.6: requirement 35 says how an adopted or older project meets Frame's and Build's criteria, and requirements 5, 13, 23 and 25 its counts, early tests and validation result; case 15.
- 4.2: the constraint names the pages that only `manuscript` or the integrity check reads.
- 4.3: "What is on the tree" says that the four terms are no plan terms.
- 5.1, 6.4: requirement 1 completes the confirming evidence at the stop "The dataset"; case 1.
- 5.3, 6.7: requirement 26 writes the row of an opening before the job is submitted; cases 10 and 27.
- 5.5: cases 22 to 26, 30 and 31.
- 6.1: requirements 14, 20 and 28 give each setting; decision 9; cases 22 and 30.
- 6.2: requirements 28 and 35 write the pivot and Frame's parts into the README; cases 24 and 25.
- 6.3: requirement 20 on a supporting claim shown false; decision 10; case 23.
- 6.5: requirements 15 and 27 on a claim with no baseline or no dataset; case 26.
- 6.9: requirement 12 on a gap that needs opened test data; case 29.
- 6.10: requirements 6 and 32 record the claims each paper reports.
- 6.11: requirement 10 runs `novelty` first for a claim no page covers.
- 6.12: requirement 2 splits the stop into its messages.
- 6.13: requirement 10 gives the judge's report as the reopening evidence.
- 6.14: requirement 8 on papers that cannot be read.
- 6.15: requirement 28 on a pivot with no usable alternative; case 31.
- 6.16: requirement 28 on a pivot the user asks for.
- 6.17: requirement 23 on the campaigns of `revision`.
- 6.18: requirement 41 on a new baseline a referee asks for.
- 6.19: requirement 40 writes the user's word as an approved change.
- 7.1, 7.2, 7.3: requirement 46 and the paths take ADRs 0053, 0054 and 0055.
- 8.1: requirement 2 moves the result `idea` writes into "Needs".

Dictated lines changed after the check: the "Stands" line of the form gained `dropped by the user`; it holds against the rules file and the prose standard.
