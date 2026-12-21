# Step 1 brief check (on main at 6f40133)

The brief has six defects that would let step 1 pass its checks while Ordo still does not run under Codex:

- **Codex effort `ultra`.** The brief accepts `ultra` for a Codex block but ships no `ordo-ultra` agent.
- **A Codex run started from Claude Code.** It may inherit `CLAUDECODE=1` and refuse on the runner check. Step 2's gate runs exactly this.
- **The `task_name` form `<role>-<step>`.** It can name two agents the same, so the wrong rollout is read.
- **Resumed agents.** For an agent resumed in a repair round, the booking and `plan_cost.py` read the wrong time and the wrong model.
- **The Codex reader of `session-retro`.** It does not find the real `~/.codex/sessions` tree, it prints injected context as the user's messages, and it reads no subagents.
- **The non-plan skills under Codex.** `writing`, `code-comments`, `referee` and the other skills that start agents have no Codex form of "fresh agent on the runner's general-purpose agent". In Codex `spawn_agent` (tool version 2) copies the whole parent history into a new agent unless told not to.

Each is detailed below.

This report was written by the brief-check agent of the `spec` skill. It covers `.scratch/31-ordo-under-codex-as-well-as-claude-code/agents/briefs/1.md`, uncommitted, against main at 6f40133 (`git rev-parse --short HEAD` printed `6f40133`). It cites a page by its section, and a grep hit by its `file:line`.

## 1. Names

- **"Launching a builder".** Command: `grep -rn 'Launching a builder' skills docs utils README.md agents`.
  - Every hit is inside the paths: `plan-terms.md:26,39,41,111`, `grill/SKILL.md:242`, `refute/SKILL.md:60`, `spec/SKILL.md:403,503`, `plan-orchestration/SKILL.md:66,95,98,237,238,311,380,482`, `docs/glossary.md:31,44,46,116`.
  - No hit outside the paths.
- **`CLAUDE_CODE_EFFORT_LEVEL`.** Command: `grep -rn 'CLAUDE_CODE_EFFORT_LEVEL' skills docs utils README.md agents`.
  - Outside the paths it hits `docs/adr/0030-*.md:21`, `docs/adr/0035-*.md:7,11` and `docs/roadmap.md:61`.
  - These are records and history, and the change makes none of them false.
- **"Both tiers run under Claude Code".** Its only hit is `plan-orchestration/SKILL.md:246`, which is in the paths.
- **`claude:<model>`.** Command: `grep -rn 'claude:<model>' ...`.
  - Outside the paths it hits `docs/plan.yaml:9,11,13`, which stay valid in the flat form and are not made false.
  - It also hits ADRs 0063 and 0064, which are not made false.
- **The term runner, the Agent tool, `subagent_type`, `outside_dir`, `.agents/skills`.**
  - `grep -rn 'outside_dir\|subagent_type'` has hits in the paths only.
  - `.agents/skills` hits outside the paths at `plan-terms.md:87` (**project skills**) and `ordo-init/templates/CLAUDE.md:32`. Both name a repository's `.agents/skills`, and neither is made false.
