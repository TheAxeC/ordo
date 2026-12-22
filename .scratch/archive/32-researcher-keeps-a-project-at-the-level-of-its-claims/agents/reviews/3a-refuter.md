# Refuter report: step 3a

Usage: a886f3cab3021bb44, claude-opus-5-6, 202318 tokens, 23 tool uses, 2 min 37 s

## Verification lines

1. `git diff --numstat 808b43c3`: 14 added plus 5 removed = 19, below 20.
```
3<tab>2<tab>skills/academic/researcher/SKILL.md
3<tab>1<tab>skills/academic/researcher/agents/integrity_verification_agent.md
7<tab>1<tab>skills/academic/researcher/references/integrity_check.md
1<tab>1<tab>skills/academic/researcher/references/unattended.md
```
2. The brief's character check over the four files printed nothing and gave `exit 0`.
3. Cases: read below.

`git status --short` shows the four files modified and `3a-report.md` untracked, nothing else. The report's numbers and its "Open items: None." (state file line 59) reproduce.

Paths below are under `skills/academic/researcher/` unless they start elsewhere.

## Item verdicts

1. The sketch in the project folder: **holds**. `SKILL.md:281` counts the sketch file "that this call or a progress file names". `SKILL.md:222` records its path. `full` item 3 and the Stops row need no change. The rule for a continued interview is in the wrong item (Standards 3).
2. What a correction round changes: **holds as dictated**. The evidence is `references/integrity_check.md:49` and `:51`, and `agents/integrity_verification_agent.md:546`. Two gaps in its reach are Spec 2 and Spec 3.
3. The prose review, once: **holds as dictated**, `references/integrity_check.md:54` to `:57`. It names no file and has no Stops row (builder's points 2 and 3).
4. What a proposed wording rests on: **holds**. The evidence is `agents/integrity_verification_agent.md:556`, `references/integrity_check.md:46` and `references/unattended.md:294`. `unattended.md:178` contradicts it (builder's point 1).
5. The version: **holds against the brief** (4.0.1), but it breaks the layout page (Standards 1).

## Case verdicts

1. **Met.** `full` item 2 runs `idea`. "research" item 1 then finds the README, `notes/` and the sketch the call names, so it is a new project and goes to item 3, then Frame.
2. **Met.** The progress file names the sketch.
3. **Met.** A script is on no list, so "Any other folder" applies.
4. **Partial.** No `/writing` runs, and the two passages and changed citations are checked. When result files are declared, the results check of `/paper revision` can still change a third passage (Spec 3).
5. **Met.** One `/writing` run, and the done line needs each changed passage checked.
6. **Met.** `:54` needs a correction round to have run.
7. **Met.** `:56` puts it back through `/paper revision`, with no further round or prose review.
8. **Met.** `integrity_verification_agent.md:556`.
9. **Partial.** The record asks and proposes nothing, and the row at `unattended.md:294` waits. `unattended.md:178` still says a FAIL goes on without waiting.

## Spec

**Spec 1. The diff changes a copied check with no record, against ADR 0052.**
- Place: `references/integrity_check.md:54-56`, `agents/integrity_verification_agent.md:546`.
- ADR 0052, Decision: "The copy differs from the source only in these points". No point of its list is a prose review after the check or a re-check of changed citations.
- ADR 0052, Consequences: "A later change to the copied stages, checks or stops contradicts this record and needs a record that supersedes it, with the run that showed the copy falling short."
- The brief cites ADR 0052 only for the call of `/paper revision`, so the clash was not raised. The path list holds no ADR.
- Failure: a later comparison of the copy with its source finds two differences with no record, and a later session removes them as drift.
- Fix: a new ADR that supersedes 0052 in its list of differences and names run 7 of step 3. ADR 0052's Status line gains the pointer, and `docs/adr/README.md` the row. Text of the added difference: "a correction round changes only the passages its corrections name, the integrity agent also checks each citation the round added or changed, and after the last round of a stage one `/writing` review runs, whose changes the integrity agent checks;". This is for the orchestrator, since the brief gives no authority for it.

**Spec 2. A round that starts from a failure-mode flag does not clearly get the three "no" answers.**
- Place: `references/integrity_check.md:49`, "the session answers the rows ... of that call with no". "That call" is the call on `corrections-<stage>-<n>.md` at `:48`.
- A confirmed flag makes its own call at `:36`, on `failure-modes-<stage>-<n>.md`, "as a correction round (item 6)".
- Failure: a flag is confirmed, Closing review keeps its default yes, and `/writing` reviews the whole manuscript inside the round.
- Fix at `:49`: replace "of that call with no" by "of each `/paper revision` call of a correction round, that of item 5 included, with no".

**Spec 3. The three rows do not keep a round to its named passages.**
- Place: `references/integrity_check.md:49`, "The round changes only the passages its corrections name, so ...".
- The `paper` skill's `SKILL.md`, Steps 12: "The results check runs in full, revision and citation-check, whatever the row Claim check says", and the draft writer then patches each `R<m>` issue.
- Failure: the session names the result files, as `/paper revision` asks. The results check rewrites a third sentence, and the integrity agent re-reads only the corrected items and changed citations, so that sentence is unchecked.
- The gap comes from the brief, which names three rows only.
- Smallest fix, at the end of `:49`: ", and answers "none" where that call asks for the result files and the code, since Phase C of the integrity agent reads the numbers". This adds an answer the brief does not give, so it is the orchestrator's choice.

The diff is under the 20-line limit.

## Proof

None.

## Standards

**Standards 1. The version is raised a second time in one plan.**
- Place: `SKILL.md:5`, `version: "4.0.1"`.
- `docs/dev/skill-layout.md`, "Frontmatter": "A plan that changes a skill raises one part of its `metadata.version` once". Plan 32's step 1 booking already gives "`researcher` 4.0.0".
- The same section keeps the patch part for "when only the wording changes and every run behaves as before", and here runs behave differently.
- Failure: the version history shows a wording-only release for a change of behaviour.
- Fix: `version: "4.0.0"`, which also frees two lines. The brief dictates 4.0.1, so the orchestrator decides.

**Standards 2. Sentences elsewhere that the diff makes false** (`docs/dev/change-standard.md`, rules 14 and 19).
- a. `references/checkpoints.md:51`: "`integrity` only shows such a wording, since it changes no manuscript that passed its check." After a round, `integrity` now changes the passed manuscript through the prose review. Fix: "`integrity` only shows such a wording, since after its check has passed it changes the manuscript only for the prose review of `references/integrity_check.md` 6."
- b. `SKILL.md:145` and `:148`: the caps list "3 correction rounds at each integrity check" and no prose review. `checkpoints.md` says a run over the worst case reports that "a loop the caps do not cover is running". Failure: a normal run triggers that message. Fix, in both lines after "3 correction rounds at each integrity check": ", one prose review after them with at most two `/paper revision` runs".
- c. `references/unattended.md:199`: "A row of a configuration that the approval does not settle takes the default `paper` gives it". The default is yes for all three rows. The builder's "under every setting" at `integrity_check.md:49` states the opposite and leaves this sentence as it is. Failure: an unattended session answers `paper`'s questions from this page and runs `/writing` in each round. Fix: add after "gives it": ", except the three rows `references/integrity_check.md` 6 answers with no".
- d. `examples/integrity_failure_recovery.md`, a worked run the session reads before its first stage: a PASS in Round 2 goes straight to the checkpoint, with no prose review. Its Key Takeaway 4 says "Round 2 only re-checks the 9 corrected items". Fix, after that sentence: "It also checks each citation the round changed. One `/writing` review follows the last round, and the passages it changes are checked before the checkpoint (`references/integrity_check.md` 6)."

**Standards 3. A rule stands in an item that its case skips** (`docs/dev/skill-layout.md`, "Where a rule goes": "A rule that says what to do at one point of the work goes in that step's item").
- Place: `SKILL.md:222`, "an interview continued, which skips this item, adds that path to the progress file it continues". `SKILL.md:207` says "An interview continued skips items 2 and 3."
- Failure: a session that continues an interview goes from item 1 to item 4 and never applies item 3. The path is not recorded, and a later `/researcher research` stops at "A project underway".
- Fix, `:207`: "An interview continued skips items 2 and 3, and adds the path of the call's `<sketch file>`, when the call gave one, to the progress file it continues." And `:222`: "The progress file also holds the path of the `<sketch file>`, when the call gave one."

No private file, project or person is named in the changed files.

## Behaviour

None. The report's table lists each visible change I found.

## The builder's three points

**1. `references/unattended.md`, "The checkpoints": real.** Line 178 says "A FAIL runs its correction round without waiting", and the row at `:294` now waits for a fact. Failure: the session follows the section, no answer exists, and the sentence goes uncorrected into the round.
- Fix at `:178`, first sentence: "A FAIL runs its correction round without waiting, except where its row in "The stops of `researcher`" waits."

**2. No named place for the files: real, and more than a naming gap.** `/writing` writes no report file (its Steps 9: "Write no file outside the temporary folder"), so `/paper revision` has no comments file to take. `SKILL.md`, Rules, requires "its comments as a file of the run folder". A new session cannot find an unnamed copy to compare with.
- Fix at `integrity_check.md:54`: "keep a copy of the manuscript as checked in `checked-<stage>/` of the run folder and invoke ...".
- Fix at `:55`: "Write the findings the user picks, each with its number and text, to `prose-<stage>.md` in the run folder and send that file to `/paper revision` as its comments, ...".
- Fix at `:56`: "Resume the integrity agent to check each passage that differs from the copy, write its record to `prose-check-<stage>.md`, and put a passage that fails back to its checked wording through `/paper revision`, with that wording in `prose-restore-<stage>.md` as its comments, ...".
- Fix at `SKILL.md:1121`, after "each `corrections-<stage>-<n>.md`,": "`checked-<stage>/`, `prose-<stage>.md`, `prose-check-<stage>.md` and `prose-restore-<stage>.md` when a prose review followed a correction round,".

**3. No Stops row for the pick: real.** `docs/dev/skill-layout.md` makes Stops the table of every stop, and the pick waits on the user. Without a row, nothing says what is shown or which reply resumes the run.
- Fix, a row in `SKILL.md`, Stops, after "The third correction round failed": `| The pick of the prose findings | The one prose review after the correction rounds of a stage has ended (references/integrity_check.md 6) | The numbered report of /writing, whole | The user's one-line reply, all, all but 3, 7, 2, 5 or none, and the findings named go to /paper revision |`, with the paths and commands in backticks.
- No new unattended row is needed, since `integrity_check.md:55` names the row that answers it.

**Line count.** Standards 1 brings the diff to 17 lines, and builder's point 1 then brings it to 19. The other fixes pass 20, so taking them all means lifting the brief's limit.

## Declined to judge

- The plan's whole verify list: the brief leaves it to landing.
- Whether the text works in a real run: no run was made, by ruling. The cases are judged by reading.
- The calls of `/paper revision` for a compliance backfill and a disclosure addendum (`integrity_check.md` item 5) keep Closing review at yes. They are not correction rounds, so they lie outside the brief.
- The version before this plan: read from the plan's booking, not from git, since only three git commands were allowed.
- ADRs other than 0023, 0024, 0031, 0052, 0053, 0054, 0065 and 0066 were not read in full. Of 0023, 0031, 0053 and 0065 I read only the lines a search returned.

## Closed

Every finding and the three points of the builder are fixed at landing:

1. The version stays 4.0.0, since the plan raises it once (Standards 1).
2. A round that starts from a failure-mode flag gets the same answers (Spec 2).
3. The results check of `/paper revision` does not run in a round (Spec 3).
4. The path of a sketch in a continued interview is recorded where that interview starts (Standards 3).
5. `references/checkpoints.md`, `references/unattended.md`, the two lists of caps in `SKILL.md` and `examples/integrity_failure_recovery.md` say what the check now does (Standards 2, and the builder's point 1).
6. The files of the prose review have names in the run folder, and the user's pick has its row in Stops (the builder's points 2 and 3).
7. ADR 0067, proposed, records the change and supersedes ADR 0052 in its list of differences (Spec 1). It carries out the ruling "The two small fixes".
