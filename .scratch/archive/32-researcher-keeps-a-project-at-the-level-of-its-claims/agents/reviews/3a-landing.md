# Landing of step 3a

Roadmap entry 32 (researcher keeps a project at the level of its claims). Plan step 5 of 6: the two small fixes of `researcher` (step 3a). Next: step 4, the closing.

## Open items

None.

## What landed

Everything in the brief is done. Both agents had ended before main was touched. A sketch file inside the project folder no longer makes the folder a project underway. A correction round of the integrity check changes only what its corrections name, one prose review follows the last round of a stage, a proposed wording rests on the cited version of its source, and a missing fact is asked of the user first.

## Checks

`land.sh` printed `checks: 17 commands passed`. After the fixes at landing the 17 commands of the verify list ran again and all passed.

## Fixes at landing, read by no reviewer

1. The version stays 4.0.0, since the plan raises it once (Standards 1).
2. A round that starts from a failure-mode flag gets the same answers (Spec 2).
3. The results check of `/paper revision` does not run in a round (Spec 3).
4. The path of a sketch in a continued interview is recorded where that interview starts (Standards 3).
5. `references/checkpoints.md`, `references/unattended.md`, the two lists of caps in `SKILL.md` and `examples/integrity_failure_recovery.md` say what the check now does (Standards 2, and the builder's point 1).
6. The files of the prose review have names in the run folder, and the user's pick has its row in Stops (the builder's points 2 and 3).
7. ADR 0067, proposed, records the change and supersedes ADR 0052 in its list of differences (Spec 1). It carries out the ruling "The two small fixes".

## Usage

The builder 175998 tokens, 16 tool uses, 2 min 34 s; the reviewer 202318 tokens, 23 tool uses, 2 min 37 s.
