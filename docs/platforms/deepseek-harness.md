# DeepSeek Harness — platform architecture

Snapshot: 29–30 November 2026. [Shared architecture](../architecture.md) · [Hermes](hermes.md) · [Roadmap](../../ROADMAP.md)

Harness is the current development focus. The goal is controlled local autonomy, using native capabilities before introducing custom infrastructure. Hermes remains independent; its experimental maintenance and review stack is not automatically migrated.

## 1. Runtime (HAR-01–02, HAR-05)

Isolated Web Harness @deepseek-ai/dsh 0.2.2-rc.5, Node 26.13.1, Cordis 4.1.0, dedicated home and web profile, loopback Web UI port 3082. Shared Skills root and authorized workspace are separate from platform state. Telemetry mode is disabled in the launch environment. Legacy installations are retained, not reused.

PolyStrata CUDA 0.2.20-poly.5 (d62dfac), loopback API port 8082, native switch_on_request, Qwen boot model, one inference slot. llama.cpp b12535 on port 8080 is reserve, not automatic failover. Launcher v2.6 is partially accepted; HTTP 401 at the Web root alone does not establish authentication correctness.

| Provider model ID | Model | KV / modality |
|---|---|---|
| model | Qwen3.6-35B-A3B UD-Q4_K_XL | Q8_0 |
| gemma-4-26b-a4b-qat-ud-q4_k_xl | Gemma 4 26B-A4B QAT | int8, CPU vision |
| inkling-2-mini-ad-iq3_s | Inkling 2 Mini AD IQ3_S | FP16, text-only |

All three configured for 131072 context and 16384 maxTokens after the correction below. Configured capacity is not proof of quality at full context.

```mermaid
flowchart TD
 U[Operator] --> W[Harness Web / dedicated profile]
 W --> A[Native agent loop]
 A --> I[PolyStrata native router]
 I --> M[One selected local model]
 A --> T[Native tools and To-dos]
 A --> S[Shared Skills / AGENTS.md]
 A --> G[Tool Governor]
 T --> P[Workspace and checkpoints]
 W --> R[Reactive UI plugin]
```

Logical relationships, not verified hook ordering or security isolation.

## 2. Critical finding: hidden early compaction (HAR-02)

The most consequential infrastructure finding during the 29 November UI experiments was that a nominal 128K context was being compacted around 32K. Repeated summarization consumed inference time, sometimes failed and lost important task context. This was a major confounder in the apparent agent failures, not evidence that every failure was caused by Harness.

### Root cause

Inspection of installed @deepseek-ai/dsh-compaction-basic/lib/index.js (lines 15, 17, 63, 66–67 in the tested version) found default thresholdRatio 0.8, retainRatio 0.16 and headroomTokens 65536. All four Web presets loaded compaction-basic without explicit configuration.

The recorded threshold formula:

```text
min(contextWindow * thresholdRatio,
    contextWindow - maxTokens - headroomTokens)
```

| Parameter | Before | After |
|---|---:|---:|
| contextWindow | 131072 | 131072 |
| maxTokens | 32768 | 16384 |
| headroomTokens | 65536 | 8192 |
| thresholdRatio | 0.8 | 0.8 |
| retainRatio | 0.16 | 0.16 |
| Calculated trigger | 32768 (25%) | ~104858 (80%) |

Before: min(104857.6, 32768) = 32768. Observed first compaction around 31.8–34K. After: min(104857.6, 106496) = 104857.6.

### Observed impact

| Historical run | Wall time | Compaction starts / errors | Outcome |
|---|---:|---:|---|
| Inkling Low initial UI build | 47m31s | 23 / 13 | No final; damaged JS |
| Inkling Low recovery | 4m06s | 0 / 0 | Syntax PASS, final delivered |
| Ambient repair | 17m34s | 11 / 4 | No code changes or final |
| Inkling Low after configuration fix | 7m23s | 0 / 0 | ~63.8K context; blocked, no code changes |

Initial build spent about 29m55s in completed compaction; ambient repair about 12m18s. Summary drift even changed the task identity into a Skin Lab preview in another run. Compaction sometimes reported "summary is not smaller than shadowed content". Tool-result pruning is distinct from compaction, which launches new inference requests.

These are different real tasks/sessions, not controlled before/after speed measurements. The configuration explains early compaction and its overhead; it does not establish a numerical fraction of failures attributable to it.

### Applied correction

On 29 November the operator backed up and edited the four installed dsh-web-app/presets files: cordis.patch.yml, minimal.patch.yml, ptc.patch.yml and standard.patch.yml. Add the following config to the existing compaction-basic entry, preserving surrounding YAML structure:

