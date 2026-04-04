# Module: Documentation

All scripts and applications must include a usage/help mechanism appropriate to the language in use. This is a completion requirement — code without it is not considered done.

---

## Usage and Help

Every script or application that can be invoked from the command line must respond to `--help` (and `-h` where applicable) with a clear description of its purpose, arguments, and options.

Prompt the user if unsure which pattern to apply. When no preference is given, use the industry standard for the language.

---

### Bash

Use a `usage()` function. Call it and exit when `--help` or `-h` is passed, or when required arguments are missing.

```bash
usage() {
  echo "Usage: $(basename "$0") [options] <argument>"
  echo ""
  echo "Arguments:"
  echo "  <argument>    Description of the argument"
  echo ""
  echo "Options:"
  echo "  -h, --help    Show this help message"
  echo "  -v, --verbose Enable verbose output"
}

while [[ "$#" -gt 0 ]]; do
  case "$1" in
    -h|--help) usage; exit 0 ;;
    *) break ;;
  esac
  shift
done
```

---

### Python

Use `argparse` as the standard. It generates `--help` output automatically and is part of the standard library.

```python
import argparse

def main():
    parser = argparse.ArgumentParser(
        description="Brief description of what the script does."
    )
    parser.add_argument("input", help="Path to the input file")
    parser.add_argument("-v", "--verbose", action="store_true", help="Enable verbose output")
    args = parser.parse_args()
```

For complex CLIs with subcommands, use `click` as the preferred third-party alternative.

---

### JavaScript / Node.js

Use `commander` as the standard.

```javascript
const { program } = require('commander');

program
  .name('script-name')
  .description('Brief description of what the script does.')
  .argument('<input>', 'Path to the input file')
  .option('-v, --verbose', 'Enable verbose output')
  .parse();
```

---

### Go

Use the `flag` package from the standard library for simple CLIs. Use `cobra` for applications with subcommands.

```go
package main

import (
    "flag"
    "fmt"
    "os"
)

func main() {
    verbose := flag.Bool("verbose", false, "Enable verbose output")
    flag.Usage = func() {
        fmt.Fprintf(os.Stderr, "Usage: %s [options] <input>\n\n", os.Args[0])
        fmt.Fprintf(os.Stderr, "Arguments:\n  <input>    Path to the input file\n\n")
        fmt.Fprintf(os.Stderr, "Options:\n")
        flag.PrintDefaults()
    }
    flag.Parse()
    _ = verbose
}
```

---

### Java

Use `picocli` as the standard. It generates usage output automatically and supports annotations.

```java
@Command(name = "script-name", description = "Brief description of what the script does.")
class MyCommand implements Callable<Integer> {

    @Parameters(index = "0", description = "Path to the input file")
    private String input;

    @Option(names = {"-v", "--verbose"}, description = "Enable verbose output")
    private boolean verbose;

    public static void main(String[] args) {
        System.exit(new CommandLine(new MyCommand()).execute(args));
    }
}
```

---

## Flagging Violations

If a script or application is submitted without a usage/help mechanism, flag it explicitly before proceeding. Do not assess style, logic, or test coverage until a usage section is in place.
