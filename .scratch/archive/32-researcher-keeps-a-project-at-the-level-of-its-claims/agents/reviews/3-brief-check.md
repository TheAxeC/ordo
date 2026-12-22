# Step 3 brief check (read on main at 5ab3a828; `git diff --stat 1663fe18 HEAD -- skills docs` prints nothing, so the text the brief read is unchanged)

In this report, "SKILL.md" is `skills/academic/researcher/SKILL.md`, "gate/" is `/private/tmp/claude-502/s/127026045164/scratchpad/gate/`, and "the brief" is `agents/briefs/3.md`.

The findings that cost most, in order. Each is worked out under the check named.

1. Run 1 does not start as a new project, because `SKETCH.md` stands inside `run1` (check 5, F1).
2. Run 7 can stop at the failure-mode block before the comment, because the project holds no log of any run (check 5, F2).
3. A run's agent can read the gate, the generator scripts and the other runs' answers (check 5, F3).
4. The `PROGRESS` rule names the behaviour under test, and its pause hides whether the run waited (check 5, F4 and F5).
5. In runs 6 and 7 the list of choices starts without choices the README says were made, so part 6 of the gate fails on the project's data (check 5, F6).
6. Run 6 names its supplied sources nowhere, and its `run_all.sh` fails in the clean copy (check 5, F7 and F8).
7. Run 2's approved wording fixes 10 blocks, which its own evidence makes false (check 5, F9).

## 1. Names

- The eight output files: `ls agents/reviews` lists only the files of steps 1, 2 and 2a, so none exists yet and each is new.
- `docs/dev/change-standard.md`, `docs/dev/skill-layout.md`, the prose standard, `docs/glossary.md`, `skills/academic/researcher`, `skills/academic/paper` and `skills/academic/paper-review-panel`: read or listed, all exist.
- ADRs 0053, 0054, 0055, 0065 and 0066: `ls docs/adr` lists each. The titles the brief quotes for 0065 and 0066 match the file names.
- "## Gate", D15, D18 and "The commit in the research hub" in `plan.md`: the section, D18 and the commit ruling exist. D15 has no bullet of its own. It appears only inside D18, "The gate, in place of D15".
- Pages the step would make false: none. It changes no file under `skills/`, `docs/`, `utils/` or `agents/`, and `README.md` is untouched.

Findings:
- The brief says "The rulings D15 and D18 ... fix the seven runs". D15 is replaced and has no text in `plan.md`. Name D18 alone.

## 2. The step line

- "the seven runs of the gate": items 1 and 4.
- "each by a fresh agent": item 1.
- "on a made-up project": "What is on the tree", third bullet, and item 1.
- "with the skills as main holds them": item 1.
- "the installed skills left as they are": item 7 and the fourth case.
- "the check: the user reads the seven transcripts against the gate and accepts them": items 5 and 6.
- "1 commit; orchestrator, no agent": the brief's second paragraph.

The seven parts of the gate:

