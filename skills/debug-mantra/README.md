# debug-mantra

> Four-step debugging discipline: reproduce → trace the fail path → falsify the hypothesis → cross-reference breadcrumbs. Recite the mantra block verbatim before any fix.

## What it does

Imposes a four-mantra discipline at the start of every debug session:

1. **First is reproducibility.** Can the issue be reproduced reliably?
2. **Know the fail path.** Debugger first; then source trace + knob enumeration; then in-code instrumentation.
3. **Question your hypothesis.** What would disprove it?
4. **Every run is a breadcrumb.** Cross-reference all of them.

Then applies the four steps in order before proposing any fix.

## When to invoke

- `/debug-mantra`
- User reports a bug
- Says something is broken / throwing / failing
- Asks to debug / diagnose / investigate
- Pastes a stack trace or error log

## Install

This skill is **not bundled** in this repo. The upstream source ([thananon/9arm-skills](https://github.com/thananon/9arm-skills)) does not specify a license, so we don't redistribute. Fetch directly from upstream:

```bash
bin/install-9arm-skill.sh debug-mantra
```

The script downloads the upstream `SKILL.md` to `~/.kiro/skills/debug-mantra/SKILL.md` and pins the upstream commit hash for reproducibility.

## Pairings

- **Companion steering:** none
- **Recommended cross-skill steering:** `skill-orchestration` (suggests post-mortem after a non-trivial debug session lands a fix)
- **Related skills:** `post-mortem` (engineer-audience writeup after fix), `scrutinize` (review the fix before commit)

## Origin

Verbatim from [thananon/9arm-skills@aa1fc30](https://github.com/thananon/9arm-skills/tree/aa1fc303b274ed06c32d405ba5a6db00ded6e5663/skills/engineering/debug-mantra) (fetched at install time).

Last verified: 2026-06-15.

## Modifications

n/a — fetched verbatim from upstream.

## License

**Upstream license: unspecified.** This repo does not redistribute the skill content. The fetch script downloads from the upstream public repository under fair use / personal-installation terms. If you are the upstream author and wish this fetch arrangement to change, contact the maintainer of this collection.

This README and the fetch script are MIT-licensed under [LICENSE](../../LICENSE).
