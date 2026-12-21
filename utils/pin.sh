#!/bin/sh
# Pin the installed Ordo skills and agents to a tag of this repository, or check the pin.
#
# Usage: utils/pin.sh <tag>    check the pinned worktree out at <tag>, link every skill and every Claude Code agent from it and copy every Codex agent from it
#        utils/pin.sh          check that every link points into the pinned worktree and every Codex agent copy matches it; change nothing
#
# The pinned worktree is $ORDO_STABLE (default ~/.local/share/ordo-stable), a detached git
# worktree of this repository. A pinned worktree deleted by hand is created again with git
# worktree add --force: git replaces its stale record and leaves every other worktree's record as
# it is; a locked record is still refused.
# The skill folders are $ORDO_SKILL_DIRS when set, split on spaces and tabs; a value that names no
# folder is refused. Otherwise they are, in this order, ~/.claude/skills, the skills folder of each
# ~/.claude-* folder that holds one (in the order the shell's glob gives; a ~/.claude-*/skills that
# is not a folder, a file or a broken link, is ignored), $CLAUDE_CONFIG_DIR/skills when that
# variable is set, and ~/.agents/skills, the folder Codex reads skills from, which pin mode creates
# when it is missing like any skill folder. A folder named twice is one folder, linked once and named once: two entries are
# one when their paths are equal with trailing slashes removed or, when both exist, when their
# resolved paths are equal. Each entry of a skill folder stays a link into the pinned worktree; no
# folder is linked to another. The default folders are read one per line, so a home folder holding a
# space needs nothing. Every skill folder must be an absolute path, or the run is refused before
# anything changes. The summary line names the folders joined by ", ".
# A skill is a folder that holds SKILL.md, in one of three layouts of the tag: grouped, a folder
# skills/<group>/<name>; flat, a folder skills/<name>; and top level, a folder <name>, as in v1.0.0.
# A tag may hold skills in the grouped and the flat layout at once. The top level is read only when
# skills/ holds no skill. A SKILL.md anywhere else in the tag is no skill. A skill is named by the
# folder that holds its SKILL.md, and its link is <skill folder>/<name>, pointing at that folder in
# the pinned worktree, whatever its group. The skills of the pinned worktree are read from the
# commit it is checked out at. A link into the pinned worktree at a skill's place in another layout
# is replaced on a pin by the link to the skill's folder in the tag.
# Check mode reports every link into the live clone, once each, every entry of a skill of the pinned
# worktree that does not link to that skill's folder there, every such entry that links to that
# folder while the folder holds no SKILL.md on disk, and every link into the pinned worktree under a
# name that is no skill of it and to a folder that holds no SKILL.md. Pin mode refuses, before
# anything changes, a tag that holds two skills of one name, with a line that names both folders, a
# link into the live clone for a skill the tag lacks, a skill folder entry that is a real directory,
# and a link to anywhere outside Ordo; each is left as it is. It replaces a link into the live clone
# for a skill the tag holds and prints a line for each, and removes a link into the pinned worktree
# whose skill the tag lacks and prints a line for each.
# An entry of a skill folder that is no skill of the tag, a real folder or a link to anywhere
# else, is left as it is. With ORDO_SKILL_DIRS set, ~/.agents/skills is a skill folder only when
# the variable names it.
# The agent folders are the agents folder beside a skill folder (the skill folder's parent followed
# by /agents): beside each folder of $ORDO_SKILL_DIRS, or, without it, beside each default skill
# folder found, which are ~/.claude/skills, each ~/.claude-*/skills that is a folder and
# $CLAUDE_CONFIG_DIR/skills; ~/.agents/skills has no agents folder beside it, and ~/.agents/agents
# is never created. They are built before a skill folder named twice is removed from the
# list, so a config folder whose skills folder is a link to another keeps its own agents folder;
# a ~/.claude-* folder with no skills folder gets none. Agent folders with the same path, trailing
# slashes removed, or, when both exist, the same resolved path are one folder, linked once and
# named once. Pin mode creates an agent folder that does not exist; check mode does not.
# An agent is a file agents/<name>.md directly in the tag's agents/ folder, named by its file name
# without .md; a file not ending .md, a file whose name starts with a dot and anything in a
# subfolder is not an agent, and a tag with no agents/ folder has no agents. In an agent folder,
# the entry <name>.md is the entry of the agent <name>; an entry not ending .md is no agent's.
# Pin mode refuses, before anything changes, an agent folder that is also a skill folder of the
# run (the same path with every trailing slash stripped or, when both exist, the same physical
# path), an agent folder path that exists and is not a folder, an entry for an agent of the tag that
# is not a link or is a link to anywhere outside Ordo, and a link into the live clone for an agent
# the tag lacks; each is left as it is. It then links <folder>/<name>.md to <pinned worktree>/agents/<name>.md for
# every agent of the tag, replaces a link into the live clone and prints a line for each, and
# removes a link into the pinned worktree whose agent the tag lacks and prints a line for each. Every other entry of an agent folder, a user's own file or
# a link to anywhere else, is left as it is.
# Check mode, and the check after linking, report an agent of the pinned worktree not linked from
# an agent folder, every link into the live clone, and every link into the pinned worktree whose
# agent the pinned worktree lacks.
# The Codex agent folder is $CODEX_HOME/agents when CODEX_HOME is set, its trailing slashes
# removed, and ~/.codex/agents otherwise. A CODEX_HOME that is not an absolute path is refused, in
# both modes, before anything changes. A Codex agent is a file agents/codex/<name>.toml directly in
# that folder of the tag, named by its file name without .toml; a file of agents/codex/ is no agent
# of the Claude Code agent folders, and a tag with no agents/codex/ has no Codex agent. The entry of
# the Codex agent <name> in the Codex agent folder is <name>.toml, a copy and not a link, since
# Codex does not start an agent from a linked file. The copy is a regular file holding the marker
# line of <name>, followed by the bytes of <pinned worktree>/agents/codex/<name>.toml unchanged:
#   # Copied by utils/pin.sh of Ordo from agents/codex/<name>.toml of the pinned worktree; pin.sh rewrites it on every pin.
# An Ordo copy of <name> is a regular file <name>.toml whose first line is the marker line of
# <name>; a file whose marker line names another agent, such as a user's agent made from a copy and
# saved under another name, is a user's file.
# Pin mode creates the Codex agent folder when it is missing and the tag holds agents/codex/, and
# leaves it as it is, missing or not, for a tag with none; an existing folder is worked as below
# for a tag with none too. Pin mode refuses there, before anything changes, what it refuses in an
# agent folder, except that an entry for a Codex agent of the tag that is neither a link nor an
# Ordo copy, a user's file or a folder, is refused as not a copy Ordo made. It then writes the copy
# of each Codex agent of the tag on every pin, into the temporary file .<name>.toml.pin-tmp of the
# folder, moved over the entry with mv -f after a link at the entry is removed; a failed write
# removes the temporary file and leaves the entry to the check after the pin. The copy replaces an
# Ordo copy and a link into the pinned worktree with no line printed, and a link into the live
# clone with a line printed. Pin mode removes an Ordo copy and a link into the pinned worktree
# whose Codex agent the tag lacks and prints a line for each. Every other entry of the folder, a
# user's own file included, is left as it is.
# Check mode, and the check after the pin, report in the Codex agent folder each Codex agent of
# the pinned worktree whose entry is missing, is a link, or is a regular file that is not its
# marker line followed by its file, compared byte for byte with cmp; each Ordo copy and each link
# into the pinned worktree whose Codex agent the pinned worktree lacks; and every link into the
# live clone.
# Each mode prints two summary lines after the skills line: pinned: <m> agents linked in: <agent
# folders>, the folders joined by ", ", and pinned: <k> Codex agents copied into: <Codex agent
# folder>.
# Every refusal and every failed check prints a line starting "pin: " on stderr and exits 1; a run
# that pins, or a check that passes, exits 0.

