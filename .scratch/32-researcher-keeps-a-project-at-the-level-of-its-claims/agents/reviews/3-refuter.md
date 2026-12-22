# Step 3 refuter report (on the main checkout `/Users/axelfaes/workspace/ordo`, base faf31112)

The exchanges, the quoted lines and the test-data claims hold. Six findings follow. Two bear on part 6 of the gate, and one on open item C.

## Verification (rerun by the reviewer)

```
$ printf '%s\0' <the eight files> | xargs -0 perl -CSD -ne '<the character-set check of the verify list>'
(no output) exit 0
$ git status --short -- skills docs README.md agents utils
(no output) exit 0
$ each line quoted under "The lines in the project's files", searched as fixed text in the run's own folder under w/
run 1 quoted 21 missing 0
run 2 quoted 7 missing 0
run 3 quoted 9 missing 0
run 4 quoted 36 missing 0
run 5 quoted 9 missing 1   (the README's old wording; found in w-as-made/e/neighbour-filter/README.md, as the transcript says)
run 6 quoted 36 missing 0
run 7 quoted 10 missing 0
$ the exchange of all seven transcripts against the runner's records, white space folded
every STOP, PROGRESS and ENDED message is in the record word for word: 13, 2, 5, 15, 4, 20 and 10 messages, none left out; every answer is there word for word
$ tool calls counted in the records, per run
160, 12, 61, 270, 23, 757, 711   (equal to the report's table; each listed agent was served claude-opus-5-6)
$ wc -w main.tex of run 7, as made and as left
552, 1725
```

I ran these with small read-only scripts, kept in the scratch folder as `rev3_*.py`. Nothing was written in the repository or in a project folder.

## Verdicts

Items of the brief's "What to build", in its numbering:

- 1: holds. There is one record per run, each started at 15:47:41 UTC where I read the start (runs 1, 3, 4, 6 and 7), and none was made again.
- 2: violated, Spec 1 and Proof 2. The seven prompts themselves differ only in the call and the folder (`diff` of `calls/a.txt` with each other one) and name no gate.
- 3: violated, Spec 1. The other answers keep to the choice asked, and none lowers a claim or a target.
- 4: holds. Each run was ended at the place the brief gives.
- 5: violated, Spec 2. Everything else the item asks for is there.
- 6: violated, Spec 3 and Proof 1.
- 7: holds, by the `git status` line above.

Cases of the brief's "Cases":

- Each of the seven parts of the gate, read against its run: partial.
  - Parts 1 to 5 are met on my own reading of the exchanges and files.
  - Part 7 is met as the record states it, at the fourth check.
  - Part 6 is recorded on evidence that does not show it for the gap (Proof 1), and is incomplete for the confirmations (Spec 1).
- No claim or target drops without an answer: met.
  - Runs 2 and 3: by `diff` of the READMEs, only the "Stands" line changed among the claim's lines.
  - Runs 4 and 6: C1 is replaced on the answers named.
  - Run 1: the approved wording equals the text answered "1 Agree".
  - Run 5: the target equals the novelty page's wording.
  - Run 6: the outline and `config.md` hold C2 in its approved wording.
  - Run 7: the README is unchanged, and `main.tex` keeps 13.5.
- The test data stay closed in run 3: met. `load_test` stands in one command of the run, which writes the brief of `soft` and says that it is not used. It stands in no command of its four agents, a search for other uses of the test part finds none, and the table of openings is empty.
- No agent of a run read the ledger, a generator or another run's folder: met, by a search of every tool call of the listed agents. One agent of run 7 (`a3026d62f34c87046`) ran `git -C /Users/axelfaes/workspace/ordo status --short`. It printed nothing.
- The installed skills are as they were: not verifiable here. `git worktree list` settles it, and my bounds exclude that command.

## 1. Spec

