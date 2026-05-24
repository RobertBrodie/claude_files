# claude_files

A version-controlled library of Claude Code guidance files. It provides a global baseline configuration, reusable behaviour modules, skills, and a template for bootstrapping new repositories — cloned directly as `~/.claude`.

---

## Overview

Claude Code loads guidance from `~/.claude/CLAUDE.md` and any repository-level `CLAUDE.md` it finds in the working directory. This repository is the authoritative source for both. Changes made here take effect immediately with no deploy step required.

---

## Repository Structure

```
~/.claude/   (this repository)
├── CLAUDE.md                   # Global baseline configuration
├── statusline-command.sh       # Status line renderer
├── settings.json.template      # Claude Code settings template (path-substituted on setup)
├── .gitignore                  # Excludes all Claude Code runtime data
├── commands/
│   ├── constraints.md          # /constraints — display and accept active constraints
│   ├── branch.md               # /branch     — create a GitLab Flow branch
│   ├── pr.md                   # /pr         — create a pull request
│   ├── review.md               # /review     — structured code review (on demand)
│   └── new-repo.md             # /new-repo   — scaffold a new repository
├── modules/
│   ├── commands/CLAUDE.md      # Command presentation and session log spec
│   ├── code-review/CLAUDE.md   # Code review criteria (loaded on demand via /review)
│   ├── code-style/CLAUDE.md    # Style and linting standards per language
│   ├── constraints/CLAUDE.md   # Active Constraints format spec (loaded on demand via /constraints)
│   ├── dependencies/CLAUDE.md  # Dependency management standards
│   ├── documentation/CLAUDE.md # Usage/help standards per language
│   ├── environment/CLAUDE.md   # Configuration and environment management
│   ├── error-handling/CLAUDE.md# Error handling standards per language
│   ├── git/CLAUDE.md           # Git identity, GitLab Flow branching, commits, and PRs
│   ├── logging/CLAUDE.md       # Session and application logging standards
│   ├── security/CLAUDE.md      # Security standards and constraints
│   └── testing/CLAUDE.md       # Unit test requirements
└── templates/
    └── base.md                 # Template for bootstrapping a new repository
```

---

## Setup

Clone this repository directly as your `~/.claude` directory.

### Fresh machine (`~/.claude` does not exist)

```bash
git clone https://github.com/robertbrodie/claude_files.git ~/.claude
sed "s|__CLAUDE_DIR__|$HOME/.claude|g" ~/.claude/settings.json.template > ~/.claude/settings.json
```

### Machine with an existing `~/.claude`

If `~/.claude` already exists (Claude Code has run before, or migrating from the old symlink-based setup):

```bash
# Remove symlinks if present from the old setup
rm -f ~/.claude/CLAUDE.md ~/.claude/statusline-command.sh
rm -rf ~/.claude/commands ~/.claude/modules ~/.claude/templates

# Initialise git inside the existing directory
cd ~/.claude
git init
git remote add origin https://github.com/robertbrodie/claude_files.git
git fetch origin
git checkout -b main --track origin/main

# Generate settings.json if not already present
[[ ! -f ~/.claude/settings.json ]] && \
  sed "s|__CLAUDE_DIR__|$HOME/.claude|g" ~/.claude/settings.json.template > ~/.claude/settings.json
```

### Post-setup (optional)

To suppress the dangerous-mode permission prompt, add the following to `~/.claude/settings.json`:

```json
"skipDangerousModePermissionPrompt": true
```

---

## Global Constraints

The following constraints are active in every Claude Code session by default. Defined in `CLAUDE.md`; overridable by a repository-level `CLAUDE.md`.

| Constraint | Value |
|---|---|
| Role | Senior software engineer — formal tone, British English |
| Write access | Full — unless overridden by repo CLAUDE.md |
| Branch policy | GitLab Flow — no direct commits to `main` |
| Test requirement | Tests required for all scripts and applications |
| Logging | Per `modules/logging/CLAUDE.md` |
| Security | Per `modules/security/CLAUDE.md` |
| Documentation | Usage/help required for all CLI scripts |
| Git | Verify identity at session start; per `modules/git/CLAUDE.md` |
| Code style | Per `modules/code-style/CLAUDE.md` |
| Error handling | Per `modules/error-handling/CLAUDE.md` |
| Dependencies | Per `modules/dependencies/CLAUDE.md` |
| Environment | Per `modules/environment/CLAUDE.md` |
| Code review | On demand via `/review`; per `modules/code-review/CLAUDE.md` |