set -u

fail() {
    printf 'pin: %s\n' "$1" >&2
    exit 1
}

repo=$(CDPATH= cd "$(dirname "$0")/.." && pwd -P)
stable=${ORDO_STABLE:-$HOME/.local/share/ordo-stable}
nl='
'
# Succeeds when the folders $1 and $2 are one folder: the same path with every trailing slash
# stripped, as the agent folders are built, or, when both exist, the same physical path.
same_folder() {
    same_one=$(printf '%s\n' "$1" | sed 's#//*$##')
    same_two=$(printf '%s\n' "$2" | sed 's#//*$##')
    [ "$same_one" = "$same_two" ] && return 0
    same_one=$(CDPATH= cd -P "$1" 2>/dev/null && pwd -P) || return 1
    same_two=$(CDPATH= cd -P "$2" 2>/dev/null && pwd -P) || return 1
    [ "$same_one" = "$same_two" ]
}

# Appends the folder $1 to skill_dirs unless skill_dirs already holds that folder.
add_skill_dir() {
    while IFS= read -r known <&4; do
        same_folder "$known" "$1" && return 0
    done 4<<EOF
$skill_dirs
EOF
    skill_dirs=$skill_dirs$nl$1
}

# The skill folders, one per line, and the default skill folders as found.
default_dirs=
if [ -n "${ORDO_SKILL_DIRS:-}" ]; then
    skill_dirs=$(printf '%s\n' "$ORDO_SKILL_DIRS" | tr ' \t' '\n\n' | sed '/^$/d')
    [ -n "$skill_dirs" ] || fail "ORDO_SKILL_DIRS names no folder"
