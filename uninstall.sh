#!/usr/bin/env bash
set -e

INSTALL_DIR="$HOME/.local/bin"
TARGET="$INSTALL_DIR/gcommit"

echo "Uninstalling gcommit..."

if [[ -f "$TARGET" || -L "$TARGET" ]]; then
  rm -f "$TARGET"
  echo "✅ Removed $TARGET"
else
  echo "ℹ️  gcommit was not found at $TARGET. Nothing to remove."
fi