---
globs:
  - "src/**"
---

# Source Code Rules

## Code Quality

- Modular design: small functions with clear responsibilities
- Type hints on all function signatures
- Docstrings on public functions (one-line summary + args/returns for non-trivial ones)
- No hardcoded paths or magic numbers — use config files or CLI args

## Reproducibility

- All experiments must be reproducible from a config file or CLI command
- Set and log random seeds explicitly
- Record library versions in requirements or pyproject.toml
- Save experiment configs alongside results

## Testing

- Unit tests for core utilities (`src/utils/`, data processing, metrics)
- Test with `pytest` — place tests in `src/tests/` or alongside modules
- Don't test exploratory or one-off scripts

## Organization

- `src/` is for production-quality code promoted from `exploration/`
- Group by function: `src/data/`, `src/models/`, `src/eval/`, `src/utils/`
