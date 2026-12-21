# Report: step 3, the Codex stop and listing as Codex offers them

Everything in the brief is done.

## Open items of the state file, verbatim

- none.

## The cases' first read (unchanged tree, before any change)

Each case was read on the unchanged tree against `skills/orchestration/plan-orchestration/SKILL.md` lines 444-452 (`sed -n 438,454p`), `land` Steps 1 (`sed -n 44,53p skills/orchestration/land/SKILL.md`), `plan-orchestration` lines 286-310, `spec` lines 98-104 and 436-441, and `paper` line 196 (`sed -n 185,200p skills/academic/paper/SKILL.md`). No case showed the brief's own rules wrong, so the build went ahead.

- Case 1, the stop: unmet on the unchanged tree. Line 449 read "Under Codex, `stop_agent` on the agent's task name", and `grep -rn 'stop_agent' skills agents utils docs/glossary.md README.md` printed `skills/orchestration/plan-orchestration/SKILL.md:449:  - Under Codex, `stop_agent` on the agent's task name, read from its rollout as above.`
- Case 2, an agent that finished: unmet on the unchanged tree. Line 452 counted a recorded agent as in the listing "when its task name ... is", and the probe shows `list_agents` keeps a completed agent, so `plan-orchestration` line 306 never called the builder dead and `land` Steps 1 ("must show none of them left") failed for it.
- Case 3, an agent still running: met on the unchanged tree. A `running` agent is in the listing, so `spec`'s "A brief check still running" (line 482, with Steps 1 at line 102) refuses.
- Case 4, an interrupted agent: unmet on the unchanged tree. An agent listed as `interrupted` still had its task name in `list_agents`, so `land` Steps 1 failed.
- Case 5, `paper`'s resume: on the unchanged tree `paper` line 196 started a new agent only when the agent was "not in the runner's agent listing"; a completed agent keeps its entry, so `paper` resumed it, but once "listed" means `running` or `pending_init` (item 2) the same sentence would start a new agent for it, which is the reason for item 4.
- Case 6, Claude Code unchanged: met; the Claude Code bullets of the resume, the stop and the listing are the text the change keeps.

## The cases after the change (read)

- Case 1: met. Line 452 reads "Under Codex, `interrupt_agent` with the agent's task name, read from its rollout as above, as `target`." and the grep prints nothing (below).
- Case 2: met. Line 457 reads "Under Codex, an agent with the status `completed`, `interrupted` or `errored`, or with no entry for its task name, is no longer listed." A completed builder with no report is then dead by `plan-orchestration` line 306, and `land` Steps 1's check passes for it.
- Case 3: met. Line 456 counts an agent with the status `running` as listed, so `spec` line 102 and its stop at line 482 refuse.
- Case 4: met. After `land`'s stop by `interrupt_agent` (line 452), the status `interrupted` is "no longer listed" (line 457), so `land` Steps 1's check passes.
- Case 5: met. Line 448 reads "Under Codex, such an agent can be resumed while `list_agents` holds an entry for its task name, whatever its status, since `followup_task` resumes a completed or interrupted agent." A completed role agent is resumable, so it is not gone (line 449) and `paper` line 196 starts no new agent; with no entry it is gone and a new one starts.
- Case 6: met. Lines 445, 451 and 454 (the Claude Code bullets) are unchanged in `git diff`; the new Claude Code resume bullet (line 447) says the agent can be resumed while the runner's agent listing shows it, which is the condition `paper` line 196 used before.

## DONE / NOT DONE

| Item | State | Command that proves it | Output |
|---|---|---|---|
| 1, the stop names `interrupt_agent` with the task name as `target` | DONE | `git diff skills/orchestration/plan-orchestration/SKILL.md` | `+  - Under Codex, `interrupt_agent` with the agent's task name, read from its rollout as above, as `target`.` |
| 2, the listing by status | DONE | same diff | three `+  - Under Codex, ...` lines of "The listing"; the Claude Code bullet unchanged |
| 3, the resume: when an agent can be resumed, and gone | DONE | same diff | three `+` lines under "The resume" |
| 4, `paper` line 196 | DONE | `git diff skills/academic/paper/SKILL.md` | `+   - When the agent to resume is gone, as `plan-orchestration`'s "Launching an agent", the resume, says, start a new agent of the role with a start's prompt, and give it the files the gone agent wrote.` |
| 5, no other file or sentence | DONE | `git diff --numstat` | two files only, below |
| Verify 1, character set | DONE | the brief's perl command over the two files | prints nothing; `exit=0` |
| Verify 2, `stop_agent` | DONE | `grep -rn 'stop_agent' skills agents utils docs/glossary.md README.md` | prints nothing; `grep exit=1` |
| Verify 3, under 20 lines | DONE | `git diff --numstat` | `1<tab>1<tab>skills/academic/paper/SKILL.md` and `7<tab>2<tab>skills/orchestration/plan-orchestration/SKILL.md`, 11 lines in all |
| Verify 4, list items and sentence length | DONE | read, below | departures named below |

