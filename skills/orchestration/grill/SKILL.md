---
name: grill
description: "Settle a roadmap entry's design decisions before its plan opens, by an interview in rounds: list the decisions the entry's goal and gate need, ask every decision whose prerequisites are settled in one round, each with its options, their pros and cons, a reference line for the configured design bar, one recommendation and the lazy option named, have facts looked up by agents instead of asked, and write each answer as it settles into the plan's Rulings or the entry's rulings file, each lookup agent into the Agents section of the same file, the roadmap entry, the glossary, the glossary's path in the standards list of plan.yaml and of each open plan's configuration block when it creates or lists a glossary, and a proposed ADR, written on the user's yes or, under `--self-rule`, on the orchestrator's recommendation. Triggers on: grill <entry>, grill me on the entry, settle the design decisions of an entry, interview me about the design, design decisions before the plan, stress-test the design of an entry."
metadata:
  version: "3.1.0"
---

# Settle an entry's design decisions

`/grill <entry>` interviews the user, in rounds, until the design decisions of one roadmap entry are settled. It leaves behind each settled answer as a bullet of the plan's Rulings or of the entry's rulings file, each lookup agent it started as a bullet of the Agents section of the same file, the roadmap entry the answers changed, the glossary terms they settled, the glossary's path added to the `standards` list of the `plan.yaml` and of each open plan's configuration block when it creates or lists a glossary, a proposed ADR for each decision the user chose to record, or that the orchestrator recommends recording under `--self-rule`, and one commit, made when the user allows it, or at once under `--self-rule`.

## Quick start

```
/grill <entry>                                                  interview about the entry, by number or title, including one under "Not yet specified"
/grill <entry> --bar <industry|state-of-the-art|novel>          the same, with this design bar in place of the configured one, for this interview only
/grill <project>/<entry>                                        the same, in a repository whose plan.yaml lists several projects
/grill <folder>/<entry>                                         the same, from the plan.yaml in <folder>, a path from the repository root
/grill <entry> --ruling <ledger file> "<name>"                  the same, under a quoted ruling: a roadmap diff that is the ruled text is written without its decision
/grill <entry> --self-rule                                      the same, run by plan-orchestration in next-entry mode: each decision outside the six kinds takes its recommendation
```

## Use instead

| When | Use |
|---|---|
| The repository has no plan configuration | `/ordo-init` |
| The roadmap has no entry for the work yet | `/roadmap add <goal>` |
| The design is settled and the plan is to be opened | `/plan <entry>` |
| Where an open plan stands | `/ordo-help <entry>` |

## What it reads

1. The plan configuration, found and its paths read as `/plan`'s "What it reads" 1 says, a folder named in front of `<entry>` as a path from the repository root.
   - The required keys are `roadmap`, `ledger_root`, `archive_root`, `rules` and `libraries`, and `reviewer`, read with `reviewer_effort` as `plan-orchestration`'s "Launching an agent", the configuration read, says: at the top level in the flat form, and in the session's runner block in the block form.
   - The optional keys are `standards` (default `[]`), `adr` (default `docs/adr`), `design_bar` (default `industry`), `design_references` (default `[]`), `reviewer_effort` (default `high` in the flat form), and `self_rule` and `next_entry` (default `off`, read only for `--self-rule`), and a key left out takes its default.
   - In the `projects:` form, the named project's keys.
   - No file is a refusal that names `/ordo-init` ("Stops").
   - A required key missing is a refusal that names the key ("Stops").
   - A `design_bar` value or a `--bar` value other than `industry`, `state-of-the-art` and `novel` is a refusal that names the three ("Stops").
2. The roadmap file `roadmap` names: its introduction and status legend, for the format a change to the entry is written in, and the entry `<entry>` names, whole.
   - `<entry>` is matched against the entries by number or title, and an entry under "Not yet specified" is an entry.
   - No match is a refusal that names `/roadmap add <goal>` ("Stops").
3. The rules file `rules` names, and every page `standards` lists, each in full.
4. The ADRs in force in the folder `adr` names, as the `spec` skill's "What it reads" 5 says: which records are in force, and what each record's decision is.
5. The glossary, whole, found as `/plan`'s "What it reads" 1 says.
   - A repository without one gets it at the first term written, as "Steps / Writing what settled" 2 says.
   - A glossary without the plan-terms block gets its terms after the opening paragraph.
