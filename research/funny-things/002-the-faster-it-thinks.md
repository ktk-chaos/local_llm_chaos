# Funny Thing #002 — The Faster It Thinks, the Less It Does

Recorded 1 December 2026. Research note: Adaptive Inference Performance remains open.

During a prolonged Tiel Coder 35B-A3B agent session, decoding throughput reportedly increased from 48 to 56 tokens/s. The initial hypothesis was that inference became more efficient as the session progressed.

Subsequent project analysis reported:

| Observation | Value |
| --- | --- |
| Initial to later decode throughput | 48 → 56 tokens/s |
| Expert Cache capacity | 2303 → 2728 experts |
| Decode throughput during pathological reasoning repetition | 88.3 tokens/s |
| MTP acceptance during repetition | 99.2% |

The analysis identified dynamic redistribution of VRAM between Attention Cache and Expert Cache in PolyStrata. At the same time, repetitive reasoning was generating unusually predictable text and inflating average decoding throughput. Cache redistribution and pathological repetition must be separated before attributing the speed change to a particular mechanism.

**Lesson:** high TPS is not a standalone measure of agent productivity. Measure verified task progress, useful output, wall time and completion alongside decoding speed, expert-cache behavior and MTP acceptance.

## Open research — Adaptive Inference Performance

Retain this as an open research direction. Future controlled observations should correlate cache allocation, context occupancy, MTP acceptance, repetition and useful work across comparable sessions. Separate pathological intervals from productive generation. A standalone publication is deferred until sufficient evidence accumulates.

Evidence boundary: the numbers and cache analysis above are owner-supplied project findings; original engine logs and session traces were not independently inspected for this note. No causal effect size, general speedup or controlled benchmark result is claimed.

Related: [Reasoning Loop Guard](../reasoning-loop-guard/README.md), [Failure Atlas](../../docs/failure-atlas.md), [Engine Benchmark](../../benchmarks/engines/README.md).
