---
name: researcher
description: "Take an idea to results and a paper. novelty: a page of closest prior work, verdicts per claim. idea: README questions and claims. research: six stages, SLURM jobs, to results and a resumable README, at your stops or unattended; adopt for one underway. readme: README and code README redrafted for a newcomer. full: idea, research, manuscript. integrity: checks of references, claims, numbers, figures, ethics. manuscript: writing, review, revision. revision: referees' new results, then revision. Triggers on: /researcher novelty|idea|research|readme|full|integrity|manuscript|revision, is this idea new, sharpen my research idea, from a sketch to a research question, take my idea to results, run the experiments of my project, continue my research project, adopt a project underway, update my project's README, from an idea to a paper, check the integrity of my manuscript, ethics check of a paper, take my draft through review and revision, the referees asked for more experiments, revise with new results."
metadata:
  version: "4.0.0"
---

# From a research idea to results and a manuscript

`/researcher novelty` leaves a page of the closest prior work on each claim of an idea, with a verdict per claim, and a `.bib` of the works it confirmed, both in the project's `notes/`, and `/researcher idea` takes a rough sketch to research questions and claims in rounds of the interview and leaves a progress file and a novelty page per round in `notes/` and the questions and claims in the project's `README.md`. `/researcher research` takes the project through the stages Frame, Build, Baseline, Experiments, Compare and Consolidate, with each claim held to a target the user approves, each paper held to the level of its venue, a builder and a reviewer for each piece of code and every job on a cluster through the scheduler. It leaves the code, the results, the logs, the proofs, the reports of the level judge, a page for each pivot, the record of the experiments and a `README.md` from which a new session resumes, in the layout of `references/project_layout.md`; `/researcher research adopt` continues a project underway the same way, `/researcher readme` brings a project's `README.md` and the `README.md` and `.depositignore` of its code folder to that layout and leaves them as the user approved their drafts, and `/researcher full` runs `idea`, then `research` and `manuscript`, leaving what each of them leaves. `/researcher integrity` checks a finished manuscript with a fresh integrity agent and a compliance agent, and `/researcher manuscript` takes a manuscript through the stages from the writing on: Stage 2 the writing, Stage 2.5 the first integrity check, Stage 3 the review, Stage 4 the revision, Stage 3' the re-review, Stage 4' the re-revision and Stage 4.5 the final integrity check, and a run of either leaves behind the run's state, each integrity record and each compliance report, each a file of its own in its run folder (Rules). `/researcher revision` answers the referee comments on a paper of a project: each comment that needs new results is run as a campaign of the stages of `research`, and then `/paper revision` and the stages of `manuscript` for comments in hand run with the new results, leaving the new results in the project as `research` leaves them, the revised paper with its response letter, and a run folder as `manuscript` leaves it. A project runs under a manual, an automatic or an unattended setting. Under the unattended one, the runs go on by themselves from the user's one approval to the results or to a finished draft, and leave a list of the choices they made in `notes/` (`references/unattended.md`).

## Quick start

```
/researcher full <project folder> [<sketch file>]                   take a rough idea to a paper: idea, then research and manuscript as it shows them and you confirm, or by itself after your one approval when unattended
/researcher full <sketch, more than two words>                      take a rough idea typed in the call to a paper, as the line above; the first message asks for the project folder
/researcher idea <project folder> [<sketch file>]                   take a rough sketch to research questions and claims in rounds of the interview, and write them into the project's README.md
/researcher idea <sketch, more than two words>                      take a rough sketch typed in the call through the interview, as the line above; the first message asks for the project folder
/researcher novelty <idea> [<project folder>]                       search the closest prior work on each claim of an idea, a sentence in quotes or a file, and write a page with a verdict per claim and a .bib
/researcher research <project folder>                               take the project's research questions to results through six stages, or resume it from its README.md at the stage that stands
/researcher research adopt <project folder>                         read a project underway that research did not start, and continue it from the first stage not done
/researcher readme <project folder>                                 draft the project's README.md and its code README in the newcomer's layout, and write them after you approve the drafts
/researcher manuscript <project folder>                             write the paper from the project's materials, then check it, review it, revise it and check it again
/researcher manuscript <project folder> --manuscript <name>         write a further paper of the project in manuscript-<name>/, with the same checks, review and revision
/researcher manuscript <main.tex>                                   take a draft that exists from the first integrity check through review, revision and the final check
/researcher manuscript <main.tex> <comments file>                   take a draft with review comments in hand: the first integrity check, then the revision for the comments
/researcher revision <project folder> <comments file> [--manuscript <name>]  answer referee comments on a paper of the project: new results by campaigns of research, then the revision, its response letter and the checks
/researcher integrity <main.tex>                                    check a finished manuscript at the full depth: references, citations, data, originality, claims, the ethics check last
/researcher integrity pre-review <main.tex>                         the same check at the sampled depth of the check before a review
```

## Use instead

| When | Use |
|---|---|
| A paper to write, with no integrity check and no review stage | `/paper full` |
| A paper to plan chapter by chapter before it is written | `/paper plan` |
| A literature search or a literature review only | `/paper lit-review` |
| A manuscript's citations to check against their sources, with no review stage | `/paper citation-check` |
| A manuscript to convert to another format or citation style | `/paper format-convert` |
| A one-page abstract, for which the stages cost more than they give | `/paper abstract-only` |
| A review of the author's own paper by a panel of reviewers and an editor, with no integrity check | `/paper-review-panel` |
| A revision for comments in hand, with no new results to make and no integrity check | `/paper revision` |
| A run already under way in a mode of `paper` or `paper-review-panel`, whose entry the user keeps | that mode of that skill |
| Someone else's paper to review as its referee | `/referee` |
| The prose of a draft to check | `/writing` |
| A design decision of a roadmap entry to settle before its plan opens | `/grill` |
| Code work on a tool or a product that has a roadmap, built step by step in worktrees | `/plan-orchestration` |

## What it reads

1. The call, as Quick start gives it: the mode, the depth of `integrity` and the arguments. `<idea>` is a sentence in quotes, or the path of a file that holds it, and is read from the file when it names a file that exists; every other argument is a path, except in a call of `idea` or `full` with more than two words after the mode, which reads the whole text after the mode as its sketch, a first word that looks like a path included, makes no folder from it, and in place of the refusal "No project folder" asks in its first message for the `<project folder>`, the stop "The project folder", before the mode's first item. A call of `novelty` with no `<idea>`, or with one that holds no word, is the refusal "No idea given". A call of `idea` with no argument is the refusal "No project folder", and its `<project folder>` that does not exist is made, a new project (Steps, "idea" item 3). A `<sketch file>` that does not exist is the refusal "No sketch file". A call whose `<main.tex>` is missing or does not exist is the refusal "No manuscript". For `manuscript`, `novelty` and `revision`, a `<project folder>` that does not exist is the refusal "No project folder". A `<comments file>` that does not exist, or a call of `revision` with no `<comments file>`, is the refusal "No comments file". A call of `research`, `research adopt`, `readme` or `revision` with no `<project folder>`, or of `full` with no argument, is the refusal "No project folder". For `readme`, a `<project folder>` that does not exist or is empty is the refusal "No project folder". For `research` and `full`, a `<project folder>` that does not exist is made, a new project ("research" item 3, "idea" item 3). For `research adopt`, a `<project folder>` that does not exist or is empty is the refusal "Nothing to adopt". The `<name>` of `--manuscript` is one folder name of letters, digits, `-` and `_`, and any other `<name>`, or a `--manuscript` with no `<name>`, is the refusal "No manuscript name".
2. The manuscript: the main `.tex`, the files it inputs and includes, and its `.bib`, read by the integrity agent and the compliance agent.
3. The project folder: the `<project folder>` of the call, for a call given a `<main.tex>` the parent of the manuscript's folder, and for `novelty` with no `<project folder>` the folder the session runs in. For `integrity` and `manuscript` it holds the record of the experiments and the run folders, for `novelty` and `idea` its folder `notes/` holds the novelty pages, the `.bib` beside each page and the progress files they write, and for `research`, `research adopt`, `readme`, `full` and `revision` it holds the layout of `references/project_layout.md`, or a project's own folders that its README records.
   - For `revision`, the project folder holds a `README.md` whose `### The stage and campaign that stand` under `## Working state` names a stage of `research`, or the end of `research` that "research" item 17 writes, the README that `research` and `research adopt` write, and a project folder with no such README is the refusal "No project of research", which names `research adopt` and `research` as the modes to run first.
   - For `revision`, the manuscript's folder is `<project folder>/manuscript/`, or `<project folder>/manuscript-<name>/` with `--manuscript <name>`, and the manuscript is the `main.tex` of that folder, and a manuscript's folder with no `main.tex` is the refusal "No paper to revise", which names `manuscript` as the mode to run first.
4. The record of the experiments, the file `experiment-record.yaml` in the project folder: the `experiment_intake_declaration` and the `experiment_provenance[]` of Schema 9 in `references/handoff_schemas.md`, "Experiment Provenance Intake". The `research` mode writes it at its last stage. A project with no such file gets the stop "The record of the experiments".
5. The `paper` skill's folder, with its `SKILL.md`, found from this skill's folder with every link resolved: the folder of that name beside it, and otherwise the folder of that name in a group folder beside this skill's group folder. A folder found in neither place, or that holds no `SKILL.md`, is the refusal "A skill not installed" for `integrity`, `manuscript`, `research`, `research adopt`, `full` and `revision`, and the refusal "No paper for the novelty check" for `novelty` and `idea`, each naming both paths.
6. The `paper` skill's `templates/lookup.py`, in the folder of item 5, run as `python3 '<the paper skill's folder>/templates/lookup.py'` by the integrity agent in `integrity`, `manuscript` and `revision`, by the session in `novelty`, a run of `novelty` inside `idea` or `research` included, and by the session for the venue level and the dataset of Frame in `research`. A folder that holds no such file is the refusal "lookup.py not found" for `integrity`, `manuscript`, `research`, `research adopt`, `full` and `revision`, and the refusal "No lookup.py for the novelty check" for `novelty` and `idea`.
7. For `manuscript` and `full`, and for `research` and `research adopt` before the approval of an unattended run that ends at a draft, the `paper-review-panel` skill's folder, with its `SKILL.md`, found as item 5 finds the `paper` skill's folder. A folder found in neither place, or that holds no `SKILL.md`, is the refusal "A skill not installed".
8. The environment variables `S2_API_KEY`, `OPENALEX_API_KEY` and `CROSSREF_POLITE_EMAIL`, each optional and never printed, read by `lookup.py`.
9. For `integrity`, `manuscript` and `revision`, the two role pages the session reads and follows: `agents/pipeline_orchestrator_agent.md` for directing the stages, and `agents/state_tracker_agent.md` for the structure of the run's state.
10. The two role pages of the agents the session starts: `agents/integrity_verification_agent.md`, read by the integrity agent, and `agents/compliance_agent.md`, read by the compliance agent.
11. The pages the integrity agent is given with its role page: `references/integrity_review_protocol.md`, `references/plagiarism_detection_protocol.md`, `references/claim_verification_protocol.md`, `references/ai_research_failure_modes.md`, `references/ethics.md` and `references/handoff_schemas.md`.
12. The pages the compliance agent is given with its role page: `references/compliance_checkpoint_protocol.md`, `references/prisma_trAIce_protocol.md`, `references/raise_framework.md`, `references/ai_research_failure_modes.md` and `references/handoff_schemas.md`.
13. The pages the session reads at the step that names them: `references/pipeline_state_machine.md`, `references/mode_advisor.md`, `references/two_stage_review_protocol.md`, `references/external_review_protocol.md`, `references/score_trajectory_protocol.md`, `references/reinforcement_content.md`, `references/compliance_checkpoint_protocol.md`, `references/ai_research_failure_modes.md`, `references/ethics.md`, `references/reproducibility_audit.md`, `references/artifact_reproducibility_pattern.md`, `references/progress_dashboard_template.md`, `references/team_collaboration_protocol.md`, `templates/pipeline_status_template.md`, `references/integrity_check.md` and `references/checkpoints.md`, and for `novelty`, and for `idea` and `research`, which run it, `references/novelty_page.md`.
14. The worked runs the session reads before its first stage: `examples/full_pipeline_example.md`, a run from Stage 2, `examples/mid_entry_example.md`, a run from Stage 2.5, and `examples/integrity_failure_recovery.md`, a failed first check and its correction round.
15. An unfinished run of the same mode for the same manuscript: a run folder in the project folder whose `state.json` holds a `pipeline_state` of `running`, `awaiting_confirmation` or `paused`. That `state.json` names the same manuscript's folder in `manuscript_folder`, and a run whose `state.json` names none counts as `manuscript/`. Its mode is the `mode` its `state.json` names, which a run of `revision` writes (Steps 3), and for a `state.json` that names none the `<mode>` of its folder's name `researcher-runs/<mode>-<date>/`.
16. For `novelty`, and for the venue level's papers in `research`, the `paper` skill's `agents/citation_compliance_agent.md`, "Looking a reference up", which the Rules bullet on `lookup.py resolve` names, read by the session before its first `resolve`.
17. For `idea`, the sketch: the `<sketch file>` of the call, the call's text when item 1 reads it as the sketch, or else the words the user gives when the first message asks for them.
18. For `idea`, the project's `README.md`, when it exists: its section "Research questions and claims", read for a reopening with the target of each claim, and its other sections, left as they stand, a README in the old layout being the stop of Steps 1.
19. For `idea`, the progress files `notes/idea-<YYYY-MM-DD>.md` of the project folder, `-2`, `-3` and so on included, of which only the newest is read, for the choices it holds still open.
20. For `research`, `research adopt`, `full` and `revision`, the project's `README.md`, its entry file, read first, in the sections of `references/project_layout.md`, "The README": its `### The stage and campaign that stand` under `## Working state`, which names the stage that stands for a project `research` started, and its `### Cluster facts`, the cluster's facts as the README records them, which Frame asks once and no later run asks again; a README in the old layout is the stop of Steps 1.
21. For `research`, `research adopt` and `revision`, the files of the project that the completion criteria of the stages name: `code/`, `code/results/`, `code/attic/README.md`, `logs/` and the briefs and reports of `notes/code/`, or the project's own folders that `### Where things live` names.
22. For `research`, `research adopt`, `readme` and `revision`, the pages the session reads: `references/research_stages.md` at each stage ("research" items 4 to 17, "research adopt" items 1 and 2), `references/targets.md` at "targets" items 1 to 4 and at each item that names one of its sections, `references/pivot_page.md` at a pivot ("pivot" items 2 to 7), `references/project_layout.md` ("research" items 1, 3, 14 and 16, "research adopt" item 3, "readme" items 1 to 5), `references/research_brief.md` ("research" item 6), `references/slurm.md` at each job ("research" item 10), and `references/handoff_schemas.md`, Schema 9, with `references/artifact_reproducibility_pattern.md` for the record of the experiments ("research" item 17), each read in `revision` at the item of "research" that "revision" items 3 to 5 run.
23. The three role pages of the agents of `research`: `agents/research_builder_agent.md`, read by the builder, and `agents/research_reviewer_agent.md`, read by the reviewer, each given `references/slurm.md` with it ("research" items 7 and 8), and `agents/level_judge_agent.md`, read by the level judge ("targets" item 3, "research" item 15, and "pivot" item 6 under the unattended setting). The campaigns of `revision` start the first two.
24. For `full`, the README's section `## Next`, which records the modes `full` runs, in order, with the mode that stands ("full" item 1).
25. For `readme`, and for `research adopt` at its item 3, the files the rewrite drafts from ("readme" item 1):
    - The project's `README.md`, when it exists.
    - The `README.md` and the `.depositignore` of the project's code folder, found as "readme" item 1 gives it, when they exist.
    - The project's files: the code, the results, `code/attic/README.md`, the notes with the novelty pages, and the manuscript of each manuscript's folder.
26. For `research` and `research adopt`, the sources of a venue level: the reviewer guidelines of the paper's venue, and three to five of the venue's recent papers, the ones the user names among them ("targets" item 2). A source that cannot be read is handled as that item says.
27. For `research`, `research adopt` and `revision`, and for `manuscript` before the approval of an unattended run, on a project with a claim that has no target, the places that hold its earlier wordings: the novelty pages, the progress files of `idea`, the README's git history when the project is in a git repository, any manuscript of the project, and the `targets` and the `way_back` of an unfinished run's `state.json` ("targets" item 4).
28. `references/unattended.md`, read when the user names the unattended setting and at each stop of a run under it, with the list of choices its README or its `state.json` names.

## Steps

Steps 1 to 6 run in order for `integrity`, `manuscript` and `revision`, which needs Steps 4 and 5 for its integrity checks. A run of `novelty`, `idea`, `research`, `research adopt` or `readme` runs Steps 1 and then Steps 6, and skips Steps 2 to 5, since it has no run folder, no record of the experiments to read, no `state.json` and no compliance questions. A run of `full` runs Steps 1 and then Steps 6, and runs Steps 2 to 5 for its run of `manuscript` when it reaches it ("full" item 6). Under the unattended setting, each stop an item names, and each answer or confirmation of the user it asks for, is settled as `references/unattended.md` gives, which also says which stops wait.

