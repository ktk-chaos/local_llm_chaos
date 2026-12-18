# Local LLM Chaos

**Local AI agents on consumer hardware. Experiments, benchmarks, plugins and infrastructure.**

Real workloads. Limited VRAM. Documented experiments and failures.

> **Status:** Active research and development. Not a production-ready agent distribution. This repository contains selected, reviewed research material from ongoing local experiments. It is not a complete distribution or a release schedule.

## What is this?

This is primarily a personal research log, not a product. If documenting my chaos helps someone else avoid the same chaos, this repository has served its purpose.

**Start here:** [Failure Atlas](docs/failure-atlas.md) · [Engine benchmark](benchmarks/engines/README.md) · [Configuration examples](examples/README.md) · [Discussions](https://github.com/ktk-chaos/local_llm_chaos/discussions) · [Contributing](CONTRIBUTING.md)

Local LLM Chaos explores how far a practical, fully local AI agent can go on an ordinary Windows PC. The goal is not merely to run a language model, but to build an agent capable of working with files, writing code, diagnosing technical problems and completing multi-step tasks using tools.

The project investigates the entire stack: inference engines, models, agent harnesses, skills, context management, verification and user interfaces. Cloud assistants may help with research and review; the target agent's inference remains local.

## Hardware

| Component | Test platform |
| --- | --- |
| GPU | NVIDIA RTX 3070 — 8 GB VRAM |
| CPU | AMD Ryzen 5 2600X — 6 cores / 12 threads |
| RAM | 32 GB |
| OS | Windows 11 |
| Model storage | SSD |

Limited VRAM is a design constraint, not an exception to the benchmark.

## Architecture

```mermaid
flowchart TD
    U[User] --> H[DeepSeek Harness]
    U --> E[Hermes Agent]
    H -. proxy integration pending .-> A[Local profile proxy]
    E --> A
    A --> R[PolyStrata local router]
    R --> M[Local GGUF models]
    H --> S[Agent skills and tools]
    E --> S
    S --> W[Local workspace]
    W --> V[Verification and human acceptance]
```

Conceptual architecture: the two agent environments remain separate. Model inference is sequential, with one active inference slot; llama.cpp is retained as a reference runtime. Hermes is verified through the local profile proxy; the Harness route through that proxy still awaits runtime acceptance.

### Current test stack

Snapshot: 17 December 2026 (last confirmed local configuration; documentation refreshed 18 December).

| Layer | Component |
| --- | --- |
| Agent harness (historical track) | DeepSeek Harness 0.2.2-rc.5 |
| Active agent environment | Hermes Agent v1.0.4; earlier installations retained separately |
| Active inference engine | PolyStrata poly.14 (engine 0.1.66); earlier benchmark results remain version-specific |
| Reference engine | llama.cpp b12973 |
| Inference state | Independent agent and inference lifecycles; experimental Persistent Inference State (PIS). Published v0.2 results are historical; implementation source is not included. |
| Generalist (last confirmed default) | Inkling 2 Mini — 262,144 tokens configured (256K) |
| Coder (previously confirmed profile) | Qwen4 35B-A3B; final model selection remains open |
| Model catalog | Eight registered models; model-dependent context settings; one sequential inference slot |
| Historical Harness context / output budget | 131,072 / 16,384 tokens (separate older configuration) |

The configured 256K window is not a measured full-window retrieval or endurance result. The currently loaded model is not established by this snapshot. Earlier Ornith, Occamy, MeroMero and Tiel Coder observations remain historical; they are not current default assignments. The Performance/Quality control is a global sampling-default selector, not a model change or per-chat setting. Recorded configurations are not universal hardware requirements or compatibility guarantees.

### Hermes 1.0 migration and persistent inference state

The new lab uses native Bot Chat / agent messaging and Kanban with two independent model profiles sharing one sequential inference slot. The local inference layer can preserve eligible KV state across model switches. In recorded agent-message and Kanban runs, approximately 52K and 68K tokens were restored with 99.72% and 99.75% prompt reuse, respectively. These are inference acceptance results, not proof of autonomous coding reliability or long-run stability. See [PIS experiment](benchmarks/engines/persistent-inference-state-dec09.md) and [migration map](docs/platforms/migration.md).

> **Migration note (9 December 2026):** Hermes Agent v1.0 introduces native capabilities that overlap with earlier local experiments. Revisit those decisions after migration: prefer the upstream implementation where it covers the actual requirements, retain only the missing behavior, and validate before retiring a local adaptation. Historical results remain valid for their original versions; they are not current v1.0 acceptance claims.

### Independent runtime and on-demand inference

The agent interface can remain available while inference services are stopped or model weights are unloaded. In one recorded manual sleep/wake cycle, observed GPU memory fell by 6.37 GiB and system RAM by 13.24 GiB; the next conversational request restored 22,845 prompt tokens (99.899% reuse). Independent service lifecycle and manually triggered scheduled startup passed the recorded checks. Full UI acceptance, actual Windows reboot/sign-in and crash recovery remain open. See [runtime lifecycle report](benchmarks/engines/runtime-lifecycle-dec13.md).

### Target direction — Generalist and Coder

The project aims to select two complementary local models for general reasoning/research and coding/diagnostics, sharing the same agent infrastructure and one sequential inference slot. Final model selection remains open. Synthetic screening has been stopped in favor of daily workloads and recording actual blockers. See [Model Lab](research/model-lab/README.md).

Agent reliability research now extends beyond repeated reasoning to strategy stagnation, evidence-seeking behavior and bounded recovery. [AOE-01](research/reasoning-loop-guard/README.md), [Poison Level](research/poison-level/README.md) and [Epistemic Awareness](benchmarks/epistemic-awareness/README.md) are planned research, not deployed capabilities.

## Roadmap and development

See the [project roadmap](ROADMAP.md) and [active issues](https://github.com/ktk-chaos/local_llm_chaos/issues) for current priorities, completed work and documented limitations.

## Architecture documentation

See [Architecture](docs/architecture.md) for the shared design, platform-specific capability map, inference, memory, skills and verification boundaries.
- [Skills catalog](docs/skills.md) — shared and platform-specific Skills, upstream sources and local adaptations.
- [PowerShell launcher guide](docs/guides/powershell-launcher.md) — adaptable Windows startup, readiness and process ownership patterns.

See [Failure Atlas](docs/failure-atlas.md) for observed failures, diagnostic evidence, fixes and unresolved limitations.

## Published experiments

- [Inference Engine Benchmark — Round 1](benchmarks/engines/README.md): four runtimes, real agent workload, throughput, memory and failure analysis.
- [Qwen4 engine report](benchmarks/engines/qwen4-polystrata-poly10.md): separate direct-API experiment.
- [Near-full 128K on 8 GiB VRAM](benchmarks/engines/near-full-context-dec06.md): cold retrieval and decode observations; not a controlled model ranking.
- [Persistent Inference State and Hermes 1.0](benchmarks/engines/persistent-inference-state-dec09.md): model switching, disk-backed state reuse, streaming tools and real agent handoffs on consumer hardware.
- [Independent runtime and on-demand inference](benchmarks/engines/runtime-lifecycle-dec13.md): model unloading, observed memory savings, state restoration, lifecycle controls and scheduled-startup acceptance.

## Research tracks

| Track | Scope | Status |
| --- | --- | --- |
| Engine Benchmark | Compare inference engines on actual agent workloads | Initial comparative runs documented; further controls needed |
| Model Lab | Generalist / Coder selection and real tasks | Screening complete for selected configurations; final selection open |
| Agent skills | Shared reusable skills, tool discovery and execution | Discovery verified; execution validation incomplete |
| Context management | Compaction thresholds, reasoning loops and tool budgets | Corrected threshold observed; recovery remains partial |
| Verifier | Deterministic checks of agent-produced artifacts | Deferred; historical v0.1.3 prototype tested |
| Self-Audit | Evidence-based diagnosis of completed agent sessions | v0.1.1 installed; partial pass, final routing/budget regression failed |
| Reactive UI | Custom state-aware theme for DeepSeek Harness | Historical track; scrolling and manual state switching reported PASS; event-binding implementation reported, runtime acceptance pending |
| Reasoning Loop Guard (HAR-09) | Reasoning and strategy stagnation detection, interruption and recovery | Planned research; architecture undecided |
| Poison Level | Deterministic degradation telemetry and manual Emergency Checkpoint | Concept; not implemented |
| Epistemic Awareness | Evaluate behavior under missing evidence, capabilities and knowledge | Planned benchmark; no scores |
| Adaptive Inference Performance | Cache redistribution and useful generation throughput | Open research; owner-reported observations |
| Persistent Inference State | Disk-backed KV state across sequential model switches | Published v0.2 historical results; observed sleep/wake restore passed, restart/endurance remain partial |
| Runtime lifecycle | Independent agent and inference services | Service lifecycle and scheduled cold start passed; UI and reboot/recovery acceptance pending |
| UI runtime debugging | Evidence-driven DOM and CSS diagnostics | Planned Skill; not implemented |

### Model Lab — Benchmark 01 (paused historical protocol)

The original protocol uses a real plugin development task rather than a synthetic prompt. Comparative runs are paused; this section is not an active test queue.

- **Tiel Coder:** repair and complete an existing implementation; separate repair track.
- **Qwable v1, NSC-ACE-SABER, Qwopus v1:** independent implementations from scratch using the same specification and references.
- **REAP-48 v2:** separate resource-efficiency experiment.

Primary outcome: independently verified task completion without user intervention. Secondary metrics include runtime, tool calls, errors, token consumption, RAM/VRAM usage and visual acceptance.

No comparative autonomous coding benchmark results are claimed for this protocol. The separate near-full-context report is a configuration-level retrieval experiment.

## Apple of Eden (AOE)

Apple of Eden is a cross-track classification for moonshot research into fundamental limitations of agent systems for which no known universal solution or reliable general guarantee exists. It is not a subsystem, a release status, or a replacement for existing research tracks and task IDs. Bounded practical solutions may be achievable even when the general problem remains open.

- **[AOE-01 — Reasoning Loop Guard / Strategy Recovery](research/reasoning-loop-guard/README.md)** (HAR-09): distinguish pathological reasoning and unproductive strategies from productive iteration; investigate bounded recovery. Related: [Poison Level and Emergency Checkpoint](research/poison-level/README.md).
- **[AOE-02 — Recursive Self-Improvement (RSI)](research/controlled-evolution/README.md#recursive-self-improvement--open-research)** (related to EVO): determine when further self-improvement ceases to be beneficial and detect cumulative degradation. Theoretical research only.
- **[Project Adam](research/project-adam/README.md)** — *Something… chaotic.*

## Research principles

- Measure time to a verified result, not just tokens per second.
- Record exact model files, quantization, runtime versions and relevant settings.
- Separate observed results from hypotheses and plans.
- Preserve failed runs and document limitations.
- Keep agent workspaces isolated for comparative tests.
- Require explicit verification before declaring a task complete.
- Avoid exposing credentials, private logs or machine-specific secrets.
- Credit upstream authors and distinguish adapted code, architectural references and independently authored work; preserve applicable licenses and document changes.

## Planned repository layout

```text
examples/       Reviewed configuration examples and fragments
benchmarks/     Model and inference-engine experiments
runtime/        Runtime configuration and reproducible setup
harness/        Harness configuration and patches
hermes/         Hermes-specific integration
plugins/        Custom plugins and verification tools
skills/         Reusable agent skills
scripts/        Launchers and automation
docs/           Architecture, guides and roadmap
research/       Investigations and failure analysis
```

Directories listed above are planned, not a claim that their contents are already available.

## Installation and reproducibility

A complete installation guide is not available yet. The first [configuration examples](examples/README.md) are now available: four PolyStrata router configurations, the llama.cpp reserve configuration and a version-specific Harness compaction fragment with rollback instructions. They are derived from reviewed local artifacts; sanitized examples have not been independently executed. These examples are historical snapshots, not the current model catalog. Remaining reproducibility details and benchmark fixtures are incomplete.

## Upstream projects

- [llama.cpp](https://github.com/ggml-org/llama.cpp)
- [PolyStrata](https://github.com/simplexai-labs/PolyStrata)

Local LLM Chaos is an independent integration and research project, not an official distribution of its upstream components.

## License

Built by people, for people. Original Local LLM Chaos contributions are licensed under [PolyForm Noncommercial 1.0.0](LICENSE) with an [additional individual-use permission](ADDITIONAL_PERMISSION.md) for independent professional work, including freelance work. Commercial redistribution and organizational use outside the granted permissions require a separate agreement. This is a source-available project, not an OSI open-source license.

Required Notice: Copyright 2026 Local LLM Chaos contributors (https://github.com/ktk-chaos/local_llm_chaos). Third-party components retain their respective licenses. See [Third-party provenance and notices](THIRD_PARTY_NOTICES.md) for recorded upstream repositories and pending redistribution review.

## Research notes

- [Controlled Evolution](research/controlled-evolution/README.md) — memory maintenance, Skill optimization, rejected candidates and coordination limits.
- [SELF-AUDIT](research/self-audit/README.md) — parser-first diagnosis, evidence contracts and acceptance failures.
- [Task Ledger](research/task-ledger/README.md) — durable checkpoints, native To-dos and Guard observability.
- [Soft Stop](research/soft-stop/README.md) — graceful termination, steering and emergency cancellation boundaries.
- [Verifier Core](research/verifier-core/README.md) — deferred architecture research, historical pilots, trust boundaries and static audit notes.
- [Context Management](research/context-management/README.md) — hidden compaction threshold, configuration correction and evidence limits.
- [Model Lab](research/model-lab/README.md) — Generalist/Coder target direction and historical agentic benchmark protocol; final model selection open.
- [Epistemic Awareness Benchmark](benchmarks/epistemic-awareness/README.md) — planned evaluation of uncertainty, information seeking and blocker recognition.
- [Poison Level](research/poison-level/README.md) — proposed deterministic degradation index and manual emergency checkpoint.
- [Funny Things](research/funny-things/README.md) — compact observations and practical engineering discoveries.
- [Reasoning Loop Guard — AOE-01](research/reasoning-loop-guard/README.md) — HAR-09, planned stream-level reasoning safeguards.
- [Agent Guardrails](research/agent-guardrails/README.md) — execution limits, permission boundaries and observed failure modes.
- [Chaos Crew](research/chaos-crew/README.md) — historical multi-agent experiment and the decision to return to a single primary agent.
- [Performance Lab](research/performance-lab/README.md) — baseline local telemetry and future agent effectiveness research.
- [Engineering Router](research/engineering-router/README.md) — pre-inference engineering Skill selection, deduplication and observed limitations.
- [Reactive UI](research/reactive-ui/README.md) — native Harness extension architecture, layout preservation and manual state acceptance.
- [ui-runtime-debugging](research/ui-runtime-debugging/README.md) — planned DOM/computed-style inspection protocol.
