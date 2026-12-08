#!/usr/bin/env bash
set -e

TARGET_DIR="$HOME/.gemini/config/skills"
mkdir -p "$TARGET_DIR"

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
for skill in "$SCRIPT_DIR"/skills/*; do
  name="$(basename "$skill")"
  rm -rf "$TARGET_DIR/$name"
  cp -R "$skill" "$TARGET_DIR/$name"
  echo "Installed skill: $name -> $TARGET_DIR/$name"
done

echo ""
echo "Done! All 5 Antigravity Video Studio skills are installed for macOS."
