#!/usr/bin/env bash
set -eu

SOURCE="$(cd "$(dirname "$0")" && pwd)/AGENTS.md"
if [[ ! -f "$SOURCE" ]]; then
  printf 'Rule source does not exist: %s\n' "$SOURCE" >&2
  exit 1
fi

TARGETS=(
  "$HOME/.claude/CLAUDE.md"
  "$HOME/.gemini/GEMINI.md"
  "$HOME/.codex/AGENTS.md"
)

for TARGET in "${TARGETS[@]}"; do
  mkdir -p "$(dirname "$TARGET")"

  if [[ -L "$TARGET" && "$(readlink "$TARGET")" == "$SOURCE" ]]; then
    printf 'Already linked: %s -> %s\n' "$TARGET" "$SOURCE"
    continue
  fi

  BACKUP=
  if [[ -e "$TARGET" || -L "$TARGET" ]]; then
    if [[ ! -f "$TARGET" && ! -L "$TARGET" ]]; then
      printf 'Rule path is not a file or symbolic link: %s\n' "$TARGET" >&2
      exit 1
    fi

    BACKUP="$(mktemp "${TARGET}.backup.XXXXXXXX")"
    if ! mv -f "$TARGET" "$BACKUP"; then
      rm -f "$BACKUP"
      exit 1
    fi
    printf 'Backed up: %s -> %s\n' "$TARGET" "$BACKUP"
  fi

  if ! ln -sn "$SOURCE" "$TARGET"; then
    if [[ -n "$BACKUP" && ! -e "$TARGET" && ! -L "$TARGET" ]]; then
      if mv -n "$BACKUP" "$TARGET" && [[ ! -e "$BACKUP" && ! -L "$BACKUP" ]]; then
        printf 'Restored: %s\n' "$TARGET"
      else
        printf 'Could not restore %s. The backup is at %s.\n' "$TARGET" "$BACKUP" >&2
      fi
    fi
    exit 1
  fi

  printf 'Linked: %s -> %s\n' "$TARGET" "$SOURCE"
done
