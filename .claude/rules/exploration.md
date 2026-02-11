---
globs:
  - "exploration/**"
---

# Exploration Rules

## Philosophy

Speed over polish. The goal is to learn, not to ship.

## Guidelines

- Name notebooks with date prefixes: `YYYY-MM-DD_topic.py`
- No strict code style enforcement — focus on iteration speed
- Include inline comments explaining *what you're testing* and *what you found*
- Print/log key results so they're visible in output

## Promotion

When an exploration yields a reusable component or validated approach:
- Flag it for promotion to `src/`
- Note what needs to change (hardcoded values, cleanup, tests)

## Status Updates

When exploration findings change the research direction or invalidate prior assumptions, update `docs/status.md` with the new understanding.
