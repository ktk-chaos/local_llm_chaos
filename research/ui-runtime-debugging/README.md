# ui-runtime-debugging

Planned engineering Skill · Recorded 1 December 2026. Not implemented or installed.

## Motivation

Review of the installed UI/UX Pro Max Skill found recommendations about z-index and stacking contexts, but not a complete runtime debugging protocol. This proposed Skill complements design guidance with direct evidence from a running web interface.

**Observe → Hypothesize → Experiment → Patch → Verify**

Observe the live DOM and computed styles before changing code. Form a specific hypothesis, test a reversible change in DevTools, apply a targeted source patch only when supported, then verify the actual installed UI. A syntax check alone cannot establish visual acceptance.

## First practical case — invisible Ambient and Stress in DeepSeek Harness

- Source CSS used .root, but CSS Modules transformed the live class to wSkVaW_root.
- A syntactically valid fix did not match the actual DOM.
- DevTools inspection confirmed a stacking-context problem.
- Temporarily applying isolation: isolate restored visibility.
- After correcting the selector, the owner confirmed that Ambient and Stress were visible.

This is an owner-reported practical observation and a targeted visibility fix, not acceptance of the entire Reactive UI plugin, its scrolling behavior or all reactive states.

## Second practical case — syntax PASS, runtime FAIL

The manual reactive state store declared REACTORS as const, but its cleanup reassigned it using filter(). The JavaScript passed node --check; enabling the theme caused the settings button to disappear. The owner's DevTools screenshot showed TypeError: Assignment to constant variable at client.js:45 and a crash in sidebar.settings. Tiel changed const to let and reported syntax PASS; the owner subsequently demonstrated all four manual states. Verify mount/unmount and theme toggling in the real UI, not just syntax. The large reported diff for a one-line change may reflect line-ending normalization; not established without a file comparison. Full regression remains pending.

## Planned read-only inspection tool

inspect-element.js is proposed as a reusable diagnostic script for the live DOM, selectors, computed styles, element dimensions, overflow and stacking contexts. The script is not implemented. Read-only inspection is distinct from a temporary DevTools experiment that changes styles; permanent edits require appropriate authorization.

Reference: [UI/UX Pro Max](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill), Next Level Builder and contributors (see [provenance](../../THIRD_PARTY_NOTICES.md)). This is complementary independent work, not a claim of authorship of the upstream Skill.

Evidence boundary: the case and installed-Skill review were supplied by the owner; original DOM snapshots, source diffs and installed Skill revision were not re-inspected for this entry. See [Failure Atlas](../../docs/failure-atlas.md) and [HAR-07](../../ROADMAP.md).
