# Poison Level — session degradation telemetry

Concept approved 2 December 2026. Related to HAR-09 / [AOE-01](../reasoning-loop-guard/README.md). **Concept only; not implemented.**

## Purpose

Provide an explainable, deterministic index of the risk that an agent session is deteriorating. A separate script computes the index from available telemetry and tool-state snapshots, without another LLM call or consuming the model's context window.

Poison Level is not a probability of failure, an automatic cancellation trigger, or a substitute for verified task progress.

## Candidate signals

| Source | Signals |
|---|---|
| Loop Guard / Strategy Guard | Repetition, stagnation and recovery attempts; primary diagnostic signals |
| Tool Governor | Tool failures, repetition and budget pressure |
| Inference telemetry | Reasoning tokens, cache hit rate, context utilization and MTP acceptance; supporting signals only |
| Task Ledger, when available | Verified progress |

Large context, low cache hit rate and high MTP acceptance do not independently establish degradation. Missing or stale telemetry must be identified, not interpreted as zero risk.

## Illustrative calculation

P = 100 × sum(w_i × s_i), with normalized signals s_i in [0,1], nonnegative weights w_i summing to one, and P in [0,100]. Identical inputs and configuration versions must yield identical outputs.

| Signal | Illustrative weight | Example normalized value |
|---|---:|---:|
| Reasoning Loop | 0.35 | 0.80 |
| Strategy Stagnation | 0.30 | 0.60 |
| Tool Failures | 0.20 | 0.30 |
| Reasoning Excess | 0.10 | 0.40 |
| Context Pressure | 0.05 | 0.70 |

Example: P = 59.5. This is a demonstration, not a measured result or calibrated likelihood.

Proposed display bands: 0–25 Stable, >25–50 Contaminated, >50–75 Degraded, >75–100 Critical. Weights, normalization, missing-data policy, time windows and bands require replay-based calibration.

- Acute Poison: current generation; reacts quickly to a sudden loop.
- Accumulated Poison: session-level stagnation; decreases with verified progress, productive strategy changes and successful recovery. The accumulation and decay formula is undecided.

Proposed Harness status indicator alongside cache rate and TPS, with an explanation of its components and changes. UI and telemetry contracts are unverified. Only confirmed detector signals and the Recovery Engine policy may justify intervention.

## Emergency Checkpoint

A separate manual recovery control, available at any score, including before context exhaustion or model switching. It is not automatically triggered by the index.

- During inference: request cancellation, confirm release of the single inference slot, then run a bounded checkpoint turn.
- During tool execution: finish or cancel safely according to the tool contract, record actual outcomes, and avoid repeating side effects.
- While idle: request a checkpoint in a separate turn.

Two independent preservation layers:

1. Raw Snapshot: export available session history, telemetry, tool outcomes and task state before semantic summarization; supplement after safe stopping as needed. Preserve raw evidence even if the model fails to respond.
2. Semantic Checkpoint: bounded model-assisted summary for continuation in a new session. If it fails, retain the raw snapshot and report incompleteness.

The checkpoint should record the objective, verified findings, completed actions and modified files, failed approaches, unresolved blockers, exact continuation point and recommended next action. Do not continue solving the task or invent missing evidence. Confirm persistence before reporting success.

All exports remain local and within existing permissions. Formats, storage policy, retention, native cancellation/steering contracts and UI integration require design and verification. Never run concurrent inference.

## Acceptance

After Observer instrumentation, replay normal and pathological sessions; measure false positives, coverage, latency and overhead. Validate reproducibility and missing-data behavior. Separately test safe stopping, snapshot persistence and useful handoff. No code, validated thresholds, UI assets or runtime results are published here.
