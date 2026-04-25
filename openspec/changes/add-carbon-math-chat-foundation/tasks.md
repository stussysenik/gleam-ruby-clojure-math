## 1. Spec And Design Foundation

- [x] 1.1 Add `openspec/project.md` and the active change docs for the app foundation
- [x] 1.2 Add repo-level `DESIGN.md` capturing Carbon/token expectations

## 2. Rails Host Scaffold

- [x] 2.1 Generate a Rails 8 app in-place with a JS-capable asset pipeline
- [x] 2.2 Add the root math chat route and baseline layout shell
- [x] 2.3 Add seeded transcript data and a streaming endpoint/controller path

## 3. Carbon Token Layer

- [x] 3.1 Wire Carbon styles and IBM Plex into the first slice
- [x] 3.2 Create a token stylesheet mapping Carbon semantics into app-owned CSS variables
- [x] 3.3 Build the chat workspace UI using those tokens by default
  Note: local package installation hit `ENOSPC`, so Carbon/Plex are currently delivered via CDN links in the Rails layout.

## 4. Polyglot Runtime Contracts

- [x] 4.1 Add `gleam/` workspace scaffolding with a solver contract and starter module
- [x] 4.2 Add `clojure/` workspace scaffolding with XTDB-oriented transcript/history contracts
- [x] 4.3 Document how Rails hands work off to those runtimes

## 5. Verification

- [x] 5.1 `bin/rails test`
- [x] 5.2 `bin/rails assets:precompile`
- [x] 5.3 Manually verify seeded transcript + streaming response in the browser
- [ ] 5.4 Run Gleam and Clojure smoke checks if the toolchains can be resolved locally
  Deferred: no global `gleam` or `clojure` binary is installed, and current XTDB 2.1 validation also needs JDK 21+ while the machine is on Java 11.
