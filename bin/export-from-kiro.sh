#!/usr/bin/env bash
# export-from-kiro.sh — sync bundleable skills, steering, and examples
# from ~/.kiro/ into this repo. Repo is a periodic mirror; ~/.kiro/ is source.
#
# Usage: bin/export-from-kiro.sh [--check]
#   (no flag)  copy from ~/.kiro/ into the repo, overwriting repo files
#   --check    diff only, no writes — show drift between ~/.kiro/ and repo

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
KIRO="${HOME}/.kiro"

CHECK_ONLY=0
if [[ "${1:-}" == "--check" ]]; then
  CHECK_ONLY=1
fi

# Bundleable skills (have SKILL.md in this repo)
BUNDLED_SKILLS=(adr-recorder business-logic-tracker caveman grill-me spec-preflight)

# Companion steering: pairs with one specific skill
declare -A COMPANIONS=(
  [caveman-default.md]="${REPO_ROOT}/skills/caveman/steering/caveman-default.md"
)

# Cross-skill steering: lives at top-level steering/
CROSS_SKILL=(skill-orchestration.md blc-conventions.md)

# Opinionated examples
declare -A EXAMPLES=(
  [commit-format.md]="${REPO_ROOT}/examples/commit-format.md"
  [shell-environment.md]="${REPO_ROOT}/examples/shell-environment-gitbash-windows.md"
)

DRIFT=0

sync_file() {
  local src="$1" dst="$2"
  if [[ ! -f "$src" ]]; then
    echo "  skip (missing source): $src"
    return
  fi
  if [[ ! -f "$dst" ]] || ! diff -q "$src" "$dst" > /dev/null 2>&1; then
    DRIFT=$((DRIFT + 1))
    if [[ $CHECK_ONLY -eq 1 ]]; then
      echo "  drift: $(basename "$src")"
    else
      cp "$src" "$dst"
      echo "  synced: $(basename "$src")"
    fi
  fi
}

echo "Exporting from ${KIRO} to ${REPO_ROOT}"
[[ $CHECK_ONLY -eq 1 ]] && echo "(check-only mode — no writes)"
echo ""

echo "Skills:"
for skill in "${BUNDLED_SKILLS[@]}"; do
  src="${KIRO}/skills/${skill}/SKILL.md"
  dst="${REPO_ROOT}/skills/${skill}/SKILL.md"
  sync_file "$src" "$dst"
done

# business-logic-tracker has adapters
if [[ -d "${KIRO}/skills/business-logic-tracker/adapters" ]]; then
  for adapter in "${KIRO}/skills/business-logic-tracker/adapters/"*.md; do
    [[ -f "$adapter" ]] || continue
    sync_file "$adapter" "${REPO_ROOT}/skills/business-logic-tracker/adapters/$(basename "$adapter")"
  done
fi

echo ""
echo "Companion steering:"
for steer in "${!COMPANIONS[@]}"; do
  src="${KIRO}/steering/${steer}"
  dst="${COMPANIONS[$steer]}"
  sync_file "$src" "$dst"
done

echo ""
echo "Cross-skill steering:"
for steer in "${CROSS_SKILL[@]}"; do
  src="${KIRO}/steering/${steer}"
  dst="${REPO_ROOT}/steering/${steer}"
  sync_file "$src" "$dst"
done

echo ""
echo "Examples:"
for example in "${!EXAMPLES[@]}"; do
  src="${KIRO}/steering/${example}"
  dst="${EXAMPLES[$example]}"
  sync_file "$src" "$dst"
done

echo ""
if [[ $DRIFT -eq 0 ]]; then
  echo "No drift — repo matches ~/.kiro/."
elif [[ $CHECK_ONLY -eq 1 ]]; then
  echo "Drift detected: $DRIFT file(s). Run without --check to sync."
  exit 2
else
  echo "Synced $DRIFT file(s). Review with: git status"
fi
