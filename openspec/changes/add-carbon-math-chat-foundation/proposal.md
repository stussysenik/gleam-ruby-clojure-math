## Why

The repo is empty, but the target is not a generic starter. The user asked for a multi-language math product that unifies prior attempts: a streaming chat UI, Carbon by default, Figma-style tokens, and a path toward Gleam + Clojure/XTDB. Starting without an explicit contract would guarantee stack drift.

## What Changes

- Create the initial Rails host application in this repo.
- Add a Carbon-first token layer expressed as repo-owned CSS custom properties.
- Ship the first end-to-end slice: a math chat page with seeded messages and a streaming assistant response.
- Establish `gleam/` and `clojure/` workspaces with clear contracts for solver logic and XTDB-backed transcript/history work.

## Capabilities

### New Capabilities
- `math-chat-shell` — a Rails-served chat workspace with transcript, context rail, and composer.
- `streaming-response-loop` — server-driven streaming of assistant messages into the chat UI.
- `carbon-token-foundation` — repo-owned CSS variables mapped from Carbon semantics for Figma/dev parity.
- `polyglot-runtime-contracts` — explicit Rails ↔ Gleam ↔ Clojure boundaries ready for later expansion.

## Impact

- New Rails app scaffold at repo root
- New frontend token/style layer
- New `gleam/` workspace
- New `clojure/` workspace
- New baseline docs in `openspec/` and `DESIGN.md`

## Assumptions

1. `xdtb` refers to `XTDB`.
2. Rails should be the host shell rather than a thin API behind another frontend framework.
3. The first validated slice can use a local seeded math transcript and a synthetic streaming loop before a full XTDB runtime is online.
4. Carbon should shape both aesthetics and spacing/typography semantics, but repo-owned CSS variables remain the immediate API.

## Open Questions

- Should the first real solver path prioritize symbolic algebra, calculus walkthroughs, or general tutoring?
- Should XTDB be embedded locally for development, or run as an external node once the Clojure layer is wired?
- Do you want the first live backend streaming loop to stay synthetic, or should I route it to an LLM/solver service in the next slice?