else
    # Every default skill folder as found, before a folder named twice is removed: the agent folders
    # are built from this list, so a config folder whose skills folder is another folder's link
    # keeps its own agents folder.
    default_dirs="$HOME/.claude/skills"
    for dir in "$HOME"/.claude-*/skills; do
        [ -d "$dir" ] || continue
        default_dirs=$default_dirs$nl$dir
    done
    [ -z "${CLAUDE_CONFIG_DIR:-}" ] ||
        default_dirs=$default_dirs$nl$(printf '%s\n' "$CLAUDE_CONFIG_DIR" | sed 's#//*$##')/skills
    skill_dirs=$HOME/.claude/skills
    while IFS= read -r dir <&3; do
        add_skill_dir "$dir"
    done 3<<EOF
$default_dirs
EOF
    # The folder Codex reads skills from; it has no agents folder beside it, so it is not in $default_dirs.
    add_skill_dir "$HOME/.agents/skills"
fi
# The Codex agent folder: $CODEX_HOME/agents, or ~/.codex/agents.
if [ -n "${CODEX_HOME:-}" ]; then
    case "$CODEX_HOME" in
        /*) ;;
        *) fail "CODEX_HOME '$CODEX_HOME' is not an absolute path" ;;
    esac
    codex_dir=$(printf '%s\n' "$CODEX_HOME" | sed 's#//*$##')/agents
else
    codex_dir=$HOME/.codex/agents
fi
while IFS= read -r dir <&3; do
    case "$dir" in
        /*) ;;
        *) fail "'$dir' is not an absolute path" ;;
    esac
done 3<<EOF
$skill_dirs
EOF
# The folders as the summary line names them.
shown_dirs=$(printf '%s\n' "$skill_dirs" | awk 'NR > 1 { printf ", " } { printf "%s", $0 }')
# The agent folders, one per line: the agents folder beside each folder of $agent_sources, each
# folder once. $agent_sources is $ORDO_SKILL_DIRS, or every default skill folder found.
agent_sources=${default_dirs:-$skill_dirs}
agent_dirs=
add_agent_dir() {
    while IFS= read -r known <&4; do
        [ -n "$known" ] || continue
        same_folder "$known" "$1" && return 0
    done 4<<EOF
$agent_dirs
EOF
    agent_dirs=${agent_dirs:+$agent_dirs$nl}$1
}
while IFS= read -r dir <&3; do
    add_agent_dir "$(printf '%s\n' "$dir" | sed 's#//*$##; s#/[^/]*$##')/agents"
done 3<<EOF
$agent_sources
EOF
shown_agent_dirs=$(printf '%s\n' "$agent_dirs" | awk 'NR > 1 { printf ", " } { printf "%s", $0 }')

# Reads the files of a commit, one path per line, and prints the folder of each skill, one per line,
# as a path from the root: skills/<group>/<name> and skills/<name>, or <name> at the top level when
# skills/ holds no skill.
skill_paths() {
    paths_files=$(cat)
    paths_found=$(printf '%s\n' "$paths_files" | sed -n \
        -e 's#^\(skills/[^/]*/[^/]*\)/SKILL\.md$#\1#p' -e 's#^\(skills/[^/]*\)/SKILL\.md$#\1#p')
    [ -n "$paths_found" ] ||
        paths_found=$(printf '%s\n' "$paths_files" | sed -n 's#^\([^/]*\)/SKILL\.md$#\1#p')
    [ -z "$paths_found" ] || printf '%s\n' "$paths_found"
}

