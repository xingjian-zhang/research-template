---
globs:
  - "results/**"
  - "figures/**"
---

# Analysis Rules

## Reproducibility

- Every figure must be reproducible from a script
- Include the exact command to regenerate in a comment or companion README
- Record full context: dataset, split, random seed, config file used

## Figures

- Prefer vector formats (PDF for papers, SVG for web)
- Use descriptive filenames: `accuracy_by_model_size.pdf` not `fig1.pdf`
- Include axis labels, legends, and titles
- Use consistent color schemes across related figures

## Results

- Report all relevant metrics, not just the best ones
- Include confidence intervals or standard deviations where applicable
- Compare against baselines explicitly
- Save raw results (JSON/CSV) alongside summary tables
