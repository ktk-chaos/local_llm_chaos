# Reactive UI — native Harness extension

Research track HAR-07 | Historical snapshot: 1 December 2026 | Status reconciliation: 11 December 2026 | Partial acceptance; separate historical Harness track.

[Harness architecture](../../docs/platforms/deepseek-harness.md) · [Roadmap](../../ROADMAP.md) · [Failure Atlas](../../docs/failure-atlas.md)

**Status reconciliation:** [Issue #1](https://github.com/ktk-chaos/local_llm_chaos/issues/1) records decoration integration, long-history interaction checks and native event-binding implementation as checked items. These are reported checklist milestones, not evidence of full runtime, visual or performance acceptance. The historical design and test evidence below are retained; automatic event routing, cleanup and regression acceptance remain open. No new runtime results are asserted.

## Objective

Build a removable interface extension that reflects actual agent activity without modifying Harness core, replacing its conversation layout, or adding another inference workload. The historical implementation is a custom plugin, dsh-llm-chaos v0.1.0, for DeepSeek Harness Web 0.2.2-rc.5 / Cordis 4.1.0. It is not a Skin Lab preset.

This page deliberately documents mechanics rather than visual identity. Artwork, SVG geometry, game-inspired assets, screenshots and design references are excluded.

## Extension architecture

```mermaid
flowchart TD
 P[Removable plugin] --> T[Native theme service]
 P --> S[Settings section]
 P --> H[Conversation frame slot]
 H --> C[Unmodified native children]
 H --> D[Non-interactive decoration]
 B[Session binding] -. planned event adapter .-> R[Presentation state]
 R -. planned automatic binding .-> D
 M[Manual state controls] --> D
```

Logical architecture; dashed links are planned, not accepted runtime integrations.

The local package contains package.json, index.js, cordis.patch.yml, client.js and supporting documentation. The client uses the existing browser React module rather than bundling another React runtime. Native theme registration and activation use ctx.theme.register and ctx.theme.setTheme; a custom settings.section provides an explicit activation control because registration alone did not expose the theme in the standard selector.

Native slot injection uses ctx.slots.inject / register. The conversation.hero.frame slot wraps existing conversation content. Preserve children, flex geometry, scroll ownership and interaction targets. Scope effects to plugin lifecycle and dispose subscriptions and injected components when disabled or unmounted.

## Layout and runtime findings

The initial wrapper broke scrolling even when the theme was inactive. Disabling only the plugin restored the interface. Returning native children in the inactive case improved isolation but did not solve active-theme scrolling.

Inspection of the native PixelWhale component and its CSS identified a layout-transparent wrapper using display: contents and an absolutely positioned, non-interactive canvas. Applying the layout-transparent approach restored scrolling in owner testing. The native example's negative z-index is not assumed safe for every conversation surface.

Active-chat decoration visibility required separate inspection of live CSS Modules selectors and stacking contexts. The reported repair restored visibility; the broad active-phase selector still needs regression testing.

A subsequent sidebar.settings runtime crash was attributed to reassignment of const REACTORS during cleanup. Manual state switching passed after correction. Static JavaScript syntax checks had not detected this runtime failure.

## State model and event boundaries

| State | Intended trigger | Current acceptance |
| --- | --- | --- |
| Idle | No active agent turn | Manual switching PASS |
| Working | Active session execution | Manual switching PASS |
| Error | Confirmed session error | Manual switching PASS |
| Success (Virtue) | Successful terminal response actually delivered | Manual switching PASS |

Manual switching validates presentation controls, not automatic event routing. Success means response delivery, not verified task correctness.

SDK research identified ctx.sessions.binding(id), SessionBinding, getSnapshot()/subscribe() and snapshot fields running, lastAgentError, promptError and awaitingFirstTurn. Exported turn/start and turn/end records establish historical event evidence but do not prove the client delivery contract. Verify exact session binding and terminal event semantics before implementation.

The intended adapter must scope events to the active session, avoid duplicate terminal effects, and exclude replay, reconnect, cancellation, approval refusal and subagent completion from success transitions. Dispose subscriptions on session change and unmount. Do not infer agent state from DOM appearance or simulated timers.

## Rendering and lifecycle

Separate persistent decoration from transient state effects. The latest standalone design preview was accepted on 1 December; integration into the plugin remains pending. Planned animation uses opacity and transform where practical, with reduced-motion support and non-interactive decorative layers. No animation performance or GPU overhead claim is made.

Install through the native plugin mechanism, using a local file dependency and offline mode. Verify source and installed client hashes before assuming edits are live: file dependencies may be copied. Disable the plugin as the first rollback step; this restored native UI in earlier testing. No core UI patch is required by the intended architecture.

## Acceptance record

| Check | Result |
| --- | --- |
| Local offline package installation | PASS |
| Custom activation control and theme tokens | PASS |
| JavaScript syntax after recovery | PASS |
| Scroll repair | Owner-reported PASS |
| Ambient / decoration visibility | Owner-reported PASS |
| Manual Idle / Working / Error / Virtue switching | Owner-reported PASS |
| Latest standalone decoration design | Historical preview PASS; integration reported in issue #1, final acceptance pending |
| Automatic session-event binding | Implementation reported in issue #1; runtime acceptance pending |
| Animation, reduced motion and GPU cost | Pending |
| Full long-history, composer, session-switch and cleanup regression | Pending |

The first implementation required recovery after a fragile text patch damaged JavaScript. Subsequent agent runs encountered context compaction, tool-budget blocking and reasoning loops. These are separate execution limitations, not evidence that the plugin architecture itself is invalid. See [Context Management](../context-management/README.md) and [Model Lab](../model-lab/README.md).

## Remaining acceptance — if the Harness track resumes

1. Verify the reported integration and animation without changing native layout.
2. Validate native event routing and real terminal outcomes; verify resize, scrolling, composer interaction, popovers, cleanup and reduced motion.
3. Measure rendering cost and perform full runtime regression before further interface effects.

Source basis: internal CROSS_AUDIT_LIVE checkpoint of 29 November, current Roadmap and the 1 December Harness platform documentation. Historical owner-reported UI observations and prior SDK/source reviews are retained as such; no fresh local runtime test or plugin source inspection was performed for this publication. No visual assets or plugin source are included.
