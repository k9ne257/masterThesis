# Current State

Status snapshot of the thesis. Durable rules are in [rules.md](rules.md). Update this file after meaningful progress, and keep dates absolute.

**Last updated:** 2026-11-04

## Timeline

| Milestone | Target | Status |
|---|---|---|
| Thesis registration | Nov/Dec 2026 | open |
| Literature matrix (20–30 papers) | next step | 6 seed papers listed, all cells `TODO` |
| Hand-in | before end of March 2027 (~6 months after registration) | — |

## Done

- Repository, README, VS Code setup (LaTeX Workshop, LTeX+ in `en-GB`).
- LaTeX scaffold in `thesis/` (scrreprt, latexmk + Biber, output `thesis/build/`), chapter skeleton 01–08, appendix, glossary/acronyms.
- GitHub Actions build (`.github/workflows/build-thesis.yml`) uploads `masterthesis-pdf` artifact.
- Title page with HHU logo (`figures/logos/hhu-logo.png`), English institute name, British date format (2026-11-04).
- British English set as house style (babel `british`, custom `\today`).

## Writing status

| Part | Status |
|---|---|
| Title page, metadata | done except submission date and second-examiner confirmation |
| Abstract, acknowledgements | placeholder |
| Ch. 1 Introduction – Ch. 8 Conclusion | section headings + `\placeholder` only |
| Appendix (prompts, rubrics, supplementary results) | placeholder |
| Declaration | German HHU wording; **build error**, see below |
| Bibliography | `references.bib` placeholder, Zotero export not set up yet, no citations |

## Literature & analysis

- `lit/papers/`: 6 seed papers (I-TPACK agency, Velander, FACET, LessonBuilder, Wang et al. review, Shiksha Copilot). No reading notes in `lit/notes/` yet.
- `analysis/`: folder structure only; no data, scripts or Python environment.

## Open issues

1. **Build error:** `frontmatter/declaration.tex:19` uses `\thesisCity`, which is not defined in `config/metadata.tex`. The local PDF is still produced, but CI runs with `-halt-on-error`, so the GitHub build will fail. Fix: add `\newcommand{\thesisCity}{Düsseldorf}` to the metadata file.
2. `\thesisSubmissionDate` is still a placeholder.
3. Confirm with supervisor: Tim Kaiser as second examiner; whether HHU CS prescribes a title page; declaration wording/language and whether an AI-use statement is required.
4. Ethics, consent and GDPR for real-user studies (`planning/ethics-and-data-plan.md`, pinned) — open, must be resolved before any data collection.
5. Research questions RQ1–RQ3 not yet defined (to follow from the literature matrix).
6. Logo is a 1277 px PNG; replace with the official vector version (PDF/SVG) for print.
7. Untracked `masterthesis-pdf.zip` and `masterthesis-pdf/` (downloaded CI artifact) in the repo root: delete or add to `.gitignore`.

## Next steps

1. Fix the build error (issue 1) and commit the current changes.
2. Set up the Zotero collection + Better BibLaTeX auto-export.
3. Fill the literature matrix for the 6 seed papers, then search for the remaining 14–24.
4. Draft research questions and discuss them with the supervisor together with the open confirmations (issue 3).
