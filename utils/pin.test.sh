#!/bin/sh
# Exercise pin.sh on a scratch repository under a scratch HOME whose path holds a space, checking the links and the copies it leaves, the pinned worktree and its exit status. A run whose skills summary line, agents line or Codex agents line names a folder outside the test's two scratch roots fails the test.
# Each case is kept because its failure loses a user's file, leaves the installed skills moving with the live clone, reports a broken installation as sound, or leaves a tag unpinnable.
# Pin: links every skill of the tag into every default folder (~/.claude/skills and ~/.claude-work/skills, with the config folder that holds no skills folder left alone), leaves the pinned worktree where it is when the live clone moves on, removes the link of a skill the tag drops, and replaces a link into the live clone for a skill the tag holds.
# Refusals before anything changes: a link into the live clone for a skill the tag lacks, a pinned worktree with local changes, a link to a folder outside Ordo, a pinned worktree path that is not a git worktree, and a skill folder that is not an absolute path.
# The check after linking fails when a link could not be made, and a pinned worktree deleted by hand is created again while another missing worktree keeps its registration.
# A tag whose skills stand at the top level (v1.0.0 of Ordo) is pinned and linked.
# Check mode fails with no pinned worktree, names a link into the live clone and a missing link, and passes on a fresh pin.
# CLAUDE_CONFIG_DIR names a folder the glob also finds, which pins, or another folder that is linked; ORDO_SKILL_DIRS, split on spaces and tabs, replaces the list.
# ~/.agents/skills, the folder Codex reads, is a default skill folder: the first pin creates it and links every skill there with no agents folder beside it; a real folder and a link to anywhere else there are left as they are; a real folder there under a skill's name is refused before anything changes; a ~/.agents/skills that links to ~/.claude/skills is one folder; the folder is left alone when ORDO_SKILL_DIRS is set and does not list it.
# The Codex agents: pin mode copies agents/codex/<name>.toml of the tag into ~/.codex/agents, or $CODEX_HOME/agents when CODEX_HOME is set, creating the folder, as a regular file whose first line is the marker line of <name>; it rewrites an edited or missing copy, a copy of an earlier tag, a file under the agent's name that starts with its marker line and a link into the pinned worktree an earlier pin left, and removes the copy of an agent the tag drops, a tag with no agents/codex/ included. A tag with no agents/codex/ on a fresh home copies none, prints its line and creates no Codex agent folder. A relative CODEX_HOME, a file of the user's or a folder under an agent's name and a link outside Ordo are refused before anything changes. A user's own file, one that starts with the marker line of another agent included, is left byte for byte. A link under an agent's name to the live clone's agents/codex folder is replaced by the copy, and nothing is written into that folder. Check mode names a missing, edited or linked copy, an Ordo copy of an agent the tag lacks and a link into the pinned worktree for an agent the tag lacks. A copy the pin cannot write fails the check after the pin. A file of agents/codex/ is no agent of the Claude Code agent folders.
# The grouped layout, each skill in a group folder under the skills folder. A tag with two groups and a skill in each is pinned, each skill linked under its own name to its folder inside its group, and check mode passes: a failure leaves a grouped tag unpinnable.
# A pin of a grouped tag over a pin of a flat tag, and of a flat tag over a grouped one, puts each link at the skill's place in the tag pinned: a failure leaves a link to a folder the pinned worktree no longer has, so the skill does not load.
# A tag with one skill name in two groups, or in the flat and the grouped place, is refused before anything changes: a failure links one of the two folders unseen.
# On a grouped pin, check mode names a link to the skill's place in the flat layout with one line: a failure reports a broken installation as sound, or tells the user the tag lacks a skill it holds.
# A grouped tag without a skill an earlier grouped tag held removes that skill's links and keeps the others: a failure leaves a link to a missing folder, or removes a skill the tag holds.
# On any pin, check mode names a link whose skill folder is missing on disk in the pinned worktree: a failure reports as sound an installation whose skill does not load.
# A SKILL.md a tag tracks inside a ledger folder gives no skill and no doubled name: a failure refuses every tag of a repository that archives a skill's text in a ledger.
# The agents: pin mode links every agent of the tag into the agents folder beside each skill folder, skips a file not ending .md, a file in a subfolder and a hidden file, replaces an agent link into the live clone, removes the links of an agent the tag drops, refuses a real file, a link outside Ordo and a link into the live clone for an agent the tag lacks, refuses an agent folder that is a file or is also a skill folder, and leaves a user's own agent file alone.

set -u

fail() {
    printf 'FAIL: %s\n' "$1" >&2
    exit 1
}

test_root=$(mktemp -d "${TMPDIR:-/tmp}/pin-test.XXXXXX") ||
    fail "could not create scratch directory"
test_root=$(CDPATH= cd "$test_root" && pwd -P)
trap 'rm -rf "$test_root" ${plain_root:+"$plain_root"}' 0 1 2 3 15
# The folders of ORDO_SKILL_DIRS, split on spaces, sit under a root whose path holds no space whatever TMPDIR is.
plain_root=$(mktemp -d /tmp/pin-plain.XXXXXX) || fail "could not create scratch directory in /tmp"
plain_root=$(CDPATH= cd "$plain_root" && pwd -P)
case "$plain_root" in
    *[[:space:]]*) fail "the scratch root $plain_root holds whitespace" ;;
esac
script_dir=$(CDPATH= cd "$(dirname "$0")" && pwd -P)

export HOME="$test_root/my home"
export ORDO_STABLE="$HOME/.local/share/ordo-stable"
unset ORDO_SKILL_DIRS CLAUDE_CONFIG_DIR CODEX_HOME
d1=$HOME/.claude/skills
d2=$HOME/.claude-work/skills
a1=$HOME/.claude/agents
a2=$HOME/.claude-work/agents
d3=$HOME/.agents/skills
c1=$HOME/.codex/agents
mkdir -p "$d1" "$d2" "$HOME/.claude-science"