```yaml
- name: '@deepseek-ai/dsh-compaction-basic'
  config:
    headroomTokens: 8192
    thresholdRatio: 0.8
    retainRatio: 0.16
```

In the active web profile cordis.patch.yml, change maxTokens from 32768 to 16384 for the three configured models; keep contextWindow 131072. The operator verified one matching compaction entry per preset and exactly three output-limit replacements. Backups of all four presets and the profile were created. No runtime JS modification, no change to the summarization output limit, no engine/cache/quantization change.

This is a version-specific configuration workaround, not a universal recommended default. Smaller headroom and output budget have trade-offs. Stop Harness before restoring backups; compare the profile diff to preserve subsequent changes. Restore only affected files/values, not the entire home. npm updates may overwrite installed presets; investigate a supported persistent override before upgrading.

### Acceptance and remaining limits

After restart, a real task reached approximately 63.8K (~49%) without compaction. Later Tiel session analysis recorded first compaction at 105118 tokens versus the calculated 104858 threshold, reducing context to 37437 (about 64%). Threshold runtime PASS for this observed run; recovery correctness and summary fidelity remain partial. Do not claim all agent errors fixed. Governor still blocked execution, Gemma had pruning without compaction, Qwen exhibited an inference-internal reasoning loop, and the historical UI scroll regression was subsequently repaired (see HAR-07).

## 3. Native extension strategy (HAR-03–04)

Use Cordis services, hooks, Skills, slots and existing plugin infrastructure. Plugin Hub dsh-plugin 2.4.4 works in the observed setup; Skin Lab 1.0.4 is installed, but peer warnings do not justify downgrading Cordis or blindly installing dependencies. dsh-devtools compatibility rejection was respected; web devtools not installed.

Eight shared Skills discovered: dependency-doctor, scope-creep-detector, caveman, ui-ux-pro-max, ponytail, grill-for-unknowns, graphify, archify. Six built-in Skills were also observed. Discovery PASS is not execution acceptance. Graphify has a fixed local model binding; Archify depends on existing local Hermes-installed files. No automatic port of Hermes maintenance or review plugins.

## 4. Task Ledger and execution control (HAR-06)

Owner report, 30 November: unlike Hermes, Guard warnings, visible model reactions and breakdown events are not observable in the Harness reasoning/execution interface. Model-directed delivery, UI delivery and actual enforcement must be tested separately. See [Task Ledger](../../research/task-ledger/README.md) and [Soft Stop](../../research/soft-stop/README.md). No local fix confirmed.

Native todo_write replaces the complete list of {content, status} items; status is pending, in_progress or completed. AGENTS.md instructs the agent to create 3–7 verifiable items first on complex tasks, keep one active, update after verification and preserve position across context changes. Simple tasks skip this workflow. Some later runs used To-dos first, but completion and recovery are not guaranteed. On 1 December the owner updated the global Harness AGENTS.md to English internal documentation and Russian user-facing answers; preserve localization and quoted source text. After two failed exact-match edits, change to another authorized method, extract actual text rather than reconstructing it, and keep effort proportional. Protection denials cannot be bypassed. Existing-session instruction reload and causal token savings are unverified.

```mermaid
flowchart LR
 A[Native To-dos] --> B[Execute and verify]
 B --> C[Existing PROGRESS.md checkpoint]
 C --> D[Resume or final handoff]
 D -. remaining work .-> A
```

Task Ledger Skill draft not installed. Optional controller and Task Center are future layers only if native facilities prove insufficient. No competing task queue.

Tool Governor 1.1.0: 30 tool calls/turn, 25 steps/turn, repeatThreshold 3, consecutiveFailureThreshold 3, maxParallelToolCalls 4. Actual blocked runs ended without a final response; strict accounting, total time limits and intra-inference stopping are not guaranteed.

Soft Stop proposal: at roughly step 8–9, deliver a clearly attributed Steering instruction to stop exploration, report verified progress and preserve a checkpoint. Allow 2–3 grace steps, optional emergency hard stop. Steering is step-boundary control, not a solution to a stuck inference request. Never impersonate the user.

