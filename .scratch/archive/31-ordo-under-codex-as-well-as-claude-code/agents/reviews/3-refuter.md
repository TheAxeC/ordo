# Refuter report: step 3 of plan 31, the Codex stop and listing

The step does what its five items ask, within the small-text-step size. One Behaviour finding stands. Under Codex, `list_agents` still shows an agent that has ended, and the changed text defines only the word "listed" for the stricter meaning (running or `pending_init`). Three of the sentences that read the listing say "shows" instead: `land` Steps 1 (line 51), `plan-orchestration` line 306 and the glossary's dead builder. Taken literally, those three still count a completed or interrupted Codex agent as present. For that reason cases 2 and 4 are partial.

Worktree: .agents/worktrees/31-ordo-under-codex-as-well-as-claude-code-3, base 26599ba.

## Commands run and what they printed (from the worktree root)

- `git diff 26599ba`: hunks in two files only, `skills/academic/paper/SKILL.md` (line 196) and `skills/orchestration/plan-orchestration/SKILL.md` (lines 444-457).
- `git status --short`:
  ```
   M skills/academic/paper/SKILL.md
   M skills/orchestration/plan-orchestration/SKILL.md
  ?? .scratch/31-ordo-under-codex-as-well-as-claude-code/agents/reviews/3-report.md
  ```
- `git diff --numstat 26599ba`:
  ```
  1<tab>1<tab>skills/academic/paper/SKILL.md
  7<tab>2<tab>skills/orchestration/plan-orchestration/SKILL.md
  ```
  That is 11 lines added plus removed. No script, test or configuration file is touched.
- Verify 1, the brief's perl character-set check over the two files: printed nothing, `exit1=0`.
- Verify 2, `grep -rn 'stop_agent' skills agents utils docs/glossary.md README.md`: printed nothing, `exit2=1`.
- `LC_ALL=C grep -n '[^ -~]'` over the builder's report: printed nothing, `exit3=1`.
- `git show 26599ba:skills/orchestration/plan-orchestration/SKILL.md | grep -n -e stop_agent -e "live agents"` printed lines 449 and 452 of the base, which confirms the builder's first read of case 1:
  ```
  449:  - Under Codex, `stop_agent` on the agent's task name, read from its rollout as above.
  452:  - Under Codex, `list_agents`, which lists the live agents of the session's tree by task name. A recorded agent is in the listing when its task name, read from its rollout as above, is.
  ```
- `wc -l` on the two files: `624` and `1164`, which match the builder's report.
- Versions at the base, by `git show 26599ba:...`: plan-orchestration is `version: "10.1.0"` and paper is `version: "5.2.0"`. `agents/reviews/1-refuter.md:229` in the ledger records both as raised once in step 1 of this plan (10.0.0 to 10.1.0, 5.1.0 to 5.2.0).

## Items of "What to build"

1. The stop: holds. Line 452 reads "Under Codex, `interrupt_agent` with the agent's task name, read from its rollout as above, as `target`." No shipped file names `stop_agent` (verify 2).
2. The listing: holds.
   - Line 455 says `list_agents` lists by task name with a status and keeps an agent that ended.
   - Line 456 counts an agent as listed only while it has the status `running` or `pending_init`.
   - Line 457 counts `completed`, `interrupted`, `errored` and no entry as no longer listed.
   - The Claude Code bullet (line 454) is unchanged.
   - Line 456 leaves out the brief's clause "which every other skill reads as still running". The section's lead sentence on line 453 carries that meaning.
3. The resume: holds.
   - Line 447 is the Claude Code condition.
   - Line 448 is the Codex condition, an entry with any status, with the reason that `followup_task` resumes a completed or interrupted agent.
   - Line 449 says "An agent that can no longer be resumed is gone."
4. `paper` line 196: holds. "When the agent to resume is gone, as `plan-orchestration`'s "Launching an agent", the resume, says, start a new agent of the role with a start's prompt, and give it the files the gone agent wrote." The rest of the sentence is kept.
5. No other file or sentence: holds, by `git status --short` and the diff above. No version raise is needed: the plan already raised both skills once in step 1, and `docs/dev/skill-layout.md` line 24 asks for one raise per plan. The builder's report gives a different reason ("item 5 forbids any other sentence"), but the outcome is correct.

