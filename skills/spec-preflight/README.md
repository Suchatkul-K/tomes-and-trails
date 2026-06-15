# spec-preflight

> Pre-spec impact brief that scans existing docs, schema, and specs before creating a new feature spec.

## What it does

Reads BLC, data models, API contracts, and open specs to produce a copy-paste-ready brief listing affected entities, endpoints, related rules, cross-spec activity, and suggested open questions. Read-only — never writes spec files. Pasted into the spec-creation prompt as context.

## When to invoke

- "preflight: [feature]"
- "spec preflight: [feature]"
- "impact brief for [feature]"
- "what does [feature] touch?"
- "scan before spec: [feature]"

Does not auto-trigger.

## Install

```bash
cp -r tomes-and-trails/skills/spec-preflight ~/.kiro/skills/
```

## Pairings

- **Companion steering:** none
- **Recommended cross-skill steering:** `blc-conventions` (expands the BLC scan to include `docs/blc/**` branched detail files when present), `skill-orchestration`
- **Related skills:** `business-logic-tracker` (deeper audit of the same sources), `grill-me` (silent hand-off — preflight is exploratory, grilling is committal; user decides), `adr-recorder` (records decisions made during spec creation)

## Origin

Original work.

## Modifications

n/a — authored for this collection.

## License

MIT. See [LICENSE](../../LICENSE).
