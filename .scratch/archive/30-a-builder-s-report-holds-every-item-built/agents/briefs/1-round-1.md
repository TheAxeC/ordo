# Brief: 1, repair round 1

The findings of the refuter report `.scratch/30-a-builder-s-report-holds-every-item-built/agents/reviews/1-refuter.md`, each with its ruling. Everything of the brief `agents/briefs/1.md` still holds; this round changes only what the rulings say. Rerun the brief's "Verify before you report" after the changes, and write the round's report at `.scratch/30-a-builder-s-report-holds-every-item-built/agents/reviews/1-round-1-report.md` in the shape of the brief's "Report", for the round's changes, with each finding below and what was changed for it, file and line.

## Paths this round adds to the brief's list

- `skills/ordo/ordo-init/SKILL.md`
- `.scratch/30-a-builder-s-report-holds-every-item-built/agents/reviews/1-round-1-report.md`

## Findings and rulings

1. Standards 1, the versions. The skill layout's "Frontmatter" says a plan that changes a skill raises one part of its `metadata.version` once. Ruling: raise the major part of each of the three skills this plan changes, since a builder's report that was reviewed before is now sent back or stopped, and `ordo-init` writes different rules into each repository: `skills/orchestration/plan-orchestration/SKILL.md` line 5 from `9.0.1` to `10.0.0`, `skills/academic/researcher/SKILL.md` line 5 from `2.0.0` to `3.0.0`, `skills/ordo/ordo-init/SKILL.md` line 5 from `6.0.0` to `7.0.0`. Grep the three old values across `README.md`, `docs/` and `skills/` and change any place that names one of these three skills' versions; the report quotes that grep.
2. Standards 2, the stop not drawn in `plan-orchestration.svg`. Ruling: in `docs/figures/gen_figures.py`, `plan_orchestration`, add `Edge("B", "FU", "<label>")` and `Edge("F", "FU", "<label>")`, the label the one the researcher figures use for the same path, "an item still unbuilt after it was sent back". Regenerate with `python3 docs/figures/gen_figures.py` and keep only the SVGs this changes; restore any other with `git show HEAD:<path> > <path>` and name it.
3. Declined to judge, the label "not a round" in the researcher figures, where the researcher skill has no repair rounds. Ruling: in `researcher_research` and `researcher_revision`, the self-loop's label on node "B" becomes "an item unbuilt with no proof: sent back once, not reviewed, not one of the two returns"; the label in `plan_orchestration` stays. Regenerate as in 2.
4. Behaviour 1, the effect on configured repositories. Ruling: the round's report states, under "Every host- or user-visible change", that each repository set up by `/ordo-init` holds a shared-rules block and a plan-terms block that differ from the new templates, so `sync_rules.py` exits 1 for it, and its glossary sync where its verify list runs one, until `/ordo-init` syncs the two blocks. No file changes for this finding.
