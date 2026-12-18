# Roadmap

Snapshot: 18 December 2026 (includes historical checkpoints). This community-facing roadmap records selected public research directions and acceptance limits. It preserves original task IDs and acceptance limits without exposing private machine paths, session logs or credentials.

## Status conventions

- **Done:** accepted within the stated scope.
- **Partial:** some checks passed; remaining limitations are documented.
- **In progress:** implementation started.
- **Acceptance:** implementation awaits validation.
- **Planned / Idea:** not yet implemented.
- **Deferred / Discontinued:** intentionally postponed or abandoned.

Partial results are not a mandate to resume every infrastructure experiment. Practical workloads take priority.

## Current priorities

18 December update: the last confirmed configuration (17 December) is Hermes Agent v1.0.4 with PolyStrata poly.14 (engine 0.1.66). Inkling 2 Mini is the recorded Generalist default with 262,144 tokens configured; Qwen4 35B-A3B was previously confirmed for the Coder profile. Eight models are registered. No full 256K retrieval or all-model acceptance is claimed. The public research priorities below are not a complete internal development schedule.

13 December historical update: the local runtime now supports independent agent and inference lifecycles and timed model unloading. Recorded service lifecycle, one sleep/wake cycle and manually triggered scheduled cold startup passed. The immediate public acceptance gaps are actual Windows reboot/sign-in, unexpected-shutdown recovery, remaining UI controls, endurance and practical agent workloads. Final model selection, real coding acceptance, Harness proxy integration and vision checks remain open. Older priorities below are historical backlog, not an instruction to restart every experiment.

> **Migration note (9 December 2026):** Hermes Agent v1.0 introduces native capabilities that overlap with earlier local experiments. Revisit those decisions after migration: prefer the upstream implementation where it covers the actual requirements, retain only the missing behavior, and validate before retiring a local adaptation. Historical results remain valid for their original versions; they are not current v1.0 acceptance claims.

