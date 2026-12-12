# Failure Atlas — lessons from Local LLM Chaos

Snapshot: 29 November–13 December 2026. A record of observed failures, attempted fixes and unresolved questions, not a universal troubleshooting guide.

[Architecture](architecture.md) · [Hermes](platforms/hermes.md) · [Harness](platforms/deepseek-harness.md) · [Engine benchmark](../benchmarks/engines/README.md)

## 1. The failure chain

The project evolved from getting large local models to run, through engine comparisons, agent discipline and memory experiments, to platform migration and UI development. Faster inference repeatedly failed to translate into completed tasks. More Skills and reviewers did not automatically improve reliability. The most useful changes often came from inspecting configuration, reducing redundant work and separating deterministic evidence from model interpretation.

Status labels: FIXED (observed defect removed), PARTIAL (specific evidence but incomplete acceptance), OPEN (unresolved), RETIRED (approach abandoned). Historical observations are not controlled experiments unless explicitly stated.

## 2. Inference and resources

### INF-F01 — Storage latency mistaken for model capability [PARTIAL]

Historical Ollama observations: Qwen3.6-35B-A3B at configured 128K on HDD hit a 300-second stream idle timeout; after moving weights to SSD first response was reported at 65–67 seconds. Original logs unavailable. This is first-response latency, not isolated weight loading or a controlled storage benchmark. SSD is now part of the baseline. Inspect disk reads, memory pressure and cache residency before blaming the model.

### INF-F02 — Host memory pressure despite acceptable VRAM [OBSERVED / OPEN]

Strata R1: peak VRAM 7587 MiB, minimum free RAM 180 MB, peak commit 43.27 GiB, PagesInputPersec peak 315353/s; timed out at 900.22 s. Disk-backed faults can include mapped model weights, not just pagefile activity. PolyStrata's different placement and memory behavior were more practical on the test PC, but no engine passed the application task. Do not equate committed memory with resident RAM.

### INF-F03 — Fast decoding does not mean fast task completion [OBSERVED]

R1 PolyStrata decoded 46.91 tokens/s versus llama.cpp 21.91, yet generated 19141 versus 8269 output tokens and took 586.86 versus 589.86 s. Both failed. RustingStrata decoded 52.81 tokens/s but the agent loop aborted. Measure accepted artifacts, total time, tool calls and errors, not only tokens/s.

### INF-F04 — Cache eviction and repeated prefill [PARTIAL]

llama.cpp R1 cache state 2130.607 MiB exceeded the configured 2048 MiB limit; observed re-prefill 29854 tokens / 89.483 s. PolyStrata R1 also had large re-prefills; approval/cache interaction is a hypothesis, not a confirmed cause. Later PolyStrata conversation cache 3072 MiB / two slots showed A→B→A reuse 19801/19802 tokens and 10.97→0.188 s; 48K reuse 38912/48402, 23.84→8.39 s. These later cache observations are not R1 results or guarantees of reuse in all sessions.

13 December follow-up: one managed model unload and subsequent conversational request restored 22,845 prompt tokens with 23 new tokens (99.899% reuse), approximately 0.898 s state restoration. A separate timed unload also passed, with cold prefill possible when no eligible state was available. This supports recovery in the observed scenario, not universal reuse or a complete latency comparison. See the [runtime lifecycle report](../benchmarks/engines/runtime-lifecycle-dec13.md).

### INF-F05 — Pathological repetition inflates decoding throughput [OBSERVED / OPEN]

