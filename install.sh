#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_PLUGINS_DIR="$SCRIPT_DIR/plugins"
TARGET_PLUGINS_DIR="${HOME}/.gemini/config/plugins"

if [ ! -d "$SOURCE_PLUGINS_DIR" ]; then
  echo "Khong tim thay thu muc plugins tai: $SOURCE_PLUGINS_DIR" >&2
  exit 1
fi

mkdir -p "$TARGET_PLUGINS_DIR"

if [ "$#" -gt 0 ]; then
  PLUGINS=("$@")
else
  PLUGINS=()
  for dir in "$SOURCE_PLUGINS_DIR"/*/; do
    [ -d "$dir" ] && PLUGINS+=("$(basename "$dir")")
  done
fi

for name in "${PLUGINS[@]}"; do
  src="$SOURCE_PLUGINS_DIR/$name"
  if [ ! -d "$src" ]; then
    echo "Khong tim thay plugin '$name' trong $SOURCE_PLUGINS_DIR" >&2
    exit 1
  fi
  dest="$TARGET_PLUGINS_DIR/$name"
  rm -rf "$dest"
  cp -R "$src" "$dest"
  echo "[OK] Da cai plugin '$name' -> $dest"
done

echo ""
echo "Hoan tat! Antigravity se tu dong nhan dien cac plugin trong $TARGET_PLUGINS_DIR."
echo "Luu y: Khong nen bat song song 'agent-skills' va 'superpowers' cung luc."
