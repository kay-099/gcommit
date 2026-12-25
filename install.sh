#!/usr/bin/env bash
set -e

REPO_RAW_URL="https://raw.githubusercontent.com/kay-099/gcommit/refs/heads/main/install.sh"
INSTALL_DIR="$HOME/.local/bin"
TARGET="$INSTALL_DIR/gcommit"

echo "Installing gcommit to $INSTALL_DIR..."

# 1. Ensure ~/.local/bin exists
mkdir -p "$INSTALL_DIR"

# 2. Copy locally if run from a cloned repo; otherwise download via curl/wget
if [[ -f "./gcommit" ]]; then
  cp "./gcommit" "$TARGET"
elif command -v curl >/dev/null 2>&1; then
  curl -fsSL "$REPO_RAW_URL" -o "$TARGET"
elif command -v wget >/dev/null 2>&1; then
  wget -qO "$TARGET" "$REPO_RAW_URL"
else
  echo "❌ Error: Neither curl nor wget is installed, and ./gcommit was not found."
  exit 1
fi

# 3. Make executable
chmod +x "$TARGET"
echo "✅ Installed gcommit to $TARGET"

# 4. Check if ~/.local/bin is in PATH
case ":$PATH:" in
  *":$INSTALL_DIR:"*)
    echo "🚀 Ready! Run 'gcommit' inside any Git repository."
    ;;
  *)
    echo ""
    echo "⚠️  $INSTALL_DIR is not in your PATH yet."
    echo "Add this line to your ~/.bashrc or ~/.zshrc and restart your terminal:"
    echo ""
    echo '  export PATH="$HOME/.local/bin:$PATH"'
    echo ""
    ;;
esac