# Manuscript steps and application steps

A manuscript step is a step whose executor is `paper`, and an application step one whose executor is `grant`, as `SKILL.md`, Steps 4, "Choice", gives the executor. Read this page when `/plan` drafts such a step, when a ruling adds or rewrites its line, and at each point from its `/spec` to its `/land` where a plan skill names a section below.

These words have one sense on this page:

- **The skill.** `paper` or `grant`, whichever is the step's executor.
- **The session.** The orchestrating session or, for a step run by hand, the user's session.
- **The text.** Every file a run writes outside its run folder, such as the manuscript or the application, its `.bib`, a response letter, a converted file and `grant-fields.md`. The deliverable of a mode that leaves it in its run folder is part of the text too ("A deliverable in the run folder").
- **The main text.** The main `.tex` of the manuscript or the application, the files it brings in and its `.bib`.

## The step line and the call

- The step's line names exactly one call: `call:` followed by the command in code.
- The call stands before the step's check, as in this line, which is made up:

  ```
  - 3 the introduction revised for the coauthors' comments; call: `/paper revision paper/main.tex paper/comments.md`; the check: each comment is answered in the introduction (1 commit) (approved)
  ```

- Each path of the call is relative to the repository root.
- The step holds no work other than its text. A script, a figure's data or a page of documentation is a step of its own.
- A step holds the text of a manuscript or the text of an application, never both.
- Two modes on one text are two steps.
- The mode is one whose output is the step's deliverable.
- A mode that writes only a review, a parse or a check is the call of no step. Such modes are `draft-review`, `revision-coach` and `rebuttal-audit` of `paper`, and `review` and `check` of `grant`.

`/spec` checks the line with its premises, before the brief is written:

- The mode stands in the skill's Quick start with the arguments the call gives.
- Each file and folder the call reads exists at main's head: `git cat-file -e HEAD:<path>` exits 0. The bullet on a comments file, an edits file or a material file below gives the exception.
- No file of the manuscript or the application that the run would read or change is missing at main's head or has an uncommitted change. For each of these files `git cat-file -e HEAD:<path>` exits 0 and `git status --short -- <path>` prints nothing:
  - the main `.tex`, also one that already stands in the folder a drafting mode writes to;
  - every file it inputs or includes;
  - its figures;
  - its `.bib`;
  - for an application, also `grant-fields.md` when it stands and every file of `grant-config/`.
- A comments file, an edits file or a material file that is not committed, or that has an uncommitted change, is no stop, also in the folder of the manuscript or the application.
  - Its words are copied, word for word, into the input file of the `spec` skill's "Steps / The brief of a manuscript or an application step".
  - A file that cannot stand there, such as a PDF, is named in the brief by its absolute path and is only read.

Each of these is the `spec` skill's stop "A call that cannot be made", which proposes the split or the corrected call:

- a line for manuscript or application text with no call;
- a line with two calls;
- a line that mixes such text with other work, or holds text of both kinds;
- a call the skill does not take, or whose mode writes only a review, a parse or a check;
- a call that reads a file or a folder that does not exist;
- a file of the manuscript or the application, as listed above, that is not committed or has an uncommitted change.

The user's ruling resumes that stop. Under `self_rule: on` it is closed as `references/self-rule.md`, "Closing an open item", closes an item outside the six kinds.

### A deliverable in the run folder

Three modes of `paper` leave their deliverable in their run folder and are calls of a step all the same:

| Mode | Its deliverable | Where its intake takes the input file |
|---|---|---|
| `lit-review` | `review.md` and `refs.bib` | The row Existing Materials, asked as existing materials |
| `outline-only` | `outline.md`, with its evidence map | The row Existing Materials, asked as existing materials |
| `plan` | `chapter-plan.md` and `insights.md` | The second question of the plan interview, Materials |

- The deliverable is part of the text, and `/refute` holds it to the standard the brief names. The other files of the run folder are records.
- Every run after the build is the step's own call.
  - Its input file holds the findings and names the path of the deliverable of the run before.
  - The input file is given among the materials at the intake, and the direction the session writes for each role that writes the deliverable names it.
- Each run writes a whole new deliverable in its own run folder. The report names the run folder whose deliverable is the step's, the last run's, and the earlier ones are records.
- A small finding in such a deliverable is raised to the user, since neither `/paper edit` nor `/paper revision` changes the file.
- In `plan` every question of the mentor waits for the user, under self-rule too, in the build and in every later run.

## The questions before the build

