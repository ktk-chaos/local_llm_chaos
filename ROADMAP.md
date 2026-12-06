# Roadmap

Snapshot: 6 December 2026 (includes historical checkpoints). This community-facing roadmap summarizes the internal engineering backlog. It preserves original task IDs and acceptance limits without exposing private machine paths, session logs or credentials.

## Status conventions

- **Done:** accepted within the stated scope.
- **Partial:** some checks passed; remaining limitations are documented.
- **In progress:** implementation started.
- **Acceptance:** implementation awaits validation.
- **Planned / Idea:** not yet implemented.
- **Deferred / Discontinued:** intentionally postponed or abandoned.

Partial results are not a mandate to resume every infrastructure experiment. Practical workloads take priority.

## Current priorities

6 December update: use the local agent on everyday tasks and record real blockers. Synthetic screening is paused by the owner; do not treat the historical research queue below as an active execution plan. Final Generalist/Coder selection, real coding acceptance, Harness proxy integration and remaining vision checks are open.

| ID | Task | Status | Issue |
| --- | --- | --- | --- |
| HAR-07 | Reactive UI | In progress / Partial | [#1](https://github.com/ktk-chaos/local_llm_chaos/issues/1) |
| HAR-08 | Generalist / Coder integration (historical Tiel issue) | Partial / real-use acceptance pending | [#2](https://github.com/ktk-chaos/local_llm_chaos/issues/2) |
| HAR-09 | [Reasoning Loop Guard / Strategy Recovery — AOE-01](research/reasoning-loop-guard/README.md) | Planned / research | — |
| HAR-06 | Durable task state and graceful stopping | In progress / Partial | [#3](https://github.com/ktk-chaos/local_llm_chaos/issues/3) |
| ML-01 | Agentic Benchmark 01 (extends INF-04) | Planned | [#4](https://github.com/ktk-chaos/local_llm_chaos/issues/4) |
| EVO-12 | Local self-audit | Partial | [#5](https://github.com/ktk-chaos/local_llm_chaos/issues/5) |

Model Lab uses isolated workspaces and real development tasks. Repair and from-scratch tracks are scored separately. No model superiority is claimed before testing.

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
| HAR-07 | Reactive UI | In progress / Partial | Scroll repair and Ambient/Stress visibility reported PASS; manual Idle/Working/Error/Virtue switching PASS. Standalone decoration preview accepted, integration pending. Next: integrate decoration, animate and bind actual events; full regressions pending. |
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

ML-01 is a new tracking ID for the benchmark agreed on 30 November 2026, derived from INF-04 rather than replacing it.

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
