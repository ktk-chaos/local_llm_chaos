# Verifier Core — deterministic acceptance outside the agent

Historical research: 20–21 November 2026. **Status: Deferred — architecture research and prototype testing.** Core v0.1.3 was tested and merged in the historical repository; it is not a released or production-ready tool. Mandatory multi-agent integration is deferred.

## Motivation and trust boundary

An agent's completion report, Team Board status or reviewer approval is not proof that its artifacts meet the contract. The Verifier separates mechanical acceptance from model judgment. The intended trusted gate is run independently of the producing agent, against explicit requirements and recorded artifacts. Mechanical PASS is not semantic correctness or proof of OS isolation.

```mermaid
flowchart TD
 A[Owner-approved contract] --> V[Independent deterministic Gate]
 B[Agent-produced artifacts] --> V
 C[Source evidence and hashes] --> V
 V --> R[Receipt and verification result]
 R --> S[Semantic review]
 S --> O[Owner acceptance or rework]
```

Conceptual trust flow. In the actual SOFT_SINGLE_USER configuration, independence is procedural, not an OS-enforced security boundary.

## Implementation and revision history

Python standard library only. Core files: verifier_core.py, verify_gate.py, verify_hermes_pilot.py, tests/test_core.py. Receipt schema 0.1.3, filename {seq:09d}.receipt.json. Recorded design binds contract, verifier, source files and workspace state with SHA-256 and uses fail-closed JSONPath checks. Exact implementation and supported operators require source inspection.

| Version | Recorded tests / review |
|---|---|
| v0.1 | 18 unit tests in test environment; review found omitted tasks.body, incomplete Windows NTFS coverage and conditional JSON configuration |
| v0.1.1 | Linux: 24 PASS, 1 Windows-only SKIP; independent static review 1 HIGH, 4 MEDIUM, 3 LOW |
| v0.1.2 | Linux: 36 PASS, 1 Windows SKIP; prior findings closed, new 2 MEDIUM and 4 LOW |
| v0.1.3 | Windows 11 / Python 3.14.9: 40 PASS, 2 symlink SKIP, 0 FAIL; 9/9 SHA256SUMS; junction test_24 and hardlink test_13 PASS |

v0.1.2 medium findings included sequence allocation race with UUID filenames and false PASS for not_in/!= on containers without [*]. v0.1.3 review recorded all six previous findings closed, 0 HIGH, 0 MEDIUM, 2 deferred LOW (isinstance(r, dict) and README wording). This is a bounded historical review, not a guarantee of absence of defects.

