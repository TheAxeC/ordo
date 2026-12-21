#!/bin/sh
# Exercise transcript_window.py on scratch Codex sessions folders built from made-up records.
# Each case is kept because its failure loses what a session did from the retro's reading, or prints a secret.
# --session on a Codex parent prints the parent rollout and the rollout of its subagent, each item under its thread id, line and timestamp: the injected developer message and the injected user message under the runner-context label, the typed user message as user, the assistant message as text, the function call as a tool call with the first line of its arguments and no output, and the subagent's prompt as user; a rollout of another session is not printed.
# A secret in a Codex item is printed as <REDACTED>.

set -u

fail() {
    printf 'FAIL: %s\n' "$1" >&2
    exit 1
}

test_root=$(mktemp -d "${TMPDIR:-/tmp}/transcript-window-test.XXXXXX") ||
    fail "could not create scratch directory"
trap 'rm -rf "$test_root"' 0 1 2 3 15
script_dir=$(CDPATH= cd "$(dirname "$0")" && pwd -P)
window=$script_dir/transcript_window.py

parent=0c0c0c0c-1111-7222-8333-444455556666
child=0d0d0d0d-1111-7222-8333-444455556666
other=0e0e0e0e-1111-7222-8333-444455556666

# A Codex sessions folder laid out as Codex lays it out: YYYY/MM/DD/rollout-<time>-<thread id>.jsonl.
sessions=$test_root/sessions
day=$sessions/2026/12/20
mkdir -p "$day"
cat >"$day/rollout-2026-12-20T10-00-00-$parent.jsonl" <<EOF
{"timestamp":"2026-12-20T10:00:00.000Z","type":"session_meta","payload":{"id":"$parent","source":"cli"}}
{"timestamp":"2026-12-20T10:00:01.000Z","type":"response_item","payload":{"type":"message","role":"developer","content":[{"type":"input_text","text":"<permissions instructions>Made-up sandbox text."}]}}
{"timestamp":"2026-12-20T10:00:02.000Z","type":"response_item","payload":{"type":"message","role":"user","content":[{"type":"input_text","text":"<environment_context>\n  <cwd>/work</cwd>\n</environment_context>"}]}}
{"timestamp":"2026-12-20T10:00:03.000Z","type":"response_item","payload":{"type":"message","role":"user","content":[{"type":"input_text","text":"Fix the test."}]}}
{"timestamp":"2026-12-20T10:00:04.000Z","type":"turn_context","payload":{"model":"gpt-6.2-sol"}}
{"timestamp":"2026-12-20T10:00:05.000Z","type":"response_item","payload":{"type":"reasoning","summary":[]}}
{"timestamp":"2026-12-20T10:00:06.000Z","type":"response_item","payload":{"type":"message","role":"assistant","content":[{"type":"output_text","text":"Running it."}]}}
{"timestamp":"2026-12-20T10:00:07.000Z","type":"response_item","payload":{"type":"function_call","name":"exec_command","arguments":"{\"cmd\":\"sh t.sh\\\\necho done\"}","call_id":"call_1"}}
{"timestamp":"2026-12-20T10:00:08.000Z","type":"response_item","payload":{"type":"function_call_output","call_id":"call_1","output":"ok"}}
{"timestamp":"2026-12-20T10:00:09.000Z","type":"event_msg","payload":{"type":"task_complete","duration_ms":9000}}
EOF
cat >"$day/rollout-2026-12-20T10-00-10-$child.jsonl" <<EOF
{"timestamp":"2026-12-20T10:00:10.000Z","type":"session_meta","payload":{"id":"$child","parent_thread_id":"$parent","agent_path":"/root/builder_31_1_1","source":{"subagent":{"thread_spawn":{"parent_thread_id":"$parent","agent_path":"/root/builder_31_1_1","depth":1}}}}}
{"timestamp":"2026-12-20T10:00:11.000Z","type":"response_item","payload":{"type":"agent_message","author":"/root","recipient":"/root/builder_31_1_1","content":[{"type":"input_text","text":"Build step 1."}]}}
{"timestamp":"2026-12-20T10:00:12.000Z","type":"response_item","payload":{"type":"message","role":"assistant","content":[{"type":"output_text","text":"Step 1 built."}]}}
EOF
cat >"$day/rollout-2026-12-20T11-00-00-$other.jsonl" <<EOF
{"timestamp":"2026-12-20T11:00:00.000Z","type":"session_meta","payload":{"id":"$other","source":"cli"}}
{"timestamp":"2026-12-20T11:00:01.000Z","type":"response_item","payload":{"type":"message","role":"user","content":[{"type":"input_text","text":"Another session."}]}}
EOF

out=$(python3 -B "$window" "$sessions" --session "$parent" 2>"$test_root/err") ||
    fail "--session on a Codex parent exited $?: $(cat "$test_root/err")"
want="$parent 2 2026-12-20T10:00:01.000Z runner context: <permissions instructions>Made-up sandbox text.
$parent 3 2026-12-20T10:00:02.000Z runner context: <environment_context>
    <cwd>/work</cwd>
  </environment_context>
$parent 4 2026-12-20T10:00:03.000Z user: Fix the test.
$parent 7 2026-12-20T10:00:06.000Z text: Running it.
$parent 8 2026-12-20T10:00:07.000Z tool exec_command: sh t.sh
$child 2 2026-12-20T10:00:11.000Z user: Build step 1.
$child 3 2026-12-20T10:00:12.000Z text: Step 1 built."
[ "$out" = "$want" ] || fail "--session on a Codex parent printed [$out], expected [$want]"

# A secret in a Codex item is printed as <REDACTED>.
secret=$test_root/secret/2026/12/20
mkdir -p "$secret"
cat >"$secret/rollout-2026-12-20T12-00-00-$other.jsonl" <<EOF
{"timestamp":"2026-12-20T12:00:00.000Z","type":"session_meta","payload":{"id":"$other","source":"cli"}}
{"timestamp":"2026-12-20T12:00:01.000Z","type":"response_item","payload":{"type":"message","role":"user","content":[{"type":"input_text","text":"Use api_key=abc123madeup for the call."}]}}
EOF
out=$(python3 -B "$window" "$test_root/secret" --session "$other" 2>"$test_root/err") ||
    fail "--session on a rollout with a secret exited $?: $(cat "$test_root/err")"
want="$other 2 2026-12-20T12:00:01.000Z user: Use api_key=<REDACTED> for the call."
[ "$out" = "$want" ] || fail "a secret in a Codex item printed [$out], expected [$want]"

printf 'PASS: transcript_window.py scratch tests\n'