Owner-reported Tiel session analysis: decoding increased from 48 to 56 tokens/s, Expert Cache from 2303 to 2728 experts. During repeated reasoning, decoding reached 88.3 tokens/s with 99.2% MTP acceptance. The project analysis reported dynamic VRAM redistribution between Attention Cache and Expert Cache, but repeated text also inflated the average throughput. Do not treat these observations as a controlled speedup or causal attribution. See [Funny Thing #002](../research/funny-things/002-the-faster-it-thinks.md). Adaptive Inference Performance remains open.

### INF-F06 — Correct configuration, wrong runtime home [RECOVERED]

On 6 December, Hermes continued using an earlier inference endpoint after the local profile proxy had been introduced. The running environment resolved an older Hermes home. Setting the intended HERMES_HOME for the launcher and restarting restored requests through the proxy; actual responses and profile telemetry were subsequently observed. The exact contribution of each correction was not isolated. Inspect the running process's effective environment, selected provider and actual request destination, not just the configuration file on disk. Do not expose keys or dump the complete environment.

### INF-F07 — Successful long-context retrieval is not complete generation [OBSERVED]

In the December synthetic comparison, a configuration could recover all four planted values from a near-full 128K prompt at over 20 tokens/s yet exhaust a 512-token generation budget on separate summary tasks without a final answer. This is not a controlled comparison of model intelligence, nor proof that long context caused the missing answer. Record finish reason, final-answer presence, task acceptance and decode separately. Raising the budget may help but does not establish a reliable recovery mechanism. See [near-full context observations](../benchmarks/engines/near-full-context-dec06.md).

### INF-F08 — A preloaded model can miss persistent context restoration [FIXED / TARGETED]

In the 9 December restart experiment, the saved state index survived the restart, but the first request to the already-loaded model performed a cold prefill of 79,669 prompt tokens with no reuse (50.57 s prefill). The presence of saved state and a ready model was insufficient to establish restoration. A targeted follow-up change was tested in a real conversation after a full restart: 79,700 reused and 19 new prompt tokens, 99.976% reuse, with restoration taking 15.03 s.

These were successive observations, not identical controlled prompts or a full latency comparison. Verify restoration on the first request after startup, including the case where the model is already loaded. A valid snapshot index alone is not a cache hit. Other models and unexpected-shutdown recovery are not accepted by this test.

### INF-F09 — Historical process records may prevent startup after reboot [OPEN / IDENTIFIED RISK]

During review of the Windows startup workflow, a potential failure was identified: historical process records may persist across an operating-system restart and prevent the next launch even when the previous processes are no longer running. A real failure after reboot has not been reproduced. Manually triggered scheduled cold startup after normal shutdown passed.

Treat stale records and actual process liveness as separate questions. Do not equate a historical record with a live process, or remove records and terminate processes merely to make startup proceed. Normal shutdown is the current operational workaround; actual reboot and unexpected-shutdown recovery remain to be tested. Related: EVO-F07 and the [runtime lifecycle report](../benchmarks/engines/runtime-lifecycle-dec13.md).

### INF-F10 — A diagnostic failure mistaken for a startup failure [OBSERVED]

On 13 December, a status command was issued immediately after manually triggering a Windows scheduled startup. The status command reported another launch in progress, while the scheduled operation was still running. Later task status and startup results confirmed exit code zero, a ready agent service, and inference services stopped as intended.

An overlapping diagnostic rejection does not establish that the operation being observed failed. Check the original operation's completion, service readiness and resulting state before retrying or attempting cleanup. In this case no additional repair was required.

### INF-F11 — Startup shortcut creation fails despite apparently sufficient permissions [WORKAROUND]

Creating a per-user Windows Startup shortcut failed, although inspection subsequently showed full access for the current user in the directory's ACL. The exact reason for the failure was not established. The project did not broaden directory permissions. Instead, a per-user scheduled startup was registered and successfully exercised both with an existing agent service and after a normal full shutdown. Actual Windows sign-in after reboot remains pending.

A directory ACL alone does not establish effective success of a particular file operation. Diagnose the specific operation before changing permissions, and distinguish a successful alternative from a confirmed root-cause fix.

## 3. Agent output and verification

### AG-F01 — All four engines failed the same real task [OBSERVED]

Disk Analyzer R1 used a fixed fixture: 703490 bytes, 180 files, 25 directories, six duplicate groups and eleven extensions. llama.cpp produced an incorrect root total and browser filtering; Strata timed out without reports; PolyStrata produced root 69095 instead of 703490 and incomplete keys; RustingStrata produced zero directory totals with Windows-path handling defects. PolyStrata claimed checks passed despite defects. Independent browser/fixture acceptance was incomplete. See the benchmark for exact settings and evidence limits. Use deterministic totals, path normalization, schema checks and browser behavior tests rather than self-reported success.

### AG-F02 — Repetition guards miss diverse unproductive actions [OPEN]

Hermes Hard Stop blocked selected identical repeats, but long searches with varying arguments continued. Evolution Center investigation took 927.82 s, 81 calls (72 terminal), 27 reported failures, 35 empty results and seven loop warnings, without a recorded final response. A later audit exceeded its instructional call budget. Harness Governor also blocked real tasks without a final response. Repetition limits are not total budgets or graceful completion. Proposed remedy: native Steering at safe step boundaries, durable checkpoint, bounded grace steps; not deployed.

December follow-up: project session observations recorded repeated attempts to use an unavailable capability despite the repetition guard being enabled. The exact reason the guard did not terminate that sequence was not established. Configuration alone is not runtime acceptance. A reported tool failure should lead to an appropriate alternative or an explicit blocker, not repeated calls or attempts to circumvent the capability boundary. No general fix accepted.

### AG-F03 — Reasoning loop inside inference [OPEN]

Qwen High continued repeating a reasoning paragraph around 61 tokens/s at 33% context during a UI task. This is different from repeated tool calls and not evidence of hardware failure. Governor cannot necessarily intervene mid-inference. Backend reasoning_loop_recovery and reasoning_close_retry require separate runtime verification. No confirmed fix.

### AG-F04 — To-dos do not guarantee task completion [PARTIAL]

Early runs created task lists late or marked all items complete together despite a layout failure. AGENTS.md now instructs first-call To-dos for complex tasks, one active item, verification before completion and durable checkpoint. Later Qwen/Inkling followed first-call instruction, but blocked runs still occurred. Restart and compaction recovery remain unverified.

### AG-F05 — Intra-inference reasoning loop + inter-step deterministic repetition [OPEN]

Owner-reported Tiel Coder 35B-A3B case (1 December update): repeated generations of more than 12K tokens, identical reasoning across multiple steps and repeated todo_write calls. The cycle survived compaction. Tool Governor limited tool activity without interrupting pathological generation. The owner stopped the turn.

This combines an intra-inference reasoning failure with inter-step deterministic repetition. Compaction is not a guaranteed recovery mechanism. Distinguish Tool Governor (tool/step control), Soft Stop (step-boundary steering and wrap-up) and [Reasoning Loop Guard — Apple of Eden](../research/reasoning-loop-guard/README.md) (planned stream-level detection, interception and recovery). No accepted fix. Original traces were not inspected for this addition.

### AG-F07 — Error recognition without autonomous completion [OBSERVED]

A December local-agent evaluation exposed a stale file reference. An agent recognized the error and found an alternative directory, but requested permission to read the replacement file even though the task already authorized that read. Other runs recovered the requested evidence with additional tool activity. This is an observed distinction between error recognition, strategy change and authorized task completion, not a standardized capability score. Evaluate all three, and distinguish unnecessary confirmation from appropriate permission checks. No general fix has been accepted.

## 4. Context management

### CTX-F01 — Nominal 128K context compacted at 32K [PARTIAL FIX]

Harness 0.2.2-rc.5 compaction-basic default headroom 65536, maxTokens 32768 and thresholdRatio 0.8 gave min(131072*0.8,131072-32768-65536)=32768. First compaction observed around 31.8–34K. Initial UI build: 23 compaction starts, 13 errors, about 29m55s completed compaction within 47m31s. Ambient repair: 11 starts, four errors, 12m18s compaction within 17m34s. Summary drift changed task identity in another session.

Applied YAML-only correction across four Web presets: headroomTokens 8192, thresholdRatio 0.8, retainRatio 0.16; active profile maxTokens 16384 for three models. Calculated threshold ~104858 (80%). Real post-restart task reached ~63.8K without compaction. Full threshold not reached; UI and Governor defects persisted. See [Harness architecture](platforms/deepseek-harness.md#2-critical-finding-hidden-early-compaction-har-02) for exact configuration and rollback. Updates may overwrite presets. Do not infer a quantitative fraction of failures fixed from different sessions.

### CTX-F02 — Tool inspection consumes context [PARTIAL]

A broad SDK slot-tree dump returned roughly 49931 characters (~12491 estimated tokens), was truncated and contributed to context pressure. Prefer exact service/event/subtree queries and known source paths. Do not repeat completed SDK research. Pruning tool results is distinct from compaction.

### CTX-F03 — Unicode escaping inflates agent handoff payloads [FIXED / TARGETED]

Observed direct agent messages and Kanban responses contained unnecessary escaped Unicode representations. A targeted serialization correction preserved the data structure and passed two runtime delivery checks. Recorded direct-message size fell from 10,074 to 2,484 characters (75.3% lower); Kanban response size fell from 13,087 to 5,172 characters (60.5% lower).

The measured unit is characters, not tokens. These results do not prove an equal percentage reduction in context consumption or latency. Compare equivalent payloads using the actual tokenizer and verify delivery, structure and round-trip semantics before generalizing. See the [runtime lifecycle report](../benchmarks/engines/runtime-lifecycle-dec13.md).

### CTX-F04 — An interface error does not necessarily mean compaction failed [PARTIAL]

During a local Hermes manual compaction test, the interface reported a session mutation disconnection. Subsequent persisted session inspection showed 39 of 67 messages archived; a later export contained 42,516 tokens compared with 94,023 in the earlier export. A subsequent file-reading task passed. The UI error was therefore not sufficient evidence that the underlying compaction operation had failed.

The two export counts are recorded observations, not a controlled identical-prompt token comparison or proof of lossless memory. Inspect persisted history and test continuation before retrying a potentially state-changing operation. Automatic threshold behavior, historical retrieval and full recovery remain unaccepted.

## 5. Learning, routing and diagnosis

### EVO-F01 — Optimizer improves scores but worsens instructions [RETIRED CANDIDATE]

GEPA Motion Blue experiment improved validation 0.7→0.9 and holdout 0.5→0.7 but retained a known bad selector, changed role/language requirements and introduced unsupported advice. Candidate rejected; original live Skill unchanged. Lexical metrics were vulnerable to reward hacking. Manual optimization, constrained addenda and real-task validation replace automatic promotion. No model weight training.

### EVO-F02 — Multiple maintenance mechanisms are not a lock [OPEN]

Evolution Center exposed Dreaming, Curator and GEPA; selected duplicate-launch and pairwise checks worked, but polling and partial process checks did not establish global atomic exclusion with inference. Dreaming paused, Curator prune-only, GEPA manual. Avoid concurrent maintenance and automatic live Skill replacement. A subsequent restart-recovery fix (EVO-F07) restored UI availability; it did not establish global mutual exclusion.

### EVO-F03 — Skill routing is not intent understanding [PARTIAL]

Prompt-based EGM routing failed; local pre_llm_call Engineering Router improved injection. Separate Hermes Skill Router was disabled after Russian negation errors. PL/manual deduplication passed in v0.10. Ponytail basic case passed; combined Grill/Ponytail produced useful questions but violated a no-tools constraint. Test negative controls and permissions, not just activation.

### EVO-F04 — Skill activation accidentally expands permissions [PARTIAL]

A follow-up requesting Ponytail led the model to write and run files despite prior restrictions. Adapter v1.1 states activation cannot grant permissions; basic regression passed, broader follow-up enforcement unverified. Instructional boundaries are not technical sandboxing. Readonly Guard passed selected checks only.

### EVO-F05 — Fresh-context reviewer repeats model errors [OPEN]

EGM high-risk review loaded the Skill but skipped mandatory Goldfish delegation and made incorrect findings. Earlier manual and automatic review activation worked. Same-model fresh context reduces shared history, not systematic model errors. Require evidence, negative controls and actual delegation before accepting the review mechanism.

December follow-up: in a later agent handoff, the receiving agent gave a strongly positive assessment without sufficient independent evidence of the reported work. This is a separate observed review-quality limitation; the underlying implementation was not independently re-tested for this entry. Successful delivery and agreement between agents do not establish artifact correctness. Require direct inspection or reproducible acceptance evidence before promoting a reported result.

### EVO-F06 — Correct parser, incorrect diagnosis [PARTIAL]

Historical SELF-AUDIT v0.1.0 parser extracted 139 messages, 81 calls and seven loop warnings from a real session. Audit took 150.58 s and 15 calls; automatic Skill selection and causal diagnosis failed. Model confused message IDs with line numbers and claimed an existing script was absent. Preserve original exports, extract exact evidence, distinguish historical from current state, stop when evidence is insufficient. Parser PASS does not establish diagnosis PASS. Later installed v0.1.1 passed selected integration scenarios but final regression failed required tool use (63/6 calls, then zero native calls with full 34443-token attachment injection). See [SELF-AUDIT research](../research/self-audit/README.md).

### EVO-F07 — Historical action outcome mistaken for process liveness [FIXED / TARGETED]

After a Hermes backend restart, a completed-or-interrupted background action lost its in-memory process handle and exit status while its log remained. The interface interpreted that historical log as an uncertain active action and indefinitely disabled Dreaming, Curator and GEPA controls. The absence of a process handle alone was not evidence that the detached process had stopped.

The local repair separates liveness from outcome, checks known maintenance processes and keeps admission blocked when liveness cannot be determined. Historical logs remain intact and an unknown exit code is not converted into success. Read-only preflight confirmed no matching processes; the patch and Webapp build passed, and the owner confirmed recovered UI states after restart on 6 December. Full TypeScript typecheck was not completed; actual concurrent maintenance and global inference exclusion remain unverified. See EVO-F02. This describes the observed defect and targeted recovery, not a portable process-supervision implementation.

## 6. Integration and UI

### UI-F01 — Theme wrapper breaks scrolling [TARGETED FIX]

Harness plugin installed and palette/toggle worked, but active theme broke scroll. Disabling only the plugin restored UI. A custom settings section solved activation visibility, not layout. Native PixelWhale uses display: contents with an absolute non-interactive canvas; repair using display: contents subsequently restored scrolling in owner testing. Full regression remains pending. Preserve native flex/scroll geometry and children. Validate long history and composer before adding animations.

### UI-F02 — Successful syntax check is not visual acceptance [OPEN]

Hermes Liquid theme loaded custom CSS but ambient was not visible, composer outline was static and tooltip contrast needed work. Harness similarly displayed small Stress without full ambient. Stacking and opaque layers require actual DOM/computed-style inspection. Liquid deferred; Harness static layout not accepted.

### UI-F03 — Fragile text patch damages JavaScript [RECOVERED]

Initial Harness build introduced literal backslash-n sequences during a PowerShell regex patch; Ambient also had an out-of-scope ctx reference and incorrect sidebar token. Recovery rewrote the damaged client and passed node --check. Syntax recovery did not fix scrolling. Prefer bounded edits, inspect diff, verify syntax and compare installed/source hashes.

### UI-F04 — Vision and browser inspection are separate capabilities [OPEN]

CDP/DOM inspection worked in observed scenarios; vision was unreliable and blocked parts of visual acceptance. Do not change auth/SSRF or rebuild the entire Webapp merely to bypass a vision problem. Use operator screenshots/acceptance or a verified compatible vision model. Exact timeout root cause is not established in this atlas.

### UI-F05 — Plugin compatibility and stale installed copies [RISK]

dsh-devtools version compatibility rejected; no bypass. Skin Lab peer warnings did not justify downgrading Cordis. Local file dependency may be copied, so source edits need not update installed code. Check hashes, version range and actual runtime; disable the individual plugin for rollback.

### UI-F06 — CSS Modules selector mismatch and stacking context [PARTIAL FIX]

Owner-reported Harness Ambient/Stress case: source .root became wSkVaW_root in the live DOM. The syntactically valid fix did not match. DevTools identified a stacking-context issue; temporary isolation: isolate restored visibility. After correcting the selector, the owner confirmed both visual elements appeared. This is a targeted visibility result, not full theme acceptance. Inspect live selectors and computed styles before applying source patches. The proposed [ui-runtime-debugging Skill](../research/ui-runtime-debugging/README.md) is not implemented.

### UI-F07 — Const reassignment in component cleanup [TARGETED FIX]

Owner's DevTools showed TypeError: Assignment to constant variable at client.js:45, crashing sidebar.settings and hiding settings after activation. REACTORS was const but cleanup reassigned the array using filter(). Tiel changed it to let; syntax PASS and manual four-state switching subsequently demonstrated. Runtime lifecycle testing is necessary; syntax PASS alone is insufficient. Verify repeated theme toggles, mounting/unmounting and console. Full regression remains pending.

### UI-F08 — Backend readiness is not plugin request compatibility [FIXED / TARGETED]

A local status plugin loaded, but direct HTTP requests returned Unauthorized even though the backend was running. Switching to the platform-supported plugin request interface restored status and telemetry in the observed environment. A subsequent resume action also succeeded. This was an integration compatibility defect, not evidence that the inference engine was unavailable.

Use the documented host integration contract instead of treating a working backend as proof that an arbitrary plugin request should succeed. Do not weaken authentication to work around an integration failure. Full control-workflow acceptance remains pending.

### UI-F09 — Text selection unintentionally drags a status indicator [FIXED / TARGETED]

In a local runtime status panel, selecting log text also moved the parent status indicator. The initial text-selection improvement did not resolve this interaction. A targeted event-handling correction separated log interaction from indicator dragging; the operator confirmed the behavior was corrected.

Validate text selection and copy interactions inside draggable containers, not only rendering and button clicks. Preserve ordinary selection behavior. Clipboard content and the full set of runtime controls were not separately accepted in this case.

### AG-F06 — Indecision loop during exact-match editing [OPEN]

During Russian PROGRESS.md updates, Tiel repeatedly reconsidered the same text replacement, even proposing an already successful operation. Manual reconstruction introduced typos including mixed scripts; the model recognized these but remained stuck. The owner translated internal docs and added bounded authorized editing recovery to global instructions. Language-related token savings and loop mitigation not controlled-tested; encoding fault not established. See [Funny Thing #003](../research/funny-things/003-actually-let-me-reconsider.md). Candidate RLG replay case.

## 7. Approaches deliberately not pursued

- Separate CPU scout: abandoned due to resource pressure and latency.
- Parallel large-model agents: incompatible with the current one-slot resource policy.
- Duplicate context engines, task queues and competing routers: rejected or deferred in favor of native capabilities.
- Mandatory protected Verifier: historical research, not an accepted active security boundary.
- Automatic scheduled GEPA and live candidate promotion: not accepted.

These are project-specific decisions, not claims that the approaches cannot work on other hardware.

## 8. Diagnostic order for future incidents

1. Preserve original logs, exports, configuration and artifacts.
2. Check resource pressure, engine requests and cache behavior.
3. Check actual context threshold, output budget, compaction and pruning.
4. Distinguish tool failure, repeated calls, reasoning loop and platform stop.
5. Inspect exact source/config and reproduce the smallest relevant defect.
6. Apply one reversible change, verify real output and record remaining uncertainty.

Do not change model, engine, Skills and memory simultaneously. A successful install, fast generation or confident final answer is not acceptance.

Source basis: recorded project checkpoints, platform architecture, Engine R1 and SELF-AUDIT records. Historical raw exports and local files were not re-inspected for this document; early storage logs are missing. No new tests or universal causal claims. The 1 December additions are based on owner-supplied project findings, not fresh raw-log or DOM inspection. The 6 December additions use recorded local results, owner-supplied diagnostic output and targeted source inspection; no fresh controlled model comparison or concurrency stress test was performed. The 13 December additions use recorded project-session findings and operator output; earlier traces and private implementation files were not re-inspected for this publication. INF-F09 is a source-review risk rather than a reproduced reboot failure. No new runtime tests were performed. This atlas remains non-exhaustive.
