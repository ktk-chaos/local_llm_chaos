# Architecture — Local LLM Chaos

Snapshot: 17 December 2026; documentation refreshed 18 December. Historical platform observations are retained where indicated. Research architecture, not a production deployment guide.

## 1. Purpose

Build a useful local personal agent for file organization, software development, PC maintenance and automation on consumer hardware. The local model is the executor; the operator owns scope, permissions and acceptance. External AI consultants can help with difficult blockers but are not a required inference dependency or automatic fallback.

Hermes and DeepSeek Harness are separate implementations of this concept. Hermes is the active agent environment; DeepSeek Harness is a separate historical research track. The local inference-profile integration has been observed on Hermes only. Neither requires the other to run. Migration is selective, not a wholesale replacement or a claim of feature parity.

## 2. Logical architecture

### 9 December update — Hermes 1.0 lab

```mermaid
flowchart TD
    U[Operator] --> I[Generalist profile]
    I -->|Native messaging or Kanban| C[Coder profile]
    C -->|Result| I
    I --> P[Profile proxy / PIS]
    C --> P
    P --> R[Single sequential inference slot]
    P <-->|Eligible saved state| D[Disk-backed KV snapshots]
    R --> M[Selected local model]
```

The new lab is separate from the historical Hermes and Harness installations. Native agent orchestration does not imply concurrent model execution. PIS uses upstream engine state persistence across model changes; it does not replace durable agent task state or session history. The integration has passed selected inference tests, not full restart, permission or endurance acceptance. See the [PIS experiment](../benchmarks/engines/persistent-inference-state-dec09.md).

### Shared architecture (historical and migration context)

```mermaid
flowchart TD
    U[Operator] --> H[Hermes]
    U --> D[DeepSeek Harness]
    H --> A[Local inference API / profile proxy]
    D -. proxy integration pending .-> A
    A --> P[PolyStrata native router]
    A -. manually selected reserve .-> L[llama.cpp router]
    P --> M[Selected GGUF model]
    L --> M
    M --> HW[CPU / RAM / GPU / SSD]
    H --> W[Authorized workspace and tools]
    D --> W
    H --> S[Skills and platform-specific adapters]
    D --> S
    W --> E[Artifacts and evidence]
    E --> V[Operator / independent verification]
```

This diagram represents logical dependencies, not simultaneous inference or an enforced security boundary. Each platform has its own state and provider configuration. The reserve engine is not an automatic failover.

## 3. Compute and inference

- Windows 11, Ryzen 5 2600X, 32 GB RAM, RTX 3070 8 GiB VRAM; GGUF weights on SSD.
- The last confirmed active stack uses Hermes Agent v1.0.4 and PolyStrata poly.14 (engine 0.1.66); llama.cpp b12973 is retained as a reference runtime. Round 1 and earlier smoke tests used earlier versions.
- Local OpenAI-compatible API separates the agent loop from model execution. Model switching is request-driven; one inference slot, no concurrent model inference or automatic cloud fallback.
- Quantization, expert placement, KV cache, prompt reuse and disk-backed weight access matter on this hardware. Do not equate total model size with VRAM requirement or token throughput with task success.

See [Engine Benchmark R1](../benchmarks/engines/README.md) for measured trade-offs and limitations.

### Current model configuration (17 December 2026)

- Generalist default: Inkling 2 Mini, configured context 262,144 tokens (256K).
- Coder: Qwen4 35B-A3B was previously confirmed for the profile; final selection remains open.
- Eight registered models share one sequential inference slot. Configuration is not proof of current model loading, full-window retrieval, all-model compatibility or autonomous task quality.

### Historical model registry and primary selection (29 November–1 December)

| Model | Role / modality | KV |
|---|---|---|
| Tiel Coder 35B-A3B MTP (last recorded UD-Q3_K_XL) | Primary model, owner-confirmed 1 December; integration acceptance incomplete | Not confirmed in this update |
| Qwen3.6-35B-A3B UD-Q4_K_XL | Previous primary; reference model, vision configured | Q8_0 |
| Gemma 4 26B-A4B QAT UD-Q4_K_XL | Alternative; CPU vision projector | int8 |
| Inkling 2 Mini AD IQ3_S | Text-only alternative | FP16 |

The 29 November registry snapshot recorded context 131072 and Harness maxTokens 16384 for Qwen, Gemma and Inkling. Configured context is not measured usable context. Tiel Coder was subsequently registered and loaded, with API generation, MTP and real Harness tool calls observed; full integration acceptance remains pending (HAR-08). That historical primary selection does not independently confirm Tiel-specific cache or context settings. MTP and vision support are model/backend-specific.

