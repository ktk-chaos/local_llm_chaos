# Engineering Router — pre-inference skill routing

Research tracks EVO-10 / EVO-11 / EVO-13 | Hermes | Snapshot: 1 December 2026 | Status: PARTIAL PASS.

[Hermes architecture](../../docs/platforms/hermes.md) · [Failure Atlas](../../docs/failure-atlas.md) · [Roadmap](../../ROADMAP.md)

## Why it exists

A library of engineering Skills is useful only when the agent selects the relevant instructions at the right time. In early Hermes experiments, prompt-based routing of high-risk work to Elephant-Goldfish review was unreliable. Merely instructing the model to select a Skill did not establish that it would do so before acting.

The project needed a lightweight mechanism to select relevant engineering guidance before inference, without relying entirely on the model's own selection or loading every Skill into every request. On a consumer machine with a single local inference slot, unnecessary context and additional model passes are undesirable. Reduced context overhead is a design motivation, not a measured Router performance gain.

The Engineering Router evolved from a targeted EGM risk router into a shared pre-LLM routing mechanism for multiple engineering Skills. It uses an existing Hermes extension hook rather than replacing the native agent loop or introducing another model.

## Architecture

```mermaid
flowchart TD
 U[User request and session context] --> H[Native pre_llm_call hook]
 H --> R[Engineering Router: lexical rules]
 R -->|Relevant match| D[Skill selection and deduplication]
 R -->|No match| N[Normal agent context]
 M[Native manual Skill activation] --> D
 D --> C[Selected engineering instructions]
 D --> P[PL indicator]
 C --> I[Existing local model]
 N --> I
 I --> T[Native tools and permission controls]
```

Logical architecture, not a verified call-order trace. The Router prepares context; it does not grant tool permissions or enforce filesystem isolation.

The local extension was historically implemented in the egm-risk-router plugin using the native pre_llm_call hook. Version 0.8 extended the original risk-routing mechanism; version 0.10 is the latest recorded checkpoint. Matching is lexical/heuristic, not demonstrated semantic classification. No separate inference model is required by the recorded routing mechanism.

## Routed engineering guidance

| Skill or methodology | Intended use | Boundary |
| --- | --- | --- |
| Elephant-Goldfish Model (EGM) | High-risk changes requiring fresh-context review | Review must actually delegate to Goldfish; loading instructions is insufficient |
| Ponytail | Inspect existing implementation, reuse native mechanisms, avoid unnecessary complexity | Does not authorize edits or execution |
| Grill for Unknowns | Resolve material ambiguity before implementation | Ask focused questions; do not expand task scope |

EGM is an external methodology adapted locally; eight upstream Skills were preserved and a local egm-risk-review route was added. Review uses the same model sequentially through delegate_task, not a separate independent model or parallel inference slot. Ponytail is a third-party Skill (upstream 5.3.3, ebd8654c; local adapter v1.1); the standalone Skill was selected rather than the global plugin. [Grill for Unknowns](https://github.com/nicobailon/grill-for-unknowns) is a third-party Skill (upstream v0.1.3, d8d5f4b4; local v0.1.4); Brainstorming was not installed. These Skills and methodologies are not claimed as original project inventions. The shared routing integration and local adaptations are project work.

## Automatic and manual activation

The PL (Pre-LLM) indicator distinguishes automatically injected guidance from native manual Skill activation. Observed behavior in v0.10:

- Automatically selected Skills appear with a PL indication.
- Subsequent turns avoid redundant full reinjection.
- Manual activation replaces the corresponding PL entry without duplicate Skill entries.

These observations establish selected routing and deduplication behavior, not exhaustive lifecycle coverage. The exact source implementation and all session-transition paths have not been re-inspected for this publication.

## Alternatives evaluated

A separate Hermes Skill Router was installed and later disabled. Cyrillic handling was corrected, but Russian negation still produced incorrect routing. Capability Router v0.1.6 was rejected because its OCR/image-oriented capability routing did not match the engineering Skill-selection problem. Running competing routers without demonstrated benefit was explicitly rejected.

## Acceptance and negative results

| Test | Recorded outcome |
| --- | --- |
| v0.8 static routing fixtures | 14/14 PASS |
| Grill + Ponytail injection into runtime API context | Observed |
| v0.10 automatic/manual deduplication and PL indicator | PASS in selected cases |
| Ponytail basic case | 27.7 s, zero tool calls, no writes |
| Combined Grill/Ponytail case | Useful questions and minimal plan; two tool calls despite no-tools instruction |
| High-risk Archify review | Skill loaded; mandatory Goldfish delegation omitted; incorrect findings |
| Simple CSS margin/padding negative control | 38.62 s, zero tools, correct answer, no visible routing injection |

The negative control establishes observed behavior only, not the absence of all internal routing. A previous Ponytail follow-up caused unauthorized writes despite existing restrictions; adapter v1.1 clarified that Skill activation cannot grant permissions. Broader follow-up enforcement remains unverified.

## What the Router does not solve

Successful injection is not successful reasoning, correct intent understanding, or reliable instruction adherence. Lexical matching can mishandle negation and context. A fresh-context reviewer using the same model may reproduce its errors. Read-only instructions are not an OS sandbox. The Router is not a security boundary, a tool-budget controller, a reasoning-loop guard, or an automatic Skill optimizer.

The practical goal is timely, selective guidance with observable activation and minimal interference with ordinary tasks. Do not expand prompts or add competing routing infrastructure without evidence of a real benefit.

## Current decision and future acceptance

Retain Engineering Router v0.10 and PL Indicator in Hermes. Keep the alternative Skill Router disabled and Capability Router rejected. Require actual Goldfish delegation only within agreed high-risk scope. Future regression should cover Russian negation, irrelevant requests, combined Skills, manual activation, follow-up permissions and actual review execution. Evaluate on real work rather than rerunning synthetic tests solely to obtain PASS.

The Hermes Router has not been accepted as a Harness migration. Harness shared Skill discovery is a separate capability.

Source basis: internal CROSS_AUDIT_LIVE EVO-10/11/13 records and Hermes platform documentation. Historical tests and owner/chat-reported observations are retained with their limitations. No fresh local runtime test or source-code inspection was performed for this publication. No original plugin or third-party Skill source is redistributed here.
