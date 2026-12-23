#!/usr/bin/env bash
set -e

if ! git rev-parse --is-inside-work-tree > /dev/null 2>&1; then
  echo "❌ Error: Not inside a Git repository."
  exit 1
fi

echo "=== Current Git Status ==="
git status -s
echo "=========================="

# 1. Stage files/folders (with Tab autocomplete)
read -e -p "📁 Files/folders to stage (e.g., lib/data/): " FILES_TO_ADD

if [[ -z "$FILES_TO_ADD" ]]; then
  echo "❌ No files entered. Aborting."
  exit 1
fi

git add $FILES_TO_ADD

echo ""
echo "=== Staged Changes ==="
git status -s
echo "======================"

# 2. Pick commit type
echo ""
echo "🏷️  Select commit type:"
echo "  1) feat      (New feature)"
echo "  2) fix       (Bug fix)"
echo "  3) refactor  (Code restructuring)"
echo "  4) chore     (Build, deps, generated files)"
read -p "Choice [1-4, default=1]: " TYPE_CHOICE

case "$TYPE_CHOICE" in
  2) TYPE="fix" ;;
  3) TYPE="refactor" ;;
  4) TYPE="chore" ;;
  *) TYPE="feat" ;;
esac

# 3. Pick architectural layer
echo ""
echo "🧱 Select layer:"
echo "  1) domain"
echo "  2) data"
echo "  3) presentation"
echo "  4) core"
echo "  5) none (skip layer scope)"
read -p "Choice [1-5]: " LAYER_CHOICE

case "$LAYER_CHOICE" in
  1) PREFIX="${TYPE}(domain): " ;;
  2) PREFIX="${TYPE}(data): " ;;
  3) PREFIX="${TYPE}(presentation): " ;;
  4) PREFIX="${TYPE}(core): " ;;
  *) PREFIX="${TYPE}: " ;;
esac

# 4. Ask for the short commit description
echo ""
read -p "💬 Message -> ${PREFIX}" COMMIT_DESC

if [[ -z "$COMMIT_DESC" ]]; then
  echo "⚠️ Empty commit message. Unstaging files and aborting..."
  git restore --staged .
  exit 1
fi

FULL_MSG="${PREFIX}${COMMIT_DESC}"

# 5. Commit
git commit -m "$FULL_MSG"
echo "✅ Committed: \"$FULL_MSG\""
