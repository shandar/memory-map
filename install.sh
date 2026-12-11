#!/bin/bash
# memory-map: local installer for Claude Code setups without the plugin system.
# Installs from the checkout this script lives in, so what you read is what you get.
# https://github.com/shandar/memory-map
#
# Usage (from a clone):  bash install.sh

set -euo pipefail

CLAUDE_DIR="${HOME}/.claude"
SKILLS_DIR="${CLAUDE_DIR}/skills"
MEMORY_DIR="${HOME}/.memory-map"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC_DIR="${SCRIPT_DIR}/plugins/memory-map/skills"
STAMP="$(date +%Y%m%d-%H%M%S)"
SKILLS=(memory-map memory-recall memory-prune)

echo "──────────────────────────────────────────"
echo "  memory-map installer"
echo "  v0.2.6 · MIT · Affordance Design Studio"
echo "──────────────────────────────────────────"
echo ""

# Check the source before touching anything in ~/.claude
for skill in "${SKILLS[@]}"; do
  if [ ! -f "${SRC_DIR}/${skill}/SKILL.md" ]; then
    echo "✗ ${SRC_DIR}/${skill}/SKILL.md not found."
    echo "  Run this script from a full clone of the memory-map repo:"
    echo "    git clone https://github.com/shandar/memory-map.git && cd memory-map && bash install.sh"
    exit 1
  fi
done

mkdir -p "${SKILLS_DIR}"
echo "✓ Skills directory ready: ${SKILLS_DIR}"
echo ""
echo "→ Installing skills from ${SRC_DIR}"
for skill in "${SKILLS[@]}"; do
  if [ -e "${SKILLS_DIR}/${skill}" ]; then
    # Keep the old copy outside the skills folder so it never loads next to the new one
    mkdir -p "${MEMORY_DIR}/skill-backups"
    mv "${SKILLS_DIR}/${skill}" "${MEMORY_DIR}/skill-backups/${skill}-${STAMP}"
    echo "  ⚠  ${skill} already existed, moved to ${MEMORY_DIR}/skill-backups/${skill}-${STAMP}"
  fi
  cp -R "${SRC_DIR}/${skill}" "${SKILLS_DIR}/${skill}"
  echo "  ✓ Installed ${skill}"
done

# Set up the memory file. Since 0.2.2 it lives in ~/.memory-map, outside ~/.claude.
mkdir -p "${MEMORY_DIR}/backups"
if [ -f "${MEMORY_DIR}/memory.md" ]; then
  echo "  ✓ Memory file already in place: ${MEMORY_DIR}/memory.md"
elif [ -f "${CLAUDE_DIR}/memory.md" ]; then
  cp "${CLAUDE_DIR}/memory.md" "${MEMORY_DIR}/memory.md"
  echo "  ✓ Copied ${CLAUDE_DIR}/memory.md to ${MEMORY_DIR}/memory.md (original left in place)"
else
  cat > "${MEMORY_DIR}/memory.md" << 'EOF'
# Claude Memory Map
Last updated: never

(No entries yet. Use the memory-map skill at the close of any productive session
to start tracking project context across conversations.)
EOF
  echo "  ✓ Initialised ${MEMORY_DIR}/memory.md"
fi

echo ""
echo "──────────────────────────────────────────"
echo "  ✓ memory-map installed"
echo "──────────────────────────────────────────"
echo ""
echo "Next steps:"
echo "  1. Restart Claude Code to load the new skills"
echo "  2. Try: 'what do you remember about my projects?'"
echo "  3. At session close: 'save this conversation'"
echo ""
echo "Replaced skill folders, if any, are in ${MEMORY_DIR}/skill-backups/."
echo "Older installers left memory-*.backup-* folders in ${SKILLS_DIR}; delete"
echo "those so the old skills do not load alongside the new ones."
echo ""
echo "Memory store: ${MEMORY_DIR}/memory.md"
echo "Skills: ${SKILLS_DIR}/{memory-map,memory-recall,memory-prune}"
echo ""
