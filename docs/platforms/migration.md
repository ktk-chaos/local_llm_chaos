# Platform migration map

Snapshot: 29–30 November 2026. [Architecture](../architecture.md) · [Hermes](hermes.md) · [Harness](deepseek-harness.md)

Migration is selective. Hermes remains independently usable; DeepSeek Harness is the current development focus. Preserve validated concepts, prefer native equivalents, and do not equate installation with acceptance.

| Capability | Hermes | Harness direction | Decision / acceptance |
|---|---|---|---|
| Local inference | PolyStrata | Same shared router | Reuse; one slot |
| Agent instructions | SOUL | AGENTS.md / Persona | Adapt, not copy blindly |
| Engineering Skills | Local library | Shared Skills root | Eight discovered; execution incomplete |
| Skill selection | Engineering Router v0.10 | Native selection first | Evaluate gap; no router migration accepted |
| Task continuity | Sessions / checkpoints | Native To-dos + Task Ledger | Adapt; restart/compaction recovery unverified |
| Context management | Native context mechanisms | Native compaction with explicit configuration | Native replacement; early trigger corrected provisionally |
| Execution limits | Hard Stop | Tool Governor | Native/installed alternative; incomplete finalization |
| Graceful stopping | Unresolved | Steering / Turn Budget Guard candidate | Proposed; compatibility and runtime checks required |
| Permission controls | Readonly Guard | Native permissions first | No equivalent enforcement accepted |
| Memory consolidation | Dreaming | Evaluate native memory | Deferred |
| Memory lifecycle | Curator | Evaluate native lifecycle | Deferred |
| Skill optimization | Manual GEPA | No accepted equivalent | Retain research in Hermes |
| Fresh-context review | EGM / delegation | Evaluate sequential review | Deferred; Hermes review quality partial |
| Session diagnosis | SELF-AUDIT parser | Potential platform-specific export adapter | Deferred; causal diagnosis not accepted |
| Code navigation | Graphify | Shared adapter | Discovery; fixed model binding |
| Architecture visualization | Archify | Shared adapter | Depends on existing local files; partial |
| Maintenance UI | Evolution Center | No accepted equivalent | Retain in Hermes |
| Visual theme | Motion Blue / Liquid | Reactive UI via native SDK | Redesign; static partial, scroll FAIL |
| Mascot | BlackBird | No migration decision | Deferred |
| Protected verification | Historical Verifier research | No active mandatory gate | Retain research only |

## Shared Skills

dependency-doctor, scope-creep-detector, caveman, ui-ux-pro-max, ponytail, grill-for-unknowns, graphify and archify. Discovery is confirmed, portability of every action is not. Preserve permission semantics and inspect platform-specific dependencies.

## Migration protocol

1. Identify a real workload and capability gap.
2. Inspect native features in the installed version.
3. Evaluate compatible existing integrations before custom code.
4. Isolate changes, preserve original files and rollback.
5. Verify behavior on actual artifacts, including negative controls and permissions.
6. Record PASS, PARTIAL, FAIL or BLOCKED with evidence; only then promote.

Do not copy hooks, event names, memory layouts or permission assumptions between frameworks. A fresh context is not independent model judgment; a prompt is not a sandbox. Keep one inference slot and avoid automatic cloud fallback or competing schedulers.

## Current sequence

Complete Harness Reactive UI static acceptance before reactive effects; integrate Tiel only after file/backend verification; develop Task Ledger and graceful stopping around demonstrated blockers. Model Lab is planned, not a result. Deferred Hermes capabilities are not an approved installation queue.

Sources: recorded 29 November architecture and checkpoint, 30 November Model Lab. This map is a synthesis of recorded decisions, not a fresh local inspection or approval of new migrations.