`/spec` settles these questions before it writes the brief. They are the ones the mode asks at its stops "The session's questions", "The intake confirmation", "The intake" and "Which config", read from the mode's items and its intake page.

- For each question the session looks for the answer in the call, the project's files, the rulings and the step's answers file ("The answers").
- A question that a ruling of the user or the answers file settles is not asked again.
- **Self-rule off.** The session puts every other question to the user in one stop, the `spec` skill's "The questions of the call".
  - Each question stands there with the answer found and where it was found, or with the mode's default.
  - The stop also asks whether the run may replace a text that no run of the step wrote, when it would and nothing asks for it ("The answers", "a replacement that was asked for").
  - The user's ruling gives the answers.
  - A run that leaves no such question, and that would replace no text unasked, raises no stop.
- **Self-rule on.** The session takes the answer found, or else the mode's default.
  - The same stop is raised only for a fact that nothing holds and that no default can stand for, such as an author's affiliation.
  - That stop waits for the user, as `references/self-rule.md`, "The six kinds left open", says.

## A run

A run is one call of the skill, from its invocation to its end. A step has these runs:

- the build;
- at most one further run ("An item left unbuilt");
- one run per repair round ("The repair round");
- at most one run for the small fixes ("The small fix");
- at most one conversion run ("The conversion run").

These rules hold for each of them:

- The skill is invoked through the runner for each run, with the call the brief or the section on that run gives.
- The step's worktree is the folder the session runs in while it makes the call and while the run goes on, so that every output falls inside the worktree. "The run folder" says what is done when the skill places its records beside the worktree.
- Every input file the session wrote for a run is copied to the same path in the worktree's copy of the ledger before the call, and the call names that copy.
- The text of the step is changed only by a run, in the worktree and on main. The session and every agent the orchestrator starts leave it as the run wrote it.
- A run has ended once its last stop is answered, the reply to a closing review included, and its closing message stands in the report ("The report").
- A run that the user gives up at a stop gets no closing message from the skill. The user's reply and the skill's last output stand in the report in its place.
- The next run of a step starts only once the run before it has ended.
- The call of a run comes before its run folder and its entries in the answers file:
  - The session makes the run folder and writes files into it only after the call.
  - The session writes an entry in the answers file only for a stop that the run has reached, in this start of the run or in an earlier one.

### Runs beside other work

- Two steps that change one manuscript or one application never run at once. The later one waits until the earlier one lands.
- The session works one run at a time. A run that waits for the user is not the one being worked.
- The reply to a waiting run is given to it when the run being worked waits or ends.
- A step whose entry says that its run waits does not count toward `workers_at_once`. Its brief's paths are still compared.
- A run that goes on after its reply needs no free slot, since it is no dispatch. Its step counts again from then on.
- While the skill's agents run, the session may do the work for other steps that `SKILL.md`, Steps 5, lists.
- During a landing, from its cherry-pick to its commit, the session applies no patch of a run, starts no agent of one and gives no answer to one.

### The key `run`

The dispatch entry of the step has the key `run`, which the session writes on disk at each change. Its value names three things, as in the made-up `run: the build, paper-runs/revision-2031-03-05, working`:

- which run it is: `the build`, `the further run`, `round <n>`, `the small fix` or `the conversion`;
- its run folder, as a path in the worktree, as an absolute path while it stands beside the worktree, or `no folder yet` before the skill has made it;
- its state: `working`, `waiting` while a stop waits for the user, or `ended`.

### The copy before a run

Before each run on text that differs from the base, the session copies the changed files aside, as `SKILL.md`, Steps 8, "Before the resume", snapshots a step's change for a round.

- The first run of a step prepared again with its patch is such a run.
- The folder is `<worktree_root>/<slug>-<step>-before-run/`, with its `files.txt`.
- It takes the place of the copy made before the run before it.
- A round's run gets this copy beside the round's own snapshot.

### A run that was cut off

A run that a later session finds `working` or `waiting` was cut off, and it is started again:

1. Put each file of the text back to the copy made before that run, or to the base when there is no copy.
   - `git status --porcelain --untracked-files=all`, run from inside the worktree, lists the changed paths.
   - A path that `files.txt` lists takes the copy's file, or is deleted when `files.txt` lists it as deleted.
   - Any other tracked path takes the base's text: `git restore --source=<base> --staged --worktree -- <path>`.
   - Any other untracked path is deleted.
   - The ledger root and every run folder are left as they are, the cut-off run's folder included.
