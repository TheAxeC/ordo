# Step 2 brief check (on main at 544d1d75)

**Findings that matter most, in order:**
- 5.1: gate run 7 can go past the stop it must show.
- 6.1: a dataset cause is an unruled target change and an uncounted loop.
- 6.2: a job that never starts is polled forever.
- 5.2: the level judge is handed the session's own opinion.
- 6.3: "no targets" and the approval contradict each other.
- 4.1: case 16 counts the checks wrong.
- 1.1: version 4.1.0 breaks the version rule.
- 6.4: revision-run caps against requirements 24, 34 and 35.
- 7.1 to 7.3: ADRs 0053, 0054, 0055 and paper's records.
- 6.5: the stretch from results to draft has no resume and no early refusal.

"Req" is a requirement of the brief.

## 1. Names

Commands: `grep -rnE "either setting|automatic setting|manual setting"`, `grep -rnE "manual or automatic|[Ww]ait for (the )?user|waits? for the user|polls|Polling"`, `grep -rnE "two kinds of run" skills docs README.md`, `grep -rn "Constraints and limits" skills docs README.md -l`, each also read outside the listed paths.

- New names (`unattended.md`, "The approval of an unattended run", "A limit reached", "A fact only the user has", `### The unattended run`): no hit on the tree. "unattended" outside `skills/academic/` means the plan loop or is entry 32, and stays true.
- "The two kinds of run": `level_judge_agent.md:12`, cited at `docs/glossary.md:169`. Req 16 adds a third kind. Both are in the paths, but the brief does not name the glossary citation.
- `docs/adr/0057-*.md` names `## Constraints and limits`: stays true.
- Pages outside the paths that state a user confirmation: `references/external_review_protocol.md:45,131`, `references/compliance_checkpoint_protocol.md:63`, `examples/full_pipeline_example.md`, `examples/mid_entry_example.md`. The catch-all sentence under "Paths this step writes" covers them.

Findings:
1. **The version is wrong (req 41, check 4).** `git show 544d1d75 -- skills/academic/researcher/SKILL.md | grep version` prints `- version: "3.1.0"` and `+ version: "4.0.0"`: step 1 of this plan already raised it. `docs/dev/skill-layout.md`, "Frontmatter": "A plan that changes a skill raises one part of its `metadata.version` once". It stays `4.0.0`.
2. **Check 5's grep misses lines the setting makes false.** It does not match:
   - `SKILL.md:314` ("manual or automatic") and `:926` ("The checkpoints wait for the user")
   - `references/project_layout.md:44` ("the setting (manual or automatic)")
   - `agents/pipeline_orchestrator_agent.md:108`
   - the eight "Wait for user confirmation" rows of `references/pipeline_state_machine.md:146-164`

   Add `manual or automatic|[Ww]ait for (the )?user`. Req 37's "the grep above" has the same gap.
3. Req 4 widens the setting to `manuscript`, `integrity` and `revision`, so the glossary entry name "setting, of `research`" becomes too narrow. "Authority to pivot" also uses "authority", which the glossary defines as a step line's tags. The brief should say how each is handled.

## 2. The step line

- Unattended through `idea`: req 4, 16. `research`: 8 to 19. `full`: 19, 39. `revision` and `manuscript`: 20 to 27.
- List of choices: 31, 32. Claim beside target: 33 to 36. Built on step 1's stops: 37, 38. Table of every stop: 38.
- D12: 33, 35, 36. D13: approval 5, 6; end at results 5, 19; dataset 8; polling 9; limits 10; pivot 16; routine confirmations 26; checkpoints 20; review requests 21; correction rounds 22; stops 10, 13, 22, 29; list 31, 32; submits nothing 28.
- ADR 0066's Decision: each bullet has a requirement.

Findings:
1. "Takes the recommended answer at each routine confirmation" has a requirement for the paper's skills (26) and none for `researcher`'s own: "An unfinished run", "The run's configuration" once an approval stands, "The parsed comments" of `manuscript` item 7, "The record of the experiments", "A run that fails" for an agent of `research`. Req 38 makes the builder fill those rows with no rule.
2. The cap of two pivots (req 16) is not in D13. Req 5 shows the authority as "yes or no" only, so the user approves without seeing the cap.
3. Req 25 and req 35 disagree on D12's and D13's stop for a comment below a target: see 5.1.

