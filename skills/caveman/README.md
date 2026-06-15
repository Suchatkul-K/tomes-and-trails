# caveman

> Ultra-compressed communication mode. Cuts token usage ~75% by speaking like a caveman while keeping full technical accuracy. Levels: lite, full (default), ultra, wenyan.

## What it does

Compresses chat replies by dropping filler, pleasantries, hedging, and (at higher intensities) articles and conjunctions. Preserves all technical substance, code, error strings, and identifiers verbatim. Auto-drops compression for security warnings, destructive-action confirmations, and multi-step sequences where fragment order risks misread.

## When to invoke

- "caveman mode" / "talk like caveman" / "use caveman"
- "less tokens" / "be brief"
- `/caveman lite|full|ultra|wenyan`

If `caveman-default` companion steering is installed (recommended), caveman-lite becomes the always-on baseline for chat replies and the skill auto-engages without manual triggering. Higher intensities (`/caveman full|ultra`) remain on-demand.

## Install

```bash
cp -r tomes-and-trails/skills/caveman ~/.kiro/skills/

# Optional: install companion steering for always-on lite default
cp tomes-and-trails/skills/caveman/steering/caveman-default.md ~/.kiro/steering/
```

## Pairings

- **Companion steering:** `caveman-default.md` — sets caveman-lite as chat default with carve-outs for documents/code/commits/skill outputs/safety warnings. Optional but recommended; without it, caveman is manual-trigger only.
- **Recommended cross-skill steering:** none specifically required
- **Related skills:** `management-talk` (opposite direction — engineer→leadership rewrite. The two coexist: caveman compresses for engineers, management-talk reframes for non-engineers)

## Why pair caveman with `caveman-default`

Default Kiro replies trend verbose. Long explanations, restated questions, pleasantries. Documents and code are read backward — they need full *why* preserved for future readers including future AI sessions. Chat history is read forward — concise replies scroll faster, easier to find prior decisions.

The companion steering encodes this split: caveman-lite for chat, full prose for files. Without the companion, the skill is a manual toggle; with it, the split is automatic.

## Origin

Verbatim from [JuliusBrussee/caveman@a25d22f](https://github.com/JuliusBrussee/caveman/tree/a25d22f864ad68cc447a4cb93aefde918aa4aec9f/skills/caveman). License: MIT.

Last synced: 2026-06-15.

## Modifications

`SKILL.md` is verbatim from upstream. The `caveman-default.md` companion steering is original to this collection — it sets caveman-lite as a chat default and defines carve-outs that fit the broader skills bundle.

## License

MIT. Skill content under upstream MIT license. Companion steering under this collection's MIT license. See [LICENSE](../../LICENSE) and [ATTRIBUTION.md](../../ATTRIBUTION.md).
