# Near-full 128K context on 8 GiB VRAM

6 December 2026 | Local configuration observations, not a controlled model ranking.

Hardware: Windows 11, RTX 3070 8 GiB, Ryzen 5 2600X (6C/12T), 32 GB RAM, SSD. PolyStrata 0.2.20-poly.10. Configured context: 131072 tokens. One active inference slot.

## Cold near-full-context retrieval

Recorded multi-needle tasks used approximately 126K input tokens and asked for four planted values. Decode rates below are engine-reported; elapsed time includes prefill. All returned the four expected values. The target of 20 tokens/s is a project-specific decode threshold, not a time-to-answer guarantee.

| Model / local GGUF | KV cache | Prompt tokens | Decode tok/s | Four values | Decode target |
| --- | --- | ---: | ---: | --- | --- |
| Ornith 1.5 35B-A3B APEX-MTP-I-Compact (mudler) | FP16 | 126090 | 24.5 | 4/4 | PASS |
| Occamy 1.0 APEX-I-MiniPlus V2.1 (IsValorum) | FP16 | 126090 | 22.8 | 4/4 | PASS |
| KAT-Coder V2.5 Dev IQ4_XS (RemySkye) | FP16 | ~126090 | 20.4 | 4/4 | PASS |
| MeroMero 26B-A4B Heretic2 IQ4_NL | INT8 | 126094 | 16.7 | 4/4 | Below target |
| Qwen4 35B-A3B UD-IQ4_XS | FP16 | ~126K | 17.4 | 4/4 | Below target |
| Qwen4 35B-A3B UD-IQ4_XS | BasinKV | ~126K | 23.0 | 4/4 | PASS |

MeroMero was recorded on poly.9, not poly.10. Its row is a historical configuration reference. The Qwen4 rows are from the separate [Qwen4 engine report](qwen4-polystrata-poly10.md). Ornith used built-in draft; Occamy and MeroMero used external drafts. Quantization, architecture, draft strategy, cache type, generated output length and engine revision differ; these are not isolated A/B tests.

For the recorded cold runs, Ornith finished in approximately 69.6 s with 6910 MiB VRAM reported, Occamy in 71.8 s with 6754 MiB, and MeroMero in 111.4 s with 7764 MiB. These are configuration-level observations, not peak memory guarantees. Prefill dominates cold long-prompt latency.

## Limits

Four planted values do not demonstrate effective 128K reasoning, robust tool use, memory fidelity or autonomous task completion. Separate summary runs sometimes reached the generation limit without a final answer even on configurations with successful retrieval. No behavioral test prompts, private traces or model ranking are included. The project moved from synthetic screening to daily workloads; final Generalist/Coder selection remains open.

Source: recorded local December test summaries, transcribed in sanitized form. Raw runs were not independently reprocessed for this publication. No new benchmark runs were performed. Round 1 was a different real-agent workload; do not merge the results.
