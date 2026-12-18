#!/usr/bin/env bash
SOURCE="$(cd "$(dirname "$0")" && pwd)/AGENTS.md"

TARGETS=(
  "$HOME/.claude/CLAUDE.md"
  "$HOME/.gemini/GEMINI.md"
  "$HOME/.codex/AGENTS.md"
)

for TARGET in "${TARGETS[@]}"; do
  mkdir -p "$(dirname "$TARGET")"
  ln -sf "$SOURCE" "$TARGET"
  echo "Linked: $TARGET -> $SOURCE"
done
