# business-logic-tracker

> Stack-aware audit of business-logic consistency across the repo. Read-only report.

## What it does

Detects the project stack (.NET, PHP, Python, Node/TS) and loads the appropriate adapter from `adapters/`. Runs six checks against BLC, specs, API contracts, and schema:

1. Orphaned rules (defined in BLC, never referenced)
2. Stale rules (Change Log entries older than 90 days)
3. Cross-spec contradictions
4. Implementation drift (rules vs schema/API)
5. Coverage holes (entities with no documented rule)
6. Change Log integrity

Outputs one consolidated report with `path:line` citations. Never auto-fixes.

## When to invoke

- "audit business logic"
- "deep audit"
- "find orphaned rules"
- "find logic drift"
- "check business logic consistency across the repo"

Does not auto-trigger on file save.

## Install

```bash
cp -r tomes-and-trails/skills/business-logic-tracker ~/.kiro/skills/
```

The `adapters/` directory ships alongside the skill. Adapters are loaded on demand by the skill at audit time.

## Pairings

- **Companion steering:** none
- **Recommended cross-skill steering:** `blc-conventions` (expands scan to include `docs/blc/**` branched detail files)
- **Related skills:** `adr-recorder` (findings may motivate an ADR), `post-mortem` (drift may correlate with past incidents), `spec-preflight` (preflight reads the same BLC sources)

## Origin

Original work.

## Modifications

n/a — authored for this collection.

## License

MIT. See [LICENSE](../../LICENSE).