2. Make the same call again. It makes a run folder of its own.
3. Answer each stop that the answers file answers for this run ("The answers") from that file.
   - Where the stop shows a text that the answer approved, such as an outline, the text approved is given with the answer. It stands in the cut-off run's folder.
   - A stop that asks what the file does not answer, such as other findings of a closing review, is a new stop.
4. Tie the open item that the cut-off run booked to the run started again. The item stays open.
   - When the run meets that stop, the item is brought up to date in place, and no second one is booked.
   - When the run ends without meeting it, the item moves to the Closed items with that reason.
   - A reply of the user that arrived before the restart is given at that stop only when the stop asks the same thing about the same text.

A run that ended on a failed script is started again the same way ("The stops of `paper`").

## The answers

- Each answer given at a stop of a run is written to `agents/briefs/<step>-answers.md` in the main ledger the moment it is given.
  - Each entry names the run it was given in, by its name in the key `run` and its run folder.
  - It holds the stop, what the stop asked, the answer, who gave it and why.
  - The next resume point carries the file.
- **How long an answer holds.** An answer to one of the mode's questions, those of "The questions before the build", holds for every later run of the step.
  - Any other answer holds only for its run and for that run started again.
  - A run of the step prepared again is another run than the one of the same name before it.
- **Self-rule off.** Each stop of a run that the brief or the answers file does not answer goes to the user as the skill shows it, word for word, with the skill's own reply form.
- **Self-rule on.** The session answers each stop by the tables below. A stop they leave to the user goes to the user the same way.
- **A stop that waits.** It is the stop "A stop of `paper` or `grant` that waits" of `SKILL.md`, "Stops".
  - It is booked as an open item, and the run's state becomes `waiting`.
  - It holds only its step, and the loop goes on with other steps.
  - Its open item stays open for the user under self-rule too, as `references/self-rule.md`, "The six kinds left open", says.
  - The user's reply is given to the skill, and the run goes on.
  - The open item then moves to the Closed items with the reply.
  - A reply typed in a session other than the run's is written to the answers file, and the run is started again as "A run that was cut off" says, whose item 4 says when the reply is given.
- **An answer that chose between different texts.** The last column of the tables marks the stops it is given at. Under self-rule it is also closed as `references/self-rule.md`, "Closing an open item", says, so that it has its Rulings bullet and its choice in the choices file.
  - Every other answer takes the one course that the brief, the files or the table gives. It is no open item, and it is written to the answers file alone.
- **The counts.** A stop raised by the skill during a run, and an answer closed under self-rule, count toward neither the two stops of the `spec` skill's "Steps / A stop" 3 nor `references/self-rule.md`, "The counts".

Under self-rule a stop waits for the user in these cases. They bind every row of the tables below, and they decide a stop that no row covers:

- a fact only the user has is missing;
- a claim would be dropped or weakened, other than one the user listed under Claims not to make;
- a Critical review issue is left;
- a funder config needs approval;
- a text that the step's runs did not write would be replaced, a whole file or a section or form field of one, unless the replacement was asked for;
- a stop comes back after its one retry.

What counts as a replacement, and as one that was asked for:

- A replacement that was asked for is one for which the brief quotes a ruling of the user or a sentence of the step's line that asks for it.
- A change that a call of `edit`, `revision` or `revise` makes to the text it is given is no replacement, since changing that text is what the call is for.

A stop that no row covers and that meets none of these cases is answered with the option that the brief asks for.

## The stops of `paper`

The rows follow the table "Stops" of the `paper` skill.

