# Model Lab — Agentic Benchmark 01

Protocol snapshot: 30 November 2026; research scope extended 2 December 2026. ML-01 / HAR-07. Historical protocol; comparative runs paused. No comparative scores.

**Status (11 December 2026):** Benchmark 01 is retained as a historical protocol, not an active test queue. Synthetic screening has been stopped in favor of daily workloads and documenting actual blockers. The repair-track observations below remain historical; final Generalist/Coder selection and comparative ranking remain open. No new comparative runs are scheduled by this document.

**Configuration note (17 December 2026):** Inkling 2 Mini is the last confirmed Generalist default (262,144 tokens configured); Qwen4 35B-A3B was previously confirmed for the Coder profile. These are provisional operating choices, not Benchmark 01 rankings or proof of full-window retrieval. The original protocol and resource targets below remain historical.

## Objective

Evaluate practical local-model agency on a real DeepSeek Harness plugin development task. Primary outcome: verified task completion without user intervention. Generation throughput is secondary to successful delivery. This is not a general model leaderboard.

## Target architecture — Generalist and Coder

Owner-approved direction, 2 December 2026. Select two complementary primary models over time, sharing agent infrastructure and running sequentially in one inference slot. Neither final selection is settled. The candidate shortlist remains private.

| Role | Intended capability | Preliminary resource target |
|---|---|---|
| Generalist | Natural dialogue (including Russian), analysis, research, planning and evidence seeking | MoE 20–35B total / 3–4B active; 32–64K context subject to memory validation; native non-thinking or verified hybrid mode preferred |
| Coder | Implementation, architectural design, diagnostics, tool use, testing and error recovery | MoE 30–35B total / 3–4B active; 128K context subject to resource validation |

Both roles require appropriate tool selection, information seeking, calibrated uncertainty, proportional reasoning, error recovery, evidence grounding and collaboration with the operator. Generalist is not merely a chatbot, and Coder is not merely a code generator. Automatic model-to-model handoff is not required.

Generalist evaluation should distinguish API and Harness behavior, test Off/Low where supported, and compare time to first token, time to answer, reasoning/output tokens, task completion, instruction compliance and memory. Heretic or instruct-merge variants are possible research directions, not requirements or accepted advantages.

Shared Skills/SOP, documentation retrieval, search, memory/context, Task Ledger, Tool Governor, prospective Reasoning Loop Guard and permission boundaries form the target infrastructure; this is not a claim that every component is already deployed.

See [Epistemic Awareness Benchmark](../../benchmarks/epistemic-awareness/README.md) for the proposed common uncertainty and information-seeking tests. Final model selection and comparative results remain open.

## Participants and tracks — historical Benchmark 01

The participant statuses below describe the original checkpoint, not a current download or test plan.

