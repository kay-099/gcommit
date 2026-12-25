# gcommit — Interactive Layer-Based Git Commit CLI
  
`gcommit` is a lightweight Bash utility designed to enforce clean, atomic commits across Clean Architecture layers (**Domain → Data → Presentation**) using the [Conventional Commits](https://www.conventionalcommits.org/) specification.
  
---
### Overview
Instead of manually running separate staging commands and typing repetitive commit prefixes, `gcommit` guides you through a fast, interactive workflow:
1. **Repository Check & Status:** Verifies you are inside a valid Git repository and prints a compact `git status -s` overview.
2. **Selective Staging:** Prompts for specific files or directories to stage (supporting terminal `Tab` autocomplete) and displays a preview of staged changes so unrelated layers don't bleed into the commit.
3. **Commit Type & Layer Scoping:** Provides quick numeric shortcuts to select the commit type (`feat`, `fix`, `refactor`, `chore`) and architectural scope (`domain`, `data`, `presentation`, `core`, or unscoped).
4. **Automatic Rollback Safety:** If the commit description is left blank or aborted, the script automatically unstages any staged files (`git restore --staged .`) to leave your working tree clean.
  
---
## Features

- **Repository Check & Status** — Verifies you are inside a valid Git repository and displays a compact `git status -s` overview.
- **Selective Staging with Tab Autocomplete** — Stage specific files or directories (space-separated) with full terminal Tab autocomplete so unrelated layers don't bleed into the commit.
- **Keyboard Navigation** — Navigate commit types and architectural layers with `↑` / `↓` arrow keys and `Enter` (`q` or `Esc` to quit safely).
- **Multi-Layer Scoping** — Toggle one or more layers (`domain`, `data`, `presentation`, `core`) with `Space`, or select `none (unscoped)`. Multi-layer selections format automatically as `feat(domain,data): <description>`.
- **Backtracking** — Press `←` or `b` in any menu to step back (or type `:back` at the message prompt). Stepping back from the type menu automatically unstages your files so you can re-stage cleanly.
- **Full Line Editing** — Commit message prompts use GNU Readline (`read -e`), so `←` / `→` arrows, word jumping (`Alt+B` / `Alt+F`), and editing shortcuts (`Ctrl+A`, `Ctrl+E`, `Ctrl+W`, `Ctrl+K`) work naturally.
- **Multiple Commits Per Run** — After each commit, `gcommit` checks for remaining uncommitted changes and lets you continue committing in the same session without re-running the command.
- **Automatic Rollback & Resilient Error Handling** — Invalid paths or failed `git` commands return you to the prompt instead of crashing. Leaving the message blank or pressing `Ctrl+C` automatically unstages files staged during that step and restores your terminal state.

---
## Installation
  
#### Prerequisites
  
- **OS:** Linux or macOS (or Windows via WSL / Git Bash)
- **Tools:** `bash` (v4+) and `git` (v2.23+ for `git restore`)
  
#### Option 1: One-Line Install (Recommended)
```bash
curl -fsSL [https://raw.githubusercontent.com/](https://raw.githubusercontent.com/)<YOUR_USER>/<YOUR_REPO>/main/install.sh | bash
```
  
#### Option 2: Clone & Install Locally
```Bash
git clone [https://github.com/](https://github.com/)kay-099/gcommit.git
cd gcommit
./install.sh
```

#### Option 3: Manual Download
```shell
mkdir -p ~/.local/bin
curl -fsSL [https://raw.githubusercontent.com/](https://raw.githubusercontent.com/)kay-099/gcommit/refs/heads/main/gcommit.sh -o ~/.local/bin/gcommit
chmod +x ~/.local/bin/gcommit
```

## Verify Installation

Confirm your shell resolves `gcommit` globally:
```shell
which gcommit
```

If nothing is printed, add `~/.local/bin` to your `PATH` and reload your shell:

**Bash (`~/.bashrc`)**
```shell
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc
source ~/.bashrc
```

**Zsh (`~/.zshrc`)**
```shell
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.zshrc
source ~/.zshrc
```


Updating: Re-run the one-line install command anytime to overwrite ~/.local/bin/gcommit with the latest version.

## Usage

Run gcommit from the root of any Git repository:
```bash
gcommit
```

**Example Session**
```bash

=== Current Git Status ===
 M lib/domain/entities/category.dart
 M lib/data/repositories/category_repository_impl.dart
==========================
Tip: Enter multiple paths separated by spaces (Tab autocomplete enabled). Type 'q' to quit.
📁 Files/folders to stage: lib/domain/

=== Staged Changes ===
M  lib/domain/entities/category.dart
 M lib/data/repositories/category_repository_impl.dart
======================

🏷️  Select commit type:
  (↑/↓ move, Enter select, ←/b back, q quit)
  ▸ feat      (New feature)
    fix       (Bug fix)
    refactor  (Code restructuring)
    chore     (Build, deps, generated files)
    docs      (Documentation)
    test      (Tests)

🧱 Select architectural layer(s):
  (↑/↓ move, Space toggle, Enter confirm, ←/b back, q quit)
  ▸ [x] domain
    [ ] data
    [ ] presentation
    [ ] core
    [ ] none (unscoped)

Tip: Leave blank to unstage and abort, or type ':back' to change type/layer.
💬 Message -> feat(domain): add Category entity
✅ Committed: "feat(domain): add Category entity"

🔁 Remaining changes detected. Create another commit? [Y/n]:
```

## Commit Message Format
```Plaintext
<type>(<layer>): <description>
```

**Format	Example:**
```
Single layer	feat(data): add Categories Drift table and DAO
Multiple layers	refactor(domain,data): update repository contract
Unscoped	chore: update dependencies
```

## Keyboard Controls

| Context        | Key / Input     | Action                                     |
| -------------- | --------------- | ------------------------------------------ |
| Menus          | `↑` / `↓`       | Move cursor                                |
| Layer menu     | `Space`         | Toggle layer selection                     |
| Menus          | `Enter`         | Confirm selection                          |
| Menus          | `←` or `b`      | Go back to previous step                   |
| Menus          | `q` or `Esc`    | Quit and unstage current step's files      |
| Message prompt | `←` / `→`       | Move cursor to edit text                   |
| Message prompt | `:back`         | Return to layer selection                  |
| Message prompt | Empty (`Enter`) | Unstage files and return to staging        |
| Anywhere       | `Ctrl + c`      | Abort safely, unstage and restore terminal |

## Release Notes

### v2.0
- Added arrow-key navigation across interactive type and layer menus.
- Added backtracking (`←` / `b` in menus, `:back` at the message prompt).
- Added multi-layer scoping via Spacebar checkboxes (`feat(domain,data): ...`).
- Added multi-commit session loop to commit remaining changes without re-running `gcommit`.
- Enabled GNU Readline (`read -e`) on text prompts for cursor/arrow-key editing.
- Replaced `set -e` with resilient error handling and `EXIT`/`INT`/`TERM` traps so errors and interrupts never break the terminal or crash the session.

## License
**MIT**