## 3. Premises

All rerun; each matches the brief.
- `wc -l`: 1083. Description and version: `1015 4.0.0`.
- `grep -rniE unattended skills/academic`: nothing.
- Stops rows, header and rule line taken off: `paper` 28, `paper-review-panel` 11. The last 14 rows of `researcher` are the refusals.
- `slurm.md:26-27`: only when asked, every 10 minutes, 36 polls.
- The `grep -rln` for confirmations lists the four named pages, and also `SKILL.md`, `project_layout.md` and two examples.
- `gen_figures.py`, run on a `git archive` copy: exit 0, `diff -rq docs` empty.
- ADR quotes: present as quoted.

Findings:
1. Req 4 says `integrity` "has it asked at the start in the same way", as if it had no "The run's configuration". `SKILL.md`, "Steps": "Steps 1 to 6 run in order for `integrity`, `manuscript` and `revision`". It already reaches that stop.
2. "ADR 0054 ... stands for a call by the user" is not what the record or ADR 0066 says: see 7.2.

## 4. Cases and checks

Cases 1 to 14, 17, 18 and 20 to 26: consistent with the rules file and the standards. No case asks to check a place the step does not change.

Findings:
1. **Case 16 is wrong.** `references/integrity_check.md`: check 1 is the first check, "one more for each correction round", and "At most 3 correction rounds run at a stage". The third round's check is the fourth check and is allowed. The run waits when that fourth check fails, as req 22 says. "A fourth check would be needed: it waits" would stop one round early.
2. **Case 15 contradicts req 35**: see 5.1.
3. **Case 19 rests on "its counted tries", which no requirement gives.** Req 26 rules out a lower journal, the acceptance of a Critical issue and an override, which leaves only option B, the expanded revision. State its count, for example one.
4. **Req 27 and req 38 conflict.** 27 names the unreachable rows "together"; 38 wants "one row for each stop ... in its order", and check 6 compares first cells. Check 6 also cannot pass for the refusals, which 38 folds into one row. Say which rows are grouped and exempt them in check 6.

## 5. The question

Answered no (cannot pass without the goal):
- The step-line check: the user reads the table, where a missing behaviour is an empty row.
- Cases 1 to 6, 8 to 14, 17, 18 and 20 to 26: each names a visible action or wait.
- Req 1 to 15, 17 to 23, 27 to 33 and 36 to 44: each fixes a place or a result, with the gaps of section 6.

Findings (answered yes):
1. **Req 35 with case 15 and gate run 7.** Req 35 lets the run answer a comment below a target by itself with a disagreement "supported by the results". Req 25 says such a comment waits. Case 15 and gate run 7 expect the stop with the way back. A run whose results support the claim follows 35, never stops, and fails the gate. Expected: it waits always, with the disagreement as an option shown; or 25, case 15 and the made-up project of run 7 all say that the results do not support the claim.
2. **Req 16, the level judge at a pivot.** It is given the pivot page, whose form holds `- Level: <at, above or below the original target, with the reason>`, written by the session. `level_judge_agent.md` says "The session gives you no opinion of its own on the level", and "targets" item 3 says to leave it out. The judge can echo the session, which is what decision 2 exists to prevent. Expected: the judge gets the alternatives without the `Level` line and without any recommendation.
3. **Req 26, "The builder reads each row and words its answer".** A table with no empty cell can still hold an unsafe answer where 26 is silent:
   - "The reply to the closing review": Closing review defaults to yes, and `all` can reword a claim.
   - "A revision item that needs restructuring": a full re-emission rewrites every block.
   - "A patch that does not apply".
   - The row Internal only: must stay "no", since "yes" allows a negative result.

   Rule on these in the brief.
4. **Req 34 restores a claim stated below its target, and nothing covers one stated above it**, which 33 displays. Under D11 a target rises only when the user agrees. Expected: brought back to the target by the same route.

## 6. Implied inputs

A text step, not a code step. Situations a real unattended run meets that no requirement settles:

