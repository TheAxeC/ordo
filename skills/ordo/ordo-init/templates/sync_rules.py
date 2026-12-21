#!/usr/bin/env python3
"""Compare a repository's shared-rules block and plan-terms block with their templates and rewrite them on request, or, with --only agents, check that its AGENTS.md links to its CLAUDE.md and create the link on request.

Usage: sync_rules.py <repository root> [--write] [--only glossary|agents] [--glossary <path>]

The shared-rules block is the text of CLAUDE.md between the lines "<!-- ordo:shared-rules begin -->" and "<!-- ordo:shared-rules end -->"; its template is shared-rules.md beside this script. The plan-terms block is the text of the glossary between "<!-- ordo:plan-terms begin -->" and "<!-- ordo:plan-terms end -->"; its template is plan-terms.md beside this script. The glossary is docs/glossary.md in the root, or with --glossary <path> the file at that path, read from the root; <glossary> below stands for docs/glossary.md or for the path as given. The path and the root are resolved through links, and the path must resolve inside the root; an absolute path inside the root is accepted. A marker string is counted wherever it stands, inside a line of prose too. Each block is compared line by line, so a CRLF file whose block holds the template's lines equals it.

The shared-rules block is checked first, then the plan-terms block. --only glossary checks the plan-terms block alone, for a repository with no shared-rules block, and then neither CLAUDE.md nor shared-rules.md is read. --only agents checks AGENTS.md alone, and then no block is read. AGENTS.md is read or written only under --only agents, so a repository that keeps its own AGENTS.md takes the blocks' check and write.

AGENTS.md is the rules file Codex reads, kept as a link to the CLAUDE.md beside it in the root. It is no drift when it is a link that resolves to that CLAUDE.md, whatever its target is written as (CLAUDE.md, ./CLAUDE.md or the file's absolute path). Otherwise it is one finding, printed as one line on stdout with the drift's exit status: AGENTS.md missing beside CLAUDE.md, a file that is not a link, a link to a target that does not exist, or a link to another file. The check needs CLAUDE.md in the root, as the shared-rules block does. Every file is read and every block located before anything is written or printed on stdout, so an error in any file writes nothing. Each file in error prints its own "error:" line, in the order the files are read: shared-rules.md, CLAUDE.md, plan-terms.md, the glossary.

--write replaces the text between the two markers of each block that differs with its template and keeps every byte outside them. --only agents --write creates AGENTS.md as a link whose target is CLAUDE.md when AGENTS.md is missing, and reads it back; it replaces nothing that exists, so an AGENTS.md that is a file, a dangling link or a link to another file is refused. It writes the block with the file's own line ending: CRLF or LF, whichever most of its lines end with, and the first line's ending on a tie. It then reads the file back to check that it holds what was written. CLAUDE.md is written first, and a failed write or read-back of it stops before the glossary is written.

Exit status: 0 when every block checked equals its template (or was just rewritten with --write) and AGENTS.md, under --only agents, links to CLAUDE.md (or was just linked); 1 when a block differs, with the unified diff of each differing block printed under its file's name, or AGENTS.md has a finding; 2 when CLAUDE.md is missing, when CLAUDE.md or the glossary has no single block (a missing glossary included), when a file cannot be read or is not UTF-8, and when --write cannot write a file or the file does not read back as written. The "ok:" and "written:" lines and the diffs go to stdout, the shared-rules block's first; each "error:" line goes to stderr.

The lines on stdout, besides the diffs, which are labelled "CLAUDE.md (shared rules)" or "<glossary> (plan terms)" against "template":
    ok: the shared-rules block equals the template
    ok: the plan-terms block equals the template
    ok: AGENTS.md links to CLAUDE.md
    written: the shared-rules block now equals the template
    written: the plan-terms block now equals the template
    written: AGENTS.md now links to CLAUDE.md
The findings on AGENTS.md, exit 1:
    AGENTS.md is missing beside CLAUDE.md
    AGENTS.md is a file, not a link to CLAUDE.md
    AGENTS.md links to <target>, which does not exist
    AGENTS.md links to <target>, not to CLAUDE.md

The error lines of exit 2. The first two name a block to draft:
    error: CLAUDE.md has no single shared-rules block (<begin marker> ... <end marker>)
    error: <glossary> has no single plan-terms block (<begin marker> ... <end marker>)
The others name a file to fix before the check can run:
    error: no CLAUDE.md in <root>
    error: <path> is not UTF-8 (byte <n>)
    error: cannot read <path>: <reason>
    error: cannot write <path>: <reason>
    error: <path> does not read back as written
    error: <finding on AGENTS.md other than a missing one>; --write replaces nothing, move it away and run again (under --only agents --write)
The usage line, on stderr, also exits 2 and writes nothing: for no root or a second root, for --only with no value, with a value other than glossary or agents, given twice, or written as --only=<value>, and for --glossary with no path, given twice, written as --glossary=<path>, or with a path that resolves outside the root.
"""
import difflib
import os
import sys