| ID | Task | Status | Issue |
| --- | --- | --- | --- |
| HAR-07 | Reactive UI | Historical Harness track / Partial acceptance | [#1](https://github.com/ktk-chaos/local_llm_chaos/issues/1) |
| HAR-08 | Generalist / Coder integration (historical Tiel issue) | Partial / real-use acceptance pending | [#2](https://github.com/ktk-chaos/local_llm_chaos/issues/2) |
| HAR-09 | [Reasoning Loop Guard / Strategy Recovery — AOE-01](research/reasoning-loop-guard/README.md) | Planned / research | — |
| HAR-06 | Durable task state and graceful stopping | In progress / Partial | [#3](https://github.com/ktk-chaos/local_llm_chaos/issues/3) |
| ML-01 | Agentic Benchmark 01 (extends INF-04) | Paused / historical protocol | [#4](https://github.com/ktk-chaos/local_llm_chaos/issues/4) |
| EVO-12 | Local self-audit | Partial | [#5](https://github.com/ktk-chaos/local_llm_chaos/issues/5) |

Model Lab Benchmark 01 retains its historical protocol for isolated workspaces and real development tasks. Comparative runs are paused; daily workloads and actual blockers take priority. Repair and from-scratch tracks remain separate; no comparative ranking is claimed.

## Hermes 1.0 migration and inference persistence

| ID | Task | Status | Result / next step |
| --- | --- | --- | --- |
| POLY-12 | PolyStrata poly.10 → poly.12 | Historical smoke PASS | Earlier migration completed for the observed scope; near-124K retrieval checked with Ornith and MeroMero. |
| POLY-13 | PolyStrata poly.13 | Historical smoke PASS | Seven short text-generation checks passed. Full context stress and all-model tools/vision not accepted. |
| HER-MIG-01 | Hermes 1.0 migration | In progress | Separate lab built; native profiles and messaging tested. Last confirmed active version v1.0.4. Validate remaining migration and rollback scenarios; preserve original acceptance limits. |
| PIS-01–06 | Native KV mechanisms and storage comparison | Done (test scope) | Save/restore, warm start and same-model conversation cache tested; HDD/NVMe comparison recorded. |
| PIS-07–11C | Persistent Inference State v0.2 | Done (test scope) | Sequential requests, SSE, tool calls and reasoning tested; temporary post-switch slowdown observed. |
| PIS-12 | Real Hermes agent integration | Acceptance | Agent-message and Kanban inference restoration: 99.72% / 99.75% prompt reuse. Task quality and permission compliance not fully accepted. |
| HER-OPT-01 | Agent handoff serialization | Done (delivery scope) | Two runtime delivery checks passed; observed character counts reduced by 75.3% (DM) and 60.5% (Kanban). Equivalent-content token measurements pending. |
| HER-OPT-02 | Compact tool results and context budgets | Planned | Evaluate native pruning/compaction before custom changes; preserve original evidence. |
| PIS-13 | Adaptive persistence policy | Planned | Balance avoided prefill, save/restore latency, reuse probability and write cost. |
| PIS-14 | Restart and recovery | Partial | Observed model sleep/wake restoration passed; unexpected-shutdown recovery and all-model restart acceptance remain open. |
| PIS-15 | Endurance | Planned | Real workloads, storage limits, cancellations, memory and reliability. |
| PIS-R&D-01 | Active KV streaming and tiered memory | Idea | Study [MFlashKV](https://github.com/MiniMax-AI/MFlashKV) and related approaches; not an approved implementation or a claim of desktop compatibility. |

See the [recorded PIS results](benchmarks/engines/persistent-inference-state-dec09.md).

### Independent runtime lifecycle

| Task | Status | Result / next step |
| --- | --- | --- |
| Independent service startup/shutdown | Done (observed scope) | Agent service remained available during inference stop/start. |
| Model sleep/wake | Done (observed scope) | One real wake restored 99.899% of prompt tokens; timed unload observed. |
| Background process operation | Done (observed scope) | Windowless operation, normal shutdown and log rotation checked. |
| Runtime status panel | Partial | Status, logs and selection accepted; complete control workflow pending. |
| Windows scheduled startup | Acceptance | Existing-service and cold-start manual task runs passed; actual sign-in after reboot pending. |
| Unexpected-shutdown recovery | Planned | Validate safe recovery before claiming crash resilience. |

See the [runtime lifecycle report](benchmarks/engines/runtime-lifecycle-dec13.md).

### Native-first reassessment

These are migration dispositions, not retroactive changes to historical acceptance or to Harness-specific tasks.

| Existing direction | Hermes v1.0 disposition |
| --- | --- |
| INF-06 / task queues and task board | Do not duplicate native Kanban. Validate task recovery and no duplicate execution. |
| EVO-04 / specialist delegation | Native Bot Chat and Kanban observed working; validate cancellation, permissions and restart. |
| INF-03 / session continuity | Native session history and in-place compaction first; verify recovery, retrieval and profile transfer. |
| EVO-03/08/09 / memory, Dreaming, Curator, maintenance UI | Partial native overlap. Inspect memory diffs, approval boundaries, lifecycle controls and rollback; retain only verified gaps. |
| UI-03 / session-level Skills and read-only | Verify exact enforcement and per-turn behavior; global controls are not necessarily equivalent. |
| EVO-01 / GEPA, EVO-10 / independent review, HAR-09 / reasoning safeguards | Retain research; upstream recovery or self-review is not equivalent to independent verification or stream-level reasoning safeguards. |
| Inference profile control and PIS | Retain for the local runtime; agent history is not model KV state. |

## AOE — Apple of Eden

Cross-track moonshot classification; existing task IDs and implementation statuses remain unchanged. AOE denotes an open fundamental research challenge, not a claim of impossibility or a commitment to implementation.

| ID | Research challenge | Related track | Status |
| --- | --- | --- | --- |
| AOE-01 | [Reasoning Loop Guard / Strategy Recovery](research/reasoning-loop-guard/README.md) | HAR-09 | Planned research; [Poison Level](research/poison-level/README.md) and Emergency Checkpoint concepts |
| AOE-02 | [Recursive Self-Improvement](research/controlled-evolution/README.md#recursive-self-improvement--open-research) | EVO | Theoretical / open research |
| — | [Project Adam](research/project-adam/README.md) | — | — |

## HAR — DeepSeek Harness

| ID | Task | Status | Result / next step |
| --- | --- | --- | --- |
| HAR-01 | Harness Web 0.2.2-rc.5 | Done | Isolated runtime, local provider and PowerShell smoke verified. |
| HAR-02 | Models, persona and context | Partial | 128K context; output budget reduced to 16K. Compaction configuration verified; first observed trigger at ~105.1K (target ~104.9K). Recovery and reasoning reliability remain partial. |
| HAR-03 | Tool Governor and Plugin Hub | Partial | Plugin installation and repeat guard work; strict accounting and graceful finalization not established. |
| HAR-03A | [Tool Governor budget UX](research/agent-guardrails/README.md#har-03a--tool-governor-budget-ux) | Planned | One warning at 27/30; hard stop at 30/30 and attributed finalization request. Dynamic budget accounting and native control contract require validation. |
| HAR-04 | Shared skills | Done (discovery) | Eight shared skills and six built-ins discovered; individual execution not fully tested. |
| HAR-05 | Launcher v2.9 | Partial | Seven models registered; local sampling-profile proxy and Hermes API generation verified. Harness proxy integration and complete rollback acceptance pending. |
| HAR-06 | Native To-dos and Task Ledger | In progress / Partial | Native To-dos and English internal Markdown policy in place; bounded editing recovery and proportional effort added to global instructions. Validate recovery and graceful stopping; avoid duplicate queues. |
| HAR-07 | Reactive UI | Historical Harness track / Partial acceptance | Scroll repair, Ambient/Stress visibility and manual state switching reported PASS. Issue #1 records integration and event-binding implementation; runtime, visual and performance acceptance remain pending. |
| HAR-08 | Generalist / Coder selection | Partial / real-use acceptance pending | Tiel was the historical 1 December primary selection. Recent configuration screening completed; [near-full-context results](benchmarks/engines/near-full-context-dec06.md) published separately. Final model selection and real autonomous coding acceptance open. |
| HAR-09 | [Reasoning Loop Guard / Strategy Recovery — AOE-01](research/reasoning-loop-guard/README.md) | Planned | RLG-01 Observer; RLG-02 Interceptor; RLG-03 Recovery; RLG-04 Adaptive Guard. Add Strategy Guard for measurable stagnation and bounded Recovery Engine; [Poison Level and Emergency Checkpoint](research/poison-level/README.md) are related concepts. Independent design first; native recovery and KeepRoLLMing are references. Architecture and cancellation contract undecided. |

## EVO — Agent quality and evolution

| ID | Task | Status | Result / next step |
| --- | --- | --- | --- |
| EVO-01 | Skill evolution with DSPy / GEPA | Partial | Initial experiment completed; practical improvement not fully established. |
| EVO-02 | Scheduled evolution | Discontinued | Manual execution only; avoid competing with active inference. |
| EVO-03 | Dreaming and experience memory | Done | Dreaming observed working; automatic improvement of persona not proven. |
| EVO-04 | Same-model delegation | Done | Sequential delegation with the same Qwen; no separate CPU scout required. |
| EVO-05 | Coding discipline and skills | Partial | Engineering instructions updated; adherence to be evaluated on real changes. |
| EVO-06 | Separate CPU scout | Discontinued | Memory and latency costs outweighed benefits on this hardware. |
| EVO-07 | COBRA-Skills | Deferred | Alternative optimization approach; fully local integration not established. |
| EVO-08 | Maintenance mechanism boundaries | Acceptance | Validate separation of Dreaming, Curator and evolution responsibilities. |
| EVO-09 | Evolution Center | Partial | Targeted restart-recovery fix accepted in the local UI (6 December); historical outcome remains distinct from process liveness. Global maintenance/inference exclusion and active-job recovery still need acceptance. |
| EVO-10 | Elephant-Goldfish review | Partial | Manual review and targeted router activation observed; broader reliability not established. |
| EVO-11 | Ponytail | Partial | Basic regression passed; real-world skill adherence remains to be evaluated. |
| EVO-12 | SELF-AUDIT | Partial | v0.1.1 installed; selected integration scenarios passed, final native-tool routing/budget regression failed; autonomous diagnosis not accepted. |
| EVO-13 | Grill for Unknowns | Partial | Static router tests and injection verified; practical task execution remains unreliable. |
| EVO-14 | [Engineering Router — Community Release](research/engineering-router/README.md) | Deferred / community interest | Consider a standalone installable Hermes plugin if community feedback demonstrates demand. Audit original source and redistribution rights; isolate environment-specific dependencies, configurable Skill mapping, PL indicator, tests, compatibility and installation/rollback documentation. Packaging and license choice require separate approval. |

## UI — Hermes interface

| ID | Task | Status | Result / next step |
| --- | --- | --- | --- |
| UI-01 | Motion Blue | Done (local acceptance) | Existing theme accepted locally. |
| UI-02 | Motion Blue Liquid | Deferred | Preserve both themes; active reactive theme development moved to Harness. |
| UI-03 | Session skill selection and read-only controls | Done (UI scope) | Manual selection, deduplication and session isolation verified; not proof of all permission enforcement paths. |
| — | Local inference profile control | Done (observed Hermes integration) | Performance/Quality sampling-default selector observed through the local proxy; global scope, explicit request overrides. Public implementation and portability review pending. |

## BB — BlackBird mascot

| ID | Task | Status | Result / next step |
| --- | --- | --- | --- |
| BB-01 | Split workspace panel | In progress | Layout and activity integration; final acceptance pending. Not current priority. |
| BB-02 | First live mascot scene | Planned | Use real agent activity rather than simulated status. |
| BB-03 | Room atmosphere and time of day | Planned | Environment responds to system time and agent state. |
| BB-04 | Occasional ambient actions | Idea | Subtle idle animation without distracting from work. |
| BB-05 | Layered rig and multi-frame animation | Planned (future) | Explore layered assets and transitions; no mandatory 3D migration. |
| BB-06 | Lower panel | Deferred | Preserve an extensible empty container until requirements are agreed. |

## INF — Infrastructure and tooling

| ID | Task | Status | Result / next step |
| --- | --- | --- | --- |
| INF-01 | Local Git checkpoint and safety rules | Done | Local checkpoint confirmed; does not establish agent GitHub access. |
| INF-02 | GitHub integration for local agent | Idea | Least-privilege Git access for the local agent remains unverified. |
| INF-03 | Projects and session branches | Done | Separate workspaces and session organization; chat branching is not filesystem rollback. |
| INF-04 | Alternative models and inference | Partial / observed | PolyStrata poly.10 and llama.cpp b12973 evaluated in separate API configurations; near-full 128K retrieval observed. Real task quality and final model choice remain open; synthetic screening paused. |
| INF-05 | [Performance Lab / OpenTelemetry](research/performance-lab/README.md) | Partial | Basic Hermes OTel telemetry PASS; comparative methodology and further development remain potential future work, not an active implementation commitment. |
| INF-06 | Duplicate context engine and task queue | Discontinued | Prefer native mechanisms rather than redundant infrastructure. |
| INF-07 | External skills and Graphify | Partial | Graph construction passed; wider workflow validation remains. |
| INF-08 | Archify local adapter | Partial | Adapter exists; HTML acceptance not achieved. |
| INF-09 | Agent system inventory and audit | Partial | Initial inventory and audit performed; remaining limitations retained. |
| INF-10 | Local UI verification: CDP / Vision | Partial | CDP/DOM usable; vision reliability unresolved. |
| INF-11 | Hermes skills and documentation sync | Partial | Initial integration work recorded; full validation incomplete. |

## ML — Model Lab

ML-01 is the tracking ID for the historical benchmark agreed on 30 November 2026, derived from INF-04 rather than replacing it. Comparative runs are paused; the original participant checkpoint below is not an active test queue.

- Tiel Coder: repair track in progress; assisted results kept separate from scratch ranking.
- Qwable v1 Q4_K_M registered in router and profile; no load or generation test yet. NSC-ACE-SABER and Qwopus v1 remain planned scratch participants.
- REAP-48 v2: separate resource-efficiency experiment.
- Record exact quantization, runtime, task specification, tool calls, errors, memory and verified outcomes.

### Model Lab extension — 2 December 2026

- Target: Generalist for dialogue, analysis, research and planning; Coder for implementation, design and diagnostics. Shared agent infrastructure, sequential model use, one inference slot.
- Final model selection remains undecided. Historical Benchmark 01 tracks remain separate; no comparative superiority is claimed.
- [Epistemic Awareness Benchmark](benchmarks/epistemic-awareness/README.md): common evaluation of uncertainty, evidence seeking, tool choice, false refusals and blocker recognition. Protocol only; no runs or scores.

## Additional open research

- [Adaptive Inference Performance](research/funny-things/002-the-faster-it-thinks.md) — distinguish dynamic expert/attention cache allocation from inflated throughput during repeated reasoning. Open; standalone publication deferred until sufficient evidence accumulates.
- [ui-runtime-debugging](research/ui-runtime-debugging/README.md) — planned Skill and read-only inspect-element.js; grounded in the reported Ambient/Stress visibility case. Not implemented.
- [Funny Things](research/funny-things/README.md) — short engineering observations, separate from accepted implementations and controlled benchmarks.

## Publication policy

Keep detailed operational records private. Publish reviewed technical explanations, reproducible configurations, test methodology and verified results. Preserve negative results and distinguish owner observations, recorded evidence and untested hypotheses. Review third-party licenses before redistribution. Credit original authors and repositories, distinguish borrowed code from architectural references and original development, and document modifications. See [Third-party provenance](THIRD_PARTY_NOTICES.md).

The repository is currently under development; this roadmap is not a release schedule.
