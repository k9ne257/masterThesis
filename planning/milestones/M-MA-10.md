# M-MA-10 — Thesis Writing & Scientific Discussion (parallel workstream)

← [Milestone index](milestone.md)

| Field | Value |
|---|---|
| Workstream | **C (thesis documentation)** |
| Baseline period | Nov 2026 – Mar 2027 |
| Planned period (revised) | 04 Nov 2026 – 24 Mar 2027 (complete draft 8 March 2027) |
| Status | `IN_PROGRESS` |
| Actual completion | — |
| Depends on | runs parallel to M-MA-01 … M-MA-09; each chapter depends on the milestone that produces its content |
| Supervisor gate | drafts reviewed at G2–G5; complete draft at G6 (M-MA-11) |
| Last updated | 4 November 2026 |

## 1. Scientific objective

Write the thesis continuously alongside the research, so that each chapter is drafted as soon as its content exists and only Results, Discussion, Conclusion and the abstract depend on the final data.

## 2. Motivation and relevance

Writing that starts only after the experiments is the most common cause of a rushed final month. Early chapters also show the supervisor the scientific framing in time to correct it.

## 3. Schedule

Writing runs the whole period. Chapter deadlines are in the task list below; the complete draft is due on Monday 8 March 2027.

## 4. Current status (as of 4 November 2026)

| Part | Status | Evidence |
|---|---|---|
| LaTeX scaffold, CI, title page | done | commits up to `a578ebd`; `README.md` |
| Ch. 3 Related Work | first draft on 6 full-text + 5 abstract-level sources | `thesis/chapters/03-related-work.tex` (commit `9f1175b`) |
| Ch. 4 Design and Implementation of Ogun | first draft (about 5,300 words, 5 TikZ diagrams) | `thesis/chapters/04-system-design.tex` (commits `a578ebd`, `0ec3cdc`) |
| Ch. 1, 2, 5–8, abstract, appendix | headings and `\placeholder` only | chapter files |
| Bibliography | 13 interim entries; Zotero not set up | `thesis/bibliography/manual.bib` |
| CI build | at risk: the committed `config/packages.tex` and `04-system-design.tex` reference `bibliography/manual.bib` and `figures/diagrams/hitl-refinement.tex`, which are staged but not committed (checked 4 November 2026, after commit `e3cce16`); the logo is committed | `git status`; CI run not checked |

## 5. Prerequisites and dependencies

See the "depends on" column in the task list and the chapter mapping in [milestone.md](milestone.md).

## 6. Tasks

- [x] **M-MA-10.1** LaTeX scaffold, local build and CI. *Evidence:* commits `0b5505f`, `25d6999`, `f8bfd71`.
- [x] **M-MA-10.2** First draft of Ch. 4 (system as implemented, status per component). *Evidence:* `04-system-design.tex`.
- [x] **M-MA-10.3** First draft of Ch. 3 on the focused sample. *Evidence:* `03-related-work.tex`.
- [ ] **M-MA-10.4** Commit the remaining referenced files (`thesis/bibliography/manual.bib`, `thesis/figures/diagrams/hitl-refinement.tex`) and confirm a green CI run. *Outcome:* green CI run. *Depends on:* —. *Due:* 9 November 2026.
- [ ] **M-MA-10.5** Ch. 2 Background draft (GenAI and LLMs, AI in education, instructional design, evaluation of LLM output). *Depends on:* M-MA-03. *Due:* 18 December 2026.
- [ ] **M-MA-10.6** Ch. 3 v2 on the full literature sample. *Depends on:* M-MA-03.8. *Due:* 11 December 2026.
- [ ] **M-MA-10.7** Ch. 1 Introduction v1 (motivation, problem, approved RQs, contributions as *intended*). *Depends on:* G2. *Due:* 18 December 2026; final version in March.
- [ ] **M-MA-10.8** Ch. 5 Methodology draft from protocol v1.0, updated to v1.1 after the pilot. *Depends on:* M-MA-05, M-MA-07. *Due:* 15 January 2027 (v1.0), 29 January 2027 (v1.1).
- [ ] **M-MA-10.9** Ch. 4 updated to the frozen Ogun commit (remove branch caveats that no longer apply; keep the status table honest). *Depends on:* M-MA-06.13. *Due:* 29 January 2027.
- [ ] **M-MA-10.10** Ch. 6 Results from the generated figures and tables only. *Depends on:* M-MA-09. *Due:* 5 March 2027.
- [ ] **M-MA-10.11** Ch. 7 Discussion, including limitations and threats to validity as they actually occurred (pre-drafted from the M-MA-05.15 threats table). *Depends on:* M-MA-09.8, G5. *Due:* 8 March 2027.
- [ ] **M-MA-10.12** Ch. 8 Conclusion and future work; abstract. *Due:* 8 March 2027.
- [ ] **M-MA-10.13** Appendix: prompts (by template hash), rubric, rating form, supplementary results. *Due:* 8 March 2027.
- [ ] **M-MA-10.14** Complete draft (all chapters, no `\placeholder`, `\citeneeded` or `\verifyimpl` left) sent for G6. *Due:* 8 March 2027.

## 7. Expected outputs and artefacts

Chapter drafts in `thesis/chapters/`, a bibliography exported from Zotero, generated figures and tables, a complete draft PDF from CI.

## 8. Acceptance criteria (Definition of Done)

- All chapters drafted; the build finishes without errors or undefined references.
- No drafting markers left (`\placeholder`, `\todo`, `\citeneeded`, `\verifyimpl`).
- Every result in the text traces to a script; every citation to a verified entry.

## 9. Verification / supporting evidence

CI build log, a `grep` for drafting macros returning nothing, the Git history per chapter.

## 10. Risks and mitigations

| Risk | Mitigation |
|---|---|
| LaTeX/build failures close to submission | Commit often; CI on every push; fix failing builds immediately |
| Early chapters go stale when the scope changes | Revise Ch. 1/3/5 after each gate; a short changelog in the commit messages |
| Results written before the analysis is final | Ch. 6 is written only from the generated tables and figures |
| Chapter structure does not match the provisional 10-part structure | Decide at G2 (D-18); the current scaffold has 8 chapters with limitations inside Ch. 5/7 |

## 11. Supervisor review requirements

Drafts are sent with the gate material: Ch. 3 at G2, Ch. 5 at G3/G4, Ch. 6–7 at G5, the complete draft at G6.

## 12. Thesis chapter connections

All chapters. See the chapter mapping in [milestone.md](milestone.md).

## 13. Next milestone / handoff

→ [M-MA-11](M-MA-11.md): the complete draft goes to the final review.
