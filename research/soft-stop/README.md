# Soft Stop — graceful agent termination

Research snapshot: 30 November 2026. HAR-06C. Status: PROPOSED, not installed or accepted.

[Task Ledger](../task-ledger/README.md) · [Harness architecture](../../docs/platforms/deepseek-harness.md)

## Problem

A tool budget can prevent additional calls without producing a useful final response. Recorded Harness sessions with Gemma and Inkling were blocked without a final answer. A Qwen session recorded 34 calls, including errors and parallel calls, despite a configured 30-call limit; exact accounting semantics remain unverified. Changing descriptions can evade repeat detection.

Tool Governor 1.1.0 is configured for 30 tool calls/turn, 25 steps/turn, repeatThreshold=3, consecutiveFailureThreshold=3, maxParallelToolCalls=4. These are configuration values, not demonstrated strict limits. The Governor does not guarantee a global wall-clock timeout, finalization or interruption of an ongoing inference.

## Design

Separate three responsibilities:

| Mechanism | Responsibility | Status |
|---|---|---|
| Tool Governor | Detect and limit tool/step/repetition/failure behavior | Existing, partial acceptance |
| Soft Stop | Ask the agent to stop exploration and deliver useful partial work | Proposed |
| Hard Stop | Emergency cancellation when continuation is unacceptable | Optional fallback, integration unverified |

Use native Agent Loop and steering rather than another scheduler or agent framework. Proposed initial intervention around step 8–9, with 2–3 grace steps. These are experimental starting values, not global defaults or approved production thresholds. A step is not necessarily one tool call.

Recorded steering intent (English translation):

> Deliver what you have already found or implemented. Do not continue investigating. Report the current result, problems and next step.

Use agent.steer() at a supported step boundary, subject to runtime verification. Attribute the instruction to the control mechanism; do not impersonate the owner or overwrite genuine user messages. Reserve sufficient opportunity for authorized verification, checkpoint and final response. Do not assume a final response is guaranteed.

```mermaid
flowchart TD
 A[Normal execution] --> B{Soft threshold reached?}
 B -->|No| A
 B -->|Yes| C[Attributed steering notice]
 C --> D[Bounded grace period]
 D --> E{Useful final delivered?}
 E -->|Yes| F[Verified completion or partial handoff]
 E -->|No| G{Emergency cancellation enabled and required?}
 G -->|Yes| H[Hard stop: incomplete task]
 G -->|No| I[Report unresolved stop state]
```

Conceptual lifecycle, not implemented. The fallback without hard cancellation needs a verified native mechanism; a UI status alone cannot terminate execution.

## Candidate implementation: Turn Budget Guard

[cordis-plugin-turn-budget-guard](https://github.com/argszero/cordis-plugin-turn-budget-guard), archive reviewed in earlier project work: v0.1.3, MIT, TypeScript and built JavaScript, reported 9/9 isolated tests. Declared compatibility range excludes installed Harness 0.2.2-rc.5. Do not install unchanged or bypass compatibility checks.

Earlier review recorded a discrepancy between README source.kind='plugin' and implementation custom kind='turn-budget-guard', plugin='turn-budget-guard', form='notice', summary. Verify actual v4 source metadata contract and event delivery in installed runtime.

Reported isolated behavior for maxSteps=8 and gracefulSteps=2:

| maxFires | Steering steps | Cancel step |
|---:|---|---:|
| 1 | 9 | 10 |
| 2 | 9, 10 | 11 |
| 3 | 9, 10, 11 | 12 |

maxFires takes precedence and can shorten the expected grace period. These are historical isolated-test observations, not live Harness results. Original archive and tests were not re-executed for this document.

Before adaptation, inspect actual agent/pre-step and agent.steer() contracts, source attribution and user-message preservation. Evaluate hardStop=false and configurable wrapUpText as proposed options, not confirmed installed capabilities. Reuse existing Governor/native mechanisms if sufficient; avoid competing guards and duplicate stop triggers.

## Observability and handoff

The owner reports that Hermes showed Guard warnings, visible model reactions and breakdown events directly in its execution interface, whereas Harness currently does not. This is the behavioral reference, not evidence that the two implementations share an API.

Proposed acceptance: distinguish actual warning delivery to the model, visible runtime-provided reaction, UI event delivery, blocked action and confirmed termination. Preserve genuine source attribution; never fabricate reasoning. Correlate events with session/turn and checkpoint where supported. A requested stop is not a confirmed stop. An interrupted task is not DONE.

Integrate with the existing Task Ledger checkpoint only within authorized write scope. In read-only mode return a handoff without writing files. Preserve verified work and report missing evidence; do not start new exploratory work during wrap-up.

## Separate failure class: intra-inference reasoning loops

Steering at a step boundary cannot rescue an inference that never reaches that boundary. Investigate PolyStrata reasoning_loop_recovery=recover and reasoning_close_retry=true separately. Qwen reasoning loops were observed; effective recovery has not been demonstrated. Do not claim that a tool budget or Soft Stop resolves this failure class. The later owner-reported Tiel case motivates separate [HAR-09 — Reasoning Loop Guard (Apple of Eden)](../reasoning-loop-guard/README.md): real-time inference observation, interruption and recovery. It remains planned and does not replace Soft Stop or Tool Governor.

## Proposed acceptance tests

1. Inspect runtime hooks and candidate compatibility; keep current working configuration and rollback path.
2. Trigger a bounded warning on a real or controlled small task; verify model delivery, genuine reaction and UI visibility separately.
3. Verify grace-step accounting, batch/parallel-call semantics, no new exploration, useful partial final and correct checkpoint.
4. Test natural completion, duplicate triggers, manual cancellation and optional hard-stop fallback without falsely marking success.
5. Check session isolation, reload/export visibility where supported, and preservation of real user messages.
6. Record elapsed time, calls, steps, triggers, actual stop reason and final/handoff quality. Distinguish step-boundary tests from inference-loop recovery.

No new multi-agent system: one inference slot. Current fallback is manual steering or requesting a response from existing context after blocking. HAR-06 and Soft Stop follow Reactive UI acceptance unless a specific blocker warrants earlier work.

Source: internal CROSS_AUDIT_LIVE section 6, ROADMAP HAR-06 and owner observation 30 November. Original plugin archive, installed SDK and runtime traces not re-inspected. No implementation or new local test performed.
