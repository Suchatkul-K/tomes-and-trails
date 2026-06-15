# BLC Conventions — Branched Business Logic Layout

Cross-skill steering for projects with a **Business Logic Current** (BLC) document that wants to branch large sections into detail files. Pairs with `business-logic-tracker`, `adr-recorder`, `spec-preflight`. Gracefully no-ops when paired skills aren't installed.

For rationale and bootstrap details see `docs/architecture.md` in the [tomes-and-trails repo](https://github.com/Suchatkul-K/tomes-and-trails).

---

## Hybrid layout

BLC index keeps short summaries per section. Sections that grow past **40 non-blank lines OR 3 sub-sections** branch out; the BLC section becomes summary + forward link.

## Paths and naming

| Item | Path | Naming |
|---|---|---|
| BLC index | `docs/BUSINESS_LOGIC_CURRENT.md` (or project's existing BLC path) | Existing project convention |
| Branched detail files | `docs/blc/<kebab-name>.md` | Kebab-case |
| BLC change log | Master log inside the BLC index | n/a |

## Cross-references

| Direction | Format |
|---|---|
| BLC summary → branched file | `> Full details: [\`docs/blc/<file>.md\`](./blc/<file>.md)` after the section heading |
| Branched file → BLC | Header note: `> Branched from [BLC § N](../BUSINESS_LOGIC_CURRENT.md#section-N-slug). Last sync: YYYY-MM-DD.` |
| Branched file → branched file | Inline relative link: `[topic](./other-file.md)` |
| ADR / post-mortem → BLC rule | `Related BLC: § N` (legacy) or `Related BLC: § N (\`docs/blc/<file>.md\`)` (new). Both valid. |
| BLC change log entry → branched file | Mention the path inline |

## Last-sync date

Branched files carry a `Last sync: YYYY-MM-DD` header note. Update when the file is meaningfully edited or verified to still match the BLC summary.

## Master change log

Single change log inside the BLC index. Branched files do not maintain their own change logs.

---

## Skill integration

- **`business-logic-tracker`** — scan glob expands to include `docs/blc/**/*.md`. Orphaned/coverage checks consider citations from any branched file. Stale-rules check uses `Last sync` headers as drift signal.
- **`adr-recorder`** — template's `Related` section accepts both `BLC § N` and `BLC § N (\`docs/blc/<file>.md\`)` formats. When a topic clearly maps to a branched file, suggest path-included format. Don't rewrite existing ADRs.
- **`spec-preflight`** — pre-spec brief includes branched detail files in its scan. Cite branched files using full path.

## Bootstrap

If `docs/blc/` doesn't exist when applied, propose creating directory + a one-line note in BLC index referencing the convention. Don't migrate sections preemptively; branch only when a section crosses the threshold.

If the project has no BLC, this file is a no-op.

Legacy paths (e.g., a pre-existing `docs/OT_CALCULATION.md` at root) stay valid. Migration to `docs/blc/<kebab>.md` is opt-in per file.
