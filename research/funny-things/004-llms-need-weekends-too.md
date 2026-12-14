# Funny Thing #004 — Apparently, LLMs Need Weekends Too

*Sunday: autonomous chaos. Monday: a working engineering team.*

Recorded 14 December 2026.

On Sunday, 13 December, local agents struggled with an avatar state-machine task in the Kanban workflow: repeated reasoning, unsuccessful implementation attempts and misleading test passes.

On Monday, the owner asked Iris to send Coder a message to check whether agent-to-agent communication worked. A simple hello would have been enough.

Instead, Iris commissioned a technical review.

Coder (Qwen4 35B-A3B) located the bundled Node.js executable, distinguished the original project from the patched working copy, and reported that:

- Four passing Python tests exercised a mock, not the actual JavaScript state machine.
- Both real JavaScript durability tests failed.
- The patched state machine broke an existing contract test.
- Browser-test coverage remained blocked by a missing Playwright dependency.

Iris accepted the findings and sent a follow-up repair assignment. The communication check had become an unplanned engineering sprint.

The owner's working theory, in translation:

> If they work better today than yesterday, I'll start thinking LLMs want weekends off too.

## Engineering takeaway

A narrow, evidence-driven review by a second agent can expose defects that the implementing agent missed. A successful handoff does not imply that the repair itself has been completed. Proactive delegation also needs to respect the user's intended scope.

## Additional hypothesis — Bot Chat vs. Kanban

Direct native agent messaging may be a better fit for short engineering consultations and review/feedback loops than a durable Kanban assignment. The conversational handoff provides a specific question, an accountable recipient and a natural stopping point. Kanban remains useful for durable implementation tasks and tracked acceptance criteria.

This is a hypothesis about the orchestration mode, not a finding that Kanban is inherently inferior. The tasks differed in scope and purpose, and the inference runtime and iteration-budget configuration also changed between the two days.

A useful follow-up would compare the same bounded task in Bot Chat and Kanban with the same model, runtime, initial workspace, tool permissions and iteration budget. Measure verified outcomes, unnecessary tool calls, repeated strategies, context growth and time to completion.

Evidence boundary: owner-reported Sunday incident and Monday agent-session exports containing the review and subsequent handoff. No controlled comparison or completed repair is claimed. Private session logs and local machine paths are not published.

---

*P.S. — The next feature request is a five-day working week for neural networks.*