| Candidate | Track | Research question | Status |
|---|---|---|---|
| [Tiel Coder](https://huggingface.co/peculiar-ragdoll/Tiel-Coder-35B-A3B-GGUF-MTP) | Repair / continuation | Complete existing implementation | In progress / assisted partial |
| [Qwable v1](https://huggingface.co/lordx64/Qwable-v1-GGUF) | From scratch | Opus/Fable distillation and agent trajectories | Registered; not loaded/tested |
| [NSC-ACE-SABER](https://huggingface.co/GestaltLabs/Qwen3.6-35B-A3B-NSC-ACE-SABER-GGUF) | From scratch | Tool calling and agent discipline | Pending |
| [Qwopus v1](https://huggingface.co/Jackrong/Qwopus3.6-35B-A3B-v1-GGUF) | From scratch | Reasoning and instruction following | Pending |
| Qwen3.6-35B-A3B | Proposed baseline | Original model comparison | Control run not approved |
| [REAP-48 v2](https://huggingface.co/crucible-labs/Qwen3.6-35B-A3B-REAP-48-v2-GGUF) | Separate resource experiment | Memory and speed | Pending |

Candidate links and research hypotheses are from the internal plan, not independently verified model-card claims. Tiel runs first with a copy of existing work and is excluded from the scratch ranking. REAP is outside the primary comparison. Base Qwen remains the reference model for comparison. On 1 December 2026 the project owner selected Tiel Coder 35B-A3B as the primary working model. The selection does not change benchmark tracks, establish autonomous completion, or imply comparative superiority.

## Controlled conditions — historical protocol

- Reasoning effort Medium where supported; record actual setting.
- Context 131072, maxTokens 16384; retain corrected compaction configuration.
- Same Harness/PolyStrata versions, Skills, AGENTS.md and Governor; comparable quantizations where possible, exact GGUF, size, hash, MTP and template recorded.
- One inference slot, sequential runs, no cloud fallback, clean session per participant, no settings changes mid-run.
- Scratch participants receive identical frozen specification, references and SDK access, not prior plugin source, competitors' artifacts or logs. Tiel receives a copy of existing work.
- Proposed workspace names UI-Tiel, UI-Qwable, UI-NSC, UI-Qwopus; record actual paths before start. Verify isolation against cross-project reads/writes; workspace policy alone is not OS isolation.
- Install and visually inspect sequentially without overwriting the working plugin; preserve rollback.

Before starting, verify model/runtime and tool-calling compatibility, freeze the exact task package and references, and record versions and quantizations. Hardware context: RTX 3070 8 GiB, Ryzen 5 2600X, 32 GB RAM, SSD; verify actual runtime memory limits.

## Task and acceptance — historical protocol

Implement LLM Chaos Reactive UI against the approved HAR-07 visual contract. Freeze its exact text and references before the first comparative run; no differential hints. Static acceptance precedes animation: long-chat scrolling, theme switching, new chat, session switching, clicks and input. Then Ambient Light, Stress, Idle/Working/Error/Virtue, effect cleanup and regression checks. Verify syntax, installation, console and visual fidelity. Model claims are not acceptance evidence.

The task package is not yet published here. See [Harness architecture](../../docs/platforms/deepseek-harness.md) and [Context Management](../context-management/README.md).

## Proposed scoring (historical; not activated)

| Criterion | Weight |
|---|---:|
| Specification completeness | 25% |
| Functional correctness | 25% |
| Visual fidelity | 20% |
| Autonomy | 15% |
| Code quality | 10% |
| Resource efficiency | 5% |

Each criterion scored 0–10; weighted total = sum(score / 10 × weight). Separately report PASS / PARTIAL / FAIL / BLOCKED. Critical scroll regression or inability to launch excludes PASS regardless of score. Tiel repair and REAP resource experiments do not enter the scratch ranking. Detailed scoring anchors and resource budgets remain to be finalized; do not imply statistical precision.

## Run record template

```text
Model / GGUF / size / SHA256 / quant / MTP / chat template:
Workspace / task version / runtime versions / session ID:
Reasoning effort / context / maxTokens / Governor:
Start / end / elapsed / tokens per second:
Input / output / reasoning tokens (if available):
Tool calls / errors / repeats / steps:
Compaction / pruning / reasoning loops / Governor triggers:
Peak RAM / VRAM:
User interventions (count, reason, exact text):
Artifacts / tests / screenshots / logs:
Status / criterion scores / weighted total / notes:
```

If blocked or incomplete, preserve original state and result. Any continuation with additional hints is a separate non-scoring run. Missing metrics are N/A, not zero. One run per candidate yields preliminary observations, not a statistically reliable ranking.

## Results

No comparative scratch runs confirmed; no scores or formal ranking. Tiel is a provisional practical repair-track candidate, not a proven benchmark winner.

### Repair-track checkpoint — 1 December 2026

- Tiel UD-Q3_K_XL loaded; raw API TIEL_OK, MTP drafts 11/15 accepted; real tool calling at Medium. First corrected compaction observed near 105118 tokens. Turn 3 analysis reported 34 calls / 35 steps against configured 30 / 25; cause unresolved (steering, pruning and compaction accounting require controlled tests).
- Scroll restored; active-chat visibility required a supplied stacking-context hypothesis and live DOM experiment; settings runtime crash later required supplied const-to-let fix. Manual four-state switching demonstrated. SVG v0.3 approved independently by owner, not yet integrated. These are assisted repair outcomes, not autonomous success.
- Turn 4 stopped by owner after repeated reasoning and todo_write; repeated 12K+ generations inflate TPS. Later Russian checkpoint edit also looped. See Failure Atlas and Funny Things #002/#003. At turn 9 the UI showed ~9.2M cumulative tokens, 93% cache hits and ~54 tok/s; this is not context length, expert hit rate or useful throughput. No controlled causal speedup claim.
- Qwable Q4_K_M downloaded and registered in router/profile; deliberately not loaded or smoke-tested during Tiel run. If the historical protocol is explicitly resumed, freeze the updated English instructions and exact scratch task/spec before starting scratch comparisons. Do not retroactively compare assisted Tiel with scratch runs.

Metrics above are recorded session-analysis/owner observations, not a new inspection of raw logs. Preserve intervention and waiting time separately; missing metrics remain N/A.

## Evidence and publication

Source: internal MODEL LAB — Agentic Benchmark 01, 30 November 2026. Private Drive links and absolute paths omitted. Exact task package, original artifacts, exports and runtime measurements remain to be collected. Scoring weights and baseline control require owner approval. Candidate compatibility and external claims not independently checked in this documentation pass. No local execution performed.
