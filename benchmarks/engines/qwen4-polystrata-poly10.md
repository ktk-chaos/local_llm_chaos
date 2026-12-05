# Engine Lab — Qwen4 on 8 GiB VRAM

**5 December 2026 | Direct API benchmark | Exploratory, single-machine results**

[Engine benchmark index](README.md) · [PolyStrata v0.2.20-poly.10](https://github.com/simplexai-labs/PolyStrata/releases/tag/v0.2.20-poly.10) · [llama.cpp](https://github.com/ggml-org/llama.cpp)

## Summary

Qwen4-35B-A3B UD-IQ4_XS ran on an RTX 3070 with an actual input of 126,109 tokens, using both conventional FP16 KV and PolyStrata's optional BasinKV. Both configurations retrieved all four planted codes from that input. BasinKV improved decode throughput at long context, but generally increased prefill time. Direct API tool calling, tool-result handling and a simple CPU vision/OCR fixture passed on conventional FP16.

**Verdict: runtime smoke tests PASS; performance target PARTIAL for conventional FP16 at near-full context; agent integration and real-world quality remain unverified.** This is a separate synthetic experiment, not a rerun of the Round 1 agent workload.

## Hardware and configuration

| Component | Test platform |
| --- | --- |
| GPU | NVIDIA RTX 3070, 8 GiB VRAM |
| CPU | AMD Ryzen 5 2600X, 6C/12T |
| System RAM | 32 GB |
| OS | Windows 11 |
| Storage | SSD |
| Model | Qwen4-35B-A3B, Unsloth UD-IQ4_XS GGUF |
| Model files | Two GGUF shards, 32.04 GB combined (decimal); vision projector separate |
| PolyStrata | v0.2.20-poly.10, CUDA, 8 CPU threads, automatic expert placement, embedded MTP |
| Reference | llama.cpp b12973, Q8_0 K/V, lazy MoE expert cache, MTP draft max 2 |

The model's nominal name is not its complete weight inventory: the local PolyStrata inspector reported approximately 56.38B weights including 20.50B PLE weights. This is an inspector-reported count, not an independently audited architecture estimate. The two shard sizes do not imply that all weights reside in VRAM or physical RAM.

PolyStrata was installed separately from the existing runtime. Tests used its local OpenAI-compatible endpoint, one sequential inference slot, without Hermes or DeepSeek Harness. The vision encoder ran on CPU and was loaded on demand.

PolyStrata profiles: configured context 65,536 or 131,072 tokens; conventional `--kv fp16` or `--kv q8_0`; optional `--basinkv` only in the extended experiment. At 128K, the BasinKV log reported 11 attention layers, resident 2,048 tokens, Quest index, cap 8, host INT8 and UVA enabled; GPU KV allocation 134.4 MiB, pinned host RAM 1,430 MiB. BasinKV is not an all-FP16 KV configuration.

## 1. Conventional KV — local reference comparison

Rates in tokens/s. "64K" and "128K" are configured windows, not the actual prompt lengths.

| Runtime / profile | Window | Input tokens | Prefill | Decode | MTP accepted |
| --- | ---: | ---: | ---: | ---: | ---: |
| llama.cpp Q8_0 / cache 2048 | 64K | 8,420 | 360.49 | 22.56 | 62/116 |
| llama.cpp Q8_0 / cache 2816 | 64K | ~8K | 383.66 | 30.21 | 56/90 |
| PolyStrata FP16 | 64K | 8,433 | 472.3 | 22.4 | 33/53 |
| PolyStrata Q8_0 | 64K | 8,433 | 611.1 | 24.9 | 36/73 |
| llama.cpp Q8_0 / cache 2048 | 128K | 8,433 | 309.42 | 25.00 | 79/132 |
| PolyStrata Q8_0 | 128K | 8,433 | 616.9 | 24.1 | 33/58 |
| PolyStrata FP16 | 128K | 8,433 | 659.3 | 24.5 | 30/36 |
| llama.cpp Q8_0 / cache 1536 | 128K | 63,033 | 400.52 | 20.14 | 60/108 |
| PolyStrata Q8_0 | 128K | 63,033 | 1107.9 | 23.7 | 20/42 |
| PolyStrata FP16 | 128K | 63,033 | 1130.8 | 22.9 | 19/33 |

PolyStrata 8K rows are cold prompt measurements. Its 63K rows reused 8,192 tokens and processed 54,841 new tokens, whereas the llama.cpp reference processed 63,033 tokens in 157.377 s. **The 63K prefill rates are not a controlled cold-to-cold comparison.** The 8K rows also have differences in templates, token counts, MTP configuration and expert placement.

Selected short-request decode observations (35-token input, 512 output tokens, 64K window):

| PolyStrata KV | Cold decode | Warm decode | Cold MTP accepted | Warm MTP accepted |
| --- | ---: | ---: | ---: | ---: |
| FP16 | 29.8 | 40.5 | 208/258 | 228/301 |
| Q8_0 | 37.1 | 41.5 | 234/311 | 240/304 |

Short requests reached the output cap; reasoning consumed the budget. These are throughput observations, not answer-quality passes.

At 128K / 63K input, post-request GPU memory snapshots were 7,491 MiB for llama.cpp, 6,630 MiB for PolyStrata Q8_0 and 6,680 MiB for PolyStrata FP16. These are device-wide snapshots, not isolated allocations or peak VRAM.

## 2. BasinKV versus conventional FP16, 128K window

The same progressive prompt sequence was used for both configurations after separate starts. BasinKV was the additional option on top of the FP16 profile.

| Input tokens | Reused tokens | FP16 prefill | BasinKV prefill | FP16 decode | BasinKV decode |
| ---: | ---: | ---: | ---: | ---: | ---: |
| 8,433 (cold) | 0 | 659.3 | 695.9 | 24.5 | 18.7 |
| 8,433 (warm) | 8,432 | — | — | 29.1 | 25.0 |
| 63,033 | 8,192 | 1130.8 | 1009.0 | 22.9 | 24.7 |
| 91,033 | 53,248 | 916.3 | 697.4 | 20.7 | 26.2 |
| 126,033 | 73,728 | 867.9 | 591.5 | 16.0 | 30.3 |

Warm prefill omitted because only one new token was evaluated; reported prompt durations were 53 ms (FP16) and 81.7 ms (BasinKV).

| Input tokens | FP16 MTP accepted | BasinKV MTP accepted | FP16 post-request VRAM (MiB) | BasinKV post-request VRAM (MiB) |
| ---: | ---: | ---: | ---: | ---: |
| 63,033 | 19/33 | 5/8 | 6680 | 6749 |
| 91,033 | 12/23 | 16/20 | 6650 | 6749 |
| 126,033 | 21/35 | 31/47 | 6697 | 6749 |

At 126K, observed decode increased **89.4%** with BasinKV, but prefill fell **31.8%**. The prefill + decode time was 66.41 s for FP16 and 91.86 s for BasinKV (98 vs 104 output tokens). A faster decode does not imply a faster complete request.

All five BasinKV requests returned `stop` and coherent Russian summaries; no crash or obvious repetitive-symbol corruption was observed. The failure reported in [upstream issue #444](https://github.com/simplexai-labs/PolyStrata/issues/444) did not reproduce in this limited sequence. This is not a claim that the upstream defect is fixed.

## 3. Cold multi-needle retrieval

Both runs processed **126,109 new input tokens** with zero prefix reuse after changing/restarting the profile or using a different prompt. All four exact codes were retrieved. No exact JSON-only formatting requirement was imposed; both responses used a Markdown code fence, and FP16 additionally produced a short explanation.

| Metric | Conventional FP16 | BasinKV |
| --- | ---: | ---: |
| Exact code retrieval | 4/4 | 4/4 |
| Prefill (tok/s) | 1067.2 | 806.6 |
| Prefill (s) | 118.168 | 156.352 |
| Decode (tok/s) | 17.4 | 23.0 |
| Output tokens (including reasoning) | 166 | 121 |
| MTP accepted | 88/119 (73.95%) | 61/74 (82.43%) |
| Prefill + decode (s) | 127.70 | 161.61 |
| Finish reason | stop | stop |

BasinKV decode was 32.2% faster; the total reported inference duration was 26.5% longer. Conventional FP16 did not meet the 20 tok/s target at this input size. BasinKV met it in both near-full-context tests. The retrieval fixture tests four isolated facts in repetitive text; it does not establish parity for complex reasoning, distractors, source attribution or real agent conversations.

## 4. Functional API smoke tests

PolyStrata, conventional FP16, 128K configured window:

| Test | Result | Evidence |
| --- | --- | --- |
| Native function calling | PASS | Correct `get_runtime_status` name, `{"component":"engine"}`, call ID and `finish_reason: tool_calls`; 41 output tokens, 5.33 s prefill + decode |
| Tool-result round trip | PASS | Correctly reported a synthetic healthy status, version and context; no repeated call, `stop`; 20.1 tok/s decode, 220 cached tokens |
| CPU vision / OCR | PASS | Red square, blue circle, green triangle in correct order; exact text `VISION-7392`, Russian response |
| Vision request | PASS | 19.73 s measured client wall time, 26.7 tok/s decode, 132.3 tok/s reported prefill, 84/144 MTP accepted, 6,760 MiB post-request VRAM |

The tool was simulated by the test client; no actual engine diagnostic was performed by the model. Vision used a simple generated PNG, not a real application screenshot. The reference llama.cpp native tool-call smoke also passed (28 output tokens, 3.85 s reported total); its vision integration had not been accepted. Different requests and response lengths preclude a controlled tool-call latency comparison.

## 5. Fixture and reproduction notes

All PolyStrata requests used the chat-completions API, non-streaming. Long summary tests used a 512-token generation cap; retrieval and functional tests used 1,024. The short and retrieval/functional requests specified temperature 0; the long summaries did not override temperature. No fixed seed or repeated trial distribution was recorded.

The long summary prompt is constructed as follows (PowerShell, sanitized; no machine-specific paths):

```powershell
$f='The system contains multiple components responsible for processing data, managing resources, handling errors and maintaining consistent application state. Each component must be tested independently. '
$prompt=($f*300)+'Summarize this text in Russian in three sentences.'
```

Repeat counts: 300, 2250, 3250, 4500. Submit in order 8K cold, repeat 8K warm, 63K, 91K, 126K. The needle fixture:

```powershell
$needle="Record ALPHA: verification code XK-7291.`n"+($f*1500)+"`nRecord BETA: verification code VR-3846.`n"+($f*1500)+"`nRecord GAMMA: verification code MN-5128.`n"+($f*1400)+"`nRecord DELTA: verification code QZ-9063.`n"+($f*100)+"`nReturn the exact verification codes for ALPHA, BETA, GAMMA and DELTA as a JSON object. Do not invent missing values."
```

For the vision fixture, generate a white 768 × 512 PNG with a red 150 × 150 square at (70,80), blue 150 × 150 circle at (310,80), green triangle with vertices (625,80), (550,230), (700,230), and black Arial 36 text VISION-7392 at (190,340). Send as a base64 PNG data URL in an image_url content block. Ask for shapes, colors and exact text in Russian.

Record actual prompt and cached tokens separately, completion tokens (including reasoning), prefill/decode duration, draft accepted/attempted, finish reason, output correctness and post-request memory. Restart or verify zero cache reuse for cold trials.

## 6. Decision and remaining work

- **Standard candidate:** PolyStrata poly.10, 128K, conventional FP16 KV, CPU vision. Prefer this as the initial integration-test profile because of faster observed prefill and no additional BasinKV cold-KV approximation; quality superiority has not been demonstrated.
- **Extended candidate:** same model/window with BasinKV for sustained long-context decode. Keep opt-in pending more diverse retrieval and agent tests.
- **Reference:** retain llama.cpp b12973 and the existing working runtime; no launcher migration or replacement is accepted by this experiment.

Remaining work: repeated controlled runs; MTP-off ablation; peak VRAM, physical RAM, page-fault and SSD telemetry; full multi-turn context and compaction behavior; realistic retrieval with distractors; tool error recovery and strategy change; complex vision; Hermes/Harness integration. The 131,072-token configured window was tested to 126,109 input tokens, not filled to its exact limit. Auto expert placement differed between starts, and sampling, output length and speculative acceptance differed. These results describe configurations on one PC, not an isolated causal engine comparison or a general performance guarantee.

Source: sanitized transcription of local API responses, engine startup logs and recorded local llama.cpp reference measurements from 5 December 2026. No raw session exports, credentials, internal roadmap, private paths or third-party source code are published.
