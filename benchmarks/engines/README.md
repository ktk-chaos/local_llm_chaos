# Inference Engine Benchmark — Round 1

26–27 November 2026 | Exploratory real-workload comparison

## Additional experiments

- [Engine Lab — Qwen4 on 8 GiB VRAM](qwen4-polystrata-poly10.md) — 5 December 2026; direct API comparison of PolyStrata poly.10 and llama.cpp b12973, conventional KV vs BasinKV, near-full 128K retrieval, tool calling and CPU vision. Separate synthetic experiment; not a Round 1 rerun.

- [Near-full 128K context on 8 GiB VRAM](near-full-context-dec06.md) — 6 December 2026; four-value retrieval across local configurations, including cold decode rates and limits on interpretation. Not a controlled model ranking or a Round 1 rerun.

- [Persistent Inference State and Hermes 1.0](persistent-inference-state-dec09.md) — 8–9 December 2026; PolyStrata poly.12, model switching, HDD/NVMe snapshots, agent-message and Kanban inference restoration. Separate experiment, not a rerun of R1.

- [Independent runtime and on-demand inference](runtime-lifecycle-dec13.md) — 12–13 December 2026; independent service lifecycle, observed memory savings and state restore, partial UI acceptance and scheduled startup. Separate experiment, not a Round 1 rerun.

## Test platform
Windows 11; Ryzen 5 2600X (6C/12T); 32 GB RAM; RTX 3070 8 GiB; PCIe 3.0 x16. Hermes Solo 0.23.3, Qwen3.6-35B-A3B UD-Q4_K_XL, 65,536-token configured context. The workload was a Python disk analyzer with JSON and offline interactive HTML reports.

Model weights are stored on an SSD (owner-confirmed). Drive model, interface and measured throughput are not recorded here.

## Results

| Runtime | Initial prefill tok/s | Weighted prefill tok/s | Weighted decode tok/s | Wall seconds | Output tokens | Verdict |
|---|---:|---:|---:|---:|---:|---|
| llama.cpp b12535 | 334.21 | 316.06 | 21.91 | 589.86 | 8269 | REWORK / FAIL |
| Strata 0.2.22 / CUDA 0.1.69 | 61.0 | 66.95 | 15.12 | 900.22 | TIMEOUT / FAIL |
| PolyStrata 0.2.20-poly.5 | 1582.2 | 902.04 | 46.91 | 586.86 | REWORK / FAIL; turn limit exceeded |
| RustingStrata 1.4.0 | 699.6 | 752.91 | 52.81 | 342.07 | LOOP / FAIL |

All four loaded the model and executed tool calls. **Zero of four runs passed.** RustingStrata's shorter time reflects an aborted run, not successful completion.

| Runtime | Peak VRAM MiB | Minimum available RAM MB | Peak commit GB (collector units) |
|---|---:|---:|---:|
| llama.cpp | 7678 | 7163 | 38.89 |
| Strata | 7587 | 180 | 43.27 |
| PolyStrata | 7763 | 5842 | 21.75 |
| RustingStrata | 7524 | 5823 | 20.30 |

Commit is not physical RAM usage. Collector GB values use PowerShell's binary 1GB divisor.

## Takeaways
- PolyStrata led prefill; RustingStrata led decode.
- PolyStrata decoded about 2.14x faster than llama.cpp but generated about 2.31x as many output tokens, yielding almost identical task wall time.
- llama.cpp was provisionally preferable on structural correctness and agent completion, not a PASS.
- Strata experienced severe memory pressure and disk page reads.
- The project subsequently selected PolyStrata for further investigation; this is not proof of superior autonomous task quality.

One run per engine; different effective sampling, templates, MTP, cache and numerical implementations. Fixture integrity and browser acceptance were not fully verified. These results describe configurations on one PC, not an isolated causal engine comparison.

## Historical storage observations

Earlier Ollama / DeepSeek Harness observations (17–18 November 2026, Qwen3.6-35B-A3B, 128K configured context): on HDD, the initial request hit a 300-second stream idle timeout; after moving weights to SSD, the first response was reported after approximately 65–67 seconds. These historical figures are from prior project notes; original logs could not be recovered for verification. They describe time to first response, not isolated model loading time, and are not part of R1 or a controlled HDD-versus-SSD comparison.

## Materials
- [Methodology](methodology.md)
- [Task specification](task-disk-analyzer.md)
- [Results CSV](results-r1.csv)
- [Failure and performance analysis](analysis-r1.md)
- [Adapted telemetry collector](collect-telemetry.ps1)

Source: internal R1 engineering report, based on session exports, engine logs and telemetry. This is a sanitized transcription of recorded findings, not a fresh rerun or independent reanalysis of raw logs. Original fixture, raw logs and generated artifacts are not included yet.
