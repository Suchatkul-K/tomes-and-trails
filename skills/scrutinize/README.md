# scrutinize

> Outsider-perspective end-to-end review of a plan, PR, or code change. Questions intent first, then traces real code paths.

## What it does

Stands outside a change and asks whether it should exist at all, then verifies it actually does what it claims end-to-end. Output is concise, actionable, every finding carries rationale (what to change, why, what evidence led you there).

## When to invoke

- `/scrutinize`
- User asks to review / audit / sanity-check / get a second opinion on a plan, PR, diff, design doc, or proposed code change

## Install

This skill is **not bundled** in this repo. The upstream source ([thananon/9arm-skills](https://github.com/thananon/9arm-skills)) does not specify a license, so we don't redistribute. Fetch directly from upstream:

```bash
bin/install-9arm-skill.sh scrutinize
```

The script downloads the upstream `SKILL.md` to `~/.kiro/skills/scrutinize/SKILL.md` and pins the upstream commit hash.

## Pairings

- **Companion steering:** none
- **Recommended cross-skill steering:** `skill-orchestration` (proactive trigger on grey-zone commits per `commit-format.md`)
- **Related skills:** `grill-me` (interviews you about the plan; scrutinize reviews the artifact directly — different angles)

## Origin

Verbatim from [thananon/9arm-skills@aa1fc30](https://github.com/thananon/9arm-skills/tree/aa1fc303b274ed06c32d405ba5a6db00ded6e5663/skills/engineering/scrutinize) (fetched at install time).

Last verified: 2026-06-15.

## Modifications

n/a — fetched verbatim from upstream.

## License

**Upstream license: unspecified.** Same posture as `debug-mantra` and `post-mortem` — fetch from upstream, no redistribution.

This README and the fetch script are MIT-licensed under [LICENSE](../../LICENSE).
