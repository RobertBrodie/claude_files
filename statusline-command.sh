#!/usr/bin/env bash
# statusline-command.sh
# Renders a Claude Code status line modelled on the Oh My Zsh bira theme.
# Bira customisation in ~/.zshrc removes @hostname, leaving username only.
#
# Output format:
#   <bold-green user> <bold-blue ~/path> <yellow ‹branch[●]›> <cyan ctx%> <dim tokens>

set -euo pipefail

input=$(cat)
current_dir=$(printf '%s' "$input" | jq -r '.workspace.current_dir')

# Substitute $HOME with ~ for display, matching bira's %~ behaviour
home_dir="$HOME"
case "$current_dir" in
    "$home_dir"*)
        dir_display="~${current_dir#"$home_dir"}"
        ;;
    *)
        dir_display="$current_dir"
        ;;
esac

user=$(whoami)

# Git branch and dirty indicator — skip all optional locks to avoid contention
git_info=""
if cd "$current_dir" 2>/dev/null && git rev-parse --git-dir > /dev/null 2>&1; then
    branch=$(
        git -c core.useBuiltinFSMonitor=false symbolic-ref --short HEAD 2>/dev/null \
        || git -c core.useBuiltinFSMonitor=false rev-parse --short HEAD 2>/dev/null \
        || true
    )
    if [ -n "$branch" ]; then
        if ! git -c core.useBuiltinFSMonitor=false diff --quiet 2>/dev/null \
           || ! git -c core.useBuiltinFSMonitor=false diff --cached --quiet 2>/dev/null; then
            # Dirty indicator matches bira: red ● inside yellow delimiters
            dirty=$'\033[0;31m'"●"$'\033[0;33m'
        else
            dirty=""
        fi
        git_info=$(printf '\033[0;33m‹%s%s›\033[0m ' "$branch" "$dirty")
    fi
fi

# Context window usage — present only after the first API response
ctx_info=""
used_pct=$(printf '%s' "$input" | jq -r '.context_window.used_percentage // empty')
if [ -n "$used_pct" ]; then
    used_pct_int=$(printf '%.0f' "$used_pct")
    ctx_info=$(printf '\033[0;36mctx:%s%%\033[0m' "$used_pct_int")
fi

# Token counts from the last API call — present only after the first API response
token_info=""
current_usage=$(printf '%s' "$input" | jq -r '.context_window.current_usage // empty')
if [ -n "$current_usage" ]; then
    in_tok=$(printf '%s' "$input"  | jq -r '.context_window.current_usage.input_tokens')
    out_tok=$(printf '%s' "$input" | jq -r '.context_window.current_usage.output_tokens')
    cache_write=$(printf '%s' "$input" | jq -r '.context_window.current_usage.cache_creation_input_tokens')
    cache_read=$(printf '%s' "$input"  | jq -r '.context_window.current_usage.cache_read_input_tokens')
    token_info=$(printf '\033[2min:%s out:%s cw:%s cr:%s\033[0m' \
        "$in_tok" "$out_tok" "$cache_write" "$cache_read")
fi

# Bira: bold green username (no @host per ~/.zshrc customisation),
#        bold blue current directory, yellow git info,
#        cyan context percentage, dimmed token counts
line=$(printf '\033[1;32m%s\033[0m \033[1;34m%s\033[0m %s' \
    "$user" \
    "$dir_display" \
    "$git_info")
[ -n "$ctx_info"   ] && line="$line $ctx_info"
[ -n "$token_info" ] && line="$line $token_info"
printf '%s' "$line"
