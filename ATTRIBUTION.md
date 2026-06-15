# Attribution

This collection bundles or fetches AI agent skills sourced from upstream authors. Each skill below carries its origin, pinned commit hash, license posture, and any modifications.

Original work in this repo is MIT-licensed under [`LICENSE`](./LICENSE).

---

## Original to this collection

The following skills, steering files, and documentation are authored for this repository:

**Skills:**
- `adr-recorder`
- `business-logic-tracker` (including stack adapters)
- `spec-preflight`

**Steering:**
- `caveman-default.md` (companion to the `caveman` skill)
- `skill-orchestration.md` (cross-skill coordination)
- `blc-conventions.md` (cross-skill BLC layout)

**Examples:**
- `commit-format.md` (opinionated commit-type rules)
- `shell-environment-gitbash-windows.md` (Windows Git Bash setup)

**Documentation:**
- `README.md`, `docs/architecture.md`, `docs/install-matrix.md`, all per-skill `README.md` files
- `bin/install-9arm-skill.sh`

License: MIT.

---

## JuliusBrussee/caveman

- **Repository:** https://github.com/JuliusBrussee/caveman
- **License:** MIT
- **Pinned commit:** `a25d22f864ad68cc447a4cb93aefde918aa4aec9f`
- **Last synced:** 2026-06-15
- **Skills used:** `caveman` (verbatim, bundled at `skills/caveman/SKILL.md`)
- **Modifications:** None to the upstream skill content. The `caveman-default.md` companion steering is original to this collection and not part of the upstream package.

The MIT license at upstream permits redistribution. Bundled SKILL.md is byte-identical to the pinned commit's `skills/caveman/SKILL.md`.

---

## mattpocock/skills

- **Repository:** https://github.com/mattpocock/skills
- **License:** MIT
- **Pinned commit:** `694fa30311e02c2639942308513555e61ee84a6f`
- **Last synced:** 2026-06-15
- **Skills used:** `grill-me` (verbatim, bundled at `skills/grill-me/SKILL.md`)
- **Modifications:** None.

The MIT license at upstream permits redistribution. Bundled SKILL.md is byte-identical to the pinned commit's `skills/productivity/grill-me/SKILL.md`.

---

## thananon/9arm-skills

- **Repository:** https://github.com/thananon/9arm-skills
- **License:** Unspecified at upstream as of 2026-06-15. No `LICENSE`, `LICENSE.md`, `COPYING`, or SPDX entry in the repository.
- **Pinned commit:** `aa1fc303b274ed06c32d405ba5a6db00ded6e5663`
- **Last verified:** 2026-06-15
- **Skills used:** `debug-mantra`, `post-mortem`, `scrutinize`, `management-talk`

**Important — distribution posture:**

Because the upstream license is unspecified, this collection does **not** redistribute the skill content. The `bin/install-9arm-skill.sh` script fetches each SKILL.md directly from the upstream public repository at install time. Users effectively pull the content from the original source under whatever terms apply there.

The repo includes only:
- A README per skill describing what it does, install instructions (the fetch command), and pairings.
- The fetch script, which pins the upstream commit hash for reproducibility.

If you are the upstream author (thananon) and would prefer a different arrangement — bundling under a stated license, removal of the fetch script, or any other change — please open an issue or contact the maintainer of this collection. The intent is to credit and respect the upstream work.

The fetch script and per-skill READMEs are original to this collection and MIT-licensed.

---

## Notes on "verbatim" claims

For skills marked **verbatim**, the bundled `SKILL.md` is byte-identical to the upstream version at the pinned commit. To verify:

```bash
# Caveman
diff -q skills/caveman/SKILL.md <(curl -fsSL https://raw.githubusercontent.com/JuliusBrussee/caveman/a25d22f864ad68cc447a4cb93aefde918aa4aec9f/skills/caveman/SKILL.md)

# Grill-me
diff -q skills/grill-me/SKILL.md <(curl -fsSL https://raw.githubusercontent.com/mattpocock/skills/694fa30311e02c2639942308513555e61ee84a6f/skills/productivity/grill-me/SKILL.md)
```

Empty diff output confirms byte-identical. Re-run after pulling new upstream releases to spot drift.
