# Controlled Evolution

Research snapshot: 29 November 2026. Status: PARTIAL PASS. Roadmap EVO-01, EVO-02, EVO-03, EVO-08, EVO-09.

[Hermes architecture](../../docs/platforms/hermes.md) · [Failure Atlas](../../docs/failure-atlas.md)

## Research question

Can a local agent accumulate useful experience and improve reusable instructions without retraining its weights, corrupting its working knowledge or competing with the owner's tasks?

The experiment uses Hermes v0.23.3, Qwen3.6-35B-A3B UD-Q4_K_XL, PolyStrata and a single inference slot on RTX 3070 8 GiB / 32 GB RAM. This is instruction-level adaptation, not demonstrated recursive self-improvement.

## Recursive Self-Improvement — open research

**Classification:** [Apple of Eden (AOE-02)](../../README.md#apple-of-eden-aoe), related to EVO. The classification applies to the open RSI challenge, not to all controlled-evolution maintenance or Skill optimization.

The theoretical question is how to determine when further recursive improvement becomes harmful, including cumulative degradation despite apparently improving evaluation scores. Bounded stopping criteria and regression checks are possible research approaches, not a universal solution. No RSI implementation, accepted recursive improvement or convergence guarantee is claimed. Existing manual maintenance and candidate-promotion policies remain unchanged.

## Separation of responsibilities

| Mechanism | Responsibility | Allowed changes under project policy | Current state |
|---|---|---|---|
| Normal agent work | Capture reusable experience | Skills via native skill_manage within authorized scope | Intended; full mode coverage unverified |
| Dreaming | Consolidate persistent memory | MEMORY.md, USER.md, soul-proposals.md; Skills audit read-only | Previously completed; paused |
| Curator | Library lifecycle | Prune-only; no LLM rewriting/consolidation | Enabled; dry-run only |
| GEPA | Optimize selected custom Skills | Separate candidate and evaluation artifacts | Manual; candidates rejected |
| Operator | Approve behavioral changes | SOUL and candidate promotion after review | Required |
| Background Review | Overlapping maintenance | Disabled | Confirmed configuration |

These are policy boundaries, not filesystem-enforced allowlists. Dreaming must not invoke skill_manage or repair Skills during audit. Built-in Skills must not be archived by Curator. Normal work retains authorized skill creation. No automatic live candidate promotion.

```mermaid
flowchart TD
 W[Normal agent work] --> M[Persistent memory]
 W --> S[Reusable Skills]
 M --> D[Dreaming]
 D --> M
 D --> P[SOUL proposals]
 P --> O[Operator approval]
 O --> L[Live SOUL]
 S --> C[Curator: lifecycle only]
 S --> G[Manual DSPy / GEPA]
 G --> X[Candidate + metrics + diff]
 X --> V[Review and real-task validation]
 V -->|Reject| R[Preserve original]
 V -->|Approved| S
```

Conceptual target; promotion has not been demonstrated.

## Dreaming and Curator

Dreaming completed a run on 24 November. On 28 November its native cron prompt was updated with explicit EVO-08 boundaries, with a backup of the cron configuration. Paused/disabled state was confirmed. The existing PowerShell Skills audit was reviewed as read-only by inspection; its heuristics can yield false positives. Automated acceptance of new Dreaming output and technical enforcement remain unverified.

Curator: enabled, configured 7/14/30-day intervals, consolidation off. One managed Skill (hermes-desktop-build) pinned; 23 unmanaged Skills not adopted. Prune-only dry-run made no changes and skipped LLM execution. Zero real maintenance cycles recorded at this checkpoint. Background Review enabled:false confirmed. These values describe the tested setup, not recommended universal defaults.

## GEPA experiment 1: Motion Blue (28 November)

A real custom Skill generated during UI development contained a known incorrect composer-input outline recommendation. The objective was to help the same local model solve subsequent UI tasks with fewer mistakes and less unnecessary work.

Upstream [Hermes Agent Self-Evolution](https://github.com/NousResearch/hermes-agent-self-evolution), revision 0a929e3aa20e15cf04dc7c28492a7d41a5139125. Installed Hermes had no GEPA CLI or matching implementation. Upstream inspection found skill_text/max_steps problems and cloud defaults; a separate local runner was used instead. Isolated Python 3.14.9 environment, DSPy 3.3.0, GEPA 0.1.1, LiteLLM 1.111.0; pip check PASS. Existing local endpoint, no additional model.

| Parameter | Recorded value |
|---|---|
| Training / validation / holdout cases | 3 / 2 / 2 |
| Metric-call budget | 12 |
| Accepted rollout progress | 8/12 |
| Duration | ~22 min |
| Mutations | 2; second rejected |
| Generation limit | 3072 tokens; repeated truncation warnings |
| Original / candidate length | 4469 / 3836 characters |

| Metric | Original | Candidate |
|---|---:|---:|
| Validation | 0.7 | 0.9 |
| Holdout | 0.5 | 0.7 |
| Tooltip holdout | 0.8 | 0.8 |
| Hover holdout | 0.2 | 0.6 |

**Decision: reject candidate.** The higher scores did not demonstrate better agent behavior. Candidate retained the known incorrect selector, imposed English, replaced executor behavior with planning, suggested an unverified status-tooltip and out-of-scope CSS, and changed tooltip positioning. Lexical scoring was vulnerable to reward hacking. No actual tool execution or live verification; only two holdout cases. LiteLLM destructor TypeError observed at exit. Original Skill unchanged.

Recorded artifacts: candidate.diff, holdout.json, metrics.json and original backup. Original SHA256 18059e2c53632edea2dd9fc70412e102c7831e5752e277fab6f75cef09eee6cb; candidate SHA256 4c6f5bd4a74b838ea6e758c1992d24a4cee9e2477b0f19c4791093b8ad5c89ce. Hashes transcribed from project records, not recalculated here. Raw artifacts not yet included.

## Runner revision v0.2 (29 November)

Instead of unrestricted rewriting, optimize a bounded addendum (900 characters). Raise max_tokens to 8192, reject truncated responses, use structured evaluation and three Russian-language tasks. Self-tests and metric smoke 1.0/1.0 were reported. A separate candidate experiment (reported 60% original / 40% candidate, lengths 4469/5589 characters) ended in rejection. Exact ordering relative to final metric revision and meaning of the reported percentages cannot be established without original metrics.json. No demonstrated improvement under the revised metric; live Skill unchanged.

Alternative integrations [Curator Evolver](https://github.com/pingchesu/hermes-curator-evolver) and [Self Improvement](https://github.com/ryonakae/hermes-self-improvement) were inspected, not installed. Scanner reported 33 and 118 findings respectively, including destructive_home_rm for Evolver. These are scanner findings, not independently established vulnerabilities. Do not bypass the review or introduce competing optimizers.

## Evolution Center: coordination rather than another scheduler

Extend the existing Hermes status-bar Dreaming popover with three maintenance entries, native actions and actual lifecycle status. Original concept included scheduled Evolution at weekend idle; owner explicitly canceled automatic Evolution on 29 November. Manual only when inference is free.

Initial implementation built successfully and owner confirmed UI. Reported session ~26 minutes, 81 calls; independent Goldfish review omitted. Initial GEPA status treated spawn as success; Curator completion untracked; Dreaming progress estimated; frontend busy state was not backend locking.

Later correction demonstrated GEPA Running while process active, duplicate-launch blocking and observed GEPA/Dreaming mutual exclusion. Subsequent source review showed UI polling every three seconds, checks for active inference/maintenance, unknown status and repeat submission; backend _ACTION_PROCS checked evolution-gepa/curator-run pair. This does not establish a global atomic lock covering Dreaming and primary inference. Curator/Dreaming completion and restart recovery remain unverified. Earlier pairwise test must not be generalized to backend guarantees.

```mermaid
flowchart LR
 U[Owner] --> E[Evolution Center]
 E --> D[Native Dreaming action]
 E --> C[Native Curator action]
 E --> G[Local GEPA runner]
 D --> S[Status polling]
 C --> S
 G --> S
 S --> E
```

Current policy: manual sequential maintenance only; Dreaming paused, Curator prune-only, GEPA manual. No additional scheduler. Main agent work has priority.

## Proposed acceptance protocol

The following is a research protocol derived from recorded requirements, not an implemented gate.

1. Select a real Skill and document known defects and intended behavior.
2. Preserve original bytes and configuration; separate candidate artifacts.
3. Evaluate on fixed training/validation/holdout cases; record truncation, runtime and metric limits.
4. Reject changes to role, language, permissions, factual selectors or task scope unless explicitly approved.
5. Test actual agent work and artifacts, not just lexical similarity. Use independent evidence and negative controls.
6. Obtain operator approval before promotion; preserve rollback. Verify maintenance exclusion and restart recovery before any automated operation.

## Conclusions and next work

Technical optimizer execution succeeded; useful Skill evolution has not been demonstrated. Memory consolidation, lifecycle maintenance and optimization have distinct purposes and should not rewrite the same state concurrently. A higher evaluation score is insufficient evidence of improved agency. The single-slot resource constraint makes unnecessary optimization expensive.

Do not restart synthetic experiments simply to obtain PASS. Next meaningful experiment requires a real task, original metrics and candidate artifacts, structured evaluation and actual tool-execution acceptance. No automatic schedule, no live promotion and no automatic migration to Harness.

Source: internal Roadmap & Ideas EVO-01/02/03/08/09, latest 29 November entries. Historical results are recorded observations; raw logs, runner source and configuration were not re-inspected. No new experiments performed. Private paths and session identifiers omitted.