### 6 December update: profile-aware inference defaults

The v2.9 launcher introduces a local intermediary API between Hermes and the inference engine. The model catalog contains seven registered entries. The reference engine is selected separately; the proxy does not introduce parallel inference. The current model choice is request-driven.

Two global modes select sampling defaults for subsequent requests: Performance (greedy temperature default) and Quality (model-specific defaults). An explicit request temperature takes precedence; thinking is a separate setting. A Quality label does not guarantee better answers, and temperature zero does not establish a universal MTP behavior. Profile changes are guarded against active proxy requests. This is not a per-session control or a global scheduler.

Hermes uses a local runtime plugin, Chaos Inference v0.1.0, to expose the selector. The control route is mediated by the backend rather than permitting arbitrary browser-origin requests to the proxy; existing authentication and origin restrictions should remain intact. API streaming, basic generation, and observed Hermes integration passed in recorded local scenarios. Harness through the proxy, standalone portability and complete rollback acceptance remain pending. Source redistribution is not part of this update.

Earlier evaluated configurations included Ornith, Occamy, KAT-Coder, MeroMero and Qwen4; see [near-full context observations](../benchmarks/engines/near-full-context-dec06.md). The historical registry above is not a current catalog export. Final Generalist/Coder selection is open.

## 4. Capability architecture: native first

Use the installed platform's native mechanisms first, then compatible existing integrations, then minimal custom code for a demonstrated gap. A shared concept does not imply shared implementation. Review licenses, dependencies, permissions, local inference support, Windows compatibility and rollback before installation.

| Capability | Hermes implementation | Harness implementation |
|---|---|---|
| Agent execution | Native loop, tools, sessions | Native loop, tools, sessions |
| Instructions | SOUL and platform Skills | Persona, AGENTS.md and Skills |
| Knowledge and experience | Native memory; Dreaming consolidation and Curator lifecycle | Native session/context mechanisms; no equivalent maintenance migration accepted |
| Task continuity | Native session history; artifact checkpoints as needed | Native To-dos plus proposed Task Ledger / existing PROGRESS.md |
| Execution control | Native Hard Stop; Readonly Guard integration | Tool Governor; proposed graceful stop via Steering |
| Independent review | EGM adaptation, sequential delegation | No accepted EGM migration |
| Session audit | Custom parser-first SELF-AUDIT | Not migrated |
| Skill optimization | Manual DSPy/GEPA experiments | Not migrated |
| UI | Motion Blue; Evolution Center | Reactive UI plugin |
| Shared engineering tools | Skills and local adapters | Eight shared Skills discovered; execution coverage incomplete |

The table is a capability map, not an acceptance certificate. Platform-specific details and migration decisions belong in separate documents.

## 5. Task execution and durable state

The project favors a single local executor over concurrent multi-agent inference. Sequential review/delegation may be useful when evidence justifies the extra context and time.

```mermaid
flowchart LR
    A[Scope and acceptance criteria] --> B[Decompose]
    B --> C[Execute one active block]
    C --> D[Verify artifacts]
    D --> E[Checkpoint]
    E --> F{More work?}
    F -->|Yes| C
    F -->|No or blocked| G[Result or handoff]
```

For large tasks, the proposed portable Task Ledger protocol uses the native task list for operational progress and an existing Markdown checkpoint for verified durable state. Record goal, scope, current step, changed files, evidence, unresolved risks and exact next action. Do not duplicate queues or mark work done on the model's assertion. Small tasks do not require the full ritual.

Harness todo_write and instruction changes are confirmed; persistence across compaction, restart and model changes is not accepted. The Task Ledger Skill, optional controller and Task Center are not deployed. A controller is justified only by a proven gap in native behavior.

## 6. Context and memory

Separate transient inference context, platform session history, persistent knowledge, reusable Skills and verified project checkpoints. A summary is not a new authorization or a substitute for evidence.