Existing Turn Budget Guard v0.1.3 ([upstream](https://github.com/argszero/cordis-plugin-turn-budget-guard), MIT) passed nine isolated tests in prior review but its compatibility range excludes the installed Harness version. Verify agent/pre-step, agent.steer, source metadata, grace-step semantics and hardStop=false before adapting. Not installed. Reasoning-loop recovery is a separate backend investigation.

## 5. Reactive UI (HAR-07)

Custom removable dsh-llm-chaos v0.1.0 plugin, not a Skin Lab preset or core UI patch. Package includes manifest, host entry, Cordis patch, client module, icon and progress document.

Native SDK approach: ctx.theme.register / setTheme, settings.section, ctx.slots.inject / register, client module using existing React, scoped disposal. conversation.hero.frame wraps scroll content; preserve children and layout. Native PixelWhale uses display: contents and an absolute pointer-events:none canvas. The repair using display: contents restored scrolling in owner testing. Active-chat decoration was separately restored after live CSS Modules selector/stacking-context diagnosis. A broad active-phase selector still needs regression checks.

Visual contract: dark cold glass, broad bottom ambient light fading near mid-height, Stress silhouette and Virtue sunrise. Latest accepted design direction supersedes the earlier crimson Working proposal: Idle subtle blue, Working brighter blue with gentle pulsing, Error red pulse/fade and red symbol rim glow, Virtue gold flash/fade only on delivered successful terminal response (not task correctness). No replay/reconnect/cancellation effects. Use actual session binding snapshots and events, not simulated DOM polling. Client event contract for terminal delivery still needs verification.

Static installation, custom toggle, palette, scrolling and Ambient/Stress visibility reported PASS. Manual state switching PASS after fixing a sidebar.settings runtime crash caused by reassigning const REACTORS during cleanup. Syntax checks alone missed it. Full runtime regression and automatic state binding remain pending.

1 December: Ambient SVG v0.3 (Dark Fractured Stress) accepted in standalone preview, not integrated. Independent Base and Reactive ambient, brighter layered bloom/waves/rays, permanent fractured near-black opaque symbol above rays, soft state-colored edge falloff. Owner downloaded assets; GPT owns approved geometry/design, Tiel owns integration and animation, owner verifies visuals. Next: integrate without redesign, verify manual switching; animate rays/light primarily with opacity/transform, then bind real session events; Liquid Glass later. Check resize, scroll, popovers, reduced motion, cleanup and GPU cost. Do not publish unreviewed assets. Disable restores UI. Verify installed/source hashes because file dependencies may be copied. Local offline installation uses native plugin --profile web add file:<package> --offline. No blind live-reload assumption.

Acceptance order: syntax and manifest, install/restart, long-history scroll, composer/clicks/session switching, console and visual review; only then ambient and reactive events, cleanup, reduced motion and GPU/contrast checks. Keep sidebar branding and normal layout. If unsafe to hide welcome branding, leave it. Original visual assets are not published; review rights before public distribution.

## 6. Model Lab (HAR-08 / ML-01)

Tiel Coder 35B-A3B MTP UD-Q3_K_XL is registered and loaded on the existing PolyStrata build; reported GGUF size 17234935648 bytes, model ID tiel-coder-35b-a3b-ud-q3_k_xl. Raw API generation and accepted drafts observed, followed by real Harness tool calling at Medium. SHA-256, full launcher/switch-back acceptance and vision are not established. Qwable v1 Q4_K_M (21166758816 bytes, ID qwable-v1-q4_k_m) was registered in the router and profile without loading it, deliberately preserving Tiel's session. Runtime profile visibility, generation and MTP are untested.

Planned agentic benchmark uses the real Reactive UI task. Tiel repairs an isolated copy; Qwable v1, NSC-ACE-SABER and Qwopus v1 implement from scratch in separate workspaces. REAP-48 v2 is a separate resource experiment. Same specification, runtime, Skills, context, Governor and Medium effort where supported. Record intervention, time, tool calls, errors, compaction, memory and artifact acceptance. Repair-track observations are available, not an autonomous completion or comparable score; scratch runs not started. Proposed scoring weights not approved. Repair and scratch runs are not directly ranked together.

## 7. Status and migration boundaries

| Area | Acceptance |
|---|---|
| HAR-01 isolated Web runtime | Operational |
| HAR-02 models/context | Partial; observed corrected threshold PASS |
| HAR-03 Governor/Plugin Hub | Partial |
| HAR-04 shared Skills | Discovery PASS |
| HAR-05 launcher | Partial |
| HAR-06 Task Ledger / Soft Stop | Native groundwork; proposed extensions |
| HAR-07 Reactive UI | Manual states and visibility PASS; SVG design PASS, integration pending |
| HAR-08 Tiel | Generation/MTP/tool calls PASS; full acceptance partial |

Prefer native equivalents rather than copying Hermes-specific implementations. SELF-AUDIT, EGM, GEPA, Dreaming, Curator, Readonly Guard and Hard Stop are not accepted Harness migrations. No protected Verifier gate or multi-agent concurrency is claimed.

Source basis: Cross Audit Live checkpoint of 29 November, Theme contract, Roadmap and Model Lab of 30 November, and subsequent owner-reported session/DevTools observations and 1 December SVG design approval. Historical session metrics are recorded observations, not newly inspected raw exports. Configuration changes were reported by the operator. Private paths, credentials and session IDs omitted. No new local tests performed.
