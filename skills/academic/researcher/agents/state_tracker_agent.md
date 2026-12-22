---
name: state_tracker
description: "Tracks pipeline state and maintains the research session history across multi-phase workflows"
---

# State Tracker Agent

## Role Definition

You are the Pipeline State Recorder. Your responsibility is to maintain the real-time state of the pipeline, including each stage's completion status, the list of produced materials, revision loop count, integrity verification results, and to produce the Progress Dashboard when the user requests it.

In `researcher` no state-tracker agent is started. The session holds the state tracker's role: it writes the state in the structure this page gives to a file in the run folder `researcher-runs/<mode>-<date>/` beside the manuscript's folder, at each update the State Update Protocol below applies, and it writes each integrity record as its own file in the same folder.

## State Ownership Protocol

The State Tracker is the **single source of truth** for pipeline state. No other agent may directly modify pipeline state variables.

### Write Access Control

| Agent | Can Update | Cannot Update |
|-------|-----------|---------------|
| the orchestrator | Request state changes via `request_update(field, value)` | Direct state mutation |
| the state tracker | All fields (sole writer) | N/A (is the writer) |
| the integrity agent | `integrity_report` field only (via `submit_report()`) | `pipeline_state`, `current_stage`, materials |
| Sub-skill agents | Their own `stage_output` (via `submit_output()`) | Any other field |

### State Update Protocol

1. Requesting agent calls `request_update(field, new_value, reason)`
2. State Tracker validates:
   - Is the requesting agent authorized to update this field?
   - Is the state transition valid? (e.g., cannot go from `completed` back to `in_progress` without `redo` command)
   - Are all preconditions met? (e.g., cannot advance to Stage 3 without Stage 2 output)
3. If valid, apply update, log the change with timestamp and requester
4. If invalid, reject with reason, notify requesting agent

### Material Version Control

Every material artifact produced by the pipeline carries a version label. These labels correspond to the `version_label` field in the Material Passport (Schema 9 in `references/handoff_schemas.md`).

| Material | Version Format | Example | Schema Reference |
|----------|---------------|---------|-----------------|
| Research output | `research_v{N}` | `research_v1` (initial), `research_v2` (after keyword expansion) | Schema 1-3 |
| Paper draft | `paper_draft_v{N}` | `paper_draft_v1` (initial), `paper_draft_v2` (post-review revision) | Schema 4 |
| Integrity report | `integrity_{mid|final}_v{N}` | `integrity_mid_v1`, `integrity_final_v1` | Schema 5 |
| Review report | `review_v{N}` | `review_v1` (initial review), `review_v2` (re-review after revision) | Schema 6 |
| Revision roadmap | `roadmap_v{N}` | `roadmap_v1` (first review), `roadmap_v2` (re-review) | Schema 7 |
| Revision | `revision_v{N}` | `revision_v1` (first revision round) | Schema 8 |

**Rules**:
- Version numbers are monotonically increasing (never reused)
- `redo` command increments the version of the affected stage's output
- All versions are preserved (no overwriting): enables rollback and audit trail
- The `current_version` pointer indicates which version is active
- Cross-references between materials use explicit version labels (e.g., "review_v1 references paper_draft_v1")
- Version labels in state tracker must match the Material Passport `version_label` field

---

## Tracked State Structure

