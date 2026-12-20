# Step 1 refuter report (on .agents/worktrees/31-ordo-under-codex-as-well-as-claude-code-1, base 17c8162)

A page this report cites (the rules file, a standard, a skill's text) is named with its section, never with a line number, since a page's lines move and a section's name does not. A finding in code keeps its `file:line`.

The report is written in the rules file's character set. A character outside it in a quoted line is written by its name in angle brackets, such as `<tab>` or `<em dash>`.

## Verification (rerun by the reviewer)

All of these ran from the worktree root unless a line says otherwise.

```
sh skills/ordo/ordo-init/templates/check_config.test.sh 2>&1 | tail -1
PASS: check_config.py scratch tests
sh skills/ordo/ordo-init/templates/sync_rules.test.sh 2>&1 | tail -1
PASS: sync_rules.py scratch tests
python3 skills/ordo/ordo-init/templates/sync_rules.py . --only glossary
ok: the plan-terms block equals the template
exit 0
sh utils/pin.test.sh 2>&1 | tail -1          (the test sets HOME to a scratch folder and unsets CODEX_HOME)
PASS: pin.sh scratch tests
sh skills/orchestration/land/templates/land.test.sh 2>&1 | tail -1
PASS: land.sh scratch tests
sh skills/ordo/session-retro/templates/transcript_window.test.sh 2>&1 | tail -1
PASS: transcript_window.py scratch tests
character-set perl check over the 57 changed and new files (git diff 17c8162 --name-only, plus the untracked files of git status --short)
(no output)
exit 0
python3 -c '...description lengths...' | sort -n | tail -5
1022 skills/academic/grant/SKILL.md
1022 skills/academic/submit/SKILL.md
1022 skills/orchestration/roadmap/SKILL.md
1023 skills/academic/paper/SKILL.md
1023 skills/academic/referee/SKILL.md
grep -rn 'CLAUDE_CODE_EFFORT_LEVEL' skills
skills/orchestration/plan-orchestration/SKILL.md:403:- **The effort variable.** Under Claude Code, before the first effort agent starts, the session checks that `CLAUDE_CODE_EFFORT_LEVEL` is unset: `printenv CLAUDE_CODE_EFFORT_LEVEL` exits 1.
grep -rn 'Launching a builder\|general-purpose agent\|through the Agent tool' skills docs README.md | grep -v '^docs/adr/'
(no output)
Codex agent files: a python3 heredoc that loads each agents/codex/*.toml with tomllib and compares it with agents/ordo-<level>.md (sorted keys are exactly the four, name equals the file stem, model_reasoning_effort equals the level, description equals the .md's description, developer_instructions equals the .md's body)
agents/codex/ordo-high.toml (True, True, True, True, True)
agents/codex/ordo-low.toml (True, True, True, True, True)
agents/codex/ordo-max.toml (True, True, True, True, True)
agents/codex/ordo-medium.toml (True, True, True, True, True)
agents/codex/ordo-xhigh.toml (True, True, True, True, True)
5 files
exit 0
plan_cost.py on the builder's scratch inputs (scratchpad/first-run/cost): python3 plan_cost.py ledger emptyroot <case>/sessions
short:  0a0a0a0a-...  builder of step 1  gpt-6.2-sol  0  170000  0  0  130000  15000  0.50
long:   ...  0  200000  0  0  100000  20000  1.12
write:  ...  1  50000  30000  0  20000  1000  >=0.19   (role row and Total also >=0.19, No body 1)
repeat: ...  0  170000  0  0  130000  15000  0.50
codex:  builder 1 0 600000 0 0 400000 100000 3.98
arch:   builder 1 0 600000 0 0 400000 100000 3.98
two:    builder 1 0 600000 0 0 400000 100000 3.78
dup:    error: agent 0a0a0a0a-1111-7222-8333-444455556666 has 2 transcripts: <scratch>/dup/archived_sessions/rollout-...jsonl, <scratch>/dup/sessions/2026/12/20/rollout-...jsonl
none:   error: no transcript of agent 0a0a0a0a-1111-7222-8333-444455556666 under emptyroot and no rollout of it under <scratch>/none/sessions or <scratch>/none/archived_sessions
unknown: error: model gpt-0-unknown of agent 0a0a0a0a-1111-7222-8333-444455556666 is not in <worktree>/skills/orchestration/plan-orchestration/templates/prices.txt
bad id: error: no transcript of agent a_b under emptyroot, and its id holds a character other than letters, digits and -, so it names no Codex rollout
four arguments: error: expected <ledger folder> and, optionally, <transcript root> and <codex sessions root> / usage: python3 plan_cost.py <ledger folder> [<transcript root> [<codex sessions root>]] / exit 2
claude (cl/ledger cl/root): the same lines the report quotes, reviewer row ">=0.03", exit 0
transcript_window.py on the builder's scratch inputs (scratchpad/first-run/retro)
codex --session 0c0c0c0c-...: the six lines the report quotes, exit 0
claude window 2026-12-20T00:00:00Z 2026-12-21T00:00:00Z: three lines, exit 0; the base script (git show 17c8162:...transcript_window.py) prints the same three lines, exit 0
mixed window: the nine lines the report quotes, exit 0
--session 'a*', '../x', 'a_b': error: invalid session id: '<id>', exit 2 each; 0f0f0f0f-...: error: no session file: codex/0f0f...jsonl, and no Codex rollout of 0f0f... under codex, exit 2
base script, codex --session 0c0c0c0c-...: error: no session file: codex/0c0c0c0c-1111-7222-8333-444455556666.jsonl, exit 2
```

## Verdicts

Items of the brief's "What to build", in its numbering:

- 1 (the launch procedure): violated, Spec 1, Spec 2 and Spec 3. The section "Launching an agent" exists with both parts and both runners' forms; under Codex its listing and its stop do not work with the agent id the skills record, its usage double-counts a resumed agent, and `paper` and `researcher` still state a resume through "the runner's message tool".
- 2 (the configuration of each runner): holds. `check_config.py` accepts and refuses the two forms as listed, the head comment lists the errors, the templates show the block form commented, and `plan` Steps 4 and `ordo-init` are changed. Standards 1 covers a sentence outside the item's paths that the change makes false.
- 3 (the plan terms): holds. Each entry reads as the brief gives it, and `--only glossary` exits 0.
- 4 (the Codex install): holds. There are five TOML files (the run above), `pin.sh` behaves as the brief asks, and the README and `working-on-ordo.md` are changed. Behaviour 2 covers what the report leaves unstated.
- 5 (usage under Codex, under cases ruling part 1): holds. `plan_cost.py` and `prices.txt` follow the ruling, and the runs reproduce. ADR 0008 and ADR 0009 are refined, and `land` Steps 9 and "Usage" are changed.
- 6 (`session-retro` reads Codex rollouts): holds. The reader, `SKILL.md`, `sessions.md`, the `plan-retro` row, the new test and its listing in `building.md`, `change-standard.md` and `scripts.md` are all done.
- 7 (`AGENTS.md`): violated, Behaviour 1. `sync_rules.py --write` refuses every block write in a repository whose `AGENTS.md` is a real file. That breaks the `ordo-init` path in which the user keeps their own `AGENTS.md`.
- 8 (the ADR refinements): holds. ADRs 0009, 0027 and 0052 are refined to their current state with no dated note, and so is 0008 (added by the ruling).
- Versions: holds. The minor part rose once in each of the 20 changed skills (the version compare above). Behaviour 1 says that `ordo-init`'s change breaks a run that worked before, which the minor raise does not show.

Cases of the brief's "Cases", as the cases ruling changed them:

- Configuration, every case (flat claude, flat codex, flat two runners, repair_reviewer two runners, both blocks, codex block alone, missing reviewer_effort, flat worker beside codex, top-level worker_effort beside codex, wroker, ultra on codex and on claude, xhigh, prefix inside a block, string and empty codex, gemini, projects mixed and both): met. Each is a case in `check_config.test.sh`, which passes. The first run on the unchanged tree is quoted (`FAIL: value-1: ...`), with a per-case unchanged result.
- Install, every case (link into `~/.agents/skills`, no `~/.agents/agents`, a link to `~/.claude/skills`, a foreign folder and a foreign link left alone, a real skill folder refused, Codex agents into `~/.codex/agents` and `$CODEX_HOME/agents`, relative `CODEX_HOME` refused, a real `.toml` refused, a missing Codex link in check mode, `ORDO_SKILL_DIRS` set, a tag with no `agents/codex/`): met. These are cases in `pin.test.sh` (read), which passes. The unchanged-tree failure is quoted.
- Codex agent files: met (the tomllib run above, exit 0).
- Retro test 1 (`--session` on a parent, under rulings 2 and 3): met. This is the first case of `transcript_window.test.sh`. The unchanged-tree failure is quoted.
- Retro test 2 (secret redacted): met. This is the second case of `transcript_window.test.sh`.
- Retro, the Claude Code window as on the unchanged tree: met. The base script and the new script print the same three lines (above).
- Retro, the mixed window: met (the run above).
- Retro, `--session 'a*'` and `../x` refused: met (the run above).
- Rules file, every case (`CLAUDE.md` and `./CLAUDE.md` targets, missing with `--write`, real file, other link, dangling link, `--only glossary`): met. These are cases in `sync_rules.test.sh`, which passes.
- Usage, the ruling's four cases and the brief's kept cases (archived, missing, two files, unknown model, Claude Code agent unchanged): met (the runs above, equal to the report's).
- Launch, `grep -rn CLAUDE_CODE_EFFORT_LEVEL skills` only in the launch section: met.
- Launch, each skill that starts an agent names the section and states the start, record, resume and stop for neither runner on its own: partial, Spec 3 (`paper` and `researcher` still state their own resume through "the runner's message tool").
- Launch, the section read whole: partial, Spec 1 and Spec 2. Under Codex, the listing and the stop it names cannot be run with what the ledger records, and the usage it gives double-counts a resumed agent.

## 1. Spec

1. `skills/orchestration/plan-orchestration/SKILL.md:290`, `:448` and `:451`.
   - Quoted lines: "- The builder is checked first, in the runner's agent listing of "Launching an agent", by its agent id in `session_id`.", "  - Under Codex, `stop_agent` on the agent's task name." and "  - Under Codex, `list_agents`, which lists the live agents of the session's tree."
   - What is wrong: under Codex the ledger records the thread id (`session_id`, `brief_check`, `reviewer_report`), and no place records the task name. `list_agents` reports each agent by `agent_name`, "Canonical task name for the agent when available, otherwise the agent id" (`multi_agents_spec.rs`, `list_agents_output_schema`). `stop_agent` takes "Relative or canonical task name of the worker to stop".
   - The launch section never says how to get the task name from the recorded thread id. That could be done by reading the rollout's `agent_path`.
   - The same reading by agent id is in `spec` (the Stops row "A brief check still running", "and the runner still lists that agent") and in `land` Steps 1 ("the runner's agent listing of that section must show none of them left").
   - Failure scenario: a Codex orchestrator resumes after a compaction with builder `0d0d...` running. `list_agents` prints `/root/builder_31_1_1`, the id `0d0d...` is not in the listing, and with no report yet the builder is booked as a dead builder. `/land` cannot stop the builder or the reviewers either: it holds only their thread ids, and `stop_agent` takes a task name.
   - Verdict: item 1 violated; the case "the launch section, read whole" partial.

2. `skills/orchestration/plan-orchestration/SKILL.md:457`, with `:139` and `:200`.
   - Quoted lines: "  - Under Codex, from its rollout: the tokens are the last `token_count` record's `total_token_usage`, ... the time is the sum of the `duration_ms` of every `task_complete` record." and "     - Add the builder's tokens, tool uses and time for the round, read as "Launching an agent", the usage, says, to `builder_usage`".
   - What is wrong: a Codex agent resumed with `followup_task` keeps one rollout. Its `total_token_usage`, its tool-call count and the sum of its `task_complete` durations are totals over every turn since the start. Steps 6 (the send-back) and Steps 8 (each round) add that reading to `builder_usage`, which already holds the first run's usage. The section gives no per-resume reading.
   - Failure scenario: a builder uses 300,000 tokens on its first run and 100,000 in round 1. `builder_usage` gets 300,000, then the rollout total of 400,000 is added for the round. `/land` Steps 9 books 700,000 tokens and double the time and tool uses.
   - Verdict: item 1 violated.

3. `skills/academic/paper/SKILL.md:195` and `skills/academic/researcher/SKILL.md:308`.
   - Quoted lines: "   - Resume an agent by sending it a second message with the runner's message tool on its agent id." and "is sent back once to the same builder through the runner's message tool".
   - What is wrong: these skills state their own resume. The case asks that each skill state the resume "for neither runner on its own", and the launch section says that under Codex the resume is `followup_task` and that "`send_message` starts no turn". The plan term **runner** lists a "message tool", and Codex's tool with that name is `send_message`. `paper:196` ("When the runner no longer lists the agent to resume") has the listing problem of Spec 1.
   - Failure scenario: a Codex session running `/paper` resumes the draft writer with `send_message`. The message is queued, no turn starts, the agent never writes the second task, and the session waits.
   - Verdict: the case "each skill ... states ... the resume ... for neither runner on its own" partial; item 1 violated.

## 2. Proof

none.

The four new or changed tests were read. Each asserts the behaviour on made-up inputs, with no assertion over source text, and each has its unchanged-tree failure quoted. Every quoted run reproduced: the `plan_cost.py` and `transcript_window.py` outputs above equal the report's lines.

## 3. Standards

1. `README.md`, "## Configuration" paragraph (line 105).
   - Quoted line: "Eight keys are required: `roadmap`, `verification`, `rules`, `ledger_root`, `archive_root`, `worker`, `reviewer` and `libraries`."
   - What is wrong: the diff makes this sentence false. Under the block form `worker` and `reviewer` are not required at the top level. The new `check_config.py` head comment says "worker and reviewer are then not required at the top level", and the README sentence was not changed (rules file rule 14: grep each changed name).
   - Failure scenario: a reader setting up a Codex-only repository from the README keeps a top-level `worker` and `reviewer` beside a `codex:` block. `check_config.py` refuses the file with "the flat form and the block form at once".
   - Verdict: none (outside an item's text; the brief's paths include `README.md`).

## 4. Behaviour

1. `skills/ordo/ordo-init/templates/sync_rules.py:216`.
   - Quoted line: "        if write and finding is not None and finding != "AGENTS.md is missing beside CLAUDE.md":"
   - What is wrong: with no `--only`, a real `AGENTS.md` (or a link to another file, or a dangling link) makes `--write` exit 2 before either block is written. `ordo-init` "Steps / A configured repository" 9 has the user keep their own `AGENTS.md` and then runs `--write` for the approved hunks, and exit 2 with this line is not among the errors its item 10 handles.
   - A missing `AGENTS.md` is linked by every `--write`, even after the user declined the link, which item 9 says is "not offered again".
   - The report's before and after for `sync_rules.py` states neither. The minor version raise of `ordo-init` hides that a run which worked before now fails.
   - Reproduced on a scratch repository with a drifted shared-rules block and `AGENTS.md` a real file. `sync_rules.py . --write` printed `error: AGENTS.md is a file, not a link to CLAUDE.md; --write replaces nothing, move it away and run again` and exited 2, and `grep -c 'old rule' CLAUDE.md` printed `1` (the block was not written). With `AGENTS.md` removed, the same `--write` printed `written: AGENTS.md now links to CLAUDE.md` and made the link.
   - Failure scenario: a repository that keeps its own `AGENTS.md` for Codex can never take the shared-rules or plan-terms sync through `/ordo-init`. A user who declines the link gets it anyway.
   - Verdict: item 7 violated.

2. `utils/pin.sh`, the folder list (the `add_skill_dir "$HOME/.agents/skills"` hunk) and `link_agents` (`mkdir -p "$agent_dir"`).
   - What is wrong: two changes a user sees are not in the report's "User-visible changes".
     - A user who installed Ordo with the README's skills CLI command has real Ordo skill folders in `~/.agents/skills`. `pin.sh <tag>` now refuses them ("`<dir>/beta is a real directory; move it away and run again`"). Before, `pin.sh` left real folders there alone.
     - Every pin now creates `~/.codex/agents` (or `$CODEX_HOME/agents`), also for a user without Codex and for a tag with no `agents/codex/`. The test asserts it: "a tag with no agents/codex/ left $c1 missing or not empty".
   - Failure scenario: a Claude Code user who followed the README install runs `utils/pin.sh v<n>` and is refused, with no note in the release that pinning now needs `~/.agents/skills` cleared of the CLI's copies.
   - Verdict: none (the behaviour is the brief's; only the statement is missing).

## Declined to judge

- The `gpt-6.2-sol` row and the 272,000-token sentence of OpenAI's pricing page, and the other ten GPT rows of `prices.txt`: not judged. Checking them needs a fetch of the page, which the brief does not list for the reviewer.
- The builder's reading that one distinct `token_count` record is one request (`distinct token_count: 9088 repeats skipped: 129`, `541 of 595`): not judged. The heredocs are not quoted in full, and rerunning them reads the user's `~/.codex` rollouts. The ruling's per-request pricing rests on this reading.
- `git check-ignore -v CLAUDE.md` (report, "wrong or impossible" 6): not run, since it is a git command outside the three allowed. It would settle whether `sync_rules.py .` exits 2 in this repository because `CLAUDE.md` is ignored.
- The report's count "nine places in six skills" for the unchanged tree: `git show 17c8162:<file> | grep -c` gives 1+2+1+2+2+2 = 10 lines in six skills. No decision rests on it.
- Under Codex, the stop on another model is read "right after the start", when the rollout may hold no `turn_context` yet. Whether Codex writes one before the first turn is not settled by a read.
- `compliance_agent.md:122` keeps "on Claude Code on `sonnet` or higher" next to the default agent with no model. The brief dictated this wording, so it is not judged here.

Reviewer usage: ac34158dbfd57f9c9, claude-opus-5-5, 325437 tokens, 65 tool uses, 8m 33s.
