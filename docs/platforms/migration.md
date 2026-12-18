# Platform migration map

Historical snapshot: 29–30 November 2026; migration update 9 December 2026; configuration note 18 December. [Architecture](../architecture.md) · [Hermes](hermes.md) · [Harness](deepseek-harness.md)

Migration is selective. Hermes Agent is the active environment; the last confirmed local version is v1.0.4 (17 December 2026). The migration observations below retain their original scope. DeepSeek Harness remains a separate historical development track. Preserve validated concepts, prefer native equivalents, and do not equate installation with acceptance.

## Historical Hermes-to-Harness capability map (29–30 November 2026)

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
| Visual theme | Motion Blue / Liquid | Reactive UI via native SDK | Redesign; static partial, initial scroll FAIL (historical; later repair reported PASS in [Reactive UI](../../research/reactive-ui/README.md)) |
| Mascot | BlackBird | No migration decision | Deferred |
| Protected verification | Historical Verifier research | No active mandatory gate | Retain research only |

## Hermes 1.0 — selective migration update

**Migration note (9 December 2026):** Hermes Agent v1.0 introduces native capabilities that overlap with earlier local experiments. Revisit those decisions after migration: prefer the upstream implementation where it covers the actual requirements, retain only the missing behavior, and validate before retiring a local adaptation. Historical results remain valid for their original versions; they are not current v1.0 acceptance claims.

The new v1.0 lab is the current migration focus; the table above describes the historical Hermes-to-Harness direction. Native agent messaging and Kanban have been exercised with separate model profiles and a single sequential inference slot. Prefer native task coordination, session continuity, compaction and maintenance interfaces; validate exact permission boundaries, memory changes, restart behavior and rollback before declaring equivalence. Retain independent review, controlled Skill optimization and execution safeguards where the native implementation does not satisfy the requirement. Keep model-level PIS separate from task/session persistence. The previous installations remain rollback references; no automatic removal is planned.

Historical migration sequence (9 December): context-payload optimization → adaptive persistence → restart/recovery → endurance → selective Hermes migration. For the latest public status, consult the Roadmap; this sequence is not an active implementation queue. See the [current roadmap](../../ROADMAP.md#hermes-10-migration-and-inference-persistence).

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

## Historical Harness sequence (superseded as current priority)

The earlier sequence prioritized Harness Reactive UI static acceptance, Tiel integration, Task Ledger and graceful stopping. Those tasks retain their own historical acceptance records; they are not the current Hermes migration queue. Model Lab Benchmark 01 is paused, with no comparative ranking. Deferred capabilities are not an approved installation queue.

Sources: recorded 29 November architecture and checkpoint, 30 November Model Lab. This map is a synthesis of recorded decisions, not a fresh local inspection or approval of new migrations.
