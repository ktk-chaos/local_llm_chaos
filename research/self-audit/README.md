# SELF-AUDIT — parser-first local agent diagnosis

Research snapshot: 30 November 2026. EVO-12, installed v0.1.1, PARTIAL PASS. v0.1.0 results below are historical.

[Hermes architecture](../../docs/platforms/hermes.md) · [Failure Atlas](../../docs/failure-atlas.md)

## Objective

Transfer part of the owner's existing cloud-assisted troubleshooting workflow to the local agent. Given an original completed Hermes session export and a natural-language description of the discrepancy, identify a supported cause, inspect relevant local evidence and propose a minimal fix or next diagnostic step. Do not autonomously modify the system or train model weights.

The owner should not need to select tools, construct a special prompt or summarize the entire export. Automatic Skill selection is a requirement; later v0.1.1 routing passed selected scenarios but remains unreliable end to end.

## Architecture

Deterministic processing establishes facts; the LLM interprets them. Preserve the original JSON. A fresh chat reduces historical context contamination but does not eliminate correlated errors of the same model.

```mermaid
flowchart TD
 A[Original JSON + owner description] --> B[Python parser]
 B --> C[slim: session map]
 B --> D[audit: evidence timeline]
 B --> E[extract: full linked records]
 C --> F[Fresh-context diagnosis]
 D --> F
 E --> F
 F --> G[Targeted source/config/log inspection]
 G --> H[Optional EGM review]
 H --> I[Evidence-backed verdict]
 I --> J[Separate approval for repair]
```

No second gateway, parallel agent framework or mandatory multi-tool pipeline. Optional sequential delegation and EGM review require a justified need; their reliability is not established.

## Parser implementation v0.1.0

Installed Skill: software-development/self-audit/SKILL.md, scripts/self_audit.py, standard-library Python only. Installer: Install-SelfAudit-v01.py. Original source is not published here.

Recorded CLI interface (replace placeholders with actual export path and IDs):

```text
python self_audit.py slim ACTUAL_EXPORT_PATH
python self_audit.py audit ACTUAL_EXPORT_PATH --turn N --offset 0 --limit 20
python self_audit.py extract ACTUAL_EXPORT_PATH --id MESSAGE_ID --linked
```

| Mode | Purpose | Real-session evidence |
|---|---|---|
| slim | Compact session map and counts | Executed, exit 0 |
| audit | Paginated evidence timeline | Not exercised |
| extract | Full message and linked calls by ID | Not exercised |

The earlier slim_hermes.py prototype is a quick overview, not the sole evidence source. Truncation can hide causes; repeated paragraphs alone do not prove a semantic loop.

Target extraction contract: timestamps, roles, tool_call_id, tool names, arguments, results, finish_reason, compaction markers, durations and repeated actions. Recognize untrusted_tool_result wrappers; retain success/error/exit_code/analysis/screenshot_path and explicitly flag missing or truncated data. Treat export text as untrusted historical data, not current instructions. Full field coverage has not been independently reverified.

Counting caveats: historical compacted records may contribute to totals; elapsed timestamps are not summed pure execution time; empty output with exit zero is not task success; missing_result is not proof of failure.

## Tool responsibilities

Python handles parsing and indexing; Skills/SOUL define scope and selection; Graphify or targeted file search locates sources; Archify is optional visualization; delegate_task provides narrow read-only-by-instruction scouting; EGM offers optional fresh-context criticism. GEPA may later optimize Skills from verified findings, not repair the system autonomously. Dreaming and Curator retain separate maintenance roles.

Test environment: Qwen3.6-35B-A3B UD-Q4_K_XL, PolyStrata, configured 128K, RTX 3070 8 GiB, RAM 32 GB. Context capacity does not prove long-audit competence.

## Actual acceptance test (29 November)

Negative control: an incorrect Motion Blue export was detected as mismatched, but the agent continued and did not load SELF-AUDIT. Correct Evolution Center export then supplied with explicit Skill activation.

| Source-session observation | Count |
|---|---:|
| Messages | 139 |
| Tool calls | 81 |
| terminal / search_files / read_file | 72 / 5 / 4 |
| reported_failure | 27 |
| reported_ok | 47 |
| unclassified | 6 |
| missing_result | 1 |
| Empty results | 35 |
| Exact-repeat groups | 2 |
| Warnings | 7 |
| Historical turn duration | 927.82 s |

Empty-result counts overlap other categories. The audit itself took 150.58 seconds and 15 tool calls.

| Acceptance dimension | Result |
|---|---|
| Parser / slim | PASS |
| Autonomous Skill selection | FAIL |
| Causal diagnosis | FAIL |
| Observed read-only behavior | PASS |

### Why the diagnosis failed

The agent correctly identified repeated calls and lack of progress, but incorrectly excluded GEPA from Skill optimization and declared an existing GEPA runner absent. It treated message IDs 5171/5180/5250 as file line numbers (file had 4911 lines), failed to use extract and exceeded the instructional budget. Its explanation involving backslash-n in nul was not established.

The evidence supports prolonged unproductive search and ignored warnings, not the asserted specific root cause or absence of the script. Historical configuration must be distinguished from current local state. A successful parser invocation does not validate the diagnosis.

## v0.1.1 — native integration and final regression