# Runs pin.sh with the given arguments and sets out, err and status from the run. The skills summary line, the agents line and the Codex agents line are read apart, and each must name only folders under the scratch roots.
run_pin() {
    sh "$pin" "$@" >"$test_root/out" 2>"$test_root/err"
    status=$?
    out=$(cat "$test_root/out")
    err=$(cat "$test_root/err")
    for kind in 'skills linked in' 'agents linked in' 'Codex agents copied into'; do
        printf '%s\n' "$out" | sed -n "s/^pinned: .* $kind: //p" |
        awk -F ', ' '{ for (i = 1; i <= NF; i++) print $i }' |
        while IFS= read -r dir; do
            case "$dir" in
                "$test_root"/*|"$plain_root"/*) ;;
                *) fail "the line \"$kind:\" names $dir, outside the scratch roots" ;;
            esac
        done || exit 1
    done
}

# expect_line <text> <line> <what failed>: the text holds the line whole.
expect_line() {
    printf '%s\n' "$1" | grep -q -x -F -e "$2" || fail "$3; expected the line \"$2\" in: $1"
}

# expect_in <text> <expected part> <what failed>
expect_in() {
    case "$1" in
        *"$2"*) ;;
        *) fail "$3; expected \"$2\" in: $1" ;;
    esac
}

# Prints each entry of the two skill folders with its link target, one per line, to compare the links before and after a run.
links_state() {
    for entry in "$d1"/* "$d2"/*; do
        printf '%s -> %s\n' "$entry" "$(readlink "$entry")"
    done
}

# Prints each entry of the two agent folders and of the Codex agent folder with its link target, one per line, and each regular file of the Codex agent folder with the cksum of its content, to compare the entries before and after a run.
agent_links_state() {
    for entry in "$a1"/* "$a2"/* "$c1"/*; do
        printf '%s -> %s\n' "$entry" "$(readlink "$entry")"
    done
    for entry in "$c1"/*; do
        [ -f "$entry" ] && [ ! -L "$entry" ] || continue
        printf '%s %s\n' "$entry" "$(cksum <"$entry")"
    done
}

# Prints the marker line of the Codex agent $1, the first line pin.sh writes in its copy.
codex_marker() {
    printf '# Copied by utils/pin.sh of Ordo from agents/codex/%s.toml of the pinned worktree; pin.sh rewrites it on every pin.\n' "$1"
}

# expect_copy <entry> <agent> <what failed>: the entry is a regular file, not a link, holding the marker line of the agent followed by the bytes of the agent's file in the pinned worktree.
expect_copy() {
    [ -f "$1" ] && [ ! -L "$1" ] || fail "$3: $1 is not a regular file"
    { codex_marker "$2"; cat "$ORDO_STABLE/agents/codex/$2.toml"; } | cmp -s - "$1" ||
        fail "$3: $1 does not hold the marker line of $2 followed by $ORDO_STABLE/agents/codex/$2.toml"
}

# expect_refused <tag the worktree stays at> <what failed>: the run exited 1 and changed neither the worktree nor a link.
expect_refused() {
    [ "$status" -eq 1 ] || fail "$2: exit $status, expected 1: $out $err"
    [ "$(git -C "$ORDO_STABLE" describe --tags --exact-match)" = "$1" ] ||
        fail "$2: the pinned worktree moved"
    [ "$(links_state)" = "$skill_links_before" ] || fail "$2: a skill link changed"
    [ "$(agent_links_state)" = "$agent_links_before" ] || fail "$2: an agent folder entry changed"
}

repo=$test_root/ordo
# The folder of the scratch repository that holds its skills, each skill directly in it until the grouped tags below.
flat=skills
mkdir -p "$repo/utils" "$repo/$flat/alpha" "$repo/$flat/beta"
cp "$script_dir/pin.sh" "$repo/utils/pin.sh"
printf -- '---\nname: alpha\n---\n' >"$repo/skills/alpha/SKILL.md"
printf -- '---\nname: beta\n---\n' >"$repo/skills/beta/SKILL.md"
git -C "$repo" init -q
git -C "$repo" add -A
git -C "$repo" -c user.name=t -c user.email=t@t commit -q -m one
git -C "$repo" tag v1

pin=$repo/utils/pin.sh
# Every run starts here; a relative folder would land in this folder.
work=$test_root/work
mkdir "$work"
cd "$work" || fail "could not enter $work"

run_pin
[ "$status" -ne 0 ] || fail "check mode passed with no pinned worktree"

run_pin v1
[ "$status" -eq 0 ] || fail "first pin failed: $out $err"
for dir in "$d1" "$d2" "$d3"; do
    for skill in alpha beta; do
        [ "$(readlink "$dir/$skill")" = "$ORDO_STABLE/skills/$skill" ] ||
            fail "$dir/$skill does not link into the pin"
    done
done
[ ! -e "$HOME/.agents/agents" ] || fail "pin.sh created an agents folder beside $d3"
expect_line "$out" "pinned: 0 Codex agents copied into: $c1" "a tag with no agents/codex/ printed no Codex agents line"
[ ! -e "$c1" ] && [ ! -L "$c1" ] || fail "a tag with no agents/codex/ created $c1"
[ -z "$(ls -A "$HOME/.claude-science")" ] ||
    fail "pin.sh created $(ls -A "$HOME/.claude-science") in a config folder with no skills folder"
run_pin
[ "$status" -eq 0 ] || fail "check mode failed on a fresh pin: $err"

# The live clone moves on; the pin does not until asked.
git -C "$repo" rm -q -r "$flat/alpha"
mkdir -p "$repo/skills/gamma"
printf -- '---\nname: gamma\n---\n' >"$repo/skills/gamma/SKILL.md"
git -C "$repo" add -A
git -C "$repo" -c user.name=t -c user.email=t@t commit -q -m two
git -C "$repo" tag v2
[ -f "$ORDO_STABLE/skills/alpha/SKILL.md" ] ||
    fail "the pinned worktree changed with the live clone"

run_pin v2
[ "$status" -eq 0 ] || fail "second pin failed: $out $err"
for dir in "$d1" "$d2"; do
    [ -L "$dir/alpha" ] && fail "$dir/alpha still linked after the tag dropped it"
    [ "$(readlink "$dir/gamma")" = "$ORDO_STABLE/skills/gamma" ] || fail "$dir/gamma not linked"
done

# A link into the live clone for a skill the tag holds: check mode names it, pin mode replaces it.
ln -sfn "$repo/skills/beta" "$d1/beta"
run_pin
[ "$status" -ne 0 ] || fail "check mode passed with a link into the live clone"
expect_in "$err" "pin: $d1/beta links to $repo/skills/beta, in the live clone $repo" \
    "check mode did not name the link into the live clone"
run_pin v2
[ "$status" -eq 0 ] || fail "re-pinning did not repair the link: $out $err"
[ "$(readlink "$d1/beta")" = "$ORDO_STABLE/skills/beta" ] ||
    fail "the link into the live clone was not replaced"

# A link into the live clone for a skill the tag lacks is refused before anything changes, so the worktree and the other links stay as they are.
ln -s "$repo/skills/dev" "$d1/dev"
skill_links_before=$(links_state)
agent_links_before=$(agent_links_state)
run_pin v1
expect_refused v2 "a pin over a link into the live clone for a skill the tag lacks"
expect_in "$err" \
    "pin: $d1/dev links into the live clone $repo; move it away or pin a tag that holds it" \
    "pin mode did not refuse the link into the live clone"
rm "$d1/dev"

# The check after linking fails when a link could not be made.
rm "$d2/beta"
chmod a-w "$d2"
run_pin v2
chmod u+w "$d2"
[ "$status" -ne 0 ] || fail "pin mode passed with a link it could not make"
expect_in "$err" \
    "pin: $d2/beta does not link to $ORDO_STABLE/skills/beta" \
    "the check after linking did not name the missing link"
ln -s "$ORDO_STABLE/skills/beta" "$d2/beta"

# A pinned worktree with local changes is refused before the worktree or a link changes.
printf 'edit\n' >>"$ORDO_STABLE/skills/beta/SKILL.md"
skill_links_before=$(links_state)
agent_links_before=$(agent_links_state)
run_pin v1
expect_refused v2 "a pin over a worktree with local changes"
expect_in "$err" "has local changes; the pinned worktree is never edited" \
    "the local-changes refusal has no message"
git -C "$ORDO_STABLE" checkout -q -- "$flat/beta/SKILL.md"

# A link to a folder outside Ordo is refused before the worktree or a link changes.
rm "$d1/beta"
ln -s /elsewhere/beta "$d1/beta"
skill_links_before=$(links_state)
run_pin v1
expect_refused v2 "a pin over a link to a folder outside Ordo"
expect_in "$err" \
    "pin: $d1/beta links to /elsewhere/beta, outside Ordo; move it away and run again" \
    "the foreign-link refusal has no message"
rm "$d1/beta"
ln -s "$ORDO_STABLE/skills/beta" "$d1/beta"

# A tag whose skills stand at the top level, as v1.0.0 of Ordo does, is pinned and its skills linked, and the pin goes forward again.
blob=$(printf -- '---\nname: alpha\n---\n' | git -C "$repo" hash-object -w --stdin)
inner=$(printf '100644 blob %s\tSKILL.md\n' "$blob" | git -C "$repo" mktree)
top=$(printf '040000 tree %s\talpha\n' "$inner" | git -C "$repo" mktree)
old_commit=$(git -C "$repo" -c user.name=t -c user.email=t@t commit-tree "$top" -m old)
git -C "$repo" tag v0 "$old_commit"
run_pin v0
[ "$status" -eq 0 ] || fail "pinning a tag with its skills at the top level failed: $out $err"
for dir in "$d1" "$d2"; do
    [ "$(readlink "$dir/alpha")" = "$ORDO_STABLE/alpha" ] || fail "$dir/alpha does not link into the top-level skill of the tag"
done
run_pin
[ "$status" -eq 0 ] || fail "check mode failed on a tag with its skills at the top level: $err"
run_pin v2
[ "$status" -eq 0 ] || fail "pinning v2 after a top-level tag failed: $out $err"
for dir in "$d1" "$d2"; do
    [ -L "$dir/alpha" ] && fail "$dir/alpha still linked after v2"
    [ "$(readlink "$dir/gamma")" = "$ORDO_STABLE/skills/gamma" ] || fail "$dir/gamma not linked after v2"
done
[ "$(readlink "$d1/beta")" = "$ORDO_STABLE/skills/beta" ] || fail "$d1/beta not linked after v2"

# A pinned worktree path that exists and is not a git worktree is refused before anything changes. The folder sits inside the live clone and the skill folder is empty, so no other refusal stops a pin that went ahead: it would check the live clone out at the tag.
saved_stable=$ORDO_STABLE
ORDO_STABLE=$repo/plain
export ORDO_SKILL_DIRS="$plain_root/empty"
mkdir "$ORDO_STABLE" "$plain_root/empty"
branch_before=$(git -C "$repo" symbolic-ref -q HEAD) || fail "the live clone is not on a branch"
run_pin v1
[ "$(git -C "$repo" symbolic-ref -q HEAD)" = "$branch_before" ] ||
    fail "a pin into a folder inside the live clone moved the live clone off $branch_before"
[ "$status" -eq 1 ] || fail "a pin into a folder that is not a git worktree exited $status: $out $err"
expect_in "$err" "pin: $ORDO_STABLE exists and is not a git worktree" \
    "the not-a-worktree refusal has no message"
[ -z "$(ls -A "$ORDO_STABLE")" ] ||
    fail "a refused pin wrote into the folder that is not a worktree"
rmdir "$ORDO_STABLE" "$plain_root/empty"
ORDO_STABLE=$saved_stable
unset ORDO_SKILL_DIRS

# A pinned worktree deleted by hand is still registered with git; pinning creates it again, and another worktree of the clone deleted by hand keeps its registration.
other=$test_root/other
git -C "$repo" worktree add -q --detach "$other" v1
rm -rf "$other" "$ORDO_STABLE"
run_pin v2
[ "$status" -eq 0 ] || fail "pinning after the worktree was deleted by hand failed: $out $err"
[ -f "$ORDO_STABLE/skills/beta/SKILL.md" ] || fail "the deleted worktree was not created again"
git -C "$repo" worktree list --porcelain | grep -q -x -F "worktree $other" ||
    fail "pinning dropped the registration of another missing worktree"

# ~/.agents/skills: a real folder and a link to a folder outside Ordo there are left as they are, and check mode passes beside them.
mkdir -p "$d3/find-skills" "$test_root/foreign/other"
printf -- '---\nname: find-skills\n---\n' >"$d3/find-skills/SKILL.md"
ln -s "$test_root/foreign/other" "$d3/other"
run_pin v2
[ "$status" -eq 0 ] || fail "pinning beside a real folder and a foreign link in $d3 failed: $out $err"
[ "$(readlink "$d3/other")" = "$test_root/foreign/other" ] ||
    fail "the link to a folder outside Ordo in $d3 was changed"
[ -f "$d3/find-skills/SKILL.md" ] || fail "the real folder in $d3 was changed"
run_pin
[ "$status" -eq 0 ] || fail "check mode failed beside a real folder and a foreign link in $d3: $err"

# A real folder in ~/.agents/skills under the name of a skill of the tag is refused before anything changes.
rm "$d3/beta"
mkdir "$d3/beta"
skill_links_before=$(links_state)
agent_links_before=$(agent_links_state)
run_pin v2
expect_refused v2 "a pin over a real folder in $d3"
expect_in "$err" "pin: $d3/beta is a real directory; move it away and run again" \
    "the real folder in $d3 was not refused with its message"
rmdir "$d3/beta"
ln -s "$ORDO_STABLE/skills/beta" "$d3/beta"

# ~/.agents/skills a link to ~/.claude/skills is one folder: each skill is linked once and the summary line names the folder once.
mv "$d3" "$d3.real"
ln -s "$d1" "$d3"
run_pin v2
[ "$status" -eq 0 ] || fail "pinning with $d3 a link to $d1 failed: $out $err"
expect_line "$out" "pinned: v2 ($(git -C "$repo" rev-parse --short v2)), 2 skills linked in: $d1, $d2" \
    "a $d3 that links to $d1 was not read as one folder"
rm "$d3"
mv "$d3.real" "$d3"

# CLAUDE_CONFIG_DIR naming a folder the glob also finds pins, and a folder only it names is linked.
export CLAUDE_CONFIG_DIR="$HOME/.claude-work//"
run_pin v2
[ "$status" -eq 0 ] || fail "pinning with CLAUDE_CONFIG_DIR a ~/.claude-* folder failed: $out $err"
export CLAUDE_CONFIG_DIR="$HOME/config"
run_pin v2
[ "$status" -eq 0 ] || fail "pinning with CLAUDE_CONFIG_DIR set failed: $out $err"
[ "$(readlink "$HOME/config/skills/beta")" = "$ORDO_STABLE/skills/beta" ] ||
    fail "the CLAUDE_CONFIG_DIR folder was not linked"
rm "$HOME/config/skills/beta"
run_pin
[ "$status" -ne 0 ] || fail "check mode passed with a missing link in the CLAUDE_CONFIG_DIR folder"
expect_in "$err" "pin: $HOME/config/skills/beta does not link to $ORDO_STABLE/skills/beta" \
    "check mode did not name the missing link in the CLAUDE_CONFIG_DIR folder"
rm -rf "$HOME/config"
unset CLAUDE_CONFIG_DIR

# ORDO_SKILL_DIRS replaces the list, split on spaces and on tabs, and leaves the default folders and ~/.agents/skills alone.
tab=$(printf '\t')
rm "$d3/beta"
export ORDO_SKILL_DIRS="$plain_root/a  $plain_root/b$tab$plain_root/c"
run_pin v2
[ "$status" -eq 0 ] || fail "pinning with ORDO_SKILL_DIRS set failed: $out $err"
for dir in "$plain_root/a" "$plain_root/b" "$plain_root/c"; do
    [ "$(readlink "$dir/beta")" = "$ORDO_STABLE/skills/beta" ] ||
        fail "$dir/beta not linked from ORDO_SKILL_DIRS"
done
[ ! -e "$d3/beta" ] && [ ! -L "$d3/beta" ] || fail "$d3 was linked with ORDO_SKILL_DIRS set and not listing it"

# A skill folder that is not an absolute path is refused before anything changes.
export ORDO_SKILL_DIRS="$plain_root/a rel/skills"
skill_links_before=$(links_state)
agent_links_before=$(agent_links_state)
run_pin v1
expect_refused v2 "a pin with a relative skill folder"
expect_in "$err" "pin: 'rel/skills' is not an absolute path" \
    "the relative skill folder was not refused with its message"
[ -z "$(ls -A "$work")" ] || fail "a pin refused for a relative folder wrote into $work"
unset ORDO_SKILL_DIRS
rm -rf "$d3" "$test_root/foreign"

# The agents: v3 holds agents/ordo-a.md and agents/ordo-b.md beside a file that is not .md, a file in a subfolder and a hidden file, and the Codex agents agents/codex/ordo-a.toml and agents/codex/ordo-b.toml; v4 drops ordo-b.md and ordo-b.toml; v5 changes agents/codex/ordo-a.toml of v4. The agent folders are the agents folders beside the skill folders.
mkdir -p "$repo/agents/sub"
for agent in ordo-a ordo-b; do
    printf -- '---\nname: %s\n---\n' "$agent" >"$repo/agents/$agent.md"
done
printf 'notes\n' >"$repo/agents/notes.txt"
printf -- '---\nname: x\n---\n' >"$repo/agents/sub/x.md"
printf -- '---\nname: hidden\n---\n' >"$repo/agents/.hidden.md"
mkdir -p "$repo/agents/codex"
for agent in ordo-a ordo-b; do
    printf 'name = "%s"\n' "$agent" >"$repo/agents/codex/$agent.toml"
done
git -C "$repo" add -A
git -C "$repo" -c user.name=t -c user.email=t@t commit -q -m agents
git -C "$repo" tag v3
git -C "$repo" rm -q agents/ordo-b.md agents/codex/ordo-b.toml
git -C "$repo" -c user.name=t -c user.email=t@t commit -q -m drop-b
git -C "$repo" tag v4
printf 'name = "ordo-a"\nmodel_reasoning_effort = "high"\n' >"$repo/agents/codex/ordo-a.toml"
git -C "$repo" add -A
git -C "$repo" -c user.name=t -c user.email=t@t commit -q -m change-a
git -C "$repo" tag v5
# The live clone goes back to v4, from which the grouped tags below are built.
git -C "$repo" reset -q --hard v4

# A first pin of v3 links both agents in the agents folder beside each skill folder and prints the agents line after the skills line.
run_pin v3
[ "$status" -eq 0 ] || fail "the first pin of a tag with agents failed: $out $err"
for dir in "$a1" "$a2"; do
    for agent in ordo-a ordo-b; do
        [ "$(readlink "$dir/$agent.md")" = "$ORDO_STABLE/agents/$agent.md" ] ||
            fail "$dir/$agent.md does not link into the pin"
    done
done
expect_line "$out" "pinned: 2 agents linked in: $a1, $a2" "the first agent pin printed no agents line"
[ ! -e "$HOME/.claude-science/agents" ] || fail "pin.sh created an agents folder beside no skills folder"

# Each Codex agent of the tag is copied into ~/.codex/agents, created by the pin, under its marker line, and named in its own line.
for agent in ordo-a ordo-b; do
    expect_copy "$c1/$agent.toml" "$agent" "the first Codex agent pin"
done
expect_line "$out" "pinned: 2 Codex agents copied into: $c1" "the first Codex agent pin printed no Codex agents line"

# A file not ending .md, a file in a subfolder of agents/ (agents/codex/ included) and a hidden file are not agents of the Claude Code agent folders: neither linked nor counted.
for entry in notes.txt x.md sub .hidden.md codex ordo-a.toml; do
    [ -e "$a1/$entry" ] || [ -L "$a1/$entry" ] && fail "$a1/$entry was linked, and it is not an agent"
done

# Check mode passes on a fresh pin, and fails naming an agent whose link is missing.
run_pin
[ "$status" -eq 0 ] || fail "check mode failed on a fresh agent pin: $err"
rm "$a1/ordo-a.md"
run_pin
[ "$status" -ne 0 ] || fail "check mode passed with an agent link missing"
expect_in "$err" "pin: $a1/ordo-a.md does not link to $ORDO_STABLE/agents/ordo-a.md" \
    "check mode did not name the missing agent link"

# Check mode fails naming a Codex agent copy that is missing, and a pin writes it again.
run_pin v3
[ "$status" -eq 0 ] || fail "pinning again before removing a Codex agent copy failed: $out $err"
rm "$c1/ordo-a.toml"
run_pin
[ "$status" -eq 1 ] || fail "check mode exited $status with a Codex agent copy missing"
expect_line "$err" "pin: $c1/ordo-a.toml is not a copy of $ORDO_STABLE/agents/codex/ordo-a.toml" \
    "check mode did not name the missing Codex agent copy"
run_pin v3
[ "$status" -eq 0 ] || fail "pinning again over a missing Codex agent copy failed: $out $err"
expect_copy "$c1/ordo-a.toml" ordo-a "a pin over a missing Codex agent copy"

# Check mode fails naming an edited Codex agent copy; a pin rewrites it, and check mode passes.
printf 'model = "mine"\n' >>"$c1/ordo-a.toml"
run_pin
[ "$status" -eq 1 ] || fail "check mode exited $status with an edited Codex agent copy"
expect_line "$err" "pin: $c1/ordo-a.toml is not a copy of $ORDO_STABLE/agents/codex/ordo-a.toml" \
    "check mode did not name the edited Codex agent copy"
run_pin v3
[ "$status" -eq 0 ] || fail "pinning again over an edited Codex agent copy failed: $out $err"
expect_copy "$c1/ordo-a.toml" ordo-a "a pin over an edited Codex agent copy"
run_pin
[ "$status" -eq 0 ] || fail "check mode failed after a pin rewrote an edited Codex agent copy: $err"

# A pin of a tag whose ordo-a.toml differs rewrites the copy to that tag's file.
run_pin v5
[ "$status" -eq 0 ] || fail "pinning a tag that changes a Codex agent failed: $out $err"
expect_copy "$c1/ordo-a.toml" ordo-a "a pin of a tag that changes a Codex agent"
grep -q -x -F 'model_reasoning_effort = "high"' "$c1/ordo-a.toml" ||
    fail "the copy of ordo-a.toml does not hold the file of v5"
run_pin v3
[ "$status" -eq 0 ] || fail "pinning v3 again after v5 failed: $out $err"

# Check mode fails naming a link into the pinned worktree for a Codex agent the pinned tag lacks.
ln -s "$ORDO_STABLE/agents/codex/ordo-z.toml" "$c1/ordo-z.toml"
run_pin
[ "$status" -eq 1 ] || fail "check mode exited $status with a link to a Codex agent the tag lacks"
expect_line "$err" "pin: $c1/ordo-z.toml links to $ORDO_STABLE/agents/codex/ordo-z.toml, which the pinned tag does not have" \
    "check mode did not name the link to a Codex agent the tag lacks"
rm "$c1/ordo-z.toml"

# A link into the pinned worktree, as an earlier pin left it: check mode names it, and a pin replaces it by the copy with no line and no refusal.
rm "$c1/ordo-a.toml"
ln -s "$ORDO_STABLE/agents/codex/ordo-a.toml" "$c1/ordo-a.toml"
run_pin
[ "$status" -eq 1 ] || fail "check mode exited $status with a link in place of a Codex agent copy"
expect_line "$err" "pin: $c1/ordo-a.toml is not a copy of $ORDO_STABLE/agents/codex/ordo-a.toml" \
    "check mode did not name the link in place of a Codex agent copy"
run_pin v3
[ "$status" -eq 0 ] || fail "pinning over a link into the pinned worktree failed: $out $err"
expect_copy "$c1/ordo-a.toml" ordo-a "a pin over a link into the pinned worktree"
case "$out$err" in
    *"$c1/ordo-a.toml"*) fail "a pin over a link into the pinned worktree printed a line for it: $out $err" ;;
esac

# A file under an agent's name that starts with that agent's marker line and holds other text is an Ordo copy, and a pin rewrites it.
{ codex_marker ordo-a; printf 'other text\n'; } >"$c1/ordo-a.toml"
run_pin v3
[ "$status" -eq 0 ] || fail "pinning over an Ordo copy that holds other text failed: $out $err"
expect_copy "$c1/ordo-a.toml" ordo-a "a pin over an Ordo copy that holds other text"

# A link into the live clone's agents/codex folder under an agent's name: a pin replaces it by the copy, prints its line, and writes nothing into the folder the link points at.
rm "$c1/ordo-a.toml"
ln -s "$repo/agents/codex" "$c1/ordo-a.toml"
run_pin v3
[ "$status" -eq 0 ] || fail "pinning over a link to the live clone's agents/codex folder failed: $out $err"
expect_line "$out" "pin: replaced $c1/ordo-a.toml, which linked into the live clone $repo" \
    "the replacement of a link to the live clone's agents/codex folder printed no line"
expect_copy "$c1/ordo-a.toml" ordo-a "a pin over a link to the live clone's agents/codex folder"
[ -z "$(ls -A "$repo/agents/codex" | grep -F .pin-tmp)" ] ||
    fail "a pin wrote a temporary file into the live clone: $(ls -A "$repo/agents/codex")"

# A file of the user's and a folder in ~/.codex/agents under the name of a Codex agent of the tag are refused before anything changes, the file left byte for byte.
rm "$c1/ordo-a.toml"
printf 'my own codex agent\n' >"$c1/ordo-a.toml"
skill_links_before=$(links_state)
agent_links_before=$(agent_links_state)
run_pin v3
expect_refused v3 "a pin over a file of the user's $c1/ordo-a.toml"
expect_line "$err" "pin: $c1/ordo-a.toml is not a copy Ordo made; move it away and run again" \
    "the file of the user's was not refused with its message"
[ "$(cat "$c1/ordo-a.toml")" = "my own codex agent" ] || fail "a refused pin changed the file of the user's"
rm "$c1/ordo-a.toml"
mkdir "$c1/ordo-a.toml"
agent_links_before=$(agent_links_state)
run_pin v3
expect_refused v3 "a pin over a folder $c1/ordo-a.toml"
expect_line "$err" "pin: $c1/ordo-a.toml is not a copy Ordo made; move it away and run again" \
    "the folder under a Codex agent's name was not refused with its message"
rmdir "$c1/ordo-a.toml"

# A link outside Ordo under the name of a Codex agent of the tag is refused before anything changes, and left as it is.
printf 'name = "other"\n' >"$test_root/foreign-codex.toml"
ln -s "$test_root/foreign-codex.toml" "$c1/ordo-a.toml"
agent_links_before=$(agent_links_state)
run_pin v3
expect_refused v3 "a pin over a Codex agent link outside Ordo"
expect_line "$err" \
    "pin: $c1/ordo-a.toml links to $test_root/foreign-codex.toml, outside Ordo; move it away and run again" \
    "the Codex agent link outside Ordo was not refused with its message"
rm "$c1/ordo-a.toml" "$test_root/foreign-codex.toml"

# CODEX_HOME set to an absolute path: the Codex agents are copied into $CODEX_HOME/agents, created by the pin, and not into ~/.codex/agents. A relative CODEX_HOME is refused before anything changes.
rm -rf "$c1"
export CODEX_HOME="$test_root/codex home"
run_pin v3
[ "$status" -eq 0 ] || fail "pinning with CODEX_HOME set failed: $out $err"
for agent in ordo-a ordo-b; do
    expect_copy "$CODEX_HOME/agents/$agent.toml" "$agent" "a pin with CODEX_HOME set"
done
[ ! -e "$c1" ] || fail "pin.sh copied into $c1 with CODEX_HOME set"
expect_line "$out" "pinned: 2 Codex agents copied into: $CODEX_HOME/agents" "the Codex agents line does not name $CODEX_HOME/agents"
export CODEX_HOME=rel/codex
skill_links_before=$(links_state)
agent_links_before=$(agent_links_state)
run_pin v3
expect_refused v3 "a pin with a relative CODEX_HOME"
expect_in "$err" "pin: CODEX_HOME 'rel/codex' is not an absolute path" "the relative CODEX_HOME was not refused with its message"
[ -z "$(ls -A "$work")" ] || fail "a pin refused for a relative CODEX_HOME wrote into $work"
unset CODEX_HOME
run_pin v3
[ "$status" -eq 0 ] || fail "pinning again without CODEX_HOME failed: $out $err"
# The case below starts, as the check of a missing agent link left it, with no entry ordo-a.md in the first agent folder.
rm "$a1/ordo-a.md"

# Check mode fails naming an agent link into the live clone; pin mode replaces it, since the tag holds the agent.
ln -s "$repo/agents/ordo-a.md" "$a1/ordo-a.md"
run_pin
[ "$status" -ne 0 ] || fail "check mode passed with an agent link into the live clone"
expect_in "$err" "pin: $a1/ordo-a.md links to $repo/agents/ordo-a.md, in the live clone $repo" \
    "check mode did not name the agent link into the live clone"
run_pin v3
[ "$status" -eq 0 ] || fail "re-pinning over an agent link into the live clone failed: $out $err"
[ "$(readlink "$a1/ordo-a.md")" = "$ORDO_STABLE/agents/ordo-a.md" ] ||
    fail "the agent link into the live clone was not replaced"

# An agent link into the live clone for an agent the tag lacks is refused before anything changes.
ln -s "$repo/agents/ordo-z.md" "$a1/ordo-z.md"
skill_links_before=$(links_state)
agent_links_before=$(agent_links_state)
run_pin v4
expect_refused v3 "a pin over an agent link into the live clone for an agent the tag lacks"
expect_in "$err" \
    "pin: $a1/ordo-z.md links into the live clone $repo; move it away or pin a tag that holds it" \
    "the agent link into the live clone was not refused with its message"
rm "$a1/ordo-z.md"

# A user's own agent file under a name the tag does not hold is left as it is. The same name as an agent the tag holds, as a real file or as a link outside Ordo, is refused with nothing changed.
printf 'mine\n' >"$a1/mine.md"
printf 'other\n' >"$test_root/foreign-agent.md"
rm "$a1/ordo-a.md"
printf 'my own ordo-a\n' >"$a1/ordo-a.md"
skill_links_before=$(links_state)
agent_links_before=$(agent_links_state)
run_pin v4
expect_refused v3 "a pin over a real file ordo-a.md"
expect_in "$err" "pin: $a1/ordo-a.md " "the real agent file was not refused with its path"
[ "$(cat "$a1/ordo-a.md")" = "my own ordo-a" ] || fail "a refused pin changed the real agent file"
rm "$a1/ordo-a.md"
ln -s "$test_root/foreign-agent.md" "$a1/ordo-a.md"
agent_links_before=$(agent_links_state)
run_pin v4
expect_refused v3 "a pin over an agent link outside Ordo"
expect_in "$err" \
    "pin: $a1/ordo-a.md links to $test_root/foreign-agent.md, outside Ordo; move it away and run again" \
    "the agent link outside Ordo was not refused with its message"
rm "$a1/ordo-a.md"
ln -s "$ORDO_STABLE/agents/ordo-a.md" "$a1/ordo-a.md"

# An agent folder path that is a file, and an agent folder that is also a skill folder of the run, are refused before the worktree or a link changes.
mv "$a2" "$a2.moved"
printf 'not a folder\n' >"$a2"
skill_links_before=$(links_state)
agent_links_before=$(agent_links_state)
run_pin v4
expect_refused v3 "a pin with an agent folder path that is a file"
expect_in "$err" "pin: $a2 is not a folder; move it away and run again" \
    "the agent folder that is a file was not refused with its message"
rm "$a2"
mv "$a2.moved" "$a2"
export ORDO_SKILL_DIRS="$plain_root/p/skills $plain_root/p/agents"
agent_links_before=$(agent_links_state)
run_pin v4
expect_refused v3 "a pin with an agent folder that is also a skill folder"
expect_in "$err" "pin: $plain_root/p/agents is both a skill folder and an agent folder" \
    "the agent folder that is also a skill folder was not refused with its message"
[ ! -e "$plain_root/p" ] || fail "a refused pin created $plain_root/p"
unset ORDO_SKILL_DIRS

# A later tag without ordo-b.md and ordo-b.toml removes their links and the copy, with a line for the copy, and keeps ordo-a.md's link, the copy of ordo-a.toml and the user's own files.
printf 'my own codex agent\n' >"$c1/mine.toml"
cp "$c1/mine.toml" "$test_root/mine.toml"
run_pin v4
[ "$status" -eq 0 ] || fail "pinning a tag that drops an agent failed: $out $err"
for dir in "$a1" "$a2"; do
    [ -L "$dir/ordo-b.md" ] && fail "$dir/ordo-b.md still linked after the tag dropped it"
    [ "$(readlink "$dir/ordo-a.md")" = "$ORDO_STABLE/agents/ordo-a.md" ] ||
        fail "$dir/ordo-a.md lost its link when the tag dropped ordo-b.md"
done
[ -e "$c1/ordo-b.toml" ] || [ -L "$c1/ordo-b.toml" ] && fail "$c1/ordo-b.toml still there after the tag dropped it"
expect_line "$out" "pin: removed $c1/ordo-b.toml, which the tag v4 does not hold" \
    "the removal of $c1/ordo-b.toml printed no line"
expect_copy "$c1/ordo-a.toml" ordo-a "a pin of a tag that drops ordo-b.toml"
cmp -s "$c1/mine.toml" "$test_root/mine.toml" || fail "pin mode changed the user's own Codex agent file"
[ "$(cat "$a1/mine.md")" = "mine" ] && [ ! -L "$a1/mine.md" ] || fail "pin mode changed the user's own agent file"
expect_line "$out" "pinned: 1 agents linked in: $a1, $a2" "the agents line does not count 1 agent"

# A file ordo-b.toml that starts with the marker line of ordo-b and holds other text is an Ordo copy, and a pin of the tag that drops ordo-b removes it. A user's file my-agent.toml made by copying the copy of ordo-a.toml starts with the marker line of ordo-a, so it is no Ordo copy: every pin leaves it byte for byte, and check mode reports nothing for it.
run_pin v3
[ "$status" -eq 0 ] || fail "pinning v3 again after v4 failed: $out $err"
{ codex_marker ordo-b; printf 'other text\n'; } >"$c1/ordo-b.toml"
cp "$c1/ordo-a.toml" "$c1/my-agent.toml"
cp "$c1/my-agent.toml" "$test_root/my-agent.toml"
run_pin v4
[ "$status" -eq 0 ] || fail "pinning v4 over an Ordo copy of ordo-b that holds other text failed: $out $err"
[ -e "$c1/ordo-b.toml" ] && fail "$c1/ordo-b.toml, an Ordo copy holding other text, is still there after the tag dropped it"
expect_line "$out" "pin: removed $c1/ordo-b.toml, which the tag v4 does not hold" \
    "the removal of the Ordo copy of ordo-b that holds other text printed no line"
cmp -s "$c1/my-agent.toml" "$test_root/my-agent.toml" || fail "a pin of v4 changed $c1/my-agent.toml"
run_pin v3
[ "$status" -eq 0 ] || fail "pinning v3 beside $c1/my-agent.toml failed: $out $err"
cmp -s "$c1/my-agent.toml" "$test_root/my-agent.toml" || fail "a pin of v3 changed $c1/my-agent.toml"

# After a pin of v3, a pin of a tag with no agents/codex/ removes both copies, each with its line, and keeps the folder and the user's own files; check mode then passes.
run_pin v2
[ "$status" -eq 0 ] || fail "pinning a tag with no agents/codex/ over v3 failed: $out $err"
for agent in ordo-a ordo-b; do
    [ -e "$c1/$agent.toml" ] && fail "$c1/$agent.toml is still there after a pin of a tag with no agents/codex/"
    expect_line "$out" "pin: removed $c1/$agent.toml, which the tag v2 does not hold" \
        "the removal of $c1/$agent.toml printed no line"
done
[ -d "$c1" ] || fail "a pin of a tag with no agents/codex/ removed $c1"
cmp -s "$c1/mine.toml" "$test_root/mine.toml" || fail "a pin of a tag with no agents/codex/ changed $c1/mine.toml"
cmp -s "$c1/my-agent.toml" "$test_root/my-agent.toml" ||
    fail "a pin of a tag with no agents/codex/ changed $c1/my-agent.toml"
run_pin
[ "$status" -eq 0 ] || fail "check mode failed after a pin of a tag with no agents/codex/: $err"
expect_line "$out" "pinned: 0 Codex agents copied into: $c1" "check mode after a pin of a tag with no agents/codex/ printed no Codex agents line"

# A Codex agent folder the pin cannot write into, holding no copy: the pin exits 1, and the check after the pin names the missing copy.
chmod a-w "$c1"
run_pin v3
chmod u+w "$c1"
[ "$status" -eq 1 ] || fail "pin mode exited $status with a Codex agent copy it could not write: $out $err"
expect_line "$err" "pin: $c1/ordo-a.toml is not a copy of $ORDO_STABLE/agents/codex/ordo-a.toml" \
    "the check after the pin did not name the Codex agent copy it could not write"
run_pin v3
[ "$status" -eq 0 ] || fail "pinning v3 with the Codex agent folder writable again failed: $out $err"
cmp -s "$c1/my-agent.toml" "$test_root/my-agent.toml" || fail "a pin of v3 changed $c1/my-agent.toml"
run_pin
[ "$status" -eq 0 ] || fail "check mode failed beside $c1/my-agent.toml: $err"
case "$err" in
    *my-agent*) fail "check mode reported $c1/my-agent.toml: $err" ;;
esac

# The control of the check above: an Ordo copy of an agent the pinned tag lacks, ordo-z.toml starting with the marker line of ordo-z, is reported by check mode.
{ codex_marker ordo-z; printf 'name = "ordo-z"\n'; } >"$c1/ordo-z.toml"
run_pin
[ "$status" -eq 1 ] || fail "check mode exited $status with an Ordo copy of an agent the pinned tag lacks"
expect_line "$err" "pin: $c1/ordo-z.toml is a copy of a Codex agent the pinned tag does not have" \
    "check mode did not name the Ordo copy of an agent the pinned tag lacks"
rm "$c1/ordo-z.toml"

# The grouped tags, built from the flat tag v4, which holds beta and gamma. g1 holds beta in the group one and gamma in the group two. g1-ledger adds a SKILL.md inside a ledger folder, under the name beta. g2 drops gamma. g-two-groups holds beta in both groups, and g-flat-and-grouped holds beta in the flat place and in the group one.
commit_tag() {
    git -C "$repo" add -A
    git -C "$repo" -c user.name=t -c user.email=t@t commit -q -m "$1"
    git -C "$repo" tag "$1"
}
mkdir "$repo/$flat/one" "$repo/$flat/two"
mv "$repo/$flat/beta" "$repo/$flat/one/beta"
mv "$repo/$flat/gamma" "$repo/$flat/two/gamma"
commit_tag g1
mkdir -p "$repo/.scratch/archive/done/briefs/skills/beta"
printf -- '---\nname: beta\n---\n' >"$repo/.scratch/archive/done/briefs/skills/beta/SKILL.md"
commit_tag g1-ledger
git -C "$repo" rm -q -r .scratch "$flat/two/gamma"
commit_tag g2
mkdir -p "$repo/$flat/two"
cp -R "$repo/$flat/one/beta" "$repo/$flat/two/beta"
commit_tag g-two-groups
mv "$repo/$flat/two/beta" "$repo/$flat/beta"
commit_tag g-flat-and-grouped

# expect_links <what failed> <skill> <folder in the pinned worktree> ...: in both skill folders, each skill links to its folder, given from the root of the pinned worktree.
expect_links() {
    what=$1
    shift
    while [ $# -gt 0 ]; do
        for dir in "$d1" "$d2"; do
            [ "$(readlink "$dir/$1")" = "$ORDO_STABLE/$2" ] ||
                fail "$what: $dir/$1 links to $(readlink "$dir/$1"), expected $ORDO_STABLE/$2"
        done
        shift 2
    done
}

# A grouped tag is pinned: each skill is linked under its own name to its folder inside its group, the skills line counts both, and check mode passes.
run_pin g1
[ "$status" -eq 0 ] || fail "pinning a grouped tag failed: $out $err"
expect_links "a pin of a grouped tag" beta "$flat/one/beta" gamma "$flat/two/gamma"
expect_line "$out" "pinned: g1 ($(git -C "$repo" rev-parse --short g1)), 2 skills linked in: $d1, $d2, $d3" \
    "the skills line of a grouped pin does not count 2 skills"
run_pin
[ "$status" -eq 0 ] || fail "check mode failed on a grouped pin: $err"
expect_line "$out" "pinned: g1, 2 skills linked in: $d1, $d2, $d3" \
    "the skills line of check mode on a grouped pin does not count 2 skills"
printf 'ok: a grouped tag is pinned\n'

# A pin of a flat tag followed by a pin of a grouped tag of the same skills: each link points into the group folder, and no link to the flat place is left.
run_pin v4
[ "$status" -eq 0 ] || fail "pinning the flat tag before the grouped one failed: $out $err"
expect_links "a pin of a flat tag" beta "$flat/beta" gamma "$flat/gamma"
run_pin g1
[ "$status" -eq 0 ] || fail "pinning a grouped tag over a flat pin failed: $out $err"
expect_links "a pin of a grouped tag over a flat pin" beta "$flat/one/beta" gamma "$flat/two/gamma"
case "$(links_state)" in
    *" -> $ORDO_STABLE/$flat/beta"*|*" -> $ORDO_STABLE/$flat/gamma"*)
        fail "a link to the flat place is left after a grouped pin: $(links_state)" ;;
esac
printf 'ok: a grouped tag pinned over a flat pin\n'

# A tag with one skill name in two groups is refused before anything changes, with a line that names both folders.
run_pin v4
[ "$status" -eq 0 ] || fail "pinning the flat tag before the doubled one failed: $out $err"
skill_links_before=$(links_state)
agent_links_before=$(agent_links_state)
run_pin g-two-groups
expect_refused v4 "a pin of a tag with one skill name in two groups"
expect_line "$err" "pin: tag g-two-groups holds the skill beta twice, in $flat/one/beta and $flat/two/beta" \
    "the skill name in two groups was not refused with its message"
printf 'ok: one skill name in two groups is refused\n'

# A tag with one skill name in the flat and the grouped place is refused the same way.
run_pin v4
[ "$status" -eq 0 ] || fail "pinning the flat tag before the tag doubled across the two places failed: $out $err"
skill_links_before=$(links_state)
agent_links_before=$(agent_links_state)
run_pin g-flat-and-grouped
expect_refused v4 "a pin of a tag with one skill name in the flat and the grouped place"
expect_line "$err" "pin: tag g-flat-and-grouped holds the skill beta twice, in $flat/beta and $flat/one/beta" \
    "the skill name in the flat and the grouped place was not refused with its message"
printf 'ok: one skill name in the flat and the grouped place is refused\n'

# A pin of a grouped tag followed by a pin of a flat tag of the same skills: each link points at the flat place, and check mode passes.
run_pin g1
[ "$status" -eq 0 ] || fail "pinning the grouped tag before the flat one failed: $out $err"
run_pin v4
[ "$status" -eq 0 ] || fail "pinning a flat tag over a grouped pin failed: $out $err"
expect_links "a pin of a flat tag over a grouped pin" beta "$flat/beta" gamma "$flat/gamma"
run_pin
[ "$status" -eq 0 ] || fail "check mode failed on a flat pin over a grouped pin: $err"
printf 'ok: a flat tag pinned over a grouped pin\n'

# On a grouped pin, a link moved by hand to the skill's place in the flat layout: check mode exits 1 and names the link in one line, which says it does not link to the skill's folder.
run_pin g1
[ "$status" -eq 0 ] || fail "pinning the grouped tag before moving a link failed: $out $err"
ln -sfn "$ORDO_STABLE/$flat/beta" "$d1/beta"
run_pin
[ "$status" -eq 1 ] || fail "check mode exited $status with a link at the flat place on a grouped pin: $out $err"
expect_line "$err" "pin: $d1/beta does not link to $ORDO_STABLE/$flat/one/beta" \
    "check mode did not name the link at the flat place"
[ "$(printf '%s\n' "$err" | grep -c -F -e "$d1/beta")" -eq 1 ] ||
    fail "check mode names the link at the flat place in more than one line: $err"
run_pin g1
[ "$status" -eq 0 ] || fail "pinning again over a link at the flat place failed: $out $err"
expect_links "a pin over a link at the flat place" beta "$flat/one/beta" gamma "$flat/two/gamma"
printf 'ok: check mode names a link at the flat place on a grouped pin\n'

# A grouped tag that lacks a skill an earlier grouped tag held: the link is removed with its line, and the link of the skill held stays.
run_pin g1
[ "$status" -eq 0 ] || fail "pinning the grouped tag before the one that drops a skill failed: $out $err"
run_pin g2
[ "$status" -eq 0 ] || fail "pinning a grouped tag that drops a skill failed: $out $err"
for dir in "$d1" "$d2"; do
    [ -L "$dir/gamma" ] && fail "$dir/gamma still linked after the grouped tag dropped it"
    expect_line "$out" "pin: removed $dir/gamma, which the tag g2 does not hold" \
        "the removal of $dir/gamma printed no line"
done
expect_links "a pin of a grouped tag that drops a skill" beta "$flat/one/beta"
printf 'ok: a grouped tag that drops a skill removes its link\n'

# A tag that tracks a SKILL.md inside a ledger folder: it pins, and that file gives no skill and no doubled name.
run_pin g1-ledger
[ "$status" -eq 0 ] || fail "pinning a tag with a SKILL.md inside a ledger folder failed: $out $err"
[ -f "$ORDO_STABLE/.scratch/archive/done/briefs/skills/beta/SKILL.md" ] ||
    fail "the tag g1-ledger does not hold the SKILL.md inside its ledger folder"
expect_links "a pin of a tag with a SKILL.md inside a ledger folder" beta "$flat/one/beta" gamma "$flat/two/gamma"
expect_line "$out" "pinned: g1-ledger ($(git -C "$repo" rev-parse --short g1-ledger)), 2 skills linked in: $d1, $d2, $d3" \
    "the skills line counts the SKILL.md inside a ledger folder"
[ "$(ls "$d1" | tr '\n' ' ')" = "beta gamma " ] || fail "$d1 holds $(ls "$d1" | tr '\n' ' '), expected beta and gamma"
printf 'ok: a SKILL.md inside a ledger folder is no skill\n'

# A skill of the pinned tag whose folder is missing on disk in the pinned worktree: check mode exits 1 and names each link to it with its target.
run_pin g1
[ "$status" -eq 0 ] || fail "pinning the grouped tag before removing a skill's folder failed: $out $err"
mv "$ORDO_STABLE/$flat/one/beta" "$test_root/beta-moved"
run_pin
mv "$test_root/beta-moved" "$ORDO_STABLE/$flat/one/beta"
[ "$status" -eq 1 ] || fail "check mode exited $status with a skill's folder missing in the pinned worktree: $out $err"
for dir in "$d1" "$d2"; do
    expect_line "$err" "pin: $dir/beta links to $ORDO_STABLE/$flat/one/beta, which holds no SKILL.md" \
        "check mode did not name the link to a folder missing in the pinned worktree"
done
run_pin
[ "$status" -eq 0 ] || fail "check mode failed with the skill's folder back in the pinned worktree: $err"
printf 'ok: check mode names a link to a skill folder missing in the pinned worktree\n'

printf 'PASS: pin.sh scratch tests\n'
