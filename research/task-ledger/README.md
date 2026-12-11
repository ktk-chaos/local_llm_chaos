# Task Ledger — durable task execution

Research snapshot: 30 November 2026. HAR-06, PARTIAL PASS. Native-first design; not a new task scheduler.

## Hermes v1.0 migration note — 11 December 2026

The protocol and Harness-specific observations below are historical. The current migration lab prefers native Hermes Kanban for durable task coordination and native session mechanisms for continuity. Keep the portable evidence and checkpoint principles, but do not introduce a competing task queue or context engine. Native messaging and Kanban were exercised in the public 9 December migration record; recovery, permissions and broader reliability remain subject to acceptance. See the [migration map](../../docs/platforms/migration.md#hermes-10--selective-migration-update) and [current roadmap](../../ROADMAP.md#hermes-10-migration-and-inference-persistence).

## Motivation

Long UI-development sessions exceeded requested tool budgets and lost their position during compaction. Inkling High intermediate exports recorded 22/25 calls with 11 compactions, then 16 calls against a requested 8 with two compactions and incomplete delivery. A narrow Low task completed in two calls without compaction. These observations do not isolate reasoning effort or establish the cause of compaction. See [Harness architecture](../../docs/platforms/deepseek-harness.md) for the later compaction configuration fix.

The objective is a portable workflow that one local model or a human can resume without the entire conversation or mandatory cloud assistance.

## Native state and durable evidence

Use native To-dos for the operational queue, an existing SPEC.md for requirements and TASK.md or existing PROGRESS.md for verified durable state. Do not duplicate the entire queue or create competing ledgers. Small tasks need no mandatory workflow.

Harness 0.2.2-rc.5 todo_write accepts a full replacement list: todos entries with content and status (pending, in_progress, completed). The global AGENTS.md protocol asks for 3–7 items, one active item, updates after verification and checkpoint preservation. Qwen and Inkling have called it first after the instruction change; other models often call it late. Recovery across compaction, restart, model/session changes and user editing are not accepted. The separate Task Ledger Skill remains a draft.

```mermaid
flowchart TD
 A[Read goal, permissions and checkpoint] --> B[Decompose into native To-dos]
 B --> C[Execute one ready block]
 C --> D[Verify actual artifact]
 D --> E[Update durable checkpoint]
 E --> F{More work within budget?}
 F -->|Yes| C
 F -->|No| G[Handoff or completion]
 G --> H[Resume: reconcile evidence and state]
 H --> C
```

## Durable Markdown working memory

See [Funny Thing #001 — Memory Was a Markdown File All Along](../funny-things/001-memory-was-a-markdown-file.md) for the separation of AGENTS.md, SPEC.md, PROGRESS.md and DECISIONS.md. This external working-state pattern does not establish full recovery acceptance or require a new memory database.

## English Internal / Russian External — adopted 1 December 2026

The owner translated the three Russian UI-Tiel service Markdown files and updated the active global Harness AGENTS.md. New internal docs/checkpoints and code comments use English; user-facing prompts and replies remain Russian, with English reasoning preferred where supported. Preserve UI localization, user data and source quotations; do not translate existing files without permission. The instruction update was reported on disk; automatic reload in an existing session is unverified.

After two failed exact-match edits, change the authorized editing method rather than retrying the same strategy. Extract actual text programmatically or use verified boundaries; never reconstruct an entire file from memory to remove a minor typo. Never bypass blocked tools. Proportional effort: if a small documentation defect cannot be safely repaired, report it and finish rather than spending the remaining budget. See [Funny Thing #003](../funny-things/003-actually-let-me-reconsider.md). Token savings remain a hypothesis, not a measured threefold improvement.

## Portable protocol v0.1 (proposed)

INIT: read requirements, access boundaries, acceptance criteria and existing checkpoint.
DECOMPOSE: 3–8 meaningful blocks with stable IDs, dependencies, expected output and verification. The current AGENTS.md instruction is narrower (3–7).
EXECUTE: one active block; minimal search; stay within authorization.
VERIFY: record PASS/PARTIAL/FAIL from real evidence, not model assertions.
CHECKPOINT: record changes, evidence, constraints and exact next action.
CONTINUE: proceed or return a handoff. Revise plans only on new evidence or owner decisions.

Suggested Markdown schema, not an installed file format:

```markdown
# Task checkpoint
- Task ID / revision / date:
- Goal / specification:
- Workspace:
- Permissions / non-goals:
- Acceptance criteria:

| ID | Depends on | Status | Expected output | Evidence |
|---|---|---|---|---|
| T01 | — | TODO | ... | ... |

## Current block
## Verified decisions and changed files
## Test results and remaining risks
## Next action and stop reason
```

Durable statuses TODO, IN_PROGRESS, BLOCKED, DONE are distinct from verification outcomes. DONE requires verification. A failed or partial check is not automatically DONE. Save after a block and before expected budget exhaustion, cancellation or handoff when authorized; never write a checkpoint in read-only mode without permission. A crash or forced cancellation may prevent saving.

On resume, reconcile the checkpoint, native queue, artifacts and current permissions. Verify whether interrupted writes/installations/builds actually happened before retrying. Do not repeat accepted blocks or infer new permissions from old summaries. Stop writes on unresolved conflicts.

## Execution budgets and Guard

Existing Tool Governor 1.1.0 provides configured call/step/repetition/failure limits; recorded settings are 30 calls, 25 steps, repeat threshold 3, consecutive failure threshold 3, parallel calls 4. It does not establish strict accounting, graceful finalization or intra-inference reasoning control. Changed arguments can evade exact-repeat detection.

Reserve time for verification and handoff; account for individual batch calls; do not retry the same failure without a new hypothesis. Soft Stop is a separate proposed mechanism: agent.steer at a safe step boundary, 2–3 grace steps, optional emergency hard stop. Turn Budget Guard v0.1.3 was inspected (reported 9/9 isolated tests), incompatible declared range with rc.5; not installed. Verify native hooks, source metadata, hardStop=false and wrapUpText before adaptation. Do not claim control over an ongoing inference stream.

## Guard observability — new owner report (30 November)

Owner observed that Guard warnings and breakdown indications are not visible in Harness's reasoning/execution view. This is a reported UI symptom, not proof that warnings are absent from model input or that enforcement failed. Exact Guard event path and active version must be inspected locally.

Hermes is the behavioral reference: the owner reports that warnings, the model's visible response to them, and breakdown events were all observable directly in its execution/reasoning interface. This is an owner observation, not a newly inspected implementation. Harness acceptance should reproduce that end-to-end visibility, including genuine model reactions where exposed by the runtime, without fabricating reasoning or substituting a UI-only notification for model-directed delivery.

Proposed acceptance requirements:
- Display actual Guard warnings, repeat/failure/budget triggers, blocked actions and termination reasons as clearly attributed system events in the execution timeline, not fabricated model reasoning.
- Distinguish model-directed warning delivery, UI delivery and actual enforcement. Do not infer one from another.
- Show relevant counter/limit, reason, action taken, and session/turn correlation when available; distinguish warning, graceful-stop request and confirmed hard stop.
- Preserve relevant events in session history/export where supported; verify reload and session isolation.
- Reconcile interrupted task state with the last verified checkpoint; never mark unfinished work DONE.
- Use native SDK event/slot mechanisms after inspection. Avoid a second Guard, synthetic events or core patching without approval.

These are proposed requirements, not implemented capabilities. No local diagnosis or UI modification performed.

## Conditional extensions

Task Controller v0.2 only if native mechanisms prove insufficient: minimal disableable adapter for deterministic call reservation/accounting, bounded checkpoint/restore and safe-boundary notification. Verify atomic writes, revision/single-writer control, deduplication, session isolation, stale state and rollback. No unsupported crash recovery promises.

Task Center v0.3 optional: display existing queue and durable state, evidence, budget, last checkpoint and handoff. No new database, queue, scheduler or parallel inference. Base protocol acceptance does not require this panel.

## Acceptance — historical Harness proposal

If this track is resumed, use a real multi-stage task after Reactive UI acceptance, not a replay solely to obtain PASS. Record original goal, native To-dos, verified artifact and checkpoint. Resume after actual compaction or controlled new session; transfer a block to a human or another model. Compare calls, time, compaction, repeated reads, intervention and output quality against comparable work. Require correct next action, preserved scope/permissions, evidence-backed completion and no unauthorized writes. Add a controlled Guard-trigger test for warning delivery, UI visibility, actual enforcement and durable handoff.

If v0.1 suffices, close HAR-06 without additional controller/panel. No parallel inference or revival of the rejected Hermes duplicate Task Queue/Context Engine.

Source: internal ROADMAP & IDEAS HAR-06, 29 November checkpoint, and owner observation 30 November. Original local source, exports and runtime event traces not inspected in this documentation pass.