SHARED_RULES = {
    "name": "shared-rules",
    "page": "CLAUDE.md",
    "label": "CLAUDE.md (shared rules)",
    "template": "shared-rules.md",
    "begin": "<!-- ordo:shared-rules begin -->",
    "end": "<!-- ordo:shared-rules end -->",
}
PLAN_TERMS = {
    "name": "plan-terms",
    "page": "docs/glossary.md",
    "label": "docs/glossary.md (plan terms)",
    "template": "plan-terms.md",
    "begin": "<!-- ordo:plan-terms begin -->",
    "end": "<!-- ordo:plan-terms end -->",
}


def read(path):
    """The file's text with its line endings as written, or None after an error line on stderr."""
    try:
        with open(path, encoding="utf-8", newline="") as handle:
            return handle.read()
    except UnicodeDecodeError as error:
        print(f"error: {path} is not UTF-8 (byte {error.start})", file=sys.stderr)
    except OSError as error:
        print(f"error: cannot read {path}: {error.strerror}", file=sys.stderr)
    return None


def line_ending(text):
    """The ending most of the text's lines use, CRLF or LF; a tie takes the first line's."""
    crlf = text.count("\r\n")
    lf = text.count("\n") - crlf
    if crlf != lf:
        return "\r\n" if crlf > lf else "\n"
    first_newline = text.find("\n")
    return "\r\n" if first_newline > 0 and text[first_newline - 1] == "\r" else "\n"


def arguments(argv):
    """The root, --write, the value of --only (None without it) and the path of --glossary (None without it), in any order; None when the usage line is due."""
    root = None
    write = False
    only = None
    glossary = None
    rest = list(argv)
    while rest:
        arg = rest.pop(0)
        if arg == "--write":
            write = True
        elif arg == "--only":
            if only is not None or not rest or rest[0] not in ("glossary", "agents"):
                return None
            only = rest.pop(0)
        elif arg == "--glossary":
            if glossary is not None or not rest:
                return None
            glossary = rest.pop(0)
        elif arg.startswith(("--only", "--glossary")) or root is not None:
            return None
        else:
            root = arg
    if root is None:
        return None
    return root, write, only, glossary


def inside(root, path):
    """Whether the path, read from the root, resolves through links to a place inside the root."""
    resolved_root = os.path.realpath(root)
    resolved = os.path.realpath(os.path.join(root, path))
    return os.path.commonpath([resolved_root, resolved]) == resolved_root


def load(root, here, block):
    """The block's path, its file's text, the span between its markers and its template; None after the error line of each file in error."""
    template = read(os.path.join(here, block["template"]))
    path = os.path.join(root, block["page"])
    if block is SHARED_RULES and not os.path.isfile(path):
        print(f"error: no CLAUDE.md in {root}", file=sys.stderr)
        return None
    text = read(path) if os.path.exists(path) else ""
    if text is None:
        return None
    begin, end = block["begin"], block["end"]
    if text.count(begin) != 1 or text.count(end) != 1 or text.index(begin) > text.index(end):
        print(
            f"error: {block['page']} has no single {block['name']} block ({begin} ... {end})",
            file=sys.stderr,
        )
        return None
    if template is None:
        return None
    start = text.index(begin) + len(begin)
    stop = text.index(end)
    return path, text, start, stop, template.replace("\r\n", "\n").strip("\n")


