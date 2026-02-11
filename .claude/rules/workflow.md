# Workflow

## Session Start

Read `docs/status.md` first to understand the current focus and what's been done.

## docs/ Files

- `docs/scope.md` — living document. Starts with a vague intuition ("Starting Point") and sharpens over time. Update sections in place; log significant shifts in `docs/decisions.md`.
- `docs/decisions.md` — append-only log. See `.claude/rules/decisions.md` for format.
- `docs/status.md` — current focus and progress. Update when focus shifts.
- `docs/literature.md` — paper notes and gap analysis.

HTML comments in `docs/` files are persistent instructions. NEVER remove them.

## Directories

Research is nonlinear — there are no enforced phases or stage gates. Create directories as needed:

| Activity | Directories |
|---|---|
| Data work | `data/raw/`, `data/processed/` |
| Production code | `src/` |
| Results & figures | `results/`, `figures/` |
| Paper writing | `writing/` (scaffold with `main.tex`, `refs.bib`, `sections/`, `Makefile`) |