- **"Claude Code", "general-purpose agent", "completion notice", outside the brief's named changes.** Each hit below is made false or incomplete by the change:
  - `skills/ordo/session-retro/templates/sessions.md:24,33`: `- What happened: <what the Claude Code session did, in plain words>`. This is not in the paths. It becomes false when the report is about a Codex session.
  - `skills/orchestration/plan-retro/SKILL.md:27`: the Use instead row "What went well and what went wrong in the Claude Code sessions, from their transcripts", which points to `/session-retro`. This is not in the paths. It becomes incomplete once `session-retro` reads Codex.
  - `skills/orchestration/refute/templates/report.md:44,65`: "Reviewer usage: <the session fills this from the completion notice: ...>". This is not in the paths. Under Codex, `wait_agent` returns no content, and the brief reads usage from the rollout instead.
  - `skills/code/diagnose/templates/diagnosis.md:5`: "... its tokens, tool uses and time from its completion notice ...". This is not in the paths, and is false under Codex for the same reason.
  - `skills/academic/writing/SKILL.md:70`, `skills/code/code-comments/SKILL.md:74,103`, `skills/code/codebase-design/SKILL.md:352`, `skills/code/codebase-design/references/design-it-twice.md:21`, `skills/academic/referee/SKILL.md:252`, `skills/academic/submit/SKILL.md:179`, `skills/academic/paper-review-panel/SKILL.md:529` and `skills/academic/paper/SKILL.md:163`.
    - Each says "fresh agent on the runner's general-purpose agent with the runner's defaults".
    - None is in the paths (paper's `SKILL.md` is, but only line 192 is named).
    - "General-purpose" is Claude Code's built-in agent type. `grep -c 'general-purpose' docs/glossary.md` prints `0`.
    - Under Codex, `spawn_agent` version 2 gives an agent the parent's whole history by default. The copy at `spec.rs` reads: "Parent history to inherit. Defaults to `all`; use `none` to start without parent history." So "fresh" holds under Codex only with `fork_turns: "none"`, which the brief puts in the launch section for the plan skills alone.
  - Terms in `plan-terms.md`, a file that is in the paths but whose entries the brief does not name:
    - `plan-terms.md:29` **cost script**: "from the response bodies the runner keeps and, where it kept none, from the agents' transcripts as a lower bound". This is false for a Codex agent, which the brief prices from its rollout, exactly.
    - `plan-terms.md:26` **completion notice**: "what the runner reports when an agent ends, its final message and its tokens, tool uses and time". This is false under Codex.
    - `plan-terms.md:92` **reader, of the transcripts**: "for a window or for one Claude Code session". This is incomplete.
    - `plan-terms.md:135` **window, of the transcripts**: "A run for one Claude Code session has none". This is incomplete.
    - `plan-terms.md:20` **change point** and `:55` **keep point**: "a behaviour of a Claude Code session". These are incomplete.
  - `docs/dev/scripts.md:33` (plan_cost: "from the response bodies and the agents' transcripts") and `:36` (transcript_window: "Claude Code transcripts"). The file is in the paths, but the brief asks only for the test's row. Both lines become false.

**Findings:**

- `session-retro/templates/sessions.md:24,33` is outside the paths and made false.
- `plan-retro/SKILL.md:27` is outside the paths and made incomplete.
- `refute/templates/report.md:44,65` and `diagnose/templates/diagnosis.md:5` are outside the paths and made false under Codex.
- The eight places that start a "fresh agent on the runner's general-purpose agent" are outside the paths. They have no Codex meaning, and under Codex they are not fresh without `fork_turns: "none"`.
- These terms are in a path but not named under "What to build": **cost script**, **completion notice**, **reader, of the transcripts**, **window, of the transcripts**, **change point** and **keep point**, plus `docs/dev/scripts.md:33,36`.
- The brief's catch-all path ("any other file a grep of a name this step changes finds") covers these only if the builder thinks to grep "Claude Code", "completion notice" and "general-purpose". The brief names none of those greps.

## 2. The step line

- "the procedure ... stands once, in `plan-orchestration`'s section on launching an agent, for each runner, and `spec`, `refute`, `grill`, `diagnose` and `ordo-help` name that section": served by "What to build" 1, bullets 1, 4, 5 and 6.
- "each skill that starts an agent tells its runner by `CODEX_THREAD_ID` and `CLAUDECODE` (a refusal when both or neither are set) and reads its runner's keys": served by 1, bullets 2 and 3.
  - The runner check is placed in "each skill's Stops table that starts agents".
  - Which skills that covers is not said. It could mean the plan skills alone, or also `paper`, `writing`, `code-comments`, `referee`, `submit`, `paper-review-panel`, `codebase-design`, `grant` and `researcher`, which also start agents.
- "`check_config.py` accepts the flat form ... and the `claude:` and `codex:` runner blocks and refuses ... an unknown runner key and an effort the runner does not take, and the `plan` skill's templates show both forms": served by 2, bullets 1 and 2.
  - The brief reads "unknown runner key" as a key inside a block.
  - A top-level unknown runner such as `gemini:` is left to the existing unknown-key refusal, which no case shows.
- "five `agents/codex/ordo-<level>.toml`, and `utils/pin.sh` links ...": served by 3, bullets 1 and 2.
- "the landing booking and `plan_cost.py` read a Codex agent's usage from its rollout, and `prices.txt` gains the GPT models": served by 1, bullet 5 (the usage sub-bullet), and by 4.
- "`transcript_window.py` reads Codex rollouts": served by 5.
- "`/ordo-init` writes `AGENTS.md` ... and `sync_rules.py` reports one that is not": served by 6.
- "the README, `docs/dev/working-on-ordo.md`, `docs/dev/building.md` and the plan terms 'runner', 'runner block', 'worker', 'configuration block' and 'effort agent' cover both runners": served by 3, bullet 3, and 5, bullet 3 (building.md). The terms are served by 2, bullet 3, but only in part:
  - That bullet asks **worker**, **configuration block**, **effort agent**, **reviewer** and **session, the** to change "where they now name Claude Code or `claude:<model>` alone".
  - **configuration block** (`plan-terms.md:27`), **effort agent** (`:41`) and **reviewer** (`:103`) name neither. The condition is therefore empty for them, and the bullet can be met by leaving them unchanged.
  - Ruling D20 asks that **configuration block** name the runner block.
  - **effort agent** should name the `.toml` form (ADR 0063, bullet 3) and the Codex warning case.
- "checked by ... `grep -rn CLAUDE_CODE_EFFORT_LEVEL skills` printing the launch section's lines only": no matching requirement.
  - The brief's case reads: "each hit is in the launch section, or in a Stops row or a printed line that names the launch section".
  - That accepts hits in Stops rows and in `ordo-help`'s printed lines, which the step line does not allow.

**Findings:**

- The terms part is served only conditionally. Under the brief's wording, **configuration block** and **effort agent** can stay unchanged, against the step line and ruling D20.
- The step line's grep check, "the launch section's lines only", is loosened in the brief's case.
- "Each skill that starts an agent" is not defined in the brief.

## 3. Premises

- **The `CLAUDE_CODE_EFFORT_LEVEL` grep.** It printed the same eleven hits the brief lists (diagnose:390, ordo-help:181,183, grill:228, refute:53,203, spec:93,493, plan-orchestration:63,484). Matches.
- **The launch section and the runner line.** `grep -n '^## ' plan-orchestration/SKILL.md` printed `380:## Launching a builder`. `sed -n 246p` printed `- **Runner.** Both tiers run under Claude Code.`. Matches.
- **`check_config.py`.**
  - `sed -n '45p;236p'` printed `MODEL = re.compile(r"^claude:\S+$")` and the `is not claude:<model>` error.
  - `check_config.test.sh:181` printed `worker|codex:gpt-5.6-sol|worker is not claude:<model>: 'codex:gpt-5.6-sol'`.
  - `grep -n 'claude:' skills/orchestration/plan/templates/*` showed only `claude:` values in `plan.yaml`, `plan.projects.yaml` and `orchestrator-state.md`.
  - Matches.
- **`pin.sh`.**
  - `wc -l utils/pin.sh` printed `537`. Head comment lines 38 to 43 hold the `~/.agents/skills` rules.
  - `grep -n 'outside_dir' utils/pin.sh` printed `131:outside_dir() {`; its comment starts at line 127. The brief's "from line 127" counts the comment, so it matches.
  - `pin.test.sh` lines 258 and 293 are the removal case and the `ORDO_SKILL_DIRS` case. Matches.
  - `ls agents` printed the five `ordo-*.md`, and `cat agents/ordo-high.md` showed `name`, `description`, `effort` and one body paragraph. Matches.
- **Usage files.**
  - `wc -l plan_cost.py` printed `609`, and the docstring runs from line 2 to its close at line 73.
  - Every row of `prices.txt` is a `claude-` model: `grep -v '^#' prices.txt | grep -v '^claude-' | grep -c .` printed `0`.
  - land Steps 9 books usage "from their completion notices".
  - Matches.
- **Retro files.** `wc -l transcript_window.py` printed `454`, and its docstring opens "Print what was said and done in Claude Code transcripts". `ls skills/ordo/session-retro/templates/` printed `sessions.md` and `transcript_window.py`. Matches.
- **Rules file for Codex.**
  - `grep -n AGENTS skills/ordo/ordo-init/templates/sync_rules.py` printed nothing, exit 1.
  - `ls -l AGENTS.md` printed `AGENTS.md -> CLAUDE.md`.
  - `skills/ordo/ordo-init/SKILL.md` names `AGENTS.md` only as something it reads (lines 47 and 242), never as something it writes. Matches.
- **Academic "Agent tool" hits.** `grep -rn 'Agent tool' skills/academic skills/code` printed paper:192, grant:76, researcher:303,312,794,797, integrity_check.md:7,14 and compliance_agent.md:122. Matches.
- **Plan terms "name Claude Code or `claude:<model>` only".** `grep -n 'Claude Code\|transcript\|Agent tool\|claude:' plan-terms.md` hits lines 111, 115 and 137 among the five. It does not hit 27 (**configuration block**), 41 (**effort agent**) or 103 (**reviewer**). Differs for those three.
- **README and `working-on-ordo.md`.**
  - `grep -n '^## ' README.md` printed `123:## Requirements` and `130:## Install`. Requirements ends with `- Claude Code.`, and the npx command and the copy text are as the brief says.
  - `working-on-ordo.md` line 12 is the folders paragraph and line 18 the removal sentence.
  - Matches.
- **Codex install facts.**
  - `codex --version` printed `codex-cli 0.155.1`.
  - `python3 --version` printed `Python 3.13.4`.
  - `ls ~/.codex/agents` printed `No such file or directory`.
  - `printenv CLAUDECODE` printed `1`.
  - Matches.
- **The copy of the Codex tool code** (`spec.rs`).
  - Line 46 is `expose_agent_type: true`, and lines 150 and 151 remove `model` and `reasoning_effort`. Matches.
  - The `wait_agent` description holds "Does not return the content". Matches.
  - On the `spawn_agent` output: `spawn_agent_output_schema_v2` returns `task_name` and `nickname` unless agent metadata is hidden. The calls on this machine show `task_name` only (20 outputs) and one plain-string output. The brief's "returns only `{"task_name": ...}`" matches what was observed, not the schema.
  - A count of `spawn_agent` argument sets across `~/.codex/sessions` printed `('fork_turns', 'message', 'model', 'reasoning_effort', 'task_name'): 10, ('message', 'task_name'): 11`. This matches "10 times".
  - No call on this machine passed `agent_type`.
- **The named rollout**, field names only.
  - The first record is `session_meta`. Its `payload.source.subagent.thread_spawn` keys are `agent_nickname, agent_path, agent_path, agent_role, depth, parent_thread_id`; `agent_path` starts with `/root/`; the file name ends with `payload.id`.
  - `turn_context` has `model`. `token_count` `total_token_usage` keys are `cache_write_input_tokens, cached_input_tokens, input_tokens, output_tokens, reasoning_output_tokens, total_tokens`, and `total==in+out: True`.
  - `task_complete` keys include `duration_ms` and `last_agent_message`. Tool calls are `function_call` and `custom_tool_call`.
  - Matches.
  - Not in the brief: `payload.id` differs from `payload.session_id` (printed `id==session_id: False`). The record also holds a top-level `parent_thread_id` and `agent_path`, and the file has `token_usage_record` records (24 of them).
- **Decision 2, "Five real cases from this machine's `~/.codex/sessions`".** A scan of every rollout printed `rollouts: 159 subagent rollouts: 20`. All 20 have `parent_thread_id` equal to an existing thread id, and all 20 have `agent_path /root/<name>`. Differs in the count (20, not 5); the link itself holds.

**Findings:**

- The plan terms at `plan-terms.md:27,41,103` do not name Claude Code or `claude:<model>`, though the brief says all five do.
- Decision 2's count of five subagent rollouts differs: there are 20.

## 4. Cases and checks

- **The configuration cases (12):**
  - They match the rules file, "Scripts compute facts; judgment is read": a wrong configuration accepted costs something.
  - Each silent (accepted) case has a refusing case beside it, as rule 13 asks.
- **The install cases (7):** they match the rules (a broken installation costs something). Each silent case has a near-miss beside it (`find-skills` left alone against an Ordo skill's real folder refused).
- **The Codex agent files, loaded with `tomllib`:** a quoted run with no test is allowed by "Scripts compute facts; judgment is read". It checks only the key set.
- **The retro cases:**
  - Case 2 (a Codex rollout) is required by ruling D18.
  - Case 4 (redaction) protects against a leaked secret, so it is a behaviour whose failure costs something.
  - Case 1 (Claude Code items "print as now") and case 3 (`--session`) are tests of a reader whose failure costs none of the kinds that section names ("lost work, a broken installation, a wrong configuration accepted").
  - Under "Scripts compute facts; judgment is read" ("A test exists only for a script, and only for behaviour whose failure costs something"), these two are kept as tests without a stated cost.
- **The rules-file cases (4):** they match the rules. The silent case has a control (a link to another file is reported).
- **The usage cases (3), quoted runs:** they match the rules.
- **The launch procedure cases (3), read:** they match the rules. The first loosens the step line's check (see check 2).
- No case asks the builder to check, quote or explain a place the step does not change.

**Findings:**

- Retro cases 1 and 3 are tests with no stated cost of failure, against the rules file, "Scripts compute facts; judgment is read", the bullet on tests. Ruling D18 requires only the Codex rollout case.
- The first launch case is looser than the step line.

## 5. The question

The question asked of each item is: could it pass without step 1's part of the goal being reached? That part is that every skill and agent runs under Codex as under Claude Code, each session starting its agents on its own runner with its own tool, its usage read from rollouts, and `session-retro` reading Codex rollouts.

- **The step line's check (the plan's step 1 question).**
  - No for the tests.
  - Yes for the grep as the brief rewrites it. It passes with Stops rows that keep naming the variable, and it says nothing about whether a Codex form exists.
- **"What to build" 1 (launch): yes.**
  - The read cases can pass while `task_name` `<role>-<step>` collides. Examples: a replaced dead builder started again as `builder-1`, or two open plans each with a step 1 in one orchestrator session. The rollout lookup by `parent_thread_id` plus `agent_path` then finds two files, and the agent id and served model can be the wrong agent's.
  - It can also pass while the non-plan skills start "general-purpose" agents under Codex that inherit the full parent history (`fork_turns` defaults to `all`), so they are not fresh.
- **"What to build" 2 (configuration): yes.**
  - A `codex:` block with `worker_effort: ultra` is accepted by the case "a `codex:` block with `worker_effort: ultra`: accepted".
  - But "What to build" 3 ships no `agents/codex/ordo-ultra.toml`. Every such agent then starts with the missing-agent warning and is not held to the configured effort and model.
- **"What to build" 3 (install): no** for the links. The README part is read by the user. The dictated `cp` fails when `~/.codex/agents` is missing (see check 8).
- **"What to build" 4 (usage): yes.**
  - The quoted run uses one made-up rollout with one `token_count` and one `turn_context`.
  - On this machine, 55 rollouts have more than one `task_complete` and 59 have more than one `turn_context`. A count over `~/.codex/sessions` printed `rollouts with >1 task_complete: 55 | with none: 8 | with >1 turn_context: 59`. These are resumed agents, which a repair round produces.
  - "`task_complete`'s `duration_ms`" and "the rollout's `turn_context.payload.model`" are then ambiguous, and the run passes while the booking times a resumed builder by one turn.
- **"What to build" 5 (retro): yes.**
  - The test folder is made up. Under the rule "a folder whose `.jsonl` files start with a `session_meta` record", the real sessions root `~/.codex/sessions` holds no `.jsonl` at its top level, only `YYYY/MM/DD` folders, so it would not be detected.
  - `--session <thread id>` prints "the rollout of that thread" only. The Claude Code side prints the session with its subagents, and the gate runs `/session-retro` on a Codex session whose agents are subagent rollouts.
  - Codex rollouts also hold `developer` and `user` messages that the runner injects; a role count printed `{'developer': 681, 'user': 780, 'assistant': 1677}`. The brief's labelling would print those injected messages as the user's words.
- **"What to build" 6 (`AGENTS.md`): no.**
- **The Codex agent files' load case: yes, in part.** It asserts the key set only. A file whose `model_reasoning_effort` differs from its name, or whose `description` is not the `.md`'s, passes.
- **Each test case:** no, except as noted under 1 and 4 above.

**Findings:**

- The `task_name` collision is the yes for item 1.
- The non-plan skills not being fresh under Codex is also a yes for item 1.
- `ultra` with no agent file is the yes for item 2.
- The multi-turn rollout is the yes for item 4.
- The nested sessions root, the missing subagents and the injected messages are the yes for item 5.
- The step line's grep check is loosened.

## 6. Implied inputs

This is a code step. Each item below is an input the brief implies but never states. Each is missing from "Cases", has happened on this machine or would cost something if handled wrong, and comes with the result it should have.

**Configuration (`check_config.py`):**

- `worker_effort: ultra` in a `codex:` block, with no `ordo-ultra` agent. Expected: either a sixth file `agents/codex/ordo-ultra.toml` (and a pin case for it), or `ultra` refused. This must be decided before building.
- A top-level `worker_effort` or `reviewer_effort` beside a runner block. The brief's both-forms refusal names only `worker`, `reviewer` and `repair_reviewer`. Expected: refused, naming both forms.
- `codex:` written with no value (YAML null), the likely form of a block whose lines were commented out. Expected: refused as not a mapping, or as missing `worker` and `reviewer`.
- A single project of the `projects:` form holding both forms. Expected: refused, naming the project.
- A flat file whose `repair_reviewer` names the other runner. Expected: refused, naming both runners. The case covers `reviewer` only.

**The runner check:**

- A Codex session started by `codex exec` from a Claude Code session. Step 2 of this plan does exactly this.
  - If Codex's shell inherits `CLAUDECODE=1`, both variables are set and every skill refuses.
  - I could not settle whether `CLAUDECODE` is inherited: the probe rollout's output was filtered.
  - Expected: the brief states the observed environment of such a run and the result the check gives for it.
- `CLAUDECODE` set to a value other than `1`, or `CODEX_THREAD_ID` set but empty. Expected: stated (set-and-empty counts as unset, or as set).

**Codex launch:**

- The same `task_name` twice under one parent thread: a replaced dead builder, a second plan's step 1, or `lookup-<n>` across two `grill` rounds. Expected: a unique name (for example the plan slug and a counter), and a refusal naming both files when the lookup finds two rollouts.
- `codex exec resume` of the orchestrator session. Expected: stated whether `CODEX_THREAD_ID` stays the same, since the rollout lookup keys on it. Not verified.

**Rollouts (booking and `plan_cost.py`):**

- A rollout with several `task_complete` and `turn_context` records (55 and 59 rollouts here). Expected: time is the sum of `duration_ms`; the served model is each `turn_context`'s, with the stop when any differs from the configured model; tokens come from the last `token_count`.
- A rollout with no `task_complete` (8 here), for example a stopped agent. Expected: time stated as absent, or taken from timestamps.
- A rollout moved to `~/.codex/archived_sessions` (that folder exists here; `ls ~/.codex/archived_sessions | wc -l` printed `5`). Expected: `plan_cost.py` either searches it or errors naming the agent and the folder.
- Two files matching `rollout-*-<agent id>.jsonl`. Expected: an error naming the agent. None exist here (`thread ids in more than one rollout: 0`), but a wrong choice misprices.
- An agent id or `--session` value from the ledger or the command line that reaches a glob or a path, such as an id holding `*`, `/` or `..`. This falls under rule 15 of the rules file, "Each place where a supplied value reaches a command, a path or generated text is a case". Expected: refused, or matched literally.
- The order and form of the new sessions-root argument of `plan_cost.py` beside `[<transcript root>]`. Expected: stated in the usage line.
- A Codex model in `turn_context` that `prices.txt` lacks. Expected: the error naming the model (ADR 0008), as a Codex case.

**`transcript_window.py`:**

- The real root `~/.codex/sessions`, with only `YYYY/MM/DD` folders under it. Expected: detected as Codex and read recursively.
- The subagent rollouts of a session (`parent_thread_id` equal to the session's id). Expected: printed with `--session`, as Claude Code's subagents are.
- Injected `developer` and `user` messages (AGENTS.md, environment context). Expected: not labelled as the user's message.
- A folder mixing Claude Code transcripts and Codex rollouts. Expected: stated (refused, or each file read by its own first record).

**`pin.sh`:**

- With `~/.agents/skills` a default skill folder, pin.sh's existing rule would link the Claude agents into `~/.agents/agents`. That rule is "The agent folders are the agents folder beside a skill folder" (`utils/pin.sh` head comment). Expected: no `~/.agents/agents`, stated and cased.
- `~/.agents/skills` missing. Expected: created, since the gate requires links there.
- `~/.agents/skills` a symlink to `~/.claude/skills`. Expected: one folder by its resolved path, linked once.
- `~/.codex/agents` a symlink. `CODEX_HOME` equal to `~/.codex`, with a trailing slash, or relative. Expected: one folder; a relative path refused or resolved.
- A real file `~/.codex/agents/ordo-high.toml`, which the README's own `cp` instruction produces. Expected: refused before anything changes, as in a Claude Code agent folder. Only the missing-link case is cased.

**`sync_rules.py`:**

- `AGENTS.md -> ./CLAUDE.md`, or a link with an absolute target to the sibling `CLAUDE.md`. Expected: stated whether that is drift.
- `--write` on an `AGENTS.md` that links to another file, or is a dangling link. Expected: stated (refuse, or replace the link).
- Which `--only` selects the `AGENTS.md` check. Expected: stated. `--only glossary` must not report it, since the verify list runs `sync_rules.py . --only glossary`.

**Findings:** every item above is missing from "Cases". The ones with the highest cost are:

- `ultra`;
- `CLAUDECODE` inherited under `codex exec`;
- `task_name` collision;
- multi-turn rollouts;
- the nested sessions root and subagents;
- `~/.agents/agents`;
- the real `.toml` file in the Codex agent folder.

## 7. ADRs

Each record was read for its part in force: its Status line, its Decision, and every later record's supersession wording.

- **0063** (proposed), named. The step is under "A session started in Claude Code starts every agent of a skill on Claude Code, with its agent tool, and a session started in Codex starts every agent on Codex, with `spawn_agent`."
- **0064** (proposed), named. The step is under its four bullets.
  - Bullet 3 reads: "The block form holds a top-level block per runner, `claude:` and `codex:`, each with the five keys".
  - Brief Decision 8 and "What to build" 2 make `worker_effort`, `reviewer_effort` and `repair_reviewer` optional in a block, so a block need not hold the five keys.
  - This contradicts the sentence as written, unless "with the five keys" means "with the five keys available". The brief does not say so.
- **0006**, named. The step is under "Every agent a plan skill starts is recorded in the ledger with its agent id, its role and its served model". No contradiction.
- **0007**, named. No contradiction.
- **0008**, named. No contradiction.
- **0009**, named. The step is under "The script takes a response's counts from its response body when the body's file exists ..., and from the last entry of its transcript otherwise."
  - The brief adds a third source, the rollout, while saying 0009 "stands unchanged".
  - The rules file, rule 5, asks that "the ADR that owns the decision" be documented when the change touches it. No record states the new source.
- **0030 and 0035**, named. No contradiction.
- **0027**, touched and not named. Its in-force sentence is "Each is a fresh agent started through the Agent tool". The step rewrites `paper`'s tool name to "the runner's agent tool". The change is consistent with 0063, but the record goes unnamed.
- **0052**, touched and not named. It reads: "The copy differs from the source only in these points".
  - `skills/academic/researcher/agents/compliance_agent.md` is a copy of academic-pipeline's `shared/agents/compliance_agent.md`.
  - The brief's new sentence at `compliance_agent.md:122` ("under Codex the agent runs on the session's default model") is a deviation that 0052's list does not hold.
  - This contradicts 0052.
- **0053**, touched and not named. It reads: "Each piece of code is built by a fresh agent ... A fresh agent that changes nothing then reads the code". `researcher` lines 303 and 312 are rewritten, and under Codex "fresh" needs `fork_turns: "none"`, which the brief does not carry to these lines.
- **0014**, not changed by the step. Its sentence is "It starts its finding agent, its checking agent and its rewrite agent on the runner's default agent". It bears on the general-purpose finding of check 1.
- **0010, 0011, 0012, 0051, 0059.** These records touch the step's files without conflict: the new test goes to the verify list at landing, the Codex thread id goes in `session_id`, the step is one commit, `ordo-init` gains a new-repository write, and the rulings file is unchanged.
- **Every other record** (0001 to 0005, 0013, 0016 to 0026, 0028, 0029, 0031 to 0034, 0036 to 0050, 0054 to 0058, 0060 to 0062): no part in force governs a file, name, rule or behaviour this step changes.

**Findings:**

- The brief contradicts 0064's "each with the five keys".
- It contradicts 0052's "The copy differs from the source only in these points", through `compliance_agent.md:122`.
- 0027, 0052 and 0053 are touched and not named.
- 0009 gains a source and no record states it.

## 8. Dictated text

- "Launching an agent" (offered as "such as"): `grep -n 'Launching an agent' 1.md` finds `43:`. Holds as a noun-phrase label ("Sections, in order", row 6).
- The **runner** entry, "the program a session runs in, Claude Code or Codex, with its agent tool, message tool, stop tool and agent listing; a session starts its agents on its own runner, and a command tells the runners apart by `CLAUDECODE` and `CODEX_THREAD_ID`.": `grep -n 'the program a session runs in' 1.md` finds `65:`. Holds.
- The **runner block** entry, "the top-level `claude:` or `codex:` block of a `plan.yaml`, holding `worker`, `worker_effort`, `reviewer`, `reviewer_effort` and `repair_reviewer` for that runner; a session reads the block of its own runner.": `grep -n 'the top-level `claude:` or `codex:` block of a' 1.md` finds `66:`.
  - It holds against the prose standard.
  - "holding" all five conflicts with Decision 8 (three optional) in sense, not in wording.
- The `.toml` content, `name = "ordo-<level>"` and `model_reasoning_effort = "<level>"`: `grep -n 'name = "ordo-<level>"' 1.md` finds `71:`. Holds.
- The `spawn_agent` values (`agent_type: ordo-<level>`, `fork_turns: "none"`, `task_name` `builder-1`): `grep -n 'fork_turns: "none"' 1.md` finds `48:`.
  - Holds against the prose rules.
  - `"none"` is a value the copy at `spec.rs` allows ("Only `all` and `none` are supported").
- The README command `cp /tmp/ordo/agents/codex/*.toml ~/.codex/agents/`: `grep -n 'cp /tmp/ordo/agents/codex' 1.md` finds `73:`.
  - It holds against the prose rules.
  - It is not a working install step: `~/.codex/agents` does not exist on a fresh install (`ls ~/.codex/agents` printed `No such file or directory`), and `cp` of several files into a missing folder fails.
  - The Claude Code block it sits beside runs `mkdir -p` and `rm -f` of the old files first.
- The `task_name` forms `builder-1`, `reviewer-1`, `brief-check-1`, `diagnosis-1`, `lookup-<n>`: `grep -n 'brief-check-1' 1.md` finds `203:`. Holds as values; see the collision under check 6.
- `LC_ALL=C grep -n '[^ -~]' 1.md` printed nothing, so the brief's dictated text is ASCII.

**Findings:**

- The dictated README `cp` line lacks `mkdir -p` (and the `rm -f` the Claude Code block has), so it fails on a fresh install.
- The **runner block** wording "holding" the five keys disagrees with brief Decision 8.

## Declined to judge

- Whether Codex takes the efforts `low`, `medium`, `high`, `xhigh`, `max` and `ultra` (and whether `minimal` or `none` exist) for the configured GPT models. The pages were not fetched, as instructed.
- The GPT model names and prices for `prices.txt`. OpenAI's pricing page was not fetched.
- Whether `spawn_agent` with `agent_type: ordo-<level>` loads a custom agent from `~/.codex/agents` on this install. No session here passed `agent_type`, and the agent-configuration page was not fetched.
- Whether `CLAUDECODE` reaches the shell of a `codex exec` started from Claude Code. Settling it needs a `codex exec` run, which this read-only check did not make.
- Whether `CODEX_THREAD_ID` keeps its value across `codex exec resume`. Not verified.
- Whether `compliance_agent.md:122` is a verbatim source line or an existing deviation. The source copy under `research-hub/.agents/skills/academic-pipeline/` was not found by `find`.
- Codex's built-in agent type names, the counterpart of "general-purpose". Not verified.
- `docs/glossary.md` (80 KB) was not read line by line. I read every entry the step changes or the change makes false, and listed every term name (`grep -o '^- \*\*[^*]*\*\*' docs/glossary.md`).
- Whether `ultra` gets an agent file, or is refused, is the user's call or the orchestrator's under self-rule.
- How the ADR conflicts are closed (0064's "five keys", 0052's list of deviations, 0009's sources) is a ruling.

Agent usage: a18b7dabc193f00f5, claude-opus-5-5, 195452 tokens, 46 tool uses, 7m 37s.

## Closed

Each finding is closed by a change to the brief at `agents/briefs/1.md`, except the effort vocabulary, closed by Open item A under self-rule (C163).

- Codex effort `ultra` (checks 5 and 6): Open item A rules that both runners accept exactly the five levels; "What to build" 2 refuses any other effort naming the five, and "Cases" holds `ultra` refused in a `codex:` and a `claude:` block and `xhigh` accepted.
- A Codex run started from Claude Code (check 6): settled by two `codex exec` runs, recorded under "What is on the tree": the shell inherits `CLAUDECODE=1`, and `env -u CLAUDECODE -u CLAUDE_CODE_ENTRYPOINT codex exec` clears it. The runner check stays as ruling D12 has it; its refusal says how to start the session without the other runner's variable, an empty variable counts as unset (Decision 7), and step 2's line starts its Codex session that way.
- `task_name` collisions (checks 5 and 6): `<role>_<entry>_<step>_<n>` with the lowest free `<n>`, in the character set the tool asks for, and a refusal when the rollout lookup finds none or two (What to build 1, Decision 3).
- `codex exec resume` and the thread id (check 6): a run showed the same id after resume, recorded under "What is on the tree".
- Resumed agents (checks 5 and 6): time summed over every `task_complete`, a rollout with none timed from its first to its last record, the served model checked on every `turn_context`, tokens from the last `token_count`, a rollout of two models priced per turn (What to build 1 and 5, Decision 4); cases for two turns added.
- The Codex reader of `session-retro` (checks 5 and 6): every file at any depth read by its own first record, subagent rollouts printed with `--session`, injected messages under a runner-context label, a mixed folder read file by file, the `--session` value refused outside letters, digits and `-` (What to build 6); cases added.
- The non-plan skills under Codex (checks 1, 2, 5 and 7): the launch section gains the part on a fresh agent on the runner's default agent, under Codex `agent_type: "default"` and `fork_turns: "none"`; the ten skills name it, their files are in the paths, and ADRs 0014, 0027, 0030, 0035, 0052 and 0053 are named.
- Files outside the paths made false (check 1): `sessions.md`, `plan-retro/SKILL.md`, `refute/templates/report.md` and `diagnose/templates/diagnosis.md` are in the paths with their changes stated; the catch-all path names the greps to run.
- Terms (checks 1, 2 and 3): "What to build" 3 states the change of each of **configuration block**, **effort agent**, **reviewer**, **completion notice**, **cost script**, **reader, of the transcripts**, **window, of the transcripts**, **change point** and **keep point**; the premise now says which entries name Claude Code and which do not; `docs/dev/scripts.md:33,36` are rewritten (What to build 6).
- The step line's grep check (checks 2 and 5): the case and "Verify before you report" 6 now require the launch section's lines only, the Stops rows holding neither variable's name.
- "Each skill that starts an agent" (check 2): the launch section's two parts list the skills each covers.
- An unknown top-level runner (check 2): a case `gemini:` refused as an unknown key.
- Decision 2's count (check 3): 20 of 159 rollouts, corrected.
- Retro cases 1 and 3 as tests (check 4): kept as quoted runs; the two tests are the Codex rollout case of ruling D18 and the redaction case.
- Configuration inputs (check 6): top-level efforts beside a block, `codex:` with no value, a project holding both forms and `repair_reviewer` of the other runner are refusals in "What to build" 2 with their cases.
- Rollout inputs (check 6): the `archived_sessions` folder searched, two files for one id an error, an id outside letters, digits and `-` an error, the third argument's usage line stated, a model the table lacks a case.
- `pin.sh` inputs (check 6): no `~/.agents/agents`, `~/.agents/skills` created when missing, a folder reached twice linked once, a relative `CODEX_HOME` refused, a real `.toml` file refused; each a case.
- `sync_rules.py` inputs (check 6): `--only agents`, the link targets that are no drift, `--write` replacing nothing that exists, `--only glossary` not reporting it; each a case (Decision 9).
- The agent files' load case (check 5): it now checks the name, the level and the description against the `.md`.
- ADR 0064's "each with the five keys" (check 7): the brief follows it; each block holds all five keys (Decision 8), and the **runner block** entry's wording agrees.
- ADR 0009, 0027 and 0052 (check 7): refined to their current state as rules file rule 5 asks (What to build 8); 0052 gains one bullet for the tool that starts the copied files' agents.
- The README `cp` line (check 8): preceded by `mkdir -p` and `rm -f`, as the Claude Code block does.
- Dictated lines added or rewritten after the check, each read against the rules file and the standards pages and holding: the section name "Launching an agent"; the `task_name` form `<role>_<entry>_<step>_<n>`; the refusal's example `env -u CLAUDECODE -u CLAUDE_CODE_ENTRYPOINT codex`; the README commands `mkdir -p ~/.codex/agents` and `rm -f ~/.codex/agents/ordo-*.toml`; the usage line `python3 plan_cost.py <ledger folder> [<transcript root> [<codex sessions root>]]`. Each is found by `grep -n` of its words in `agents/briefs/1.md`.