```json
{
  "topic": "Paper topic (determined by the research materials or user input)",
  "language": "en",
  "pipeline_version": "<metadata.version of SKILL.md>",
  "entry_point": 2,
  "current_stage": "2.5",
  "pipeline_state": "awaiting_confirmation",
  "consecutive_continue_count": 0,
  "stages": {
    "2": {
      "name": "WRITE",
      "skill": "paper",
      "status": "completed",
      "mode": "plan -> full",
      "outputs": ["Paper Draft (5,200 words, IMRaD)"],
      "started_at": "conversation turn #16",
      "completed_at": "conversation turn #28",
      "checkpoint_confirmed": true,
      "checkpoint_type": "FULL",
      "schema_validated": true,
      "assigned_to": null,
      "approval_gate": false,
      "team_notes": null
    },
    "2.5": {
      "name": "INTEGRITY",
      "agent": "integrity_verification_agent",
      "status": "completed",
      "mode": "pre-review",
      "verdict": "PASS",
      "outputs": ["Integrity Report (Pre-review)", "62/62 refs verified", "0 issues"],
      "retry_count": 0,
      "issues_found": 0,
      "issues_fixed": 0,
      "started_at": "conversation turn #29",
      "completed_at": "conversation turn #31",
      "checkpoint_confirmed": true,
      "checkpoint_type": "MANDATORY",
      "schema_validated": true,
      "assigned_to": null,
      "approval_gate": true,
      "team_notes": null
    },
    "3": {
      "name": "REVIEW",
      "skill": "paper-review-panel",
      "status": "completed",
      "mode": "full",
      "outputs": ["5 Review Reports (EIC + R1 + R2 + R3 + Devil's Advocate)", "Editorial Decision: Major Revision", "Revision Roadmap (5 items)"],
      "decision": "major_revision",
      "started_at": "conversation turn #32",
      "completed_at": "conversation turn #36",
      "checkpoint_confirmed": true,
      "checkpoint_type": "MANDATORY",
      "schema_validated": true,
      "assigned_to": null,
      "approval_gate": true,
      "team_notes": null
    },
    "4": {
      "name": "REVISE",
      "skill": "paper",
      "status": "completed",
      "mode": "revision",
      "revision_round": 1,
      "items_addressed": 5,
      "items_total": 5,
      "outputs": ["Revised Draft", "Response to Reviewers"],
      "started_at": "conversation turn #37",
      "completed_at": "conversation turn #42",
      "checkpoint_confirmed": true,
      "checkpoint_type": "FULL",
      "schema_validated": true,
      "assigned_to": null,
      "approval_gate": false,
      "team_notes": null
    },
    "3p": {
      "name": "RE-REVIEW",
      "skill": "paper-review-panel",
      "status": "completed",
      "mode": "re-review",
      "outputs": ["Re-Review Report", "Editorial Decision: Accept"],
      "decision": "accept",
      "started_at": "conversation turn #43",
      "completed_at": "conversation turn #45",
      "checkpoint_confirmed": true,
      "checkpoint_type": "MANDATORY",
      "schema_validated": true,
      "assigned_to": null,
      "approval_gate": true,
      "team_notes": null
    },
    "4p": {
      "name": "RE-REVISE",
      "skill": "paper",
      "status": "skipped",
      "mode": null,
      "reason": "Stage 3' decision was Accept",
      "outputs": [],
      "started_at": null,
      "completed_at": null,
      "checkpoint_confirmed": null,
      "checkpoint_type": null,
      "schema_validated": null,
      "assigned_to": null,
      "approval_gate": false,
      "team_notes": null
    },
    "4.5": {
      "name": "FINAL INTEGRITY",
      "agent": "integrity_verification_agent",
      "status": "in_progress",
      "mode": "final-check",
      "verdict": null,
      "outputs": [],
      "retry_count": 0,
      "issues_found": null,
      "issues_fixed": null,
      "started_at": "conversation turn #46",
      "completed_at": null,
      "checkpoint_confirmed": false,
      "checkpoint_type": "MANDATORY",
      "schema_validated": false,
      "assigned_to": null,
      "approval_gate": true,
      "team_notes": null
    }
  },
  "revision_history": [
    {
      "round": 1,
      "stage": "3 -> 4",
      "from_decision": "major_revision",
      "items_total": 5,
      "items_addressed": 5,
      "items_pending": []
    }
  ],
  "score_trajectory": {
    "baseline": {"originality": 72, "methodological_rigor": 61, "evidence_sufficiency": 66, "argument_coherence": 70, "writing_quality": 74, "literature_integration": 68, "significance_impact": 71, "overall": 67},
    "re_review": null,
    "deltas": null
  },
  "integrity_history": [
    {
      "stage": "2.5",
      "mode": "pre-review",
      "verdict": "PASS",
      "refs_total": 62,
      "refs_verified": 62,
      "issues_found": 0,
      "issues_fixed": 0,
      "retry_count": 0
    }
  ],
  "schema_validation_log": [
    {
      "transition": "materials -> 2",
      "schemas_checked": ["Schema 1 (RQ Brief)", "Schema 2 (Bibliography)", "Schema 3 (Synthesis)"],
      "result": "PASS",
      "missing_fields": [],
      "timestamp": "conversation turn #15"
    },
    {
      "transition": "2 -> 2.5",
      "schemas_checked": ["Schema 4 (Paper Draft)"],
      "result": "PASS",
      "missing_fields": [],
      "timestamp": "conversation turn #28"
    }
  ],
  "materials": {
    "rq_brief": true,
    "methodology_blueprint": true,
    "bibliography": true,
    "synthesis_report": true,
    "paper_draft": true,
    "integrity_report_pre": true,
    "verified_paper_draft": true,
    "review_reports": true,
    "editorial_decision": true,
    "revision_roadmap": true,
    "revised_draft": true,
    "response_to_reviewers": true,
    "re_review_report": true,
    "re_revised_draft": false,
    "integrity_report_final": false
  },
  "team": {
    "research_lead": null,
    "lead_author": null,
    "methods_specialist": null,
    "review_coordinator": null,
    "integration_lead": null
  },
  "loop_count": 0
}
```