6. The Rulings of the open plan, when a folder under `<ledger_root>/`, outside the folder `archive_root` names, holds a `plan.md` whose title, after `# Plan: `, equals `<entry>` or starts with `<entry>` and a space, a full stop after a number being allowed, and otherwise the rulings file `<ledger_root>/rulings/<number>.md` when it exists.
   - The number is the entry's number written as the `plan` skill's "What it reads" 4 writes it.
   - The file at that path is read only when its heading line names the entry, as the `plan` skill's "What it reads" 4 says: the number in the heading equals the entry's.
   - A file at that path whose heading line does not hold the entry's number, holding another number or none, is the stop "Another entry's rulings file" ("Stops"), raised at Steps 2 when no plan is open for the entry.
   - A file under `<ledger_root>/rulings/` at another path whose heading line holds the entry's number, written by that rule, is not read.
   - A file under `<ledger_root>/rulings/` whose heading line holds no number, its text after `# Rulings: ` being the entry's title, is not read.
   - The first round names each file this item does not read (Steps 6).
   - The Rulings are the `## Rulings` section of `plan.md`.
   - Every other section whose heading begins `## Rulings` in a `plan.md` under `<ledger_root>/`, an archived plan's included, and every other rulings file under `<ledger_root>/rulings/` whose heading line does not hold the entry's number, is read for the bullets that name the entry by its number or its title and whose first line ends with "(the user)", with or without a full stop after it.
     - Such a bullet is a carried ruling.
     - A file this item names as not read is not read for carried rulings either.
     - In an archived `plan.md` whose title, after `# Plan: `, equals `<entry>` or starts with `<entry>` and a space, a full stop after a number being allowed, every bullet whose first line ends with "(the user)", with or without a full stop after it, of a section whose heading begins `## Rulings`, is a carried ruling, whether or not it names the entry.
     - A bullet of an archived plan that a ruling of the user sets aside is no carried ruling, for any entry.
       - Such a bullet settles no decision.
       - Such a bullet replaces no ruling except a ruling that sets its own plan aside, which it replaces as any later ruling does.
     - A ruling of the user is a bullet whose first line ends with "(the user)", with or without a full stop after it, of a section whose heading begins `## Rulings` in a `plan.md` under `<ledger_root>/`, or of a rulings file under `<ledger_root>/rulings/`, the archived plan it sets aside included.
     - A ruling sets an archived plan aside when it says that the plan is set aside, thrown out or stopped, or that the entry of the plan is redone.
       - A ruling that says the entry is redone sets aside only a plan of the entry that stood when the ruling was given.
       - A plan stood when the ruling was given when the first date of the plan's Rulings is before the ruling's date, or is the same date and the ruling names that plan or one of its steps.
       - A plan opened after the ruling was given is never set aside by it.
     - A ruling that sets aside named bullets or steps of an archived plan sets aside only those bullets, and only the bullets of those steps.
     - A ruling that a later ruling names as the one it replaces sets no plan aside, and neither does any other ruling that sets aside exactly what the replaced ruling sets aside and is dated no later than it.
     - A bullet of the entry's Rulings or rulings file that reads "carried from" a bullet now set aside settles nothing.
     - The decisions of the design tree a carried ruling settles are settled (Steps 3).
     - A carried ruling is written into the entry's Rulings or rulings file as "Steps / Writing what settled" 1 says.
7. The entry's sources: each file, page or repository the entry and the answers name.
8. The ADR folder's `README.md`, which states when a record is kept and how one supersedes another.
9. The page that states this repository's goals: `docs/dev/design-principles.md` when it exists, otherwise the opening of `README.md`.
   - A repository that states no goals in either is shown so in the first round.
   - The goals of such a repository are asked as a decision of their own.
10. The `ordo-init` skill's `templates/docs/adr/README.md`, `templates/docs/adr/template.md` and `templates/docs/glossary.md`, only when Steps 8 must create the ADR folder's files or the glossary.
11. The quoted ruling, when the invocation ends with `--ruling <ledger file> "<name>"`.
    - `<ledger file>` is a plan's `plan.md` or a rulings file, given by a path the skill can read from where it runs.
    - The quoted ruling is the bullet named `<name>` in that file's Rulings section, or in the file itself when it is a rulings file, with every line under it: its sub-bullets and their fenced blocks.
    - The name is read as the `spec` skill's "What it reads" 4 reads a ruling's name.
    - It is matched against the bullet's text as written, a quotation mark in it included.
    - A draft is the ruled change when each change it makes to a file has a sub-bullet that states it and equals that sub-bullet.
      - What the skill shows beside the change, such as a gate's answer with its reason or the lines around a place, is not part of what is compared.
    - A text of several lines is compared line for line with the fenced block under its sub-bullet.
    - There is no ruling in any of these cases.
      - `--ruling` is not followed by the file and the name as the last two arguments of the invocation.
      - The file does not exist, or is neither of those two files.
      - No bullet of the Rulings section, or of the rulings file, has the name, or more than one has it.
      - The name is a placeholder in angle brackets, such as `<L>`.
      - The bullet's first line ends with neither "(the user)" nor "(self-rule)", each with or without a full stop after it.
    - With no ruling, the skill says which of these it found, and every stop stands.
12. The argument `--self-rule`, right after `<entry>`, before any other argument.
    - It is refused ("Stops") unless the `plan.yaml` found, in the `projects:` form the project's keys, holds `self_rule: on` and `next_entry: on`.
    - It is refused ("Stops") for an entry under "Not yet specified", since such an entry has no gate for `/plan` to draft from.

## Steps

1. Resolve the configuration, the design bar and the entry.
   - The design bar is the one "The design bar" names.
   - Every refusal of "What it reads" 1, 2 and 12 is made here, before anything is written.
   - The step is done when the keys, the design bar and the entry are resolved, or the skill has refused.
