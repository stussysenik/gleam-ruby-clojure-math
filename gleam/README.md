# Gleam Workspace

This workspace is the deterministic math kernel for the Rails host.

## Current Scope
- Normalize prompts before they hit a solver
- Return stable step plans for well-known math categories
- Stay pure and side-effect free so the Rails shell can trust the output

## Notes
- The local machine did not have `gleam` installed at task start, so this workspace is contract-first in the current slice.
- The intended validation command is:

```bash
nix shell nixpkgs#gleam -c gleam check
```