def agents_finding(root):
    """None when AGENTS.md is a link that resolves to the CLAUDE.md beside it, else the finding that says what it is."""
    path = os.path.join(root, "AGENTS.md")
    if not os.path.lexists(path):
        return "AGENTS.md is missing beside CLAUDE.md"
    if not os.path.islink(path):
        return "AGENTS.md is a file, not a link to CLAUDE.md"
    target = os.readlink(path)
    if not os.path.exists(path):
        return f"AGENTS.md links to {target}, which does not exist"
    if os.path.realpath(path) != os.path.realpath(os.path.join(root, "CLAUDE.md")):
        return f"AGENTS.md links to {target}, not to CLAUDE.md"
    return None


def link_agents(root):
    """Creates AGENTS.md as a link to CLAUDE.md and reads it back; False after an error line."""
    path = os.path.join(root, "AGENTS.md")
    try:
        os.symlink("CLAUDE.md", path)
    except OSError as error:
        print(f"error: cannot write {path}: {error.strerror}", file=sys.stderr)
        return False
    if agents_finding(root) is not None:
        print(f"error: {path} does not read back as written", file=sys.stderr)
        return False
    return True


def rewrite(path, text, start, stop, template):
    """Writes the template between the markers and reads the file back; False after an error line."""
    eol = line_ending(text)
    rewritten = text[:start] + eol + template.replace("\n", eol) + eol + text[stop:]
    try:
        with open(path, "w", encoding="utf-8", newline="") as out:
            out.write(rewritten)
    except OSError as error:
        print(f"error: cannot write {path}: {error.strerror}", file=sys.stderr)
        return False
    reread = read(path)
    if reread is None:
        return False
    if reread != rewritten:
        print(f"error: {path} does not read back as written", file=sys.stderr)
        return False
    return True


def main(argv):
    parsed = arguments(argv)
    if parsed is not None and parsed[3] is not None and not inside(parsed[0], parsed[3]):
        parsed = None
    if parsed is None:
        print(__doc__.strip().splitlines()[2], file=sys.stderr)
        return 2
    root, write, only, glossary = parsed
    root = os.path.abspath(root)
    here = os.path.dirname(os.path.realpath(__file__))
    plan_terms = PLAN_TERMS
    if glossary is not None:
        plan_terms = dict(PLAN_TERMS, page=glossary, label=f"{glossary} (plan terms)")
    blocks = {None: [SHARED_RULES, plan_terms], "glossary": [plan_terms], "agents": []}[only]
    loaded = [load(root, here, block) for block in blocks]
    if None in loaded:
        return 2
    agents = only == "agents"
    finding = None
    if agents:
        if not os.path.isfile(os.path.join(root, "CLAUDE.md")):
            print(f"error: no CLAUDE.md in {root}", file=sys.stderr)
            return 2
        finding = agents_finding(root)
        if write and finding is not None and finding != "AGENTS.md is missing beside CLAUDE.md":
            print(f"error: {finding}; --write replaces nothing, move it away and run again", file=sys.stderr)
            return 2
    status = 0
    for block, (path, text, start, stop, template) in zip(blocks, loaded):
        current = text[start:stop].replace("\r\n", "\n").strip("\n")
        if current == template:
            print(f"ok: the {block['name']} block equals the template")
        elif write:
            if not rewrite(path, text, start, stop, template):
                return 2
            print(f"written: the {block['name']} block now equals the template")
        else:
            diff = difflib.unified_diff(
                current.splitlines(), template.splitlines(), block["label"], "template", lineterm=""
            )
            print("\n".join(diff))
            status = 1
    if agents:
        if finding is None:
            print("ok: AGENTS.md links to CLAUDE.md")
        elif write:
            if not link_agents(root):
                return 2
            print("written: AGENTS.md now links to CLAUDE.md")
        else:
            print(finding)
            status = 1
    return status


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