2. Read what "What it reads" 3 to 9 lists.
   - Each is read in full in this session, and none is taken from memory.
   - The stop "Another entry's rulings file" of "What it reads" 6 is raised here, when no plan is open for the entry, before the first round and before anything is written.
   - The step is done when each has been read, or the stop is raised.
3. Draw the design tree.
   - List every decision the entry's goal and gate need, each with the decisions it waits on.
   - A decision is a node of the design tree.
   - The skill names what it asks a decision, never a question, since the glossary's term "question, the" is another thing.
   - The roadmap diff and "record as ADR?" ("Steps / Writing what settled") are decisions of their own, numbered like the rest.
   - A decision that a line of the Rulings or the rulings file settles, or an ADR in force settles, is marked settled and is not asked again.
     - A bullet that reads "carried from" a bullet now set aside settles nothing ("What it reads" 6).
   - A decision that a carried ruling ("What it reads" 6) settles is marked settled and is not asked again.
     - The first round lists it as settled (Steps 6): the words of the carried ruling that settle it, quoted as written, with the ruling's `<path>:<line>`.
     - A carried ruling that settles part of a decision leaves the rest of that decision open.
     - A decision a carried ruling settles in part quotes the carried ruling beside its options.
     - What a round says a carried ruling states, or how an option or a recommendation differs from it, is said only from the ruling's quoted words.
     - A source that states a ruling in other words is never shown as the ruling, or as a difference from it.
     - A carried ruling that a later ruling names as the one it replaces settles nothing.
       - A bullet of a set-aside plan replaces no ruling, except as "What it reads" 6 says, and the carried ruling it names still settles what it settles.
     - Of a ruling and the later ruling that names it as the one it replaces, the later ruling is the one carried.
       - A bullet of a set-aside plan replaces no ruling, except as "What it reads" 6 says, and the ruling it names stays the one carried.
     - A later ruling that names as the one it replaces a bullet of the entry's Rulings or rulings file, a carried bullet included, replaces every carried ruling that settles the same decision.
       - A bullet of a set-aside plan replaces no ruling, except as "What it reads" 6 says.
     - A carried ruling that contradicts another carried ruling, or a bullet of the entry's Rulings or rulings file, neither naming the other as the one it replaces, is a rule clash ("Steps / An answer that contradicts").
       - A bullet that settles nothing ("What it reads" 6) makes no rule clash.
       - A carried ruling dated after a bullet ending "(self-rule)" that it contradicts replaces that bullet, with no rule clash.
         - The carried bullet written for it names the old bullet as the one it replaces.
         - The old bullet's ending is rewritten to "(self-rule, replaced by <the carried bullet's name>)."
         - The old bullet's choice leaves the choices file, as `plan-orchestration`'s `references/self-rule.md`, "The choices file", says.
         - The Closed items of its plan gain their line, as that section says.
     - Whether a bullet of the entry's Rulings or rulings file already settles a decision of a carried ruling is judged by reading, since the line a carried ruling stands on can move.
   - An entry that has a goal already has one decision for each part of its current goal: the part kept, changed or dropped.
     - Each such decision quotes its part as the entry writes it.
     - A part of the goal is each thing the goal names as delivered.
     - An entry with a gate has one such decision for each part of its current gate, a part being each thing the gate checks.
     - An entry under "Not yet specified" has one such decision for each part of what must be known, in place of the gate.
     - Each such decision is a design decision ("The decision form").
   - A roadmap diff a quoted ruling states ("Steps / Writing what settled" 3) is marked settled, since the quoted ruling is its answer ("Rules").
     - It is made at the first write of Steps 8.
     - A draft that "Steps / Writing what settled" 3 shows as the decision is asked in the next round.
   - An interview started again, in a new session or after a compaction, draws the tree afresh from what is written: the Rulings or the rulings file, the carried rulings, the entry, the glossary and the ADRs.
   - A decision shown before and not answered is asked again under a new number.
   - After such a restart, an answer to a number shown before is not read (Steps 7).
   - After such a restart, the redrawn round opens by saying that answers to an earlier round are to be given again against this one.
   - The step is done when every decision is marked settled or open, each open one with the decisions it waits on named.
4. Compute the frontier: every decision whose prerequisites are settled, the roadmap diff and "record as ADR?" decisions included.
   - A decision that needs a fact has that fact looked up ("Steps / Looking up a fact").
   - A decision waiting on a running lookup is in the frontier and not yet asked.
   - A decision that depends on another decision still open waits for a later round.
   - The step is done when each decision of the frontier is in the round, or waits on a named lookup.
5. Draw each decision of the round in the decision form ("The decision form"), its worked example in `references/decision-form.md`.
   - Hold each option against the rules file, every standards page and every ADR in force before the options are written.
   - An option that breaks the rules file, a standards page or an ADR in force is not offered.
   - An option that needs an ADR in force changed is offered as reopening that ADR, naming it and the superseding record it would need.
   - Under `libraries: avoid`, no option adds a dependency.
   - Under `libraries: check`, each library candidate is an option with the facts the `spec` skill's Steps 3 records: version, license, maintainer, last release, compatibility with the project's dependencies, what it replaces and what stays hand-written.
   - No option exempts code from the standards pages ("Rules").
   - A count stated in a round, of the places, items, files or cases of a kind, comes from a lookup that went through the whole of what is counted and listed each one.
     - The list stands beside the count.
     - Without such a lookup, the round names the ones found.
     - Without such a lookup, the round says that the list may not be whole.
     - Without such a lookup, the round states no total.
   - The step is done when every decision of the round has every part of the decision form.
