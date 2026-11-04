# Current State

Status snapshot of the thesis. Durable rules are in [rules.md](rules.md), writing style in [writing-style.md](writing-style.md), Ogun evidence in [ogun-audit.md](ogun-audit.md). Update this file after meaningful progress, and keep dates absolute.

**Last updated:** 2026-11-04

## Timeline

The detailed plan lives in [planning/milestones/milestone.md](../planning/milestones/milestone.md) (M-MA-00 … M-MA-11, gates G1–G6, decision log, risk register); the supervisor-facing roadmap is `planning/roadmap.pdf` (source `planning/roadmap/roadmap.tex`, v0.9 of 4 November 2026). That index is the source of truth for dates and statuses; the table below is a short summary.

| Milestone | Target | Status |
|---|---|---|
| Thesis registration | Nov/Dec 2026 | open |
| Chapter 4 (system design) | first draft | **drafted 2026-11-04**, see below |
| Literature matrix (20–30 papers) | next | 6 seed papers listed, all cells `TODO` |
| Hand-in | before end of March 2027 (~6 months after registration) | — |

## Done

- Repository, README, VS Code setup (LaTeX Workshop, LTeX+ in `en-GB`).
- LaTeX scaffold in `thesis/` (scrreprt, latexmk + Biber, output `thesis/build/`), chapter skeleton 01–08, appendix, glossary/acronyms.
- GitHub Actions build (`.github/workflows/build-thesis.yml`) uploads `masterthesis-pdf` artifact.
- Title page with HHU logo (`figures/logos/hhu-logo.png`), English institute name, British date format.
- British English set as house style (babel `british`, custom `\today`).
- `\thesisCity` defined (2026-11-04): local build finishes with exit code 0, no errors, no undefined references, no overfull boxes.
- Read-only audit of the Ogun repositories → [ogun-audit.md](ogun-audit.md) (inventory, claim check, 10 doc discrepancies).
- Chapter 4 first draft (`thesis/chapters/04-system-design.tex`, ~5,300 words incl. figures) with 4 TikZ diagrams in `thesis/figures/diagrams/`, 3 listings, 2 tables.
- HITL pass (2026-11-04): focused literature analysis (6 papers full text, 5 abstract level) → `planning/research/hitl-related-work-matrix.md`; experiment options + RQ recommendation → `planning/research/hitl-experimental-design.md`; HITL code re-audit added to `ogun-audit.md`.
- Chapter 3 first draft (sections 3.1–3.6, comparison table, capability vs evaluation gap); interim bibliography `thesis/bibliography/manual.bib` (13 verified entries).
- Chapter 4 extended: §4.5 prompt construction, new §4.6 Human-in-the-Loop Authoring and Refinement (+ TikZ `hitl-refinement.tex`), status table and limitations updated.
- Drafting macros: `\citeneeded{}` (orange), `\verifyimpl{}` (red), `\placeholder{}`; TikZ loaded; acronyms JPA, JSON, REST, SHA-256, SSRF, UI, PDF.

## Writing status

| Part | Status |
|---|---|
| Title page, metadata | done except submission date and second-examiner confirmation |
| Abstract, acknowledgements | placeholder |
| Ch. 1–2 | section headings + `\placeholder` only |
| **Ch. 3 Related Work** | **first draft** (HITL focus); 2 placeholders, 1 citation needed; sample must be extended with the literature matrix |
| **Ch. 4 Design and Implementation of Ogun** | **first draft**; 9 open markers (2 citations needed, 4 verify, 3 decisions) |
| Ch. 5–8 | section headings + `\placeholder` only |
| Appendix | placeholder |
| Declaration | German HHU wording, builds |
| Bibliography | 13 interim entries in `manual.bib` (provenance per entry); `references.bib` (Zotero) still empty |

## Open issues

1. **Nothing committed yet** since `f8bfd71`: logo (`thesis/figures/logos/`, untracked; the committed title page already references it, so CI fails until it is committed), metadata/packages/layout/glossary/commands, Chapter 4, diagrams, `ai/` files.
2. **Ogun branches unmerged:** evaluation subsystem only on `feature/ogun-ai`, checkpoints only on `feature/course-generation`. Chapter 4 must be re-audited against one merged, tagged commit.
3. **LLM judge never run live**; default judge model `gpt-5.6-luna` unconfirmed.
4. **Generation sampling not controlled** (no temperature/seed); decide for the experiments (needs an Ogun change).
5. **No research rubric** (only the product rubric `ogun-course-quality` v1); **no `Experiment` entity** (M-AI.4 designed only).
6. MULTI_STAGE output includes creator edits → affects the strategy comparison design in Ch. 5.
7. `\thesisSubmissionDate` is `[\today]` placeholder.
8. Confirm with supervisor: second examiner; title page rules; declaration language; AI-use statement.
9. Ethics, consent and GDPR for real-user studies (`planning/ethics-and-data-plan.md`) — open.
10. Research questions not approved. Recommendation for supervisor (3 RQs: automated strategies / human refinement / judge agreement) in `planning/research/hitl-experimental-design.md` §6.
13. **HITL instrumentation gaps in Ogun** for Experiment B: judge cannot evaluate refinement rounds; no edit history/time between rounds.
14. Literature: a *capability* gap is not supported; a qualified *evaluation* gap is (see matrix). Re-check after the full literature matrix.
11. Logo is a 1277 px PNG; replace with vector version for print.
12. Untracked `masterthesis-pdf.zip` / `masterthesis-pdf/` in repo root: delete or `.gitignore`.

## Next steps

0. Roadmap v0.9 + milestone system created 2026-11-04 (M-MA-02): self-review, send to supervisor by 9 Nov, G1 meeting by 20 Nov 2026.
1. Review the Chapter 4 draft; commit everything (including the logo) so CI is green again.
2. Set up Zotero + Better BibLaTeX; resolve the two `\citeneeded` markers in Ch. 4.
3. Supervisor meeting: RQ proposal, HITL study scope (participants, ethics), research rubric.
4. Fill the literature matrix; read Ripplet, LessonPlanner, SimStep, Borchers et al. in full; screen LLM-judge-vs-teacher studies.
4. In Ogun (separate decision, not from the thesis repo): merge branches, run the first real judge evaluation, decide on sampling control, research rubric and `Experiment`.
5. Draft Chapter 5 on top of the implemented components.
