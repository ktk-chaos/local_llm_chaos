# Context Management — the hidden 32K threshold in a 128K Harness

Research snapshot: 30 November 2026. Configuration correction applied; runtime trigger observed on 1 December; recovery remains partial.

[Harness architecture](../../docs/platforms/deepseek-harness.md) · [Task Ledger](../task-ledger/README.md) · [Failure Atlas](../../docs/failure-atlas.md)

## Distinguish the limits

Configured context window, generation allowance, compaction threshold, retained history, tool-result pruning and engine KV-cache capacity are different quantities. A configured 128K window does not imply 128K of uncompressed conversation, or prove that the engine can sustain that window on consumer hardware. Compaction creates additional inference requests; pruning tool results is a separate operation. Neither is equivalent to engine prompt-cache reuse.

## Observed failure

During Reactive UI development, early Inkling sessions repeatedly compacted around 31.8–34K tokens despite contextWindow=131072. The first build took 47m31s and recorded 23 compaction starts and 13 errors; a later ambient-light investigation took 17m34s with 11 starts and four errors, without code changes. Some summaries failed with "summary is not smaller than shadowed content". Repeated summarization was a major infrastructure confounder, not a proven explanation for every agent error.

## Root cause

Owner inspected installed Harness 0.2.2-rc.5, package @deepseek-ai/dsh-compaction-basic/lib/index.js, lines 15/17/63/66/67. Defaults: thresholdRatio=.8, retainRatio=.16, headroomTokens=65536. All four dsh-web-app presets (cordis, minimal, ptc, standard) loaded compaction-basic without explicit config.

Recorded source-derived threshold calculation:

```text
threshold = min(contextWindow * thresholdRatio,
                contextWindow - maxTokens - headroomTokens)

before = min(131072 * 0.8, 131072 - 32768 - 65536)
       = 32768
after  = min(131072 * 0.8, 131072 - 16384 - 8192)
       = 104857.6
```

| Parameter | Before | After |
|---|---:|---:|
| contextWindow | 131072 | 131072 |
| maxTokens | 32768 | 16384 |
| headroomTokens | 65536 | 8192 |
| thresholdRatio | 0.8 | 0.8 |
| retainRatio | 0.16 | 0.16 |
| Calculated threshold | 32768 (25%) | ~104858 (80%) |

The limiting term changed from reserved generation/headroom to the ratio. The calculated threshold increased 3.2x; this is not a measured speedup. Retention and summarization generation limit were not changed.

## Applied correction (29 November, 22:38 local)

Back up original files. In the installed dsh-web-app/presets directory, each of cordis.patch.yml, minimal.patch.yml, ptc.patch.yml and standard.patch.yml received explicit configuration for the existing compaction-basic entry. Owner reported exactly one matched entry per file. Illustrative entry fragment (preserve surrounding YAML structure):

```yaml
name: '@deepseek-ai/dsh-compaction-basic'
config:
  headroomTokens: 8192
  thresholdRatio: 0.8
  retainRatio: 0.16
```

In the active profile profiles/web/cordis.patch.yml, exactly three model maxTokens values changed from 32768 to 16384, at recorded lines 21/33/45. contextWindow remained 131072. No runtime JavaScript modification. Preset originals backed up under backups/compaction-20261129-223812; profile backup adjacent with timestamp suffix. Restarted Harness.

This is a version-specific documented correction, not a universal install script. Verify actual schema, package version, selected preset, model limits and effective runtime settings before applying. Restore original backed-up files and restart for rollback if needed; avoid overwriting unrelated later changes. npm updates can replace installed presets; investigate a supported override before migration.

## Runtime evidence and limits

| Session | Elapsed | Compaction | Other observations |
|---|---:|---|---|
| Inkling Low, first build | 47m31s | 23 starts / 13 errors | 29 calls, 25 steps; damaged client code |
| Inkling Low, recovery | 4m06s | 0 | 17 calls, 14 steps; syntax PASS |
| Inkling ambient investigation | 17m34s | 11 starts / 4 errors | 23 calls, 19 steps; no code changes |
| Gemma Medium | 9m15s | 0 | 6 pruning events, 25 steps/calls; blocked, no code changes |
| Inkling Low, after correction | 7m23s | 0 | max request ~63.8K (~49%); blocked, no code changes |

Historical sessions are not matched before/after trials. Different tasks, effort, history and tool use prevent causal performance comparison. After restart the 63.8K request exceeded the old threshold without compaction: preliminary evidence that premature compaction was corrected. The calculated 80% boundary was not reached in that earlier session. A later Tiel repair-track session recorded the first corrected trigger near 105118 tokens (see [Model Lab](../model-lab/README.md)); summary fidelity and recovery remain unverified. UI repair and agent completion remained unaccepted.

Qwen High separately exhibited repeated reasoning inside a single inference (~61 tokens/s, screenshot context 33%, cache 87%). This is not evidence of compaction or hardware failure. Tool Governor and step-boundary steering do not guarantee recovery inside inference.

## Operational policy

Use targeted SDK queries instead of dumping full service/slot trees; large tool results consume context and can trigger pruning or compaction. Preserve original evidence and use exact extraction when diagnosing. Native To-dos and durable verified checkpoints help resume after compression but recovery is not yet accepted. Do not introduce a competing context engine or task queue.

Track configured/effective context, actual request tokens, compaction starts/errors, pruning, summary size, elapsed time, tool calls, output quality and engine memory/cache separately. Record changes in model, quantization, template, reasoning effort and generation allowance. Do not compare agency results across different infrastructure configurations as if controlled.

Current policy: observe the corrected threshold during real work rather than synthetic tests solely to reach 80%. Continue observing boundary behavior and verify recovery when naturally exercised. Keep generation headroom and physical memory constraints under review; lowering maxTokens can truncate long outputs, and 8192 headroom is not a universal safe value.

Source: internal CROSS_AUDIT_LIVE 29 November checkpoint, owner-reported installed-source inspection and patch output, historical session records. Original local YAML/JS and raw exports not re-inspected; no new tests or configuration changes performed. Private absolute paths omitted.