## Verify 4: the new and changed bullets against the standards

Each bullet holds one rule, in the present tense, with no history, and each "Under Codex" rule is its own bullet, as `docs/dev/skill-layout.md` "Lists and tables" asks. Departures from the prose standard's "under roughly 20 words unless the mechanism needs more":

- Line 448 (Codex resume, 29 words): the reason clause "since `followup_task` resumes a completed or interrupted agent" is a qualifier that changes the rule (it is why a completed agent is still resumable), so it stays in the bullet as "Lists and tables" says.
- Line 455 (`list_agents` with a status, 24 words), line 456 (listed only while running or pending_init, 27 words) and line 457 (no longer listed, 24 words): each carries the tool, the task name read from the rollout and the statuses, which the rule needs whole.
- Line 447 (Claude Code resume, 25 words): the "skill that resumes an agent it started earlier in the run" is item 3's scope and stays with the rule.
- `paper` line 196 (39 words): it was 37 words before; the rest of the sentence is kept as item 4 requires.

## Terms

- **runner** (glossary: "with its agent tool, message tool, stop tool and agent listing"): "the runner's agent listing" on lines 447 and 453 and the stop tool on line 451 are used in that sense; `interrupt_agent` is the Codex stop tool. Holds.
- **stop** (glossary: "To stop an agent is also to end a running agent through the runner's stop tool"): `interrupt_agent` ends the agent's running turn and leaves it `interrupted`; the entry's sense holds, and `land` Steps 1, "The stop on another model" (line 435) and `references/self-rule.md` line 154, which stop an agent "through the runner's stop tool", read right with it.
- **dead builder** (glossary: "a builder the runner's agent listing no longer shows and whose report never arrived"): unchanged; with line 457 a completed or interrupted Codex builder with no report is dead, which is case 2.
- "gone" is no glossary term; line 449 defines it for this use, and `paper` line 193 ("when the agent to resume is gone") already used it and now reads under that definition.

## Files with line counts

- `skills/orchestration/plan-orchestration/SKILL.md`: 624 lines (`wc -l`), 7 added and 2 removed.
- `skills/academic/paper/SKILL.md`: 1164 lines (`wc -l`), 1 added and 1 removed.
- `.scratch/31-ordo-under-codex-as-well-as-claude-code/agents/reviews/3-report.md`: this report.

## Judgment calls the brief left open

- The Claude Code resume rule (item 3) is written as its own bullet, followed by the Codex rule and the definition of gone, each a bullet, since each can be broken while the others hold.
- `metadata.version` of the two skills is not raised: item 5 forbids any other sentence of the two files, and the version raise is left to the plan's landing, as the orchestrator decides.

## Host- or user-visible changes, before and after

- Codex stop. Before: "Under Codex, `stop_agent` on the agent's task name, read from its rollout as above." After: "Under Codex, `interrupt_agent` with the agent's task name, read from its rollout as above, as `target`."
- Codex listing. Before: "Under Codex, `list_agents`, which lists the live agents of the session's tree by task name. A recorded agent is in the listing when its task name, read from its rollout as above, is." After: "Under Codex, `list_agents`, which lists the agents of the session's tree by task name with a status, and keeps an agent that ended." / "Under Codex, a recorded agent is listed only while `list_agents` shows its task name, read from its rollout as above, with the status `running` or `pending_init`." / "Under Codex, an agent with the status `completed`, `interrupted` or `errored`, or with no entry for its task name, is no longer listed."
- Resume. Before: nothing said when an agent can be resumed. After: "A skill that resumes an agent it started earlier in the run can resume it under Claude Code while the runner's agent listing shows it." / "Under Codex, such an agent can be resumed while `list_agents` holds an entry for its task name, whatever its status, since `followup_task` resumes a completed or interrupted agent." / "An agent that can no longer be resumed is gone."
- `paper` Steps 8. Before: "When the agent to resume is not in the runner's agent listing of `plan-orchestration`'s "Launching an agent", start a new agent ...". After: "When the agent to resume is gone, as `plan-orchestration`'s "Launching an agent", the resume, says, start a new agent ...".

## Anything in the brief wrong or impossible

None. Every premise read held on the tree: line 449 named `stop_agent` and nothing else in the grep's paths did; the listing readers sit at the lines the brief names (`plan-orchestration` 290, 294, 306, 307; `spec` 102, 404, 439, 482; `land` 51, 244; `ordo-help` 90).
