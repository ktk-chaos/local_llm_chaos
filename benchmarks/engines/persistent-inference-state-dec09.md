# Persistent Inference State — model switching on consumer hardware

8–9 December 2026 | Recorded local experiment, not a software release.

[Engine experiments](README.md) · [Roadmap](../../ROADMAP.md) · [Hermes migration](../../docs/platforms/migration.md)

## Scope

A single local inference slot serves different agent profiles sequentially. Unloading a model normally discards its live KV state. The experimental Persistent Inference State (PIS) layer uses the engine's native state save/restore to preserve eligible context before model changes and reuse matching state on return. This is snapshot persistence, not active SSD-backed attention or a second inference slot.

Test platform: Windows 11, Ryzen 5 2600X, 32 GB RAM, RTX 3070 8 GiB. PolyStrata v0.2.20-poly.12 (engine 0.1.66); Hermes Agent v1.0.0 migration lab. Ornith 1.5 35B-A3B APEX-MTP-I-Compact and Cyber-Tiel Coder 35B-A3B. Configured context 131072. The tested persistence policy covers Ornith only.

## Engine migration

Near-full-context direct API retrieval was observed with two configurations:

| Model | Input tokens | Prefill tok/s | Decode tok/s |
| --- | ---: | ---: | ---: |
| Ornith | 123837 | 1927.1 | 30.2 |
| MeroMero 26B-A4B Heretic2 | 123839 | 1206.6 | 26.2 |

Four retrieval needles were returned correctly in both runs. Repetitive synthetic prompts do not establish general long-context reasoning quality. Seven models are registered; full migration and model-specific acceptance remain incomplete.

## Native mechanisms and storage

Save/restore, warm-start prefix reuse and same-model conversation cache were tested. Same-model A/B/A retrieval reused 8342 of 8343 prompt tokens without changing the engine process; physical spill I/O was not established.

The storage comparison used approximately 67K context and a roughly 1.60 GiB state snapshot.

| Medium | Save (s) | Restore (s) | Subsequent prefill (s) | Sum (s) |
| --- | ---: | ---: | ---: | ---: |
| HDD | 5.06 | 12.61 | 4.81 | 22.47 |
| NVMe SSD | 1.76 | 4.06 | 8.13 | 13.95 |

Prompt reuse was approximately 99.63% of the continuation prompt. These are recorded observations rather than controlled storage-device benchmarks: operating-system caching and varying prefill time can affect the measurements. The sum excludes model loading and decode. The lab currently favors HDD snapshots for endurance exploration; an NVMe option was separately tested.

## Lifecycle acceptance

| Scenario | Recorded result |
| --- | --- |
| Automated proxy/lifecycle tests | 23/23 passed for v0.2 |
| Overlapping clients | 3 clients; maximum observed engine in-flight = 1; correct identifiers 3/3 |
| Streaming tool calls | Complete SSE streams; correct arguments and tool result; 99.831% reuse after model switch |
| Nonempty reasoning history | Correct continuation; 99.868% reuse after model switch |
| Agent messaging | 52446 reused / 145 new prompt tokens (99.724%) |
| Kanban handoff | 68259 reused / 174 new prompt tokens (99.746%) |

Template stability matters: a change to the rendered history can invalidate an otherwise valid restored state. A tested preserve-thinking setting substantially improved prefix reuse for Ornith; explicit client overrides remain relevant. No universal cross-model template compatibility is claimed.

At the end of the recorded v0.2 run: 14 model switches, six saves, five verified restore hits, zero recorded persistence failures/misses/unverified restores. The cumulative reused-token counter includes same-model reuse and must not be interpreted as disk-restored tokens alone. Strict FIFO ordering and persistence for other models were not established.

## Real agent workload

| Handoff | Save (s) | Restore (s) | Subsequent prefill (s) | Final prompt tokens |
| --- | ---: | ---: | ---: | ---: |
| Agent messaging | 2.10 | 10.14 | 4.13 | 66085 |
| Kanban | 11.16 | 12.86 | 3.93 | 78369 |

For the first handoff the observed save + restore + prefill sum was about 16.36 seconds, compared with 28.20 seconds for an earlier cold prefill at similar context length. The requests were not identical; this is an indicative cost comparison, not a controlled end-to-end speedup. At approximately 18K context an earlier sum was 11.09 seconds versus 10.66 seconds cold, so a high hit rate alone does not establish a benefit.

The Kanban task reached completion in the observed interface, but independent semantic and command-compliance acceptance remains incomplete. The agent-message scenario also exposed quality limitations in the generalist's review. Inference success is not proof of autonomous task success.

## Switching overhead and context growth

An identical short-output workload (612 generated tokens) produced 51.4 / 56.0 tok/s before a switch, 34.0 tok/s immediately after return, then 48.6 / 53.8 tok/s in subsequent requests. Expert-slot counts were unchanged. Persistent degradation was not reproduced in this sequence; cold runtime/expert-cache warm-up is a hypothesis, not a proven cause.

The generalist's context grew from about 50K to 66K tokens during a simple agent handoff and later to 78K with Kanban. Unicode-escaped JSON and repeated result payloads are suspected sources of avoidable growth. Measure token differences on equivalent payloads; character savings are not token savings. Prefer native pruning and in-place compaction before adding custom context machinery.

## Next steps

- Adaptive save/restore policy based on observed avoided prefill, I/O costs and reuse probability.
- Full restart, cancellation, failure recovery and endurance acceptance.
- Complete runtime and profile migration; verify permission boundaries and real task quality.
- Explore active KV streaming and tiered memory as a separate research direction. [MFlashKV](https://github.com/MiniMax-AI/MFlashKV) is an upstream reference, not a demonstrated RTX 3070/Windows solution.

## Provenance and limitations

PolyStrata provides native state persistence and conversation caching; Hermes provides agent profiles, messaging and Kanban. PIS is a local experimental integration of these mechanisms, not a new inference engine. See [PolyStrata](https://github.com/simplexai-labs/PolyStrata/tree/v0.2.20-poly.12) and [Hermes Agent](https://github.com/NousResearch/hermes-agent/tree/v1.0.0). Aggregate measurements are transcribed from recorded local tests, not an independent rerun. No implementation source, raw session logs, private prompts, credentials or machine-specific paths are published here.