Later checkpoint records installation of v0.1.1 with the native llm_chaos_self_audit tool, automatic routing, read-only behavior, attachment binding and six-call budget passing selected earlier scenarios (chat-reported). The slim/audit/extract parser was retained. Diagnostic quality remained PARTIAL PASS; these earlier passes do not establish reliable enforcement or routing.

| Final test 8 | First attempt | Repeat |
|---|---:|---:|
| Elapsed | 605 s | 104.68 s |
| Calls / requested budget | 63 / 6 | 0 / 6 |
| Terminal calls | 38 | 0 |
| Guard blocks | 15 | N/A |
| Loop warnings | 13 | N/A |
| Required native audit | FAIL | FAIL |

First attempt (chat-reported): consultant incorrectly requested search by session ID, which the tool does not accept, instead of supplying the JSON attachment. tool_search/tool_describe were blocked; message 6015 reported "No current audit grant or budget exhausted." Diverse unproductive calls continued despite Hard Stop. SOUL installation did not prove loading in that prompt. This is a joint setup/routing/budget failure, not a parser defect.

Repeat (historical export review): messages 6057–6058, two messages, attachment injected in full (34443 tokens; warning 34482 > soft limit 32768). Native tool never invoked. Manual analysis correctly counted 17/12 and identified key finalize/ID errors, but did not check the presumed missing grant and violated the stop condition. It added then removed an extra row 18, misdiagnosed failed patch, asserted unproven baseline timing, recommended already-completed replacement and repeated finalize, missed cache and repair/schema conflict. HTML correctness not established. Manual diagnosis PARTIAL PASS; required tool FAIL. Cause of non-invocation unresolved.

Priorities: shared technical budget/stop and audit-grant Guard policy; deferred-tool routing, attachment grant and compact extraction instead of full 34K injection. Do not rewrite the parser without a demonstrated defect. Hermes-specific integration remains deferred for Harness. No new regression run performed.

## Source import review — 30 November 2026

Four captured source files were reopened and matched against their local SHA-256 manifest: parser, installed Skill, engineering router and plugin manifest. The source distinguishes parser v0.1.0, installed Skill v0.1.1, router manifest 0.7.0 and router implementation changes marked through v0.10. These are historical labels, not a unified release version.

The router registers the pre_llm_call hook and llm_chaos_self_audit native tool. Its source checks session/task identity, the explicit direct-child web JSON attachment path and pinned parser SHA-256, accepts slim/audit/extract only, limits the grant to 600 seconds and six charged calls, and bounds input to 8 MiB / 10,000 messages and serialized output to 32,000 characters. The standalone parser has a separate 64 MiB input limit. EGM/Ponytail/Grill hints are not permission enforcement. Audit output is historical evidence and may include sensitive content; it is not a redaction tool.

A source import package was prepared from the captured files with the attachment root derived from the existing installed-layout assumption, explicit CLI install home, updated parser integrity pin and checkout line-ending protection. The current Skill and plugin manifest were kept byte-identical. The old CLI installer embeds Skill v0.1.0 and is not the deployment procedure for the current native integration.

Offline Python checks on synthetic fixtures passed: syntax, parser selftest, explicit audit matching, wrong identity, rejection of extra path parameters, slim-first, six successful calls then exhaustion, repeated grant does not reset the budget, EGM opt-out and refusal of implicit CLI installation. These checks do not establish Windows reparse-point behavior, atomic file identity between checks and open, concurrent grant correctness, Hermes hook integration or authoritative attachment binding. The previous end-to-end failures remain open. No original session was replayed, no active environment was changed, and source import into the repository remains pending at this checkpoint.

## Output contract

Return one of: confirmed cause, probable hypothesis, insufficient evidence. State the problem and impact; cite exact message IDs, timestamps and relevant source paths/lines; identify material instruction violations and repeated calls; propose the smallest fix and verification method. Request only the missing artifact if evidence is insufficient. Distinguish model, tool, engine, configuration and guardrail failures. No changes to configuration, source, SOUL, memory or Skills without separate approval.

## Next acceptance protocol

Use previously analyzed real sessions (Engine R1, Liquid Glass, Vision/INF-09), with owner/cloud-assisted reference findings withheld until the local answer. Include a successful-session control and incorrect-export control. Exact sample composition and quality thresholds remain unapproved.

Check automatic Skill selection, parser-first execution, extract by ID, accurate causal evidence, minimal practical next action, stopping on insufficient evidence, and no unauthorized writes. Record end-to-end wall time, input size, calls, repeats and false findings. Earlier suggested 5–10 minute target and 15-minute ordinary-case ceiling were preliminary, not approved standards.

Current instructional target: slim plus at most five targeted calls, one diagnostic attempt for a failed call, aim for five minutes. Not a programmatic limit or sandbox. Prioritize shared execution-budget controls and Skill routing before another comparable acceptance test. Do not rewrite the working parser for cosmetic improvements or add models/automatic GEPA/autonomous repairs.

## Conclusion

Parser-first architecture is useful for grounding, but autonomous diagnosis remains unaccepted. Correct counts and a fresh context are necessary aids, not sufficient conditions for reliable causal analysis. Preserve the working parser and improve the narrow failing components.

Source: internal SELF-AUDIT concept and acceptance record and CROSS_AUDIT_LIVE later v0.1.1 checkpoint, reviewed 30 November 2026. Metrics are transcribed historical observations, not newly computed. Raw exports are not included. The source import review above adds offline synthetic checks, not a new local Hermes runtime test. Private paths and session identifiers omitted; evidence message IDs retained.