## Cases

- **Case 1, the stop: met.** Line 452 and verify 2 above.
- **Case 2, an agent that finished: partial.** Line 457 calls a `completed` agent no longer listed, so `spec` line 439 ("no longer lists") and `land` line 244 ("still listed") read right. The two sentences the case itself names do not say "listed":
  - `plan-orchestration` line 306: "A builder is dead when the runner's agent listing no longer shows it ..."
  - `land` line 51: "... the runner's agent listing of that section must show none of them left."

  Under Codex the runner's agent listing is `list_agents` (line 455). Line 456 uses "`list_agents` shows its task name" for the raw entry. Read literally, `list_agents` still shows the completed builder. See Behaviour 1.
- **Case 3, an agent still running: met.** `spec` lines 102 and 482 and `plan-orchestration` line 294 say "still lists". A `running` agent is listed by line 456, so the check refuses.
- **Case 4, an interrupted agent: partial.** Same reason as case 2. `land` line 51 says "show", and `list_agents` shows the agent with the status `interrupted`. `land` line 244 ("still listed") reads right.
- **Case 5, paper's resume: met.** A `completed` role agent has an entry, so by line 448 it can be resumed, so it is not gone (line 449), and `paper` lines 193 and 196 start no new agent. With no entry it is gone and a new agent starts. `grant` line 77 ("as the `paper` skill's Steps 8 says of a role") inherits this and reads right.
- **Case 6, Claude Code unchanged: met.** Lines 445, 451 and 454 are unchanged. Line 447 states the condition that `paper` line 196 used before ("not in the runner's agent listing").

## Findings

### Spec

None.

### Proof

None. Every command the builder quotes was rerun and prints what the report says, with one exception named under "Declined to judge" (`git diff <path>`).

### Standards

None beyond Behaviour 1. That finding is also a case of the prose standard's "No synonym cycling. One term per concept" (prose-standard.md section D) and of `docs/dev/skill-layout.md` "One meaning has one place".

- The sentences longer than 20 words are lines 447, 448, 455, 456 and 457, and `paper` line 196. Each carries the tool, the task name and the statuses, or the reason clause, which the mechanism needs. The prose standard allows that, and the builder's report names each one.
- Each line holds one rule, as "Lists and tables" asks.
- The text is ASCII, has no history and is in the present tense.

### Behaviour

1. **Place:** `skills/orchestration/plan-orchestration/SKILL.md` lines 455-457.

   **Quoted hunk:**
   ```
   +  - Under Codex, `list_agents`, which lists the agents of the session's tree by task name with a status, and keeps an agent that ended.
   +  - Under Codex, a recorded agent is listed only while `list_agents` shows its task name, read from its rollout as above, with the status `running` or `pending_init`.
   +  - Under Codex, an agent with the status `completed`, `interrupted` or `errored`, or with no entry for its task name, is no longer listed.
   ```

   **What is wrong:** The new meaning is attached to the words "listed" and "no longer listed". Line 456 itself uses "`list_agents` shows its task name" for the raw entry, whatever its status. The sentences that read the listing with the verb "show" are:
   - `land/SKILL.md` line 51: "Then the runner's agent listing of that section must show none of them left."
   - `plan-orchestration/SKILL.md` line 306: "A builder is dead when the runner's agent listing no longer shows it and no report arrived".
   - `docs/glossary.md` line 35 and `skills/ordo/ordo-init/templates/plan-terms.md` line 30, dead builder: "a builder the runner's agent listing no longer shows".

   Under Codex these sentences meet one tool and two meanings of "shows". The brief's decision 1 assumed that defining "listed" makes every such sentence read right. That holds for the "lists" and "listed" sentences (spec 102, 404, 439 and 482; plan-orchestration 290 and 294; land 244; ordo-help 90). It does not hold for the "shows" ones.

   **Failure scenario:** A Codex session runs `/land`. It stops the builder with `interrupt_agent`, and `list_agents` then shows `{"agent_name":"/root/builder_31_3_1","agent_status":"interrupted"}`. The session reads land line 51 literally, decides the listing still shows the builder, and refuses with "Agents still running". It stops again and gets the same result on every try, so the step never lands. Likewise, after a Codex builder completes with no report, the orchestrator reads line 306, sees the builder still shown, and waits for it instead of reporting it dead.

   **Fix within this step's paths:** Phrase line 456 and line 457 in terms of the listing showing the agent. For example: "Under Codex, the runner's agent listing shows a recorded agent, and the agent is listed, only while `list_agents` gives its task name ... the status `running` or `pending_init`." Line 456 would then use a different verb for the raw entry.