| Stop | What the session answers | When it waits for the user | Chooses between texts |
|---|---|---|---|
| The mode to run | It cannot meet this stop, since the call names the mode | Never | No |
| The session's questions | The answers of the brief | When a question needs a fact that only the user has and nothing holds | No |
| The intake confirmation | The answers of the brief, and the confirmation once each row of the record holds them | When a row needs a fact that only the user has and nothing holds, or when the run would replace a text, such as an existing `main.tex`, that this step's runs did not write and the replacement was not asked for | No |
| The sources' review | It goes on with the sources listed | Never | No |
| The outline's approval | It approves an outline that meets the brief, and sends any other back once, naming what it misses | When the second outline misses something | Yes |
| A generator phase aborted | The retry, once | When the phase aborts again | No |
| The draft review does not pass | With no Critical issue left, option B, the expanded revision, once | When a Critical issue is left, or when the review after the expanded revision does not pass | Yes |
| A revision item that needs restructuring | The full re-emission, once | When the tag comes back | Yes |
| The parsed comments | It confirms a parsing that holds every comment, and sends any other back once | When the second parsing still misses a comment | No |
| The mentor's question | Nothing: the user answers | Always | No |
| The venue's policy | The policy as read from the venue's own page in this run | When no such page is found | No |
| The uncertain AI use | Nothing: the user answers | Always | No |
| The citation style to confirm | The style the brief names, else the style of the Citation Format row | Never | No |
| A reference that cannot be confirmed | The corrected identifier that a lookup finds | When no lookup finds one | No |
| A claim the run cannot support | For a claim its source does not hold, the evidence, when a file of the project or a source of the `.bib` holds it. For a sentence that states a claim of the row Claims not to make, that the passage is to be revised | For a claim its source does not hold, when neither holds the evidence; never for a claim of the row Claims not to make, since the user's own list settles it, and the report names the sentence | No |
| A structural patch | It acknowledges a patch whose flags are what the brief asks for, and refuses any other once | At the stop that a narrowed patch raises | No |
| A patch that does not apply | The retry, once | When the patch is rejected again | No |
| The target to settle | The target of the brief | When the brief gives no target the mode supports | No |
| A converted file to replace | It confirms the replacement of a file that this step's runs wrote | For any other file | No |
| The reply to the closing review | By their numbers, every finding but those whose fix, in whole or in part, changes what a claim says, a result number, what a citation supports, or any text or paragraph break that the brief keeps as it is | Never; the report names the findings left | Yes |
| The calibration's folder | It cannot meet this stop, since no step's call is the calibration | Never | No |
| The calibration's pairs | It cannot meet this stop, since no step's call is the calibration | Never | No |
| A script failed | It puts the cause right from the printed output and makes the call again, once | When the script fails again | No |
| The refusals: Unknown mode, An argument that does not exist, The `.bib` is not one file, No prose standard, The runner is not known | It puts right a cause that lies in the session's own call and makes the call again, once | For any other cause, and at a second refusal, with the cause named in the open item | No |

- Neither the stop "A claim the run cannot support" nor the citation compliance agent changes a sentence that states a claim of the row Claims not to make. The sentence is a finding of the step, whoever answered the stop.
  - Its run is the further run ("An item left unbuilt") when the build raised the stop, and the next repair round otherwise. With no such run left it is raised to the user.
  - The call of that run is `/paper revision`, since `/paper edit` refuses a change of a claim, or `/grant revise` for an application.
  - The run's input file gives the wording the citation report suggests when that wording no longer states the claim, and otherwise says to take the sentence out. A wording the user gave at the stop comes before both.
- The reply to a closing review names the findings by number. It never asks for the autonomous writer pass, in `paper` or in `grant`.
- A call made again after a failed script or a refusal is the same run started again, and spends no round.

## The stops of `grant`

The rows follow the table "Stops" of the `grant` skill.

| Stop | What the session answers | When it waits for the user | Chooses between texts |
|---|---|---|---|
| The mode | It cannot meet this stop, since the call names the mode | Never | No |
| The intake | The answers of the brief | When a question needs a fact that only the user has and nothing holds, or when a draft of a form field would replace a field's text that this step's runs did not write and the replacement was not asked for | No |
| The config | Nothing: the user answers | Always | No |
| A config that exists | It says to replace a config that this step's runs wrote | For any other config | No |
| A file of form-field texts that exists | It says to replace a file that this step's runs wrote | For any other file | No |
| The form fields | It confirms a report in which every field's text stands as its source file has it | When a field is left open | No |
| Which config | The config the brief names | When the brief names none | No |
| The outline | As the row "The outline's approval" of `paper` | As that row says, and when the run would replace a section of `main.tex` that this step's runs did not write and the replacement was not asked for | Yes |
| The writing findings | As the row "The reply to the closing review" of `paper` | Never; the report names the findings left | Yes |
| A stop of the `paper` skill | The answer of that stop's row in the table of `paper` | As that row says | As that row says |
| The refusals: The `paper` skill is not installed, No prose standard, No funder config, A missing input, The runner is not known | As the row of the refusals of `paper` | As that row says | No |

## The report

The session writes the step's report itself, at the `report` path of the dispatch entry in the main ledger.

- The skill's closing message is written into it in full, with the message that ends a reply to a closing review, before the session sets the run's state to `ended`, since `grant` saves that message nowhere.
- The rest of the report is written once the first run has ended.
- Each later run adds a section named after it: the further run, the round, the small fix or the conversion.