Hermes memory maintenance has separate responsibilities: Dreaming consolidates memory and proposes changes, Curator manages lifecycle, GEPA proposes skill improvements. Dreaming is paused at the snapshot, Curator is prune-only, GEPA manual only; automatic live Skill replacement is prohibited. Maintenance coordination is partial, not a global atomic lock. The 6 December restart-recovery repair distinguishes historical outcome from verified process liveness, restoring controls when known maintenance processes are absent; see [Failure Atlas](failure-atlas.md#evo-f07--historical-action-outcome-mistaken-for-process-liveness-fixed--targeted). This does not establish exclusion across scheduled jobs and inference.

Harness uses native compaction. A local YAML preset adjustment reduced headroom from 65536 to 8192 tokens, with thresholdRatio 0.8 and retainRatio 0.16; maxTokens reduced to 16384. Calculated threshold moved from about 25% to 80% of 128K. Preliminary observation reached about 63.8K without compaction; full threshold and recovery not verified. Updates may overwrite the preset changes. No core JS modification.

## 7. Engineering skills and learning

Shared library discovered by Harness: dependency-doctor, scope-creep-detector, caveman, ui-ux-pro-max, ponytail, grill-for-unknowns, graphify, archify. Discovery is not execution acceptance. Graphify uses a fixed local model; Archify relies on existing Hermes-installed files and local runtimes, not a running Hermes process. Keep platform-specific adapters explicit.

Learning means improving instructions, skills and reusable experience, not modifying model weights. Hermes GEPA candidates were rejected despite metric improvements; retain original skills and evaluate on real tasks before promotion. SELF-AUDIT is parser-first, read-only and partially accepted. EGM fresh-context review uses the same local model sequentially; this reduces shared history but is not independent model judgment or a security boundary.

## 8. Control, evidence and safety

Separate three concerns:
- Permissions: constrain filesystem/tool access, require operator approval for destructive or expanded scope.
- Execution control: detect repetition, limit tool/step budgets, preserve a handoff before stopping where possible.
- Acceptance: inspect actual artifacts, test outputs and independently check requirements.

Hermes Hard Stop and Readonly Guard have demonstrated selected checks, not complete coverage. Harness Tool Governor is installed with 30 tools/turn, 25 steps/turn and repetition/failure thresholds of 3; strict accounting and graceful finalization are not guaranteed. Inference-internal reasoning loops are a distinct problem. Proposed Soft Stop uses Steering at safe step boundaries with grace steps; not accepted or deployed.

Historical Verifier Core research is retained separately; it is not an active mandatory protected gate. A software workspace policy or prompt is not OS isolation. A genuinely protected verifier would require independent permissions, trusted contracts and receipts, and restricted execution of untrusted code; those guarantees are not established in the current stack.

## 9. Storage and isolation

Conceptual layout (not literal machine paths):
```text
runtime/       # engines and language runtimes
models/        # SSD-hosted weights
platforms/     # separate Hermes and Harness installations/state
skills/        # shared skills and explicit adapters
workspace/     # authorized project artifacts and checkpoints
backups/       # rollback copies
research/      # benchmark logs, evidence and experiments
```

Separate current and legacy installations, preserve backups, avoid simultaneous launch of duplicate instances. Launcher coordinates local startup and shared resource ownership; full acceptance remains partial. Do not expose credentials, private session history or local absolute paths in public documentation. No claim of OS-level sandboxing.

## 10. Current state and design boundaries

| Area | Status |
|---|---|
| Local router and eight registered catalog entries | Operational in observed scenarios; individual full acceptance varies |
| v2.9 local profile proxy / Hermes selector | Observed integration PASS; Harness route pending |
| Separate Hermes and Harness Web environments | Operational |
| Shared Skills | Discovery PASS; execution incomplete |
| Context preset adjustment | Configuration PASS; preliminary runtime evidence |
| Governor / launcher / Hermes maintenance | Partial PASS |
| Reactive UI | Targeted scroll and manual state repairs reported; full reactive integration pending |
| Task Ledger / Soft Stop | Proposed / partial native groundwork |
| Protected verifier / automatic skill evolution | Not active accepted capabilities |

Avoid parallel inference, duplicate schedulers, speculative infrastructure and automatic live skill replacement. Prefer real workloads, reversible changes and evidence proportional to risk. A successful build, installation or model self-report is not acceptance.

## 11. Documentation boundaries

This document describes shared architecture and the recorded implementation snapshot. The [Hermes platform architecture](platforms/hermes.md) documents native, third-party and custom mechanisms and their observed acceptance. The [DeepSeek Harness architecture](platforms/deepseek-harness.md) covers native extensions, the early compaction workaround and current development. See the [migration map](platforms/migration.md) for capability-level decisions and acceptance boundaries. See [Roadmap](../ROADMAP.md) for work IDs and current priorities.

Source: recorded project checkpoints dated 29 November through 17 December 2026, plus the historical Harness work plan where explicitly identified. Sanitized synthesis, not a new local inspection. No private source links or credentials included.