Historical repository (distinct from this documentation repository): [local-llm-chaos](https://github.com/ktk-chaos/local-llm-chaos). v0.1.2 commit 44a1b172c241acc628d19a8323d5cef757ab0d4f; [PR #1](https://github.com/ktk-chaos/local-llm-chaos/pull/1) reviewed head 6e3ae1168994dd1d77e33e6c9e415f7eebe0871f, merged main 75c296b311650d535e2a571295787a60b4092305. Remote version tags were not created. References are historical; repository accessibility and original source not reverified here.

## PILOT-02 — mechanical versus project acceptance

Historical Harness 0.2.2-rc.5 with llama.cpp, chaos-oss 20B, 65536 context, maxTokens 8192, one active child and one inference slot. Team smoke: 109 events, task revision 4 completed. Runtime child limit observed.

Attempt 1: Researcher encountered sandbox DENIED; owner manually copied two files. Content preflight 12/12 did not establish agent-write provenance; R1_READY was premature.

Attempt 2: new workspace, autonomous R1, external GPT review found eight inaccurate JSONPaths; local team produced R2 following external feedback. Owner captured both snapshots. R2 YAML precheck PASS. Trusted Gate v0.1.3 run/check PASS/PASS, 12/12, two rounds, exits 0/0, receipt 000000001.receipt.json, SOFT_SINGLE_USER. report command not independently confirmed.

Historical semantic review of 284-event export confirmed sequential Researcher children, genuine writes matching R1/R2 hashes and Architect readback (claims 98 lines, research 23 lines). Gemini directly reviewed final claims.json, research.md and AGENTS.md and ZIP structure (root plus two child logs); raw JSONL inspection was attributed to GPT. Prose and claims aligned; minor formatting/constraint omissions remained.

Verdict: CONDITIONAL PROJECT ACCEPT, not autonomous end-to-end PASS. Team tasks remained pending; no negative Gate receipt on defective R1; R2 externally triggered; OS isolation absent. Do not retroactively alter receipts or snapshots.

## Targeted follow-up tests

P-01: Team Board lifecycle task revision 1→2→3 completed; wait_agent retry without duplicate spawn; probe hash matched. Source-first issue remained.
P-02: isolated negative Gate run FAIL / check UNVERIFIED. Original PILOT-02 artifacts unchanged.
P-03: separate Windows agent account and NTFS ACL experiment rolled back by owner decision. Temporary profile stopped/deleted, original ACL restored, agent account removed. Owner outputs confirmed cleanup. This removed the claim of OS protection of the Verifier from the agent.

SOFT_SINGLE_USER means non-admin owner process, workspace-write file-tool policy, shell inherits owner permissions. Not Windows ACL isolation or a sandbox. Sandboxie-Plus and Execution Layer v0.2 (verify_exec.py, pytest/Playwright, Win32 Job Object / Windows Sandbox) deferred. Do not run untrusted code or grant unrestricted automatic shell writes.

## Why the mandatory team workflow was not retained

Historical Phase 4 tested an offline HTML calculator, same 20B model, one active child, reasoning off. These are agent-team experiments, not Verifier unit tests.

| Experiment | Elapsed | Events | Observed UI checks | Verdict |
|---|---:|---:|---|---|
| A: native Team, recovery run | 38m57s | 604 | 7/11 in-memory | REWORK |
| B: preset roles | 23m17s | 483 | 11/11 inline in-memory | REWORK |

A: Team Board 5/5 despite fractional-speed, duplicated logic, unsafe integer and Lead-report issues. Direct file:// not tested.

B: dsh-agent-team-presets@0.3.3 genuinely injected persistent role prompts and delivered two Lead-to-Reviewer inbox messages. Nevertheless workspace spillover, overwritten script.js, Lead manually recreating files, Reviewer accessing old workspace and writing review.md against read-only instructions, and premature success reporting occurred. Direct file:// contract violated by ES module imports; double Enter submit and numeric edge cases remained. Inline reconstruction hid deployment failure. The later direct-code review described improved file separation and Enter handling but retained module and numeric blockers; do not conflate distinct artifacts or treat inline tests as direct browser acceptance.

Clean B2 was proposed with isolated project root, explicit file ownership, classic scripts, numeric validation and no Lead bypass, but not run. These experiments show that role injection and formal completion are insufficient; they do not prove all multi-agent systems fail.

The owner deferred the complex isolation/execution architecture in favor of exploring local model capability. The latest checkpoint explicitly says not to revive the historical five-agent Verifier workflow. Retain the deterministic component for future targeted verification, not mandatory orchestration. Single-slot hardware makes unnecessary agent passes expensive; no measured universal overhead claim is made.

## Future use and evidence limits

Use explicit contracts and independent mechanical checks when task artifacts warrant them; separate semantic review, deployment tests and owner acceptance. A failed gate must remain failed until new verified evidence; never manufacture a PASS. Revisit OS isolation before claiming a trusted adversarial boundary.

Source: internal CROSS_AUDIT_LIVE historical Verifier/PILOT-02 and Phase 4 records, latest continuation decision. This document transcribes recorded reviews and tests; original source, raw receipts, exports and historical repository were not re-inspected or rerun. No code migrated, no new test performed. Private paths omitted.

## Margin notes — 1 December 2026

The project remains deferred at the design and architectural-testing stage. The existing prototype is evidence of experimentation, not a commitment to deployment or further development.

A static review of the original source at commit `75c296b311650d535e2a571295787a60b4092305` confirmed the standard-library implementation, 42 test methods, bounded JSONPath checks, snapshot hashing and receipt sequencing. The execution layer remains a stub. The historical Hermes adapter contains fixed PILOT-01 task IDs.

| Observation | Deferred consideration |
| --- | --- |
| Receipts are not authenticated against a writer with access to the trusted root | Define and enforce the trust boundary before adversarial use |
| Best-effort file identity checks leave TOCTOU windows | Revisit filesystem isolation and atomicity |
| JSON parsing accepts duplicate keys and nonstandard numeric constants | Strict parsing and schema validation |
| Malformed receipt or round containers can raise unhandled exceptions | Controlled failure and regression tests |
| Empty wildcard selections stop traversal | Clarify negative assertion semantics |
| File sizes and snapshot storage lack overall budgets | Resource limits and retention policy |
| Output directory trust is assumed; source snapshots contain complete files | Protect trusted storage and confidential evidence |
| Round numbering can race; test_38 simulates a receipt collision rather than concurrent execution | Actual concurrency regression tests |
| Some preflight failures occur before receipt creation | Clarify attempted-run receipt guarantees |

These are static review observations and architectural risks, not dynamically reproduced exploits or a completed security certification. The same-user trust limitation was already explicitly documented. No new runtime tests, byte-for-byte checksum verification or adversarial acceptance were performed. Historical test results above remain unchanged.

No source import, new release, remediation work or mandatory integration is scheduled. If research resumes, review provenance and licensing, verify original checksums, and repeat isolated Linux and Windows tests before deciding on a release. The original source remains in the historical repository.