The report keeps the parts of the `spec` skill's `templates/brief.md`, "Report", that apply to a text, and holds:

- one row per item of the brief, DONE or NOT DONE, with the place in the text that shows it;
- the cases of the brief as the session read them before the call;
- the answers of the answers file, and the findings of a closing review that were left;
- the skill's closing message in full;
- each sentence that a stop on the row Claims not to make named, with the run that revised it or took it out, or the open item that raises it;
- the path of the run folder;
- the checks of the brief's "Verify before you report", which the session runs in the worktree, with the lines they print.

The section of a later run holds that run's items, its answers, its closing message in full, its run folder and the checks run again.

### An item left unbuilt

- An item of the brief that the first run left unbuilt gets one further run before `/refute`.
- Its call is chosen as "The call of a round" and "A finding outside the main text" choose one, and its input file is `agents/briefs/<step>-further-input.md`.
- For a converted file the first run did not make, the call is `/paper format-convert <main.tex> "<target>"`.
- The further run counts as the step's send-back and spends no round.
- An item still unbuilt after it is the stop "A finding that is the user's" of `SKILL.md`, "Stops".

### The run folder

- The run folder lands with the step.
- When the place the skill gives lies outside the worktree, as for a main `.tex` or an application at the repository root, the skill makes the run folder beside the worktree.
  - The key `run` names it there while the run goes on.
  - When the run has ended, the session moves it into `paper-runs/` or `grant-runs/` at the worktree's root, with the folder of each cut-off start of that run.
  - A name that is taken there takes the next free number, as the skill numbers a further run of one day.
  - The report, the key `run` and the run's entries in the answers file then name the new place.
  - A session that finds the state `ended` with a folder still beside the worktree makes that move first.
  - A later run whose mode reads the run folders beside the manuscript, such as `format-convert` or `disclosure`, is given the moved folders by path in the directions the session writes for its roles.
- After a run has ended, the session writes each character of a record in the run folder that lies outside the rules file's character set by its name in angle brackets, such as `<em dash>`.
- Such a character in the text is a finding, closed by a run of the skill.
- When git ignores the run folder (`git check-ignore -q <path>` exits 0), the session copies it to the same path in the main checkout before `/land` starts.
  - A path that is taken there takes the next free number, so that no record of another step is written over.
  - The report says that the folder was copied and names the path of the copy.

### The skill's agents

- Right after each agent of the skill starts, the session writes one bullet for it in the Agents section of `plan.md`: `- <agent id>: <paper or grant> <role> of step <n>, <served model>`.
- An agent of a skill that the skill invokes, such as `/writing`, gets its bullet the same way.
- The served model is read as `SKILL.md`, "Launching an agent", the served model, says.
- `builder_usage` in the dispatch entry holds the sum of these agents' tokens, tool uses and time, with the number of agents.

## The repair round

A round is one run of the skill in the step's worktree, under the round cap of `SKILL.md`, "Rules". It has the snapshot and the commit of any round, as `SKILL.md`, Steps 8, "Before the resume", says. The step has no builder to resume. A step whose deliverable stands in its run folder follows "A deliverable in the run folder" in place of the first three subsections below.

### The call of a round

The session tests each finding in the main text against the limits of `/paper edit` before it chooses the round's one call:

- `/paper edit` when every finding of the round is a small exact change whose replacement text the finding or its ruling gives, and none changes a claim, a result number or what a citation supports.
  - `edit` searches the main `.tex`, the files it inputs and `cover-letter.tex`, never the `.bib`.
  - `edit` changes every place where the old text stands, so the old text given holds enough words to name only the places meant.
- `/paper revision`, for all of the round's findings, when at least one is anything else.
- `/grant revise` for an application, whatever the findings in its main text.
- An item that `edit` still refuses is left to the next round the cap allows, or raised to the user as an open item. The round gets no second run.

### The input of a round

The session writes the findings with their rulings to `agents/briefs/<step>-round-<n>-input.md`, which is the round's brief, in the form the mode reads:

- For `edit`, one line per change in the form of the `paper` skill's Steps, "edit" item 1.
- For `revision`, a comments file that opens by saying that its comments are a review's findings and no referee comments, so that no response letter is written.
- For `revise`, a comments file.

### A finding outside the main text

A response letter, a converted file and `grant-fields.md` are changed by none of the three modes:

- A round whose findings all lie in a response letter is one run of `/paper response-letter`.
  - Its comments file holds the referee comments word for word and then the findings, under a heading that says they are requirements of the authors on the letter and no referee comments.
