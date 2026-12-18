# PolyStrata — local router configurations

Source: actual local files captured in the 30 November 2026 export. All configuration fields and values are retained except the three machine-specific path prefixes. JSON formatting and key order may differ. The original source SHA-256 values below are provenance identifiers, not hashes of the sanitized examples.

| Example | Model ID | KV setting | Conversation cache | Vision configured | Source SHA-256 |
| --- | --- | --- | --- | --- | --- |
| [Qwen](qwen36.json) | model | q8_0 | 3072 MiB | CPU | `b894669eed646764a2004b9f02f07da1c5b061077e63deae67f261f061b690c4` |
| [Gemma](gemma4.json) | gemma-4-26b-a4b-qat-ud-q4_k_xl | int8 | auto | CPU | `55c01a08de962df57c909fe91562e55d905ad95e46e90fc3e4802c19a8a8f6e4` |
| [Inkling](inkling.json) | inkling-2-mini-ad-iq3_s | not explicitly set | auto | no | `a9f5ee8a6127be2db3fd343637d6a907999ff205b4f9b7ce341ea743a781cdf9` |
| [Tiel Coder](tiel-coder.json) | tiel-coder-35b-a3b-ud-q3_k_xl | q8_0 | auto | no | `f1a6043f5c82ed7c5c0e8e81b1ca2bd57d776a1771005b49f44b8c396f169e9c` |

## Path placeholders

- `__POLYSTRATA_TERMINAL__`: installed PolyStrata terminal directory (contains engine-poly, the local virtual environment and log files).
- `__GGUF_ROOT__`: root directory containing GGUF model folders.
- `__POLYSTRATA_MODEL_ROOT__`: root containing PolyStrata packs and associated model assets.

See the [parent instructions](../README.md) for path escaping. Replace every occurrence, including both args and args_written. Preserve their order. The directory layouts and filenames are examples of the original local setup; adapt them to your actual setup.

## Runtime boundaries

These historical 30 November examples do not describe the current model catalog. The four configurations share loopback address 127.0.0.1, port 8082, 131072 maximum context, GPU index 0 and switch_on_request=true. They are intended for the project's native router with a single active inference slot, not four concurrently launched independent servers. The router launch command and implementation source are not included.

Qwen retains the original explicit sampling, tail-skip, VRAM reserve and conversation-cache settings and reasoning recovery flags. These settings differ from some historical benchmark runs. Gemma and Inkling explicitly set mtp=false. Qwen and Tiel do not explicitly set an mtp field in these files; the Tiel filename alone does not demonstrate active MTP. The presence of the Tiel configuration does not establish successful model loading, tool calling or benchmark acceptance.

The examples were checked for semantic equivalence with the captured configurations after path substitution and fetched back from GitHub after writing. They have not been executed as published. Model capacity and memory use depend on the exact build, model files and hardware.

Upstream: [PolyStrata](https://github.com/simplexai-labs/PolyStrata). See the [original upstream MIT notice](UPSTREAM_LICENSE.txt) collected from the local installation and [third-party provenance](../../../THIRD_PARTY_NOTICES.md). This notice does not change the license of independently authored project documentation or any upstream grants.
