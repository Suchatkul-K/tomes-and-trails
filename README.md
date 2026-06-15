# tomes-and-trails

> Tomes for the rules. Trails for the decisions.
> AI skills for the system architect who has to hold the whole project in their head.

A modular collection of AI agent skills and steering files focused on **mapping the project** (BLC — *the tome*) and **navigating decision paths** (ADR — *the trail*) with complementary tools for debugging, reviewing, and translating engineering work.

Designed to be picked up piece by piece. Each skill works alone; they compose when installed together. Built primarily for [Kiro](https://kiro.dev/) but the SKILL.md format is portable to other agents that follow the same spec.

---

## What this is

These skills cover the *meta-engineering* layer above the code — capturing decisions, recording learnings, scrutinizing rigorously, and translating between audiences. They don't write your code; they help you stay clear about what's being built and why.

**Two anchor skills, original to this collection:**

- `business-logic-tracker` — stack-aware audit of business-logic consistency
- `adr-recorder` — Architecture Decision Record capture

**Plus complementary skills, sourced from upstream authors:**

- `caveman` — output compression
- `debug-mantra` — disciplined debugging
- `grill-me` — Socratic interview through plans/designs
- `management-talk` — engineer-to-leadership rewrite
- `post-mortem` — engineer-audience bug writeup
- `scrutinize` — outsider-perspective review
- `spec-preflight` — pre-spec impact brief

**Plus three layers of steering:**

- **Companion steering** pairs with one specific skill (e.g., `caveman-default` makes caveman-lite the chat default).
- **Cross-skill steering** coordinates multiple skills (`skill-orchestration`, `blc-conventions`).
- **Examples** are personal preferences (commit format, shell environment) — copy as templates, customize freely.

---

## Quick install

```bash
# Clone
git clone https://github.com/Suchatkul-K/tomes-and-trails.git
cd tomes-and-trails

# Pick the minimum-viable bundle (3 skills)
cp -r skills/adr-recorder ~/.kiro/skills/
cp -r skills/spec-preflight ~/.kiro/skills/
cp -r skills/business-logic-tracker ~/.kiro/skills/

# Or pick the full bundle (see docs/install-matrix.md)
```

For 9arm-sourced skills (debug-mantra, post-mortem, scrutinize, management-talk), use the fetch script — see `docs/install-matrix.md`.

---

## Skill catalog

| Skill | What it does | Origin |
|---|---|---|
| `adr-recorder` | Records ADRs to `docs/adr/`. Append-only history. | Original |
| `business-logic-tracker` | Stack-aware audit of business-logic consistency. Read-only. | Original |
| `caveman` | Output compression. Levels: lite / full / ultra / wenyan. | [JuliusBrussee/caveman](https://github.com/JuliusBrussee/caveman) (MIT) |
| `debug-mantra` | Four-step debugging discipline. | [thananon/9arm-skills](https://github.com/thananon/9arm-skills) (fetch) |
| `grill-me` | Socratic interview through a plan or design. | [mattpocock/skills](https://github.com/mattpocock/skills) (MIT) |
| `management-talk` | Engineer-to-leadership rewrite, channel-aware. | [thananon/9arm-skills](https://github.com/thananon/9arm-skills) (fetch) |
| `post-mortem` | Engineer-audience writeup of a fixed bug. | [thananon/9arm-skills](https://github.com/thananon/9arm-skills) (fetch) |
| `scrutinize` | Outsider-perspective end-to-end review. | [thananon/9arm-skills](https://github.com/thananon/9arm-skills) (fetch) |
| `spec-preflight` | Pre-spec impact brief from existing docs/schema/specs. | Original |

Open the skill folder under `skills/` to read its `README.md` for install + pairings + attribution.

---

## Steering catalog

| File | Type | What it does | Pairs with |
|---|---|---|---|
| `caveman-default.md` | Companion | Caveman-lite as chat default with carve-outs | `caveman` |
| `skill-orchestration.md` | Cross-skill | Proactive hand-offs between skills | All skills |
| `blc-conventions.md` | Cross-skill | Hybrid BLC layout (index + branched details) | `business-logic-tracker`, `adr-recorder`, `spec-preflight` |
| `commit-format.md` (in `examples/`) | Opinionated | Behavior-based commit-type decision rules | n/a — personal preference |
| `shell-environment-gitbash-windows.md` (in `examples/`) | Opinionated | Git Bash on Windows shell rules | n/a — environment-specific |

Cross-skill steering and companion steering are **opt-in** and degrade gracefully when their referenced skills aren't installed.

---

## Examples

The `examples/` directory holds opinionated personal preferences — copy and customize, or skip entirely. Not part of the core skill system.

---

## Architecture

For the modularity model (skills + companion steering + cross-skill steering + examples), graceful degradation rules, and skill orchestration flows, see [`docs/architecture.md`](./docs/architecture.md).

For install bundles by user role, see [`docs/install-matrix.md`](./docs/install-matrix.md).

---

## Attribution

Several skills are sourced from upstream authors. Full credits, pinned commit hashes, and license notes in [`ATTRIBUTION.md`](./ATTRIBUTION.md).

Special thanks to [JuliusBrussee](https://github.com/JuliusBrussee), [mattpocock](https://github.com/mattpocock), and [thananon](https://github.com/thananon) for publishing their work openly.

---

## License

MIT for everything original to this repo. Upstream skills carry their own licenses (see ATTRIBUTION.md). The 9arm-skills sources are unlicensed at upstream and are fetched at install time rather than redistributed.

See [`LICENSE`](./LICENSE).
