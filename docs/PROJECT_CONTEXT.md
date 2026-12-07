# Project context — game-paper-dolls-mobile

Veste & Cria, Godot 4.7.2 Android paper doll studio, 78 Free and 160 PRO PNGs, original art and single app.

Read the README, project.godot, existing tests, workflows and applicable architecture/licensing documents for current contracts. Preserve mechanics and localization. Canonical [individual roadmap](https://github.com/pitinga/pitinga-development/blob/main/docs/MOBILE-GAMES-ROADMAP.md); follow the corresponding MGS task without exposing private plans or declaring completion without evidence.

Keep PRO sales disabled until approved, preserve collection boundaries, asset licenses, storage migration, visual/export tests and existing asset-generation workflows. Capture PRO preview only in isolated test state.

Visual evidence: docs/screenshots/ with real captures and source SHA. AI Project Review manually dispatches the private review in game-mobile-builds, using PRIVATE_REVIEW_DISPATCH_TOKEN or starting the private workflow directly. Physical device QA and publication are separate gates.

## Handoff — first Copilot review (2026-12-07 UTC)

First static and visual review completed; [private report](https://github.com/pitinga/game-mobile-builds/blob/main/docs/ai-reviews/game-paper-dolls-mobile/latest.md). Findings are candidates for validation, not runtime reproduction or release approval. Keep detailed security findings and reports private. P0 remains the latest stable Godot baseline (currently 4.7.2), including engine, export templates and CI.

- P0: validate commercial entitlement integrity and Android gallery/share interoperability before any sales activation; keep sales disabled and review sensitive implementation findings only in the private report.
- P1: test Billing callback state machine with mocks, accessibility and dependency integrity; reconcile stale catalog documentation with canonical stable IDs and counts.
- P2: refine locked PRO guidance and long item labels.

Before implementation: map the work to the existing private MGS backlog, reproduce findings, preserve product contracts, add regression evidence and refresh affected screenshots. Do not activate monetization or publish builds. Follow-up review only after tested changes; physical Android QA remains a separate gate. No issue acceptance is implied.
