# Model Lab — Agentic Benchmark 01

Protocol snapshot: 30 November 2026. ML-01 / HAR-07. Planned; no benchmark results yet.

## Objective

Evaluate practical local-model agency on a real DeepSeek Harness plugin development task. Primary outcome: verified task completion without user intervention. Generation throughput is secondary to successful delivery. This is not a general model leaderboard.

## Participants and tracks

| Candidate | Track | Research question | Status |
|---|---|---|---|
| [Tiel Coder](https://huggingface.co/peculiar-ragdoll/Tiel-Coder-35B-A3B-GGUF-MTP) | Repair / continuation | Complete existing implementation | Pending |
| [Qwable v1](https://huggingface.co/lordx64/Qwable-v1-GGUF) | From scratch | Opus/Fable distillation and agent trajectories | Pending |
| [NSC-ACE-SABER](https://huggingface.co/GestaltLabs/Qwen3.6-35B-A3B-NSC-ACE-SABER-GGUF) | From scratch | Tool calling and agent discipline | Pending |
| [Qwopus v1](https://huggingface.co/Jackrong/Qwopus3.6-35B-A3B-v1-GGUF) | From scratch | Reasoning and instruction following | Pending |
| Qwen3.6-35B-A3B | Proposed baseline | Original model comparison | Control run not approved |
| [REAP-48 v2](https://huggingface.co/crucible-labs/Qwen3.6-35B-A3B-REAP-48-v2-GGUF) | Separate resource experiment | Memory and speed | Pending |

Candidate links and research hypotheses are from the internal plan, not independently verified model-card claims. Tiel runs first with a copy of existing work and is excluded from the scratch ranking. REAP is outside the primary comparison. Base Qwen remains the working reference model.

## Controlled conditions

- Reasoning effort Medium where supported; record actual setting.
- Context 131072, maxTokens 16384; retain corrected compaction configuration.
- Same Harness/PolyStrata versions, Skills, AGENTS.md and Governor; comparable quantizations where possible, exact GGUF, size, hash, MTP and template recorded.
- One inference slot, sequential runs, no cloud fallback, clean session per participant, no settings changes mid-run.
- Scratch participants receive identical frozen specification, references and SDK access, not prior plugin source, competitors' artifacts or logs. Tiel receives a copy of existing work.
- Proposed workspace names UI-Tiel, UI-Qwable, UI-NSC, UI-Qwopus; record actual paths before start. Verify isolation against cross-project reads/writes; workspace policy alone is not OS isolation.
- Install and visually inspect sequentially without overwriting the working plugin; preserve rollback.

Before starting, verify model/runtime and tool-calling compatibility, freeze the exact task package and references, and record versions and quantizations. Hardware context: RTX 3070 8 GiB, Ryzen 5 2600X, 32 GB RAM, SSD; verify actual runtime memory limits.

## Task and acceptance

Implement LLM Chaos Reactive UI against the approved HAR-07 visual contract. Freeze its exact text and references before the first comparative run; no differential hints. Static acceptance precedes animation: long-chat scrolling, theme switching, new chat, session switching, clicks and input. Then Ambient Light, Stress, Idle/Working/Error/Virtue, effect cleanup and regression checks. Verify syntax, installation, console and visual fidelity. Model claims are not acceptance evidence.

The task package is not yet published here. See [Harness architecture](../../docs/platforms/deepseek-harness.md) and [Context Management](../context-management/README.md).

## Proposed scoring (owner approval pending)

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

No comparative runs confirmed as of this protocol snapshot. No scores, rankings or performance claims. Earlier UI debugging sessions are historical context, not scored benchmark runs.

## Evidence and publication

Source: internal MODEL LAB — Agentic Benchmark 01, 30 November 2026. Private Drive links and absolute paths omitted. Exact task package, original artifacts, exports and runtime measurements remain to be collected. Scoring weights and baseline control require owner approval. Candidate compatibility and external claims not independently checked in this documentation pass. No local execution performed.