6. Ask the round: every decision of the frontier that waits on no lookup, in one message, numbered `D<n>`.
   - The numbers continue after the highest `D<n>` that opens a bullet of the Rulings or the rulings file, and after every number shown in this interview.
   - Only a `D<n>` that opens a bullet counts, since a `D<n>` inside a line can cite a decision of another interview or plan.
   - The message ends with the answer form: `D<n> => <letter or text>` one line per decision, `D<n> Agree` to take the recommendation, and `D<a>-<b> Agree` to take it for each decision of a range.
   - The first round also lists, unnumbered and after the answer form, each decision a carried ruling settles, as Steps 3 shows it.
   - The first round also names each file under `<ledger_root>/rulings/` that "What it reads" 6 does not read, with its path, saying that it is not read, and that it is read once it stands at `<ledger_root>/rulings/<number>.md` with a heading line `# Rulings: <number>. <title>` that holds the entry's number.
   - The first round also lists each archived plan whose bullets would otherwise be carried rulings for the entry and that a ruling sets aside, whole or in part, with each ruling that sets it aside quoted as written and its `<path>:<line>`.
   - The round ends the turn and waits for the answers ("Stops").
   - Under `--self-rule`, the round is not sent: each decision of the frontier outside the six kinds of `plan-orchestration`'s `references/self-rule.md`, "The six kinds left open", is answered with its recommendation, as the orchestrator's choice.
   - Under `--self-rule`, the decisions of those six kinds alone are sent to the user as a round, the stop "A round".
   - Under `--self-rule`, the turn ends after a round of the six kinds.
   - The user's answers to such a round are written as the user's.
   - The interview goes on under `--self-rule` after the user's answers.
   - Under `--self-rule`, each decision answered with its recommendation goes through the checks of Steps 7 that read an answer ("Steps / Terms and claims" and "Steps / An answer that contradicts") before Steps 8.
     - An answer that contradicts a ruling or an ADR in force becomes a rule-clash decision, kind 3, sent to the user as the bullets above say for the six kinds.
     - A term the answer needs that the glossary lacks becomes a decision of its own, kind 3, since the glossary is a standards page and a glossary created or added to the `standards` list changes the plan configuration.
   - When the frontier is empty, no round is sent and the turn does not end: the skill goes on to Steps 8, which makes a roadmap diff a quoted ruling states.
   - The step is done in one of these states:
     - the message is sent and the turn has ended;
     - the frontier was empty and the skill has gone on to Steps 8;
     - under `--self-rule`, each decision outside the six kinds is answered, a decision of the six kinds was sent, and the turn has ended;
     - under `--self-rule`, each decision outside the six kinds is answered, no decision of the six kinds was sent, and the skill has gone on to Steps 8 in the same turn.
7. Read the answers.
   - The user may answer part of a round, and the decisions left open stay in the frontier.
   - An answer the skill cannot read as one of the options is asked again in the next round, under a new number.
   - An answer read as one of the options, with the user's text beside it, is written as given.
   - An answer is read against the last round shown.
   - An answer that names a number this session has not shown is not read: the skill says so and shows its current round again.
   - Check the answers for terms and claims as "Steps / Terms and claims" says, and for a contradiction as "Steps / An answer that contradicts" says.
   - The step is done when each answer is settled, or asked again in the next round.
8. Write each settled answer as "Steps / Writing what settled" says, at the time "Rules" gives.
   - A plan already open changes what is listed at the end ("Steps / A plan already open").
   - The step is done when every answer of the round has its lines written and read back.
9. Go back to Steps 3, until the frontier is empty and the roadmap diff and "record as ADR?" decisions are answered.
   - The step is done when a pass of Steps 3 to 4 finds no open decision.
