# Skills catalog

Snapshot: 1 December 2026. Recorded local inventory, not a live filesystem scan.

[Hermes](platforms/hermes.md) · [Harness](platforms/deepseek-harness.md) · [Third-party notices](../THIRD_PARTY_NOTICES.md)

## Shared engineering Skills

Harness discovered all eight entries below through the shared Skills root, in addition to six built-in Skills. Discovery does not imply successful execution. Hermes installation or integration is recorded separately.

| Skill | Purpose | Hermes | Harness | Source / local changes |
| --- | --- | --- | --- | --- |
| dependency-doctor | Dependency inspection | Installed | Discovered | [awesome-llm-apps](https://github.com/Shubhamsaboo/awesome-llm-apps); original copied Skill |
| scope-creep-detector | Detect unnecessary scope expansion | Installed | Discovered | [awesome-llm-apps](https://github.com/Shubhamsaboo/awesome-llm-apps); original copied Skill |
| caveman | Concise communication | Installed | Discovered | [Caveman](https://github.com/JuliusBrussee/caveman); original copied Skill |
| ui-ux-pro-max | UI/UX guidance | Installed | Discovered | [UI/UX Pro Max](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill); original copied Skill |
| ponytail | Minimal changes and reuse | Selected tests partial | Discovered | [Ponytail](https://github.com/DietrichGebert/ponytail); local adapter v1.1 |
| grill-for-unknowns | Clarify material ambiguity | Selected tests partial | Discovered | [Grill for Unknowns](https://github.com/nicobailon/grill-for-unknowns); Nico Bailon / Matt Pocock; local v0.1.4 |
| graphify | Code graph and navigation | Partial | Discovered; selected integration checks | [Graphify](https://github.com/Graphify-Labs/graphify); local model-binding wrapper |
| archify | Architecture visualization | Partial | Discovered; local runtime dependencies | [Original lineage](https://github.com/Cocoon-AI/architecture-diagram-generator); [Archify](https://github.com/tt-a1i/archify); local integration |

Graphify and Archify are external tools exposed through Skills and local adapters. Graphify has a fixed local model binding. Archify depends on existing local Hermes installation files, but does not require Hermes to be running. Archify HTML and repair acceptance remain incomplete.

## Additional Hermes Skills

Historical installation records include the following. Current activation and practical acceptance are not established for every entry.

| Skill | Purpose | Source |
| --- | --- | --- |
| unslop | Writing cleanup | [Unslop](https://github.com/heydamir/unslop) |
| caveman-commit | Concise commit messages | [Upstream reference](https://github.com/JuliusBrussee/caveman/tree/main/skills/caveman-commit); exact local origin/revision unverified |
| commit-archaeologist | Git history analysis | [Upstream reference](https://github.com/Shubhamsaboo/awesome-llm-apps/tree/main/agent_skills/commit-archaeologist); exact local origin/revision unverified |
| project-graveyard | Project history / abandoned work analysis | [Upstream reference](https://github.com/Shubhamsaboo/awesome-llm-apps/tree/main/agent_skills/project-graveyard); exact local origin/revision unverified |
| thinking-out-loud | Reasoning communication guidance | [Upstream reference](https://github.com/Shubhamsaboo/awesome-llm-apps/tree/main/agent_skills/thinking-out-loud); exact local origin/revision unverified |
| Elephant-Goldfish Skills | Fresh-context engineering review | [EGM](https://github.com/google/elephant-goldfish-model); eight upstream Skills plus local risk-review route |

EGM remains Hermes-specific in the recorded configuration; no accepted Harness migration.

## Project-developed components

| Component | Purpose | Status |
| --- | --- | --- |
| [SELF-AUDIT](../research/self-audit/README.md) | Diagnose completed agent sessions using recorded evidence | Hermes v0.1.1, partial acceptance |
| [Engineering Router](../research/engineering-router/README.md) | Select and deduplicate engineering Skills before inference | Hermes plugin v0.10, partial acceptance; not itself a Skill |
| Graphify / Archify adapters | Connect external tools to local workflows | Local adaptations, partial acceptance |

Planned Skills such as [ui-runtime-debugging](../research/ui-runtime-debugging/README.md) and [Task Ledger](../research/task-ledger/README.md) are not listed as installed.

This catalog links to recorded upstream sources rather than redistributing their contents. Exact copied revisions, missing source URLs and applicable license notices must be resolved before source redistribution. See [Third-party notices](../THIRD_PARTY_NOTICES.md). Built-in platform Skills are not enumerated because the current records do not establish their complete names and versions.
