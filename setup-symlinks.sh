#!/usr/bin/env sh
set -eu

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

symlink() {
  src="$1"
  dest="$2"

  if [ ! -e "$src" ]; then
    echo "Error: source not found: $src" >&2
    exit 1
  fi

  mkdir -p "$(dirname "$dest")"

  # Refuse to replace a real directory; allow replacing files and symlinks
  if [ -d "$dest" ] && [ ! -L "$dest" ]; then
    echo "Error: $dest is a real directory — remove it manually before running setup." >&2
    exit 1
  fi

  rm -f "$dest"
  ln -s "$src" "$dest"
  echo "Linked: $src → $dest"
}

symlink "$SCRIPT_DIR/CLAUDE.md"                      "$HOME/.claude/CLAUDE.md"
symlink "$SCRIPT_DIR/commands/constraints.md"         "$HOME/.claude/commands/constraints.md"
symlink "$SCRIPT_DIR/modules"                         "$HOME/.claude/modules"
symlink "$SCRIPT_DIR/templates"                       "$HOME/.claude/templates"

echo "Setup complete. Start a new Claude Code session to pick up the updated guidance."
