# Reasoning Loop Guard — Apple of Eden (AOE-01)

HAR-09 · Open research / planned. Recorded 1 December 2026; concept extended 2 December 2026. No implementation or accepted runtime integration is claimed.

**Classification:** [Apple of Eden (AOE-01)](../../README.md#apple-of-eden-aoe), a cross-track moonshot research category. HAR-09 and RLG stage IDs remain unchanged. The fundamental challenge is distinguishing unproductive loops from useful reasoning without a universal correctness guarantee; bounded interruption mechanisms may be practical.

## Objective

Develop a mechanism independent of the agent interface that detects pathological reasoning in real time, interrupts generation when justified and automatically recovers useful task execution. A preliminary architecture candidate is an OpenAI-compatible API proxy between agent and inference engine. The architecture has not been approved.

## Motivation

A Tiel Coder 35B-A3B session reportedly produced repeated generations of more than 12K tokens, identical reasoning across steps and repeated todo_write calls. The cycle survived compaction. Tool Governor limited tool activity but did not stop pathological generation; the owner terminated the turn manually. See [Failure Atlas](../../docs/failure-atlas.md#ag-f05--intra-inference-reasoning-loop--inter-step-deterministic-repetition-open).

| Control layer | Scope |
| --- | --- |
| Tool Governor | Tool calls, steps and repeated/failing actions; existing, partial acceptance |
| Soft Stop | Graceful wrap-up at a supported agent step boundary; proposed |
| Reasoning Loop Guard | Inference-stream observation, interruption and recovery; planned |

These layers are complementary, not interchangeable. An inter-step repetition signal may support diagnosis but does not itself prove a pathological intra-inference loop.

## Research stages

| ID | Stage | Planned scope |
| --- | --- | --- |
| RLG-01 | Observer | Observe live reasoning and collect evidence of pathological repetition without interfering |
| RLG-02 | Interceptor | Evaluate safe early interruption of generation |
| RLG-03 | Recovery | Restore task execution without losing verified state or blindly restarting the loop |
| RLG-04 | Adaptive Guard | Evaluate adaptation to observed behavior and false positives |

All four stages are planned. Thresholds, signal design, cancellation contracts, recovery policy and acceptance criteria remain to be established. In particular, an API proxy's ability to cancel upstream computation must be demonstrated; closing a downstream stream alone is not proof of cancellation.

## Strategy Recovery — concept extension, 2 December 2026

The approved research scope now includes unproductive strategies as well as repetitive reasoning. The fundamental challenge remains AOE-01; no new implementation is implied.

```mermaid
flowchart TD
    O[Observer: reasoning, tools, task state] --> L[Loop Guard]
    O --> S[Strategy Guard]
    L --> R[Recovery Engine]
    S --> R
    O --> P[Poison Level: diagnostic index]
    L --> P
    S --> P
    U[Manual Emergency Checkpoint] --> R
    R --> H[Bounded recovery or explicit handoff]
```

Conceptual information flow only. Poison Level is not an intervention trigger.

- Observer collects accessible reasoning, tool calls, results and task-state changes.
- Loop Guard detects exact and structural repetition within and between inference steps.
- Strategy Guard investigates measurable lack of progress even when actions differ: repeated errors, unchanged test outcomes, repeated reads without new information, and unsuccessful fixes of the same cause. Repetition and reasoning length alone are insufficient evidence.
- Recovery Engine uses confirmed signals to preserve verified state and reconsider the strategy. Seek missing evidence through authorized documentation, tools or search, request essential clarification, or report a concrete blocker. Do not replay completed side effects, expand permissions or allow unlimited recovery attempts.

Begin with deterministic signals and offline replay. Only after Observer acceptance investigate cancellation and recovery under the existing RLG-02/03 constraints, including confirmed upstream cancellation and one inference slot. Task Ledger may supply progress evidence; Tool Governor remains an independent control.

Measure detection of loops and stagnation, false positives, latency, overhead, saved tokens, strategy changes, verified progress and quality of blocked-task handoffs. Exiting a loop is not equivalent to recovering productive execution. Thresholds, signal availability, placement and recovery delivery remain undecided.

Related concept: [Poison Level and Emergency Checkpoint](../poison-level/README.md) — deterministic diagnostics and manual state preservation. No implementation or accepted runtime integration.

## Candidate test cases

### Indecision Loop

Repeated decision-making, reconsideration and reversal without advancing to action. Unlike an exact textual repetition, the wording may vary while the decision process remains cyclic.

Source case: [Funny Thing #003](../funny-things/003-actually-let-me-reconsider.md), an owner-reported Tiel Coder Markdown-editing incident. Evaluate whether the Observer can distinguish pathological indecision from legitimate reconsideration prompted by new evidence. No detector, threshold or accepted test result is claimed.

## References and provenance

- [PolyStrata](https://github.com/simplexai-labs/PolyStrata) — native reasoning_loop_recovery, existing engine reference. Actual recovery behavior needs separate verification.
- [KeepRoLLMing](https://github.com/danielebruneo/KeepRoLLMing) — danielebruneo and upstream contributors; AGPL-3.0 as recorded in the prior review. Provides reasoning interception, repetition detection and recovery mechanisms. The previously examined RLSFinalizer implementation decides at finalize(), rather than demonstrating early interruption within generation. This is a finding about the examined implementation, not a claim about all versions or components.

Owner decision: design an independent mechanism for now, not a KeepRoLLMing fork. The project records architectural references and credits; no KeepRoLLMing code is imported by this document. Exact examined revision and license text need to be recorded before any future code reuse. See [third-party provenance](../../THIRD_PARTY_NOTICES.md).

## Evidence boundary

This direction is based on the owner's project update and previous reference review; original session traces and the exact reviewed upstream revision were not reopened for this entry. No performance guarantee, deployed interception or automatic recovery is claimed. Related: [Soft Stop](../soft-stop/README.md), [Task Ledger](../task-ledger/README.md), [Funny Thing #002](../funny-things/002-the-faster-it-thinks.md).

---

*P.S. — For some reason, I think this is easier than it seems.*
