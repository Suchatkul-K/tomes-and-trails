# post-mortem

> Canonical engineer-audience writeup of a fixed bug — root cause, mechanism, fix, validation, how it slipped through.

## What it does

Documents a fixed bug in `docs/post-mortems/YYYY-MM-DD-kebab-title.md`. Engineer audience — code identifiers, file paths, and error strings welcome. Designed to pair with `management-talk` for the up-the-org / leadership rewrite.

## When to invoke

- `/post-mortem`
- "write the post-mortem / postmortem / RCA / root-cause analysis"
- "document this fix"
- "close out this bug with a writeup"
- After a debug session has clearly landed a fix, proactively offered

## Install

This skill is **not bundled** in this repo. The upstream source ([thananon/9arm-skills](https://github.com/thananon/9arm-skills)) does not specify a license, so we don't redistribute. Fetch directly from upstream:

```bash
bin/install-9arm-skill.sh post-mortem
```

The script downloads the upstream `SKILL.md` to `~/.kiro/skills/post-mortem/SKILL.md` and pins the upstream commit hash.

## Pairings

- **Companion steering:** none
- **Recommended cross-skill steering:** `skill-orchestration` (proactive hand-off to `management-talk` after draft, conditional hand-off to `adr-recorder` if architectural cause is identified)
- **Related skills:** `debug-mantra` (typically precedes), `management-talk` (leadership rewrite), `adr-recorder` (when a structural fix needs forward-looking decision record)

## Origin

Verbatim from [thananon/9arm-skills@aa1fc30](https://github.com/thananon/9arm-skills/tree/aa1fc303b274ed06c32d405ba5a6db00ded6e5663/skills/engineering/post-mortem) (fetched at install time).

Last verified: 2026-06-15.

## Modifications

n/a — fetched verbatim from upstream.

## License

**Upstream license: unspecified.** Same posture as `debug-mantra` — fetch script downloads from upstream rather than redistributing. See `skills/debug-mantra/README.md` for the rationale.

This README and the fetch script are MIT-licensed under [LICENSE](../../LICENSE).