# Prints the folder of each skill of the commit the pinned worktree is checked out at.
stable_skill_paths() {
    git -C "$stable" ls-tree -r --name-only HEAD | skill_paths
}

# Prints the name of each skill of the list of skill folders $1, one per line.
skill_names() {
    printf '%s\n' "$1" | sed '/^$/d; s#.*/##'
}

# The agents of a checkout $1 in its folder $2 with the extension $3, one per line: each file
# $2/<name>$3 directly in that folder, <name> not starting with a dot. The Claude Code agents are
# agents/<name>.md, the Codex agents agents/codex/<name>.toml.
agents_of() {
    for entry in "$1/$2"/*"$3"; do
        [ -f "$entry" ] || continue
        basename "$entry" "$3"
    done
}

# Prints the agent an agent folder entry $1 is named for: its file name without the extension $2,
# or nothing when the name does not end in $2 after at least one character.
agent_name() {
    agent_base=${1##*/}
    case "$agent_base" in
        ?*"$2") printf '%s' "${agent_base%"$2"}" ;;
    esac
}

# Succeeds when the list $1, one name per line, holds the name $2; an empty name is in no list.
in_list() {
    [ -n "$2" ] || return 1
    case "$nl$1$nl" in
        *"$nl$2$nl"*) return 0 ;;
    esac
    return 1
}

# Prints the marker line of the copy of the file $1, a path from the root of the pinned worktree.
copy_marker() {
    printf '# Copied by utils/pin.sh of Ordo from %s of the pinned worktree; pin.sh rewrites it on every pin.\n' "$1"
}

# Succeeds when $1 is an Ordo copy of the file $2, a path from the root of the pinned worktree: a
# regular file, not a link, whose first line is the marker line of $2. The marker names the agent,
# so a user's file made from a copy and saved under another name is no Ordo copy.
is_copy() {
    [ -f "$1" ] && [ ! -L "$1" ] || return 1
    [ "$(sed -n 1p "$1" 2>/dev/null)" = "$(copy_marker "$2")" ]
}