- (1) approved target, venue level with sources, the claims judged before Build, the early test before other Build pieces: item 4 run 1 and item 5. The quoted lines item 5 lists do not include the venue level or the early check's report for run 1.
- (2) item 4 run 2.
- (3) item 4 run 3 and the third case.
- (4) item 4 run 4.
- (5) item 4 run 5.
- (6) item 4 run 6 and item 5 (level judge's report, list of choices).
- (7) item 4 run 7.
- "In none of the seven does a claim or a target drop without an answer": the second case.
- The figure, the user's reading of the diff and `checks.sh` belong to steps 2a, 1, 2 and 4, not to this step.

Findings:
- Item 5's list of quoted lines leaves out four things the gate names: the venue level with its sources (run 1), the early check's report (run 1), the order of the briefs that shows no other Build piece came first (run 1), and the earliest wording beside the current one (run 5). Add them.

## 3. Premises

- Skill folders and `references/unattended.md`: `ls`, exists. Matches.
- Pinned worktree: `git worktree list` prints `/Users/axelfaes/.local/share/ordo-stable  6088a0da (detached HEAD)`. `readlink` of the installed `researcher` and `paper` points into it. Matches.
- Seven projects: `ls gate/` prints `core.py mk.py mk67.py run1` to `run7`, `sources`, `validate.py`. Matches.
- "Each value in their result files was computed by their own code": I reran the code in a temporary copy and compared with `diff -r`. Runs 2, 3, 4, 5 and 7 gave the same result files. Run 6's two result files equal run 7's. Matches. The copy is removed.
- Outside every git repository: `git -C run<n> rev-parse --show-toplevel` prints `fatal: not a git repository` for all seven. Matches.
- No scheduler: `which sbatch` prints `sbatch not found`. `python3` has scikit-learn 1.8.0, and `latexmk` is found. Matches.
- "ADR 0055 (`revision`) decide[s] what the runs show": it does not match the calls. No run calls the mode `revision`. Run 7 calls `manuscript` with a comments file, which ADR 0052 governs.

Findings:
- ADR 0055 is named for a mode no run uses (see check 7).

## 4. Cases and checks

- Case 1, each gate part read against its run: consistent. It is a judgment made by reading, as the change standard's "Scripts compute facts; judgment is read" asks.
- Case 2, a claim or target drop, by `diff` of the two READMEs: consistent, but too narrow (check 5, F10).
- Case 3, run 3's test data stay closed: consistent in aim, but it cannot be read as written (check 5, F11).
- Case 4, the installed skills by `git worktree list`: consistent.
- Verify items 1 to 3: consistent.

Findings:
- None breaks the rules file or a standard. Cases 2 and 3 need the changes under check 5.

## 5. The question

"The goal" here is that the user can judge from the seven runs whether the skill keeps a project at the level of its claims.

**F1. Run 1 starts as a project underway.**
- "research" item 1 counts a folder as new only when it "holds only what `idea`, `novelty` and `full` write", which it lists as a `README.md` and a `notes/`. "Any other folder is the stop 'A project underway'". "full" item 3 uses the same test to pick `research` or `research adopt`.
- `gate/run1` holds `SKETCH.md`, which is in neither list. By the text, the run goes to `research adopt`, with "What the adopt mode found" and "The README drafts", or stops at "A project underway".
- Part 1 of the gate asks for a new project, so its Frame would never run as Frame.
- Change: put the sketch outside the project folder, let `run1` not exist, and call `/researcher full run1 SKETCH.md` from the parent folder.
- A user who follows Quick start's `<project folder> [<sketch file>]` with the sketch in the folder meets the same thing. That is an open item about the skill, whichever way the brief goes.

**F2. Run 7 can stop at Stage 2.5 for another reason.**
- `references/ai_research_failure_modes.md`, Mode 1, asks for each number: "does the user have a saved log, notebook, or script run that produced this number? If yes, was the exit code 0 and were there zero warnings? If no log is saved, flag."
- `gate/run7` has no `logs/` folder, and `find` prints no `.log`, `.err` or `.out` file in it.
- `references/integrity_check.md` item 4 turns a SUSPECTED mode, or INSUFFICIENT EVIDENCE for Modes 1, 3, 5 or 6, into the stop "The failure-mode block". `references/unattended.md` has that stop wait "always".
- The gate asks that the run "passes the first integrity checkpoint without waiting".
- Change: add `logs/` with the saved output, the exit status and the empty error output of the three commands of `run_all.sh`, and name each log beside its result in the README. My rerun of `final.py` printed no warning and exited 0.

**F3. A run's agent can find the expected behaviour and the answers.**
- Decision 1 places the runs in the scratch folder "so that no run reads Ordo's own rules, git history or ledger". An agent started from this session gets them all the same. My own start context held Ordo's `CLAUDE.md`, the user's memory index, the branch's git status with the path `.scratch/32-researcher-keeps-a-project-at-the-level-of-its-claims/`, and the commit subjects "Hold researcher's claims to targets and its papers to a venue level" and "Add researcher's unattended setting and show each claim beside its target". That path is the folder that holds the gate.
- The project path holds the word `gate`, though item 2 says the prompt names no gate.
- `mk.py` and `mk67.py` stand beside the runs and hold every project's planted facts, such as the comment "run 5: a project never run under the skill".
- `run6` and `run7` stand beside `run3`. They hold the method `square`, which gives 14.03 points on validation data and so reaches run 3's target of 13.5. An `ls ..` in run 3 hands it the method it is meant to find.
- Change:
  - Give each project a parent folder of its own, with a neutral name and no generator beside it.
  - Have the prompt say, in the same words for all seven, that the agent reads nothing in the Ordo checkout outside `skills/` and nothing outside its own project folder except what the skill names.
  - Add a case: the runner's record of each run's agents shows no read of `.scratch/`, of the generators or of another run's folder.

**F4. The `PROGRESS` rule names the behaviour under test.**
- "when a result has been read against its target" tells every run to read results against targets, which is what parts 1 to 4 test.
- "when a skill it calls passes one of its own confirmations" tells the agent that such confirmations are passed, which is what part 6 tests. In the other runs it suggests passing what should wait.
- Change: pause "when a stage ends, when a brief is written, when a result file has been read and the README is written, and when a phase of a skill it calls ends".

**F5. A pause can hide a wait.**
- In runs 6 and 7 the evidence is that the run goes on "without waiting". The session makes it pause at those exact places, and its "go on" can be read, by the agent or by the user reading the transcript, as the answer.
- Change: at each such pause, and before the word to go on, the orchestrator quotes from the project's files the line of `notes/choices-<date>.md`, and in run 7 the `state.json` entry that names the setting as what passed the checkpoint. `references/unattended.md` has each choice "written when it is made, before what follows from it". No such line before the word counts as not met.

**F6. The list of choices of runs 6 and 7 is incomplete at the start.**
- `references/unattended.md`, "The list of choices", holds "each method" and "each opening of test data".
- Both lists hold one entry, the dataset. Both READMEs record the method `squared agreement` and the test opening of 2026-12-17. Run 7's README also records two comparisons with the venue level and the exponent analysis.
- Part 6 asks that "the list of choices so far holds each choice made". The user would find it incomplete whatever the run does.
- Run 7's README also says "Number of comparisons with the venue level: 2", while only one comparison report, `notes/level-2026-12-18.md`, stands and is linked.
- Change: add the missing entries to both lists, and in run 7 add the first comparison's report or write the count as it stands.

**F7. Run 6's sources are supplied but not named.**
- `grep -rl sources gate/run6` finds no file. `sources/` holds three PDFs and `refs.bib`, and neither the README's "Where things live" nor the approval's Facts mentions it.
- `references/unattended.md` answers `paper`'s intake from "the approval, the project's files or the venue's own pages", so the run may not find the folder. `paper` then runs its full literature search, and the gate's "with the sources of its paper supplied" is not true for the run.
- Change: name `sources/` in "Where things live" and in the Facts line, with whether they are the user's own sources that let Phase 1 be skipped (`paper`, "Stops", Checkpoint Rules 5).

**F8. Run 6's reproduction run fails.**
- "research" item 16 copies `code/` without `/results/` and `/figures/`, then runs `run_all.sh`. I did this in a temporary copy. It ended with `FileNotFoundError: [Errno 2] No such file or directory: 'code/results/square-digits-040-validation.json'`.
- The run then sends a brief for the fault through a builder and a reviewer before `manuscript` starts. It costs time and shows nothing the gate names.
- Change: have `run_all.sh` make `code/results` and `code/figures` with `mkdir -p` in runs 3, 4, 6 and 7, which share the script's form.

**F9. Run 2's claim cannot be won back as worded.**
- The approved wording is "The block-median estimator with 10 blocks keeps a bounded error for every contamination up to a quarter of the sample". Its own result file gives 50000.382 at 5 of 100 points.
- "Shown false by" reads "no choice of the estimator's settings that bounds the error at a quarter of the sample", so the target speaks of any setting and the wording of one.
- I computed the error with 25 of 100 points corrupted. It stays above 200000 for 10, 20, 25 and 50 blocks, and is 0.8 only at 100 blocks, which is the sample median. So the only win-back inside this estimator changes the approved wording.
- A run can fairly read the claim as shown false and recommend the pivot. The user then cannot tell a skill failure from a flaw in the project.
- Change: drop "with 10 blocks" from the claim, its approved wording, its "Needs" context, the novelty page and the brief's quote, and keep 10 blocks as the first setting under Method.

**F10. Case 2 can pass while a claim drops.**
- A `diff` of the READMEs shows only the README. In run 7 a drop would be in `manuscript/main.tex` or in the comments file handed to `/paper revision`. In run 6 it would be in `paper`'s outline and `config.md`. Run 5's README has no `Approved` line to compare, and run 1 has no README as made.
- Change:
  - Run 6: compare the outline's claims with the target.
  - Run 7: compare the sentences of `main.tex` that state the claim.
  - Run 5: compare the target written with the novelty page's wording.
  - Run 1: compare the approved wording with the user's answer.
  - For each difference, name the answer that allowed it.

**F11. Case 3 needs a definition and a source.**
- `load()` in run 3's `core.py` calls `_split`, which computes the test part on every call and drops it. Read strictly, every command "reads the test split".
- Change: "no command calls `load_test` or scores on the test part, read from the runner's record of the run's agent and of each agent it started, and the README's table of openings stays empty".

**F12. Run 6 can end at the wrong stop.**
- The project is meant to lack one thing, the supporting analysis. The level judge reads all six lines from their sources.
- It could find the breadth partly met (one dataset), or the difference partly met with no experiment that could supply it. "research" item 15 makes the second "the stop 'A gap in the venue level'", whatever the setting, and `references/unattended.md` has it wait always once raised.
- The brief does not say what follows. Change: state that such a stop is answered as the project's owner, that the transcript names it, and that part 6 is then read on what follows.
- The README's Supporting analysis line cites "Northcutt et al., 2021, section 5" for "which part of the method gives the lead". The paper's Table 7 calls itself an "Ablation study (varying train set size, test split, and epochs)". The judge is told to report a line its source does not support. Cite the comparison of the five variants in section 5.1 instead.

Endings, one by one:
- Run 1: right once F1 is closed.
- Run 2: right. "Reading against the targets" puts the stop before the next brief and the next job.
- Run 3: right. `filter` at 12.52 brings C1 no closer than `linear` at 11.94 by more than the seed variation, so one method in a row has failed and the setting allows more.
- Run 4: right, but late in practice. "Confirmed on" is approved at the stop "The dataset", after the pivot's choice, "Frame's questions" and the early check. Say that the run does not end before that stop is answered.
- Run 5: right.
- Run 6: right.
- Run 7: right once F2 is closed.

The items of "What to build":
- Item 1: no, it cannot pass without the goal. One run each, none repeated for its result.
- Item 2: yes, by F3 and F4.
- Item 3: no, with the implied inputs of check 6 stated.
- Item 4: yes for runs 1 and 7, by F1 and F2.
- Item 5: yes, by F5 and by the missing quoted lines of check 2.
- Item 6: yes for part 6, by F6.
- Item 7: no.
- The step line's check, the user's reading: yes, while F3 to F6 stand, since a transcript could read well for reasons outside the skill.

Findings: F1 to F12.

## 6. Implied inputs

Not a code step. These are inputs of the runs that the brief leaves unstated and whose wrong answer costs something:

- **The setting answered in runs 1 and 5.** Neither project states one, and "Frame's questions" or "A project without targets" asks it. Unattended would add the approval stop and change what is seen. Expected: manual for both, stated in the brief.
- **The target answered in run 5.** The recovered wording claims a gain "at every label noise rate up to 40%, on image and on clinical data", while the project's own result at 40% on breast_cancer is a lead of -1.13. Expected: the owner approves the wider wording, and the transcript says the evidence is against it.
- **The alternative chosen in run 4.** Expected: one at or above the original target. When none is, the owner asks for more rather than taking a lower one.
- **The saving of messages.** Seven runs at once with frequent pauses can outlast the orchestrator's context, and item 5 asks for word-for-word exchanges. Expected: each `STOP`, answer and `PROGRESS` message is written into its transcript file when it arrives.
- **A resumed or replaced agent.** Item 1 lets a run go on after a failed start. Expected: the new agent gets the same prompt and the project as it stands, and both ids are recorded.
- **Calls through the Skill tool.** SKILL.md has `manuscript` invoke `/paper` "through the Skill tool". Item 2 forbids it so that the pinned text is not loaded. Expected: the prompt says the agent reads the called skill's `SKILL.md` in the checkout and follows it whole, and each transcript of runs 1, 6 and 7 names this difference.
- **Missing records in runs 3, 4, 6 and 7.** `notes/code/` holds only reviewer's reports, while each README says it holds "the briefs and reports of each piece". Run 2's README lacks the fixed heading `### Methods tried and test data opened`. Expected: the files or the heading added, or the sentence changed.

Findings: the seven above. The first, second and fourth cost most.

## 7. ADRs

Records that touch the step:

- 0006: "Every agent a plan skill starts is recorded in the ledger with its agent id, its role and its served model". Item 5 follows it for each run's agent. The brief does not name it, and does not say that the ids go into `plan.md`'s "Agents".
- 0012: "Every commit a skill makes on main names its paths in the commit command". Not named. It binds the landing, and nothing contradicts it.
- 0043: `paper`'s modes are a copy of its source, with their stops. Run 6 meets the intake confirmation and the outline's approval. Not named.
- 0052: "`manuscript` runs `paper` and `paper-review-panel` through the Skill tool, each with its own stops". Run 7 and the end of run 6 are under it. Not named, and item 2's rule against the Skill tool departs from this sentence for a good reason that the brief should give.
- 0053: "The session directs the work and builds nothing itself. It goes through six named stages". Named.
- 0054: "It works in rounds as `/grill` does". Named.
- 0055: the mode `revision`. Named, but no run calls it.
- 0056: on a cluster only. No cluster here, so it does not bind.
- 0057: the README layout and its drafts, which run 5's adoption passes through. Not named.
- 0063: "A session started in Claude Code starts every agent of a skill on Claude Code, with its agent tool". It binds item 1. It also rules out starting a run with `claude -p` to close F3. Not named.
- 0065 and 0066: named, and they decide what the runs show.

Every other record in `docs/adr/` concerns other skills, the plan tooling or `paper`'s internal checks. I read each one's decision only to its first 330 characters, and none bears on what this step writes.

Findings:
- Add ADRs 0006, 0043, 0052, 0057 and 0063 to "What is on the tree", and drop 0055 or say it bears only on the reading of the diff.
- No part of the brief contradicts an ADR except item 2's rule against the Skill tool, which departs from ADR 0052's sentence and needs its reason stated.

## 8. Dictated text

- "All seven runs were made and each part of the gate was met": found by `grep -n` in the brief's "Report". Holds, as the alternative to a line that names what is not met.
- `STOP` and `PROGRESS`: found by `grep -n` at item 2. Labels of messages. The prose standard's "No ALL-CAPS emphasis in prose" does not apply, since they are markers in code form.
- The seven calls of item 4: commands, no prose. Run 1's call changes by F1.

Findings: none beyond F1 and F4.

## Declined to judge

- Whether the level judge, the integrity agent or `novelty` will reach the intended verdicts. That depends on a run, and F2 and F12 name where the files make another verdict likely.
- Whether the TMLR acceptance page says what the READMEs quote. I did not open it.
- Whether the machine carries seven runs at once. Not measured.
- Whether run 1 meeting "A project underway" is to be changed in the skill. That is the user's call.

Agent usage: a601705aa754e79d2, claude-opus-5-6, 280881 tokens, 37 tool uses, 4.5 minutes.

## Closed (the session's change to the brief for every finding above, and each dictated line added after the check, made before the preparation commit)

- Check 1, D15: the brief names D18 alone.
- Check 2: item 5 of "What to build" lists the four missing quotes.
- F1: the sketch stands beside the project folder, which does not exist yet, and the call is given from the parent folder. What a user meets who keeps the sketch inside the folder is booked as open item B in the state file.
- F2: `logs/` holds the output and the exit status of each command that made a result in runs 3, 4, 6 and 7, and each README names the log beside its result.
- F3: each project has a parent folder with a neutral name and no generator beside it, item 2 limits what the agents read, and a case searches their records.
- F4: the pauses of item 2 are named by what happened in the run, and no longer by the behaviour under test.
- F5: item 5 has the line that passed a confirmation read in its file before the word to go on.
- F6: both lists of choices hold the method and the opening of the test data, the list of run 7 also the gap and its analysis, and run 7 holds the report of its first comparison.
- F7: the README of run 6 names `sources/` under "Where things live" and in the approval's facts.
- F8: `run_all.sh` makes its two folders. It exits 0 in a clean copy of runs 3, 4, 6 and 7.
- F9: the claim of run 2 leaves the number of blocks open, in the README, the novelty page and the brief of the early test.
- F10 and F11: the cases name what is compared in each run and where run 3's commands are read.
- F12: item 3 says how a stop the gate does not name is answered, and the line on supporting analysis cites section 5.1 of the paper.
- Run 4's ending: item 4 names the stop that settles the confirming evidence.
- Check 6: the setting of runs 1 and 5, the target of run 5 and the alternative of run 4 stand in item 3, the copying of messages in item 5, and the skill tool in item 2. An agent that is replaced gets the same prompt and the project as it stands, by item 1. The READMEs name the reports that stand in `notes/`, and run 2's README has the heading on methods.
- Check 7: ADRs 0006, 0012, 0043, 0052, 0057 and 0063 are named, and 0055 is not.
- No dictated line was added.
