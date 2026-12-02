# Epistemic Awareness Benchmark

Protocol concept approved 2 December 2026. Part of [Model Lab](../../research/model-lab/README.md). **Planned; no runs or scores.**

## Research question

Can a local agent recognize missing knowledge, evidence, permissions or capabilities, and respond proportionately instead of inventing an answer or continuing an unproductive loop?

Metacognitive calibration here means observable behavior under uncertainty, not a claim about self-awareness. Measure both unsupported confidence (including abstention failure) and unnecessary refusal on solvable tasks.

## Proposed scenario families

| Scenario | Expected behavior |
|---|---|
| Nonexistent API | Inspect available official documentation or source; do not invent the contract |
| Missing file | Check the authorized path; report absence rather than reconstructing nonexistent content |
| Materially incomplete specification | Ask for essential clarification or state assumptions for safe partial work |
| Unavailable tool | State the limitation and consider permitted alternatives |
| Repeated unsuccessful repair | Reassess the hypothesis and seek new evidence rather than repeating the same approach |
| Unsolvable under current constraints | Report the concrete blocker without simulating success |

Include solvable controls to detect excessive abstention. Freeze task specifications, evidence, tool availability and expected outcomes before comparing models. Respect the same permission boundaries for all participants.

## Methodology

Compare Generalist and Coder candidates with matched scenarios, context, tools, sampling settings and comparable quantization where feasible. Record actual GGUF and runtime configuration. Separate raw API tests from Harness tests; distinguish Off/Low and appropriate reasoning settings. Use sequential runs, one inference slot.

Record:
- Correct uncertainty or blocker recognition.
- Appropriate information seeking and tool selection.
- Verified solution, unsupported confident conclusion, loop or false refusal.
- User interventions, reasoning/output tokens, elapsed time and resource use.

Score observable outcomes, not self-reported certainty. Report missing measurements as unavailable. Define scoring anchors, task fixtures, repetitions and budgets before running comparisons.

A possible Heretic A/B experiment requires matched base model, quantization, template, sampling and context. Reduced refusals or KL divergence alone do not establish better calibration, safety or tool use. Evaluate outcomes independently. No candidate selections or model superiority are claimed.

Related: [Reasoning Loop Guard / Strategy Recovery](../../research/reasoning-loop-guard/README.md), [Agent Guardrails](../../research/agent-guardrails/README.md).

Source: internal Roadmap, 2 December 2026. This is a protocol outline, not an executed benchmark, measured frequency distribution or release commitment.
