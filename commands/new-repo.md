# /new-repo — Scaffold a New Repository

Initialise a new git repository with the standard Claude Code configuration.

## Steps

1. **Gather inputs.** If not supplied as arguments, prompt for:
   - Directory path (absolute or relative to current directory)
   - Repository name (used in CLAUDE.md heading and README)
   - Role (e.g. "Software engineer", "Data scientist")
   - Write access value (e.g. "Full", "No direct edits to src/legacy/")

2. **Create the directory** if it does not exist:
   ```bash
   mkdir -p <path>
   ```

3. **Initialise git** with `main` as the default branch:
   ```bash
   git init -b main <path>
   ```

4. **Create `.gitignore`** with standard exclusions:
   ```
   .claude/
   logs/
   ```

5. **Create `CLAUDE.md`** from `~/.claude/templates/base.md`:
   - Substitute `<Repository Name>` with the provided name
   - Substitute `<role>` with the provided role
   - Substitute `<Full / specific limits>` with the provided write access value
   - Leave `<One paragraph describing...>` and `<structure>` for the user to complete

6. **Create `README.md`** stub:
   ```markdown
   # <Repository Name>

   > Add a one-line description here.
   ```

7. **Create the initial commit** on `main`:
   ```bash
   git add CLAUDE.md README.md .gitignore
   git commit -m "Initialise repository"
   ```

8. **Confirm** by printing the repository path and a summary of files created. Remind the user to complete the Repository Purpose and Repository Structure sections in `CLAUDE.md`.

## Usage

```
/new-repo
/new-repo ~/projects/my-service "My Service" "Software engineer" "Full"
```

## Notes

- Verify git identity (`git config user.name` and `git config user.email`) is set before committing
- Do not push to a remote — the user can add an origin after setup
