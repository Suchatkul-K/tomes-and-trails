#!/usr/bin/env bash
# install-9arm-skill.sh — fetch a 9arm-skills SKILL.md from upstream
# Usage: bin/install-9arm-skill.sh <skill-name>
#
# Skills available: debug-mantra, post-mortem, scrutinize, management-talk
#
# Why fetch instead of bundle: upstream (thananon/9arm-skills) does not
# specify a license. To avoid redistributing un-licensed content, this
# script downloads directly from the upstream public repository at
# install time.

set -euo pipefail

SKILL="${1:-}"
PINNED_HASH="aa1fc303b274ed06c32d405ba5a6db00ded6e5663"
UPSTREAM_REPO="thananon/9arm-skills"
KIRO_SKILLS="${HOME}/.kiro/skills"

# Map skill name -> upstream path category
case "$SKILL" in
  debug-mantra|post-mortem|scrutinize)
    CATEGORY="engineering"
    ;;
  management-talk)
    CATEGORY="productivity"
    ;;
  "")
    echo "Usage: $0 <skill-name>"
    echo "Available: debug-mantra, post-mortem, scrutinize, management-talk"
    exit 1
    ;;
  *)
    echo "Unknown 9arm skill: $SKILL"
    echo "Available: debug-mantra, post-mortem, scrutinize, management-talk"
    exit 1
    ;;
esac

URL="https://raw.githubusercontent.com/${UPSTREAM_REPO}/${PINNED_HASH}/skills/${CATEGORY}/${SKILL}/SKILL.md"
DEST_DIR="${KIRO_SKILLS}/${SKILL}"
DEST_FILE="${DEST_DIR}/SKILL.md"

echo "Fetching ${SKILL} from ${UPSTREAM_REPO}@${PINNED_HASH:0:7}"
mkdir -p "${DEST_DIR}"

if curl -fsSL -o "${DEST_FILE}" "${URL}"; then
  LINES=$(wc -l < "${DEST_FILE}")
  echo "Installed: ${DEST_FILE} (${LINES} lines)"
  echo "Source:    ${URL}"
else
  echo "Fetch failed. Check network connectivity and upstream availability."
  exit 1
fi

echo ""
echo "Done. To update later, re-run with the latest pinned hash from"
echo "https://github.com/${UPSTREAM_REPO}/commits/main"
