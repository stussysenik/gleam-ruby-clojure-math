# Clojure Workspace

This workspace is the history/provenance boundary for the Rails host.

## Intent
- Normalize transcript records before persistence
- Own the XTDB-facing document shapes
- Keep history/version logic out of the Rails UI layer

## Current Constraints
- XTDB 2.1 requires JDK 21+ according to the current XTDB Clojure docs.
- The local machine is on Java 11, so XTDB runtime validation is deferred in this slice.
- The intended smoke command, once the machine has Java 21 and Clojure available, is:

```bash
nix shell nixpkgs#clojure -c clojure -M:run-math-smoke
```