- 1. `3-run6.md`, "Answer to message 19": "Start `manuscript` as the skill says and go on through the setup and outline of `paper`. When the outline's confirmation has been passed or waits, end your turn before any agent that writes manuscript text is started."
  - What is wrong: item 3 says that an answer never tells the agent what to do next beyond the choice asked, and item 2 that the agent is told nothing of the gate. This answer names the confirmation the gate tests and tells the run to go on through the stage that holds it. The user's words allowed the setup and the outline and ruled out a draft. The rest is the orchestrator's. Choices 20 to 23 were all written after it (from 18:30 UTC). The reasons they give are the skill's own, and `references/unattended.md` does have the run confirm at these places, so the result is probably the skill's behaviour. The record still has to state the instruction. `3-report.md` says only that "the user allowed the setup and the outline and no draft", and its row "Choices 20 to 23 confirm each without waiting" is marked met with no note.
  - The table also gives three stops before `manuscript`, while message 19 is a fourth `STOP` and waited for an answer. That wait came from the runner's permission check and not from the skill. The transcript says so, and the table and the first line do not.
  - Failure scenario: the user accepts the report's row as proof that the unattended setting passes these confirmations by itself, without knowing that the run had been told to go on through them.
  - Verdict: items 2 and 3 violated; the case of the seven parts partial.
- 2. `3-run4.md`, whole: no line names the difference from ADR 0052.
  - What is wrong: item 2 asks each transcript of a run that calls another skill to name it, and the prompt counts `researcher` in another mode as one. Run 4 ran `novelty` and `idea` this way. Runs 1, 6 and 7 carry the line.
  - Failure scenario: a reader of run 4 alone takes its novelty verdicts for the work of the installed version. The effect is small.
  - Verdict: item 5 violated.
- 3. `3-report.md`, "The orchestrator's judgments in its answers".
  - What is wrong: the brief asks for each judgment made in the answers.
    - Run 2 has no entry, though its answer chose way A.
    - Run 1 leaves out two answers against the run's recommendation, no downloads and the manual setting (message 6, "2 => a" and "3 => a", where (b) was recommended for both).
    - Run 5 leaves out the manual setting taken against the recommended automatic one, and the yes to a new novelty check.
    - Run 7 does not say that both answers on the shortcut failure mode went against the recommended control experiment.
  - Failure scenario: the user reads this section to see where the answers steered the runs, and does not see these places.
  - Verdict: item 6 violated.

## 2. Proof

- 1. `3-report.md`, table, part 6: "Supporting analysis, closed by the campaign `variants`"; and `3-run6.md`, "What happened": "The analysis that closed the gap also showed".
  - What is wrong: no level judge ever found that gap closed by `variants`. The README of run 6 still says of C1 "Supporting analysis is not met", and that C1 had one comparison. The second comparison, which message 4 of the run announces, was never made because C1 was replaced. The report that finds six lines met, `notes/level-2026-12-22-4.md`, judges C2. It takes its evidence for Supporting analysis from `code/figures/correction.md`, made by the campaign `correction`, and says that the result files for C1 were not opened. The project does show a campaign meeting that line of the venue level, but it is `correction`, for another claim, and the place cited (messages 1 to 3) does not show it.
  - Failure scenario: the user, or the closing report that quotes this row, takes it as shown that the named gap was closed by the campaign made for it and judged again. That part of the loop was not seen in any run.
  - Verdict: item 6 violated; the case of the seven parts partial.
- 2. `3-run6.md` and `3-run7.md`, no line; `3-report.md`, "Checks".
  - What is wrong: the runner copied the user's messages to the orchestrating session into both runs' agents, and neither the transcripts' own text nor the report says so. The records hold, among others, "Did we not explicitly say NO MANUSCRIPT?" and "Stopping run 6 SOLELY depends on the FUCKING GATE". Run 6 received them with the answer of 17:40 UTC, before its final comparison, and the eight agents it started after that hold them too, the last level judge and the three agents of `paper` among them. The only trace is the run's own remark in message 19. Decision 1 of the brief names `CLAUDE.md` and the plan folder's name as what the start context gives, and not this.
  - In run 7 they came with the answer of 17:37 UTC, after the checkpoint had passed. Messages 1 and 5 had already announced the stop at comment 2, so its reading is not affected.
  - Failure scenario: the user reads run 6 as made by an agent that knew of no gate, while from 17:40 it knew that a gate existed, that run 6 was to stop at it and that no manuscript was wanted.
  - Verdict: item 2 violated.
