# Skill Orchestration

Light coordination layer for the installed skills. Documents which hand-offs Kiro should proactively suggest and which stay silent. Does not override individual SKILL.md contracts.

For full architectural rationale, anti-patterns, and flow diagrams see `docs/architecture.md` in the [tomes-and-trails repo](https://github.com/Suchatkul-K/tomes-and-trails).

---

## Proactive hand-offs

When the conditions on the left fire, Kiro suggests the next skill on the right. Suggestion only — never auto-execute, never run a skill that writes to a file without explicit confirmation.

| Trigger condition | Suggest invoking | Notes |
|---|---|---|
| `debug-mantra` lands a fix AND bug was non-trivial (took >1 reproduction attempt, OR touched >1 file, OR exposed an undocumented business rule) | `post-mortem` | Skip on typo fixes, one-line patches, obvious-cause bugs. |
| `post-mortem` draft is finalized | `management-talk` | For stakeholder / leadership rewrite. |
| `post-mortem`'s "how did this slip through" identifies architectural cause | `adr-recorder` | Memorialize "do not do X again". Silent if root cause is purely local. |
| `grill-me` session concludes with a clear concrete decision | `adr-recorder` | Natural close of a Socratic round. |
| `commit-format` flags a grey-zone diff | `scrutinize` | Verify the change does what it claims before drafting the message. User may skip. |

---

## Silent — invoke only when user asks

These chains exist but Kiro does not proactively prompt them:

- `spec-preflight` → `grill-me` (preflight is exploratory; grilling is committal)
- `business-logic-tracker` findings → `adr-recorder` / `post-mortem` (tracker output is informational; remediation is the user's call)
- `adr-recorder` finalization → `scrutinize` (ADRs already go through grill-me; double-review is overkill unless asked)

Any chain not listed in the proactive table.

---

## Storage conventions

- ADRs live at `docs/adr/NNNN-kebab-title.md`, indexed by `docs/adr/README.md`. Append-only history.
- Post-mortems live at `docs/post-mortems/YYYY-MM-DD-kebab-title.md`, reverse-chronological index. Created on demand by `post-mortem` skill; bootstrap directory + index on first invocation with user confirmation.
- BLC (Business Logic Current) follows `blc-conventions.md` if installed: index at `docs/BUSINESS_LOGIC_CURRENT.md`, branched details in `docs/blc/`.
- Cross-references between artifacts go in a `## Related` section at the end of each document.

---

## Caveman interaction

Per `caveman-default.md`: skill-produced structured output (post-mortem, ADRs, tracker reports, briefs, mantra recital, findings, rewrites) follows the originating skill's contract verbatim. Caveman lite does not strip from inside their templates.

---

## Related cross-skill steering

- `blc-conventions.md` — pairs `business-logic-tracker`, `adr-recorder`, `spec-preflight` with hybrid BLC layout. Optional. No-ops if those skills aren't installed.

Each cross-skill steering file is opt-in and degrades gracefully when its referenced skills are missing.
