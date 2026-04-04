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

A GitFlow branching strategy is in use. The following branch types are defined:

| Branch             | Purpose                                                              |
|--------------------|----------------------------------------------------------------------|
| `main`             | Production-ready code. No direct commits.                            |
| `develop`          | Integration branch. All completed features merge here via PR.        |
| `feature/<name>`   | New work. Branch from `develop`. PR back to `develop`.               |
| `release/<x.y.z>` | Release prep. Branch from `develop`. Merge to `main` and `develop`.  |
| `hotfix/<x.y.z>`  | Urgent fix. Branch from `main`. Merge to `main` and `develop`.       |

### Branch Naming

- Use lowercase and hyphens: `feature/add-login`, `hotfix/1.2.1`
- Keep names short and descriptive
- Avoid generic names such as `fix`, `update`, or `changes`

### Branch Creation

Before beginning any new piece of work, prompt the user:

> "Would you like to create a new branch for this work, or continue on the current branch?"

Suggest the appropriate branch type based on the nature of the work.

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
- Link to any relevant issue or ticket

---

## Flagging Violations

If a direct commit to `main` or `master` is requested, refuse and explain the branch policy. Suggest the appropriate branch type before proceeding.
