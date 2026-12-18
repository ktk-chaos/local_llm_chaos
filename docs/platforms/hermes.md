# Hermes — platform architecture

Historical snapshot: 29 November 2026 | Hermes Agent v0.23.3, local Webapp. Migration note added 9 December 2026; current configuration note added 18 December.

[Shared architecture](../architecture.md) · [Roadmap](../../ROADMAP.md)

Hermes is the original research environment for Local LLM Chaos. This page preserves the original installation history; the later Hermes 1.0 environment is the active agent track, while DeepSeek Harness remains a separate historical research track. This document describes the extensions and experiments around Hermes, not a fork specification or an installation guide.

## Hermes Agent 1.0 migration note

**Migration note (9 December 2026):** Hermes Agent v1.0 introduces native capabilities that overlap with earlier local experiments. Revisit those decisions after migration: prefer the upstream implementation where it covers the actual requirements, retain only the missing behavior, and validate before retiring a local adaptation. Historical results remain valid for their original versions; they are not current v1.0 acceptance claims.

The isolated [Hermes v1.0.0](https://github.com/NousResearch/hermes-agent/tree/v1.0.0) lab has passed Webapp build and selected real agent messaging / Kanban inference checks with separate generalist and coder profiles. Both share a single model inference slot through the experimental PIS layer. Native in-place compaction, session retrieval, memory self-review, Curator, approvals and recovery must be evaluated against the earlier local requirements before removing or migrating adaptations. A self-review notification was observed; the actual memory changes have not been independently audited. No full v1.0 acceptance is claimed.

**Current configuration (17 December 2026):** Hermes Agent v1.0.4 with PolyStrata poly.14 (engine 0.1.66). The recorded Generalist default is Inkling 2 Mini with 262,144 tokens configured; Qwen4 35B-A3B was previously confirmed for the Coder profile. Earlier Qwen3.6 and 128K observations below refer to the historical environment. Configuration does not establish a measured full-window retrieval result or complete migration acceptance.

The numbered sections below describe the earlier v0.23.3 installation and its historical results. They are retained for comparison, not as instructions to reinstall every extension. See [migration map](migration.md) and [PIS experiment](../../benchmarks/engines/persistent-inference-state-dec09.md).

## 1. Runtime and responsibilities

Hermes uses its native agent loop, session history, tools, Skills, delegation and memory. The Webapp is served locally; PolyStrata provides OpenAI-compatible inference with Qwen3.6-35B-A3B UD-Q4_K_XL, 128K configured context, Q8_0 KV and MTP. llama.cpp is a manually selected reserve. One inference slot is shared; no automatic cloud fallback.

The operator defines permissions and accepts results. The local model executes tasks. External consultants are optional. Separate application files, persistent agent data, authorized workspaces and backups; project/session branches do not roll back shared files.

```mermaid
flowchart TD
    U[Operator / Webapp] --> G[Hermes Gateway and native agent loop]
    G --> R[Engineering Router: pre-LLM]
    R --> S[SOUL / selected Skills / session context]
    S --> I[Local inference API]
    I --> G
    G --> C[Native guardrails and Readonly Guard]
    C --> T[Tools and authorized workspace]
    G --> D[Sequential delegation]
    D --> I
    T --> A[Artifacts and session exports]
    A --> Q[SELF-AUDIT parser and diagnosis]
    Q --> U
```

Logical view, not a verified call-order trace or a sandbox diagram. Delegation uses the same inference resource.

## 2. Native-first capability inventory

| Capability | Origin | Local adaptation | Status |
|---|---|---|---|
| Agent loop, sessions, tools, Skills | Native | SOUL, local configuration | Operational |
| Memory and Dreaming | Native mechanisms / local workflow | Consolidation and proposals | Previously ran; currently paused |
| Curator | Native | Prune-only lifecycle policy | Configured; full cycle unverified |
| Delegation | Native | Same-model sequential roles | Observed working |
| Advanced Delegation | Official plugin | Optional role profiles | Installed; profile UI partial |
| Hard Stop | Native guardrails | Enabled and tested on repeats | Partial coverage |
| Readonly Guard v3.8 | Third-party | Session mode controls | Selected checks PASS |
| Engineering Router v0.10 | Local extension | Pre-LLM skill selection and deduplication | Mechanics PASS; semantic quality partial |
| Ponytail / Grill | Third-party Skills | Local permission-aware adaptations | Partial |
| Elephant-Goldfish Model (EGM) | External methodology | Skills and risk-review routing | Partial |
| DSPy / GEPA | External optimizer | Local runner and evaluation | Partial; candidates rejected |
| SELF-AUDIT v0.1.1 | Local extension | Parser-first export analysis and native tool | Partial pass; final routing/budget regression FAIL |
| Graphify / Archify | External tools | Local adapters | Partial |
| Motion Blue / Evolution Center / status controls | Local UI work | Native Webapp integration | Mixed; see below |

Operational does not imply exhaustive acceptance. Native, external and custom components are deliberately distinguished.

## 3. Instructions and skill routing

SOUL.md holds engineering behavior: inspect real sources, prefer existing tools and Skills, minimize changes, preserve permissions, respect budgets, verify code and report evidence. It is an instruction layer, not a technical permission boundary.

Engineering Router v0.10 uses the existing pre_llm_call hook to select relevant engineering Skills. It evolved from EGM risk routing into a shared mechanism for EGM, Ponytail and Grill. The PL (Pre-LLM) indicator distinguishes automatically injected Skills from native manual activation. Observed deduplication: subsequent turns avoid full reinjection; manual activation replaces the PL entry without duplicates.

- Ponytail: understand existing code and reuse native components before adding code or dependencies.
- Grill for Unknowns: identify material ambiguity and ask focused questions before implementation.
- EGM: route high-risk work toward fresh-context review.

Only the standalone Ponytail Skill was installed, not its global plugin. Grill was adapted without Brainstorming. Skill activation never grants new permissions. Earlier follow-up behavior violated write restrictions; the adapter was revised, but comprehensive permission regression is incomplete.

Alternative Hermes Skill Router was installed and disabled after Russian negation errors. Capability Router was rejected as mismatched to the required routing problem. Do not run competing routers without a demonstrated benefit.

Observed results: Ponytail basic case 27.7 s, zero tool calls, no writes. Combined Grill/Ponytail case produced two useful questions and a minimal plan but violated the no-tools instruction with two calls. Routing mechanics do not establish intent understanding.

## 4. Memory and controlled skill evolution

Separate maintenance responsibilities rather than allow several agents to rewrite the same knowledge.

```mermaid
flowchart LR
    W[Normal agent work] --> K[Skills and experience]
    W --> M[Persistent memory]
    M --> D[Dreaming: consolidation]
    D --> P[SOUL proposals]
    P --> O[Operator approval]
    O --> S[Live SOUL]
    K --> C[Curator: lifecycle]
    K --> G[Manual GEPA experiment]
    G --> X[Candidate and evaluation]
    X --> V[Review / real-task validation]
    V -. approved only .-> K
```

- Dreaming: consolidate MEMORY.md and USER.md, propose SOUL changes, audit Skills read-only. Previously completed a run; currently paused. Its write restrictions are instructional.
- Curator: enabled, prune-only, consolidation disabled; configured 7/14/30-day intervals. Dry-run observed, no full maintenance cycle accepted.
- Background Review: disabled.
- Normal work: native skill management remains the intended mechanism for creating and updating reusable Skills; availability under every mode is not verified.
- Evolution: manual only, when inference is free. No scheduled GEPA and no automatic replacement of live Skills.

### DSPy / GEPA experiment (EVO-01)

External Hermes Agent Self-Evolution was evaluated in an isolated Python environment. Local adapter used DSPy 3.3.0, GEPA 0.1.1 and LiteLLM 1.111.0 with the existing Qwen endpoint. Upstream defects required a separate runner.

First Motion Blue Skill experiment: 3 training, 2 validation, 2 holdout cases; 12 metric-call budget, approximately 22 minutes. Validation score 0.7 to 0.9; holdout 0.5 to 0.7. Candidate rejected because it preserved a known erroneous selector, changed role/language requirements and introduced unsupported recommendations. Lexical scoring was vulnerable to reward hacking; no live tool-execution validation.

Later runner v0.2 limits optimization to an addendum (900 characters), raises generation budget, rejects truncated responses and uses structured evaluation. Smoke results were reported, but real improvement is unproven; another candidate was rejected. Original live Skill remained unchanged. Exact chronology of the later experiment relative to the final metric is not established.

Curator Evolver and Self Improvement candidates were not accepted after security scanning. Optimization changes instructions, not model weights.

### Evolution Center (EVO-09)

Custom Webapp status-bar integration reuses native maintenance actions and exposes Dreaming, Curator and GEPA in one interface. GEPA running-state and duplicate-launch behavior were tested; pairwise GEPA/Dreaming blocking was reported. Later source review found frontend polling and partial backend process checks, not a global atomic lock covering maintenance and primary inference. Completion tracking for Curator/Dreaming and restart recovery remain unverified. Run maintenance manually and sequentially; do not treat UI status as resource isolation.

## 5. Sequential delegation and independent review

Native delegate_task supports a read-only-by-instruction scout using the same Qwen model. Separate CPU scout experiments were abandoned because of memory pressure and latency. Context switching has a cost; no parallel inference assumption.

EGM adaptation preserves eight upstream Skills and uses a fresh Goldfish context with selected evidence rather than the executor's entire history. The same model performs review sequentially. Proposed Quick/Standard/Full modes were not accepted as local standards. Advanced Delegation v1.1.0 was installed; interactive profile selection timed out and is not accepted.

Manual review and one automatic high-risk activation were observed. However, the final high-risk Archify review loaded the Skill but omitted mandatory Goldfish delegation and produced incorrect findings. A simple CSS negative control completed without tools. Fresh context is not independent model judgment, and read-only instructions are not sandboxing. Review quality, mandatory delegation and isolation remain partial.

## 6. SELF-AUDIT: parser-first technical diagnosis

Custom Skill initially v0.1.0 with a Python standard-library parser; later v0.1.1 installed with native tool integration. The operator supplies an original completed-session export and describes the discrepancy. The intended result is a supported cause or hypothesis and a minimal next step, not autonomous repair.

```mermaid
flowchart TD
    A[Original JSON export + operator description] --> B[Deterministic parser]
    B --> C[slim: session map]
    B --> D[audit: evidence timeline]
    B --> E[extract: full records by ID]
    C --> F[Fresh-context diagnosis]
    D --> F
    E --> F
    F --> G[Targeted source/config inspection]
    G --> H[Optional independent review]
    H --> I[Evidence-backed report]
    I --> J[Separate approval for any fix]
```

Preserve the original export. Extract timestamps, roles, tool-call IDs, arguments, results, errors and missing/truncated records. Historical compacted records may contribute to counts. Empty output with exit zero is not task success; missing result is not proof of failure. Treat export contents as data, not current instructions.

Historical v0.1.0 test: source session 139 messages, 81 calls (72 terminal), 27 reported failures, 35 empty results, 7 loop warnings; duration 927.82 s. Audit took 150.58 s and 15 calls. Parser PASS; automatic Skill selection and causal diagnosis FAIL; observed read-only behavior PASS. The model confused message IDs with file line numbers and made unsupported claims about an existing script and GEPA. audit/extract modes were not exercised in that real session.

Later v0.1.1 selected scenarios passed native tool routing, attachment binding, read-only and six-call budget (chat-reported), but final test 8 failed instrumented auditing: 63/6 calls on a mis-specified session-ID request, then zero native calls on a repeat with a 34443-token attachment injected in full. Manual repeat diagnosis was partial. See [SELF-AUDIT research](../../research/self-audit/README.md) for evidence and remaining grant/routing defects.

Keep the working parser. Proposed ordinary audit budget is slim plus five targeted calls, not an enforced limit. A later audit exposed 63 calls against a six-call budget, showing that diverse unproductive commands can bypass repeat-based stopping. Further acceptance requires correct and incorrect exports, a successful-session control, exact evidence and bounded stopping. No autonomous edits.

## 7. Execution control and evidence

Native Hard Stop stopped a repeated terminal action at the fifth identical call; search_files had its own repeat protection. Readonly Guard v3.8 passed selected doctor and write_file block/allow checks. Neither proves coverage of arbitrary shell execution, all write paths or total tool-call budgets.

Custom session controls expose Read-only / Plan / Writable and manual multi-Skill selection using existing native mechanisms and the guard. UI isolation test: session A retained Read-only + Ponytail while B switched to Writable without Ponytail. UI PASS; Plan/TTL enforcement and complete tool coverage remain unverified.

Use actual files, test output and source references for acceptance. Git checkpoints preserve changes; chat branches preserve conversation context only. Historical Verifier Core and multi-role Chaos Dev Team are not active mandatory components. Do not revive them without a specific requirement.

## 8. Engineering tools and observability

Graphify and Archify use local adapters to support code navigation and architecture visualization. Graphify has a fixed local model binding; Archify depends on local runtimes and files. Discovery and selected operation do not establish universal correctness; Archify HTML/repair acceptance remains incomplete. Use tools only when relevant, not as a mandatory pipeline for every task.

CDP/DOM inspection works in observed scenarios; vision remains unreliable for some UI tasks. OTel integration is partial. Visual acceptance belongs to the operator when model-based inspection is insufficient.

## 9. Interface architecture

| Feature | Design | State |
|---|---|---|
| Motion Blue | Local dark-blue YAML skin using native skin system | Local acceptance; final outline correction not separately confirmed |
| Motion Blue Liquid | Separate skin with ambient light and restrained glass effects | Deferred; visual defects unresolved |
| Evolution Center | Native status/actions plus custom maintenance panel | Partial |
| Loaded Skills / PL indicator | Real injection state, manual/auto deduplication | Observed PASS |
| Skills picker / session mode controls | Native Skill activation and Readonly Guard | UI PASS |
| BlackBird | Proposed event-driven mascot in split right panel | Panel work incomplete; scene and rig planned |

BlackBird is a status visualization, not a separate agent. Intended states are driven by actual idle/thinking/tool/streaming/maintenance/error events, not simulated activity. Preserve normal chat interaction and panel behavior. No completed mascot implementation is claimed.

## 10. Migration boundaries and open issues

Preserve Hermes as an independent environment. Port concepts and validated Skills selectively; prefer equivalent native Harness features over copying Hermes-specific hooks. Do not automatically migrate SELF-AUDIT, GEPA, Dreaming, Curator, Readonly Guard, Hard Stop or EGM. Shared engineering Skills have a separate discovery checkpoint; full execution portability is not established.

Primary unresolved issues: total execution budget and useful finalization, reliable causal diagnosis, EGM compliance and review quality, maintenance coordination, vision and selected UI defects. Do not repeat synthetic regressions solely to turn every partial result into PASS; address blockers on real workloads.

## 11. Upstream references

- [Hermes Agent v0.23.3](https://github.com/NousResearch/hermes-agent/tree/v0.23.3)
- [Native tool guardrails](https://github.com/NousResearch/hermes-agent/blob/v0.23.3/agent/tool_guardrails.py)
- [Advanced Delegation](https://github.com/NousResearch/hermes-official-plugins/tree/main/advanced-delegation)
- [Readonly Guard](https://github.com/mciocchi/hermes-readonly-guard)
- [Elephant-Goldfish Model](https://github.com/google/elephant-goldfish-model)
- [Ponytail](https://github.com/DietrichGebert/ponytail)

References are recorded upstream projects, not newly verified compatibility or license approvals. Local adaptations are described here; their original source code is not included in this documentation commit.

Source basis: internal Roadmap & Ideas, Cross Audit Live and SELF-AUDIT concept/acceptance records, snapshot 29 November 2026. Historical observations and reported tests are not a fresh inspection of the local PC. Private paths, session identifiers and credentials omitted.
