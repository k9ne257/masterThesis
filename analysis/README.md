# Analysis

Pipeline from Ogun experiment outputs to thesis figures:

```text
Ogun experiment outputs (export from the Ogun backend)
        ↓
analysis/data/            raw exports, never edited by hand
        ↓
analysis/scripts/         reproducible Python scripts (or notebooks/ for exploration)
        ↓
analysis/results/         derived tables and intermediate results
        ↓
thesis/figures/           final figures as vector PDF; thesis/tables/ for LaTeX tables
```

Rules:

- No dummy or invented data. Everything in `data/` comes from real Ogun runs or real ratings.
- Scripts are the source of truth for every number and figure in the thesis; notebooks are for exploration only.
- Figures: export as PDF (vector), e.g. `fig.savefig("../../thesis/figures/<name>.pdf", bbox_inches="tight")`.
- Record for each dataset where it came from (Ogun commit, export date, experiment/cohort id), see `data/README.md`.
- Python environment: not set up yet. When needed, create `analysis/.venv` (git-ignored) and pin dependencies in `analysis/requirements.txt`.
