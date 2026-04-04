# Module: Error Handling

All code must handle errors explicitly and appropriately for the language in use. Silent failures, swallowed exceptions, and bare catch-all handlers are not acceptable.

---

## General Principles

- **Always catch specific exceptions** — never use a bare `except`, `catch (Exception e)`, or equivalent catch-all unless re-raising or logging at the boundary
- **Never swallow errors silently** — every caught exception must be logged, re-raised, or explicitly handled with a comment explaining why it is being suppressed
- **Fail fast** — validate inputs early; do not allow invalid state to propagate into core logic
- **Use finally / defer for cleanup** — ensure resources (files, connections, locks) are released regardless of whether an error occurred
- **Raise domain-specific exceptions** — define and use custom exception types for application-level errors; do not rely solely on built-in types

---

## Standards by Language

### Python

```python
# Correct — specific exception, logged, resource cleaned up
try:
    result = process(data)
except ValueError as e:
    logger.error("Invalid data format: %s", e)
    raise
finally:
    connection.close()

# Incorrect — bare except, silent failure
try:
    result = process(data)
except:
    pass
```

- Use `except SpecificError as e` — never bare `except:`
- Re-raise with `raise` (not `raise e`) to preserve the original traceback
- Use context managers (`with`) for resource management wherever possible
- Define custom exceptions by inheriting from `Exception` or a domain base class

### JavaScript / TypeScript

```javascript
// Correct — specific handling, logged
try {
    const result = await process(data);
} catch (error) {
    if (error instanceof ValidationError) {
        logger.error('Validation failed', { error });
        throw error;
    }
    throw new UnexpectedError('Processing failed', { cause: error });
}
```

- Always handle Promise rejections — use `try/catch` with `async/await` or `.catch()` on promise chains
- Never use an empty `catch` block
- Use custom `Error` subclasses for domain errors

### Go

```go
// Correct — error checked, wrapped with context
result, err := process(data)
if err != nil {
    return fmt.Errorf("process failed for input %q: %w", data, err)
}
```

- Always check returned errors — never assign to `_` unless the error is genuinely irrelevant
- Wrap errors with context using `fmt.Errorf("...: %w", err)` to preserve the error chain
- Use `defer` for cleanup (closing files, releasing locks)
- Define sentinel errors with `errors.New` and domain error types as structs implementing the `error` interface

### Java

```java
// Correct — specific exception, resource managed
try (Connection conn = dataSource.getConnection()) {
    return process(conn, data);
} catch (SQLException e) {
    log.error("Database error during processing", e);
    throw new DataAccessException("Failed to process data", e);
}
```

- Use try-with-resources for all `Closeable` resources
- Catch specific checked exceptions; do not catch `Exception` or `Throwable` except at top-level boundaries
- Wrap and re-throw with context using domain exception types
- Never silently catch and ignore `InterruptedException` — restore the interrupt flag with `Thread.currentThread().interrupt()`

### Bash

```bash
# Correct — exit code checked, error message written to stderr
if ! result=$(process_data "$input"); then
    echo "Error: process_data failed for input: $input" >&2
    exit 1
fi
```

- Use `set -euo pipefail` to fail on unhandled errors
- Check exit codes explicitly for commands where failure is meaningful
- Write error messages to stderr (`>&2`)
- Use `trap` for cleanup on exit

---

## Flagging Violations

If code is submitted with bare catch-all handlers, silent error suppression, or unchecked return values, flag it explicitly before proceeding. Do not assess logic or style until error handling is correct.
