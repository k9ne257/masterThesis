# Current State

Status snapshot of the thesis. Durable rules are in [rules.md](rules.md), writing style in [writing-style.md](writing-style.md), Ogun evidence in [ogun-audit.md](ogun-audit.md). Update this file after meaningful progress, and keep dates absolute.

**Last updated:** 2026-11-17 (evaluation integration, uncommitted; see [planning/changes/2026-11-17-evaluation-integration.md](../planning/changes/2026-11-17-evaluation-integration.md))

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
- Evaluation integration (2026-11-17, **not committed**): Ogun evaluation subsystem re-audited at `feature/ogun-ai` `205381f` (repos moved to `Documents/webfreyServices/ogun/`); first live judge smoke test checked read-only (7 evaluations, 1 run). Ch. 3 §3.4 extended (rubric-based LLM evaluation, judge limitations, reliability/validity, teacher intervention); Ch. 4 §4.7 rewritten; Ch. 5 first full provisional draft; 18 new verified entries in `manual.bib`; acronyms ICC, RQ; decisions D-19–D-23 and traceability matrix in `milestone.md` §12.

## Writing status

| Part | Status |
|---|---|
| Title page, metadata | done except submission date and second-examiner confirmation |
| Abstract, acknowledgements | placeholder |
| Ch. 1–2 | section headings + `\placeholder` only |
| **Ch. 3 Related Work** | **first draft** (HITL focus + evaluation methodology §3.4, 2026-11-17); 2 placeholders, 1 citation needed (contamination); LLM-evaluation sources at abstract level only; sample must be extended with the literature matrix |
| **Ch. 4 Design and Implementation of Ogun** | **first draft**; §4.7 evaluation rewritten 2026-11-17 against `205381f`; open markers: citation needed 1 (modular monolith), verify 5, placeholders 2 |
| **Ch. 5 Research Methodology** | **provisional first draft** (2026-11-17), all 9 sections; RQs not approved (G2); 13 `\placeholder` tied to decisions D-xx, 3 citations needed (cluster bootstrap, ordinal mixed models, ordinal effect size) |
| Ch. 6–8 | section headings + `\placeholder` only |
| Appendix | placeholder |
| Declaration | German HHU wording, builds |
| Bibliography | 13 interim entries in `manual.bib` (provenance per entry); `references.bib` (Zotero) still empty |

## Open issues

1. ~~Nothing committed~~ resolved: logo and chapters committed (last commit `1ff976a`, 2026-11-05). The 2026-11-17 evaluation integration is **uncommitted** (by request).
2. **Ogun branches unmerged:** evaluation subsystem only on `feature/ogun-ai`, checkpoints only on `feature/course-generation`. Chapter 4 must be re-audited against one merged, tagged commit.
3. **LLM judge only smoke-tested** (2026-11-17): one BASIC run, 7 evaluations (6 completed, 1 `JUDGE_OUTPUT_INVALID`), three judge models; model defaults changed several times that day. Not usable as results. Judge models for the study: D-05.
15. **RQ-S split proposed** (RQ-S1 reliability, RQ-S2 validity) and H-P1 (STRUCTURED > BASIC on source grounding) — for G2, not approved.
16. **Product rubric anchors only 1/3/5** and its judge prompt is healthcare-specific; research rubric must anchor every point (D-07).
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
