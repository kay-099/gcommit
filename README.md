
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
