#!/usr/bin/env bash
# Validate every skill in skills/ has a well-formed SKILL.md.
# Usage: ./scripts/validate.sh        # validate
#        ./scripts/validate.sh --list # list skills only

set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SKILLS_DIR="$ROOT/skills"

if [ ! -d "$SKILLS_DIR" ]; then
  echo "Error: $SKILLS_DIR does not exist" >&2
  exit 1
fi

LIST_ONLY=false
if [ "${1:-}" = "--list" ]; then
  LIST_ONLY=true
fi

ERRORS=0
COUNT=0

for skill_dir in "$SKILLS_DIR"/*/; do
  [ -d "$skill_dir" ] || continue
  skill_name=$(basename "$skill_dir")
  COUNT=$((COUNT + 1))

  if [ "$LIST_ONLY" = true ]; then
    echo "$skill_name"
    continue
  fi

  skill_file="$skill_dir/SKILL.md"
  if [ ! -f "$skill_file" ]; then
    echo "FAIL $skill_name: missing SKILL.md"
    ERRORS=$((ERRORS + 1))
    continue
  fi

  # Extract frontmatter (lines between the first two `---` markers).
  frontmatter=$(awk '/^---$/{c++; next} c==1' "$skill_file")

  if [ -z "$frontmatter" ]; then
    echo "FAIL $skill_name: missing or empty YAML frontmatter"
    ERRORS=$((ERRORS + 1))
    continue
  fi

  fm_name=$(echo "$frontmatter" | awk -F': *' '/^name:/ {print $2; exit}')
  fm_desc=$(echo "$frontmatter" | awk -F': *' '/^description:/ {sub(/^description: */,""); print; exit}')

  if [ -z "$fm_name" ]; then
    echo "FAIL $skill_name: frontmatter missing 'name'"
    ERRORS=$((ERRORS + 1))
    continue
  fi

  if [ "$fm_name" != "$skill_name" ]; then
    echo "FAIL $skill_name: frontmatter name '$fm_name' does not match directory name"
    ERRORS=$((ERRORS + 1))
    continue
  fi

  if [ -z "$fm_desc" ]; then
    echo "FAIL $skill_name: frontmatter missing 'description'"
    ERRORS=$((ERRORS + 1))
    continue
  fi

  # Soft warning: SKILL.md should be agent-agnostic. Hard rule: don't say it ONLY works in Claude.
  if grep -qiE 'only (works|supported) (in|on|with|for) claude' "$skill_file"; then
    echo "FAIL $skill_name: SKILL.md claims to work only in Claude — skills should be agent-agnostic"
    ERRORS=$((ERRORS + 1))
    continue
  fi

  # Soft length warning at 200 lines.
  lines=$(wc -l < "$skill_file")
  if [ "$lines" -gt 200 ]; then
    echo "WARN $skill_name: SKILL.md is $lines lines (recommended max 200; consider moving content to guides/)"
  fi

  echo "OK   $skill_name"
done

if [ "$LIST_ONLY" = true ]; then
  exit 0
fi

echo ""
echo "Validated $COUNT skill(s), $ERRORS error(s)"
[ "$ERRORS" -eq 0 ]
