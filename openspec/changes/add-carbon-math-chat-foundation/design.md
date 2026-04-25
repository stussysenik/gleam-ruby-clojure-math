## Context

This foundation change has to reconcile three concerns:

1. **Host reliability** — Rails is the only stack already installed and ready for immediate app delivery.
2. **Polyglot intent** — the user explicitly wants Gleam plus Clojure/XTDB, so those cannot be hand-waved away as future work.
3. **Design quality** — Carbon and design tokens must be first-class, not layered on as cosmetic cleanup.

## Goals / Non-Goals

**Goals**
- Deliver a real web app, not just scaffolding and docs.
- Keep the first slice server-rendered and streaming-capable.
- Make Carbon semantics visible in the token layer and layout.
- Define clear contracts for the Gleam and Clojure runtimes.

**Non-Goals**
- Full XTDB persistence in this first slice if the runtime cannot be validated locally yet.
- Full symbolic math coverage.
- A client-side SPA rewrite.

## Decisions

### D1 — Rails is the host shell

Rails 8 is already present locally and can deliver HTML, streaming, tests, and asset serving quickly. That gives the repo a working product surface immediately.

### D2 — Carbon drives semantics, repo tokens drive implementation

Import Carbon styles/fonts, but expose app-facing CSS variables like `--math-color-surface-page` and `--math-space-panel`. This keeps design/dev parity strong and avoids leaking raw Carbon token names through every custom selector.

### D3 — The first chat stream is synthetic but realistic

The first validated stream should prove transcript rendering, pending-state handling, and incremental message reveal. The content can be a deterministic math walkthrough so the UX is real even before external model/runtime wiring exists.

### D4 — Polyglot contracts land now even if full runtimes lag

`gleam/` gets the math-solver contract and a starter module. `clojure/` gets the transcript/history contract and XTDB notes. The Rails app talks to stable boundary files/commands rather than assuming shared process memory.

## Risks

- Missing local `gleam`/`clojure` toolchains may limit direct validation.
- Carbon package churn could affect imports; versions used during implementation must be recorded.
- Streaming in pure Rails needs to remain simple enough for tests to cover.

## Verification Plan

- Rails scaffold boots and tests pass.
- Frontend asset build passes.
- Chat page renders seeded transcript and streams a response incrementally.
- `openspec/tasks.md` records which Gleam/Clojure checks were actually run versus deferred.
