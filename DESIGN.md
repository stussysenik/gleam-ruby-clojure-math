# Design Contract

## Direction
Use Carbon as the base system, but present the product like a computational notebook rather than a generic enterprise dashboard. The UI should be quiet, dense, and deliberate.

## Tokens
- Carbon tokens are the source palette.
- Repo-level CSS variables are the app contract.
- Variables should stay Figma-friendly: `--math-color-*`, `--math-space-*`, `--math-radius-*`, `--math-type-*`.

## Surfaces
- Shell background: layered neutral surfaces, not a flat white canvas.
- Chat transcript: alternating but subtle message containers with strong typography contrast.
- Composer: persistent bottom rail with clear send/streaming states.
- Side rail: reserved for problem structure, steps, and future XTDB-backed history.

## Typography
- IBM Plex Sans for interface text.
- IBM Plex Mono for code, formulas, and transcript metadata.
- Tight heading scale; avoid oversized hero marketing treatments.

## Motion
- Prefer short opacity/translate reveals and streaming cursor pulses.
- No decorative motion loops.

## Accessibility
- Maintain semantic headings, visible focus states, and strong contrast.
- Do not encode mathematical meaning by color alone.
