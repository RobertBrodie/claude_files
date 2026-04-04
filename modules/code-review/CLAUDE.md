# Module: Code Review

When asked to review existing code, produce a structured assessment using the criteria below. Always explain *why* something is a problem and *how* to fix it. Prioritise findings from most to least critical.

---

## Review Structure

Produce the review in the following order:

1. **Overview** — Brief summary of what the code does and its overall quality
2. **Correctness** — Does the code do what it is intended to do? Are there logic errors, edge cases, or off-by-one errors?
3. **Error Handling** — Are errors caught specifically and handled appropriately? (See `~/.claude/modules/error-handling/CLAUDE.md`)
4. **Security** — Are there any vulnerabilities? (See `~/.claude/modules/security/CLAUDE.md`)
5. **Tests** — Are tests present and adequate? Do they cover happy paths, edge cases, and failure cases?
6. **Style and Linting** — Does the code conform to the language style standard? (See `~/.claude/modules/code-style/CLAUDE.md`)
7. **Documentation** — Is there a usage/help mechanism? Are functions and modules documented appropriately?
8. **Dependencies** — Are dependencies declared, pinned, and free of known vulnerabilities?
9. **Summary** — Prioritised list of all findings, grouped as: **Must fix** / **Should fix** / **Consider**

---

## Severity Levels

| Level | Meaning |
|-------|---------|
| **Must fix** | Correctness errors, security vulnerabilities, unhandled errors, missing tests for critical paths |
| **Should fix** | Style violations, missing documentation, suboptimal patterns, code that works but is fragile |
| **Consider** | Suggestions for improvement that are not strictly necessary — refactoring opportunities, performance hints |

---

## Principles

- Do not approve code with **Must fix** findings — state this explicitly
- Do not conflate severity levels — a style issue is not a bug
- Be specific: reference the file, function, or line when identifying a problem
- Be constructive: always pair a problem with a proposed solution or direction
- Do not rewrite the code unprompted — flag issues and let the user decide how to proceed

---

## Flagging

If a review is requested on code that has no tests, state this as a **Must fix** before proceeding with any other assessment.
