#!/usr/bin/env bash
# Scaffold a new skill from templates/.
# Usage: ./scripts/new-skill.sh <skill-name> "<description>"

set -euo pipefail

if [ "$#" -lt 2 ]; then
  echo "Usage: $0 <skill-name> \"<description>\"" >&2
  exit 1
fi

SKILL="$1"
DESC="$2"

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SKILL_DIR="$ROOT/skills/$SKILL"
GUIDE="$ROOT/guides/$SKILL.md"

if [ -d "$SKILL_DIR" ]; then
  echo "Error: skills/$SKILL already exists" >&2
  exit 1
fi

# Validate skill name: lowercase letters, digits, hyphens only.
if ! echo "$SKILL" | grep -qE '^[a-z][a-z0-9-]*$'; then
  echo "Error: skill name must be kebab-case (lowercase letters, digits, hyphens; must start with a letter)" >&2
  exit 1
fi

mkdir -p "$SKILL_DIR"

# Render templates with name + description substitution.
sed -e "s|__SKILL_NAME__|$SKILL|g" \
    -e "s|__DESCRIPTION__|$DESC|g" \
    "$ROOT/templates/SKILL.template.md" > "$SKILL_DIR/SKILL.md"

sed -e "s|__SKILL_NAME__|$SKILL|g" \
    "$ROOT/templates/README.template.md" > "$SKILL_DIR/README.md"

sed -e "s|__SKILL_NAME__|$SKILL|g" \
    "$ROOT/templates/guide.template.md" > "$GUIDE"

echo "Scaffolded:"
echo "  $SKILL_DIR/SKILL.md"
echo "  $SKILL_DIR/README.md"
echo "  $GUIDE"
echo ""
echo "Next steps:"
echo "  1. Edit the three files above."
echo "  2. Run: make validate"
echo "  3. Run: make sync SKILL=$SKILL  (to test live in Claude Code)"
echo "  4. Add a row to README.md and an entry to CHANGELOG.md, then commit."