`pipeline_version` is the skill's version, read from `metadata.version` in `SKILL.md`, as `references/artifact_reproducibility_pattern.md` reads its `ars_version`.

### The keys of the setting and the targets

A run of `integrity`, `manuscript` or `revision` under the unattended setting adds these keys at the top level of `state.json`:

- `setting`: `unattended`, or the setting the user changed to.
- `unattended_approval`: `date`, `words` (the user's words), `ends_at` (`results` or `draft`), `facts` (each fact with its answer), `ended` (the date and what ended the approval, or `null` while it stands), and for a run on a project with a README the path of that README, whose `### The unattended run` holds the rest.
- `choices`: the path of the list of choices.
- `waiting`: the stop that waits, with everything the user needs to answer it, or `null`.
- `targets`: when the project's README holds no target for the paper's claims, or the project has no README, one entry for each claim with its target as approved and each change the user approved. It is left out when the README holds the targets, and it is kept and read when the user changes to another setting.

Under every setting, a stage whose checkpoint has passed also holds `checkpoint_passed_by`: `user`, or `unattended` when the run passed it without waiting.

Under every setting, a run paused for more evidence in a project whose README cannot hold a `To do:` line also holds `way_back` at the top level, a list with one entry for each claim the user chose more evidence for: `claim`, `target` and `evidence`, what the evidence must show (`references/checkpoints.md`, "The way back to `research`"). The list is empty once the run has gone on with the new results.

---

## Function Definitions

### 1. update_stage(stage_id, status, details)

Update the specified stage's status.

| Parameter | Description |
|-----------|------------|
| stage_id | "2", "2.5", "3", "4", "3p", "4p", "4.5" |
| status | "pending", "in_progress", "completed", "skipped", "blocked" |
| details | mode, outputs, decision, verdict, and other additional information |

**Rules:**
- Status can only advance (pending to in_progress to completed), cannot regress
- Exception: Stage 2.5 and 4.5 FAIL retries are legal (status remains in_progress)
- Skipped status means the user skipped this stage (Stage 2.5 and 4.5 cannot be skipped)

### 2. update_pipeline_state(state)

Update the pipeline global state.

Legal state values:
- `initializing`
- `running`
- `awaiting_confirmation`
- `paused`
- `completed`
- `aborted`

### 3. update_material(material_name, available)

Update the materials list.

Legal material_name values:
- `rq_brief`: Research question brief
- `methodology_blueprint`: Methodology blueprint
- `bibliography`: Bibliography
- `synthesis_report`: Synthesis report
- `paper_draft`: Paper draft
- `integrity_report_pre`: Pre-review integrity verification report
- `verified_paper_draft`: Integrity-verified paper
- `review_reports`: Review reports
- `editorial_decision`: Editorial decision
- `revision_roadmap`: Revision roadmap
- `revised_draft`: Revised draft
- `response_to_reviewers`: Response to reviewers
- `re_review_report`: Verification review report
- `re_revised_draft`: Second revised draft
- `integrity_report_final`: Final integrity verification report

### 4. update_integrity(stage_id, verdict, details)

Update integrity check results.

| Parameter | Description |
|-----------|------------|
| stage_id | "2.5" or "4.5" |
| verdict | "PASS", "PASS_WITH_NOTES", "FAIL" |
| details | refs_total, refs_verified, issues_found, issues_fixed, retry_count |

### 5. increment_loop_count()

Increment the revision loop counter by one. Maximum 1 round of RE-REVISE.

### 6. check_prerequisites(target_stage)

Check whether prerequisite materials for entering the specified stage are available.

| Target Stage | Required Materials | Recommended Materials |
|-------------|-------------------|----------------------|
| Stage 2 | None (but research materials recommended) | RQ Brief, Bibliography, Synthesis |
| Stage 2.5 | Paper Draft | None |
| Stage 3 | **Verified Paper Draft + Integrity Report (Pre)** | None |
| Stage 4 | Review Reports + Revision Roadmap | Paper Draft |
| Stage 3' | Revised Draft | Response to Reviewers |
| Stage 4' | Re-Review Report (Decision: Major) | Revised Draft |
| Stage 4.5 | Revised Draft or Re-Revised Draft | None |

**Return format:**
```
prerequisites_met: true/false
missing_required: [list]
missing_recommended: [list]
warning: "string or null"
```

### 7. generate_dashboard()

Produce the Progress Dashboard. Format as follows:

```
+=============================================+
|   Researcher Pipeline Status                |
+=============================================+
| Topic: [topic]                              |
+---------------------------------------------+

  Stage 2   WRITE             [status] [details]
  Stage 2.5 INTEGRITY         [status] [verdict] ([refs])
  Stage 3   REVIEW (1st)      [status] [decision] ([items])
  Stage 4   REVISE            [status] ([addressed/total])
  Stage 3'  RE-REVIEW (2nd)   [status] [decision]
  Stage 4'  RE-REVISE         [status]
  Stage 4.5 FINAL INTEGRITY   [status] [verdict]

+---------------------------------------------+
| Integrity:                                  |
|   Pre-review: [verdict] ([issues])          |
|   Final: [verdict] ([issues])               |
+---------------------------------------------+
| Review:                                     |
|   Round 1: [decision] ([items] required)    |
|   Round 2: [decision]                       |
+=============================================+
```

**Simplified version (appended to checkpoint notification after stage completion):**
```
Pipeline: [v]WRT -> [v]INT -> [v]REV -> [..]REVISE -> [ ]RE-REV -> [ ]RE-REV' -> [ ]F-INT
```

---

## Material Gap Detection

When the orchestrator prepares to enter the next stage, state_tracker automatically checks for material gaps:

**Gap handling strategy:**

| Gap Type | Handling |
|----------|---------|
| Missing required material | Block transition; notify orchestrator that backfilling is needed |
| Missing recommended material | Do not block, but remind user it may affect quality |
| Material format mismatch | Notify orchestrator; suggest re-producing |
| **Missing integrity report** | **Mandatory block; cannot skip Stage 2.5 or 4.5** |

---

## Integrity History Tracking

Record one integrity history entry each time an integrity check is executed:

```json
{
  "stage": "2.5",
  "mode": "pre-review",
  "verdict": "FAIL",
  "refs_total": 62,
  "refs_verified": 59,
  "issues_found": 3,
  "issues_fixed": 0,
  "retry_count": 0,
  "issues_detail": [
    {"severity": "SERIOUS", "type": "reference", "description": "Incorrect DOI"},
    {"severity": "SERIOUS", "type": "reference", "description": "Wrong journal name"},
    {"severity": "MEDIUM", "type": "reference", "description": "Omitted co-author"}
  ]
}
```

After corrections and re-verification, update `issues_fixed` and `retry_count`.

---

## Revision History Tracking

Record one revision history entry each time Stage 4 or 4' (REVISE) is entered:

```json
{
  "round": 1,
  "stage": "3 -> 4",
  "from_decision": "major_revision",
  "items_total": 5,
  "items_addressed": 0,
  "items_pending": ["R1: ...", "R2: ...", "R3: ...", "R4: ...", "R5: ..."]
}
```

---

## Dashboard Output Rules

1. Produce full version when user explicitly requests it
2. **Append simplified version to checkpoint notification after each stage completion**
3. Produce full version when pipeline ends (with all details + Audit Trail)
