# Agent Guardrails — execution control and permission boundaries

HAR-03 / EVO-05 | Snapshot: 1 December 2026 | Status: PARTIAL PASS

[Hermes](../../docs/platforms/hermes.md) · [Harness](../../docs/platforms/deepseek-harness.md) · [Failure Atlas](../../docs/failure-atlas.md)

## Motivation

Local agent sessions have exhibited repeated repair attempts, diverse but unproductive tool calls, excessive execution budgets, unauthorized writes and failure to deliver a final response. Behavioral instructions alone have not reliably prevented these outcomes.

The project investigates runtime controls that complement model instructions, preserve operator-defined permissions and bound unproductive execution. Stopping an agent and completing its task are different outcomes.

## Harness: Tool Governor

[Tool Governor](https://github.com/George-Java/dsh-tool-governor) v1.1.0 is a third-party plugin used in Harness 0.2.2-rc.5.

| Setting | Recorded value |
| --- | --- |
| Tool calls per turn | 30 |
| Steps per turn | 25 |
| repeatThreshold | 3 |
| consecutiveFailureThreshold | 3 |
| maxParallelToolCalls | 4 |

The parallel-call setting is part of the recorded Harness execution configuration. These values are configuration targets, not demonstrated strict limits.

Recorded sessions with Gemma and Inkling ended after blocking without a final response. Another recorded session reached 34 calls despite the configured 30-call budget; accounting of failed and parallel calls remains unresolved. Changing action descriptions can evade repeat detection. No global wall-clock timeout or interruption of ongoing inference has been demonstrated.

The owner reported that warnings, model reactions and breakdown events were visible in Hermes but not in the Harness execution interface. UI visibility, delivery to the model and actual enforcement are separate acceptance criteria.

Status: PARTIAL PASS.

## HAR-03A — Tool Governor budget UX

Planned change approved 2 December 2026; existing code and settings have not been changed.

For the current 30-call budget, issue a single attributed soft warning at 27 calls, preserving three calls for wrap-up; at 30 calls stop additional tool execution and request finalization. Derive counts from the actual configured budget, not hardcoded values.

Model-facing messages in English, independent of UI locale:

> Tool Governor: Tool budget 27/30. Finish collecting information and prepare your final response.

> Tool Governor: Tool budget 30/30. Tools are no longer available for this turn. Provide your final response to the user using the information already collected.

Investigate the supported SDK mechanism for delivering a control signal and transitioning to finalization without tools, rather than repeatedly returning ordinary tool errors and triggering retries. Preserve other Governor limits. This is a proposed behavior, not a guarantee of final output.

Acceptance: exactly one warning, correct accounting including batch/parallel calls, no further executed calls after the limit, final response or explicit blocker, no repeated error-loop, and budget reset in the next turn. Coordinate with [Task Ledger](../task-ledger/README.md) and [AOE-01](../reasoning-loop-guard/README.md); current implementation priority remains Reactive UI.

## Hermes: native Hard Stop and Readonly Guard

| Mechanism | Recorded result | Boundary |
| --- | --- | --- |
| [Native tool guardrails](https://github.com/NousResearch/hermes-agent/blob/v0.23.3/agent/tool_guardrails.py) / Hard Stop | Fifth identical terminal call stopped | Repeat protection is not a total execution budget |
| search_files repeat protection | Separate protection observed | Not proof of universal tool coverage |
| [Readonly Guard](https://github.com/mciocchi/hermes-readonly-guard) v3.8 | Selected doctor and write_file block/allow checks passed | Arbitrary shell execution and all write paths not verified |
| Local session controls | Read-only / Plan / Writable and manual Skill selection exposed | UI acceptance, not comprehensive enforcement |

Session isolation test: session A retained Read-only and Ponytail while session B switched to Writable without Ponytail. The UI test passed. Plan/TTL enforcement and complete tool coverage remain unverified.

A SELF-AUDIT regression recorded 63 calls against a requested six-call budget. The six-call target was instructional, not an enforced runtime limit. Diverse unproductive actions can bypass repeat-based stopping.

Status: PARTIAL PASS overall; selected checks passed.

## Conceptual control layers

| Layer | Mechanisms | Status |
| --- | --- | --- |
| Instructions | SOUL.md, AGENTS.md, selected Skills | Operational guidance; adherence partial |
| Permissions | Readonly Guard, session controls | Selected checks passed in Hermes |
| Execution | Tool Governor, native Hard Stop | Partial acceptance in their respective environments |
| Finalization | [Soft Stop](../soft-stop/README.md) | Proposed, not accepted implementation |
| Inference | [Reasoning Loop Guard — Apple of Eden](../reasoning-loop-guard/README.md) | Planned research |

These layers are a conceptual map across two separate agent environments, not a deployed unified stack. Instructions and Skill activation do not grant permissions. Read-only guidance is not an OS sandbox. Session UI state does not establish backend isolation.

## Why stopping is not enough

A hard limit can prevent further calls while leaving an incomplete artifact and no useful final response. Soft Stop investigates attributed steering at step boundaries, checkpointing and bounded finalization before emergency cancellation. The reviewed Turn Budget Guard candidate is not installed; its compatibility range excludes the current Harness version.

An inference-internal reasoning loop may never reach a tool or step boundary. Reasoning Loop Guard investigates this separate failure class. Neither existing tool limits nor proposed step-boundary steering establish inference recovery.

See the linked research pages for the detailed proposals and acceptance criteria; neither is represented as an implemented fix here.

## Attribution and remaining acceptance

Hermes native guardrails are upstream platform functionality. Readonly Guard and Tool Governor are third-party integrations. Local session controls and configuration adaptations are project work. See [Third-party notices](../../THIRD_PARTY_NOTICES.md).

Remaining questions include strict budget accounting, useful finalization, warning delivery, permission coverage and inference interruption. Address concrete blockers during real workloads rather than repeatedly testing solely to obtain PASS. Do not automatically port Hermes-specific guards to Harness or introduce competing stop mechanisms without evidence of need.

Overall status: **PARTIAL PASS**.

Source basis: existing Hermes and Harness platform documentation, Soft Stop research and recorded session acceptance results. No fresh local runtime test or source-code inspection was performed for this publication. No third-party source is redistributed.
