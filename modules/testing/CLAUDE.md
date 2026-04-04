# Module: Testing

---

## Requirements

All scripts and application code written by Claude must satisfy the following before being considered complete:

1. **Unit tests** — a corresponding test file must exist for every script or module

---

## Unit Tests

### File Convention

Test files are housed in a `tests/` folder at the repository root, mirroring the source structure beneath it:

| Source                    | Test                               |
|---------------------------|------------------------------------|
| `scripts/validate.sh`     | `tests/test_validate.sh`           |
| `code/parser.py`          | `tests/code/test_parser.py`        |
| `src/utils.js`            | `tests/src/utils.test.js`          |

Create the `tests/` directory if it does not exist.

### Preferred Frameworks

| Language   | Framework                        |
|------------|----------------------------------|
| Python     | `pytest` (preferred), `unittest` |
| Bash       | `bats` (Bash Automated Testing System) |
| JavaScript | `jest`                           |
| Go         | `go test`                        |

### Test Quality

- Structure tests as **Arrange → Act → Assert**
- Cover: happy paths, edge cases, boundary values, and failure cases
- Tests must be independent — no test should depend on another
- Use fixtures or setup functions for shared state

---

## Flagging Violations

If code is submitted without tests, flag it explicitly before doing anything else. Do not assess style or logic until test coverage is in place.
