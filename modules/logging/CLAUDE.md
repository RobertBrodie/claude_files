# Module: Logging

---

## Session Log

Every Claude Code session writes a command log to `.claude/session.log` in the working directory.

### Purpose

- Provides an audit trail of all commands run within a session
- Allows the user to review what Claude executed without reading tool output
- Supports post-session review and debugging

### Location

```
<working-directory>/.claude/session.log
```

### Format

```
[YYYY-MM-DD HH:MM:SS] <command as executed>
```

Timestamps are in UTC.

### Example

```
[2026-04-04 09:15:42] git status
[2026-04-04 09:15:55] git checkout -b feature/add-validation
[2026-04-04 09:17:03] pytest code/ -v
[2026-04-04 09:18:22] flake8 code/ --max-line-length=79
```

---

## Gitignore

The `.claude/` directory must be excluded from version control. Add the following to the repository's `.gitignore`:

```
.claude/
```

---

## Consistency Rules

- All Bash tool invocations are logged — no exceptions
- Log the command as it was passed to the shell, not a description of it
- Do not rotate or truncate the log during a session
- If `.claude/` does not exist, create it before writing the first log entry

---

## Application Logging

### Log Levels

Use the following standard levels, in order of severity:

| Level    | When to use                                                      |
|----------|------------------------------------------------------------------|
| DEBUG    | Detailed diagnostic information, development only               |
| INFO     | Confirmation that things are working as expected                |
| WARNING  | Something unexpected, but the application continues             |
| ERROR    | A failure that prevents a specific operation                    |
| CRITICAL | A failure that requires immediate attention or causes shutdown   |

### Format

Every log entry must include:

- UTC timestamp (`YYYY-MM-DD HH:MM:SS`)
- Log level
- Module/component name
- Message

Example:

```
[2026-04-04 09:15:42] INFO auth: User login successful
```

### Preferred Libraries

| Language          | Preferred library           |
|-------------------|-----------------------------|
| Python            | `logging` (stdlib)          |
| JavaScript / Node | `winston`                   |
| Go                | `slog` (stdlib, Go 1.21+)   |
| Java              | `SLF4J` + `Logback`         |

### Rules

- Log files must be written to a `logs/` directory within the project
- `logs/` must be added to `.gitignore`
- Never log credentials, tokens, passwords, or personally identifiable information (PII)
- Production default level: `INFO`; development default level: `DEBUG`
- Structured (JSON) logging is preferred for applications that will be deployed
