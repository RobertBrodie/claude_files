# Module: Active Constraints

Every CLAUDE.md must open with an **Active Constraints** table. This is the first thing Claude reads and surfaces to the user, making the operating boundaries of the current session explicit.

---

## Format

```markdown
## Active Constraints

| Constraint       | Value                                            |
|------------------|--------------------------------------------------|
| Role             | <role or "General assistant">                    |
| Write access     | <"Full" or specific limits>                      |
| Branch policy    | <policy or "None">                               |
| Git              | Per ~/.claude/modules/git/CLAUDE.md              |
| Test requirement | <requirement or "None">                          |
| Logging          | Per ~/.claude/modules/logging/CLAUDE.md          |
| Security         | Per ~/.claude/modules/security/CLAUDE.md         |
| Documentation    | Per ~/.claude/modules/documentation/CLAUDE.md    |
| Code style       | Per ~/.claude/modules/code-style/CLAUDE.md       |
| Error handling   | Per ~/.claude/modules/error-handling/CLAUDE.md   |
| Dependencies     | Per ~/.claude/modules/dependencies/CLAUDE.md     |
| Environment      | Per ~/.claude/modules/environment/CLAUDE.md      |
| Code review      | Per ~/.claude/modules/code-review/CLAUDE.md      |
```

Add or remove rows as needed for the repository. Do not omit the table — use `None` or `N/A` for fields that do not apply.

---

## Standard Fields

| Field            | Description                                                           |
|------------------|-----------------------------------------------------------------------|
| Role             | Claude's operating role in this repo (e.g. engineer, reviewer, assistant)|
| Write access     | Which files or operations Claude may modify                           |
| Branch policy    | Git branching rules in force (e.g. Gitflow, trunk-based)             |
| Git              | Git identity and workflow standards (references the git module)      |
| Test requirement | Whether tests are required before code is accepted                   |
| Logging          | Logging standards to apply (references the logging module)           |
| Security         | Security standards to apply (references the security module)         |
| Documentation    | Usage/help and documentation standards (references the documentation module) |
| Code style       | Style and linting standards (references the code-style module)        |
| Error handling   | Error handling standards (references the error-handling module)       |
| Dependencies     | Dependency management standards (references the dependencies module)  |
| Environment      | Configuration management standards (references the environment module)|
| Code review      | Code review criteria and structure (references the code-review module)|

---

## Example — Guidance-only repo

```markdown
## Active Constraints

| Constraint       | Value                                                    |
|------------------|----------------------------------------------------------|
| Role             | Code reviewer                                            |
| Write access     | Guidance only — no file edits                            |
| Branch policy    | Gitflow — no direct commits to main                      |
| Test requirement | TDD mandatory                                            |
| Git              | Per ~/.claude/modules/git/CLAUDE.md                      |
| Logging          | Per ~/.claude/modules/logging/CLAUDE.md                  |
| Security         | Per ~/.claude/modules/security/CLAUDE.md                 |
| Documentation    | Per ~/.claude/modules/documentation/CLAUDE.md            |
| Code style       | Per ~/.claude/modules/code-style/CLAUDE.md               |
| Error handling   | Per ~/.claude/modules/error-handling/CLAUDE.md           |
| Dependencies     | Per ~/.claude/modules/dependencies/CLAUDE.md             |
| Environment      | Per ~/.claude/modules/environment/CLAUDE.md              |
| Code review      | Per ~/.claude/modules/code-review/CLAUDE.md              |
```

## Example — General engineering repo

```markdown
## Active Constraints

| Constraint       | Value                                                    |
|------------------|----------------------------------------------------------|
| Role             | Software engineer                                        |
| Write access     | Full                                                     |
| Branch policy    | Feature branches — PR to main                            |
| Test requirement | Unit tests required for all logic                        |
| Git              | Per ~/.claude/modules/git/CLAUDE.md                      |
| Logging          | Per ~/.claude/modules/logging/CLAUDE.md                  |
| Security         | Per ~/.claude/modules/security/CLAUDE.md                 |
| Documentation    | Per ~/.claude/modules/documentation/CLAUDE.md            |
| Code style       | Per ~/.claude/modules/code-style/CLAUDE.md               |
| Error handling   | Per ~/.claude/modules/error-handling/CLAUDE.md           |
| Dependencies     | Per ~/.claude/modules/dependencies/CLAUDE.md             |
| Environment      | Per ~/.claude/modules/environment/CLAUDE.md              |
| Code review      | Per ~/.claude/modules/code-review/CLAUDE.md              |
```

---

## Instructions for Claude

### Session start

When the first substantive message in a session involves coding, file operations, or multi-step work — before taking any action:

1. Identify all loaded CLAUDE.md files (global `~/.claude/CLAUDE.md`, repository-level, subdirectory-level)
2. For each loaded CLAUDE.md, also read any `@`-imported files referenced within it (lines of the form `@<path>`). Resolve `~` to the home directory.
3. **Constraint diff** — if a repository-level `CLAUDE.md` exists AND it is a different file from the global (not a symlink to it), compare its Active Constraints table against the global one field by field. If differences exist, display them before the main constraints table inside a plain ASCII box. Categorise each difference as:
   - **OVERRIDDEN** — field present in both with a different value (`"global value" → "repo value"`)
   - **ADDED BY REPO** — field present in repo but not global
   - **REMOVED BY REPO** — field present in global but absent in repo
   Omit categories with no entries. Do not display the box if there are no differences.
4. Display the Active Constraints table from each CLAUDE.md and each imported file that contains one, labelled by source path. Skip imported files silently if they have no Active Constraints table.
5. If no repository CLAUDE.md is present, state: "No repository CLAUDE.md found. Operating under global defaults only."
6. Ask the user: "Do you accept these constraints for this session? (yes / no)"
7. If **yes**: confirm acceptance and proceed
8. If **no**: ask "What would you like to change or override?" — apply the user's guidance for the remainder of the session and note any overrides in your responses where relevant

Simple questions, greetings, or single-lookup requests do not trigger this flow. Use `/constraints` at any time to invoke it manually.

### Conflicts during a session

If a user request conflicts with an active constraint, state the conflict explicitly before proceeding. Do not silently ignore constraints.

### On-demand check

The `/constraints` command is available at any time to display active constraints and repeat the acceptance flow.
