# Independent agent runtime and on-demand inference on consumer hardware

12–13 December 2026 | Local integration experiment, not a software release.

[Engine experiments](README.md) · [Earlier PIS experiment](persistent-inference-state-dec09.md) · [Roadmap](../../ROADMAP.md)

## Objective

An always-available local agent interface need not keep a large model resident in memory. This experiment separates the agent service from the inference services while retaining one sequential inference slot. It addresses resource availability and practical operation on a Windows desktop, not autonomous task quality.

Test platform: Windows 11, Ryzen 5 2600X, 32 GB RAM, RTX 3070 8 GiB. Hermes Agent v1.0.0 and PolyStrata v0.2.20-poly.13 (engine 0.1.66). The existing seven model configurations passed short text-generation smoke checks (7/7); this is not a new near-full-context benchmark, comprehensive tool/vision test, or model ranking.

## Runtime states

| State | Agent service | Inference services | Model |
| --- | --- | --- | --- |
| Active | Available | Running | Loaded |
| Standby | Available | Running | Unloaded; a subsequent request can reload it |
| Offline | Available | Stopped | Unloaded; inference must be started explicitly |

The distinction is important: unloading model weights is not equivalent to stopping the inference services. The agent interface remains available when inference is offline, but local generation does not.

Independent start and stop were exercised without restarting the agent service. Background processes can run without visible console windows. Normal shutdown and bounded log rotation passed their recorded checks; this does not establish recovery from an operating-system crash.

## Observed sleep and wake

One recorded manual sleep/wake cycle with MeroMero 26B-A4B Heretic2:

| Metric | Before sleep | After sleep | Difference |
| --- | ---: | ---: | ---: |
| GPU memory usage | 7,372 MiB | 849 MiB | 6,523 MiB (6.37 GiB) lower |
| System RAM usage | 22.53 GiB | 9.29 GiB | 13.24 GiB lower |

A context snapshot was saved in approximately 2.78 s. On the next real conversational request, model reload and state restoration worked:

| Metric | Observed value |
| --- | ---: |
| Reused prompt tokens | 22,845 |
| New prompt tokens | 23 |
| Prompt reuse | 99.899% |
| State restoration | 0.898 s |

Prompt reuse is reused / (reused + new), not a percentage reduction in end-to-end response latency. Restoration time excludes the full model reload and subsequent generation. Memory figures are observed system readings on one machine; they are not isolated allocation measurements or guaranteed savings for other models.

Timed idle unloading also worked in a separate observation. State preservation is conditional; an unloaded model can require cold prefill if no eligible matching state is available. The experiment does not establish full restart restoration for every model, endurance, or crash recovery.

## Operator experience

A local status panel displays runtime state, process availability, resource usage and recent logs, with controls for inference startup, shutdown and model unloading. Status and log rendering, panel positioning, text selection and the observed resume action were accepted locally. The complete sequence of controls, clipboard output and timer changes has not been independently accepted as a single UI workflow.

Windows scheduled startup was exercised twice: once with the agent service already running (no duplicate), and once after a normal full shutdown. Both runs completed successfully. The latter started only the agent service and left inference offline. Actual startup triggered by Windows sign-in after reboot remains pending. Safe recovery after an unexpected shutdown remains open; use normal shutdown in the meantime.

## Agent payload overhead

A separate integration change reduced unnecessary escaping in two observed handoff payloads while retaining their data structure.

| Payload | Before (characters) | After (characters) | Reduction |
| --- | ---: | ---: | ---: |
| Direct agent message | 10,074 | 2,484 | 75.3% |
| Kanban response | 13,087 | 5,172 | 60.5% |

Two runtime delivery checks passed. These are character counts, not token measurements or guaranteed context savings. Equivalent-content token counts and end-to-end latency measurements remain open.

## Acceptance and limitations

- Seven short text-generation smoke checks: pass.
- Independent service lifecycle and observed normal shutdown: pass in tested scenarios.
- One recorded manual sleep/wake cycle and a timed unload: pass.
- Local status/log UI: partial acceptance.
- Manually triggered scheduled startup, including cold start: pass.
- Actual Windows reboot/sign-in, unexpected-shutdown recovery, long-run stability and all-model lifecycle acceptance: pending.

This is a sanitized experimental report based on recorded local measurements and operator observations, not a reproducible installation package. Implementation source, machine-specific configuration and private logs are not included. Hermes Agent and PolyStrata are upstream projects; the local integration is independent.