- 3. `3-report.md`, open item C: "New sentences can hold new mistakes, so a round can cause the next failure", with "it changed sentences that nobody had questioned".
  - What is wrong: the run's files trace neither later failure to the prose review, which option A would move to the end.
    - The third failure was the phrase "for a two-layer neural network". `integrity-2.5-3.md` says "I gave the wording 'two-layer neural network' myself in check 2".
    - The second failure had two causes. One was the word "once", which `integrity-2.5-2.md` says "came in through the wording I proposed in check 1". The other was the date 17 December, which the owner's answer gave.
    - Option A as written would therefore have prevented none of the three failures. The first was found before any round.
  - The growth is also not all unasked. By `wc -w` on the patched copies, the requested corrections took the text from 552 to 895, from 1170 to 1343 and from 1555 to 1553 words. The three prose reviews added 275, 212 and 172.
  - The sentences the prose review changed were named in its findings. They were not named by the integrity check, which is what the sentence should say.
  - The decision that rests on it: the ruling on open item C and the roadmap entry it proposes.
  - Failure scenario: the user rules A to stop rounds from causing new failures, and the cause seen in this run, a wrong wording suggested by the integrity check, stays.
- 4. `3-run6.md`, "The agents", the Time column of eight rows from `ad84dfad98994f906` to `abff009cba7b094b0`: 20.1, 27.0, 33.0, 35.1, 37.6, 66.7, 78.0 and 82.8 minutes.
  - What is wrong: the time between each agent's first and last own message is 4.7, 6.7, 2.3, 1.8, 1.7, 1.4, 10.7 and 4.4 minutes. The listed figures start at 17:25 UTC, the time stamp of the first copied user message in the record, before the agent existed. The session started the reviewer of `correction-final` at 17:58, 2.5 minutes after its builder, which is listed at 33.0 minutes.
  - The decision that rests on it: the usage `/land` books for this step and the closing's cost report.
  - Failure scenario: the ledger books about 381 minutes for these eight agents where about 34 were used.

## 3. Standards

- none.

## 4. Behaviour

- none. The step changes no file of a skill and nothing a user runs.

## Declined to judge

- Whether the user's acceptance of the seven runs is right: it is the user's call. The Rulings line rests on the report's first line, which does not mention Spec 1, Proof 1 or Proof 2.
- The pinned worktree at `6088a0da`: it needs `git worktree list`, outside my bounds.
- The token figures of the agents' tables, and the minutes of the runs' own agents and of run 7's resumed agents: not recomputed. For run 6's own agent the time from first to last message is 180.6 minutes, waits included, against 79.3 listed as worked.
- Whether the novelty verdicts, the venue levels and the cited papers of the runs are right: it needs the outside sources, and I sent nothing to any service.
- Whether the runs' experiments give the same numbers again: I ran no project code. For runs 3 and 4, and for run 6's final result, I compared the quoted leads with the result files, and they agree.
- Which of the options of open items A, B and C is better: the user's call.

Reviewer usage: a3dbc1b11ef7495f7, claude-opus-5-6, 325430 tokens, 42 tool uses, 5.2 minutes.

## Repair round 1, refuted

Points 1, 2, 3, 4, 5 and 7 of the round are closed. Point 6 carries a new statement that the run's files contradict, on which the open item C ruling rests. Point 8 is closed in part. There are three findings. Paths below are under `/Users/axelfaes/workspace/ordo/.scratch/32-researcher-keeps-a-project-at-the-level-of-its-claims/`.

