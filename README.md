# Gleam Ruby Clojure Math

Carbon-first streaming math notebook built on Rails 8, with a staged Gleam solver workspace and a Clojure/XTDB history boundary.

## What ships in this slice
- Rails host app with a streaming chat-style math workspace
- Seeded transcript inspired by prior public math/chat attempts
- Carbon-flavored token layer expressed as repo-owned CSS variables
- Gleam workspace for deterministic solver contracts
- Clojure workspace for XTDB-oriented transcript contracts

## Commands
- `bin/setup`
- `bin/dev`
- `bin/rails test`
- `bin/rails assets:precompile`

## Current constraints
- Carbon and IBM Plex are delivered via CDN links in the layout because the local machine ran out of disk during package installation.
- `gleam` and `clojure` are not installed globally on this machine.
- Current XTDB 2.1 Clojure validation requires JDK 21+, while the local machine is on Java 11.

## Workspace map
- `app/`: Rails UI, routes, transcript seed data, and streaming endpoint
- `gleam/`: deterministic math kernel contract
- `clojure/`: XTDB-facing history/provenance contract
- `openspec/`: active project contract and implementation record
