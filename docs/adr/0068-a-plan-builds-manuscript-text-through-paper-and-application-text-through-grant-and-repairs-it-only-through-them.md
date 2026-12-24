# 0068. A plan builds manuscript text through paper and application text through grant, and repairs it only through them

Status: proposed

## Context

A plan can have steps whose deliverable is the text of a manuscript or of a grant application. `paper` and `grant` write such text by patches, with checks of its citations, its prose and its compile. Both start agents of their own, and a builder agent starts none (`docs/dev/change-standard.md`, "Where the work happens"). Both wait for the user at stops of their own, while `plan-orchestration` runs unattended, and `paper` continues no unfinished run in a later session (ADR 0020, superseded by ADR 0043 in that sentence). Neither takes a brief as its input: each mode takes its own arguments. A landing starts no other skill between its cherry-pick and its commit (`skills/orchestration/land/SKILL.md`, Rules).

## Decision

- A step whose deliverable is manuscript content has the executor `paper`, and a step whose deliverable is grant-application content has the executor `grant`. The orchestrating session invokes the skill in the step's worktree. No step mixes such text with other work.
- The step line names the one call the step makes, with its mode, and the user approves it with the step list. The brief holds that call, its input files and the answers to the questions the skill will ask, and every requirement of the brief reaches the skill through an input file of the form the mode reads.
- With self-rule off, the questions that can be foreseen go to the user in one stop before the build, and every later stop of the skill goes to the user as the skill shows it.
- With self-rule on, the orchestrator answers the skill's stops. It waits for the user when a fact only the user has is missing, when a claim would be dropped or weakened, when a Critical review issue is left, when a funder config needs approval, when a file the run did not write would be replaced, and when a stop comes back after its one retry.
- The text is changed only through the skill. A repair round is one run: `/paper edit` when every finding is a small exact change, `/paper revision` when at least one is not, and `/grant revise` for an application. A small fix after the last review is made the same way in the worktree, before the landing starts.
- The session writes the step's report from the run, and the agents the skill started are recorded in the plan with the others.

## Alternatives rejected

- A builder agent that writes the text from the brief: the text would have none of the patches and checks of the two skills.
- `paper` and `grant` taught to read a brief: `paper`'s modes are copies of their source (ADR 0043), and the plan's needs would enter them.
- Every stop left to the user under self-rule: an unattended plan would halt at routine confirmations.
- Every stop answered under self-rule: a claim could be weakened, or a fact made up, without the user.
- Small fixes made on main during the landing: the session would edit the text by hand, or main would stay half-landed while a skill runs.

## Consequences

A plan can hold the code of a project, its manuscript and its grant application, each built by the skill or the agent made for it. A plan that needs two modes on one text has two steps. A run that waits when its session ends is started again. A new stop of `paper` or `grant` needs an answer in the plan skills.
