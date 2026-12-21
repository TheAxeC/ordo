# Landing report: step 2 of plan 31

Roadmap entry 31 (Ordo under Codex as well as Claude Code). Plan step 2 of 4: the Codex agents installed as copies. Next: step 3, the gate's checks.

Open items: none.

Agents stopped before the landing: the builder aa407896028a5bc82, the reviewer aedc1edead1bff769 and the reviewer over round 1 a9a48bcb792306bdc had each ended (their completion notices arrived); the reviewer over round 1 a54a7e44155d708f5 was stopped by the user's pause. None is still running.

NOT DONE in this step: nothing. Step 3 (the gate's checks) and step 4 (the closing) remain.

What landed (one commit on main, base eec71ff, 4 files, 326 insertions and 86 deletions):
- `utils/pin.sh` writes each Codex agent `agents/codex/<name>.toml` of the tag into `~/.codex/agents` (or `$CODEX_HOME/agents`) as a regular file: the marker line `# Copied by utils/pin.sh of Ordo from agents/codex/<name>.toml of the pinned worktree; pin.sh rewrites it on every pin.`, then the pinned worktree's file, written through `.<name>.toml.pin-tmp` and `mv -f` after a link at the entry is removed. A pin rewrites an Ordo copy and a link into the pinned worktree, replaces a link into the live clone with a line, refuses a user's file or folder under an agent's name, removes an Ordo copy or pinned link of an agent the tag lacks (a tag with no `agents/codex/` included) and leaves a user's file under another name alone. Check mode compares each copy byte for byte with `cmp -s`. The summary line reads `pinned: <k> Codex agents copied into: <folder>`.
- `utils/pin.test.sh` asserts the copies: cases C1 to C17 of the brief, a link to the live clone's `agents/codex` folder replaced with nothing written into that folder, and check mode naming an Ordo copy of an agent the pinned tag lacks.
- `docs/dev/working-on-ordo.md` and the glossary entry **pin** say the skills and Claude Code agents are linked and the Codex agents copied; the page says how to pin over agents installed by hand as the README's Install section says.

What was found: the first review (`agents/reviews/2-refuter.md`) found five findings: no test of check mode's report of a dropped copy, a test assertion that could not fail, a contradicting sentence in `working-on-ordo.md`, a temporary file moved into a linked folder with a false "replaced" line, and no word on pinning over the README's hand install. Repair round 1 closed all five; the review over the round found none.

Verification on main (`land.sh`, then `checks.sh` over the plan's verify list):
- `sh utils/pin.test.sh 2>&1 | tail -1`: `PASS: pin.sh scratch tests`
- `python3 skills/ordo/ordo-init/templates/sync_rules.py . --only glossary`: `ok: the plan-terms block equals the template`
- `checks: 17 commands passed`
- Verify list unchanged. No look (`look: ""`). No A/B (`bench: []`).

Usage:
- builder aa407896028a5bc82 (claude-opus-5-5): 471512 tokens, 83 tool uses, 17.5 minutes (first run 222306, 64, 14.4 minutes; round 1 249206, 19, 3.1 minutes)
- brief check a0b665a5b6f715e80 (claude-opus-5-5): 148127 tokens, 29 tool uses, 4.5 minutes
- reviewer aedc1edead1bff769 (claude-opus-5-5): 162103 tokens, 25 tool uses, 6.2 minutes
- reviewer over round 1 a54a7e44155d708f5 (claude-sonnet-5-5): stopped by the pause before it reported
- reviewer over round 1 a9a48bcb792306bdc (claude-sonnet-5-5): 89144 tokens, 13 tool uses, 2.9 minutes

The builder's first report did not pass its bar (five findings, closed in one repair round). Fixes at landing: none.

Next: step 3. A new release candidate is tagged on main and pinned, then the Codex `/spec` check runs again: an `ordo-medium` agent started on the `codex:` block's model, found in `list_agents` by its task name, resumed with `followup_task` and stopped with `stop_agent`; then the cost script and the retro reader on that session, and Axel reads the README's Install section.
