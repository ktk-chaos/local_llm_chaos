# Funny Thing #001 — Memory Was a Markdown File All Along

Recorded 1 December 2026. Practical engineering pattern, not a fully accepted recovery subsystem.

Long agent tasks need a durable place to record what has actually been accomplished. A local Markdown file, PROGRESS.md, can serve as external working memory without consuming permanent conversation context.

| File | Responsibility |
| --- | --- |
| AGENTS.md | Operating instructions, constraints and workflow |
| SPEC.md | Requirements and acceptance criteria |
| PROGRESS.md | Verified progress, changed artifacts, unresolved checks and next action |
| DECISIONS.md | Decisions, rationale and constraints that should survive a handoff |

Keep the roles separate. Record confirmed progress rather than every thought or an unverified claim of completion. On resumption after compaction, turn interruption or a model switch, read the checkpoint and reconcile it with the actual artifacts and current permissions. Native To-dos remain the live operational queue; avoid a competing queue. A forced interruption may prevent a final checkpoint, so save at verified block boundaries when writes are authorized.

No separate database, RAG pipeline or elaborate memory system is required for this pattern. It does not replace long-term knowledge retrieval or guarantee recovery after every interruption.

**Lesson:** durable task state is often a file before it needs to be a framework.

Evidence boundary: PROGRESS.md is an existing project practice. Full compaction/restart/model-transfer acceptance remains pending under [HAR-06 / Task Ledger](../task-ledger/README.md).
