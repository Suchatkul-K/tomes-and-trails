# grill-me

> Interview the user relentlessly about a plan or design until reaching shared understanding, walking down each branch of the decision tree.

## What it does

Asks one question at a time, provides a recommended answer for each, walks the user through the design tree resolving dependencies between decisions. If a question can be answered by exploring the codebase, explores it instead of asking.

## When to invoke

- "grill me"
- "stress-test this plan"
- "interview me on this design"
- "walk me through the decisions"

## Install

```bash
cp -r tomes-and-trails/skills/grill-me ~/.kiro/skills/
```

## Pairings

- **Companion steering:** none
- **Recommended cross-skill steering:** `skill-orchestration` (suggests `adr-recorder` after the grill session reaches a clear decision)
- **Related skills:** `adr-recorder` (records the decisions reached), `spec-preflight` (preflight produces the brief that grill-me can stress-test), `scrutinize` (different angle — interviews user vs reviews the artifact)

## Origin

Verbatim from [mattpocock/skills@694fa30](https://github.com/mattpocock/skills/tree/694fa30311e02c2639942308513555e61ee84a6f/skills/productivity/grill-me). License: MIT.

Last synced: 2026-06-15.

## Modifications

n/a — verbatim from upstream.

## License

MIT. Skill content under upstream MIT license. See [LICENSE](../../LICENSE) and [ATTRIBUTION.md](../../ATTRIBUTION.md).