- A round whose findings all lie in `grant-fields.md` is one run of `/grant draft <application folder> field <field> <input file>`, the findings in the input file.
  - One run repairs one form field. Findings in a further field are left to the next round, or raised to the user.
- A defect of a converted file that lies in the text it was made from is a finding in the main text.
- A defect of the conversion alone, with the text right, is raised to the user, since `/paper format-convert` takes no findings.
- A converted file that a change of the text made outdated is no finding: "The conversion run" makes it again.
- A finding in `cover-letter.tex` is closed by `/paper edit` within its limits, and raised to the user otherwise, since `/paper revision` does not change that file.
- A finding in any other file of the text, such as a funder config or the reference list made from a `.bib` alone, is raised to the user.
- In a round that also has findings in the main text, the run for the main text is the round's run. The finding in the other output is left to the next round, or raised to the user.
- After every run that changes the main text, the session reads the response letter, `cover-letter.tex` and `grant-fields.md`, each when it stands, for a statement the change made false. One it finds is a finding of the step.

### The stops of a later run

The stops of every run after the build are answered as "The answers" says, with two differences:

- The answers to the mode's questions come from the brief and the answers file. A question that neither answers is answered as "The questions before the build" says for the setting in force: by the user with self-rule off, and with self-rule on by the answer found or the mode's default.
- The row Closing review is "no", since the first run had its review and `/refute` reads the prose of the change.

## The small fix

- A small finding of the last review that lies inside the brief is fixed in the step's worktree before `/land` starts.
- One run fixes all such findings: `/paper edit`, or `/grant revise` for an application. Its input file is `agents/briefs/<step>-small-fix-input.md`, in the form "The input of a round" gives.
- The session reads the change and runs the brief's checks again.
- The fix is counted and booked as a fix at landing. Each finding it closes is written as such under the refuter report's Closed heading, naming the run.
- The section the fix adds to the report does not make the review stale for the `land` skill's row "The step not ready".
- A small finding that `edit` refuses, and one in an output that the run does not change, is raised to the user as an open item.
- What is not small, or lies outside the brief, is raised as `SKILL.md`, "Rules", says.

## The conversion run

- The conversion run makes the converted files of the step again when a change of the text made after them left them outdated, by a later run or by the findings pass of the run that made them.
- It comes once the last run that changes the text has ended, the small fix included, and before `/land` starts.
- It is one call, `/paper format-convert <main.tex> "<target>"`, for an application too. It names every outdated target together, each of `docx`, `markdown` and `pdf`.
- Its answers name no citation style and no venue, since a run with neither leaves the main text as it stands and writes no cover letter.
- The stop "A converted file to replace" is confirmed, since this step's runs wrote the file.
- The session reads each new file and adds the section "The conversion" to the report. A defect it finds is raised to the user.
- The run is no repair round, and that section does not make the review stale for the `land` skill's row "The step not ready".
- A converted file that the last run made again itself is not outdated, such as the `<main>.pdf` that `edit`, `revision` and `revise` copy after their compile.

## The landing

- No text of the step is edited on main or by hand, whatever a bullet of the `land` skill says of a fix on main.
- A check that fails on main because of the text takes the step back out of main, as the `land` skill's Steps 6 allows once.
- A conflict in the text at the cherry-pick takes the step back out of main too.
  - The `land` skill's `templates/land.sh` exits 2 at a conflict with main as it was and the cherry-pick unfinished in the worktree.
  - `git cherry-pick --abort` and then `git checkout -q <slug>-<step>`, run from inside the worktree, put the step's work back as the wip commit holds it.
  - What is left is the rest of the `land` skill's Steps 6: the dispatch entry, Step 0, the Agents section and their commit.
- A check that fails because of a run record, such as a character outside the set, is fixed on main as any red line inside the brief is.
- What the look finds wrong in the text is raised to the user as an open item.

### The step prepared again

`/spec` prepares the step again with its patch, as the `spec` skill's "Steps / A step taken back out of main" says, and its brief gives two calls:

- The call for a patch that applies clean to the text is the repair run that "The call of a round" and "A finding outside the main text" give for the failure. Its input file is `agents/briefs/<step>-again-input.md`, which holds the failure as a finding.
- The call for a patch that does not apply clean to the text is the step line's own.
  - The text is then left as main has it: `git restore --source=HEAD --staged --worktree -- <path>` for each of its files that the patch touched, which also removes a file main does not have.
- The section "The patch as applied" of the brief says which of the two the session makes.
