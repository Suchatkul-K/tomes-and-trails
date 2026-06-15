---
name: business-logic-tracker
description: Deep audit of business logic consistency across the repo. Use when asked to audit business logic, find orphaned rules, find logic drift, or check business logic consistency. Stack-aware — detects the project stack (.NET, PHP, Python, Node/TS) and loads the appropriate adapter for stack-specific file locations. Scans BUSINESS_LOGIC_CURRENT.md (if present), specs, API contracts, and schema for contradictions and coverage holes.
---

# Business Logic Deep Audit

A **manual, repo-wide audit** of business logic. The audit logic is stack-agnostic; **file locations differ per stack**, so this skill loads a stack-specific adapter from `adapters/` to know where to look.

---

## When to Activate

Activate this skill ONLY on explicit request:

- "audit business logic"
- "deep audit"
- "find orphaned rules"
- "find logic drift"
- "check business logic consistency across the repo"

Do **not** run automatically on file save — that's `business-logic-workflow.md` steering.

---

## Run Order

### Step 1 — Look for an existing Business Logic doc

Before anything else, search the repo for an existing Business Logic Current (BLC) doc using the **canonical paths first** (these are stack-independent):

- `docs/BUSINESS_LOGIC_CURRENT.md`
- `docs/business-rules.md`
- `docs/admin-business-rules.md`
- `BUSINESS_LOGIC*.md` (root)
- `**/BUSINESS_LOGIC*.md`

If one or more is found, treat it as the **canonical rule source** for this run. Continue to Step 2 — stack detection is still needed for the cross-reference checks (API contracts, schema, migrations).

If none are found, that's not an error. The audit can still run — it just skips the BLC-derived checks (Orphaned, Stale, Change Log) and focuses on Cross-Spec Contradictions, Implementation Drift, and Coverage Holes from specs + code. Note "no BLC present" in the report's **Skipped** section.

### Step 2 — Detect the project stack

Inspect the repo root (and one level deep) for these markers, in order. **Stop at the first match.**

| Marker | Stack | Adapter |
|---|---|---|
| `*.csproj`, `*.sln`, `*.fsproj`, `Program.cs`, `Startup.cs`, `global.json` | .NET (C# / F#) | `adapters/dotnet.md` |
| `composer.json`, `artisan` (Laravel), `symfony.lock`, `bin/console` | PHP | `adapters/php.md` |
| `manage.py`, `pyproject.toml` / `requirements.txt` listing `django` / `fastapi` / `flask`, `alembic.ini` | Python | `adapters/python.md` |
| `package.json` with `next`, `react`, `express`, `nestjs`, or generic Node/TS | Node / TypeScript (default) | `adapters/default.md` |
| Anything else | Unknown — ask the SA which adapter to use, or fall back to default | n/a |

Multi-stack repos: pick the dominant backend stack. If the SA's question scopes to a subdirectory, run detection in that subdirectory. Always **state the detected stack and adapter at the top of the report**.

### Step 3 — Load the adapter

`read_file` the adapter at `adapters/<stack>.md`. The adapter tells you:

- Where stack-specific rule docs typically live
- Where API contracts / route definitions live (file globs and code patterns)
- Where the data schema lives (ORM files, migration folders, raw SQL)
- Where entity / model definitions live
- Stack-specific quirks for the 6 checks
- Concrete search regexes you can hand to `grep_search`

Adapters are loaded **on demand** — never preload all of them.

### Step 4 — Run the 6 checks

Same 6 checks as before, but the search globs come from the adapter (Step 3) and BLC from Step 1 (if any).

1. **Orphaned Rules** — rules defined in BLC with no reference in specs / API definitions / schema. Skip when no BLC.
2. **Stale Rules** — Change Log entries older than 90 days with no recent spec touching them. Skip when no BLC or no Change Log.
3. **Cross-Spec Contradictions** — pairwise comparison of open specs in `.kiro/specs/`. Stack-independent.
4. **Implementation Drift** — rules referencing fields/columns/endpoints vs the actual schema and API. Use adapter-defined file locations and patterns.
5. **Coverage Holes** — entities/models defined but no documented business rule. Adapter defines what counts as a model file.
6. **Change Log Integrity** — references to non-existent specs, out-of-order or duplicate entries, dates after the spec's last-modified date. Skip when no BLC.

### Step 5 — Report

Produce **one** consolidated report. Always include the detected stack and adapter at the top:

```markdown
# Business Logic Deep Audit — {YYYY-MM-DD}

## Context
- Stack detected: {.NET | PHP | Python | Node/TS | unknown}
- Adapter used: `adapters/<stack>.md`
- BLC source: {`docs/BUSINESS_LOGIC_CURRENT.md` | `docs/business-rules.md` | none}

## Summary
- Orphaned rules: {N}
- Stale rules: {N}
- Cross-spec contradictions: {N}
- Implementation drift: {N}
- Coverage holes: {N}
- Change Log issues: {N}

## Orphaned Rules
- [Rule ID / phrase] — defined in `path:LL`, no references found.

## Stale Rules
- [Rule ID] — last verified `YYYY-MM-DD` ({N} days ago). `path:LL`

## Cross-Spec Contradictions
- ⚠️ `.kiro/specs/feature-a/requirements.md:LL` says X; `.kiro/specs/feature-b/design.md:LL` says Y. Conflict: [brief].

## Implementation Drift
- ⚠️ Rule says [X] (`path:LL`) but `path:LL` allows [Y].

## Coverage Holes
- Entity `Foo` (`path:LL`) — no documented business rule.

## Change Log Issues
- Entry `YYYY-MM-DD` references spec `feature-x` which no longer exists.

## Skipped
- {check name} — {reason: missing input, e.g. "no BLC, can't run orphan check"}
```

Always cite `path:line` so the SA can jump directly.

---

## Hard Rules

1. **Never auto-fixes.** Reports only. Edits are the SA's call.
2. **Never invents context.** If an input is missing, list it under **Skipped**.
3. **Always cite locations** as `path:line`.
4. **One report per run** unless findings exceed 200 items.
5. **Read-only.** No writes to project files.
6. **State the stack and adapter** at the top of every report.
7. **Adapter loading is on demand.** `read_file` only the one needed.
8. **BLC is canonical when present** — but absence is not a blocker; reduced-scope audit still runs.

---

## Adapters Available

- `adapters/default.md` — Node / TypeScript (Next.js, Express, NestJS, Fastify, generic) with Prisma / Drizzle / TypeORM / Sequelize
- `adapters/dotnet.md` — .NET (C# / F#) with EF Core, ASP.NET Core, Hangfire / Quartz
- `adapters/php.md` — PHP (Laravel, Symfony, generic) with Eloquent / Doctrine
- `adapters/python.md` — Python (Django, FastAPI, Flask) with Django ORM / SQLAlchemy + Alembic

If the detected stack isn't covered, ask the SA whether to:
1. Use `adapters/default.md` as best-effort, or
2. Add a new adapter file for the stack (the SA can do this; the skill itself never writes).
