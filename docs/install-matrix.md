# Install Matrix

Recommended skill bundles by user role and use case. Each bundle is opt-in; pick the one closest to your workflow and adjust.

For detailed install instructions per skill, see each skill's `README.md` in `skills/<name>/README.md`.

---

## Minimum viable — documentation core

For someone who wants to capture decisions and document fixes, nothing more.

```bash
cp -r skills/adr-recorder ~/.kiro/skills/
cp -r skills/spec-preflight ~/.kiro/skills/
bin/install-9arm-skill.sh post-mortem
```

3 skills, no steering. Decisions recorded, post-mortems written.

---

## Solo developer

Adds rigor and communication tools.

```bash
# Documentation core
cp -r skills/adr-recorder ~/.kiro/skills/
cp -r skills/spec-preflight ~/.kiro/skills/
bin/install-9arm-skill.sh post-mortem

# Rigor
cp -r skills/grill-me ~/.kiro/skills/
bin/install-9arm-skill.sh debug-mantra
bin/install-9arm-skill.sh scrutinize

# Communication
cp -r skills/caveman ~/.kiro/skills/
cp skills/caveman/steering/caveman-default.md ~/.kiro/steering/
bin/install-9arm-skill.sh management-talk
```

8 skills + 1 companion steering. Full rigor + audience-aware communication.

---

## Team lead / system architect

Adds repo-wide audit and proactive orchestration.

```bash
# Solo developer bundle (above)
# ... plus:

cp -r skills/business-logic-tracker ~/.kiro/skills/
cp steering/skill-orchestration.md ~/.kiro/steering/
cp steering/blc-conventions.md ~/.kiro/steering/

# If your project has a BLC large enough for branched layout:
mkdir -p docs/blc
# (the convention bootstraps remaining files when the first section crosses
#  the 40-line / 3-subsection threshold — see steering/blc-conventions.md)
```

9 skills + 3 steering files (1 companion + 2 cross-skill). Full coverage including audit and skill orchestration.

---

## Full bundle

Everything in the repo.

```bash
# All bundleable skills
cp -r skills/adr-recorder ~/.kiro/skills/
cp -r skills/business-logic-tracker ~/.kiro/skills/
cp -r skills/caveman ~/.kiro/skills/
cp -r skills/grill-me ~/.kiro/skills/
cp -r skills/spec-preflight ~/.kiro/skills/

# Fetched skills (9arm-sourced, license unspecified at upstream)
bin/install-9arm-skill.sh debug-mantra
bin/install-9arm-skill.sh post-mortem
bin/install-9arm-skill.sh scrutinize
bin/install-9arm-skill.sh management-talk

# All steering
cp skills/caveman/steering/caveman-default.md ~/.kiro/steering/
cp steering/skill-orchestration.md ~/.kiro/steering/
cp steering/blc-conventions.md ~/.kiro/steering/

# Optional opinionated examples
cp examples/commit-format.md ~/.kiro/steering/         # if you want the commit-type rules
cp examples/shell-environment-gitbash-windows.md ~/.kiro/steering/  # only on Windows + Git Bash
```

---

## Verifying install

After install, check:

```bash
ls ~/.kiro/skills/
ls ~/.kiro/steering/
```

Every skill folder under `~/.kiro/skills/<name>/` should contain at least a `SKILL.md`. Every steering file under `~/.kiro/steering/` should be a `.md`.

---

## Updating fetched skills

The `bin/install-9arm-skill.sh` script pins to a specific upstream commit hash for reproducibility. To pull a newer upstream version:

1. Visit https://github.com/thananon/9arm-skills/commits/main
2. Copy the latest commit hash
3. Edit `bin/install-9arm-skill.sh`, update `PINNED_HASH`
4. Re-run `bin/install-9arm-skill.sh <skill-name>` for each skill you want to update

---

## Choosing what to skip

Reasons to skip a skill:

- **`management-talk`:** if you never write status updates for non-engineering audiences
- **`caveman` + `caveman-default`:** if you prefer verbose AI replies (or use a different agent that already runs concise)
- **`business-logic-tracker`:** if your project has no documented business logic doc to audit
- **`blc-conventions`:** if your BLC is small and won't cross the branching threshold
- **`scrutinize`:** if you don't review code through Kiro
- **`grill-me`:** if you find Socratic questioning slows you down more than it helps

The system tolerates partial installs. Cross-skill steering no-ops when its referenced skills are missing.