1. Read the call and settle the mode, the depth and the entry stage.
   - The call's first word after `/researcher` is the mode: `novelty`, `idea`, `research`, `readme`, `full`, `integrity`, `manuscript` or `revision`, and `research adopt` is the adopt mode of `research`.
   - Check the folders and the file of "What it reads" 5 to 7 first, before anything is written.
   - Check the arguments as "What it reads" 1 gives them.
   - For `idea`, `research`, `research adopt`, `full` and `revision`, a project's `README.md` in the old layout of `references/project_layout.md`, "A README in the old layout", is the stop "A README in the old layout", once the project folder is known, before any item of the mode and before the next bullet's checks.
   - For `revision`, check the project folder and the manuscript's folder as "What it reads" 3 gives them.
   - `/researcher integrity <main.tex>` runs the check at the depth of Mode 2 of `agents/integrity_verification_agent.md`, the full depth of the final check.
   - `/researcher integrity pre-review <main.tex>` runs the check at the depth of Mode 1, the sampled depth of the check before a review.
   - `/researcher manuscript <project folder>` enters at Stage 2, and `/researcher manuscript <project folder> --manuscript <name>` enters at Stage 2 for the paper in `<project folder>/manuscript-<name>/`.
   - `/researcher manuscript <main.tex>` enters at Stage 2.5, which a draft that enters midway never skips.
   - `/researcher manuscript <main.tex> <comments file>` enters at Stage 2.5 and goes on to Stage 4 with the comments file, as the row "INIT, Stage 4" of `references/pipeline_state_machine.md`, "Normal Flow Transitions", gives.
   - `/researcher revision <project folder> <comments file> [--manuscript <name>]` runs its subsection, "revision", on the `main.tex` of the manuscript's folder of "What it reads" 3, with the split of the comments ("revision" item 2) as its entry stage.
   - `/researcher novelty <idea> [<project folder>]` and `/researcher idea <project folder> [<sketch file>]` or `/researcher idea <sketch, more than two words>` run their subsections, with no depth and no entry stage.
   - `/researcher research <project folder>`, `/researcher research adopt <project folder>`, `/researcher readme <project folder>` and `/researcher full <project folder> [<sketch file>]` or `/researcher full <sketch, more than two words>` run their subsections, "research", "research adopt", "readme" and "full", with no depth and no entry stage.
   - A call with no mode word that asks whether an idea, a claim or a method is new, or for the closest prior work to one, is the stop "The entry point" with the line of `novelty` and the idea taken from the call.
   - A call with no mode word that asks to shape a sketch or a rough idea into a research question or claims is the stop "The entry point" with the line of `idea`.
   - A call with no mode word that asks to take an idea to results, or to run the experiments of a project, is the stop "The entry point" with the line of `research`.
   - A call with no mode word that asks to continue a research project is the stop "The entry point" with the line of `research` when the project's README names a stage of `research` in `### The stage and campaign that stand` under `## Working state`, and with the line of `research adopt` otherwise.
   - A call with no mode word that asks to bring a project's README up to date, or to rewrite it or its code README for a newcomer, is the stop "The entry point" with the line of `readme`.
   - A call with no mode word that asks to go from an idea to a paper is the stop "The entry point" with the line of `full`.
   - A call with no mode word that asks for new experiments, new analyses, another dataset or another baseline that referees asked for, such as "the referees asked for more experiments", is the stop "The entry point" with the line of `revision`.
   - Any other call that matches no line of Quick start is read against `agents/pipeline_orchestrator_agent.md`, "1. Intent Detection", and `references/mode_advisor.md`, and the line it matches is the stop "The entry point".
   - A request that only one function fits, such as a citation check alone, is answered with the skill of its row in "Use instead", and no run starts.
   - Done when the mode, its depth or its entry stage where the mode has one, and its inputs are known, or a refusal is raised.
2. Look for an unfinished run of "What it reads" 15.
   - Such a run is the stop "An unfinished run", with its Progress Dashboard.
   - Offer only a run of the same mode whose `manuscript_folder` is the manuscript's folder of the call: `manuscript/`, `manuscript-<name>/` for a call with `--manuscript <name>`, or the folder of the `<main.tex>`.
   - A run the user continues writes into its own run folder, goes on from the stage its state names, and skips Steps 3 to 6.
   - Done when no unfinished run stands, or the user has chosen to continue it or to start a new run.
3. Make the run folder and the run's state.
   - The run folder is `researcher-runs/<mode>-<date>/` in the project folder, beside the manuscript's folder, with `<date>` the local date, `date +%Y-%m-%d`.
   - When that folder exists, the run takes `<mode>-<date>-2`, then `-3`, and so on.
   - Both depths of `integrity` use the mode name `integrity`.
   - Write `state.json` in the run folder, in the structure `agents/state_tracker_agent.md`, "Tracked State Structure", gives, with `entry_point`, `current_stage`, `pipeline_state: initializing` and `pipeline_version` set to this skill's `metadata.version`.
   - Write `manuscript_folder` into `state.json` with them: the manuscript's folder of the call relative to the project folder, such as `manuscript/` or `manuscript-<name>/`.
   - For `revision`, write `mode: revision` into `state.json` with them.
   - When the project's README names unattended as the setting that stands, with an approval that is neither ended nor replaced, write the setting into `state.json` as `agents/state_tracker_agent.md`, "The keys of the setting and the targets", gives.
   - Write `material-passport.yaml` in the run folder, in the form of Schema 9 of `references/handoff_schemas.md`: `origin_skill: researcher`, `origin_mode` the mode, `origin_date`, `verification_status: UNVERIFIED`, a `version_label`, the `repro_lock` key and an empty `compliance_history[]`.
   - For a draft that enters midway, run the check of `agents/pipeline_orchestrator_agent.md`, "Mid-Entry Material Passport Check", on the draft, and write into `material-passport.yaml` what it finds: the fields of a passport the draft carries, and the `verification_status` and `version_label` the check gives.
   - Done when the run folder holds `state.json` and `material-passport.yaml`.
4. Read the record of the experiments of "What it reads" 4.
   - A project folder with no `experiment-record.yaml` is the stop "The record of the experiments", asked once for the run.
   - When the paper has experiments, build the record with the user from the project's result files, one entry per experiment in the form of Schema 9, `experiment_intake_declaration.status: experiments_declared`, and write it to `experiment-record.yaml` in the project folder.
   - When it has none, write `experiment-record.yaml` with `experiment_intake_declaration.status: no_experiments_declared` and an empty `experiment_provenance[]`.
   - Copy its `experiment_intake_declaration` and its `experiment_provenance[]` into `material-passport.yaml`, where Schema 9 carries them.
   - Done when `experiment-record.yaml` stands in the project folder and `material-passport.yaml` holds its two fields.
