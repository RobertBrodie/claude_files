# claude_files

A version-controlled library of Claude Code guidance files. It provides a global baseline configuration, reusable behaviour modules, and a template for bootstrapping new repositories — all wired into Claude Code via symlinks.

---

## Overview

Claude Code loads guidance from `~/.claude/CLAUDE.md` and any repository-level `CLAUDE.md` it finds in the working directory. This repository is the authoritative source for both. Changes made here take effect immediately with no deploy step required.

---

## Repository Structure

```
claude_files/
├── CLAUDE.md               # Global baseline — symlinked to ~/.claude/CLAUDE.md
├── commands/
│   └── constraints.md      # /constraints skill — symlinked to ~/.claude/commands/constraints.md
├── modules/                # Symlinked to ~/.claude/modules/
│   ├── commands/
│   │   └── CLAUDE.md       # Command presentation and session log spec
│   ├── constraints/
│   │   └── CLAUDE.md       # Active Constraints table format spec
│   ├── code-review/
│   │   └── CLAUDE.md       # Code review criteria and structure
│   ├── code-style/
│   │   └── CLAUDE.md       # Style and linting standards per language
│   ├── constraints/
│   │   └── CLAUDE.md       # Active Constraints table format spec
│   ├── dependencies/
│   │   └── CLAUDE.md       # Dependency management standards
│   ├── documentation/
│   │   └── CLAUDE.md       # Usage/help standards per language
│   ├── environment/
│   │   └── CLAUDE.md       # Configuration and environment management
│   ├── git/
│   │   └── CLAUDE.md       # Git identity, branching, commits, and PRs
│   ├── logging/
│   │   └── CLAUDE.md       # Session and application logging standards
│   ├── error-handling/
│   │   └── CLAUDE.md       # Error handling standards per language
│   ├── security/
│   │   └── CLAUDE.md       # Security standards and constraints
│   └── testing/
│       └── CLAUDE.md       # Unit test requirements
├── setup-symlinks.sh       # One-time setup: creates symlinks into ~/.claude/
├── .gitignore              # Excludes .claude/ session logs
└── templates/
    └── base.md             # Template for bootstrapping a new repository
```

---

## Setup

Run `setup-symlinks.sh` once after cloning to create all symlinks into `~/.claude/`:

```bash
./setup-symlinks.sh
```

Re-run only if the repository is moved to a new location. Because the symlinks point directly into this repository, all edits take effect immediately.

---

## Global Constraints

The following constraints are active in every Claude Code session by default. They are defined in `CLAUDE.md` and apply unless overridden by a repository-level `CLAUDE.md`.

| Constraint | Value |
|------------|-------|
| Role | Senior software engineer with 15 years of experience across multiple languages. Responds with a respectful, formal tone. |
| Write access | Full — unless overridden by a repository CLAUDE.md |
| Branch policy | No direct commits to `main` or `master`. GitFlow branching strategy. Branches are short-lived and limited in scope. User is prompted when a new branch is appropriate. |
| Test requirement | All scripts and applications must have tests. Tests are housed in a `tests/` folder. User is prompted for their preferred testing framework; the industry standard is suggested if no preference is given. |
| Logging | All scripts and applications must implement logging per the standards in `modules/logging/CLAUDE.md`. Covers log levels, format, preferred libraries, and PII restrictions. |
| Security | All code must adhere to the standards in `modules/security/CLAUDE.md`. Covers secrets management, input validation, injection prevention, dependency hygiene, dangerous functions, least privilege, and PII handling. |
| Documentation | All scripts and applications must include a usage/help mechanism following the language-appropriate standard in `modules/documentation/CLAUDE.md`. Code without a usage section is not considered complete. |
| Git | At session start in a git repository, `git config user.name` and `git config user.email` are verified. Commit messages must not reference AI tools or assistants. Full standards in `modules/git/CLAUDE.md`. |
| Code style | All code must conform to the style and linting standards for the language in use per `modules/code-style/CLAUDE.md`. |
| Error handling | All code must handle errors explicitly. Silent failures and bare catch-alls are not acceptable. Standards in `modules/error-handling/CLAUDE.md`. |
| Dependencies | All dependencies must be declared, versioned, and reproducible. Lock files must be committed. Standards in `modules/dependencies/CLAUDE.md`. |
| Environment | Configuration must be separated from code using environment variables. A `.env.example` must be committed. Standards in `modules/environment/CLAUDE.md`. |
| Code review | When reviewing code, a structured assessment is produced using the criteria in `modules/code-review/CLAUDE.md`, with findings prioritised as Must fix / Should fix / Consider. |

---

## Modules

Modules define detailed standards for specific concerns. They are loaded into every session via `@` imports in `CLAUDE.md`.

| Module | Description |
|--------|-------------|
| `modules/code-review/CLAUDE.md` | Code review criteria, severity levels, and assessment structure |
| `modules/code-style/CLAUDE.md` | Style and linting standards per language |
| `modules/commands/CLAUDE.md` | Command presentation and session log format |
| `modules/constraints/CLAUDE.md` | Active Constraints table format spec and session-start behaviour |
| `modules/dependencies/CLAUDE.md` | Dependency declaration, versioning, and lock file standards |
| `modules/documentation/CLAUDE.md` | Usage/help standards per language |
| `modules/environment/CLAUDE.md` | Configuration and environment variable management |
| `modules/error-handling/CLAUDE.md` | Error handling standards per language |
| `modules/git/CLAUDE.md` | Git identity check, GitFlow branching, commit messages, and PRs |
| `modules/logging/CLAUDE.md` | Session logging rules and application logging standards |
| `modules/security/CLAUDE.md` | Security standards across all languages and project types |
| `modules/testing/CLAUDE.md` | Unit test requirements |

### Adding a New Module

1. Create `modules/<concern>/CLAUDE.md`
2. Open with a `# Module: <Concern>` heading
3. Include: purpose, rules, examples, and instructions for Claude
4. Add `@~/.claude/modules/<concern>/CLAUDE.md` to `CLAUDE.md` and `templates/base.md`
5. Add a constraint row to the Active Constraints table in `CLAUDE.md` if enforcement is required
6. Update this README

---

## Templates

Templates are used to bootstrap a `CLAUDE.md` in a new repository.

| Template | Description |
|----------|-------------|
| `templates/base.md` | General-purpose template for any repository |

### Adding a New Template

1. Create `templates/<language-or-type>.md`
2. Start from `templates/base.md` and extend it
3. Update this README

### Using a Template

```bash
cp ~/.claude/templates/base.md <repo>/CLAUDE.md
```

Then fill in the Active Constraints table and repository-specific sections.

---

## Commands

Custom Claude Code skills are stored in `commands/` and symlinked to `~/.claude/commands/`.

| Command | Description |
|---------|-------------|
| `/constraints` | Displays the active constraints for the current session and requests acceptance |

---

## Maintenance Notes

- Update this README whenever a module, template, or command is added, removed, or significantly changed
- Update the Repository Structure tree in both this file and `CLAUDE.md` when files are added or removed
- The `.claude/` directory is gitignored and contains session logs only — do not commit it
