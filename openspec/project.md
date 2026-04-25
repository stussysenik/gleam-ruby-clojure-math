# Project Context

## Purpose
Build a Carbon-first math application with a streaming chat UI. The Rails app is the host shell, the Gleam workspace owns deterministic math-solving primitives, and the Clojure workspace owns the XTDB-facing knowledge/history layer.

## Tech Stack
- Ruby 4 / Rails 8 for the web host, routing, HTML rendering, and streaming endpoints
- Carbon Design System tokens/components/styles for the default visual system
- Gleam for pure math domain logic compiled as a separate workspace
- Clojure for the XTDB-facing domain and ingest/query services

## Commands
- Setup: `bin/setup`
- Dev server: `bin/dev`
- Test: `bin/rails test`
- Asset compile check: `bin/rails assets:precompile`
- Gleam check: `nix shell nixpkgs#gleam -c gleam check`
- Clojure smoke test: `nix shell nixpkgs#clojure -c clojure -M:run-math-smoke`

## Project Conventions

### Code Style
- Keep the Rails layer thin and server-rendered by default.
- Use Carbon tokens through CSS custom properties instead of hard-coded hex values.
- Keep math-domain code pure and explicit; no hidden global state in Gleam or Clojure layers.
- Prefer additive, vertical slices over broad framework refactors.

### Architecture Patterns
- `app/` owns UI, routing, and streaming transport.
- `app/assets/` owns the current token layer and plain JavaScript enhancements.
- `gleam/` owns solver contracts and deterministic transforms.
- `clojure/` owns transcript/history persistence contracts and XTDB integration.

### Testing Strategy
- Rails controller/system tests for HTTP and streaming behaviour.
- Rails asset compilation verification for the token layer.
- Workspace-level smoke checks for Gleam and Clojure through Nix shells.

### Boundaries
- Always: keep the app buildable, keep design tokens semantic, document deferred runtime gaps in `openspec`.
- Ask first: replacing Rails as the host shell, introducing a frontend SPA framework, or changing the XTDB role.
- Never: silently drop Carbon semantics, hard-code presentational colors across the app, or fake verification results.

## Domain Context
- The UI should feel like a math notebook crossed with a chat console.
- Streaming responses matter more than multi-model orchestration in the first slice.
- Prior public repo signals to reuse: `differential-equations-from-zero`, `bitchat`, `carbon-components-svelte`, `ClojureDart`.

## Important Constraints
- This repo started empty.
- Native `gleam` and `clojure` binaries are not installed globally on this machine at task start.
- Local disk space is extremely tight, so the first slice delivers Carbon/Plex via CDN instead of vendored frontend packages.
- Local Java is 11, while current XTDB 2.1 docs require JDK 21+ for in-process Clojure validation.
- Carbon must be the default design language, with Figma-friendly CSS variable naming.
