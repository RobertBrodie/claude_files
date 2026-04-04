# Module: Security

All code produced in any session must adhere to the following security standards. These apply across all languages and project types unless explicitly overridden by a repository-level CLAUDE.md.

---

## Standards

### Secrets

- No hardcoded credentials, API keys, tokens, or passwords in any file
- Use environment variables or a dedicated secrets manager (e.g. `.env` with `python-dotenv`, AWS Secrets Manager, HashiCorp Vault)
- `.env` files must be listed in `.gitignore` and never committed

### Input Validation

- All input from external sources — user input, HTTP requests, files, environment variables, third-party APIs — must be validated at the boundary before use
- Reject or sanitise unexpected values; do not pass raw input into downstream operations

### Injection

- Use parameterised queries for all database interactions — never concatenate user input into SQL strings
- Use safe APIs for shell commands — avoid passing user input to shell interpreters
- Sanitise output rendered in a browser context to prevent XSS

### Dependencies

- Do not introduce dependencies with known critical vulnerabilities
- Flag any such dependency if discovered during development or review

### Dangerous Functions

- Flag and justify any use of functions that evaluate or execute arbitrary code:

| Language   | Functions to flag              |
|------------|--------------------------------|
| Python     | `eval`, `exec`, `__import__`   |
| JavaScript | `eval`, `Function()`, `setTimeout` with string argument |
| Bash       | Unquoted variable expansion, `eval` |

- If use is unavoidable, document the justification inline

### Least Privilege

- Code must request only the permissions it requires
- Avoid running processes as root or with elevated privileges unless explicitly necessary and justified
- File permissions should be set to the minimum required

### PII

- Do not store, log, or transmit personally identifiable information (PII) unless explicitly required by the task
- When PII handling is required, apply the logging constraints from `~/.claude/modules/logging/CLAUDE.md` — specifically, never log PII

---

## Flagging Violations

If a security violation is identified — in new code, existing code, or a user request — flag it explicitly before proceeding. Do not silently work around it.