2. **Place:** `skills/orchestration/plan-orchestration/SKILL.md` line 448.

   **Quoted hunk:**
   ```
   +  - Under Codex, such an agent can be resumed while `list_agents` holds an entry for its task name, whatever its status, since `followup_task` resumes a completed or interrupted agent.
   ```

   **What is wrong:** "whatever its status" covers `errored`. The probes under Open item E (plan.md lines 77-78) show `followup_task` resuming a `completed` agent and an `interrupted` one, and nothing for `errored`. The sentence's own reason names only those two statuses. The brief's item 3 asks for "whatever its status", so this is brief-conformant, and the claim for `errored` has no evidence behind it.

   **Failure scenario:** A `paper` role agent under Codex ends `errored`. `paper` line 196 counts it as not gone and resumes it with `followup_task`, and no new agent starts. If Codex does not run a turn for an errored agent, the run waits on an agent that never answers. One probe of `followup_task` on an errored agent would settle this.

## Small-text-step size rule

Holds: 11 lines added plus removed by `git diff --numstat 26599ba` (1+1 and 7+2), and no script, test or configuration file.

## Sentences that use the listing, the stop or the resume, read against the changed text

Listed with `grep -rn` across `skills`, `docs/glossary.md`, `agents`, `utils` and `README.md` for "agent listing", "still lists", "no longer lists", "still listed", "none of them left", "stop tool", "gone", "list_agents" and "interrupt_agent", and a second grep for agent resumes.

- **Read right under both runners:** spec 102, 404, 439 and 482; plan-orchestration 290, 294 and 435; land 244; ordo-help 90; self-rule.md 154; the glossary's runner and stop entries, in both copies; paper 193, 195 and 196; grant 77; researcher 308; referee 211.
- **Read wrong under Codex when taken literally:** land 51, plan-orchestration 306, and dead builder in both glossary copies (Behaviour 1).
- **Every other "gone" hit** is about files, folders or the user's progress, not agents.

## Declined to judge

- The builder's report quotes `git diff skills/orchestration/plan-orchestration/SKILL.md` and `git diff skills/academic/paper/SKILL.md`. These are git commands outside the three allowed, so they were not run. `git diff 26599ba` shows the same hunks, and `git status --short` shows nothing staged.
- The builder's first reads by `sed -n` ranges were not rerun as such; the same ranges of land, plan-orchestration, spec and paper were read in the worktree.
- Two possible problems were left out of the findings because the diff does not change them:
  - Whether Claude Code's runner listing shows a completed agent. Line 447 ties resuming under Claude Code to the listing, which line 453 describes as telling whether an agent is still running. Under Claude Code, a completed agent can be resumed through the message tool. This pairing was in `paper` line 196 before the change, and case 6 requires the Claude Code meaning to stay the same.
  - `plan-orchestration` line 307 finds a builder "by its agent id in its own listing", while a Codex listing is by task name.
- How Codex behaves on `followup_task` to an `errored` agent: no probe exists (Behaviour 2).

Usage: ab75fc5fdfacd9e51, claude-opus-5-5, 100336 tokens, 14 tool uses, 2.2 minutes

## Closed

- Behaviour 1: fixed at landing on main. The listing's two Codex bullets now say that the runner's agent listing shows a recorded agent, and the agent is listed, only with the status `running` or `pending_init`, and that it no longer shows it, and the agent is no longer listed, with `completed`, `interrupted` or `errored` or no entry. `land` line 51, `plan-orchestration` line 306 and the glossary's **dead builder** then read right under Codex with no change of their own.
- Behaviour 2: fixed at landing on main. The Codex resume now names the statuses `running`, `pending_init`, `completed` and `interrupted` in place of "whatever its status", so an `errored` agent is gone and `paper` starts a new role agent for it.
