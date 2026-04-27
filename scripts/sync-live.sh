#!/usr/bin/env bash
# Copy a skill from this repo into ~/.agents/skills/ so the live agent
# (via the existing ~/.claude/skills/<name> symlink) picks it up.
#
# Usage: ./scripts/sync-live.sh <skill-name>

set -euo pipefail

if [ "$#" -lt 1 ]; then
  echo "Usage: $0 <skill-name>" >&2
  exit 1
fi

SKILL="$1"
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SRC="$ROOT/skills/$SKILL"
DEST="$HOME/.agents/skills/$SKILL"

if [ ! -d "$SRC" ]; then
  echo "Error: $SRC does not exist" >&2
  exit 1
fi

mkdir -p "$DEST"
cp -f "$SRC/SKILL.md" "$DEST/SKILL.md"

echo "Synced $SRC/SKILL.md → $DEST/SKILL.md"

# If the symlink in ~/.claude/skills/ doesn't exist, create it so Claude Code picks the skill up.
CLAUDE_LINK="$HOME/.claude/skills/$SKILL"
if [ ! -e "$CLAUDE_LINK" ]; then
  mkdir -p "$HOME/.claude/skills"
  ln -s "../../.agents/skills/$SKILL" "$CLAUDE_LINK"
  echo "Created symlink $CLAUDE_LINK → ../../.agents/skills/$SKILL"
fi

echo ""
echo "Note: skill changes may require a fresh Claude Code session to take effect."
