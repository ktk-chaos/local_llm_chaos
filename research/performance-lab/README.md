# Performance Lab — measuring agent effectiveness

INF-05 | Snapshot: 1 December 2026 | Status: PARTIAL PASS

[Roadmap](../../ROADMAP.md) · [Hermes](../../docs/platforms/hermes.md) · [Engine benchmarks](../../benchmarks/engines/README.md) · [Controlled Evolution](../controlled-evolution/README.md)

## Motivation

Generation throughput alone does not establish agent effectiveness. A fast model can spend its time repeating reasoning, making unnecessary tool calls or producing incorrect artifacts. Successful tool execution and model self-assessment are not substitutes for verified task completion.

Performance Lab is a proposed framework for relating inference performance to actual task outcomes on consumer hardware. It is intended to help evaluate models, engineering Skills and controlled Skill optimization, including GEPA, using comparable tasks and observable evidence.

## Architecture and scope

```mermaid
flowchart TD
 H[Hermes Agent] --> O[Hermes OTel]
 O --> S[Local SQLite]
 S -. future analysis .-> P[Performance Lab]
 E[Inference engine metrics] -. proposed correlation .-> P
 T[Task history and verified outcomes] -. proposed correlation .-> P
 P -. future evaluation .-> D[Model, Skill and runtime decisions]
```

Solid links represent the recorded baseline integration; dashed links are proposed work. Performance Lab is not a completed application, dashboard or unified telemetry pipeline. Prefer existing telemetry and task records over redundant infrastructure.

## Existing integration

[Hermes OTel](https://github.com/briancaffey/hermes-otel) v1.33.0, recorded catalog revision 32554cf7, was installed in Hermes. Basic telemetry acceptance was recorded on 29 November 2026.

| Check | Recorded baseline |
| --- | --- |
| Hook registration | 34/34 |
| Storage | Local SQLite |
| External export | Disabled |
| Content capture | Disabled |
| Search for control prompt text | Zero matches |
| Spans | 9 |
| Metrics | 41 |
| Tokens | 35,635 |
| Traces | 4 |
| API errors | 3 |

These counts describe one historical control slice, not current database contents, a throughput benchmark or proof of complete instrumentation. The prompt-text check is limited evidence, not a comprehensive privacy audit. Instrumentation overhead has not been quantified.

Hermes OTel is a third-party integration, not an original Local LLM Chaos telemetry engine. See [third-party notices](../../THIRD_PARTY_NOTICES.md).

## Proposed evaluation dimensions

| Dimension | Candidate measures |
| --- | --- |
| Inference | Generation throughput, tokens and generation duration |
| Execution | End-to-end task duration and tool-call count |
| Reliability | Errors, repeated actions and reasoning loops |
| Autonomy | Tasks completed without owner or external assistant intervention |
| Quality | Verified task outcomes, separate from technical execution success |
| Skill evolution | Skills created or optimized; comparable before/after task results |

These are intended measures, not a claim that every metric is currently collected by OTel. Correlation between engine telemetry, agent events and task acceptance, definitions of success, comparison controls and presentation remain future research. Do not treat model self-assessment or a higher GEPA score as proof of improvement.

## Evaluated alternative: Session Cassettes

[Session Cassettes](https://hermes-agent.nousresearch.com/marketplace/session-cassettes) was considered for recording and replaying tool results. The prior review identified a risk that unmatched replay requests could execute real commands. Adoption was deferred pending a verified safe replay mode. No accepted replay integration is claimed.

## Current decision

Basic Hermes OTel integration: PASS in the recorded checks.

Performance Lab overall: **PARTIAL PASS**. Further research and development have not been carried out. The comparative methodology, unified analysis pipeline and interface are potential future work, not an active implementation commitment. No Harness telemetry integration is claimed.

Source basis: internal ROADMAP & IDEAS, INF-05 checkpoint dated 29 November 2026, and the owner's 1 December scope clarification. No fresh local telemetry inspection, runtime test or source-code audit was performed for this publication. No telemetry database, captured content or third-party source is included.