5. Show the run's configuration and its budget: the stop "The run's configuration".
   - When the project's README still names the unattended setting and its approval is used up, ask whether this run is to be unattended before anything else of this item and before any stage runs, as `references/unattended.md`, "Where the setting holds", gives.
   - When the user asks for an unattended run in words and no approval stands, ask for the approval at this stop, as `references/unattended.md`, "The one approval", gives, and run "targets" item 4 before it where that section asks for it.
   - For `manuscript`, show the configuration in the form `agents/pipeline_orchestrator_agent.md`, "Communication format when recommending", gives: the entry stage and the run of each stage, Stage 2 `/paper full`, Stage 3 `/paper-review-panel full`, Stage 4 and Stage 4' `/paper revision` and Stage 3' `/paper-review-panel re-review`.
   - For `revision`, show the order of "revision" with the run of each part: `/paper revision-coach` for the split, a builder and a reviewer for each piece of code and the jobs of each campaign, Consolidate, Stage 2.5, the coaching, Stage 4 `/paper revision`, the completeness check and Stage 4.5.
   - Explain the difference between the depths and between the runs, as the mode recommendation of that page asks, and say that the integrity checks cannot be skipped.
   - For a draft that enters midway, show the prerequisites of its entry stage as `agents/state_tracker_agent.md`, "6. check_prerequisites" and "Material Gap Detection", give them, and the result of the passport check of Steps 3: a prior integrity report informs the first check and never replaces it.
   - Estimate the token cost of the run from the manuscript's length and the mode.
   - Beside it, give the interaction-count budget: the round-trip caps the run enforces and the worst-case round-trip total they imply for the mode.
   - The caps are 2 full revision loops (Stage 4 and Stage 4'), one revision run for the minor items of a Minor decision at Stage 3', 8 coaching rounds after Stage 3, 5 after Stage 3', 8 coaching rounds of an external review, 3 correction rounds at each integrity check, one prose review after them with at most two `/paper revision` runs, and the added revision runs of the next bullet.
   - The added revision runs, for `manuscript` and `revision`, are at most one of each kind in a run of the mode: one for the wording of a claim stated off its target and one for new results of `research` (`references/checkpoints.md`, "Each claim beside its target" and "The way back to `research`"), and under the unattended setting one for the items an incomplete revision left (`references/unattended.md`, "The checkpoints").
   - For `revision`, write `pipeline_state: running` into `state.json` once the user confirms, as `agents/pipeline_orchestrator_agent.md`, "Writing the run's state", gives for a checkpoint passed.
   - For `revision`, the caps are one `/paper revision` run for the comments file, 8 coaching rounds of an external review, 3 correction rounds at each integrity check, one prose review after them with at most two `/paper revision` runs, the added revision runs above, and for each campaign the counts of `research`: 3 returns of a campaign to its own start, 2 returns of a piece of code to a builder after its first review, each builder's report sent back once before its review, 2 implementation causes for one result, and the two counts of methods of the setting, the methods in a row that bring a claim no closer to its target and the methods in total.
   - Ask, for the compliance agent, the AI tools used, each with its name, version, developer, stage and purpose, and the intended venue, the `user_metadata` of `agents/compliance_agent.md`, "Input contract".
   - Done when the user has confirmed the configuration, with each setting the user adjusted and the answers to the compliance questions written in `state.json`.
6. Go on with the subsection of the mode: "novelty", "idea", "research", "research adopt", "readme", "full", "integrity", "manuscript" or "revision".
   - Done when that subsection's last item is done.

### novelty

The session does every item of this subsection itself, with no agent (Rules). `<lookup.py>` below is `python3 '<the paper skill's folder>/templates/lookup.py'` ("What it reads" 6).

1. State the claims of the idea.
   - Read the idea as "What it reads" 1 gives it, or, inside `idea`, take the candidate claims of the round of the interview ("idea" item 5), inside the early check of `research` the claims no novelty page covers ("targets" item 3), and inside a pivot the claims of its alternatives ("pivot" item 4).
   - Write each claim as one sentence that says what the idea holds to be new: a method, a result, or a use of a known method on a new problem.
   - Number the claims `C1`, `C2` and so on, and show them before any search.
   - An idea that holds no claim the session can state is the stop "No claim to check", which asks the user for one.
   - Done when each claim is shown as one numbered sentence.
2. Search for the closest prior work on each claim, three searches per claim.
   - Run `<lookup.py> search '<the claim's own key terms>'`, three to six terms and never a sentence, since arXiv reads a sentence as its words joined by AND and can answer "not found" for it.
   - Run `<lookup.py> search '<the key terms a paper that had done it would use>'`: the field's own names for the method, the task and the result.
   - Make one web search with the claim's key terms.
   - Write down each query with where it ran, how many records it gave, and each index `lookup.py` left out with the reason it printed, for the page.
   - A claim whose two `lookup.py search` runs left out every index and whose web search found nothing is the stop "The searches did not run", which shows the reasons and asks the user to run the check again; such a claim gets no verdict.
   - Done when each claim has its three searches, each with its query, where it ran, its count and the indexes left out, or the stop is raised.
3. Pick the nearest works of each claim, at most five per claim, and read each one.
   - The nearest works are the records whose method, task or result comes closest to the claim, judged from their titles and then from the text read.
   - Read the abstract, or the passage that bears on the claim, of each nearest work in this run: from `<lookup.py> index-abstract '<DOI or arXiv ID>' --into '<folder>'`, `<folder>` a temporary folder made with `mktemp -d` before the first `index-abstract` of the run, or from the page the web search found.
   - A statement of what a work does rests on the text read in this run, and a work with no text read is not a nearest work.
   - Done when each claim has at most five nearest works, each with the text read for it.
4. Confirm each nearest work as the Rules bullet on `lookup.py resolve` says.
   - A confirmed work keeps the record `resolve` printed: its authors, year, title, venue and DOI or arXiv ID.
   - A work that is not confirmed is not cited as a reference: it moves to the list of works found and not confirmed, with what was searched and what `resolve` printed, and no verdict rests on it alone.
   - Done when each nearest work is confirmed with its record, or is on the list of works not confirmed.
5. Give each claim its verdict, `new`, `partly done` or `done`, with the reason, from the confirmed works alone.
   - `done`: a confirmed work already does what the claim says.
   - `partly done`: confirmed works do part of what the claim says, and the reason names the part the idea adds.
   - `new`: the reason says, in the same sentence, that no closer work was found by these searches, and names each index a search of the claim left out.
   - The reason of a `new` or a `partly done` verdict names each work found and not confirmed for that claim, so that a reader checks it.
   - Done when each claim has its verdict and its reason.
6. Write the page in the form of `references/novelty_page.md`, and the `.bib` of its confirmed works beside it.
   - The page is `notes/novelty-<YYYY-MM-DD>.md` in the project folder ("What it reads" 3), with `<YYYY-MM-DD>` the local date, `date +%Y-%m-%d`, and `notes/` made with `mkdir -p '<project folder>/notes'` when it is missing.
   - When that file exists, the page takes `novelty-<YYYY-MM-DD>-2.md`, then `-3`, and so on.
   - Per claim, the page gives the nearest works with their records, what each already does, what the idea adds beyond them and the verdict with its reason, then the works found and not confirmed, then the searches made with the indexes left out.
   - The `.bib` is `notes/novelty-<YYYY-MM-DD>.bib`, with the page's suffix, holding one entry per confirmed work, a work that is a nearest work of several claims written once: the standard output of `<lookup.py> bibtex '<DOI or arXiv ID>'`, appended when the command exits 0.
   - A confirmed work for which `bibtex` prints no entry, or that has no DOI and no arXiv ID, is named on the page as having no entry, with what `bibtex` printed.
   - Remove the temporary folder of item 3 with `rm -r '<folder>'`, when item 3 made one.
   - Done when the page, read back, holds every claim with its verdict and every search with its query, the `.bib` holds an entry for each work the page does not name as having none, and no temporary folder of the run is left.
7. End the run.
   - Name the page and its `.bib` by their paths, and give each claim with its verdict.
   - Say how the page reaches `paper`: the user names the `.bib` in the Existing Materials row at `paper`'s intake, so that the literature strategist starts from the confirmed works and still runs its own search (Phase 1); the page is not given as the user's own sources that let Phase 1 be skipped.
   - Inside `idea`, this item is left out, and the verdicts go into the next round of the interview ("idea" item 7).
   - Inside `research`, this item is left out, and the page goes to the level judge ("targets" item 3) or onto the pivot page ("pivot" item 4).
   - Done when the message is sent.

### idea

The session holds the interview itself, in rounds of the interview, with no skill invoked and no agent started (Rules): a fact a file of the project, `lookup.py` or a web search gives is looked up by the session and not asked. The choices of the idea are the problem, the claim, the baseline, the metric, and the result that would show it works. The claim waits on the problem, the baseline and the metric wait on the claim, and the result that would show it works waits on the baseline and the metric.

1. Look for an interview left unfinished: the newest progress file of "What it reads" 19, when it holds a choice still open.
   - Such a file is continued: its settled answers stand, its open choices are drawn again (item 4), and the first round of the interview says that it continues from that file and that answers to an earlier round of the interview are given again against this one.
   - An interview continued skips items 2 and 3.
   - It adds the path of the call's `<sketch file>`, when the call gave one, to the progress file it continues.
   - A call from `research` ("targets" item 3, "pivot" item 7) continues only a progress file that quotes the reopening evidence of that call, and otherwise goes on at item 2 whatever the newest progress file holds.
   - Done when the newest progress file holds no choice still open, or none exists, or the interview continues from it at item 4.
2. Look for a reopening: a `README.md` whose section "Research questions and claims" holds research questions and claims, when the newest progress file holds no choice still open, or none exists, or the call comes from `research`.
   - The reopening evidence is what changes the research questions:
     - the pivot page, when a pivot of `research` sends the work here;
     - the level judge's report, when the early check of `research` sends it here;
     - otherwise what the user gives at the stop "A reopening", which shows the research questions and claims that stand.
   - The choices the reopening evidence bears on are open again, each with the reopening evidence beside it, and the other choices stand as the section gives them.
   - A choice that the pivot page settles is not asked again: it is written as settled, with the choice of the pivot as its answer.
   - Done when no reopening stands, or the reopened choices and the reopening evidence are known.
3. Take the sketch and write the progress file.
   - The sketch is the `<sketch file>` of the call, or the call's text when "What it reads" 1 reads it as the sketch; with neither, ask for it in the first message, the stop "The sketch". A reopening takes the section that stands and the reopening evidence in place of a sketch.
   - Make the project folder with `mkdir -p '<project folder>/notes'` when it does not exist, a new project.
   - Write the progress file `notes/idea-<YYYY-MM-DD>.md`, with `<YYYY-MM-DD>` the local date and `-2`, `-3` and so on when that file exists: the sketch, or the reopened section with the reopening evidence, as quoted text, then one line per choice of the idea, `open` or `settled: <the answer>`, then a list of the novelty pages of the interview, empty at the start, or for a pivot with the novelty page of its chosen alternative.
   - The progress file also holds the path of the `<sketch file>`, when the call gave one.
   - Done when the progress file, read back, holds the sketch and every choice of the idea.
4. Draw the choices: each choice of the idea settled or open, each open one with the choices it waits on.
   - Look up each fact a choice needs, as the paragraph above says, before the choice is drawn: a dataset or a baseline the project's files name, a work in the literature.
   - Draw the options of each choice to ask, the claim choice's options among them.
   - Done when every choice is marked settled or open, and the choices to ask in the next round of the interview are every open choice whose prerequisites are settled, each with its options.
5. Check the candidate claims of the next round of the interview: run `novelty` once over them, as "novelty" items 1 to 6 give it, one page for the round.
   - The candidate claims are each option of the claim choice the next round will ask, and the claim a round settled that no novelty page of the interview has checked.
   - A settled claim the page finds `done` is the stop "A claim found done": the claim choice is open again, never with that claim as it stands.
   - An option found `done` is sharpened beyond the works the page names, or it is dropped.
   - Each sharpened option, and each option of a claim choice that this item opened again, drawn as item 4 draws options, is checked in one more run of `novelty`, with its own page.
   - A sharpened option found `done` in that run is dropped.
   - A candidate claim that a run of `novelty` gave no verdict, at the stop "The searches did not run", stays a candidate claim, unchecked, and this item checks it again after the user's answer.
   - A round with no candidate claim, such as a first round whose claim choice waits on the problem, runs no check.
   - Each page gives its section "The idea" as `references/novelty_page.md` gives it for a page made by `idea`.
   - Add each page's path to the progress file, and record each claim found `done` with the page that shows it.
   - Done when each candidate claim has its verdict on a page the progress file names, or the round has no candidate claim.
6. Go to item 10 when no choice is open and the settled claim has a verdict other than `done` on a page of the interview; a settled claim with no verdict goes back to item 5.
   - Done when the interview goes on to item 7 or to item 10.
7. Ask the round of the interview, in one message, the stop "A round of the interview".
   - In an `idea` that a pivot of an unattended run calls, no round waits: the run settles each choice as `references/unattended.md`, "The pivot", gives.
   - The message opens with the pages of item 5, each named, and a settled claim found `done` comes first as a choice of its own: a sharpened claim, another claim, or the claim dropped, which item 10 writes for a claim that has a target.
   - Each choice of the round of the interview has its lettered options, the pros and the cons of each, one recommendation with its reason, and the lazy option named, or "none" with the reason.
   - Each option of the claim choice is shown with its verdict and its page, or as unchecked with the stop "The searches did not run" named.
   - The message ends with the answer form: `<n> => <letter or text>` one line per choice, and `<n> Agree` to take the recommendation.
   - Done when the message is sent and the turn has ended.
8. Read the answers and write each one into the progress file as it settles, with the choices still open.
   - An answer that cannot be read as one of the options is asked again in the next round of the interview.
   - The user may answer part of a round of the interview, and the choices left open stay open.
   - A claim the user writes in place of an option is a settled claim that item 5 checks before the next round of the interview.
   - Done when the progress file, read back, holds each settled answer and marks each other choice `open`.
9. Go back to item 4.
   - Done when item 6 sends the interview on to item 10.
10. Show the section the README will hold, the stop "The end of the interview".
    - The section is `## Research questions and claims`: each research question, formed from the problem and the claims settled, then each claim with the result that would show it, the baseline and the metric, and the novelty page that covers it.
    - A claim that has a target is shown beside its approved wording, with each line of its target.
    - A claim that has a target is changed only by the user's answer or by a pivot made under the permission to pivot. A change by the user's answer is written as a `Changed` line of `references/targets.md`, "The target of a claim".
    - A claim that has a target and that was dropped, by the user in the interview or by the choice of a pivot, stays with its target, its "Stands" line reading `dropped by the user`.
    - `idea` changes no other line of a target.
    - A claim that a pivot replaces is shown as the one line that section gives for it.
    - `idea` sets no target: a claim without one gets it at Frame ("targets" item 1).
    - In a reopening, each changed research question is written with the reopening evidence that changed it and the progress file that records it.
    - The user's words go into the section as the Rules bullet on the user's words says.
    - Done when the user has confirmed the section, or corrected it and the corrected section is shown.
11. Write the section into the project's `README.md` and close the progress file.
    - In a `README.md` that exists, the section takes the place of the section of that heading where it stands, with every line of each target it held kept, except the lines that item 10 changes.
    - In a `README.md` with no section of that heading, the section stands at its place in the order of `references/project_layout.md`, "The README": after the title and after `## In short` and `## What it is and why` where the README holds them, and before every other section.
    - Every other section of the README stays as it stands.
    - A project with no `README.md` gets one: a title line `# <the project folder's name>` and the section.
    - Write `The interview ended: <date>` into the progress file, with the README named.
    - Done when the README, read back, holds the section with each target it held, and the progress file holds the end line.

### research

The session directs the work through the six stages of `references/research_stages.md`, each with its completion criterion there, and builds nothing itself (Rules). It holds each claim to its target and each paper to its venue level by `references/targets.md`, whose sections the items below name in quotes with the page. `<lookup.py>` below is `python3 '<the paper skill's folder>/templates/lookup.py'` ("What it reads" 6). Each stage ends with the README written and the stage that stands named in `### The stage and campaign that stand` (Rules).

1. Read the project folder and settle where the run starts, before anything is written.
   - A folder that does not exist or is empty is a new project, which starts at item 3.
   - A folder that holds only what `idea`, `novelty` and `full` write is a new project too, which starts at item 3.
   - What those modes write is a `README.md` whose `##` sections are `## Research questions and claims`, with or without a `## Next` that records the modes of `full`, and a `notes/` that holds only progress files, novelty pages and their `.bib` files. The `<sketch file>` that this call or a progress file names counts as written by them when it stands anywhere in the project folder.
   - A `README.md` whose `### The stage and campaign that stand` under `## Working state` names a stage of `research` is a project `research` started, which resumes at item 2.
   - Any other folder is the stop "A project underway", which offers `/researcher research adopt <project folder>`.
   - Done when the run goes on at item 2 or item 3, or the stop is raised.
2. Resume a project `research` started from its README alone.
   - Read the README whole, then the files its `### The stage and campaign that stand` names: the brief and the two reports of the piece that stands, and the log and the result file of each job id it holds.
   - A job whose log in `logs/` does not show its end has not ended: name it with its id at the stop "The jobs submitted", and under the manual and the automatic setting poll only when the user asks for it, as `references/slurm.md`, "Submitting", gives.
   - Under the unattended setting, poll such a job by `references/unattended.md`, "The jobs", and go on with the list of choices that `### The unattended run` names.
   - Read an opening of the test data that the README records, with the result `running` too, as `references/targets.md`, "Validation data and the final comparison", says.
   - Raise again each stop that `### The stage and campaign that stand` names as waiting for the user's answer.
   - When the README still names the unattended setting and its approval is used up, ask the setting before any further work, as `references/unattended.md`, "Where the setting holds", gives.
   - A pivot that stands is resumed in "pivot", at the item the README names, and never at the stage it left.
   - Work the user asks for in a call on a finished project gets its `To do:` line first, as `references/targets.md`, "Work to do on a finished project", gives.
   - A finished project with a `To do:` line goes on where that line sends it, before item 18, as that section gives.
   - A finished project with no `To do:` line, whose `## Next` names `manuscript` as the mode that stands under an approval that has not ended, goes on at "full" item 6 for the paper named there.
   - A claim added after Frame that has not finished its steps is resumed at the step the README names (`references/targets.md`, "A claim added after Frame").
   - A final comparison under way is resumed at the item its piece or its job has reached, 6 to 8 or 10, with Compare as the stage that stands.
   - Take each claim whose "Stands" line reads `dropped by the user` out of "Claims it reports" of its paper.
   - A project the README names as ended by the user raises the stop "The choice of a pivot" again, with its pivot page.
   - A project past Frame that holds a claim with no target goes to "targets" item 4 first, unless the README names the targets as standing.
   - A claim with no target in a README that names the targets as standing is a claim added after Frame, at the first of its steps when the README names none.
   - Such a claim on a finished project gets its `To do:` line first.
   - A project past Frame whose README names one of the four parts of "targets" as not standing goes to that part's item first.
   - The item of each stage is 4 for Frame, or 5 when the README holds each answer of item 4, names the four parts of "targets" as standing and under the unattended setting holds the approval, 9 for Build, 11 for Baseline, 12 for Experiments, 13 for Compare, 16 for Consolidate and 18 for the end of `research` with no `To do:` line.
   - Done when the stage and the campaign that stand and the state of each job are known, and the run goes on at the item of that stage, of "pivot" or of "targets", or at the step of an added claim.
3. Make the layout of a new project, as `references/project_layout.md`, "The tree", gives it.
   - Make each folder with `mkdir -p '<project folder>/<folder>'`.
   - Write `code/attic/README.md` with a title line, only when it does not exist.
   - Write `code/README.md` with the title and the seven sections of `references/project_layout.md`, "The code README", in their order, each section holding `None yet.`, only when it does not exist.
   - Write `code/.depositignore` with the lines of `references/project_layout.md`, "The deposit", only when it does not exist.
   - Write every section of `references/project_layout.md`, "The README", in its order, each section and each fixed `###` heading its item names holding `None yet.`, except the two sections the next bullets keep.
   - Leave out the placeholder headings `### <dataset>`, `### <result>`, `### <paper>` and `### <method>`: `## Data`, `## Papers` and `## Dead ends (do not retry)` hold `None yet.` until their writer adds the first `###`, and `## Results and how to reproduce` holds it above its fixed `### Methods tried and test data opened`.
   - A `## Research questions and claims` that `idea` wrote stays as it stands, at its place in that order, after `## What it is and why` and before `## Data`.
   - A `## Next` that records the modes of `full` stays as it stands, at its place in that order, after `## Dead ends (do not retry)` and before `## Working state`.
   - A project with no README gets the title line `# <the project folder's name>`.
   - Write each folder of the tree into `### Where things live`.
   - Write `Frame` as the stage that stands in `### The stage and campaign that stand`, so that a new session resumes at Frame.
   - Done when each folder of the tree exists, `code/README.md` holds its eight headings, `code/.depositignore` holds its lines, and the README, read back, holds every section in order and names Frame as the stage that stands.
4. Frame: ask what the run needs, the stop "Frame's questions".
   - Each message asks everything whose earlier answers stand, so the stop takes a further message only for a question that waits on an answer.
   - The first message asks the research questions and claims, each claim with its baseline and its metric, when `## Research questions and claims` does not hold them.
   - The first message asks the venue of each paper or its rank, and the claims the paper reports when the claims stand ("targets" item 2).
   - The first message asks the limits on storage, compute, time and access.
   - The first message asks the setting, manual, automatic or unattended, each explained in the question:
     - Under manual, the run stops at each claim below its target.
     - Under automatic, it tries methods by itself until the claim reaches its target or the count of methods is reached (`references/targets.md`, "The count of methods").
     - Under unattended, it does the same, answers its own stops after one approval and goes on to the results or to a finished draft, and it waits where the level or the integrity of the work is at risk (`references/unattended.md`).
   - With the setting it asks the two counts of methods for the automatic and the unattended setting, 3 in a row that bring the claim no closer to its target and 10 in total as the defaults.
   - The first message asks the cluster's facts when `### Cluster facts` holds none: whether the work runs on a cluster, and for a cluster its scheduler, its partitions, its account, its modules, its scratch storage and its time limits.
   - The first message asks what the project is, its problem, why it matters (for a method applied to a clinical dataset, its clinical relevance) and what it does, where the project's files do not hold them.
   - The next message proposes the target of each claim ("targets" item 1), the venues of a rank, and the example papers of each named venue ("targets" item 2).
   - Under the unattended setting, that message leaves the targets out, since the stop "The approval of an unattended run" shows them.
   - Give each question its options and a recommendation, from what the project's files and a lookup show.
   - Write the answers into `## Research questions and claims`, in the form `idea` writes it ("idea" item 10) when `idea` did not, into `## Constraints and limits` and into `### Cluster facts`.
   - Write the line under the title, `## In short` and `## What it is and why` with its three `###` headings, from the research questions and claims and the user's answers.
   - Write `### The closest prior work` from the project's novelty pages in `notes/`, each page linked, when the project has one.
   - Then run "targets" items 1 to 3: the targets, the venue with its level, and the early check, before a dataset is chosen.
   - Under the unattended setting with no approval standing, then ask for the one approval, the stop "The approval of an unattended run" (`references/unattended.md`, "The one approval"), and make the list of choices.
   - Done when the README, read back, holds each answer and each section this item writes, and names the four parts of "targets" as standing.
5. Frame: the dataset, the stop "The dataset".
   - Under the unattended setting, the run makes the pick and the approval of this item by `references/unattended.md`, "The dataset".
   - Find candidate datasets with a web search, and the published works that report on each with `<lookup.py> search '<the dataset's name> <the task's key terms>'`.
   - Show each candidate with its size, its licence, how it is obtained, the published works that report on it and whether it fits each limit of `## Constraints and limits`, with one recommendation and its reason.
   - Show with each candidate its training, its validation and its test data, as `references/targets.md`, "Validation data and the final comparison", gives them.
   - Show with each candidate the two parts of each target that name data, "Confirmed on" and the data of the early test, for the user to approve.
   - Filling in these two parts completes the target and is no change of it.
   - For the claim of a pivot, show in "Confirmed on" only evidence that did not suggest the claim.
   - When the project has no such evidence, say so and ask for a dataset that gives it.
   - Ask nothing for a claim that needs no dataset, as `references/targets.md`, "A claim with no baseline or no dataset", says.
   - Skip the stop when no claim needs a dataset.
   - When a dataset cause reopens this item, a new "Confirmed on" of a target that was complete is an approved change, written as a `Changed` line of `references/targets.md`, "The target of a claim".
   - Write the dataset chosen into `## Data`, as a `### <dataset>` with its source, its version, its access, its training, validation and test data, where its raw inputs stand, by their local path and on a cluster their cluster path, and the reason it was chosen.
   - Write the completed parts into each target.
   - A call from another item than item 4 leaves the stage that stands as it was, except for a dataset cause.
   - Done when Frame's completion criterion holds and the README names Build as the stage that stands, or the run is back at the item that called this one.
6. Write the brief of one piece, in the form of `references/research_brief.md`, to `notes/code/<piece>-brief-<n>.md`.
   - Before a brief is written, read each report and each result that has arrived as `references/targets.md`, "Reading against the targets", says.
   - A piece is a unit of code or a proof that a stage needs:
     - in Build, each early test and each piece the baseline needs;
     - in Experiments, a campaign's method, its proof or its analysis;
     - in Compare, a dead end to keep, the code of a final comparison, or the fault an implementation cause names;
     - in "pivot", the small test of an alternative.
   - The brief quotes each claim the piece serves with its target.
   - The brief states which of the training, the validation and the test data the piece reads.
   - The brief of a piece that reads test data names the opening it reads it in: the first one for its claim, the first one of another dataset for a claim whose method is fixed, or a further one with the user's word quoted.
   - A further opening of data already opened for the claim, with no word of the user yet, is the stop "The test data opened again", before the brief is written.
   - The brief of a proof names the file the builder writes: `notes/proof-<claim>.md` for the first method's proof of a claim, and `notes/proof-<claim>-<n>.md`, with `<n>` from 2, for each further method's.
   - A proof corrected after a finding stays in its file.
   - The proof of an earlier method stays in its file, named by its row in `### Methods tried and test data opened`.
   - The research question and the user's words reach the brief as quoted lines, as the Rules bullet on the user's words says.
   - Link the brief from `### The stage and campaign that stand`.
   - Done when the brief, read back, holds each section of the form filled, a section with nothing to hold as `none` with its reason.
7. Start the builder of `agents/research_builder_agent.md` as a fresh agent on the runner's default agent, as `plan-orchestration`'s "Launching an agent", "A fresh agent on the runner's default agent" says.
   - Give it its role page, the brief, the README and `references/slurm.md`.
   - It works in the project's `code/`, and for a proof in the file of `notes/` its brief names, with no worktree, no landing and no ledger.
   - Write its report, which it returns as its final message, to `notes/code/<piece>-builder-<n>.md`, linked from the README.
   - Keep the builder's agent id beside its report.
   - Read the report against the targets when it arrives (`references/targets.md`, "Reading against the targets").
   - A report that leaves an item of "What to build" unbuilt, with no proof that the item cannot be built as written, is sent back once to the same builder, resumed as `plan-orchestration`'s "Launching an agent", the resume, says, the message naming each such item, before item 8 starts the reviewer.
   - The builder's next report replaces `notes/code/<piece>-builder-<n>.md`.
   - A second report that still leaves an item unbuilt with no such proof is not reviewed: it is the stop "A builder's report still unfinished".
   - Done when the builder's report stands and every item of "What to build" is built or handed back with the run or the reference that proves it cannot be built as written.
8. Start the reviewer of `agents/research_reviewer_agent.md` as a fresh agent on the runner's default agent, as `plan-orchestration`'s "Launching an agent", "A fresh agent on the runner's default agent" says.
   - Give it its role page, the brief, the builder's report, the README and `references/slurm.md`.
   - Write its report, which it returns as its final message, to `notes/code/<piece>-review-<n>.md`, linked from the README.
   - Read the report against the targets when it arrives (`references/targets.md`, "Reading against the targets"), before any new brief and before any job.
   - Send each finding of the report back to a builder through a new brief with `<n>` one more, which quotes it (item 6), and run items 7 and 8 again.
   - A piece goes back to a builder at most twice after its first review, and a report sent back under item 7 does not count toward these two.
   - A third review that still reports a finding that makes a result false, or for a proof any finding, is the stop "A piece of code that does not pass its review".
   - Submit no job of the piece but its small local test before its first reviewer's report, or while its newest reviewer's report holds a finding that makes a result false.
   - On a cluster the small local test is submitted before the review, since nothing may compute on the login node and the test produces no result (`references/slurm.md`, "A small local test").
   - Done when the newest reviewer's report holds no finding that makes a result false, or the stop is raised.
9. Build: have the early tests, and then each piece of code the baseline needs, built and read, by items 6 to 8 for each piece.
   - The first piece is the early test of each claim's riskiest assumption, one piece for each claim, or one for several claims that share an assumption.
   - A claim the user dropped gets no early test.
   - No other piece is briefed until the result of each early test is read against its target.
   - An early test loads the data it needs, reads no test data, and is small in the limits it uses.
   - For a theoretical claim, the early test is a check of the proof or a search for a counterexample.
   - The job of an early test runs by item 10, after its review.
   - A claim that already has a result of Baseline or of a later stage needs no early test, a result of an adopted project whose file stands included.
   - Write each early test's result into its target and its method into the table of `### Methods tried and test data opened`.
   - A failed early test changes the method first: diagnose it as item 14 gives, and another method for the same claim gets its own early test and counts as a method.
   - Under the manual setting a failed early test is the stop "A claim below its target", and the other method starts on the user's word.
   - Under the automatic and the unattended setting the session goes on to the other method by itself, within the counts of `references/targets.md`, "The count of methods".
   - An early test that shows the claim itself false goes on as `references/targets.md`, "A claim below its target", gives.
   - The pieces after the early tests are the loading and the split of the dataset, the metric, the baseline method, `code/run_all.sh` and `code/paper.py`, the last two as `references/project_layout.md`, "The tree", gives them.
   - A project that computes nothing has none of these pieces, and one whose claims have no baseline has no baseline method.
   - The brief of `code/run_all.sh` holds the case of a raw input missing, which names that input before any work.
   - A later piece that adds a result, a table or a figure brings `code/run_all.sh` and `code/paper.py` in line with it in its own brief, so that both stay true as results are added.
   - Done when Build's completion criterion holds and the README names Baseline as the stage that stands, or, for a claim added after Frame, when its early test is read and the stage stands as it was.
10. Run each job of a stage, as `references/slurm.md` gives it.
    - Before a job that reads the test data is submitted, write the row of its opening, as `references/targets.md`, "Validation data and the final comparison", says.
    - Submit no such job for a further opening that the user's word does not cover: it is the stop "The test data opened again".
    - On a cluster, run each job from its script in `code/hpc/`, submitted with `sbatch` from that folder.
    - On a cluster, compute nothing on the login node.
    - Make `logs/` with `mkdir -p '<project folder>/logs'` before the first submission, since the scheduler makes no folder for a job's output.
    - Off a cluster, run the job's command where the session runs, with its output and its error file in `logs/`.
    - After submitting, write each job id to `### The stage and campaign that stand`.
    - Once the job ids are written, stop at "The jobs submitted", and under the manual and the automatic setting poll only when the user asks for it in the run.
    - Under the unattended setting, count each job against the limits before it is submitted, and poll it until it has ended (`references/unattended.md`, "The limits" and "The jobs").
    - Stop polling when the user asks.
    - A job whose log shows an error, or whose result file lacks a value the metric asks for, is the stop "A job that fails".
    - Done when each job id stands in the README and the run has stopped, or each job has ended, its log and its result file are read, and its result is read against the targets (`references/targets.md`, "Reading against the targets").
11. Baseline: run the baseline on the validation data under the conditions of Frame, as item 10 gives a job.
    - Write its result to `code/results/` with the command that made it, and its entry, a `### <result>`, into `## Results and how to reproduce`.
    - When no claim has a baseline, the stage is done at once, with the reason written into `## Results and how to reproduce`.
    - Done when Baseline's completion criterion holds and the README names Experiments as the stage that stands.
12. Experiments: run each campaign, each with its own method, or the gap of the venue level it answers, and its own section in `### The stage and campaign that stand`.
    - Write each campaign's method into `### The approach` of `## Method` when the campaign starts.
    - Have each campaign's code built and read by items 6 to 8, and run its jobs by item 10.
    - Run each method on the validation data, and on test data only in the first opening of a gap's dataset that item 15 gives.
    - The proof of a theoretical claim is its campaign's piece, by items 6 to 8, with no job when nothing is computed.
    - A campaign for a gap of the venue level reads the validation data where that supplies the evidence.
    - A campaign can send the work back to its own start, with the reason in its section, at most 3 times, after which its results go on to Compare.
    - A new campaign is added with a section of its own.
    - Write each result to `code/results/` with the command that made it, and its entry into `## Results and how to reproduce`.
    - Done when Experiments' completion criterion holds, `### The approach` names the method of each campaign that has one, and the README names Compare as the stage that stands, or the stage that stood for a claim added after Frame.
13. Compare: read each result against the baseline and against the target of each claim it bears on, as `references/targets.md`, "Reading against the targets", says.
    - Write in `## Results and how to reproduce`, for each result, the data it was read on, whether it beats the baseline and whether its claim reaches its target.
    - Write the entry of an analysis for a gap of the venue level as `references/targets.md`, "What goes on to Consolidate and to a paper", gives.
    - Write each method with its validation result into the table of `### Methods tried and test data opened`, and whether it brought the claim closer, as `references/targets.md`, "The count of methods", gives.
    - Write into `### What is not claimed`, with each result's comparison, what the project does not claim from it, such as a dataset or a setting the result does not cover.
    - A limit that the approved wording of a claim covers is a weakening of that claim, read against its target, and is not written into `### What is not claimed` in its place.
    - Write into `### What this project adds`, with each result's comparison, what a result that beats the baseline adds beyond the closest prior work.
    - Done when each result of the campaigns that stand has its entry, the two sections hold what its comparison shows, and each claim's "Stands" line is written.
14. Diagnose each result that does not beat the baseline or leaves its claim below its target.
    - Name the cause as the dataset, the method, the implementation or the research question, with the evidence from the result files, the logs and the code.
    - Write a proposal: a new method, which is a change of objective, of optimisation or of model structure; a change of the method; or another dataset.
    - Write the diagnosis and the proposal into the README, or into a file `notes/diagnosis-<campaign>-<YYYY-MM-DD>.md` that the README links.
    - A result of a campaign for a gap of the venue level is read as evidence for that gap: with no lead over the baseline it needs no diagnosis and is no dead end.
    - A claim that such a result weakens is diagnosed as any other.
    - A method that did not beat the baseline is a dead end: have it moved into `code/attic/` by items 6 to 8, indexed in `code/attic/README.md` and listed in `## Dead ends (do not retry)` with why it failed, as `references/project_layout.md`, "The dead ends", gives.
    - A proof that is a dead end stays in its file, as that section gives.
    - Record each such result as guidance for the next method, as the Rules bullets on a result that does not beat the baseline say.
    - Done when each such result has its diagnosis with its cause and its proposal, and each dead end stands in `code/attic/` and in `## Dead ends (do not retry)`.
15. Send the work on, by the setting of `## Constraints and limits`, which the user can change at any time in words.
    - A claim below its target or shown false goes on as `references/targets.md`, "A claim below its target", gives for the setting.
    - A claim added after Frame goes on as `references/targets.md`, "A claim added after Frame", gives.
    - A claim whose validation result reaches its target goes to its final comparison (`references/targets.md`, "Validation data and the final comparison").
    - The final comparison belongs to Compare: its code is built and read by items 6 to 8 and its job runs by item 10, with Compare as the stage that stands.
    - Name the final comparison under way, with its claim and its piece, in `### The stage and campaign that stand`.
    - The result of the final comparison is read at item 13 again.
    - The causes below send on each claim that the session wins back by itself, and each proposal the user takes at a stop.
    - A dataset cause reopens Frame's choice of the dataset at item 5, the stop "The dataset", whatever the setting.
    - A research question cause of a main claim starts a pivot ("pivot"), by itself under the automatic and the unattended setting and on the user's word at the stop "A claim below its target" under the manual one.
    - A research question cause of a supporting claim is the stop "A claim below its target", whatever the setting.
    - An implementation cause sends the work to Build with a brief for the fault (items 6 to 8), at most twice for one result.
    - A third implementation cause for one result is the stop "A claim below its target", whatever the setting.
    - A method cause sends the work to Experiments with the new method as a campaign (item 12).
    - A stop shows what was tried and the next proposal, and never proposes to drop the idea after one method.
    - Once every claim a paper reports has reached its target, start the level judge of `agents/level_judge_agent.md` for the comparison with the results, once for each paper, started and saved as "targets" item 3 gives it.
    - Give it the README, the venue level with its sources, the novelty pages, the result files, the figures and the proofs, and leave out the session's own opinion of the level.
    - A gap is what the judge says a reviewer would miss at a line partly met or not met.
    - Each gap that more experiments can supply becomes a campaign (item 12), which counts as no method.
    - A gap that needs data the project does not hold goes to item 5 first, the stop "The dataset", and its campaign starts after the user's pick.
    - The pieces of code such a dataset needs are built and read first, in the gap's campaign.
    - The campaign then runs the baseline and the claim's fixed method on that dataset's validation data.
    - The baseline and that method run last on the dataset's test data, which is that dataset's own first opening.
    - A gap's campaign that needs test data already opened waits until the campaigns of the other gaps have ended, and all such openings are then asked in one question, the stop "The test data opened again".
    - After those campaigns the comparison runs once more.
    - The comparison runs at most twice by itself for one set of claims and venue ("targets" item 3).
    - A gap left after the second comparison, or a gap no experiment can supply at any comparison, is the stop "A gap in the venue level", whatever the setting, before a further campaign.
    - Each answer of more campaigns at that stop brings one more comparison after them, and a gap left after it is the same stop.
    - Write the number of comparisons made, with their set, and each gap with its state into `### The stage and campaign that stand`.
    - What goes on to Consolidate is settled by `references/targets.md`, "What goes on to Consolidate and to a paper".
    - When Compare's completion criterion holds, the README names Consolidate as the stage that stands.
    - Done when the README names the stage or the pivot the work goes to, or a stop is raised.
16. Consolidate: run `code/run_all.sh` once from the raw inputs in a clean copy of `code/`, and compare what it yields with what is reported.
    - A project that computes nothing skips the run and its comparison, and does only the next bullet's reading and item 17.
    - Each proof is read whole once more by a fresh reviewer, started as item 8 starts one, in place of a rerun, its report `notes/code/<piece>-review-<n>.md` with `<n>` one more than the piece's newest review.
    - A finding of that reading sends the work back to Experiments, and Consolidate then has the proof read once more.
    - A second such reading with a finding is the stop "A number that does not reproduce".
    - Make the clean copy with `rsync -a --exclude '/data/' --exclude '/results/' --exclude '/figures/' --exclude '/attic/' '<project folder>/code/' '<copy>/'`, which copies none of the four folders.
    - `<copy>` is the folder `code` inside a folder `mktemp -d` makes, on the scratch storage `### Cluster facts` names on a cluster.
    - Make `logs/` beside `<copy>` with `mkdir -p`, so that the job scripts' `../../logs/` of `references/slurm.md` writes there.
    - Run `'<copy>/run_all.sh' '<the folder of the raw inputs>'` once, through the scheduler on a cluster as item 10 gives a job.
    - Compare each number and each table it yields by its values, and each figure by the values `paper.py` draws it from, with the reported one in `code/results/` and `code/figures/`, and write the comparison to `notes/reproduction-<YYYY-MM-DD>.md`, linked from the README.
    - Call a number reproduced only after this run shows it equal to the reported one, or, for a number from a nondeterministic step (GPU training on another GPU type, other library versions), inside the interval the result reports (its seed interval or CI) with every claim made from it still holding; a number reported without an interval is equal or it differs. The comparison names the tolerance it used for each number.
    - A difference beyond that tolerance sends the work back to the stage that made the number, the table or the figure, Baseline or Experiments, and Consolidate then makes one more reproduction run.
    - A second reproduction run that still differs is the stop "A number that does not reproduce".
    - Copy the reproduction run's logs into the project's `logs/` with `cp`, then remove the folder `mktemp -d` made with `rm -r` once the comparison is written.
    - Bring `code/README.md` to the layout of `references/project_layout.md`, "The code README", from the code the reproduction run ran, its command and the files it yielded, once the comparison shows no difference beyond its tolerance.
    - Done when each proof has been read with no finding, and, for a project that computes, the comparison shows no difference beyond that tolerance and `code/README.md`, read back, holds the eight headings of that layout, or the stop is raised.
17. Consolidate: write the record of the experiments, `experiment-record.yaml` in the project folder, in the form of Schema 9 of `references/handoff_schemas.md`, "Experiment Provenance Intake".
    - Write `experiment_intake_declaration` with `status: experiments_declared`, `declared_at` and `declared_by: scholar`.
    - A project that computes nothing gets `status: no_experiments_declared` and an empty `experiment_provenance[]`, and the next two bullets do not apply.
    - Write one entry of `experiment_provenance[]` for each experiment of `## Results and how to reproduce`: its `experiment_id`, its `title`, its `repro_lock` in the shape of `references/artifact_reproducibility_pattern.md`, its `planned_vs_executed[]` with each result file, metric and value, and its `known_limitations[]`.
    - Fill each entry's `negative_results[]` from the dead ends of `## Dead ends (do not retry)` for that experiment: a list the integrity check holds claims against, which is never manuscript content.
    - Load the file as YAML after the write, and check that it holds one entry for each experiment of `## Results and how to reproduce`.
    - Done when Consolidate's completion criterion holds, so that the stop "The record of the experiments" does not arise for this project, and the README names the end of `research` as the stage that stands.
18. End the run.
    - When a `To do:` line stands, go on where it sends the work before the rest of this item (`references/targets.md`, "Work to do on a finished project").
    - Write `## Next` with the next actions, as a short numbered list.
    - Write into `## Papers`, under each `### <paper>`, the results it reports.
    - Name the results, `experiment-record.yaml` and the comparison of item 16 by their paths, name each claim with its target, each approved change of it and each gap of a venue level the user went on with, and give the line `/researcher manuscript <project folder>` for the first paper and `/researcher manuscript <project folder> --manuscript <name>` for a further one.
    - Show each stronger claim that no stop has shown yet (`references/targets.md`, "A stronger claim").
    - A stronger claim the user agrees to here goes back to work, as `references/targets.md`, "Work to do on a finished project", gives.
    - A further paper the user asks for in words is written in `manuscript-<name>/`, or as a new project that copies the code it needs when the user asks for that, as `references/project_layout.md`, "Several papers", gives.
    - A paper named after Frame gets its venue, its claims, its venue level and its early check by "targets" items 2 and 3, and its comparison with the venue level by item 15, with Compare as the stage that stands, before its `manuscript` line is given.
    - Until each is done for such a paper, the README names its venue, its venue level and its early check as not standing, so that item 2 resumes them.
    - When that comparison asks for no campaign, the run comes back to this item, with the end of `research` as the stage that stands.
    - Inside `full`, this item is left out, and `full` goes on at its item 5.
    - Under the unattended setting, the run ends here or goes on to the draft as `references/unattended.md`, "From the results to the draft", gives, and a run that ends sends the message of its "The end of the run".
    - Done when the message is sent.

### research adopt

The adopt mode reads a project underway that `research` did not start, moves nothing, and then goes on as `research`.

1. Read the README first, when it is usable, and check each stage it calls done.
   - A usable README holds the section `### The stage and campaign that stand` under `## Working state`.
   - Check each stage the README calls done, in stage order, against its completion criterion in `references/research_stages.md`, in the project's files.
   - A result that is partial, unfinished or leaves its claim below its target counts as not done.
   - What Frame and Build ask of the targets, the venue, the venue level, the early check and the early tests, and what Baseline asks of a validation result, is left out of this check for a project whose claims have no targets, since item 4 sets it.
   - The first stage whose completion criterion fails is where the run continues.
   - Done when that stage is known, or the README is not usable.
2. With no usable README, read the project against each stage in order, the stop "What the adopt mode found".
   - Show, for each stage, what the files show of it, with the file that shows it, and whether its completion criterion holds, read as item 1 reads it.
   - The first stage whose completion criterion fails is where the run continues.
   - Done when the user has confirmed what was found, once, with each correction the user gives.
3. Bring the README to the layout of `references/project_layout.md`, "The README", by the readme mode's rewrite, "readme" items 1 to 5, with its stop "The README drafts".
   - The rewrite records the project's own folder names in `### Where things live` ("readme" item 2).
   - The rewrite moves no file of the project ("readme" item 5).
   - The draft names the stage of item 1 or item 2 in `### The stage and campaign that stand`.
   - A project with no README gets its README drafted by the rewrite, from the project's files and what item 2 found.
   - Done when the README, read back, is the draft the user approved, and names the stage of item 1 or item 2.
4. Set the targets, then go on as `research` from that stage, at the item "research" item 2 names for it.
   - When the README holds a claim with no target, run "targets" item 4 first, before any further work.
   - "targets" item 4 names the stage where the work goes on after it.
   - Before "targets" item 4 runs, when an unfinished run of `manuscript`, `integrity` or `revision` holds an unattended approval in its `state.json` and the README holds none, write the setting, the approval and the path of its list of choices into the README, as `references/unattended.md`, "The record of the approval", gives.
   - When the README still names the unattended setting and its approval is used up, ask the setting before any further work, as "research" item 2 gives it.
   - Each claim that an unfinished run's `state.json` holds in `way_back` is taken up as "targets" item 4 gives it, also when the README already holds its target.
   - Each such claim then gets a `To do:` line with the evidence that is wanted, as `references/targets.md`, "Work to do on a finished project", gives, and item 18 of "research" reads the line when the stages before it are done.
   - Done when the last item of "research" is done.

### targets

The session holds each claim to a target and each paper to a venue level that the user approved. "research" item 4 runs items 1 to 3 at Frame, and `research`, `research adopt`, `revision` and an unattended `manuscript` run item 4 on a project whose claims have no targets. The four parts are the targets, the venue, the venue level and the early check. As each part is settled, the session writes into `### The stage and campaign that stand` which of the four stand, the early check with its set of claims and venue, so that a new session goes on at the first that does not.

1. Set the target of each claim that has none.
   - Propose each part of the form of `references/targets.md`, "The target of a claim", from the README, the novelty pages and a lookup, with a recommendation, at the stop "Frame's questions", for item 4 at its own stop, or under the unattended setting at the stop "The approval of an unattended run".
   - A target that waits for that approval is written as `references/unattended.md`, "The one approval", gives.
   - Leave "Confirmed on" and the data of the early test to the stop "The dataset", since they name data.
   - Propose these two parts here for a claim that needs no dataset.
   - Move the result that would show the claim, which `idea` writes under it, into "Needs", so that it stands once.
   - Write the target the user approves under its claim, with the approved wording as the user approved it.
   - A claim whose target the user has not answered is asked again in the next message of the stop.
   - Done when each claim, read back in the README, has its target.
2. Settle the venue of each paper and write its venue level.
   - Ask one named venue for each paper and the claims the paper reports, each approved by the user.
   - When the user names a rank such as A*, propose two or three venues of that rank that fit the topic, each with its reason, and the user picks one before any level is written.
   - Read the venue's reviewer guidelines from its own pages, in this run.
   - Take three to five of the venue's recent papers closest to the topic: the two or three the user names, completed by the session's search, or found by the session when the user names none.
   - Aim the search at the stronger papers of the venue, such as its award papers and its most cited ones, and never at the weakest it accepted.
   - Write what a paper shows from text of the paper read in this run, and never from its abstract alone.
   - Confirm each paper as the Rules bullet on `lookup.py resolve` says.
   - Guidelines that cannot be read are named as not read, and the papers are then the source of their lines.
   - A paper that cannot be read is replaced by the next closest one, at most five replacements for one venue level, and fewer than three papers are named as such with the reason.
   - When neither the guidelines nor two papers can be read, ask the user for them at the stop "Frame's questions", and write no level until they are read.
   - Write the venue, the claims and the table of six lines into `## Papers`, in the form of `references/targets.md`, "The venue level of a paper".
   - Done when each paper, read back in the README, has its venue, its claims and its table with a source for each line.
3. Run the early check of each paper, before a dataset is chosen and before anything is built.
   - Check each claim that no novelty page covers with `novelty`, items 1 to 6, one run for all of them.
   - Start the level judge of `agents/level_judge_agent.md` as a fresh agent on the runner's default agent, as `plan-orchestration`'s "Launching an agent", "A fresh agent on the runner's default agent" says.
   - Give it its role page, the README, the venue level with its sources and the novelty pages, and leave out the session's own opinion of the level.
   - It judges the lines Contribution and Difference, as if every claim held.
   - Write its report, which it returns as its final message, to `notes/level-<YYYY-MM-DD>.md`, with `-2`, `-3` and so on when that file exists, linked from the paper's `### <paper>`.
   - A line not met is the stop "A line of the early check not met", whatever the setting. At Frame, under the unattended setting, the stop "The approval of an unattended run" shows it in that stop's place.
   - At that stop the user strengthens the idea, takes another venue or goes on:
     - A strengthened idea reopens `idea` with the judge's report as its reopening evidence ("idea" item 2), and items 1 to 3 then run for what changed.
     - Another venue runs item 2 again for it, and then this item.
     - Going on writes the line under the paper as not met and gone on with by the user.
   - A line partly met is no stop: write it under the paper with what would make it met, and show it at the next stop.
   - The check runs once for each set of claims and venue the user approved.
   - A new wording of a claim, a claim added, replaced or dropped, or another venue makes a new set, and a changed need alone makes none.
   - A new set approved after Frame gets its check before the next brief is written, except in `revision`, where no level judge runs.
   - Done when each paper has its report for its set, and each line not met has the user's answer.
4. Set the targets of a project that has none, once, before any further work: the stop "A project without targets".
   - It runs in `research adopt` once the README stands ("research adopt" item 4), in `research` when it resumes ("research" item 2), and in `revision` before the first campaign ("revision" item 3).
   - It also runs in `manuscript` on a project folder with results and no draft, before the approval of an unattended run (Steps 5).
   - In a project with no README, propose the claims as well, from the result files and the notes, and write the claims and their targets into `state.json` in place of the README (`agents/state_tracker_agent.md`, "The keys of the setting and the targets"). What this item writes into other sections of a README is then left out.
   - Recover the earliest wording of each claim from the places of "What it reads" 27, and name the file or the commit of each.
   - Read the README's git history with `cd '<project folder>' && git log --reverse -p -- README.md`.
   - Show the earliest wording beside the current one, and say for each claim whether the current one is narrower and where it changed.
   - Propose each target from the stronger wording, by item 1, with "Confirmed on" named from the project's data.
   - Each claim that an unfinished run's `state.json` holds in `targets` or in `way_back` is proposed with the target recorded there, never a lower one.
   - Show the value of what counts as good enough that an older README holds in `## Constraints and limits` as the proposed lead, and take it out of that section once the targets stand.
   - Ask the training, the validation and the test data of a dataset whose `### <dataset>` does not name them, proposed from the code.
   - Write both counts of methods into `## Constraints and limits`, an older count read as `references/targets.md`, "The count of methods", gives and a count no line holds at its default.
   - Ask the setting at this stop as well, as "research" item 4 gives it, when `## Constraints and limits` holds none.
   - Write the methods tried and the openings of the test data that the files show into `### Methods tried and test data opened`.
   - A result already on test data counts as its claim's opening.
   - Such a result counts as its claim's final comparison when its method was not chosen on that data.
   - Name at the stop each claim whose method was chosen on test data, with the data that could confirm it: it needs a final comparison on evidence that was not used for the choice.
   - Then run items 2 and 3, except in `revision` and `manuscript`, which write no venue level and start no level judge.
   - Under the unattended setting with no approval standing, ask for the one approval after these items, and in `revision` and `manuscript` once the targets stand (`references/unattended.md`, "The one approval").
   - Outside `revision` and `manuscript`, the work goes on from the stage that stood before the targets were asked, or from Compare when that stage is later and a claim has not reached its target or no comparison with the venue level stands.
   - In `revision` and `manuscript` the stage that stands stays as it was, and the run goes on to the campaigns or to Stage 2.
   - In both, a finished project with a claim that has not reached its target, or with no comparison with the venue level, gets a `To do:` line for it (`references/targets.md`, "Work to do on a finished project").
   - An absent target sends no project back to Frame.
   - A claim with no result gets its early test by "research" item 9 before any other piece is briefed, with the stage unchanged.
   - Done when each claim has its target, each part this item runs stands in the README, and the README names the stage where the work goes on, or for a project with no README when `state.json` holds each claim with its target.

### pivot

A pivot replaces a research question by an alternative drawn from what was learned. It starts from any stage, once the evidence shows a main claim false or a diagnosis names the research question of a main claim, by itself under the automatic and the unattended setting and on the user's word under the manual one. The user can also ask for it at the stops "A claim below its target" and "A gap in the venue level", or in a call of `research` on a finished project, and no claim is then called false. No pivot runs in `revision`.

1. Check the evidence the pivot rests on.
   - The evidence that shows a claim false comes from a piece whose newest reviewer's report holds no finding that makes a result false.
   - When that report holds one, the finding is answered first ("research" item 8), and no pivot starts.
   - For a pivot the user asked for on a claim that is not false, the evidence is the level judge's report, the evidence of the stop where the user asked, or the user's words in the call of `research`, quoted.
   - Done when the evidence stands with its file or as the user's quoted words, or the work is back at "research" item 8.
2. Write the pivot page and name the pivot in the README.
   - Write `notes/pivot-<YYYY-MM-DD>.md`, with `-2`, `-3` and so on when that file exists, in the form of `references/pivot_page.md`, with its sections on the claim, on why the question is left and on what was learned.
   - Write into `### The stage and campaign that stand` that a pivot stands, with its page and the item reached, before each job of the pivot and at the end of each of its items.
   - Done when the page, read back, holds those sections and the README names the pivot.
3. Draw three to five alternatives from what was learned, of more than one kind.
   - Draw fewer when the evidence supports fewer, with the reason on the page.
   - Each alternative holds every line `references/pivot_page.md`, "The form", gives it, its level against the original target among them.
   - Each alternative holds a positive claim, and none reports the failed claim or a result that does not beat the baseline as a finding.
   - With no alternative that the evidence supports, go on at item 6.
   - Done when the page holds each alternative, or the reason for none.
4. Check the alternatives with one run of `novelty`, items 1 to 6, over their claims.
   - An alternative found `done` is sharpened once beyond the works the page names and checked in one more run, or dropped.
   - A sharpened alternative found `done` in that run is dropped.
   - Write each verdict with its novelty page onto the pivot page.
   - With no alternative left, go on at item 6.
   - Done when each alternative left has a verdict other than `done`.
5. Test the riskiest assumption of the strongest two or three alternatives, or of the one that is left, once each.
   - Each test is a piece by "research" items 6 to 8 and its job runs by "research" item 10, as "research" item 9 gives an early test.
   - Each test reads data that is no test data.
   - Each result is read against the alternative's proposed target, and none raises the stop "A claim below its target".
   - Write each result onto the page, and drop an alternative whose test shows its assumption wrong.
   - Done when each test's result stands on the page with its reviewer's report.
6. Settle the choice: the stop "The choice of a pivot".
   - Under the manual and the automatic setting, stop for the user's choice.
   - Under the unattended setting, `references/unattended.md`, "The pivot", gives when the run takes the choice itself, on the level judge's reading, and when it stops.
   - Recommend the strongest alternative at or above the original target.
   - Label each alternative below the original target as such, and recommend one only when none is at or above it, with that said.
   - When no alternative is left, say so with the reason, recommend the way the evidence supports best, and offer one new draw of alternatives on the user's word, which goes on at item 3.
   - Write the answer onto the page.
   - Done when the page holds the user's answer or the run's choice.
7. Carry out the choice.
   - An alternative, or a question the user names in its place, goes to `idea` with the pivot page as its reopening evidence ("idea" item 2), which writes the question and the claim into the README and asks only the choices the page leaves open.
   - `idea` writes the claim that is left as the one line `references/targets.md`, "The target of a claim", gives for a replaced claim, and each other claim the choice drops as "idea" item 10 gives.
   - Bring "Claims it reports" of each paper to the claims that stand.
   - Frame then runs again at "research" item 4 for what the new claim lacks: its target, its paper's venue level when the venue changed, its early check and its data.
   - The small test of the chosen alternative counts as its early test when it tested its riskiest assumption.
   - A claim the user keeps, with another method, goes on as a campaign ("research" item 12), or in Build as the next early test ("research" item 9), and the user's word extends a count of methods that was reached.
   - A project the user ends is named as ended, with the date, and its pivot page, in `### The stage and campaign that stand` ("research" item 2).
   - Done when the README names Frame, the stage of the kept claim or the end of the project in place of the pivot.

### readme

The readme mode drafts a project's `README.md`, and the `README.md` and `.depositignore` of its code folder, whole in the layouts of `references/project_layout.md`, and writes them only after the user approves the drafts. "research adopt" item 3 runs items 1 to 5.

1. Find the files the drafts are made from, as "What it reads" 25 gives them.
   - The code folder is the first of these that holds the project's code:
     - the project's own code folder that the README names, in `### Where things live` or, in a README of another layout, where it says the code stands;
     - `code/`;
     - when neither holds it, the folder of the project's files that holds its code, its `run_all.sh`, its job scripts or its source files, noted with the files it was found by, which item 4 shows.
   - The code folder is a folder inside the project folder, never the project folder itself: code that stands at the project's root gives no code folder, and the draft asks the user, as a question, which folder is the project's code folder.
   - A project whose files hold no code has no code folder: the readme mode drafts its README alone and makes no code folder.
   - Read no file of another tool, such as a project manifest, as the Rules bullet on other tools' files says.
   - Done when each file of "What it reads" 25 that exists is read, and the code folder is known or known to be absent.
2. Draft the README whole, in the order of `references/project_layout.md`, "The README".
   - Put each fact of the old README under the section of the layout it belongs to, and for a README in the old layout as `references/project_layout.md`, "A README in the old layout", gives.
   - Put a fact that no section of the layout holds in its form, such as a dated log, in a file `notes/<slug>.md` named as `references/project_layout.md`, "The README", gives, and keep a link to it in the section.
   - A made-up example: a `## Next` that holds a dated log of forty lines becomes a short numbered list of the next actions, and the log goes to `notes/next.md`, or to `notes/next-2.md` when `notes/next.md` exists.
   - Move a section past 200 lines to its `notes/<slug>.md` in the same way.
   - Fill each section the old README lacks from the project's files: the results from `code/results/` and their commands, the dead ends from `code/attic/README.md`, the closest prior work from the novelty pages, the papers from each manuscript's folder.
   - Draft a section the files cannot fill from the old README, the manuscript and the notes, with the source of each sentence, its file and its section, named in the draft.
   - Write what no file holds as a question in the draft, under its section, for the user to answer at item 4.
   - Write `None yet.` in a section with nothing to hold yet, such as `## Papers` in a project with no paper.
   - Once a paper is the canonical record, give `## Method` and `## Related work` a pointer to it and what the paper does not hold.
   - Record in `### Where things live` the project's own folder for each folder of the tree, as `references/project_layout.md`, "A project underway", gives, the code folder of item 1 among them.
   - Done when the draft holds every section of the layout in its order, and each fact of the old README stands in a section of the draft or in a `notes/` file it links.
3. Draft the code folder's `README.md` and `.depositignore`, when the project has a code folder.
   - Draft `<code folder>/README.md` whole in the order of `references/project_layout.md`, "The code README", from the old code README and the code, its facts kept as item 2 keeps those of the README, its sources named and what no file holds a question.
   - A made-up example: a project whose README names `src/` as its code folder, or whose code stands in `src/` and that has no README, gets its code README drafted at `src/README.md` and its `.depositignore` at `src/.depositignore`, `### Where things live` names `src/`, and no folder `code/` is made.
   - Draft `<code folder>/.depositignore` as `references/project_layout.md`, "The deposit", gives it: the section's lines for a new file, and its rules for adding them to a file that exists.
   - Done when both drafts stand, or the project has no code folder.
4. Show the drafts, the stop "The README drafts".
   - Show each draft whole, with every change from the file it replaces, and each `notes/` file it writes, with its name.
   - Show, for each fact of the old text, the section or the `notes/` file it went to.
   - Show each sentence's source and each question of the drafts.
   - Show the code folder and, when no README named it, the files it was found by, for the user to confirm or correct.
   - A code folder the user corrects, or names in answer to the question of item 1, gets its two files drafted again in that folder, and the draft's `### Where things live` names that folder.
   - A user who answers that the project has no code folder gets the README alone, and no code folder's files are drafted or written.
   - A draft the user corrects is shown again with the corrections, and each answer to a question goes into its section.
   - Done when the user has approved each draft.
5. Write the approved drafts.
   - Write each `notes/` file of the drafts under its name, never over a file that exists, as `references/project_layout.md`, "The README", names it.
   - Then write the README and, when the project has a code folder, its `README.md` and `.depositignore`.
   - Move no file and no folder of the project.
   - Write no file that the approved drafts do not hold.
   - Done when each file, read back, is the draft the user approved.
6. End the run.
   - Name each file written by its path.
   - Inside `research adopt`, this item is left out, and the adopt mode goes on at its item 4.
   - Done when the message is sent.

### full

`full` runs `idea`, then `research` and `manuscript`, each as its subsection gives it, with its own stops.

1. Read the README's `## Next`, when the project has a README.
   - When it records the modes of `full`, go on from the mode that stands: at item 4 for `research` or `research adopt`, at item 5 after it, and at item 6 for `manuscript`.
   - Done when the run goes on from the mode that stands, or no modes of `full` are recorded.
2. Run `idea` as "idea" gives it, with the call's sketch: its `<sketch file>`, or its text when "What it reads" 1 reads it as the sketch.
   - Done when the last item of "idea" is done.
3. Show the modes it will run and the ones it leaves out, each with its reason, the stop "The modes of full".
   - Leave `research` out for a review paper, and when results exist that the adopt mode's reading ("research adopt" items 1 and 2) counts as done and each claim has its target, with `manuscript` run on them.
   - Count results that exist but are partial, unfinished or leave their claim below its target as not done.
   - Run `research` on a project that holds only what `idea`, `novelty` and `full` write, and on a project `research` started ("research" item 1) that the next bullet does not name.
   - Run `research adopt` on a project underway that `research` did not start, and on a project whose results stand and whose claims have no targets.
   - Write the modes, in order, with the mode that stands, into `## Next`.
   - Done when the user has confirmed, once, and `## Next` holds the modes.
4. Run `research` or `research adopt`, when the modes hold it, as its subsection gives it.
   - Say which mode ends and which begins.
   - Write the mode that stands into `## Next`.
   - Done when "research" item 17 is done, or the run has stopped at one of its stops.
5. Check the results before `manuscript`, when `research` or `research adopt` ran.
   - Name each result that is partial or unfinished, and each claim below its target, as such, at the stop "A result short of its target".
   - Go on to `manuscript` on such a result only with the user's word.
   - The user's word to go on with a claim below its target is an approved change of that target, written as `references/targets.md`, "The target of a claim", gives it.
   - The stop offers `manuscript` only for what `references/targets.md`, "What goes on to Consolidate and to a paper", lets go on.
   - Under the unattended setting, `references/unattended.md`, "From the results to the draft", says when the run ends here, goes back, waits or goes on.
   - For a claim whose result does not beat the baseline, the stop offers the next proposal of Compare and the way back to Experiments ("research" item 15), and never `manuscript`.
   - Done when each claim the paper reports rests on a result that beats the baseline and has reached its target, as approved or as changed by the user, the user's word sends a partial or unfinished result that beats the baseline on to `manuscript`, or the run has gone back to Experiments.
6. Run `manuscript` as "manuscript" gives it, for `/researcher manuscript <project folder>`, with Steps 2 to 5 first.
   - Say that the mode before ends and `manuscript` begins.
   - Under the unattended setting, run this item in turn for each paper of the approval whose `manuscript` run has not ended, with the `--manuscript` name of each further one, also after a call of `research`.
   - Except under the unattended setting, show at the stop "The run's configuration" of Steps 5 each proposal for a stronger claim that no stop has shown yet (`references/targets.md`, "A stronger claim").
   - The user's yes to one sends `full` back to item 4, after three writes:
     - the approved change, with its line of `references/targets.md`, "Work to do on a finished project";
     - the run folder Steps 3 just made, removed;
     - `research`, or `research adopt` for a project `research` did not start, written into `## Next` among the modes and as the mode that stands.
   - Write `manuscript` as the mode that stands into `## Next`.
   - Done when the last item of "manuscript" is done, and `## Next` records that the modes of `full` have run.

### integrity

1. Run the integrity check of `references/integrity_check.md` once on the manuscript: as Stage 4.5 at the full depth, or as Stage 2.5 for `pre-review`.
   - Hold each stop the check raises as a checkpoint, as `references/checkpoints.md` gives it.
   - Done when the check ends with PASS or PASS WITH NOTES, or the user has decided at the stop "The third correction round failed".
2. End the run.
   - Hold the MANDATORY checkpoint of the result as `references/checkpoints.md` gives it, and show the result in the MANDATORY checkpoint template of `agents/pipeline_orchestrator_agent.md`, "MANDATORY Checkpoint Template (Integrity)", without its "Next step" line.
   - Show each claim beside its target there when the project has targets (`references/checkpoints.md`, "Each claim beside its target").
   - Name each integrity record and each compliance report of the run folder by its path.
   - Write `pipeline_state: completed` in `state.json`.
   - Done when the message is sent.

### manuscript

1. Before the first stage, read the worked runs of "What it reads" 14 and the stages and transitions of `references/pipeline_state_machine.md`.
   - The stages run in the order of that page, from the entry stage of Steps 1, as items 4 to 12 give them.
   - Every stage is followed by its checkpoint (`references/checkpoints.md`) and, after the user's confirmation, by its transition (item 2), before the next stage begins.
   - Each checkpoint shows each claim beside its target, and offers the way back to `research` where a claim would drop below its target (`references/checkpoints.md`, "Each claim beside its target" and "The way back to `research`").
   - Done when the entry stage is about to begin.
2. Make each transition between two stages.
   - Say which stage is about to begin.
   - Show the reinforcement below, filled from the row of `references/reinforcement_content.md` for the transition.
   - Check the stage's output against its schema in `references/handoff_schemas.md`, as `agents/pipeline_orchestrator_agent.md`, "4. Transition Management", gives, and pass on the materials its handoff table names for the transition.
   - Check that `material-passport.yaml` carries the version label of the stage's output, as step 3 of that page's "Schema validation step", under "4. Transition Management", asks.
   - Pass on the stage's declared inputs and the path of `material-passport.yaml` only, as that page's "Context Hygiene at dispatch" says.
   - Write the transition in `state.json`, as that page's "Writing the run's state" gives.
   - Done when the next stage has its inputs and `state.json` names it `in_progress`.
   The reinforcement, adapted to the next stage:

   ```text
   --- STAGE TRANSITION: [Current] -> [Next] ---

   Core Principles Reinforcement:
   1. [Most relevant IRON RULE for the next stage]
   2. [Most relevant Anti-Pattern to avoid in the next stage]
   3. Quality check: Is the output of [Current Stage] at least as good as [Previous Stage]? If not, PAUSE.

   Checkpoint: [MANDATORY/ADVISORY] - [What user needs to confirm]
   ---
   ```

3. Write `material-passport.yaml` when a stage ends, before its checkpoint.
   - Give the stage's output a new `version_label`, monotonically increasing within the run, as Schema 9 and "Validation Rules" 4 of `references/handoff_schemas.md` give it, with `origin_date` and `upstream_dependencies`.
   - Set `verification_status: UNVERIFIED` after a stage that changed the manuscript, and `VERIFIED` with `integrity_pass_date` after an integrity check that passed (`references/integrity_check.md` 3).
   - Carry forward the aggregates `agents/pipeline_orchestrator_agent.md`, "4. Transition Management", names, `experiment_alignment_results[]` among them.
   - Done when `material-passport.yaml` names the stage's output by its version label.

4. Stage 2, the writing, for a call given a `<project folder>`.
   - Invoke `/paper full '<project folder>'` through the Skill tool, with its own stops, and for a call with `--manuscript <name>`, `/paper full '<project folder>' --manuscript '<name>'`.
   - When the project's README holds `## Papers`, add the paper's folder to it, with the results the paper reports.
   - Done when `/paper full` has ended and `<project folder>/manuscript/`, or `<project folder>/manuscript-<name>/` for a call with `--manuscript <name>`, holds the main `.tex` and its `.bib`.
5. Stage 2.5, the first integrity check: run the integrity check of `references/integrity_check.md` on the draft as Stage 2.5, at the depth of Mode 1.
   - Done when the check ends with PASS or PASS WITH NOTES, or the user has decided at the stop "The third correction round failed".
6. Stage 3, the review, after Stage 2.5 for a call with no comments file.
   - Invoke `/paper-review-panel full '<main.tex>'` through the Skill tool, with its own stops.
   - Its stops hold the revision coaching after a Minor or Major Revision, as `references/two_stage_review_protocol.md`, "Stage 3: First Review (Full Review)" and "Stage 3 to 4 Transition: Revision Coaching", and `agents/pipeline_orchestrator_agent.md`, "Post-Review Socratic Revision Coaching", give.
   - The decision goes on as the stop "The review decision" says: Accept to Stage 4.5, Minor or Major Revision to Stage 4, Reject to the user's choice.
   - Read the seven dimension scores and the overall score from the "Dimension Scores" of the Editorial Decision, and write them to `score_trajectory.baseline` of `state.json`, the baseline of `references/score_trajectory_protocol.md`, "At Stage 3 (REVIEW)". Never make a score up.
   - Done when the Editorial Decision and the Revision Roadmap stand in that run's folder and `state.json` holds the baseline.
7. Stage 4, the revision.
   - After Stage 3, invoke `/paper revision '<main.tex>' '<comments file>'` through the Skill tool, with its own stops, with the Revision Roadmap as the comments file, or the reprioritized Revision Roadmap when the coaching wrote one.
   - With review comments in hand, follow `references/external_review_protocol.md`: the session parses the comments and confirms the parse with the user, as "Step 1: Intake and Structuring" gives it, at the stop "The parsed comments".
   - Hold the strategic coaching of "Step 2: Strategic Revision Coaching (External Revision Coaching)", within its 8 rounds, unless the user says "just fix it".
   - Write the structured comments of Step 1 to `external-comments.md` in the run folder.
   - Then invoke `/paper revision '<main.tex>' '<run folder>/external-comments.md'`, as "Step 3: Revision and Response to Reviewers" gives it.
   - A revision that leaves items unaddressed is the stop "An incomplete revision".
   - Write the round in `revision_history` of `state.json`, with the decision it answers, the items addressed and the items left.
   - Done when `/paper revision` has ended and the revised draft stands.
8. Stage 3', the re-review, after a Stage 3.
   - Invoke `/paper-review-panel re-review '<main.tex>' '<revision roadmap>' '<response to reviewers>'` through the Skill tool, with its own stops.
   - Its stops hold the residual coaching after a Major decision, as `references/two_stage_review_protocol.md`, "Stage 3': Second Review (Verification Review)" and "Stage 3' to 4' Transition: Residual Coaching", give.
   - The response to reviewers is the response letter the revision wrote, and is left out when it wrote none.
   - Read the seven dimension scores and the overall score of Stage 3' from the "Dimension Scores" of the re-review report, and write them to `score_trajectory.re_review` of `state.json`, take those of Stage 3 from `score_trajectory.baseline` (item 6), and never make a score up.
   - Compute the score deltas of `references/score_trajectory_protocol.md`, "At Stage 3' (RE-REVIEW)", from those scores, and write them to `score_trajectory.deltas` of `state.json`.
   - A delta below -3 on any dimension is the stop "A regression after the re-review".
   - An overall delta below 3 points on the 0-100 rubric, with no P0 issue left, is the stop "The early-stopping suggestion".
   - The decision goes on as the stop "The re-review decision" says: Accept to Stage 4.5, Minor to the minor-items run of item 10, Major to Stage 4'.
   - Done when the re-review report stands and the user has answered at "The re-review decision".
9. Stage 3', the completeness check, after a Stage 4 for review comments in hand.
   - The session makes the comparison of `references/external_review_protocol.md`, "Step 4: Self-Verification (Completeness Check)", itself, from `external-comments.md` and the response letter the revision wrote: every referee comment answered, each answer matching the change, each claimed change made.
   - It reassesses no quality, issues no Editorial Decision and raises no revision request, as that step says, and `/paper-review-panel re-review` is not invoked.
   - Show the result at the stop "The checkpoint after the completeness check".
   - A comment left unanswered is the stop "An incomplete revision".
   - Done when the user has confirmed the result, and the run goes on to Stage 4.5.
10. The minor items of a Minor decision at Stage 3', once.
    - Write the minor items of the re-review report to `minor-revision-comments.md` in the run folder.
    - When new results of `research` answer an item, the file holds every item of the review with its answer so far as well, as `references/checkpoints.md`, "The files of the added revision runs", gives.
    - Invoke `/paper revision '<main.tex>' '<run folder>/minor-revision-comments.md'` through the Skill tool, with its own stops.
    - Done when `/paper revision` has ended, and the run goes on to Stage 4.5.
11. Stage 4', the re-revision, once, after a Major decision at Stage 3'.
    - Write the new Revision Roadmap and the R&R Traceability Matrix (Schema 11) of the re-review into one comments file in the run folder, `re-revision-comments.md`.
    - When new results of `research` answer an item, the file holds every item of the review with its answer so far as well, as `references/checkpoints.md`, "The files of the added revision runs", gives.
    - Invoke `/paper revision '<main.tex>' '<run folder>/re-revision-comments.md'` through the Skill tool, with its own stops.
    - Mark each issue it leaves unresolved as an Acknowledged Limitation in `revision_history` of `state.json`.
    - Done when `/paper revision` has ended.
12. Stage 4.5, the final integrity check: run the integrity check of `references/integrity_check.md` on the revised draft as Stage 4.5, at the depth of Mode 2.
    - Before it, make the added revision run for the wording of a claim when `references/checkpoints.md`, "Each claim beside its target", asks for it.
    - Any verdict other than PASS with zero issues goes to the correction round, a PASS WITH NOTES with its notes as the list, within the same 3 rounds (`references/integrity_check.md` 6).
    - Start a fresh integrity agent for it, never the agent of Stage 2.5, since Stage 4.5 verifies every reference from scratch.
    - Done when the check ends with PASS and zero issues, or the user has decided at the stop "The third correction round failed".
13. End the run.
    - Write the audit trail of `references/reproducibility_audit.md`, "Audit Trail", to `audit-trail.md` in the run folder.
    - Show the full Progress Dashboard, with every detail and the audit trail, as `agents/state_tracker_agent.md`, "Dashboard Output Rules" 3, gives.
    - Deliver the final verified draft: name the main `.tex`, its `.bib`, each integrity record and each compliance report by its path, with the cumulative revision history: each round's decision, the items addressed and the items left as Acknowledged Limitations.
    - Write `pipeline_state: completed` in `state.json`.
    - Done when the message is sent.

### revision

`revision` answers one comments file of referee comments on the paper of the manuscript's folder ("What it reads" 3), in this order: the split of the comments, a campaign for each results comment, one Consolidate, Stage 2.5 the first integrity check, the coaching, `revision-comments.md`, one `/paper revision` as Stage 4, the completeness check, and Stage 4.5 the final integrity check. The campaigns and Consolidate run the items of "research" that the items below name, the stages from Stage 2.5 on run the items of "manuscript" that they name, each item as its subsection gives it, and Frame is not run again, except its choice of a dataset for a results comment that needs a dataset the project does not hold, and the targets of a project whose claims have none (item 3). No pivot and no level judge runs in `revision`.

1. Settle where the run stands, and keep it in `state.json` at each item, in the structure of `agents/state_tracker_agent.md`, "Tracked State Structure", with the keys below, which the other items name.
   - `current_stage` names the part that stands: `split` for item 2, `campaigns` for items 3 and 4, `consolidate` for item 5, and then `2.5`, `4`, `3p` and `4.5`, the stages of "manuscript" that items 6 to 10 run.
   - `split`, `campaigns` and `consolidate` are three stage ids that `revision` adds to the `stage_id` list of that page's `update_stage`, before `2.5`, `4`, `3p` and `4.5`, which items 6 to 10 write as "manuscript" writes them.
   - `stages.split`, `stages.campaigns` and `stages.consolidate` each hold `name` (`SPLIT`, `CAMPAIGNS` or `CONSOLIDATE`), `status`, `outputs`, `started_at` and `completed_at`.
   - `status` takes the values of that page's `update_stage`: `pending`, `in_progress`, `completed` or `skipped`.
   - In `revision`, `skipped` also marks Consolidate for a run with no results comment left (item 5), which the user did not choose.
   - `stages.split` also holds `skill: paper` and `mode: revision-coach`.
   - `split_confirmed` is `true` once the user has confirmed the split at its stop (item 2), and `false` before.
   - `revision_comments` holds one entry per comment of the parsed list, in its order, with these keys:
     - `id`: the coach's id, such as `R1-1`.
     - `kind`: `results` or `text`, as the split stands.
     - `state`: `open`, `in_campaign`, `answered_by_results` or `answered_in_text`.
     - `campaign`: the campaign's folder name under `code/experiments/`, or `null`.
     - `results`: the entries of `## Results and how to reproduce` that answer it, or an empty list.
     - `test_data`: `open_again` for a comment whose opening of test data already opened the user's confirmation of the split allows (item 2), or `null`.
   - `pipeline_state` is `awaiting_confirmation` at each stop of items 2 to 5 that waits on the user's answer, as `agents/pipeline_orchestrator_agent.md`, "Writing the run's state", gives for a checkpoint.
   - `pipeline_state` is `paused` at the stop "The jobs submitted", where the session ends while the jobs run; in `revision` it marks that stop as well as a pause the user asks for.
   - `pipeline_state` is `running` again once the user answers or the run is continued, so that Steps 2 offers the run after any of these stops.
   - A run continued at Steps 2 goes on at the item its `current_stage` names, and within `campaigns` at the campaign that stands, which "research" item 2 reads from the README's `### The stage and campaign that stand`.
   - One run answers one comments file, and the referee comments of a later round are a new run, `/researcher revision` with their own comments file, once this run has ended.
   - Done when the item the run goes on at is known and `state.json` names it.
2. Split the comments: invoke `/paper revision-coach '<comments file>' '<main.tex>'` through the Skill tool, with its own stops.
   - Its stop "The parsed comments" is where the user confirms the parse, so "manuscript" item 7 does not parse the comments again.
   - Read the parsed comments with their commitments, the output of Step 3.5 of the `paper` skill's `agents/revision_coach_agent.md`, from the run folder that run made under `paper-runs/` in the parent of the comments file's folder, since the Revision Roadmap holds no commitment type.
   - A comment with a commitment of type `add_experiment` or `add_analysis` is a results comment, and every other comment is a text comment: the types the coach gave decide, never the session's own reading of a comment.
   - Show the split at the stop "The split of the comments": each comment with its id, its commitments and their types, under results comments or under text comments.
   - A comment the user moves to the other side counts as a comment of that side from then on, so a text comment moved to results work gets its campaign at item 3.
   - Show each claim beside its target there, and mark each text comment that asks for less than a target (`references/checkpoints.md`, "Each claim beside its target").
   - Confirming the split is no word for such a comment, which gets one of the answers of `references/checkpoints.md`, "The way back to `research`".
   - Mark at the stop each comment that needs test data already opened, read from `### Methods tried and test data opened`, or for a project without that table from the results its files show, with the dataset and how often it was opened.
   - The user's confirmation of the split is the user's word for one such opening for each comment marked as needing it.
   - Write the split into `revision_comments` with `split_confirmed: true` (item 1), and each results comment, by its id and as quoted lines, into `### The stage and campaign that stand`.
   - Done when the user has confirmed the split and the README names each results comment.
3. Run each results comment as one campaign of the project's Experiments stage, by "research" items 6 to 15, one comment at a time.
   - Before the first campaign, a project whose README holds a claim with no target gets its targets by "targets" item 4, the targets alone.
   - A results comment that needs a dataset the project does not hold first has that dataset chosen by "research" item 5, the stop "The dataset" with its candidates, their size, licence and fit to `## Constraints and limits`, for that comment only.
   - The dataset chosen is written into `## Data` beside the project's dataset, as a `### <dataset>` of its own.
   - Frame's questions of "research" item 4 are not asked again.
   - A results comment that needs a new dataset or a new baseline then has the pieces of code it needs built and read in Build, by "research" item 9 for those pieces only, and the runs of the new baseline are then that comment's campaign.
   - Each brief of a campaign quotes, beside the research question, the results comment the campaign answers, as quoted lines, `> `, so that the builder and the reviewer read the code against the comment.
   - Write `state: in_campaign` and the campaign's folder name into the comment's entry of `revision_comments` when its campaign starts.
   - Each campaign's section in `### The stage and campaign that stand` names the comment it answers by its id, and the run folder of the revision, so that a new session resumes the revision from the README (item 1).
   - Each campaign keeps the counts of `research`: 3 returns to its own start ("research" item 12), 2 returns of a piece of code to a builder ("research" item 8), each builder's report sent back once before its review ("research" item 7), 2 implementation causes for one result ("research" item 15) and the two counts of methods of the setting, counted for the campaign and not for a claim (`references/targets.md`, "The count of methods").
   - Compare reads each result of the campaign against the baseline as "research" items 13 and 14 give it, and for a comment that asks for a new baseline it reads the project's method against that new baseline.
   - A lead over that new baseline that is smaller than the target of a claim puts the claim below its target, since the paper will report that baseline.
   - A claim that a campaign weakens below its target is the stop "A claim below its target", by `references/targets.md`, "A claim below its target".
   - When a campaign ends, show each claim beside its target, as `references/checkpoints.md`, "Each claim beside its target", gives.
   - An opening of test data that the user's confirmation of the split allows runs with no second question, its row written with those words, and any further opening of it is the stop "The test data opened again".
   - "research" item 15 sends the work on with its stops as they stand, except for the causes and the counts that item 4 gives and its bullets on the pivot and the level judge.
   - A results comment is answered when a result of its campaigns beats the baseline, once each claim the campaign left below its target has the user's answer at the stop "A claim below its target", and its entry of `revision_comments` then holds `state: answered_by_results` and those results.
   - Done when each results comment is answered, or is answered in text alone at the stop of item 4.
4. Stop at a results comment that the results do not answer yet: the stop "A comment the results do not answer yet".
   - It arises at a diagnosis whose cause is the dataset, which "research" item 15 sends to Frame, or the research question, for which it starts a pivot, since neither runs in `revision`.
   - It arises under the automatic and the unattended setting when a count of methods is reached with no result that beats the baseline, in place of the stop "A claim below its target".
   - It arises under the manual setting when the user, at the stop "A claim below its target", stops trying methods for the comment.
   - It arises at once under the manual setting when a result does not beat the baseline and weakens no claim.
   - It shows the comment, each method tried with its result against the baseline, the diagnosis with its cause and the next proposal, and for a dataset or a research question cause the line `/researcher research <project folder>`, which runs on the changed dataset or question outside the revision.
   - Before that line is offered, the work it starts is written into the README, as `references/targets.md`, "Work to do on a finished project", gives.
   - The stop asks whether that work is wanted, and its line is removed on a no.
   - The user's word sends the next proposal on as a new campaign at item 3, or has the comment answered in text alone: the response says what the revision does instead, as `paper`'s response letter does for a comment it declines, and names no result that does not beat the baseline.
   - Done when the comment is back at item 3, or its entry of `revision_comments` holds `state: answered_in_text`.
5. Consolidate, once every results comment is answered: run "research" items 16 and 17 once for the revision, the reproduction run and the record of the experiments written again with the results of the campaigns.
   - It runs whenever a campaign of the run produced a result, on a cluster or off one.
   - A run with no results comment left, every comment moved to text work at the split, skips this item, with `stages.consolidate.status: skipped`.
   - Copy the record's `experiment_intake_declaration` and `experiment_provenance[]` into `material-passport.yaml` again, as Steps 4 does.
   - The end of `research` that "research" item 17 names stays the stage that stands in `### The stage and campaign that stand`, so that "What it reads" 3 and "research" item 1 still read the project as one `research` started.
   - Done when "research" item 17 is done, or the item is skipped.
6. Stage 2.5 and the coaching: run "manuscript" items 1 to 3 for the stages of this run, then "manuscript" item 5, then the bullet of "manuscript" item 7 on the strategic coaching.
   - The parsed comments of item 2 are the structured list of `references/external_review_protocol.md`, "Step 1: Intake and Structuring", which the coaching reads.
   - Done when Stage 2.5 has ended as "manuscript" item 5 says, and the coaching has ended within its 8 rounds or the user has said "just fix it".
7. Write `revision-comments.md` in the run folder.
   - Give each comment of the parsed list a section `## <id>`, in the list's order, with the comment as given, as quoted lines, and the response the coaching settled for it, when it settled one.
   - For a results comment answered by results, add the lines of the README's `## Results and how to reproduce` of each result that answers it and beats the baseline, each written as the scientific claim it supports, as the Rules bullet on a fact from code says.
   - For a results comment answered in text alone (item 4), add that it is answered in text, with what the revision does instead, and no result.
   - End the file with a section `## Result files for the results check`: the result file under `code/results/` of each result the file names, each marked as a source of the results check and no text of the manuscript or the response letter.
   - In that last section, name the `negative_results[]` of `experiment-record.yaml` as dead ends that no sentence of the manuscript or the response letter presents (Rules).
   - Done when the file, read back, holds a section for each comment of the parsed list and the last section.
8. Stage 4, the revision: invoke `/paper revision '<main.tex>' '<run folder>/revision-comments.md'` through the Skill tool, with its own stops.
   - At its stop "The session's questions", answer where the study's result files and code are with the result files of `revision-comments.md`, the project's `code/` and `experiment-record.yaml`, so that its row Existing Materials names them for its results check, and put its other questions to the user.
   - A revision that leaves items unaddressed is the stop "An incomplete revision", and the round is written into `revision_history`, as the last two bullets of "manuscript" item 7 give them.
   - Done when `/paper revision` has ended and the revised draft stands.
9. Stage 3', the completeness check: run "manuscript" item 9, with `revision-comments.md` in place of `external-comments.md`.
   - Done when "manuscript" item 9 is done.
10. Stage 4.5 and the end of the run: run "manuscript" item 12, then "manuscript" item 13.
    - Before the message of "manuscript" item 13, write into the README's `## Papers`, beside the paper's folder, the results the revision added.
    - Write the end of the revision, with its run folder and its comments file, into `### The stage and campaign that stand`, beside the end of `research`, which stays the stage that stands.
    - The message also names the results the revision added and each comment answered in text alone.
    - Done when "manuscript" item 13 is done, `## Papers` names the results the revision added and `### The stage and campaign that stand` names the end of the revision beside the end of `research`.

## Stops

The checkpoints wait for the user, and so does every other row but the fourteen refusals at the end, which name their cause and leave nothing, except that "A skill not installed", raised before an approval, leaves the README as the project then stands. Under the unattended setting, the run answers a stop in the user's place or waits at it, as the three tables of `references/unattended.md` give for each stop of `researcher`, `paper` and `paper-review-panel`. Each checkpoint of a manuscript also shows each claim beside its target and can offer the way back to `research` (`references/checkpoints.md`). A run of `paper` or `paper-review-panel` stops at its own stops, which its `SKILL.md` gives. The next stop of a run that holds a proposal for a stronger claim, whichever mode raises it, also shows that proposal (`references/targets.md`, "A stronger claim"). A stop of `research`, whatever it is, also shows each partly met line of an early check ("targets" item 3) that no stop has shown yet.

| Stop | When | What it shows | What resumes it |
|---|---|---|---|
| The entry point | A call matches no line of Quick start (Steps 1) | The Quick start line the request matches, with the materials found and what the entry stage needs | The user confirms the line or names another, and the run goes on with it |
| A README in the old layout | A call of `idea`, `research`, `research adopt`, `full` or `revision` on a project whose `README.md` is in the old layout of `references/project_layout.md`, "A README in the old layout", before any item of the mode (Steps 1) | That the README is in the old layout, and the line `/researcher readme <project folder>` | `/researcher readme <project folder>`, whose drafts the user approves and which writes the README, then the call again |
| An unfinished run | A run folder of the same mode holds an unfinished state (Steps 2) | The Progress Dashboard of that run and the stage it stopped at | The user continues that run from its stage, or starts a new run |
| The record of the experiments | The project folder holds no `experiment-record.yaml` (Steps 4) | The question, asked once, whether the paper reports experiments of its own, with the result files found | The user's answer and, with experiments, the record built with the user, written before the run goes on |
| The run's configuration | Before the first stage (Steps 5) | The entry stage, the run or depth of each stage, the token estimate, the interaction-count budget and the questions of the compliance agent, in `full` each proposal for a stronger claim not shown yet ("full" item 6), for an unattended run with no approval what "The approval of an unattended run" shows, and once an approval is used up first the question whether this run is to be unattended | The user confirms or adjusts it and answers the questions, and a yes to a stronger claim sends `full` back to `research` |
| The checkpoint after Stage 2 | `/paper full` has ended (manuscript item 4) | The FULL or SLIM checkpoint of `references/checkpoints.md` | The user's answer, as "Checkpoint Confirmation Semantics" gives it, with continue going on to Stage 2.5 |
| The checkpoint after Stage 2.5 | The first integrity check passed (manuscript item 5) | The MANDATORY checkpoint with the verdict per phase and the ethics verdict | The user's explicit confirmation, with the run going on to Stage 3, or to Stage 4 with a comments file |
| The review decision | `/paper-review-panel full` has ended (manuscript item 6) | The MANDATORY checkpoint with the Editorial Decision and the counts of the Revision Roadmap, and for Reject the choice of a major restructuring at Stage 2 or the end of the run | The user's explicit answer: Accept to Stage 4.5, Minor or Major Revision to Stage 4, Reject to Stage 2 or to the end, with every material saved |
| The parsed comments | Review comments in hand were parsed (manuscript item 7) | The External Review Summary and the structured list of the comments | The user confirms the list or corrects it |
| The strategic coaching | Review comments in hand were confirmed (manuscript item 7) | Each question of `references/external_review_protocol.md`, "Step 2: Strategic Revision Coaching (External Revision Coaching)" | The user's answer, within 8 rounds; "just fix it" skips the coaching |
| An incomplete revision | `/paper revision` left items unaddressed (manuscript item 7), or the completeness check found a comment left unanswered (manuscript item 9) | Each item left, with its reason | The user goes on to the next stage or has the items revised again |
| The checkpoint after Stage 4 | `/paper revision` has ended (manuscript item 7) | The FULL or SLIM checkpoint | The user's answer, with continue going on to Stage 3' |
| A regression after the re-review | A score delta below -3 at Stage 3' (manuscript item 8) | Each dimension that regressed and by how much, and the reviewers' comments on it | The user proceeds and the regression is recorded, has Stage 4' fix only those dimensions, or has the pre-revision text of those sections restored |
| The early-stopping suggestion | The overall delta is below 3 points with no P0 issue left (manuscript item 8) | That the revision loop has converged, with the deltas | The user stops the revision loop and goes to Stage 4.5, or overrules it |
| The re-review decision | `/paper-review-panel re-review` has ended (manuscript item 8) | The MANDATORY checkpoint with the new decision and the residual issues | The user's explicit answer: Accept to Stage 4.5, Minor to one `/paper revision` run for the minor items and then Stage 4.5 (manuscript item 10), Major to Stage 4' |
| The checkpoint after the completeness check | The session's completeness check of a revision for review comments in hand has ended (manuscript item 9) | The MANDATORY checkpoint with each comment, its answer and whether the claimed change was made | The user's explicit confirmation, with the run going on to Stage 4.5 |
| The checkpoint after Stage 4' | `/paper revision` has ended (manuscript item 11) | The FULL or SLIM checkpoint, with the issues marked as Acknowledged Limitations | The user's answer, with continue going on to Stage 4.5 |
| The checkpoint after Stage 4.5 | The final integrity check passed with zero issues (manuscript item 12) | The MANDATORY checkpoint with the verdict per phase and the ethics verdict | The user's explicit confirmation, and the run ends (manuscript item 13) |
| A FAIL of an integrity check | The verdict is FAIL, or at Stage 4.5 of `manuscript` PASS WITH NOTES (`references/integrity_check.md` 4) | The MANDATORY checkpoint with the correction list sorted by severity, or the notes | The user's confirmation, and the correction round runs (`references/integrity_check.md` 6) |
| The third correction round failed | The check has not passed after 3 correction rounds (`references/integrity_check.md` 6) | The items still failing and the items that cannot be verified | The user decides, as `references/pipeline_state_machine.md`, "Integrity Check FAIL Loop", gives: handle them by hand, remove the citations that cannot be verified, or go on with a "partially unverified" warning |
| The pick of the prose findings | The correction rounds of a stage have ended, and `/writing` has reviewed the manuscript (`references/integrity_check.md` 6) | The numbered report of `/writing`, whole | The user's one-line reply, `all`, `all but 3, 7`, `2, 5` or `none`, and the findings it names go to `/paper revision` |
| The failure-mode block | A mode is SUSPECTED, or Mode 1, 3, 5 or 6 has INSUFFICIENT EVIDENCE (`references/integrity_check.md` 4) | Each mode flagged with its detection questions and evidence | The user confirms the flag, and the passage is fixed by `/paper revision` and the check runs again (`references/integrity_check.md` 5), overrides it with reasons written in `state.json`, or revises the passage and the check runs again |
| The compliance block | The compliance agent's `block_decision` is `block` (`references/integrity_check.md` 4) | The block message of `references/compliance_checkpoint_protocol.md`, "On block", with the maturity note of `agents/compliance_agent.md` for a Mandatory item | The user picks (a) backfill, giving the missing material, which reaches the manuscript through `/paper revision` before the compliance agent runs again, (b) manual handling, editing the manuscript and having the compliance agent run again, or (c) the override of the Override Ladder, with its rationale. After an override, the session starts the compliance agent again with it, writes the `disclosure_addendum` it returns to a file of the run folder and gives that file to `/paper revision` as its comments (`references/integrity_check.md` 5) |
| A BLOCKED ethics verdict | The ethics check of the record is BLOCKED (`references/integrity_check.md` 4) | The problem and its resolution path, as `references/ethics.md`, "Verdict and stop", gives | The user accepts the fix, which goes to `/paper revision` before the check runs again, overrides with reasons written verbatim in `state.json`, or revises the passage |
| A CONDITIONAL ethics verdict | The ethics check of the record is CONDITIONAL (`references/integrity_check.md` 4) | Each issue with its exact fix, and each fix that needs a fact only the user has | The user's confirmation, and each fix goes to `/paper revision` in a correction round (`references/integrity_check.md` 5 and 6); a fix that needs a fact only the user has is named in the final message |
| The searches did not run | The two `lookup.py search` runs of a claim left out every index and its web search found nothing ("novelty" item 2) | Each index left out with the reason `lookup.py` printed, and that the claim gets no verdict | The user runs the check again: `/researcher novelty`, the next round of the interview, or the item of `research` that made the check |
| No claim to check | The idea holds no claim the session can state ("novelty" item 1) | The idea as read, and the question what it holds to be new | The user's claim, and the run goes on with it |
| The sketch | A call of `idea` gives no `<sketch file>` and no text read as the sketch, and no interview is continued or reopened ("idea" item 3) | The question for the rough sketch of the idea, in the user's words | The user's sketch, and the interview goes on |
| The project folder | A call of `idea` or `full` whose text after the mode is read as the sketch, before the mode's first item ("What it reads" 1) | The sketch as read from the call, and the question for the project folder | The user's project folder, made when it does not exist, a new project ("idea" item 3), and the run goes on with the call's sketch; an interview continued or a reopening of that folder ("idea" items 1 and 2) sets the call's sketch aside, as it does a `<sketch file>`, and its first round says so |
| A reopening | The README holds research questions and claims, the newest progress file holds no choice still open or none exists, and the call did not come from `research` ("idea" item 2) | The research questions and claims that stand, and the question for the reopening evidence | The user's reopening evidence, and the choices it bears on are asked again |
| A round of the interview | Each round of the interview ("idea" item 7) | The novelty pages of the round, then each choice of the round with its options, their pros and cons, one recommendation and the lazy option, each claim option with its verdict and page, and the answer form | The user's answers |
| A claim found done | The novelty page of a round of the interview gives a settled claim the verdict `done` ("idea" item 5) | The claim, the confirmed works that already do it and the page, as the first choice of the next round of the interview | The user's answer: a sharpened claim, another claim, or the claim dropped |
| The end of the interview | No choice of the idea is open ("idea" item 10) | The section `## Research questions and claims` as the README will hold it, each claim that has a target beside its approved wording and its target | The user confirms it, and it is written, or corrects it and it is shown again |
| A project underway | `research` on a folder that holds files beyond what `idea` and `novelty` write, whose README names no stage of `research` ("research" item 1) | What the folder holds, and the line `/researcher research adopt <project folder>` | The user runs `/researcher research adopt <project folder>` |
| Frame's questions | Frame, before the dataset ("research" item 4, "targets" items 1 and 2), in more than one message when a question waits on an answer | Each question the README does not answer yet, each with its options and a recommendation. First the research questions and claims, the venue or its rank with the claims each paper reports, the baseline, the metric, the four limits, the setting with its two counts, the cluster's facts, and what the project is, its problem, why it matters and what it does. Then the proposed target of each claim, except under the unattended setting, the venues of a rank with their reasons, and the example papers of each venue, or the request for them when neither the guidelines nor two papers can be read | The user's answers, written into the README, and the run goes on to the early check and then to the dataset |
| A line of the early check not met | The level judge's early check gives the contribution or the difference from the closest work as not met, whatever the setting ("targets" item 3) | The line, what the venue asks for, the judge's evidence, and ways to strengthen the idea with one recommendation | The user's answer: the idea strengthened, another venue, or going on with the line named in the README |
| The approval of an unattended run | Under the unattended setting, once in Frame after the early check and before the dataset ("research" item 4), after the targets of a project that had none ("targets" item 4), at "The run's configuration" of a run with no approval (Steps 5), at once when the user changes to the setting in words, or on a later call once an approval is used up | The claims with their targets, the venues with their venue levels, the early check with each line not met, the limits and the counts, the permission to pivot, where the run ends, the papers in their order and the facts only the user has, with what the setting does and can use up (`references/unattended.md`, "The one approval"), and once an approval is used up, first the question whether the run is to be unattended | The user approves it or changes a part, and answers each line not met and each fact. The approval is written into the README or `state.json`, and the run goes on alone. A user who wants no unattended run names the setting that holds |
| A project without targets | A claim of the README, or of a project with results and no README, has no target and was not added after Frame (`references/targets.md`, "A claim added after Frame"), in `research adopt`, in `research` when it resumes, in `revision` before its first campaign, and in `manuscript` before the approval of an unattended run ("targets" item 4) | For each claim its earliest wording with its file or commit beside the current one, whether the current one is narrower and where it changed, the proposed target with an older README's value as the lead, the openings of test data found, and each claim whose method was chosen on test data with the data that could confirm it | The user approves or changes each target, and the run goes on to the venue, the venue level and the early check, in `revision` to the campaigns, or in `manuscript` to the approval |
| The dataset | Frame's choice of the dataset, a diagnosis that blames the dataset ("research" items 5 and 15), a pivot's new claim that the project has no evidence left to confirm, a gap of the venue level that needs data the project does not hold ("research" item 15), a claim added after Frame (`references/targets.md`, "A claim added after Frame"), and in `revision` a results comment that needs a dataset the project does not hold ("revision" item 3) | Each candidate dataset with its size, its licence, how it is obtained, the published works that report on it, whether it fits each limit, its training, validation and test data and what each target needs of it ("Confirmed on" and the data of the early test), and the recommendation | The user's pick and approval of the completed targets, written into the README, and the run goes on to Build, or back to the gap, the added claim or the comment that asked for the dataset |
| A piece of code that does not pass its review | A third review of a piece still reports a finding that makes a result false, or for a proof any finding ("research" item 8) | The findings of each review of the piece, with its briefs and reports in `notes/code/` | The user's word: a new brief from what the user says, another way to build the piece, or the work sent back to Frame |
| A builder's report still unfinished | The builder's second report, after its first was sent back under "research" item 7, still leaves an item of "What to build" unbuilt with no proof that it cannot be built as written | Each item left unbuilt, with the brief and the builder's second report in `notes/code/` | The user's word: the item built by a new brief, the brief changed, or the piece set aside |
| The jobs submitted | Jobs were submitted, or a job of a resumed project has not ended ("research" items 2 and 10) | Each job id with its script, and that the README holds them | `/researcher research <project folder>`, in this session or a new one, which resumes from the README, or the user's request to poll |
| A job that fails | A job's log shows an error, or its result file lacks a value the metric asks for ("research" item 10) | The job's script, the lines of its log that show the error, and the result file | The user's word: a brief for the fault through "research" items 6 to 8, the job submitted again as it stands, or the work sent back to Frame |
| A limit reached | Under the unattended setting, the next job would pass a limit the user approved ("research" item 10) | The limit, what the run has used, what stands, and what the next job needs and is for | The user's word: a higher limit, a smaller job, or the end of the run at what stands |
| A claim below its target | A claim is below its target or shown false, in any stage, or a third implementation cause stands for one result, under the setting and the conditions of `references/targets.md`, "A claim below its target" ("research" items 7 to 9, 13 and 15) | For each such claim the approved wording and the target, the evidence with its file, what was tried, the diagnosis with its cause, the ways to win the claim back with one recommendation, and the narrower wording as what the evidence supports now | The user's word: a way to win the claim back, new counts of methods, another setting, a pivot, or a change of the claim or its target that the user asks for, as that section carries out each answer. In `revision` the user can also stop trying methods for the comment, the stop "A comment the results do not answer yet" ("revision" item 4) |
| The test data opened again | A run would read test data that the README records as opened for the same claim, whatever the setting (`references/targets.md`, "Validation data and the final comparison"), the openings of several gaps in one question ("research" item 15) | Each opening asked for with its claim, first the data not yet opened that could serve in its place, then how many methods were tried and how often the data was opened | The user's word: the unopened data, the opening, written into its row with those words, or neither, and the work goes on with the validation data |
| A gap in the venue level | A gap is left after the second comparison of the results with the venue level, or no experiment can supply it, whatever the setting ("research" item 15) | Each gap with the level judge's evidence, and what more experiments could supply | The user's word: more campaigns with one more comparison after them, another venue ("targets" items 2 and 3), a pivot, or Consolidate with the gaps named in the README |
| The choice of a pivot | A pivot has its alternatives checked and tested, or none is left ("pivot" item 6) | The pivot page: why the question is left, what was learned, each alternative with its target, its level against the original one, its verdict and its small test, and one recommendation | The user picks an alternative, names another question, keeps the claim with another method, asks for the one new draw when no alternative is left, or ends the project ("pivot" item 7) |
| A number that does not reproduce | A second reproduction run still differs from what is reported, or a second reading of a proof still reports a finding ("research" item 16) | Each number, table and figure that differs, with the reported and the reproduced values and the comparison's file, or each finding with the proof's file | The user names the stage the work goes back to, and Consolidate runs again after it |
| What the adopt mode found | `research adopt` on a project with no usable README ("research adopt" item 2) | For each stage, what the files show of it with the file that shows it, whether its completion criterion holds, and the stage where the run continues | The user confirms once, with any correction, and the README is drafted ("research adopt" item 3) |
| The README drafts | A run of `readme`, or "research adopt" item 3, has drafted the README and, for a project with a code folder, its `README.md` and `.depositignore` ("readme" item 4) | Each draft whole with every change from the file it replaces, the section or `notes/` file each fact of the old text went to, each sentence's source, each question, each `notes/` file with its name, and the code folder with the files it was found by when no README named it | The user confirms or corrects the code folder, or answers that the project has none, answers the questions and approves each draft, corrected and shown again where the user corrects it, and the drafts are written ("readme" item 5) |
| The modes of full | `idea` has ended in `full` ("full" item 3) | The modes `full` will run and the ones it leaves out, each with its reason | The user confirms once, or changes the modes, and `## Next` records them |
| A result short of its target | In `full`, after `research`, a result is partial or unfinished, or a claim is below its target or rests on a result that does not beat the baseline ("full" item 5) | Each such result named as partial or unfinished and each such claim as short of its target; `manuscript` offered only for a claim whose result beats the baseline, with the analyses of it; for one whose result does not, the next proposal of Compare and the way back to Experiments | The user's word: `manuscript` on a result that beats the baseline, an approved change of the target for a claim below it, or the way back to Experiments with the proposal |
| The split of the comments | `/paper revision-coach` has ended in `revision` ("revision" item 2) | Each comment with its id, its commitments and their types, under results comments (a commitment of type `add_experiment` or `add_analysis`) or under text comments, each claim beside its target, each comment marked that needs test data already opened, and each text comment marked that asks for less than a target | The user moves a comment from one side to the other or confirms the split, which is also the word for each marked opening, and the run goes on to the campaigns. Confirming is not the word for a comment that asks for less than a target, which gets one of the answers of `references/checkpoints.md`, "The way back to `research`" |
| A comment the results do not answer yet | In `revision`, a diagnosis of a results comment names the dataset or the research question as the cause, a count of methods of the automatic or the unattended setting is reached with no result that beats the baseline, or under the manual setting the user stops trying methods for the comment or a result does not beat the baseline and weakens no claim ("revision" item 4) | The comment, each method tried with its result against the baseline, the diagnosis with its cause and the next proposal, and for a dataset or a research question cause the line `/researcher research <project folder>` for the changed dataset or question outside the revision | The user's word: the next proposal as a new campaign, or the comment answered in text alone, with no result that does not beat the baseline named in `revision-comments.md`, the response letter or the manuscript |
| A fact only the user has | Under the unattended setting, a step needs a fact, a signature, a payment or an account that neither the approval nor a file gives, once all work that does not need it is done (`references/unattended.md`, "A stop that waits") | The fact, the step that needs it, and what waits on it | The user's answer, added to the facts of the approval, and the run goes on |
| A run that fails | A run of `paper` or `paper-review-panel`, or an agent, fails or ends with no output (any stage) | The error, with the state saved in the run folder | The user retries the run or pauses it. No integrity check or failure-mode block is skipped |
| No manuscript | The call gives no `<main.tex>`, or one that does not exist (Steps 1) | The mode's line of Quick start | The call corrected, then `/researcher` again |
| No project folder | For `manuscript`, `novelty` or `revision`, the `<project folder>` does not exist, for `readme` it does not exist or is empty, or a call of `idea`, `research`, `research adopt`, `readme`, `full` or `revision` gives none, other than a call of `idea` or `full` whose text is read as the sketch, which asks for it ("What it reads" 1) (Steps 1) | The mode's line of Quick start | The call corrected, then `/researcher` again |
| No comments file | The `<comments file>` does not exist, or a call of `revision` gives none (Steps 1) | The mode's line of Quick start | The call corrected, then `/researcher` again |
| A skill not installed | In a run of `integrity`, `manuscript`, `research`, `research adopt`, `full` or `revision`, the `paper` folder, or for `manuscript` and `full` the `paper-review-panel` folder, with its `SKILL.md`, is in neither place of "What it reads" 5 (Steps 1), or in a run of `research` or `research adopt` the `paper-review-panel` folder is in neither place before the approval of an unattended run that ends at a draft ("What it reads" 7) | That `researcher` runs that skill, with both paths | The skill installed, then `/researcher` again, which resumes a project from its README |
| lookup.py not found | In a run of `integrity`, `manuscript`, `research`, `research adopt`, `full` or `revision`, the `paper` folder holds no `templates/lookup.py` (Steps 1) | That the integrity agent looks every reference up with it, and Frame the published works on each dataset and the venue level's papers, with the path | `paper` installed whole, then `/researcher` again |
| No idea given | A call of `novelty` gives no `<idea>`, or one that holds no word (Steps 1) | The line of `novelty` in Quick start | The call corrected, then `/researcher` again |
| No sketch file | The `<sketch file>` of a call of `idea` does not exist (Steps 1) | The line of `idea` in Quick start | The call corrected, then `/researcher` again |
| No paper for the novelty check | In a run of `novelty` or `idea`, the `paper` folder with its `SKILL.md` is in neither place of "What it reads" 5 (Steps 1) | That the novelty check confirms each work it cites with `paper`'s `lookup.py`, with both paths | `paper` installed, then `/researcher` again |
| No lookup.py for the novelty check | In a run of `novelty` or `idea`, the `paper` folder holds no `templates/lookup.py` (Steps 1) | That the session searches for the prior work and confirms each work it cites with it, with the path | `paper` installed whole, then `/researcher` again |
| Nothing to adopt | The `<project folder>` of a call of `research adopt` does not exist or is empty (Steps 1) | The line of `research` in Quick start, which starts a new project | `/researcher research <project folder>` |
| No manuscript name | A call's `--manuscript` has no `<name>`, or one that is not a folder name of letters, digits, `-` and `_` (Steps 1) | The line of `manuscript` with `--manuscript` in Quick start | The call corrected, then `/researcher` again |
| No project of research | The project folder of a call of `revision` holds no `README.md` whose `### The stage and campaign that stand` under `## Working state` names a stage of `research` or the end of `research` (Steps 1) | That `revision` runs campaigns of the stages of `research` on the project, with the lines `/researcher research adopt <project folder>` for a project underway and `/researcher research <project folder>` | That mode run first, then `/researcher revision` again |
| No paper to revise | The manuscript's folder of a call of `revision`, `manuscript/` or `manuscript-<name>/`, holds no `main.tex` (Steps 1) | The manuscript's folder, and the line of `manuscript` in Quick start, with `--manuscript <name>` for a further paper | The paper written by that mode, then `/researcher revision` again |
| The runner is not known | The runner check of `plan-orchestration`'s "Launching an agent" finds both runners or neither, before the first agent starts ("Rules") | What that section's refusal shows | A session started on one runner, then `/researcher` again |

## Anti-patterns

| Anti-pattern | Why it fails | Do instead |
|---|---|---|
| Skipping an integrity check because the paper looks fine | A paper that looks fine still holds the fabricated references the check exists to find | Run Stage 2.5 and Stage 4.5 in every run of `manuscript` and `revision`, whatever the perceived quality |
| The session writing, reviewing or verifying the paper itself | The run then lacks the runs and the agent whose checks it reports | Invoke `paper` and `paper-review-panel` through the Skill tool and start the integrity agent, and let the session only direct and record |
| Moving past a MANDATORY checkpoint with no answer | The user loses the decision the checkpoint exists for | Wait for the user's explicit answer at every MANDATORY checkpoint, or under the unattended setting pass only a checkpoint that `references/unattended.md` lets pass, and write the choice down |
| A later stage worse than an earlier one | A long run loses its principles as its context fills, and a revision can be worse than the draft | When a stage's output is worse than the stage before, pause and read the principles again before going on |
| A revision that drops reviewer concerns in silence | A concern left out unmarked is never answered | Account for every concern in the R&R tracking table, each with its status |
| A final check that re-checks only the first check's issues | The revision can add new issues, which go unchecked | Run Stage 4.5 from scratch, with a fresh integrity agent |
| Skipping the failure-mode checklist or its block | The failures it looks for read like competent work and pass every other check | Run the checklist at Stage 2.5 and Stage 4.5, and record each override with the user's reasons in `state.json` |
| What a prior work does, written from memory | The page can then name a work that does not exist or that does something else, and a verdict rests on it | Read its abstract or passage in the run and confirm it with `resolve` ("novelty" items 3 and 4) |
| A verdict `new` written as "no such work exists" | Three searches per claim can miss a work, and the reader takes the claim as proved new | Write that no closer work was found by these searches, with the searches listed on the page ("novelty" item 5) |
| The novelty page given to `paper` as the user's own sources | `paper` then skips its literature search, and at most five works per claim stand in for it | Name the page's `.bib` in the Existing Materials row at `paper`'s intake and keep Phase 1 in the run ("novelty" item 7) |
| A claim found `done` carried into the next round of the interview as it stands | The research then sets out to show what a confirmed work already shows | Drop the claim or sharpen it beyond the works the page names ("idea" item 5) |
| The answers of the interview held in the conversation until the end | A session that ends early loses them, and a new session cannot continue the interview | Write each answer into the progress file as it settles ("idea" item 8) |
| A choice of the idea taken for the user, or a fact asked of the user | The user loses the decision, or spends time on what a lookup gives | Put each choice with its options and a recommendation, and look each fact up ("idea" items 4 and 7). Only a pivot of an unattended run settles a choice itself |
| The session writing or fixing the code of `research` itself | Its context fills with code and logs, and no reviewer reads what it wrote | Write a brief and start a builder, then a reviewer ("research" items 6 to 8) |
| A job submitted before the review, other than the builder's small local test | A leak of test data or a wrong metric costs cluster hours and yields a false number | Submit every job but the small local test only after a reviewer's report with no finding that makes a result false ("research" item 8) |
| A computation on a cluster's login node, a small local test included | It runs outside the scheduler's limits and the cluster's rules | Run it as a job through the scheduler, as `references/slurm.md` gives it |
| Polling the scheduler by default | The session is held open for hours, and its state is lost if it dies | Write the job ids to the README and stop, and poll only when the user asks or the setting is unattended ("research" item 10) |
| A result that does not beat the baseline written as a finding of a paper | The paper then reports what the next method is meant to replace, and the idea is left there | Record it as a dead end with its diagnosis, and propose the next method ("research" items 14 and 15) |
| Dropping the idea after one weak method | One method's result says little about the idea | Show what was tried and the next proposal at the stop ("research" item 15) |
| A new method that changes only a setting or the form of the input | It tests nothing the diagnosis named as the cause | Propose a change of objective, of optimisation or of model structure ("research" item 14) |
| A dead end deleted | A later session tries it again, and the record of the experiments loses it | Keep it runnable in `code/attic/`, indexed, and listed in `## Dead ends (do not retry)` ("research" item 14) |
| A number called reproduced from reading the code | A missing cache or a wrong path shows only when the command runs | Run `code/run_all.sh` once in a clean copy and compare ("research" item 16) |
| The files of a project underway moved into the default layout | The project's own scripts and paths break | Record the project's own names in `### Where things live` ("readme" item 2, which "research adopt" item 3 runs) |
| A README rewritten and written without its draft shown | A fact moved to the wrong place reaches the file every later run reads first, unseen | Show each draft with where each fact of the old text went, and write after the user's approval ("readme" items 4 and 5) |
| A fact of the old README dropped because no section of the layout holds it | The project loses what only that README recorded | Keep it in a `notes/` file the section links ("readme" item 2) |
| The state of a project kept only in the conversation | A new session cannot resume it | Write the README before each stage ends, as the Rules bullet on the notes says |
| Any other piece briefed before the early test is read | The project pays for code whose claim a small test could have shown wrong | Build and read the early test first ("research" item 9) |
| A weakened claim noted and carried along to Compare | Several small weakenings add up to a paper below the level the user approved | Read each report and result against the targets when it arrives (`references/targets.md`, "Reading against the targets") |
| The narrower claim recommended as the way out | The project's level drops by the session's word | Recommend a way to win the claim back, or the pivot, and show the narrower wording as what the evidence supports now (`references/targets.md`, "A claim below its target") |
| Methods compared on the test data | The best of several on one test set is favoured by luck | Choose the method on the validation data and open the test data once (`references/targets.md`, "Validation data and the final comparison") |
| The session judging its own results against the venue | The one who made the results grades them | Start the level judge and leave the session's opinion out of what it is given ("targets" item 3) |
| A pivot's claim confirmed on the data that suggested it | The data fits the claim by construction, and the main claim stays unproved | Name evidence that did not suggest it in "Confirmed on" ("research" item 5) |
| `full` going on to `manuscript` on a partial result | The paper then reports work that is not done | Name the result as partial and wait for the user's word, or under the unattended setting finish it first ("full" item 5) |
| The session sorting the referee comments into results work and text work by its own reading | Its sorting can differ from the commitment types the coach gave, which the revision and the completeness check read | Take the split from the commitment types `add_experiment` and `add_analysis` of `/paper revision-coach`, and let the user move a comment at the stop ("revision" item 2) |
| An unattended run that lowers a claim, a check or a limit to keep going | The user approved the level once and reads the result last | Wait at the stop, with what the user needs to answer it (`references/unattended.md`, "What no unattended run does") |
| Changing a file of the manuscript outside `/paper revision` | The change bypasses `paper`'s patches, its checks and its own stops | Send every correction, fix and addendum to `/paper revision` as its comments |

## Rules

- In `integrity`, `manuscript` and `revision`, the session holds the role of `agents/pipeline_orchestrator_agent.md`: it reads that page and follows it, and starts no agent for that role.
- In `integrity`, `manuscript` and `revision`, the session holds the role of `agents/state_tracker_agent.md`: it writes the run's state itself, in that page's structure, and starts no agent for that role.
- The agents a run of `integrity`, `manuscript` or `revision` starts for its integrity checks are the integrity agent and the compliance agent, each a fresh agent on the runner's default agent, started as `plan-orchestration`'s "Launching an agent", "A fresh agent on the runner's default agent" says, for each integrity check.
- A run of `novelty` or `idea` starts no agent: the session makes every search, read, lookup and write itself.
- In `research` and in the campaigns of `revision`, the session directs the work and builds nothing itself: it writes each brief, starts each builder, each reviewer and in `research` the level judge, reads their reports, decides the next stage, writes the README and submits the jobs.
- The agents that a run of `research` starts are a builder and a reviewer for each piece, and the level judge for each early check, for each comparison of a paper with its venue level and, in an unattended run, for each reading of a pivot's alternatives, each a fresh agent on the runner's default agent, started as `plan-orchestration`'s "Launching an agent", "A fresh agent on the runner's default agent" says.
- The campaigns of a run of `revision` start a builder and a reviewer for each piece, started the same way, and no level judge.
- No session writes a narrower claim, a lower lead or a lower venue level as the project's own without the user's answer: it writes what the evidence supports now under the claim's "Stands" line, and the target stands as approved.
- A stop of `research` that waits for the user is written into `### The stage and campaign that stand` before it is shown, and the user's answer in its place when it is given, so that a new session raises the stop again or goes on from the answer.
- Under the unattended setting, the run answers each stop as `references/unattended.md` gives, writes each choice into the list of choices, and passes a checkpoint without waiting but skips no integrity check.
- A run of `research` or `revision` uses no worktree, no landing and no ledger: the briefs and reports of its pieces of code are files of the project's `notes/code/`.
- A run of `full` starts the agents of the modes it runs, and no other.
- One documented command, `code/run_all.sh`, rebuilds every reported number, table and figure from the raw inputs, then runs `code/paper.py` ("research" items 9 and 16), in every project that computes something.
- `code/run_all.sh` names each missing prerequisite at its start, before it does any work ("research" item 9).
- Nothing computes on a cluster's login node ("research" item 10, `references/slurm.md`).
- Every job on a cluster goes through the scheduler ("research" item 10, `references/slurm.md`).
- An idea is not shelved after a weak first attempt: each result that does not beat the baseline gets its diagnosis and the next proposal, except an analysis for a gap of the venue level ("research" items 14 and 15).
- The project's notes let a new session resume without the conversation: each stage of `research` writes the README before it ends ("research" items 3 to 17).
- A new session of `research` reads the README first ("research" item 2).
- A result that does not beat the baseline is guidance for the next method, recorded as a dead end, except an analysis for a gap of the venue level ("research" item 14).
- No text of `research`, `full` or `revision`, and nothing any of them sends to `manuscript` or to `/paper revision`, `revision-comments.md` and the response letter included, frames a result that does not beat the baseline as a finding to publish, and no negative or null result is written up: such a result is recorded as a dead end, guidance for the next method, as the bullet above says.
- The session holds the interview of `idea` itself and invokes no skill for it, since `grill` reads a roadmap entry and a plan configuration, which a research project does not have.
- Every run of `paper` and `paper-review-panel` is invoked through the Skill tool, with its own stops: `/paper full`, `/paper-review-panel full`, `/paper revision`, `/paper-review-panel re-review` and `/paper revision-coach`.
- Every change the run makes to the manuscript is made by `/paper revision`, given its comments as a file of the run folder.
- The corrections the session sends to `/paper revision`, and every text of a record that reaches the manuscript, hold no file names, script names, paths, code identifiers, job, run or exit-code language or software-operations wording.
- A fact from code or a log is written in them as the scientific claim it supports.
- No correction and no record asks that a recorded null result be written into the manuscript.
- A claim that contradicts an entry of `negative_results[]` is a FAIL of the integrity check, corrected by changing the claim.
- The revision loop of `manuscript` holds Stage 4 and Stage 4', one `/paper revision` run each, after a Minor decision at Stage 3' one `/paper revision` run for its minor items, and the added revision runs of Steps 5, and no further revision run.
- The revision loop of `revision` holds Stage 4 alone, one `/paper revision` run for the comments file ("revision" item 8), and the added revision runs of Steps 5.
- Each of these caps stands in place of the cap of `paper` on revision rounds across runs, and each run of `paper` keeps its own rounds.
- At most one Stage 4' runs, and after it the run goes to Stage 4.5 with no return to a review.
- A reference, and a work a novelty page cites, is confirmed when `lookup.py resolve` prints a record on one index or more with a ratio of 0.70 or above and no `DOI_MISMATCH`, read as the `paper` skill's `agents/citation_compliance_agent.md`, "Looking a reference up", says.
- A judged claim rests on a passage read in the run from the source's text, each passage line checked with `lookup.py quote-check`, as `agents/integrity_verification_agent.md`, "E2. Source Tracing", gives.
- The originality screen searches the web at both depths, as `references/plagiarism_detection_protocol.md` gives it.
- The user can pause or leave the run at any checkpoint, and can skip no integrity check.
- A run of `integrity` or `manuscript` given the same input follows the same stages and checks in every session.
- Every artifact of a run of `integrity` or `manuscript` carries its version label in `material-passport.yaml`, and the passport carries the `repro_lock` of `references/artifact_reproducibility_pattern.md`, as `references/reproducibility_audit.md` gives them.
- A run whose stages are split among the members of a team follows `references/team_collaboration_protocol.md` for the roles, the handoffs and the state of each member's run folder.
- The run folder holds `state.json`, `material-passport.yaml`, `external-comments.md` when review comments were in hand in `manuscript`, `revision-comments.md` in `revision`, `minor-revision-comments.md` after a Minor decision at Stage 3', each `integrity-<stage>-<n>.md`, each `compliance-<stage>-<n>.md`, each `corrections-<stage>-<n>.md`, `checked-<stage>/`, `prose-<stage>.md`, `prose-check-<stage>.md` and `prose-restore-<stage>.md` when a prose review followed a correction round, each `failure-modes-<stage>-<n>.md`, `backfill-<stage>-<n>.md`, `compliance-<stage>-<n>-override.md` and `disclosure-addendum-<stage>-<n>.md` a block's answer wrote, `re-revision-comments.md` when Stage 4' ran, `left-items-comments.md`, `target-wording-comments.md` and `new-results-comments.md` when an added revision run was made, and `audit-trail.md` at the end of a `manuscript` or `revision` run.
- The skill reads and writes no file of any other tool, such as a project manifest: what it records of a project stands in the files of `references/project_layout.md`.
- Every path and every value the user gives reaches a command as one argument in single quotes, a single quote inside it written `'\''`, so that `the author's method` reaches the command as `'the author'\''s method'`, and a project folder reaches `mkdir`, `sbatch` and `code/run_all.sh` the same way.
- The user's words reach a novelty page, a progress file, a pivot page, a brief of `research` and the README as text: an idea or a sketch as quoted lines, `> `, and a line of an answer that opens with `#` also as a quoted line, so that no line of the user's opens a section.
- A referee comment reaches `revision-comments.md`, a brief of a campaign and the README as supplied text, each of its lines a quoted line, `> `, so that a line of it that opens with `#` opens no section.
- The session's messages follow the user's language, and academic terms stay in English.