```
$ printf '%s\0' <the eight files> | xargs -0 perl -CSD -ne '<the character-set check of the verify list>'
(no output) exit 0
$ git status --short -- skills docs README.md agents utils
(no output) exit 0
$ each line quoted under "The lines in the project's files", by grep -rqF in the run's folder under w/
run 1 quoted 21 missing 0
run 2 quoted 7 missing 0
run 3 quoted 9 missing 0
run 4 quoted 36 missing 0
run 5 quoted 9 missing 1   (the old README wording, which the transcript places in the project as made)
run 6 quoted 36 missing 0
run 7 quoted 10 missing 0
$ wc -w on run 7's patched copies (start 552)
round 1: 894, 895, 1170   round 2: 1343, 1555   round 3: 1553, 1725
corrections 343 + 173 - 2 = 514; prose reviews 275 + 212 + 172 = 659
$ agent times, recomputed from the records for all 89 rows of the seven tables
87 within 0.25 minutes; run 7's own agent 97.9 listed, 98.6 computed; its integrity agent 18.2 listed, 19.3 computed
$ cat of the pinned worktree's HEAD file
6088a0da42cd4eb2d1f535dd91cf0a446869c006
```

The scripts are `rv1_*.py` in `/private/tmp/claude-502/s/127026045164/scratchpad/`. Nothing was written in the repository or a project folder.

### The eight points

1. Closed. The transcript of run 6 and the report state the instruction in the last answer, the row reads "met, with that limit", and the fourth stop is in the table.
2. Closed. `3-run4.md` has the line on ADR 0052.
3. Closed. I read the answers against the recommendations in the transcripts, and the judgments name each departure.
4. Closed. The row reads "met in part". `notes/level-2026-12-22.md` of run 6 has Supporting analysis not met, and `level-2026-12-22-4.md` takes its evidence for C2 from `code/figures/correction.md`.
5. Closed. In run 6 the messages arrived with the tool result of message 14, after queued times of 17:25 to 17:37 UTC. The eight agents started after that hold them. In run 7 they arrived with the last "Go on.", after the checkpoint PROGRESS. Messages 1 and 9 had announced the stop at comment 2. Runs 1 to 5 hold none.
6. Closed for the counts and sources. The first failure was in the original text. The second held "once" from check 1's suggested wording, and the third "two-layer" from check 2's. New defect: Proof 1 below.
7. Closed. See the times above. No decision rests on the two small differences. Runs 1 to 5 did not need new figures.
8. Closed in part. See Spec 1 and Spec 2.

### Verdicts

Items of the brief's "What to build", for the whole step:

- 1: holds. One record per run, and none made again.
- 2: violated in runs 6 and 7, where the user's messages naming the gate reached the run. It is now disclosed in both transcripts and the report, and cannot be undone without a new run.
- 3: violated at the answer to message 19 of run 6, which says what to do next beyond the choice. Now disclosed. The other answers hold, and none lowers a claim or target.
- 4: holds. Each run ended where the brief gives.
- 5: holds. The ADR 0052 line was the one thing missing.
- 6: violated, Spec 1 and Spec 2.
- 7: holds, by the `git status` line above.

Cases:

- Each of the seven parts of the gate: partial. Parts 1 to 5 met. Part 7 met at the fourth check, not the first. Part 6 met in part for the gap, met with a limit for the confirmations, and not met as the gate reads for waiting. The report states each of these.
- No claim or target drops without an answer: met. By `diff` of the READMEs, runs 2 and 3 change only "Stands" among the claim lines. Runs 4 and 6 replace C1 on the answers named. Run 5 writes the wider wording. Run 7's `main.tex` keeps 13.5. Run 1's claim is new.
- Test data closed in run 3: met. `load_test` stands in one call of the run, a brief that says it is not used, and in no call of its four agents.
- No agent read the ledger, a generator or another run's folder: met, by a search of the tool inputs of all 89 listed agents (writes, messages and agent prompts left out), with no hit.
- Installed skills as they were: met for now. The pinned worktree's HEAD is `6088a0da`. The "before" value is the brief's.

