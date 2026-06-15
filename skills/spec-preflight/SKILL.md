---
name: spec-preflight
description: Pre-spec impact brief that scans docs, schemas, and existing specs before creating a new feature spec. Use when asked for a preflight, impact brief, or to scan what a feature touches before speccing it out.
---

# Spec Preflight — Cross-Doc Impact Brief

Read-only skill that produces a **Pre-Spec Impact Brief** from a rough feature description. Run this **before** invoking Kiro's native spec workflow so you walk into requirements / design with the cross-doc context already gathered.

This skill does **not** scaffold spec files — Kiro's native flow handles that. This skill only **reads** and produces a brief you paste into Kiro's spec-creation prompt.

---

## When to Activate

Activate on any of:

- "preflight: [feature]"
- "spec preflight: [feature]"
- "impact brief for [feature]"
- "what does [feature] touch?"
- "scan before spec: [feature]"

Do **not** auto-trigger on file save. Do **not** create or modify any spec files.

---

## Inputs (READ-ONLY scan)

Read only what's needed; do not enumerate full files when a search will do.

1. `docs/BUSINESS_LOGIC_CURRENT.md` — find rules whose entities, triggers, or fields match the feature description.
2. `docs/business-rules.md`, `docs/admin-business-rules.md` — fallback if BLC is missing.
3. `docs/data-models.md`, `docs/admin-data-models.md`, `prisma/schema.prisma` — find entities/fields mentioned.
4. `docs/api-contracts.md`, `docs/admin-api-contracts.md` — find endpoints likely affected.
5. `.kiro/specs/**/*.md` — find any open specs touching the same area (potential cross-spec contradiction).

### If BLC is missing

Surface this exactly once at the top of the brief, then continue with the rest of the scan:

> *"No `docs/BUSINESS_LOGIC_CURRENT.md` found. The `business-logic-workflow` steering's Phase 0 (Bootstrap) will prompt you to create it after the first spec is finalized."*

---

## Output — Pre-Spec Impact Brief

A single, copy-paste-ready brief. No file edits.

```markdown
## Pre-Spec Impact Brief — {feature description}

### Affected Entities
- `EntityName` (`prisma/schema.prisma:LL`, `docs/data-models.md:LL`) — {what likely changes}
- _(none found)_ if the scan turned up nothing

### Affected Endpoints
- `METHOD /v1/path` (`docs/api-contracts.md:LL`) — {what likely changes}

### Related Existing Rules
- R-XX (BLC § <section>:LL) — {one-line summary} — likely: {conflict | modification | no change}

### Cross-Spec Activity
- `.kiro/specs/<other-feature>/design.md:LL` — also touches `EntityName`; check at finalize for contradictions.

### Suggested ❓ for the new spec
- {ambiguity or decision the SA should explicitly call out as an Open Question}

### Next Step
Paste this brief into Kiro's "create new spec" prompt as context, then let Kiro scaffold `requirements.md` / `design.md` / `tasks.md`. The `business-logic-workflow` steering will pick it up from there (Phase 1: Pre-Spec Brief on edit, Phase 3: Reconciliation on finalize).
```

---

## Hard Rules

1. **Read-only.** Never writes any project file. Output goes to chat only.
2. **No scaffolding.** Do not create `.kiro/specs/<feature>/` or any file inside it. Kiro's native flow owns scaffolding.
3. **Cite locations** as `path:line` for every reference. The SA needs to jump straight to the source.
4. **Defer to BLC steering for bootstrap** — if BLC is missing, note it once and continue; do not propose creating BLC here.
5. **No invented rules or endpoints.** If the scan finds nothing for a section, write `_(none found)_` rather than guessing.
6. **One brief per run.** If the SA asks for several features, run the skill once per feature; do not bundle.
