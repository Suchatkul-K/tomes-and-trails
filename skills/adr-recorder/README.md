# adr-recorder

> Lightweight Architecture Decision Record helper. Captures *why* a decision was made.

## What it does

Walks the user through five required fields (Title, Context, Decision, Alternatives, Consequences), writes the ADR to `docs/adr/NNNN-kebab-title.md`, updates the index. Append-only history with explicit supersession rules.

## When to invoke

- "record a decision"
- "log an ADR"
- "make an ADR for [topic]"
- "ADR: [topic]"
- "document this decision"

Does not auto-trigger.

## Install

```bash
cp -r tomes-and-trails/skills/adr-recorder ~/.kiro/skills/
```

## Pairings

- **Companion steering:** none
- **Recommended cross-skill steering:** `skill-orchestration` (suggests ADR after grill-me decisions land), `blc-conventions` (template extends to cite branched BLC files)
- **Related skills:** `grill-me` (often precedes ADR creation), `post-mortem` (may trigger an ADR when architectural cause is identified)

## Origin

Original work.

## Modifications

n/a — authored for this collection.

## License

MIT. See [LICENSE](../../LICENSE).
