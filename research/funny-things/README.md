# Funny Things

Small practical discoveries, unexpected observations and engineering lessons from running local LLM agents on consumer hardware. These notes are intentionally shorter than formal benchmarks. Observations, hypotheses and accepted results are distinguished; a promising idea is not a deployed capability.

| Note | Finding | Evidence status |
| --- | --- | --- |
| [#001 — Memory Was a Markdown File All Along](001-memory-was-a-markdown-file.md) | Durable working state outside the context window | Practical pattern; full recovery acceptance pending |
| [#002 — The Faster It Thinks, the Less It Does](002-the-faster-it-thinks.md) | High decoding throughput can conceal pathological repetition | Owner-reported session observations; open research |
| [#003 — Actually, Let Me Reconsider…](003-actually-let-me-reconsider.md) | Exact-match failures and indecision loops | Owner-reported incident; language comparison pending |
| [#004 — Apparently, LLMs Need Weekends Too](004-llms-need-weekends-too.md) | Direct agent review exposed false test passes after a difficult Kanban run | Session observations; orchestration comparison pending |

See [Task Ledger](../task-ledger/README.md), [Failure Atlas](../../docs/failure-atlas.md) and [Engine Benchmark](../../benchmarks/engines/README.md) for related engineering evidence.