1. **A dataset cause after the targets are complete.** Item 5: a new "Confirmed on" of a complete target "is an approved change", so it needs the user. Req 8 calls filling the parts no change, which holds only the first time. Item 15 sends every dataset cause to that pick, and it uses up no method, so the loop has no count. Req 14 has the same problem when it switches to unopened data. Expected: say whether the approval covers such a change, how it is written, and a count (for example one change of dataset per claim, then the stop).
2. **A job that never starts.** Req 9 sets no poll limit "since each job has its own time limit". That limit runs only once the job starts. A job pending in the queue, or whose `afterok` dependency failed, never ends, and a job off a cluster has no such limit. This contradicts decision 3 ("no loop runs without an end") and `skill-layout.md`, "Writing for an agent". Expected: a limit on pending time, then the stop, with the jobs left in the README.
3. **No targets.** Req 7: a project with no targets "has no approval, so each of its stops waits". Req 4 lets a manuscript with no README be approved at "The run's configuration". In `revision` that stop (Steps 5) comes before the targets are asked ("revision" item 3), so the approval would be given without them. Expected: `revision` asks the targets before or inside the approval, and a manuscript with no project gets one stated rule for what "below a target" means there.
4. **Caps on revision runs.** The brief says the caps stand. `SKILL.md`, Rules: "no further revision run"; `revision`: "one `/paper revision` run".
   - Req 24 adds a run for an incomplete revision, with no word on whether the count is per stop or per run ("revision" items 8 and 9 both raise it).
   - Req 34 adds one before Stage 4.5.
   - Req 35's way back needs one after a pause that can fall when none is left.
   - A claim narrowed by a Stage 4.5 correction round, or first seen at the checkpoint after 4.5, has no route, and a revision after a passed 4.5 leaves the draft unchecked.

   Expected: the Rules bullets and the caps of Steps 5 named as changed, and any run after 4.5 followed by its check.
5. **From results to draft, when called as `research` (req 19, case 13).**
   - `paper-review-panel` is checked at the start only for `manuscript` and `full` ("What it reads" 7), so the run can hit "A skill not installed" after all experiments. Expected: checked at the approval.
   - `## Next` records progress only for `full`, so a new session finds "end of `research`" and stops at item 18. Expected: a recorded line naming the paper and mode that stand.
   - The second paper's `--manuscript <name>` has no source. Expected: taken from the approval.
6. **A session that ends inside `manuscript` or `revision`.** Req 9 covers resuming `research` only. "An unfinished run" (Steps 2) waits today. Expected: continued unattended from `state.json`, with the same list.
7. **A Major decision with an early-stopping suggestion.** Req 21 goes to Stage 4'; req 24 takes the suggestion and goes to 4.5. Expected: one stated order.
8. **A Critical issue left after Stage 4'.** "manuscript" item 11 marks it an Acknowledged Limitation and raises no "An incomplete revision", so req 20 passes it. Decision 4 says it waits. Expected: it waits.
9. **"Quality trajectory" in `references/checkpoints.md`**: "If it is worse, the run pauses". Req 20 says a passed checkpoint goes on. The transition text and an Anti-patterns row also say pause. Expected: a stated answer, such as wait.
10. **Stronger claims.** Today shown at the next stop, and a yes sends `full` back. Expected: never taken by the run, written in the list, shown in the end message, target unchanged.
11. **Funding missing (case 14).** `paper` asks it at intake, before any writing. "Does what needs no funding fact" can mean stopping at intake, or a full draft with `[GAP: ...]` and then the stop. Expected: say which.
12. **Automatic passes and the "continue" count.** After two "continue" answers a checkpoint turns SLIM and asks for attention. Expected: a pass by the setting does not count.
13. **`### The unattended run` in a new README.** "research" item 3 writes every fixed `###` heading with `None yet.` Expected: left out until an approval exists, and named among the headings left out.

## 7. ADRs

Command: the Status line of every `docs/adr/0*.md`, then the records that name `researcher`, `paper` or `paper-review-panel` read for their part in force. Named by the brief and in agreement: 0024, 0052, 0056, 0057, 0065, 0066. The others do not touch the step.

