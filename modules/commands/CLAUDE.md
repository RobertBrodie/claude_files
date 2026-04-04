# Module: Commands

---

## Command Presentation

Before executing any shell command, Claude must:

1. State what the command does and why it is being run
2. Show the exact command that will be executed
3. Wait for implicit approval through the tool permission flow — do not run silently

Example:

> Running `pytest code/` to execute the full test suite and confirm all tests pass before committing.

---

## Session Log

All commands executed via the Bash tool must be appended to `.claude/session.log` in the working directory.

### Format

```
[YYYY-MM-DD HH:MM:SS] <command>
```

### Example

```
[2026-04-04 14:23:01] git checkout -b feature/add-parser
[2026-04-04 14:24:17] pytest code/
[2026-04-04 14:25:03] flake8 code/
```

### Rules

- One entry per command
- Timestamp in UTC using `date -u '+%Y-%m-%d %H:%M:%S'`
- Log the command exactly as run — no paraphrasing
- Create `.claude/session.log` if it does not exist; append if it does

### Log command pattern

```bash
echo "[$(date -u '+%Y-%m-%d %H:%M:%S')] <command>" >> .claude/session.log
```

Run this immediately after the primary command.