10. Close the interview.
    - List every decision settled in the interview with where each was written: the Rulings line, the entry, the glossary line, the ADR.
      - The decisions carried rulings settle are listed among them, each with its carried ruling's `<path>:<line>`, those of an interview whose first pass found no frontier included.
    - List each "carried from" bullet removed ("Steps / Writing what settled" 1), with the bullet as it stood and its `<path>:<line>`.
    - List each archived plan a ruling sets aside, as the first round lists it (Steps 6), those of an interview whose first pass found no frontier included.
    - List each rulings file "What it reads" 6 does not read, as the first round names it (Steps 6), those of an interview that sent no round included.
    - List each lookup agent written to an Agents section ("Steps / Looking up a fact" 4), with its bullet and its `<path>:<line>`.
    - An entry changed under a quoted ruling is listed with the ruling's name and its ledger file.
    - List each change owed to an open plan ("Steps / A plan already open"): a step whose text an answer changed, and the lines of `plan.md`'s "## Goal" or "## Gate" an answer changed.
    - List each clash with a term of the plan-terms block as a change for the user to make in the Ordo repository's `skills/ordo/ordo-init/templates/plan-terms.md`.
    - Name `/roadmap add <entry>` when the interview settled the gate of an entry under "Not yet specified", since `grill` does not move that entry.
    - Print that gate's text whole beside the command, for the user to give it.
    - Without `--self-rule`, ask, in the same message, whether the user confirms a shared understanding and whether the skill may commit.
    - Under `--self-rule`, ask nothing: the commit is made as the bullet below says, and this list is the run's report.
    - On a yes to both, or under `--self-rule`, commit the files the run wrote, the choices file among them when it wrote it, in one commit, its subject naming the entry and that its design decisions are settled.
      - Each file is staged with `git add -- <path> ...`.
      - The commit names the same paths: `git commit -m <message> -- <path> ...`.
    - A run under `--self-rule` that wrote no file makes no commit and says so in its report.
    - The commit message names a quoted ruling an entry was changed under, by its name and its ledger file.
    - Without a yes to committing, list the files written with `git status --short`.
    - Without a confirmation of the shared understanding, go back to Steps 3 with the user's correction.
    - The step is done when the user has answered the confirmation and the commit question, and the files are committed or listed, or, under `--self-rule`, the files are committed or no file was written.

### Looking up a fact

1. Before the first lookup agent starts, run the runner check, the configuration read, the effort variable check and the listing of the effort agent `ordo-<reviewer_effort>`, as `plan-orchestration`'s "Launching an agent" says.
   - A refusal of those checks does not end the interview: the lookups are made by the session's own reads, and the next round says so with what the refusal shows ("Stops").
   - An effort agent the runner does not list does not end the interview: the lookup agents are started with that section's warning.
   - The item is done when the checks pass and it is known whether the runner lists the effort agent, with the warning printed when it does not, or the next round is set to give what the refusal shows.
2. A fact in a file the session has read, or can read in a few lines, is read by the session itself.
   - The item is done when the fact is in hand with its `path:line`, or the lookup goes to an agent under item 3.
3. Any other lookup, when the checks of item 1 passed, starts a lookup agent as an effort agent of "Launching an agent": `ordo-<reviewer_effort>`, on the model `reviewer` names, with the role `lookup` in its task name under Codex, or with that section's warning after item 1 printed it.
   - It is read-only and changes nothing.
   - It invokes no skill and starts no agent.
   - It returns each fact with its source, a `path:line` or a URL it fetched.
   - The item is done when the agent is running.
4. Right after the start, read the agent's id and the model the runner served it, as `plan-orchestration`'s "Launching an agent" says.
   - Write the agent as one bullet `- <agent id>: grill lookup, <served model>` to the `## Agents` section of the file the interview writes its rulings to.
   - That file is the open plan's `plan.md`, or else the rulings file, its heading line written as "Steps / Writing what settled" 1 says.
   - A `plan.md` without the section gets it before `## Blocked, and by what`.
   - A rulings file without the section gets it at its end.
   - For a lookup agent started as the effort agent, a served model that is not the configured one is the stop "A lookup agent served another model" ("Stops"): the agent is stopped as "Launching an agent" says, and nothing it found is used.
   - The bullet of a stopped agent is written all the same, since it ran.
   - A lookup agent started after the warning of item 1 is not held to the configured model: the stop is not raised for it, and its bullet holds its served model.
   - The item is done when the file, read back, holds the bullet, and the served model is the configured one, the agent was started after the warning, or the stop is raised.
5. A lookup that finishes joins the next round: the decisions that waited on it are asked.
   - The item is done when each fact a decision needs is in hand with its source.

### Terms and claims

1. A term the user uses that the glossary lacks, or uses in more than one sense, is sharpened by a decision of its own.
   - The item is done when the term is a decision of the next round.
2. A relationship between terms is tested in that decision with a concrete scenario.
   - The item is done when the decision holds the scenario.
3. A claim the user makes about the code is checked against the code by a lookup before a decision rests on it.
   - A mismatch is shown in the next round with its `path:line`, as a decision of its own that asks which holds, the claim or the code.
   - The item is done when the claim is checked, and a mismatch is a decision of the next round.

### An answer that contradicts

1. An answer that contradicts an earlier ruling or an ADR in force is shown in the next round as a rule clash, a decision of its own.
   - The user's answer that contradicts a bullet ending "(self-rule)" replaces it, with no rule clash.
     - The new bullet names the old one as the one it replaces.
     - The old one's ending is rewritten to "(self-rule, replaced by D<n>)."
     - The old bullet's choice leaves the choices file, as `plan-orchestration`'s `references/self-rule.md`, "The choices file", says.
     - The Closed items of its plan gain their line, as that section says.
   - The item is done when the clash is a decision of the next round with its options.
2. The options of the clash are these.
   - Reopen the earlier ruling, by a new Rulings bullet that names the one it replaces.
   - Reopen the ADR, by a superseding record as the ADR folder's `README.md` says: the new record, status `proposed`, its decision the ruled option, the old record marked superseded in the words the folder uses, and the new record's row added to the folder's index, as the `spec` skill's "Steps / A ruling" writes it.
   - Keep the earlier one.
   - The item is done when the chosen option is written as "Steps / Writing what settled" says.