# Adds to $problems one line per problem of the agent folders $1, one per line, for the agents $2 of
# the pinned worktree, each a file <name>$3 in its folder $4, installed in the form $5: link for the
# Claude Code agent folders, copy for the Codex agent folder. A link problem is an agent not linked
# from a folder. A copy problem is an agent whose entry is not a regular file holding its marker
# line followed by its file, compared byte for byte, and an Ordo copy whose agent it lacks. Both
# forms report a link into the live clone and a link into the pinned worktree whose agent it lacks.
# The folder loops read the folders on descriptor 3 and the agents on 4.
check_agent_entries() {
    while IFS= read -r agent <&4; do
        [ -n "$agent" ] || continue
        while IFS= read -r dir <&3; do
            if [ "$5" = copy ]; then
                [ -f "$dir/$agent$3" ] && [ ! -L "$dir/$agent$3" ] &&
                    copy_marker "$4/$agent$3" | cat - "$stable/$4/$agent$3" | cmp -s - "$dir/$agent$3" &&
                    continue
                printf 'pin: %s/%s%s is not a copy of %s/%s/%s%s\n' \
                    "$dir" "$agent" "$3" "$stable" "$4" "$agent" "$3" >&2
                problems=$((problems + 1))
                continue
            fi
            target=$(readlink "$dir/$agent$3" 2>/dev/null) || target=""
            [ "$target" = "$stable/$4/$agent$3" ] && continue
            # A link into the live clone is reported by the loop below.
            case "$target" in
                "$stable"/*) ;;
                "$repo"/*) continue ;;
            esac
            printf 'pin: %s/%s%s does not link to %s/%s/%s%s\n' \
                "$dir" "$agent" "$3" "$stable" "$4" "$agent" "$3" >&2
            problems=$((problems + 1))
        done 3<<EOF
$1
EOF
    done 4<<EOF
$2
EOF
    while IFS= read -r dir <&3; do
        for link in "$dir"/*; do
            if [ ! -L "$link" ]; then
                [ "$5" = copy ] || continue
                agent=$(agent_name "$link" "$3")
                [ -n "$agent" ] && ! in_list "$2" "$agent" && is_copy "$link" "$4/$agent$3" ||
                    continue
                printf 'pin: %s is a copy of a Codex agent the pinned tag does not have\n' "$link" >&2
                problems=$((problems + 1))
                continue
            fi
            target=$(readlink "$link")
            case "$target" in
                "$stable"/*)
                    in_list "$2" "$(agent_name "$link" "$3")" || {
                        printf 'pin: %s links to %s, which the pinned tag does not have\n' \
                            "$link" "$target" >&2
                        problems=$((problems + 1))
                    }
                    ;;
                "$repo"/*)
                    printf 'pin: %s links to %s, in the live clone %s\n' \
                        "$link" "$target" "$repo" >&2
                    problems=$((problems + 1))
                    ;;
            esac
        done
    done 3<<EOF
$1
EOF
}

# Prints one line per problem and returns the count through the exit status (capped at 1).
# The folder loops read $skill_dirs one line at a time on descriptor 3, so no path is split.
check_links() {
    problems=0
    stable_paths=$(stable_skill_paths)
    stable_skills=$(skill_names "$stable_paths")
    for path in $stable_paths; do
        skill=${path##*/}
        while IFS= read -r dir <&3; do
            target=$(readlink "$dir/$skill" 2>/dev/null) || target=""
            if [ "$target" = "$stable/$path" ]; then
                [ -f "$target/SKILL.md" ] && continue
                printf 'pin: %s/%s links to %s, which holds no SKILL.md\n' \
                    "$dir" "$skill" "$target" >&2
                problems=$((problems + 1))
                continue
            fi
            # A link into the live clone is reported by the loop below.
            case "$target" in
                "$stable"/*) ;;
                "$repo"/*) continue ;;
            esac
            printf 'pin: %s/%s does not link to %s/%s\n' "$dir" "$skill" "$stable" "$path" >&2
            problems=$((problems + 1))
        done 3<<EOF
$skill_dirs
EOF
    done
    while IFS= read -r dir <&3; do
        for link in "$dir"/*; do
            [ -L "$link" ] || continue
            target=$(readlink "$link")
            case "$target" in
                "$stable"/*)
                    # An entry named for a skill of the pinned worktree is judged by the loop above.
                    [ -f "$target/SKILL.md" ] || in_list "$stable_skills" "${link##*/}" || {
                        printf 'pin: %s links to %s, which the pinned tag does not have\n' \
                            "$link" "$target" >&2
                        problems=$((problems + 1))
                    }
                    ;;
                "$repo"/*)
                    printf 'pin: %s links to %s, in the live clone %s\n' \
                        "$link" "$target" "$repo" >&2
                    problems=$((problems + 1))
                    ;;
            esac
        done
    done 3<<EOF
$skill_dirs
EOF
    check_agent_entries "$agent_dirs" "$(agents_of "$stable" agents .md)" .md agents link
    check_agent_entries "$codex_dir" "$(agents_of "$stable" agents/codex .toml)" .toml agents/codex copy
    [ "$problems" -eq 0 ]
}

# Prints the agents summary line and the Codex agents summary line, which follow the skills summary
# line in both modes.
print_agents_line() {
    printf 'pinned: %s agents linked in: %s\n' \
        "$(agents_of "$stable" agents .md | wc -l | tr -d ' ')" "$shown_agent_dirs"
    printf 'pinned: %s Codex agents copied into: %s\n' \
        "$(agents_of "$stable" agents/codex .toml | wc -l | tr -d ' ')" "$codex_dir"
}

if [ $# -eq 0 ]; then
    [ -d "$stable" ] || fail "no pinned worktree at $stable; run utils/pin.sh <tag>"
    stable=$(CDPATH= cd "$stable" && pwd -P)
    pinned=$(git -C "$stable" describe --tags --exact-match 2>/dev/null) ||
        pinned=$(git -C "$stable" rev-parse --short HEAD)
    check_links || fail "the links and the copies do not match the pin at $pinned"
    printf 'pinned: %s, %s skills linked in: %s\n' \
        "$pinned" "$(stable_skill_paths | wc -l | tr -d ' ')" "$shown_dirs"
    print_agents_line
    exit 0
fi

tag=$1
git -C "$repo" rev-parse -q --verify "refs/tags/$tag^{commit}" >/dev/null ||
    fail "no tag $tag in $repo"
tag_files=$(git -C "$repo" ls-tree -r --name-only "$tag")
tag_paths=$(printf '%s\n' "$tag_files" | skill_paths)
[ -n "$tag_paths" ] || fail "tag $tag holds no skill"
tag_skills=$(skill_names "$tag_paths")
# A skill name the tag holds twice is refused, with the first two folders of that name.
doubled=$(printf '%s\n' "$tag_skills" | sort | uniq -d | sed -n 1p)
[ -z "$doubled" ] || fail "tag $tag holds the skill $doubled twice, in $(
    printf '%s\n' "$tag_paths" | awk -F/ -v name="$doubled" '$NF == name' |
        sed -n '1p; 2p' | awk 'NR > 1 { printf " and " } { printf "%s", $0 }')"
tag_agents=$(printf '%s\n' "$tag_files" | sed -n 's#^agents/\([^/.][^/]*\)\.md$#\1#p')
tag_codex_agents=$(printf '%s\n' "$tag_files" | sed -n 's#^agents/codex/\([^/.][^/]*\)\.toml$#\1#p')

# Succeeds when the tag holds the skill named $1.
tag_holds() {
    case "$nl$tag_skills$nl" in
        *"$nl$1$nl"*) return 0 ;;
    esac
    return 1
}

# Refuses, for the agent folders $1, one per line, and the agents $2 of the tag, each a file
# <name>$3 in its folder $4, installed in the form $5, link or copy: a folder that is also a skill
# folder of the run, a folder path that exists and is not a folder, an entry for an agent of the
# tag that links outside Ordo, and a link into the live clone for an agent the tag lacks. An entry
# for an agent of the tag that is not a link is refused in the link form, and in the copy form
# unless it is an Ordo copy. The loops read the folders on descriptor 3 and the other lists on 4.
refuse_agent_entries() {
    while IFS= read -r agent_dir <&3; do
        while IFS= read -r dir <&4; do
            same_folder "$dir" "$agent_dir" && fail "$agent_dir is both a skill folder and an agent folder"
        done 4<<EOF
$skill_dirs
EOF
        if [ -e "$agent_dir" ] || [ -L "$agent_dir" ]; then
            [ -d "$agent_dir" ] || fail "$agent_dir is not a folder; move it away and run again"
        fi
        while IFS= read -r agent <&4; do
            [ -n "$agent" ] || continue
            entry=$agent_dir/$agent$3
            if [ -L "$entry" ]; then
                target=$(readlink "$entry")
                case "$target" in
                    "$stable"/*|"$repo"/*) ;;
                    *) fail "$entry links to $target, outside Ordo; move it away and run again" ;;
                esac
            elif [ "$5" = copy ]; then
                [ -e "$entry" ] && ! is_copy "$entry" "$4/$agent$3" &&
                    fail "$entry is not a copy Ordo made; move it away and run again"
            elif [ -e "$entry" ]; then
                fail "$entry is not a link; move it away and run again"
            fi
        done 4<<EOF
$2
EOF
        for link in "$agent_dir"/*; do
            [ -L "$link" ] || continue
            case "$(readlink "$link")" in
                "$stable"/*) continue ;;
                "$repo"/*) ;;
                *) continue ;;
            esac
            in_list "$2" "$(agent_name "$link" "$3")" ||
                fail "$link links into the live clone $repo; move it away or pin a tag that holds it"
        done
    done 3<<EOF
$1
EOF
}

# Every refusal happens here, before the worktree or a link changes.
if [ -e "$stable" ]; then
    toplevel=$(git -C "$stable" rev-parse --show-toplevel 2>/dev/null) || toplevel=""
    [ "$toplevel" = "$(CDPATH= cd "$stable" && pwd -P)" ] ||
        fail "$stable exists and is not a git worktree"
    [ -z "$(git -C "$stable" status --porcelain)" ] ||
        fail "$stable has local changes; the pinned worktree is never edited"
    stable=$(CDPATH= cd "$stable" && pwd -P)
fi
refuse_agent_entries "$agent_dirs" "$tag_agents" .md agents link
refuse_agent_entries "$codex_dir" "$tag_codex_agents" .toml agents/codex copy
while IFS= read -r dir <&3; do
    for skill in $tag_skills; do
        [ -e "$dir/$skill" ] || [ -L "$dir/$skill" ] || continue
        [ -L "$dir/$skill" ] || fail "$dir/$skill is a real directory; move it away and run again"
        target=$(readlink "$dir/$skill")
        case "$target" in
            "$stable"/*|"$repo"/*) ;;
            *) fail "$dir/$skill links to $target, outside Ordo; move it away and run again" ;;
        esac
    done
    for link in "$dir"/*; do
        [ -L "$link" ] || continue
        case "$(readlink "$link")" in
            "$stable"/*) continue ;;
            "$repo"/*) ;;
            *) continue ;;
        esac
        tag_holds "$(basename "$link")" ||
            fail "$link links into the live clone $repo; move it away or pin a tag that holds it"
    done
done 3<<EOF
$skill_dirs
EOF

# Installs, in each agent folder of $1, one per line, the entry <folder>/<name>$3 of each agent
# <name> of the list $2 from <pinned worktree>/$4/<name>$3, in the form $5: link makes the entry a
# link to that file; copy writes the marker line and the file's bytes into <folder>/.<name>$3.pin-tmp
# and moves it over the entry with mv -f, a link at the entry removed first, so no copy is left
# half written and none lands in a folder a link points at; a failed write removes the temporary
# file and leaves the entry to the check after the pin. Creates the folder unless $6 is "keep",
# when a missing folder is skipped. Replaces a link into the live clone and prints a line for each.
# Removes a link into the pinned worktree whose agent the list lacks, and in the copy form an Ordo
# copy whose agent the list lacks, and prints a line for each. The loops read the folders on
# descriptor 3 and the agents on 4.
install_agents() {
    while IFS= read -r agent_dir <&3; do
        if [ "${6:-}" = keep ]; then
            [ -d "$agent_dir" ] || continue
        else
            mkdir -p "$agent_dir"
        fi
        while IFS= read -r agent <&4; do
            [ -n "$agent" ] || continue
            entry=$agent_dir/$agent$3
            old=$(readlink "$entry" 2>/dev/null) || old=""
            if [ "$5" = copy ]; then
                temporary=$agent_dir/.$agent$3.pin-tmp
                # A link at the entry is removed first: mv -f onto a link to a folder would move
                # the temporary file into that folder.
                copy_marker "$4/$agent$3" | cat - "$stable/$4/$agent$3" >"$temporary" &&
                    { [ ! -L "$entry" ] || rm "$entry"; } &&
                    mv -f "$temporary" "$entry" || {
                    rm -f "$temporary"
                    continue
                }
            else
                ln -sfn "$stable/$4/$agent$3" "$entry" || continue
            fi
            case "$old" in
                "$stable"/*) ;;
                "$repo"/*)
                    printf 'pin: replaced %s, which linked into the live clone %s\n' "$entry" "$repo"
                    ;;
            esac
        done 4<<EOF
$2
EOF
        for entry in "$agent_dir"/*; do
            agent=$(agent_name "$entry" "$3")
            in_list "$2" "$agent" && continue
            if [ -L "$entry" ]; then
                case "$(readlink "$entry")" in
                    "$stable"/*) ;;
                    *) continue ;;
                esac
            else
                [ "$5" = copy ] && [ -n "$agent" ] && is_copy "$entry" "$4/$agent$3" || continue
            fi
            rm "$entry" || continue
            printf 'pin: removed %s, which the tag %s does not hold\n' "$entry" "$tag"
        done
    done 3<<EOF
$1
EOF
}

if [ -e "$stable" ]; then
    git -C "$stable" checkout -q --detach "$tag" || fail "could not check $stable out at $tag"
else
    mkdir -p "$(dirname "$stable")"
    # A pinned worktree deleted by hand is still registered; --force lets git replace that record.
    git -C "$repo" worktree add -q --force --detach "$stable" "$tag" ||
        fail "could not create the worktree $stable at $tag"
    stable=$(CDPATH= cd "$stable" && pwd -P)
fi

while IFS= read -r dir <&3; do
    mkdir -p "$dir"
    for path in $tag_paths; do
        skill=${path##*/}
        old=$(readlink "$dir/$skill" 2>/dev/null) || old=""
        ln -sfn "$stable/$path" "$dir/$skill" || continue
        case "$old" in
            "$stable"/*) ;;
            "$repo"/*)
                printf 'pin: replaced %s, which linked into the live clone %s\n' \
                    "$dir/$skill" "$repo"
                ;;
        esac
    done
    for link in "$dir"/*; do
        [ -L "$link" ] || continue
        tag_holds "$(basename "$link")" && continue
        case "$(readlink "$link")" in
            "$stable"/*)
                rm "$link" || continue
                printf 'pin: removed %s, which the tag %s does not hold\n' "$link" "$tag"
                ;;
        esac
    done
done 3<<EOF
$skill_dirs
EOF
install_agents "$agent_dirs" "$tag_agents" .md agents link
# The Codex agent folder is created only when the tag holds agents/codex/.
if printf '%s\n' "$tag_files" | grep -q '^agents/codex/'; then
    install_agents "$codex_dir" "$tag_codex_agents" .toml agents/codex copy
else
    install_agents "$codex_dir" "$tag_codex_agents" .toml agents/codex copy keep
fi

check_links || fail "the links and the copies do not match the pin after linking and copying"
printf 'pinned: %s (%s), %s skills linked in: %s\n' \
    "$tag" "$(git -C "$stable" rev-parse --short HEAD)" \
    "$(stable_skill_paths | wc -l | tr -d ' ')" "$shown_dirs"
print_agents_line
