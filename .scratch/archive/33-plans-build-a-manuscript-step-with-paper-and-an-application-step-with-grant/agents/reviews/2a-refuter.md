# Step 2a refuter report (on /Users/axelfaes/workspace/ordo/.agents/worktrees/33-plans-build-a-manuscript-step-with-paper-and-an-application-step-with-grant-2a, base 853af119)

"The page" is `skills/orchestration/plan-orchestration/references/paper-and-grant-steps.md`.

## Verification (rerun by the reviewer)

```
1. the character-set command over the page: printed nothing; exit 0
2. git diff --numstat
5<tab>1<tab>skills/orchestration/plan-orchestration/references/paper-and-grant-steps.md
3. git diff -- skills/orchestration/plan-orchestration/SKILL.md: printed nothing
4. each new or changed sentence read against skill-layout.md and the prose standard: Standards 1

The premises and the report's figures, on the page at the base (git show 853af119:<the page>)
wc -l: 382
96:These rules hold for each of them:
102:- A run has ended once its last stop is answered, the reply to a closing review includ...
215:| The reply to the closing review | Every finding but those whose fix changes what a c...
242:| The writing findings | As the row "The reply to the closing review" of `paper` | Nev...
plan-orchestration metadata.version: "11.0.0"
git status --short: the page modified, 2a-report.md untracked, nothing else
```

The report shows the output of a grep of "the key terms" without its command, so that listing was not rerun as such. I searched `skills/orchestration`, `skills/ordo`, `docs/glossary.md` and `docs/dev` with my own pattern (`before the call|after the call|next run|run before|answers file|closing review`). I also read the page whole. No sentence contradicts the new rules, which is what the report concludes.

## Verdicts

Items of the brief's "What to build", in its numbering:

- 1: holds. The row leaves out a finding whose fix changes "any text or paragraph break that the brief keeps as it is", and leaves it out whole when the fix reaches other text too. The three earlier kinds stay, the answer is still given "By their numbers", and the other cells and the `grant` row are unchanged. The form of the cell is Standards 1.
- 2: holds. "The next run of a step starts only once the run before it has ended." stands right after the bullet that defines "ended". Behaviour 1 names a run that can never meet that definition. The brief fixed the definition, so the item is met as written.
- 3: holds. The parent bullet and its two sub-bullets bar the run folder, any file in it and an early answers entry. The input file and its copy, the key `run` with `no folder yet`, the copy before a run and a reply typed in another session are not touched by them.

Cases of the brief's "Cases", each by reading the finished page:

- 1: met, `1`. Findings 3 to 6 fall under the claim and result kinds, 2 and 7 change kept text, 8 changes kept paragraph breaks, and 9 reaches kept text and is left out whole. Finding 1 changes a sentence the revision wrote.
- 2: met, `1, 2, 7, 8, 9`. The brief keeps no text, so only 3 to 6 are left out.
- 3: met, left out by "paragraph break that the brief keeps as it is".
- 4: met, `1`. "The writing findings" points at the changed row.
- 5: met. The closing message stands in no report, so the build has not ended and the further run may not start.
- 6: met. The folder and the copied `config.md` come "only after the call", and the round has not reached the stop the entry names.
- 7: met. None of the four things is a run folder, a file in one or an answers entry.
- 8: met. The run reached that stop in its earlier start, and "The answers", "A stop that waits", still has the reply written before the restart.

The places the dispatch asked to have checked against the new rules:

- **A call made again after a failed script or a refusal.** No contradiction. The page calls it "the same run started again", so it is not "the next run".
- **A run cut off and started again.** No contradiction. Its entries are for stops reached "in an earlier" start, and the new start makes its own folder after the call.
- **A step prepared again.** No contradiction. Its first run follows a landing, which comes after the earlier runs ended.
- **The folder moved after a run, and the character fixes in it.** Both come after the call.
- **The questions answered in the brief.** They stand in the brief. The answers file gets its entry when the run reaches the stop.
- **The conversion run.** It already comes "once the last run that changes the text has ended", which agrees with the new rule.
- **A deliverable in the run folder.** Each later run names the deliverable of the run before, which has then ended.
- **`plan-orchestration`, "Resuming, and handing the plan over".** `ended` there also means that the closing message stands in the report.
- **`refute`, "The four headings".** An answered finding of a closing review is still no "change no item asks for".
- **`spec`, `land`, `paper`, `grant` and the glossary's entries on the run, the run folder and the answers file.** Nothing in them is made false.
- **ADR 0068.** The diff contradicts no sentence of its decision.

## 1. Spec

None.

## 2. Proof

None.

## 3. Standards

- 1. The page, "The stops of `paper`", row "The reply to the closing review": "By their numbers, every finding but those whose fix changes what a claim says, a result number, what a citation supports, or any text or paragraph break that the brief keeps as it is. Such a finding is left out whole, also when its fix changes other text too"
  - What is wrong: `docs/dev/skill-layout.md`, "Lists and tables", says "A cell holds a phrase or a sentence; a rule that needs more than a cell goes in a list and the table points at it." The cell holds two sentences, and "also ... too" says one thing twice. The report names the departure and says that the brief wants the answer in the row. The answer fits the row as one sentence, for example with the whole-finding limit as a clause of the exception. The list under the table also has a bullet on this reply that could hold the limit. The report is right that other rows hold two sentences, but that does not lift the rule.
  - Failure scenario: a reader of the list under the table meets "The reply to a closing review names the findings by number" there, and the rule on what is left out only in the cell. A later change to one can miss the other. I found no input for which the present wording gives a wrong reply, so this is a small fix of form.
  - Verdict: none changed.

## 4. Behaviour

- 1. The page, "A run": "The next run of a step starts only once the run before it has ended."
  - What is wrong: the page's meaning of "ended" needs the closing message in the report, and one kind of run stops for good without printing one. In `paper`, Steps 10, exit 4 or exit 1 of the patch script is the stop "A script failed", and its row in "Stops" resumes only by "The cause put right, then `/paper` again". The page's own row makes the call again once and then waits for the user. Before this change nothing held the next run back. Now it is barred, and the page has no sentence for such a run. The report does not state this effect.
  - Failure scenario: the `/paper edit` run of round 1 fails twice on `apply_tex_patch.py`. The user replies: leave that finding, and go on with round 2. Round 1 has no closing message, so read literally it never ends. The session either holds the step although the user has ruled, or writes a closing message the skill never gave so that it can set `ended`.
  - A fix inside "A run": say when a run that the user gives up at a stop has ended, for example once that ruling and the skill's last output stand in the report.
  - The brief fixed the sense of "ended", so this is a gap in the brief and not a departure by the builder. The orchestrator decides whether it is small enough for landing.
  - Verdict: none changed; item 2 and case 5 hold as the brief states them.

## Declined to judge

- The grep listing in the builder's report, as printed: the report does not give its command. The conclusion drawn from it was checked by my own search and reading.
- The plan's whole verify list: it runs once, at landing on main.
- How a session behaves in a real run under the new sentences: a reading cannot settle it. A run of `/plan-orchestration` on a scratch repository would.

Reviewer usage: a1ef6487a5224697f, claude-opus-5-6, 154504 tokens, 22 tool uses, 1.9 minutes

## Closed

1. Standards 1 (two sentences in the cell): fixed at landing. The answer is one sentence, with "in whole or in part" in place of the second sentence.
2. Behaviour 1 (a run that the user gives up never ends): fixed at landing by one bullet in "A run", which says when such a run has ended.