Findings:
1. **ADR 0053**: "The dataset is picked by the user from candidates". Req 8 contradicts it for this setting. ADR 0066's superseding bullet and 0053's status line name only the polling sentence. Both need the dataset sentence.
2. **ADR 0054**: "each choice of the idea ... is put to the user with its options and a recommendation". Req 16 settles them without the user at a pivot. ADR 0066 does not name 0054, and its status line is not in the paths. Add both.
3. **ADR 0055**: "the session shows that split at one stop, where the user corrects it". Req 25 passes it. Same gap, not in the paths.
4. **Records of `paper` the brief does not name.** Req 26 answers these stops in the user's place:
   - 0023, with 0031 and 0043: the closing review's findings are applied as the user picks.
   - 0043: "no change is dropped without the user's answer" and "the choice after a failed second review is the user's".

   Name them, and have ADR 0066 say that the session's answer stands for the user's under this setting.
5. ADR 0065's Status is `proposed` with no mention of 0066. The path is listed; the brief could say that the line is missing today.

## 8. Dictated text

By `grep -n` in the brief:
- 51 "The approval of an unattended run": holds.
- 57 `### The unattended run`: holds as a label (placement: 6.13).
- 64 "A limit reached": holds.
- 72 `Approved <date>, under the authority to pivot:`: holds, but the form in `references/targets.md` writes `Approved <YYYY-MM-DD>: "<wording>"`. Use the same placeholder and add the variant to that form.
- 85 "just fix it": holds, existing wording.
- 103 "A fact only the user has": holds.
- 108 `notes/choices-<YYYY-MM-DD>.md`: holds.
- 134 `4.1.0`: breaks `skill-layout.md`, "Frontmatter" (1.1).
- 135 "approval, of an unattended run", "list of choices, of `researcher`": hold.

Findings: line 134; line 72's placeholder.

One limit on req 41: the description has 9 characters free, so naming the setting means removing text. Say what may go, and that no trigger phrase is lost.

## Declined to judge

- Whether two pivots, one retry and ten minutes are the right numbers: the user's call.
- Whether the four figures stay readable with a third setting: seen only once drawn.
- The figure in the research hub: step 2a.
- `paper-review-panel`'s modes were read through its Stops table only, not its full text.

Agent usage: a16fdeef67b166bd8, claude-opus-5-6, 256414 tokens, 36 tool uses, 4 minutes.

## Closed

- 1.1: requirement 41 and check 4 keep `4.0.0`, with the premise added.
- 1.2: the grep of the premises and check 5 are widened, and requirement 37 names that grep.
- 1.3: requirement 42 renames the glossary entry, and "permission to pivot" replaces "authority" everywhere.
- 2.1: requirement 27 gives the rule and the five rows.
- 2.2: requirement 5 shows the number of pivots, and 16 follows it.
- 2.3, 4.2, 5.1: requirement 35 waits always and shows the disagreement as an option.
- 3.1: requirement 4 names Steps 5 for the three modes.
- 3.2, 7.1 to 7.3, 7.5: the premises quote the sentences replaced, and requirement 44 and the paths name the records.
- 4.1: case 16 rewritten.
- 4.3: requirement 26 gives the expanded revision once, and case 19 says it.
- 4.4: requirements 27 and 38 and check 6 agree: one row for each stop, one closing row for the refusals.
- 5.2: requirement 16 leaves the `Level` lines and any recommendation out.
- 5.3: requirement 26 rules on the four.
- 5.4: requirement 34 covers a wording above the target.
- 6.1: requirement 8, one change of dataset for each claim; case 28.
- 6.2: requirement 9, three days without a start; case 27.
- 6.3: requirement 4, the targets before the approval, and the claims of a manuscript with no targets; case 30.
- 6.4: requirements 24 and 34 give each added run its count and name the caps to change.
- 6.5: requirements 5 and 19; case 29.
- 6.6: requirement 27, "An unfinished run".
- 6.7: requirement 24 gives the order.
- 6.8, 6.9, 6.12: requirement 21's second paragraph.
- 6.10: requirement 19; case 31.
- 6.11: requirement 26.
- 6.13: requirement 6.
- 7.4: the premises name ADRs 0023, 0031 and 0043, and requirement 44 the sentence.
- 8, line 72: the placeholder is the form's, and the form gets the variant.
- 8, the description: requirement 41 says what may go.
- Dictated after the check: `Approved <YYYY-MM-DD>, under the permission to pivot: "<the wording>"`: holds.
