# Inference configuration examples

Snapshot exported on 30 November 2026 from the local Windows research environment. These are configuration examples derived from actual local artifacts, **not an installer, a portable runtime bundle or an exact reproduction of the historical engine benchmark**.

- [PolyStrata configuration templates](polystrata/README.md)
- [llama.cpp reserve configuration](llama-cpp/models.ini)
- [Historical engine benchmark](../../benchmarks/engines/README.md)
- [Upstream provenance and notices](../../THIRD_PARTY_NOTICES.md)

**18 December 2026 note:** The examples below preserve the original 30 November export, including 131,072-token context settings. They are not updated deployment configurations. The newer Inkling 2 Mini Generalist profile has 262,144 tokens configured; no full-window result or compatibility with these historical examples is implied.

## Local environment

Windows 11; Ryzen 5 2600X; RTX 3070 (8 GiB VRAM); 32 GB RAM; SSD. PolyStrata CUDA 0.2.20-poly.5, directory revision identifier d62dfac; llama.cpp b12535. The PolyStrata checkout was an extracted archive without Git metadata.

## Preparing the examples

Make a local copy of each required configuration. Replace the placeholder roots before using it. In JSON, escape Windows backslashes (for example, a literal JSON string containing `D:\\Models` represents the path `D:\Models`). In INI use ordinary forward slashes. The placeholders are not environment variables and are not assumed to be expanded by either engine. Adjust the remaining relative filenames to match actual model files, packs, tokenizer directories, binaries, vision projectors and CUDA libraries on your system.

These configurations do not download or include model weights, executables, expert profiles, tokenizers, projectors or dependencies. Check their existence and upstream setup instructions first. Do not copy examples over a running installation. Keep a backup of the active configuration.

## llama.cpp reserve

The [models.ini](llama-cpp/models.ini) example retains all four model sections from the local reserve configuration (Qwen, Gemma, GPT-OSS and Inkling), including separate Qwen fit/vision settings. Their presence does not establish that all four models have passed acceptance tests. It uses 131072 context, one parallel slot, Q8_0 K/V cache, auto GPU layers, 2048 MiB cache RAM and no automatic load on startup. Consult [llama.cpp upstream](https://github.com/ggml-org/llama.cpp) for the applicable router invocation and version-specific option support. This example was not executed after sanitization.

Original source SHA-256 (models.ini): `528e30eb13c5cb20f5c31431ebbdcc42d8ef24f04d6b3023f8393d07ac0c683b`.

Only the model root path was replaced; line endings were normalized. No upstream executable or source code is bundled.
