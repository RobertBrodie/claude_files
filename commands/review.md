# /review — Structured Code Review

Perform a structured code review following the criteria in `~/.claude/modules/code-review/CLAUDE.md`.

## Steps

1. **Read the review criteria** from `~/.claude/modules/code-review/CLAUDE.md` before beginning.

2. **Determine the scope.** If not supplied as an argument, ask:
   > "What would you like reviewed? (file path, directory, --staged, or --diff <base>)"

3. **Read the target code** in full before making any assessment.

4. **Produce the review** in this order:
   1. **Overview** — what the code does and its overall quality
   2. **Correctness** — logic errors, edge cases, off-by-one errors
   3. **Error Handling** — per `~/.claude/modules/error-handling/CLAUDE.md`
   4. **Security** — per `~/.claude/modules/security/CLAUDE.md`
   5. **Tests** — presence, coverage, quality
   6. **Style and Linting** — per `~/.claude/modules/code-style/CLAUDE.md`
   7. **Documentation** — usage/help mechanism, function-level docs
   8. **Dependencies** — declared, pinned, no known vulnerabilities
   9. **Summary** — all findings grouped as Must fix / Should fix / Consider

5. **State explicitly** whether the code is approved or not:
   - If any **Must fix** findings exist: "This code is **not approved**. Resolve Must fix items before merging."
   - If no Must fix findings: "This code is **approved** subject to the items above."

## Usage

```
/review
/review src/auth/login.py
/review src/
/review --staged
/review --diff main
```

## Notes

- If no tests are present, state this as a **Must fix** before any other assessment
- Do not rewrite code unprompted — flag issues and let the user decide how to proceed
- Be specific: reference file, function, or line number for every finding
