#!/usr/bin/env bash
set -e

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_DIR="$HOME/.claude"

mkdir -p "$CLAUDE_DIR/skills"

link() {
  local src="$1" dst="$2"
  if [ -e "$dst" ] && [ ! -L "$dst" ]; then
    echo "  backing up $dst → $dst.bak"
    mv "$dst" "$dst.bak"
  fi
  ln -sf "$src" "$dst"
  echo "  linked $dst → $src"
}

# The global CLAUDE.md is not managed here; it lives in my private dotfiles repo.
echo "Linking skills into $CLAUDE_DIR/skills..."

for skill in "$REPO/skills"/*; do
  [ -e "$skill" ] && link "$skill" "$CLAUDE_DIR/skills/$(basename "$skill")"
done

echo "Done."
