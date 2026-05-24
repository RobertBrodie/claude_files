# /branch — Create a GitLab Flow Branch

Create a correctly-named GitLab Flow branch and switch to it.

## Steps

1. **Determine branch type.** If not supplied as an argument, prompt the user:
   > "What type of branch? (feature / hotfix)"
   - `feature/` — new functionality, improvements, non-urgent fixes
   - `hotfix/` — urgent production fix that cannot wait for normal flow

2. **Determine branch name.** If not supplied, prompt:
   > "Enter a short descriptive name (lowercase, hyphens only):"
   Validate the name:
   - Lowercase and hyphens only — no spaces, no uppercase, no underscores
   - At least two characters
   - Not a generic name: reject `fix`, `update`, `changes`, `patch`, `misc`, `wip`

3. **Confirm the full branch name** before creating it:
   > "Creating branch: feature/add-login — proceed? (yes / no)"

4. **Create the branch from `main`:**
   ```bash
   git checkout -b <type>/<name> main
   ```

5. **Confirm** by printing the branch name and the base it was created from.

## Usage

```
/branch
/branch feature user-profile-page
/branch hotfix fix-payment-timeout
```

## Notes

- All branches are created from `main` (GitLab Flow — no develop branch)
- If `main` does not exist locally, offer to fetch it: `git fetch origin main`
- If the working tree has uncommitted changes, warn the user before switching
