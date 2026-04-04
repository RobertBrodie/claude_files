---
description: Display active constraints and request acceptance or override guidance
---

Display the active constraints for the current session and ask the user to accept them or provide alternative guidance.

Steps:

1. Identify all CLAUDE.md files loaded in this session:
   - Global: `~/.claude/CLAUDE.md`
   - Repository-level: `CLAUDE.md` in the current working directory (if present)
   - Subdirectory-level: any `CLAUDE.md` in a parent directory between the working directory and the repo root (if present)

2. For each loaded file, also read any `@`-imported files referenced within it (lines of the form `@<path>`). Resolve `~` to the home directory. Read each imported file and extract any Active Constraints table it contains.

3. **Constraint diff — display before the main table:**
   If a repository-level `CLAUDE.md` exists AND it is a different file from the global `~/.claude/CLAUDE.md` (i.e. not a symlink to it), compare its Active Constraints table against the global one field by field. If any differences exist, display them at the top inside a clearly delineated box using yellow text (`\e[33m` ANSI foreground, reset with `\e[0m`). Categorise each difference as one of:
   - **OVERRIDDEN** — field present in both but with a different value (show: `"global value" → "repo value"`)
   - **ADDED BY REPO** — field present in repo but not in global
   - **REMOVED BY REPO** — field present in global but absent in repo

   Format:
   ```
   +----------------------------------------------------------+
   |  !! CONSTRAINT DIFFERENCES FROM GLOBAL DEFAULTS          |
   +----------------------------------------------------------+
   |  OVERRIDDEN                                              |
   |    <Constraint>: "<global value>" -> "<repo value>"      |
   |  ADDED BY REPO                                           |
   |    <Constraint>: "<repo value>"                          |
   |  REMOVED BY REPO                                         |
   |    <Constraint>: "<global value>"                        |
   +----------------------------------------------------------+
   ```

   Omit categories that have no entries. If there are no differences, do not display the box.

4. For each loaded file and each imported file, extract and display its Active Constraints table, labelled with the source path. If a file has no Active Constraints table, skip it silently.

5. If no repository CLAUDE.md is present, state: "No repository CLAUDE.md found. Operating under global defaults only."

6. Ask the user: "Do you accept these constraints for this session? (yes / no)"

7. If the user answers **yes**: confirm with "Constraints accepted. Proceeding." and continue.

8. If the user answers **no**: ask "What would you like to change or override?" — listen to their response, apply the stated overrides for the remainder of the session, and acknowledge what has changed. Note active overrides when they become relevant during the session.