---

## Modules

Modules define detailed standards for specific concerns. Ten modules are auto-loaded every session via `@`-imports in `CLAUDE.md`. Two are available on demand only.

| Module | Auto-loaded | Description |
|---|---|---|
| `modules/git/CLAUDE.md` | Yes | GitLab Flow branching, commit messages, releases |
| `modules/commands/CLAUDE.md` | Yes | Command presentation and session log format |
| `modules/logging/CLAUDE.md` | Yes | Session logging and application logging standards |
| `modules/testing/CLAUDE.md` | Yes | Unit test requirements and frameworks |
| `modules/security/CLAUDE.md` | Yes | Security standards across all languages |
| `modules/documentation/CLAUDE.md` | Yes | Usage/help mechanism standards per language |
| `modules/code-style/CLAUDE.md` | Yes | Style and linting standards per language |
| `modules/error-handling/CLAUDE.md` | Yes | Error handling standards per language |
| `modules/dependencies/CLAUDE.md` | Yes | Dependency declaration and lock file standards |
| `modules/environment/CLAUDE.md` | Yes | Configuration and environment variable management |
| `modules/code-review/CLAUDE.md` | **On demand** | Code review criteria — loaded by `/review` |
| `modules/constraints/CLAUDE.md` | **On demand** | Constraints format spec — loaded by `/constraints` |

### Adding a New Module

1. Create `modules/<concern>/CLAUDE.md`
2. Open with a `# Module: <Concern>` heading
3. Include: purpose, rules, and instructions for Claude
4. If always needed: add `@~/.claude/modules/<concern>/CLAUDE.md` to `CLAUDE.md`
5. If on-demand: create a skill in `commands/` that reads the module file
6. Add a row to the Active Constraints table in `CLAUDE.md` if enforcement is required
7. Update this README

---

## Skills (Commands)

Custom Claude Code skills are stored in `commands/`. New files added to `commands/` are automatically available in new Claude Code sessions without any additional setup.

| Skill | Description |
|---|---|
| `/constraints` | Display and accept the active constraints for the current session |
| `/branch` | Create a correctly-named GitLab Flow branch (`feature/` or `hotfix/`) |
| `/pr` | Create a pull request following the git module standards |
| `/review` | Structured code review (loads `modules/code-review/CLAUDE.md` on demand) |
| `/new-repo` | Scaffold a new repository with CLAUDE.md, README, .gitignore, and initial commit |

### Adding a New Skill

1. Create `commands/<name>.md`
2. Open with `# /<name> — <short description>`
3. Define: steps, usage examples, and any notes
4. The skill is available immediately in new Claude Code sessions
5. Update this README

---

## Status Line

The status line renders after each API response and shows:

```
<bold-green user> <bold-blue ~/path> <yellow ‹branch[●]›> <cyan ctx:N%> <dim in:N out:N cw:N cr:N>
```

| Field | Description |
|---|---|
| `ctx:N%` | Percentage of the 200k context window used |
| `in:N` | Input tokens in the last API call |
| `out:N` | Output tokens in the last API call |
| `cw:N` | Cache write tokens |
| `cr:N` | Cache read tokens |
| `●` | Dirty working tree indicator (red dot inside yellow branch delimiters) |

The context and token fields are suppressed until the first API response of the session.

---

## Templates

| Template | Description |
|---|---|
| `templates/base.md` | General-purpose CLAUDE.md template for any repository |

Module `@`-imports are intentionally omitted from the template — the global `CLAUDE.md` already loads all modules. Add repo-specific imports only if the repository will be used without this global configuration.

### Using a Template

```bash
/new-repo
```

Or manually:

```bash
cp ~/.claude/templates/base.md <repo>/CLAUDE.md
# Fill in Role, Write access, and Repository Purpose
```

---

## Maintenance Notes

- Update this README whenever a module, skill, or template is added, removed, or significantly changed
- Runtime data (settings.json, history.jsonl, credentials, projects/, sessions/, etc.) is gitignored — see `.gitignore` for the complete list
- `settings.json` is generated on setup and is not committed — edit `settings.json.template` to change defaults
