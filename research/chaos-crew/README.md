# Chaos Crew — from a permanent agent team to a single primary agent

Status: **Historical / Discontinued (original architecture)** | November 2026; follow-up 9 December 2026

> **Follow-up:** The original permanent team is not being reinstated. Hermes 1.0 now provides native agent messaging and Kanban, allowing a smaller generalist/coder experiment with sequential inference and persistent KV snapshots. Observed handoffs are more promising than the early team experiments, but neither a controlled comparison nor full autonomous task acceptance has been established. See the [PIS experiment](../../benchmarks/engines/persistent-inference-state-dec09.md).

[Architecture](../../docs/architecture.md) · [Hermes](../../docs/platforms/hermes.md) · [Verifier Core](../verifier-core/README.md)

## Original concept

Chaos Crew explored a permanent team of specialized local agents. The six-role concept recorded on 22 November included Architect, Researcher, Developer, Frontend, Reviewer and QA. The aim was to separate responsibilities, share knowledge, assign specialized Skills and introduce independent review and verification.

```mermaid
flowchart TD
 U[Operator] --> A[Architect]
 A --> R[Researcher]
 A --> D[Developer]
 A --> F[Frontend]
 A --> V[Reviewer]
 A --> Q[QA]
 A --> I[Shared local inference resources]
 R --> I
 D --> I
 F --> I
 V --> I
 Q --> I
```

This diagram represents the historical role concept, not a verified dispatch topology or a currently deployed team. Earlier experiments used different team configurations. Shared Dream Memory and Team Skills changes were reported by the owner and Architect; Context7 use by Researcher was recorded in a session export. Full six-agent integration and acceptance were not established.

## The resource and coordination problem

The project runs on consumer hardware: Ryzen 5 2600X, RTX 3070 with 8 GB VRAM and approximately 32 GB RAM. The local inference configuration provides one active inference slot.

Six logical agents do not provide six independent inference resources. Sequential role execution can introduce additional context preparation, task handoffs, repeated reading and coordination. Switching between models can add weight-loading and memory pressure. Specialization alone does not establish better output quality.

These are engineering constraints and reasons for the architecture decision, not individually quantified overhead measurements. Historical team experiments and their verification limitations are documented separately in Verifier Core.

## Return to a single primary agent

On 23 November the project direction changed to Hermes Solo: establish reliable basic tools, workspace operations, browser access, memory and Skills before adding specialists. A permanent six-agent team and additional custom orchestration were no longer the immediate goal.

| Historical direction | Selected direction |
| --- | --- |
| Permanent specialized roles | One primary agent |
| Team coordination | Direct execution by default |
| Separate role contexts | Primary task context |
| Team review | Targeted delegation when useful |
| Role-specific Skills | On-demand Skill selection |

The later project direction retains same-model delegation for selected tasks, including isolated research and independent review attempts. This is not a return to a permanent team or proof of parallel inference. Separate CPU scout experiments were also discontinued; they are distinct from the original Chaos Crew concept.

## Engineering conclusion

Multi-agent orchestration should justify its resource and coordination costs through measurable improvements in verified task outcomes. Agent count is not a measure of system effectiveness.

The permanent Chaos Crew direction was discontinued for this project's hardware and workload constraints. Useful principles remain: separation of responsibilities, independent verification and context isolation when delegation is warranted. Future specialist workflows should be introduced only when practical evidence supports their value.

No controlled comparison establishes that a single agent is universally superior to a multi-agent system. The decision is specific to this project, not a general claim about multi-agent architectures.

Source basis: historical CROSS_AUDIT_LIVE checkpoints of 22–23 November and subsequent single-slot operating decisions. This is a retrospective, not a new experiment. No historical agent configuration, private session export or source code is included.
