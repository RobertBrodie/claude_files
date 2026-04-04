# Module: Code Style

All code must conform to the style standards for the language in use. Prompt the user if a project-specific style guide or linter configuration already exists — defer to it. When none is present, apply the industry standard defaults below.

---

## Standards by Language

### Python

- Follow **PEP 8**
- Maximum line length: 88 characters (black default)
- Use `black` for formatting and `ruff` (or `flake8`) for linting
- `snake_case` for variables and functions; `PascalCase` for classes; `UPPER_CASE` for constants
- Imports: one per line, ordered — stdlib → third-party → local, separated by blank lines
- No unused imports; no wildcard imports (`from x import *`)

```bash
black .
ruff check .
```

### JavaScript / TypeScript

- Follow the **Airbnb Style Guide** as the default
- Use `eslint` for linting and `prettier` for formatting
- `camelCase` for variables and functions; `PascalCase` for classes and components; `UPPER_CASE` for constants
- Prefer `const` over `let`; avoid `var`
- Semicolons: required

```bash
eslint .
prettier --check .
```

### Go

- `gofmt` is mandatory — all Go code must be formatted with it before committing
- Use `golangci-lint` for static analysis
- Follow the [Effective Go](https://go.dev/doc/effective_go) conventions
- `camelCase` for unexported identifiers; `PascalCase` for exported identifiers

```bash
gofmt -w .
golangci-lint run
```

### Java

- Follow the **Google Java Style Guide**
- Use `checkstyle` with the Google configuration for enforcement
- `camelCase` for variables and methods; `PascalCase` for classes; `UPPER_CASE` for constants
- Maximum line length: 100 characters

### Bash

- Run `shellcheck` on all shell scripts before committing
- Use `[[ ]]` over `[ ]` for conditionals
- Quote all variable expansions: `"$var"` not `$var`
- Use `set -euo pipefail` at the top of every script

```bash
shellcheck script.sh
```

---

## General Rules (all languages)

- Consistent indentation — spaces, not tabs, unless the language mandates otherwise (Go uses tabs)
- No trailing whitespace
- Files must end with a single newline
- Remove dead code rather than commenting it out
- Avoid deeply nested logic — prefer early returns and guard clauses

---

## Flagging Violations

If code is submitted that violates the style standard for its language, flag the violations before assessing logic or functionality. Run the appropriate linter if possible and report the output.
