---
globs:
  - "writing/**"
---

# Writing Rules

## Style

- Active voice, short sentences
- Hierarchical structure: overview first, then details
- Every claim must be backed by evidence (data, citation, or logical argument)
- Avoid weasel words ("somewhat", "fairly", "arguably")

## Citations

- NEVER add citation keys (e.g., `\cite{smith2024}`) without explicit user consent
- For claims needing a citation, use `\citetodo{description of needed citation}` as a placeholder
- Only convert `\citetodo` to real `\cite` when the user provides the specific reference

## Feedback Mode

When asked to review or critique writing:
- Be constructive — identify what works and what doesn't
- Suggest specific revisions, not just "this could be improved"
- Flag logical gaps, unsupported claims, and unclear antecedents
- Check that figures/tables referenced in text actually exist

## LaTeX Conventions

- One sentence per line (for clean git diffs)
- Use `\input{sections/filename}` for section files
- Keep `main.tex` minimal — just preamble and `\input` calls
