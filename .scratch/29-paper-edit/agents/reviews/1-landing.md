# Step 1 landing report

Roadmap entry 29 (paper edit). Plan step 1 of 3: the mode `edit` of `paper`. Next: step 2, the gate's reading of the diff by the user.

## Open items

- Open item H (step 2, kind 5 of `references/self-rule.md`, "The six kinds left open": the user's reading of a page a step writes): the gate. Read the diff of step 1 on main (`git show` of its landing commit): `skills/academic/paper/` (`SKILL.md` `### edit` and the places that name edit, the two scripts and their tests, the draft writer, citation compliance and intake pages, `revision_patch_protocol.md`, `mode_selection_guide.md`), the figures under `docs/figures/academic/paper/` (`edit.svg`, `lifecycle.svg`, `run-folder.svg`), `README.md`, `docs/dev/building.md`, `docs/dev/scripts.md`, `docs/glossary.md`, ADR 0062 and ADR 0043's status line. Approve it, or name what to change; a change you name goes back to step 1 as a fix of the landed step.

## The landing

- Agents before the landing: the builder, the brief-check agent and both reviewers had ended; the runner's agent listing showed none of them running.
- NOT DONE: nothing of step 1.
- Landed on main in the commit that holds this report: `skills/academic/paper/SKILL.md` (5.0.1 to 5.1.0, the mode `edit`), `templates/apply_tex_patch.py` and `templates/anchorize_tex.py` with their tests, `agents/draft_writer_agent.md`, `agents/citation_compliance_agent.md`, `agents/intake_agent.md`, `references/revision_patch_protocol.md`, `references/mode_selection_guide.md`, `README.md`, `docs/dev/building.md`, `docs/dev/scripts.md`, `docs/glossary.md`, `docs/figures/gen_figures.py`, `docs/figures/academic/paper/edit.svg` (new), `lifecycle.svg` and `run-folder.svg`, ADR 0062 and ADR 0043's status line.
- Found: the first review found eight findings (a wrapped gap marker matched exactly, the confined blocks found by a search of the new text, full re-emission offered in edit, the copied exit-3 line, a resumed citation agent against a fresh one per patch, bullets holding two rules, the apply report's figures with two gaps in one paragraph, the `.bib` for a change that adds a citation), all closed in repair round 1. The run over round 1 found four small findings inside the brief, fixed at landing: the definition of the changed blocks and the block-count check moved from the conditional item 7 to item 6 of `### edit`, bullets split to one rule each, the false reason that block ids always stay replaced, and two sentences on a `fill_gap` op's new text corrected in `revision_patch_protocol.md` and `citation_compliance_agent.md`.
- Verification on main: `land.sh` printed `checks: 16 commands passed`, and `checks.sh` printed `checks: 16 commands passed` again after the fixes at landing; `python3 docs/figures/gen_figures.py` left `docs/figures` unchanged.
- No look and no A/B: `look:` and `bench:` are empty.
- Next: step 2, your reading of the diff (Open item H).

## Usage

- Builder a08152f8d9daf8063 (claude-opus-5-5): 316125 tokens, 88 tool uses, 17.9 minutes for the build; 360879 tokens, 22 tool uses, 5.0 minutes for round 1.
- Brief check a25ff50f02078653c (claude-opus-5-5): 242508 tokens, 56 tool uses, 9.6 minutes.
- Reviewer a4450f537e591f342 (claude-opus-5-5): 236847 tokens, 40 tool uses, 7.5 minutes.
- Reviewer over round 1 a9b83a753a38ea88f (claude-sonnet-5-5): 163842 tokens, 38 tool uses, 4.4 minutes.
- The builder's first report did not pass its bar: eight findings went back in round 1. Fixes at landing: four, in `skills/academic/paper/SKILL.md`, `references/revision_patch_protocol.md` and `agents/citation_compliance_agent.md`.

# Step 1 landing report, repair round 2

Roadmap entry 29 (paper edit). Plan step 1 of 3: the mode `edit` of `paper`, repair round 2 (ruling I). Next: step 2, the gate's reading of the diff by the user, with the ruling on Open item J first.

## Open items

- Open item J (kind 3, it changes ADR 0062 Decision 5, which is in force; raised by the run over repair round 2, `agents/reviews/1-refuter.md`, "Repair round 2, refuted", Behaviour 3): which places a change may reach. A `replace_text` op replaces every place its block holds the old text, and that includes the inside of a command's key. Example, made up: `E1: "Doe" => "Roe"` on `See Doe \cite{Doe2020} and Doe.` gives `See Roe \cite{Roe2020} and Roe.`, so the cite key no longer matches the `.bib`; `\label{...}`, `\ref{...}`, a file name, a `%` comment and a `[GAP: ...]` marker are reached the same way. Today only `cite-keys` after the patch shows a broken key, and the compile fix is the only way back.
  - Option (a), recommended: `apply_tex_patch.py` matches `old` only where it does not continue a word (no letter or digit right before or after it when its own first or last character is one), and never inside the braces of a key command (`\cite` and its variants, `\ref`, `\eqref`, `\label`, `\input`, `\include`, `\includegraphics`, `\bibliography`), a `%` comment or a gap marker; `anchorize_tex.py --find` uses the same rule, so the places found and the places replaced agree. Pro: renaming an author or an institute cannot break a key or a reference; `\author{...}` and `\title{...}` stay reachable. Con: one more round of step 1 (the script, `--find`, their tests, ADR 0062 Decision 5, `### edit` item 2); a change meant for a key cannot be made in `edit`.
  - Option (b): the writer reads the places and gives no op to a change whose old text stands inside such a command, naming it in its final message; the script is unchanged. Pro: no script change. Con: the guard rests on the writer's reading, and a block holding the text once in prose and once in a key gets no op at all.
  - Option (c): leave it; `cite-keys` names a broken key after the patch. Pro: nothing to do. Con: a renamed key, label or file name reaches the manuscript, and only a compile fix or a second run repairs it. This is the lazy option.
- Open item H (step 2, kind 5 of `references/self-rule.md`, "The six kinds left open": the user's reading of a page a step writes): the gate. Read the diff of step 1 on main (`git show` of its landing commit): `skills/academic/paper/` (`SKILL.md` `### edit` and the places that name edit, the two scripts and their tests, the draft writer, citation compliance and intake pages, `revision_patch_protocol.md`, `mode_selection_guide.md`), the figures under `docs/figures/academic/paper/` (`edit.svg`, `lifecycle.svg`, `run-folder.svg`), `README.md`, `docs/dev/building.md`, `docs/dev/scripts.md`, `docs/glossary.md`, ADR 0062 and ADR 0043's status line. Approve it, or name what to change; a change you name goes back to step 1 as a fix of the landed step.

## The landing

- Agents before the landing: the builder and the reviewer over round 2 had ended; the runner's agent listing showed none of them running.
- NOT DONE: nothing of the round; Open item J is raised for the places a change may reach.
- Landed on main in the commit that holds this report: `skills/academic/paper/templates/apply_tex_patch.py` with the op kind `replace_text` and its test (R1 to R14, G15), `SKILL.md` `### edit` items 1, 3, 5, 6, 7 and 10 and Steps 12, `agents/draft_writer_agent.md`, `agents/citation_compliance_agent.md`, `references/revision_patch_protocol.md`, `docs/glossary.md`, `docs/figures/gen_figures.py` and `edit.svg`, `docs/dev/building.md`, `docs/dev/scripts.md`, and ADR 0062.
- Changed for `fill_gap` too: an answer whose filled block would hold a blank line, which the script applied before, splitting the block, is now refused with exit 2 (G15).
- Found: the run over round 2 found seven; six were small and inside the brief and are fixed at landing, and one is Open item J. Each disposition is under "Closed, repair round 2" in `agents/reviews/1-refuter.md`.
- Verification on main: `land.sh` printed `checks: 16 commands passed`, and `checks.sh` printed `checks: 16 commands passed` again after the fixes at landing; `python3 docs/figures/gen_figures.py` left `docs/figures` unchanged.
- No look and no A/B: `look:` and `bench:` are empty.
- Next: your ruling on Open item J, then step 2, your reading of the diff (Open item H).

## Usage

- Builder a08152f8d9daf8063 (claude-opus-5-5), round 2: 155402 tokens, 34 tool uses, 9.2 minutes.
- Reviewer over round 2 a6aaa0e49eefaa0d1 (claude-sonnet-5-5): 185423 tokens, 35 tool uses, 5.6 minutes.
- The round's report did not pass its bar: the run over it found seven findings. Fixes at landing: six, in `apply_tex_patch.py`, its test, `SKILL.md` and `agents/draft_writer_agent.md`.