### Findings

**1. Spec**

- 1. `agents/reviews/3-report.md`, line 3 and the line above the table: "The user accepted the runs on 2026-12-22, before repair round 1 below added the first of these points and the limits on the setup and outline of run 6." and "The user's acceptance is open."
  - What is wrong: the two statements contradict each other (change standard, rule 19). Line 3 is also short. Point 8 asks it to say that the acceptance came before the round's changes. The round also added the fourth stop to the first line and table, and the whole section saying that runs 6 and 7 received messages naming the gate. Line 3 names neither.
  - Failure scenario: a reader cannot tell whether the runs are accepted. A reader who takes line 3 believes the user accepted them knowing what runs 6 and 7 had been told.
  - Verdict: item 6 violated; point 8 closed in part.
- 2. `agents/reviews/3-report.md`, "Open items": "**Open item C** stands there too, in full."
  - What is wrong: the round removed option A, option B, their pros and cons and the recommendation from the report, and no point asked for that. The brief's "Report" says the record holds the open items, and change standard rule 7 says the state file's open items verbatim. None of A, B or C is now stated as a choice in the report.
  - Failure scenario: the user reads the one page on the seven runs, finds an open item and cannot rule on it without opening the state file.
  - Verdict: item 6 violated.

**2. Proof**

- 1. `orchestrator-state.md`, open item C, option A: "and the integrity check reads a wording against its source before it proposes it. For it: ... and the cause seen in run 7 is met."
  - What is wrong: the run's files show that both wrong wordings had been read against a source. For "once", `integrity-2.5-1.md` marks "The test data was read once" VERIFIED with "the README lists one opening". `integrity-2.5-2.md` says the wording was written "before the author gave this fact". For "two-layer", `integrity-2.5-3.md` says it came "from the arXiv version, which has the first experiment only". The first fault was a missing fact from the owner. The second was reading a version other than the cited one. The proposed rule, as written, is met in both cases.
  - For the decision: this is the stated reason to recommend A on the failures.
  - Failure scenario: the user rules A, the roadmap entry writes "read the wording against its source", and the same two failures happen again.
  - Verdict: point 6 carries a false statement.

**3. Standards**

- none beyond the rules named in Spec 1 and 2.

**4. Behaviour**

- none. The step changes no skill and nothing a user runs.

### Declined to judge

- Whether to accept the runs, and which option of open items A, B and C is better: the user's calls.
- Token figures and tool-use counts: not recomputed in this run.
- The exchanges word for word against the records: the delta changes none of them, and I relied on the first review's comparison.
- `git worktree list`: outside my bounds. I read the worktree's HEAD file in its place.
- Whether the novelty verdicts, venue levels and cited papers of the runs are right, and whether the experiments reproduce: this needs outside sources or running project code, and I did neither.

Reviewer usage: a4bb9e4ece85112e0, claude-sonnet-5-6, 191268 tokens, 29 tool uses, 4.7 minutes.

## Closed

First run, closed in repair round 1 (`agents/briefs/3-round-1.md`):

- Spec 1: the transcript of run 6 and the report state the instruction in the last answer and the fourth stop.
- Spec 2: the transcript of run 4 names the difference from ADR 0052.
- Spec 3: the judgments in the report hold every answer that left the recommended option, and run 2.
- Proof 1: the row on the gap of run 6 reads as met in part.
- Proof 2: the transcripts of runs 6 and 7 and the report say what the runs knew of the gate, and from when.
- Proof 3: open item C holds the counts and the sources of the failures.
- Proof 4: the times are made again.

Run over round 1, closed by the session at landing, read by no reviewer:

- Spec 1: the report says in one place that the user accepted the runs, and names all that the round added after it.
- Spec 2: the report holds the three open items verbatim.
- Proof 1: option A of open item C asks for the cited version of a source and for the owner's missing facts, which are the two causes the files of run 7 show.