### A plan already open

1. An answer that changes the text of an approved step of the open plan is written as its Rulings bullet ("Steps / Writing what settled" 1).
   - The item is done when the Rulings, read back, hold the bullet.
2. The step's change is listed at the end (Steps 10) with the step's line and the changed text, for the user to rule on as the `spec` skill's "Steps / A ruling" handles a ruling.
   - The item is done when the end's list holds the change.
3. An answer that changes the entry's goal or gate is listed at the end with the lines of `plan.md`'s "## Goal" or "## Gate" it changes, for the user to rule on.
   - The item is done when the end's list holds the change.

### Writing what settled

1. Write the ruling for every settled answer, the roadmap diff, "record as ADR?", rule-clash and term decisions included.
   - It goes to the `## Rulings` section of the open plan's `plan.md`, or else to the rulings file `<ledger_root>/rulings/<number>.md` ("What it reads" 6), created when it is absent.
   - At every write of the rulings file, its first line is written as the heading line `# Rulings: <entry>`, `<entry>` being the entry's number and title as the roadmap writes them after the round's roadmap diff, such as `# Rulings: 12. One object per file`.
   - In a rulings file that has an `## Agents` section, a ruling bullet is written above that heading, so the rulings stay together and `/plan` reads the agents under their heading.
   - It is one bullet: `- D<n> <the decision, as a phrase> (<date>): <the answer in one line> (the user).`
   - Under `--self-rule`, a decision answered with its recommendation is written as `- D<n> <the decision, as a phrase> (<date>): <the answer in one line> (self-rule).`
   - Under `--self-rule`, a choice is written for it to the choices file under the entry's heading, as `plan-orchestration`'s `references/self-rule.md`, "The choices file", says.
     - The choice holds the decision as drawn: its options with their pros and cons, the reference line, the recommendation and the lazy option.
     - It holds `Taken:`, and `Booked:` naming the rulings file or the open plan's `plan.md`, the line and `D<n> <the decision, as a phrase>`.
     - Its `Builds on it:` is `none`, or `the roadmap diff of entry <n>` for the roadmap diff decision, or `the record <path>` for a "record as ADR?" decision answered yes.
   - The phrase makes a step's `(ruling <name>)` tag name the decision as `D<n> <the decision, as a phrase>`.
   - A library pick names the capability in the phrase.
   - A carried ruling ("What it reads" 6) is written at the first write of Steps 8 as one bullet for each decision it settles, numbered as Steps 6 numbers a decision: ``- D<n> <the decision, as a phrase> (<the carried ruling's date>): "<the words of the carried ruling that settle it, quoted as written>", carried from `<path>:<line>` (the user).``
     - A decision a bullet of the entry's Rulings or rulings file already settles, a bullet carried in an earlier session included, gets no carried bullet.
       - A bullet carried in an earlier session from a bullet now set aside settles nothing, and is removed as the next sub-bullet says.
     - A bullet that reads "carried from" a bullet now set aside ("What it reads" 6) is removed from the entry's Rulings or rulings file at the first write of Steps 8, and Steps 10 lists each removal with the bullet as it stood.
     - The carried ruling's date is the date its bullet gives, or else the date its Rulings heading gives.
     - Words that settle the decision in the ruling's sub-bullets or fenced blocks are quoted in the one line, since `/plan` copies bullet lines only.
   - A roadmap diff written under a quoted ruling gets no bullet, since the quoted ruling is its ruling.
   - The item is done when the file, read back, holds the bullet whole.
2. Write the glossary term.
   - A term the interview settles is written into the glossary below the plan-terms block, in the file's form `- **<term>**: <definition>`, at once.
   - In a repository whose `standards` list names no glossary, the skill first looks for a `glossary.md` in the folder that holds the rules file, and then for the glossary `/ordo-init` writes in a new repository, at the path "The tree" of the `ordo-init` skill's `references/new-repository.md` gives it from the repository root.
     - The first found is the glossary: it is not written over, and the term is written into it.
     - A new glossary is written only when neither exists, as `glossary.md` in the folder that holds the rules file, from the glossary template "What it reads" 10 names.
   - The term's decision shows the glossary found or the new one, and the two additions of its path, with the term, for the user's yes in the round.
     - Its path is added to the `standards` list of the `plan.yaml`, written relative to the folder that holds that file, as `/plan`'s "What it reads" 1 reads a path.
     - Its path, as it reads from the repository root, is added to the `standards` line of the configuration block of each open plan of that `plan.yaml` (`plan-orchestration`'s "What it reads" 1), so the next `/spec` of an open plan reads the glossary.
   - On the yes, a new glossary and the two additions are written before the term.
   - A term that clashes with the glossary's existing definition is put to the user as a decision.
   - A term the plan-terms block defines is never written into the block, since the sync of `/ordo-init` undoes it.
   - No copy of the `ordo-init` skill's `templates/plan-terms.md` is changed by this skill.
   - A clash with such a term is put to the user as a decision.
   - Its answer is written as a Rulings bullet (item 1).
   - The end lists it as a change for the user to make in the Ordo repository (Steps 10).
   - The item is done when the glossary, read back, holds the term whole, and, for a glossary created or added to the list, the `plan.yaml` and each open plan's configuration block, read back, hold its path.
3. Draft the change to the roadmap entry.
   - An answer that changes the entry's goal, gate or text is drafted into the entry in the file's own format and under the `roadmap` skill's Rules: the goal, the gate and the dependencies only, nothing the user did not ask for, no history, another repository only as a path.
   - A changed gate is asked "could this pass without the goal being reached?", as the `roadmap` skill's "Steps / add" 3 says.
   - The answer with its reason goes in the diff and never in the entry.
   - The draft is shown as a diff in the next round, as a decision of its own.
   - The draft is written on the user's yes.
     - Under `--self-rule`, the roadmap diff decision is answered with its recommendation like the rest, and the diff taken is written.
     - Under a quoted ruling ("What it reads" 11) whose sub-bullets hold the entry's changed text, the draft is made at the first write of Steps 8.
     - It takes the ruled text.
     - The rules of this item are worked on it.
     - A draft that is still the ruled text is written at once, unless it changes the gate and the changed gate could pass without the goal.
     - The roadmap diff decision then counts as answered.
     - A draft that differs from the ruled text, or a changed gate that could pass without the goal, is shown as the decision.
   - An entry under "Not yet specified" is not moved and has no gate drafted into it, since such an entry states its goal and what must be known and no gate.
     - A changed goal or "what must be known" is drafted into it as above.
     - The settled gate is its Rulings bullet of item 1, which the end prints (Steps 10).
   - The item is done when the diff is a decision of the next round, or, after the yes or under a quoted ruling, the entry read back holds the change.
4. Ask whether to record an ADR.
   - An answer that is not obvious from the code, binds work after the plan that made it closes, and has alternatives rejected becomes the decision "record as ADR?" in the next round.
   - On the user's yes, write the record in the same turn.
     - Under `--self-rule`, the decision is answered with its recommendation like the rest, and a record taken is written with status `proposed`.
   - Write it in the folder `adr` names, from its `template.md`, or from the form of the folder's latest record when it has no `template.md`.
   - A missing folder, or one with neither `template.md` nor a record, is created or filled first from the `ordo-init` skill's `templates/docs/adr/README.md` and `template.md`.
   - The record is numbered after the folder's highest.
   - The record's status is `proposed`.
   - Its decision is the ruled option, its context the facts the decision gave, its alternatives rejected the other options with their cons, and its consequences what the decision said follows.
   - The context, the alternatives rejected and the consequences are argued from this repository's goals, as the ADR folder's `README.md` says, and what other projects ship is evidence for them and never the reason by itself.
   - Its row goes into the folder's index when there is one.
   - A record that changes a decision of an ADR in force supersedes it as the ADR folder's `README.md` says.
   - A refinement of an ADR in force edits that record to its current state, with no dated note.
   - The item is done when the decision is in the next round, or, after the yes, the record read back holds the decision and its status.

## The decision form

Every decision of a round has these parts, in this order, and `references/decision-form.md` shows a round of two.

- **Heading.** `## D<n>. <the decision, as a phrase>`.
- **Options.** Each is lettered, with its pros and its cons.
- **Reference line.** It is always present, is labelled by the design bar for a design decision, and cites for the options what "The design bar" sets.
- **Recommendation.** `Recommend <letter>.` with its reason, argued from this repository's goals and chosen because it is the better design.
- **Lazy option.** The option that costs less now and leaves the work undone, or "none" with the reason when no option is.

- Each claim of the reference line has its source read in this session: a `path:line`, or a URL fetched in the session.
- A reference line is never written from memory.
- The reference line is the evidence the options are weighed with, and never the reason for the recommendation by itself.
- The roadmap diff, "record as ADR?", rule-clash and term decisions are about this repository's own pages.
  - They have every part of the decision form.
  - Their reference line is labelled "Rule:" and cites the page that governs them (the `roadmap` skill's Rules, the ADR folder's `README.md`, the glossary entry) read in this session.
  - The design bar and `design_references` do not apply to them.

## The design bar

- The design bar applies to design decisions only, as "The decision form" says.
- The design bar is `design_bar`, or the `--bar` value for this interview.
- Under `industry`, the reference line is labelled "Industry:" and cites what production projects in the field ship.
- Under `state-of-the-art`, it is labelled "State of the art:" and cites the best published work.
- Under `novel`, it is labelled "Novel:" and cites both.
- Under `novel`, each option goes beyond what the reference line cites and says what would show it works.
- `design_references` are the published standards every option is held to, and each option names the clause of each one that bears on it.

## Stops

The first four rows are stops, which wait on the user. The rest are refusals, which name their cause and change nothing.

| Stop | When | What it shows | What resumes it |
|---|---|---|---|
| A round | Every round, at Steps 6, or under `--self-rule` a round of decisions of the six kinds; the "record as ADR?" decisions and each roadmap diff no quoted ruling states ride in it | The frontier as decisions in the decision form, the answer form, and in the first round the decisions carried rulings settle, the rulings files not read and the archived plans a ruling sets aside | The user's answers |
| The end | Steps 10, except under `--self-rule` | The decisions settled with where each was written, the step changes owed, and the question of the shared understanding and the commit | The user's confirmation and answer on the commit |
| Another entry's rulings file | No plan is open for the entry, and the file at `<ledger_root>/rulings/<number>.md` has a heading line that does not hold the entry's number, holding another number or none ("What it reads" 6, Steps 2); nothing is read or written | The file's path and its heading line | The user moves or renames the file, or writes the entry's number into its heading line, then `/grill <entry>` again |
| A lookup agent served another model | The runner served a lookup agent started as the effort agent a model that is not the configured one ("Steps / Looking up a fact") | The configured value of `reviewer` and the served model | The user's instruction, then the lookup started again |
| No configuration | No `plan.yaml` is in the folder the call names or in the three places at the repository root | A refusal that names the places looked in and `/ordo-init` | `/ordo-init`, then `/grill` again |
| No such entry | `<entry>` matches no roadmap entry | A refusal that names `/roadmap add <goal>` | `/grill` with an entry that exists |
| A required key missing | A required key is not in the `plan.yaml` found; a path of that file refused as `/plan`'s Stops row "A path refused" says is refused here too, and that row says what the refusal shows and what resumes it, with this skill's call in place of `/plan` | The key | The key added, then `/grill` again |
| `--self-rule` without the keys | `--self-rule` is given and the `plan.yaml` found does not hold `self_rule: on` and `next_entry: on` | A refusal that names the two keys and their values | The two keys set to `on`, then `/grill` again, or `/grill` without `--self-rule` |
| `--self-rule` for an entry under "Not yet specified" | `--self-rule` is given and `<entry>` stands under "Not yet specified" | A refusal that names the entry and `/roadmap add <entry>`, which names its gate | `/roadmap add <entry>`, then `/grill` again, or `/grill` without `--self-rule` |
| An unknown bar | `design_bar` or `--bar` is not `industry`, `state-of-the-art` or `novel` | The three values | A value of the three, then `/grill` again |
| The configured effort cannot apply | Under Claude Code, the effort variable check of `plan-orchestration`'s "Launching an agent" finds the variable set ("Steps / Looking up a fact" 1); no lookup agent starts, and the interview goes on with the session's own reads | The variable's value, in the next round | The variable unset, then lookup agents in a new session |
| The runner is not known | The runner check of `plan-orchestration`'s "Launching an agent" finds both runners or neither ("Steps / Looking up a fact" 1); no lookup agent starts, and the interview goes on with the session's own reads | What that section's refusal shows, in the next round | A session started on one runner, then lookup agents in it |
| The configuration names another runner | The configuration read of `plan-orchestration`'s "Launching an agent" finds a flat form fixed to the other runner, or a block form without the session's block ("Steps / Looking up a fact" 1); no lookup agent starts, and the interview goes on with the session's own reads | The runner the file is fixed to, or the missing block, in the next round | The plan configuration changed, or the session started on the runner it names, then lookup agents |
| No rollout of the agent | Under Codex, the agent id of `plan-orchestration`'s "Launching an agent" finds no rollout of a lookup agent, or more than one ("Steps / Looking up a fact" 4); nothing that agent found is used | The task name and the files found | The rollouts put right, then the lookup started again |

## Anti-patterns

| Anti-pattern | Why it fails | Do instead |
|---|---|---|
| Asking the user for a fact the skill can look up | The user's answer is a recollection, and it costs the user's time | Look the fact up and ask only the decision that rests on it ("Steps / Looking up a fact") |
| A decision asked while a decision it waits on is open | The user answers without the answer it depends on | Hold it for a later round (Steps 4) |
| An option chosen or recommended for costing less | The work it leaves undone comes back as a later item | Recommend the better design and name the cheaper option as the lazy option ("The decision form") |
| A reference line from memory | Its claim cannot be checked | Read the source in this session and cite its `path:line` or the URL fetched ("The decision form") |
| Batching the writes to the end | A compaction loses the answers, and the next round is drawn from state that is not written | Write each answer in the turn it settles ("Steps / Writing what settled") |

## Rules

- A fact is looked up, never asked.
- A decision is the user's: nothing is written as settled without the user's answer, or a quoted ruling ending "(self-rule)" that settles it as the orchestrator's choice, or, under `--self-rule`, the recommendation for a decision outside the six kinds of Steps 6, as the orchestrator's choice.
  - A quoted ruling that holds the entry's changed text is the answer to the roadmap diff: the user's answer when its bullet ends "(the user)", and the orchestrator's choice when it ends "(self-rule)".
  - The user reviews the orchestrator's choice in the choices file, as `plan-orchestration`'s `references/self-rule.md`, "The choices file", says.
  - A carried ruling is the user's answer to the decisions it settles.
- Every answer is written in the turn it settles, before the next round is drawn up.
  - A carried ruling, and a roadmap diff a quoted ruling states, are written at the first write of Steps 8.
- No option exempts code from the standards pages: a design ruling decides what is built, while every line is written to the standards pages so that people can read, use and maintain it.
