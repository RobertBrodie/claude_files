# Module: Dependencies

All projects must manage their dependencies explicitly. Dependencies must be declared, versioned, and reproducible. Do not add dependencies without checking for alternatives in the existing dependency tree first.

---

## General Principles

- **Declare all dependencies** — every external library must be recorded in the project's dependency manifest
- **Use a lock file** — always commit the lock file to version control to ensure reproducible builds
- **Pin versions in production** — use exact or constrained version specifiers; avoid open-ended ranges in production code
- **Minimise the dependency surface** — prefer standard library solutions; add a dependency only when the benefit clearly outweighs the maintenance cost
- **Do not commit installed packages** — keep dependency directories out of version control (`.gitignore` them)

---

## Standards by Language

### Python

| File | Purpose |
|------|---------|
| `requirements.txt` | Direct dependencies with pinned versions |
| `requirements-dev.txt` | Development-only dependencies (linters, test frameworks) |
| `pyproject.toml` | Preferred for packages; use with `pip`, `poetry`, or `uv` |

- Pin versions: `requests==2.31.0` not `requests>=2`
- Lock file: `poetry.lock` or `uv.lock` if using those tools; commit it
- Exclude from version control: `.venv/`, `__pycache__/`

```bash
pip install -r requirements.txt
pip freeze > requirements.txt   # to capture current state
```

### JavaScript / Node.js

| File | Purpose |
|------|---------|
| `package.json` | Declared dependencies |
| `package-lock.json` / `yarn.lock` / `pnpm-lock.yaml` | Lock file — always commit |

- Separate `dependencies` from `devDependencies`
- Exclude from version control: `node_modules/`
- Prefer exact versions in `package.json` for applications; ranges are acceptable for libraries

```bash
npm ci        # install from lock file (preferred in CI)
npm install   # install and update lock file
```

### Go

| File | Purpose |
|------|---------|
| `go.mod` | Module declaration and direct dependencies |
| `go.sum` | Cryptographic checksums — always commit |

- Exclude from version control: nothing — Go modules are downloaded on demand, not committed
- Run `go mod tidy` after adding or removing imports to keep `go.mod` and `go.sum` accurate

```bash
go mod tidy
go mod download
```

### Java

| Tool | Files |
|------|-------|
| Maven | `pom.xml` — declare versions explicitly; use `dependencyManagement` for centralised control |
| Gradle | `build.gradle` / `build.gradle.kts` + `gradle.lock` |

- Always specify explicit versions; avoid `LATEST` or `RELEASE`
- Exclude from version control: `target/`, `.gradle/`, `build/`

---

## Security

- Before adding a new dependency, check it against known vulnerability databases
- Flag any dependency with a known critical or high severity CVE before proceeding
- Prefer well-maintained libraries with active communities and recent releases
- Avoid dependencies that themselves pull in a large transitive dependency tree unnecessarily

---

## Flagging Violations

If code introduces an undeclared dependency, omits a lock file, or adds a dependency with a known vulnerability, flag it explicitly before proceeding.
