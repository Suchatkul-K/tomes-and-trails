---
name: adr-recorder
description: Record Architecture Decision Records (ADRs). Use when asked to record a decision, log an ADR, make an ADR, or document an architectural decision. Captures why a decision was made with context, alternatives, and trade-offs.
---

# ADR Recorder

Lightweight Architecture Decision Record (ADR) helper. Captures **why** an architectural decision was made so devs implementing months later — or sub-agents picking up a spec cold — have the original context, alternatives, and trade-offs.

---

## When to Activate

Activate this skill when the SA says any of:

- "record a decision"
- "log an ADR"
- "make an ADR for [topic]"
- "ADR: [topic]"
- "document this decision"

Do **not** auto-trigger.

---

## Step 1: Gather the Five Required Fields

Ask the SA for each in order. Keep questions short. If the SA already supplied a field in the trigger message, skip it.

1. **Title** — short noun phrase, < 60 chars. (e.g., "Use cuid for primary keys", "Soft delete for policies")
2. **Context** — what problem / forces / constraints are driving this decision? 1–3 sentences.
3. **Decision** — what was decided, stated plainly. 1–3 sentences.
4. **Alternatives considered** — bullet list of options that were rejected, each with a one-line reason for rejection.
5. **Consequences** — positive, negative, and neutral effects. Bullets.

Optionally:
- **Related** — links to specs, business rule sections, schema files, prior ADRs.
- **Status** — defaults to `Accepted`. Other values: `Proposed`, `Superseded by ADR-NNNN`.

---

## Step 2: Find the Next Number

Scan `docs/adr/` for existing ADRs.

- Look at filenames matching `NNNN-*.md`. Take the highest N, add 1, pad to 4 digits.
- If `docs/adr/` doesn't exist, propose creating it together with `docs/adr/README.md` (the index). Ask the SA to confirm directory creation before proceeding.
- If `docs/adr/` exists but `README.md` doesn't, create the index file when writing this ADR.

---

## Step 3: Write `docs/adr/NNNN-kebab-title.md`

Use this template exactly:

```markdown
# ADR-{NNNN}: {Title}

- **Status:** {Accepted | Proposed | Superseded by ADR-XXXX}
- **Date:** {YYYY-MM-DD}
- **Author:** SA

## Context

{Problem statement, forces, constraints. Why was a decision needed now?}

## Decision

{What was decided, stated plainly.}

## Alternatives Considered

- **{Alternative 1}** — {one-line reason for rejection}
- **{Alternative 2}** — {one-line reason for rejection}

## Consequences

### Positive
- {…}

### Negative
- {…}

### Neutral
- {…}

## Related

- Spec: `.kiro/specs/<feature>/design.md`
- Business rule: `docs/BUSINESS_LOGIC_CURRENT.md` § X
- Schema: `prisma/schema.prisma` (model `X`)
- Prior ADRs: ADR-XXXX
```

Omit any section that has no content rather than leaving placeholder text. Only `Status`, `Date`, `Context`, `Decision`, and `Consequences` are mandatory.

---

## Step 4: Update the Index

Append a row to `docs/adr/README.md`. Create the file with this header if it doesn't exist:

```markdown
# Architecture Decision Records

| ID   | Title                        | Status   | Date       |
|------|------------------------------|----------|------------|
```

Then append:

```markdown
| {NNNN} | [{Title}](./{NNNN}-{kebab-title}.md) | {Status} | {YYYY-MM-DD} |
```

Keep rows in ascending ID order.

---

## Step 5: Supersession

If the SA says "supersede ADR-XXXX with this one" or "this replaces ADR-XXXX":

1. **Do not edit the body of ADR-XXXX.** ADRs are append-only history.
2. **Edit only the Status line of ADR-XXXX:** change to `Superseded by ADR-{new-NNNN}`.
3. Update the index row's Status column for ADR-XXXX to match.
4. Add a `Supersedes ADR-XXXX` line under the new ADR's Status field.

---

## Hard Rules

1. **Never edits an existing ADR's body** — only the Status line, only on explicit supersession instruction.
2. **Never auto-numbers backwards** — always next-highest + 1, even if there are gaps.
3. **Filename and ID must match** — `0007-foo-bar.md` ↔ `ADR-0007`. Never rename.
4. **No invented decisions** — every field comes from the SA's input or is left out.
5. **Default Status is `Accepted`** unless the SA says otherwise.
6. **Dates are absolute** — never "yesterday", always `YYYY-MM-DD`.
7. Output a one-line confirmation after writing: `Wrote docs/adr/NNNN-title.md and updated index.`
