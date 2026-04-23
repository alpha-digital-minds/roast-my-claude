#!/usr/bin/env bash
set -euo pipefail

REPO_RAW="https://raw.githubusercontent.com/alpha-digital-minds/roast-my-claude/main/SKILL.md"
SCOPE="${1:-user}"

case "$SCOPE" in
  user)
    DEST="$HOME/.claude/skills/roast"
    ;;
  project)
    DEST=".claude/skills/roast"
    ;;
  -h|--help|help)
    echo "Usage: $0 [user|project]"
    echo "  user    install to ~/.claude/skills/roast (default, available everywhere)"
    echo "  project install to ./.claude/skills/roast (scoped to current repo)"
    exit 0
    ;;
  *)
    echo "Unknown scope: $SCOPE" >&2
    echo "Usage: $0 [user|project]" >&2
    exit 1
    ;;
esac

mkdir -p "$DEST"
curl -fsSL "$REPO_RAW" -o "$DEST/SKILL.md"

echo "Installed /roast to $DEST"
echo "Open Claude Code and run: /roast"
echo ""
echo "If this saved you from another toothless self-review, leave a star:"
echo "  https://github.com/alpha-digital-minds/roast-my-claude"
