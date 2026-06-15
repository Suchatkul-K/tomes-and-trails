# management-talk

> Rewrite engineer-to-engineer content for engineering-org leadership (VPs, directors, PMs, release managers, execs in an engineering-savvy company), shaped to the channel: JIRA, Slack, async standup, email, or meeting talking-points.

## What it does

Translates engineering content for non-engineer leadership while preserving concept-level technical vocabulary (race condition, migration, idempotent). Strips function names, file paths, struct fields, commit SHAs, line numbers. Picks the format that matches the destination channel.

Audience: engineering-org leadership in engineering-savvy companies. Not for marketing, finance, customer-facing, or true ELI5 audiences — those need a different rewrite.

## When to invoke

- "write something for management / exec / VP / director / PM / release manager"
- "rewrite this for [non-eng audience]"
- "make this less technical / less jargony"
- "send a slack update / standup note / email" *about engineering work*
- "executive summary / leadership update / status update"
- "talking points for [meeting]" *based on engineering update*

## Install

This skill is **not bundled** in this repo. The upstream source ([thananon/9arm-skills](https://github.com/thananon/9arm-skills)) does not specify a license, so we don't redistribute. Fetch directly from upstream:

```bash
bin/install-9arm-skill.sh management-talk
```

The script downloads the upstream `SKILL.md` to `~/.kiro/skills/management-talk/SKILL.md` and pins the upstream commit hash.

## Pairings

- **Companion steering:** none
- **Recommended cross-skill steering:** `skill-orchestration` (proactive hand-off from `post-mortem` after draft is finalized)
- **Related skills:** `caveman` (opposite direction — caveman compresses for engineers; management-talk reframes for non-engineers. The two coexist), `post-mortem` (typically precedes when content originated as an engineer-audience writeup)

## Origin

Verbatim from [thananon/9arm-skills@aa1fc30](https://github.com/thananon/9arm-skills/tree/aa1fc303b274ed06c32d405ba5a6db00ded6e5663/skills/productivity/management-talk) (fetched at install time).

Last verified: 2026-06-15.

## Modifications

n/a — fetched verbatim from upstream.

## License

**Upstream license: unspecified.** Same posture as the other 9arm-sourced skills — fetch from upstream, no redistribution.

This README and the fetch script are MIT-licensed under [LICENSE](../../LICENSE).
