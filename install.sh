#!/bin/bash
# Installs ai for the current user. Safe to run again; replaced files are kept as *.bak.
set -e
here="$(cd "$(dirname "$0")" && pwd)"
conf="$HOME/.config/ai-shell"
mkdir -p "$HOME/.local/bin" "$conf"
put() { if [ -e "$2" ] && ! cmp -s "$1" "$2"; then cp -p "$2" "$2.bak"; fi; cp "$1" "$2"; }
put "$here/ai" "$HOME/.local/bin/ai"; chmod +x "$HOME/.local/bin/ai"
put "$here/config/prompt.md" "$conf/prompt.md"
put "$here/config/settings.json" "$conf/settings.json"
if ! grep -qs '_ai_line' "$HOME/.bash_aliases"; then
  { echo; cat "$here/ai.bash"; } >> "$HOME/.bash_aliases"
fi
command -v claude >/dev/null || echo "Claude Code is not on PATH: install it and sign in first."
echo "Installed. Open a new terminal, type a request and press Alt+A."
