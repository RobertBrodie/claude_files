#!/usr/bin/env bash
# setup-symlinks.sh — Deploy claude_files configuration to ~/.claude
#
# Move-in setup (fresh container or VM):
#   git clone <repo-url> ~/projects/claude_files
#   chmod +x ~/projects/claude_files/setup-symlinks.sh
#   ~/projects/claude_files/setup-symlinks.sh
#
# Re-running is safe on an already-configured machine with one exception:
#   ~/.claude/commands/ must be a symlink (not a real directory) for the
#   commands symlink to be created. If it is a real directory, remove it
#   first: rm -rf ~/.claude/commands
#
# After setup, add the following to ~/.claude/settings.json manually if
# you want to suppress the dangerous-mode permission prompt:
#   "skipDangerousModePermissionPrompt": true

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_DIR="$HOME/.claude"

# ---------------------------------------------------------------------------
# symlink <source> <destination>
#   Creates a symlink from source to destination.
#   Replaces existing symlinks and files; refuses to replace real directories.
# ---------------------------------------------------------------------------
symlink() {
    local src="$1" dest="$2"

    if [[ ! -e "$src" ]]; then
        echo "Error: source not found: $src" >&2
        exit 1
    fi

    mkdir -p "$(dirname "$dest")"

    if [[ -d "$dest" && ! -L "$dest" ]]; then
        echo "Error: $dest is a real directory." >&2
        echo "       Remove it manually before running setup: rm -rf \"$dest\"" >&2
        exit 1
    fi

    rm -f "$dest"
    ln -s "$src" "$dest"
    echo "  Linked: $src"
    echo "       -> $dest"
}

echo "Deploying claude_files configuration..."
echo ""

# Core symlinks
symlink "$SCRIPT_DIR/CLAUDE.md"              "$CLAUDE_DIR/CLAUDE.md"
symlink "$SCRIPT_DIR/modules"                "$CLAUDE_DIR/modules"
symlink "$SCRIPT_DIR/templates"              "$CLAUDE_DIR/templates"
symlink "$SCRIPT_DIR/commands"               "$CLAUDE_DIR/commands"
symlink "$SCRIPT_DIR/statusline-command.sh"  "$CLAUDE_DIR/statusline-command.sh"

echo ""

# Generate settings.json from template — skip if a non-symlink file already exists
settings_dest="$CLAUDE_DIR/settings.json"
settings_template="$SCRIPT_DIR/settings.json.template"

if [[ -f "$settings_dest" && ! -L "$settings_dest" ]]; then
    echo "  Skipped: $settings_dest already exists (delete to regenerate)."
else
    sed "s|__CLAUDE_DIR__|$CLAUDE_DIR|g" "$settings_template" > "$settings_dest"
    echo "  Generated: $settings_dest"
fi

echo ""
echo "Setup complete."
echo ""
echo "Post-setup manual step (optional):"
echo "  To suppress the dangerous-mode permission prompt, add the following"
echo "  to $settings_dest:"
echo '    "skipDangerousModePermissionPrompt": true'
echo ""
echo "Start a new Claude Code session to pick up the updated configuration."
