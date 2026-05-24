# Module: Git

---

## Session Start — Git Configuration

At the start of every session in a git repository, verify that the following git identity attributes are set:

```bash
git config user.name
git config user.email
```

If either is absent or empty:

1. Inform the user that git identity is not configured
2. Prompt them to provide the missing values
3. Set them using:

```bash
git config user.name "<provided name>"
git config user.email "<provided email>"
```

Do not proceed with any git operations until both values are confirmed.

---

## Branching

GitLab Flow is in use. The following branch types are defined:

| Branch           | Purpose                                                               |
|------------------|-----------------------------------------------------------------------|
| `main`           | Production-ready code. No direct commits. All changes via PR.         |
| `feature/<name>` | New work. Branch from `main`. PR back to `main`.                      |
| `hotfix/<name>`  | Urgent fix. Branch from `main`. PR back to `main`.                    |

Releases are marked with annotated tags on `main` (e.g. `v1.2.3`). No release branches.

### Branch Naming

- Use lowercase and hyphens: `feature/add-login`, `hotfix/fix-null-pointer`
- Keep names short and descriptive
- Avoid generic names such as `fix`, `update`, or `changes`

### Branch Creation

Before beginning any new piece of work, prompt the user:

> "Would you like to create a new branch for this work, or continue on the current branch?"

Suggest `feature/` for new functionality and `hotfix/` for urgent production fixes.

### Branch Scope

Periodically assess whether the work being requested remains in scope for the current branch. If it has grown beyond the original intent, suggest creating a new branch before proceeding.

---

## Commit Messages

- Use imperative mood: "Add", "Fix", "Refactor" — not "Added" or "Adding"
- First line: concise summary, 50 characters maximum
- Leave a blank line before the body if one is needed
- Body: explain *why*, not *what* — the diff shows what changed
- Do not include references to AI tools or assistants in commit messages

### Example

```
Add input validation to login endpoint

Validates email format and password length before processing
to prevent malformed data reaching the authentication layer.
```

---

## Pull Requests

- One logical change per PR — do not bundle unrelated work
- Title: concise summary matching the commit message style
- Body: describe what changed, why, and how to test it
- All PRs target `main`
- Link to any relevant issue or ticket

---

## Releases

Tag commits on `main` using annotated tags:

```bash
git tag -a v1.2.3 -m "Release v1.2.3"
git push origin v1.2.3
```

Use semantic versioning: `MAJOR.MINOR.PATCH`.

---

## Flagging Violations

If a direct commit to `main` is requested, refuse and explain the branch policy. Suggest the appropriate branch type before proceeding.
