# Methodology — protocol v0.2

## Design
One frozen task per compatible runtime, one model file, nominal 65,536 context, intended medium reasoning, maximum 30 assistant turns and 900 seconds from task submission. Cold loading and warm-up excluded; initial task prefill included. Real Hermes working environment retained deliberately, including installed skills and memory, rather than a sterile sandbox. No manual artifact edits during scored runs. Separate clean output directories; read-only input fixture intended. Unload previous model between runs.

Planned control-first order was not followed: actual order Strata, PolyStrata, RustingStrata, llama.cpp. One scored run each.

## Compatibility and configurations
Require same GGUF architecture/quantization, sufficient memory, OpenAI-compatible tool calls and correct reasoning separation. All four passed practical loading and tool calling. Vision not evaluated.

Model: Qwen3.6-35B-A3B UD-Q4_K_XL, recorded size 21,718,480,960 bytes. SHA-256 recorded during series: D372DE8E934898A59E6CCFABC3368474711384D8F1FD4D22D87A3F0A45400CDC. Not independently hashed before and after each run.

| Runtime | KV | MTP | Notes |
|---|---|---|---|
| llama.cpp b12535 | Q8_0 K/V | Off | cache-ram 2048 MiB, flash attention, auto GPU layers, 6 threads |
| Strata 0.2.22 / 0.1.69 | FP8 | 2 drafts | 6 threads, 4096-token GDN checkpoints, 30/256 experts per layer resident |
| PolyStrata 0.2.20-poly.5 (d62dfac) | Q8_0 | Active | tail-skip 0, VRAM pool, 768 MiB reserve, 8 threads, conversation cache off |
| RustingStrata 1.4.0 | See limitation | No measured acceptance | cache-ram 0; exact effective KV not reproduced here |

Effective sampling and thinking settings not established as identical. Expert residency is not the fraction of actual expert activations.

## Acceptance
PASS requires exact JSON contract against independent manifest, working offline HTML with no browser console errors, unchanged fixture and both budgets respected. REWORK / FAIL means defective artifact; TIMEOUT / FAIL means budget exceeded; LOOP / FAIL means aborted repetition; DISQUALIFIED means model or tool-call incompatibility; NOT_RUN means no check. PolyStrata completed within time but exceeded 30 turns, hence strict budget FAIL as well as REWORK.

Fixture plan: deterministic seed 42, nested and empty directories, duplicates, zero-byte files, Cyrillic and spaces, dotfiles, varied extensions. Observed report totals: 703490 bytes, 180 files, 25 directories, 6 duplicate groups. These are recorded observations, not a published independent manifest. Do not expose expected answers to agents.

## Storage considerations
Model weights reside on an SSD (owner-confirmed). Storage performance can affect cold loading and disk-backed memory-mapped expert access when pages are not resident in RAM. The drive model, interface, throughput and isolated SSD-versus-HDD effect were not measured in R1. Disk page reads must not be interpreted as exclusively pagefile traffic.

## Metrics
Weighted prefill = sum fresh/recomputed prompt tokens / sum prefill seconds. Weighted decode = sum output tokens / sum decode seconds. Main-only aggregates exclude warm-up, post-run and identifiable auxiliary approval requests; include interrupted generation. Exact TTFT unavailable. Cache reuse denominator is total prompt tokens across requests; llama.cpp reuse reconstructed from logs. Wall minus engine time includes orchestration and other overhead, not just tools.

Telemetry sampled with NVIDIA SMI and Windows CIM. Actual PolyStrata/RustingStrata interval about 1.38 s, not exact 1 Hz. PagesInputPersec measures pages read from disk to resolve hard faults, including mapped files, not exclusively pagefile traffic.

## Limitations and next round
n=1 per runtime; no controlled causal attribution. Fixture manifest integrity, independent verifier and browser console checks incomplete. Effective sampling, background tasks and full hardware passport not fully recorded. Future R2 should fix sampling/templates where supported, verify fixture hashes, test cache persistence around approval calls and use independent JSON and browser checks. Do not retroactively repair scored artifacts.
