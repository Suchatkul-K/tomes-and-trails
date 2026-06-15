# Architecture

This document explains the modularity model behind tomes-and-trails: how skills, companion steering, cross-skill steering, and examples interact; how files are loaded by the agent; and the design principles behind the split.

---

## Three layers, one philosophy

```
┌─────────────────────────────────────────────────────────────┐
│ Examples (opinionated personal preferences)                 │
│   - copy as templates, customize per project                │
│   - not loaded by the agent unless user installs them       │
│   - examples/commit-format.md, examples/shell-env-...       │
├─────────────────────────────────────────────────────────────┤
│ Cross-skill steering (multi-skill coordination)             │
│   - opt-in, gracefully no-ops if referenced skills missing  │
│   - lives at top-level steering/                            │
│   - skill-orchestration.md, blc-conventions.md              │
├─────────────────────────────────────────────────────────────┤
│ Companion steering (single-skill behavior tuning)           │
│   - lives next to the skill it pairs with                   │
│   - skill works without it (manual mode)                    │
│   - caveman/steering/caveman-default.md                     │
├─────────────────────────────────────────────────────────────┤
│ Skills (capabilities, the SKILL.md files)                   │
│   - one folder per skill, fully self-contained              │
│   - skills/<name>/SKILL.md + README.md                      │
└─────────────────────────────────────────────────────────────┘
```

**Each layer is independently installable.** A user can take just one skill, or skills + companions, or skills + companions + cross-skill, or all four layers. Each combination produces sensible behavior.

---

## How the agent reads these

The Kiro agent (and other compatible agents) load:

- **Skills** from `~/.kiro/skills/<name>/SKILL.md` — invoked on trigger phrases listed in the frontmatter `description`. Full body loaded only when activated.
- **Steering files** from `~/.kiro/steering/*.md` — loaded into every conversation as background context.

In this repo, files are organized by *purpose* (skills/, steering/, examples/), but the install path on the user's machine is always `~/.kiro/skills/` or `~/.kiro/steering/`. Companion steering, even though it lives inside `skills/<name>/steering/` here, installs to `~/.kiro/steering/` like any other steering file.

---

## Why the split

Steering files are read on every turn. Skills are loaded only when triggered. That asymmetry drives the split:

- **Steering** = rules and tables that change behavior. Token budget paid every turn. Keep terse.
- **Skills** = capabilities loaded on demand. Can be longer because they're paid only when used.
- **Examples** = templates copied by humans. Never loaded by the agent until the user installs them. Length doesn't matter.
- **Documentation** (`docs/`, `README.md`, per-skill `README.md`) = read by humans at install time. Never loaded by the agent.

This is why steering files in this repo are aggressively trimmed, while documentation is allowed to be verbose.

---

## Graceful degradation

Cross-skill steering files reference multiple skills. They're written to gracefully no-op when a referenced skill isn't installed:

- `skill-orchestration.md` lists hand-offs like *"after debug-mantra fix lands, suggest post-mortem."* If `debug-mantra` isn't installed, that line never fires. No error, no surprise.
- `blc-conventions.md` extends `business-logic-tracker`'s scan glob. If BLT isn't installed, the convention applies only to documents and is harmless.

The same applies to companion steering: `caveman-default.md` references the `caveman` skill. Without `caveman` installed, the steering still loads but its references to `/caveman ultra` etc. don't resolve to anything actionable.

This means **users can install any subset and the system stays coherent.**

---

## Skill orchestration — typical flows

The proactive-trigger table in `skill-orchestration.md` defines the rules. These flows show how the rules compose into typical sessions:

### Bug-fix flow

```
issue reported
  → debug-mantra (recite mantra, run 4 steps)
    → fix lands
      → IF non-trivial: suggest post-mortem
        → post-mortem written to docs/post-mortems/
          → suggest management-talk for stakeholder rewrite
          → IF architectural cause identified: suggest adr-recorder
```

### Planning flow

```
rough idea
  → spec-preflight (impact brief from docs/schema/specs)
    → user decides whether to grill-me on the brief
      → spec creation (Kiro's native flow)
        → adr-recorder for major decisions inside the spec
```

### Commit-time flow

```
diff prepared
  → commit-format classifies (HARD SHORT / HARD LONG / GREY ZONE / SPLIT)
    → IF grey zone: suggest scrutinize before drafting message
    → IF split: propose split before staging
    → otherwise: write commit per format rules
```

### Audit flow

```
business-logic-tracker run on demand
  → consolidated report (read-only)
    → user reviews findings
      → user decides: ignore / record ADR / write post-mortem / update BLC
```

---

## Storage and naming conventions

Project documents follow consistent paths:

- ADRs: `docs/adr/NNNN-kebab-title.md` (numbered, append-only)
- Post-mortems: `docs/post-mortems/YYYY-MM-DD-kebab-title.md` (date-prefixed, reverse-chrono)
- Branched BLC details: `docs/blc/<kebab-name>.md` (when `blc-conventions.md` is installed)
- Cross-references: `## Related` section at the end of each document

Each is described in detail in the relevant skill SKILL.md (`adr-recorder`, `post-mortem`, `business-logic-tracker`) and in `blc-conventions.md`.

---

## Anti-patterns to avoid

The following are explicitly discouraged across the system:

1. **Auto-firing skills.** Every proactive hand-off in `skill-orchestration.md` is a *suggestion* the user can decline. Skills must not write to a file without explicit confirmation.
2. **Stacking skills on the same artifact in one breath.** Don't run `grill-me` then `scrutinize` then `adr-recorder` automatically. One skill per turn unless a hand-off is in flight.
3. **Skipping `caveman-default` carve-outs.** Skill-produced documents are exempt from caveman lite. Compressing a post-mortem or ADR breaks both the skill's contract and the document's readability.
4. **Cross-referring to non-existent artifacts.** When a post-mortem links to an ADR, verify the ADR exists. Same for BLC rule citations. Broken refs accumulate and degrade the docs.
5. **Branching small BLC sections.** Under-threshold sections stay inline. Branching everything destroys the read-through value of the BLC index.
6. **Per-file change logs.** BLC, ADR, and post-mortem each have a single master change log model. Per-file logs drift fast and become hard to audit.
7. **Bundling un-licensed upstream content.** This is why 9arm-sourced skills are fetched, not bundled. See `ATTRIBUTION.md`.

---

## Bootstrap rules

When a skill needs a directory that doesn't exist yet:

- `adr-recorder` proposes creating `docs/adr/` + `docs/adr/README.md` index on first invocation.
- `post-mortem` proposes creating `docs/post-mortems/` + index on first invocation.
- `blc-conventions` (steering) proposes creating `docs/blc/` if applied to a project that crosses the branching threshold. Adds a one-line note to the BLC index referencing the convention. Doesn't migrate sections preemptively — branch only when threshold crossed.

In all three cases: skill asks before creating the directory, then creates index file alongside.

---

## Modifying upstream-sourced skills

If you modify a bundled skill (e.g., `caveman/SKILL.md`):

1. Update the skill's `README.md`:
   - Move from "Modifications: n/a — verbatim" to a description of what changed.
   - Bump the "Last synced" date.
2. Update `ATTRIBUTION.md` to note the modification.
3. Consider whether the change should be contributed back upstream.

For 9arm-sourced skills (fetched, not bundled), modifications are made by editing the local `~/.kiro/skills/<name>/SKILL.md` after fetch. Those changes are local to the user's machine and not part of this repo's distributions.
