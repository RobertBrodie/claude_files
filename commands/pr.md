# /pr — Create a Pull Request

Create a pull request for the current branch following the standards in `~/.claude/modules/git/CLAUDE.md`.

## Steps

1. **Check prerequisites:**
   - Confirm the working tree has no uncommitted changes (warn if dirty, do not block)
   - Confirm the current branch is not `main`
   - Confirm `gh` is available: `gh --version`

2. **Determine the target branch.** All PRs in GitLab Flow target `main`.

3. **Build the PR title** from the branch name and most recent commit:
   - Convert `feature/add-login` → `Add login`
   - Use imperative mood, ≤50 characters
   - Confirm with the user before proceeding

4. **Build the PR body** using this template:
   ```
   ## Summary
   - <bullet summarising what changed>
   - <bullet summarising why>

   ## Test plan
   - [ ] <describe how to verify the change>
   - [ ] <edge cases tested>
   ```
   Pre-fill bullets from the commit log on this branch. Confirm with the user.

5. **Create the PR:**
   ```bash
   gh pr create --title "<title>" --body "<body>" --base main
   ```

6. **Return the PR URL.**

## Usage

```
/pr
```

## Notes

- Requires the `gh` CLI and an authenticated GitHub session (`gh auth status`)
- If the branch has not been pushed, offer to push first: `git push -u origin <branch>`
- One logical change per PR — if the branch contains unrelated commits, flag this before creating
