# Module: Environment and Configuration

Application configuration must be separated from code. Values that change between environments (development, staging, production) must never be hardcoded.

---

## General Principles

- **Separate configuration from code** — no environment-specific values in source files
- **Use environment variables** for secrets, service URLs, and environment-specific settings
- **Provide a `.env.example`** — commit a template with all required keys and placeholder values; never commit `.env`
- **Apply a clear precedence hierarchy** — defaults in code < environment variables < config file < CLI arguments
- **Fail on missing required configuration** — validate that required values are present at startup; do not allow the application to silently use empty or incorrect values

---

## `.env` Files

| File | Committed | Purpose |
|------|-----------|---------|
| `.env.example` | Yes | Template listing all required keys with placeholder values |
| `.env` | No | Actual values for local development — gitignored |
| `.env.production` | No | Production values — never committed |

`.env` and all environment-specific files must be listed in `.gitignore`.

---

## Standards by Language

### Python

Use `python-dotenv` to load `.env` files in development:

```python
from dotenv import load_dotenv
import os

load_dotenv()

DATABASE_URL = os.environ["DATABASE_URL"]   # raises KeyError if missing — fail fast
DEBUG = os.getenv("DEBUG", "false").lower() == "true"
```

For applications, consider `pydantic-settings` for typed, validated configuration:

```python
from pydantic_settings import BaseSettings

class Settings(BaseSettings):
    database_url: str
    debug: bool = False

    class Config:
        env_file = ".env"

settings = Settings()
```

### JavaScript / Node.js

Use `dotenv`:

```javascript
import 'dotenv/config';

const dbUrl = process.env.DATABASE_URL;
if (!dbUrl) throw new Error('DATABASE_URL is required');
```

### Go

Read directly from `os.Getenv`. Use a dedicated config struct validated at startup:

```go
type Config struct {
    DatabaseURL string
    Debug       bool
}

func LoadConfig() (Config, error) {
    dbURL := os.Getenv("DATABASE_URL")
    if dbURL == "" {
        return Config{}, fmt.Errorf("DATABASE_URL is required")
    }
    return Config{DatabaseURL: dbURL}, nil
}
```

Consider `godotenv` for loading `.env` files in development.

### Java

Use Spring Boot's `application.properties` / `application.yml` with environment variable overrides, or use the `dotenv-java` library for local development. Validate required properties at startup using `@Value` with no default where the value is mandatory.

---

## Configuration File Format

When a configuration file is used (as opposed to environment variables alone), prefer:

| Format | Use case |
|--------|---------|
| `.env` | Simple key-value, local development |
| `YAML` | Hierarchical config, readable by humans |
| `TOML` | Structured config, common in Go and Rust ecosystems |
| `JSON` | Machine-generated config; avoid for hand-edited files |

---

## Flagging Violations

If a hardcoded environment-specific value (URL, port, credential, flag) is found in source code, flag it before proceeding and suggest the appropriate configuration approach.
