
## `gcommit` — Interactive Layer-Based Git Commit CLI

`gcommit` is a lightweight Bash utility designed to enforce clean, atomic commits across Clean Architecture layers (`Domain` → `Data` → `Presentation`) using the **Conventional Commits** specification.

---
### Overview
Instead of manually running separate staging commands and typing repetitive commit prefixes, `gcommit` guides you through a fast, interactive workflow:
1. **Repository Check & Status:** Verifies you are inside a valid Git repository and prints a compact `git status -s` overview.
2. **Selective Staging:** Prompts for specific files or directories to stage (supporting terminal `Tab` autocomplete) and displays a preview of staged changes so unrelated layers don't bleed into the commit.
3. **Commit Type & Layer Scoping:** Provides quick numeric shortcuts to select the commit type (`feat`, `fix`, `refactor`, `chore`) and architectural scope (`domain`, `data`, `presentation`, `core`, or unscoped).
4. **Automatic Rollback Safety:** If the commit description is left blank or aborted, the script automatically unstages any staged files (`git restore --staged .`) to leave your working tree clean.

---
### Usage

Run `gcommit` from the root of any Git repository:
```bash
gcommit
```

You will be meet with the following, section by section:
```bash
=== Current Git Status ===
 M lib/domain/entities/category.dart
 M lib/data/repositories/category_repository_impl.dart
==========================
📁 Files/folders to stage (e.g., lib/data/): lib/domain/

=== Staged Changes ===
M  lib/domain/entities/category.dart
M lib/data/repositories/category_repository_impl.dart
======================

🏷️  Select commit type:
  1) feat      (New feature)
  2) fix       (Bug fix)
  3) refactor  (Code restructuring)
  4) chore     (Build, deps, generated files)
Choice [1-4, default=1]: 1

🧱 Select layer:
  1) domain
  2) data
  3) presentation
  4) core
  5) none (skip layer scope)
Choice [1-5]: 1

💬 Message -> feat(domain): add Category entity
✅ Committed: "feat(domain): add Category entity"

```

The tool standardizes commit messages into the following structure:
``` text
<type>(<layer>): <description>
```

- **Example (Scoped):** `feat(data): add Categories Drift table and DAO`
- **Example (Unscoped):** `chore: update dependencies`

---
### Installation & Setup

#### Prerequisites
* **OS:** Linux or macOS (or Windows via WSL / Git Bash)
* **Tools:** `bash` (v4+) and `git` (v2.23+ for `git restore`)

#### Create a Local Binary Directory and Executable File

**Ensure `~/.local/bin` exists so you can store user-level CLI scripts:**
```bash
mkdir -p ~/.local/bin
```

**Create `~/.local/bin/gcommit` and past the bash script below:**
```bash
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

if [[ -z "\$FILES_TO_ADD" ]]; then
  echo "❌ No files entered. Aborting."
  exit 1
fi

git add \$FILES_TO_ADD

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

case "\$TYPE_CHOICE" in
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

case "\$LAYER_CHOICE" in
  1) PREFIX="\${TYPE}(domain): " ;;
  2) PREFIX="\${TYPE}(data): " ;;
  3) PREFIX="\${TYPE}(presentation): " ;;
  4) PREFIX="\${TYPE}(core): " ;;
  *) PREFIX="\${TYPE}: " ;;
esac

# 4. Ask for the short commit description
echo ""
read -p "💬 Message -> \${PREFIX}" COMMIT_DESC

if [[ -z "\$COMMIT_DESC" ]]; then
  echo "⚠️ Empty commit message. Unstaging files and aborting..."
  git restore --staged .
  exit 1
fi

FULL_MSG="PREFIX{COMMIT_DESC}"

# 5. Commit
git commit -m "\$FULL_MSG"
echo "✅ Committed: \"\$FULL_MSG\""

```

**Make it executable:**
 ```bash
 chmod +x ~/.local/bin/gcommit
 ```

#### Verify Installation
Confirm that your shell resolves `gcommit` globally:
```bash
which gcommit
```

#### Ensure Your Terminal Finds gcommit

Once `~/.local/bin` exists, check if you can run `gcommit` from any folder. If your terminal says `gcommit: command not found`, add `~/.local/bin` to your shell's PATH:

**For Bash**
```bash
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc
source ~/.bashrc
```

**For Zsh** 
```bash
echo 'export PATH="HOME/.local/bin:PATH"' >> ~/.zshrc 
source ~/.zshrc
```

---
