# Landing of step 1

Roadmap entry 30, "A builder's report holds every item built". Plan step 1 of 2, the rule written in all eight files. Next: step 2, the closing.

## Open items

- Open item C (2026-12-02), raised at the landing of step 1: the drawing engine `skills/code/handbook/templates/figures.py` places each loop label after the edge labels (`_route` calls `_route_loops(placed)` last) and appends its area to `placed` without testing it against the labels already there, so a loop label can overprint an edge label. It did so in `plan-orchestration.svg`, where the B loop label and the B to FU label overlapped; the landing changed the edge's wording, which moved the label clear, and did not change the engine. The engine is the `handbook` skill's, copied into repositories as `utils/figures.py`, so its fix is outside entry 30's goal. Option (a), recommended: a roadmap entry that places loop labels before edge labels, so `_put_label` moves an edge label clear of them, with the figures of `docs/figures/` regenerated and `handbook`'s `metadata.version` raised. Pro: ends the cause for every figure here and in every repository with the engine. Con: one more entry, and every figure with a loop near an edge label can move. Option (b): no entry; a figure whose labels overprint gets new wording when someone sees it. Pro: no work now. Con: nothing finds the next overprint, as nothing found this one before the review. The lazy option is (b). It is left to the user, not closed under self-rule, since the user asks that no roadmap entry is drafted that the user did not ask for.

## The check of Steps 1

The runner's agent listing showed no agent of this step left: it listed only four peer sessions of other repositories.

## NOT DONE

Nothing of step 1.

## What landed

- Rules 7 and 12 of both change standards, and the two rules after line 6 of `shared-rules.md`, in the ruled words.
- The terms "hand-back" and "send-back" in `plan-terms.md` and `docs/glossary.md`, equal (`sync_rules.py . --only glossary` prints `ok`).
- `plan-orchestration/SKILL.md`: the limit on reasons in the builder's prompt; the send-back in Steps 6 and 8, sent at most once and recorded as `agents/briefs/<step>-send-back.md` or `<step>-round-<n>-send-back.md`; a second unfinished report as the stop "A finding that is the user's"; the Anti-patterns row and the Rules count. The round cap is unchanged.
- `research_builder_agent.md` and `researcher/SKILL.md`: the hand-back only with proof, the send-back in item 7, the Stops row "A builder's report still unfinished", and the send-back left out of "at most twice".
- The three figures with the send-back loop and the edge to the stop.
- `metadata.version`: `plan-orchestration` 10.0.0, `researcher` 3.0.0, `ordo-init` 7.0.0.
- Every repository set up by `/ordo-init` now holds shared-rules and plan-terms blocks that differ from the new templates, so `sync_rules.py` exits 1 there until `/ordo-init` syncs the two blocks.

## What was found

- The builder's first report did not pass its bar. The review found the versions not raised, the stop not drawn in `plan-orchestration.svg`, and the effect on configured repositories not stated; with the researcher label "not a round" these went in repair round 1. Round 1 closed three and handed back two parts with proof, which the run over round 1 reproduced.
- Two fixes at landing in `docs/figures/gen_figures.py`, the three SVGs regenerated: the researcher loop label "an item unbuilt with no proof: sent back once, not reviewed, not a return", which fits the engine's 5 lines; and the label "unbuilt after being sent back" on the five edges to the stop, which places it clear of the loop label. A count of overlapping text lines printed 0 for each of the three SVGs, against 1 for `plan-orchestration.svg` before the fix, and the three renders were read.
- Open item C, above.

## Verification on main

```
checks: 16 commands passed
```

After the cherry-pick and again after the fixes at landing. No look and no A/B: `look:` and `bench:` are empty.

## Usage

- Builder ad7cbca4e8d105df5 (claude-opus-5-5): 206003 tokens, 47 tool uses, 7.5 minutes; round 1: 255259 tokens, 30 tool uses, 4.6 minutes.
- Brief check a68828f1f8f10dfbb (claude-opus-5-5): 141318 tokens, 31 tool uses, 5.4 minutes.
- Reviewer a71ab241d52f5d0a5 (claude-opus-5-5): 196903 tokens, 47 tool uses, 6.3 minutes.
- Reviewer over round 1 a952d76bbd9f17f1f (claude-sonnet-5-5): 110452 tokens, 22 tool uses, 2.7 minutes.

## Next

Step 2, the closing: the cost script, `/roadmap done 30` (its diff for the user's approval), the archive; then the tag v11.4.0 and `utils/pin.sh v11.4.0`, both for the user's approval.
