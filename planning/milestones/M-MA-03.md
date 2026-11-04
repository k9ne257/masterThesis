# M-MA-03 — Literature Review & Research Gap

← [Milestone index](milestone.md)

| Field | Value |
|---|---|
| Workstream | A (scientific research) · C (Ch. 3) |
| Baseline period | Nov 2026 |
| Planned period (revised) | 09 Nov – 04 Dec 2026 |
| Status | `IN_PROGRESS` |
| Actual completion | — |
| Depends on | M-MA-01 |
| Supervisor gate | findings reviewed at G2 (M-MA-04) |
| Last updated | 4 November 2026 |

## 1. Scientific objective

Carry out a structured, documented literature review across the five streams, compare the generation and evaluation methods of existing work, and state the research gap with its supporting **and** contradicting evidence. The gap must be strong enough to justify the research questions approved in M-MA-04.

## 2. Motivation and relevance

The focused analysis so far (6 full-text and 5 abstract-level sources) does **not** support a *capability* gap: several systems already implement review, editing and feedback-driven regeneration. It supports only a qualified *evaluation* gap: controlled, blinded measurement of artefact quality and of judge–human agreement. A sample of 11 sources is too small to defend this claim in front of examiners.

## 3. Schedule

- Start: 9 November 2026
- End: 4 December 2026, so that the gap statement is available for the RQ decision at G2 (by 11 December 2026)

## 4. Current status (as of 4 November 2026)

- First draft of Ch. 3 (`thesis/chapters/03-related-work.tex`, sections 3.1–3.6 with a comparison table and gap section), based on the focused sample. It says explicitly that it is bounded by this sample.
- `planning/research/hitl-related-work-matrix.md`: dimensions D1–D6, evidence codes, assessment of 7 candidate gaps.
- No search protocol, no screening log; `lit/literature-matrix.md` cells are `TODO`.

## 5. Prerequisites and dependencies

[M-MA-01](M-MA-01.md): seed papers, stream coverage table, Zotero.

## 6. Tasks

- [ ] **M-MA-03.1** Define the search questions and keyword sets per stream (with synonyms, e.g. "LLM-as-a-judge", "automatic evaluation", "lesson plan generation", "instructional design", "teacher-in-the-loop"). *Outcome:* `lit/search-protocol.md` §1.
- [ ] **M-MA-03.2** Select databases and inclusion/exclusion criteria: e.g. ACM DL, IEEE Xplore, Scopus or Web of Science (via HHU access), ERIC, arXiv; publication window; peer-review status (preprints allowed but marked); language; artefact type (generated *instructional content*, not only feedback or grading). *Outcome:* `lit/search-protocol.md` §2. Decision D-03 (review type) recorded.
- [ ] **M-MA-03.3** Run the searches, screen titles/abstracts and then full texts, and log the counts per stage and the exclusion reasons. *Outcome:* screening log (`lit/screening-log.csv` or a table in the protocol); target of 20–30 included papers (target from `MA_notes.pdf`).
- [ ] **M-MA-03.4** Fill the comparison matrix (`lit/literature-matrix.md`) for all included papers: system, users, artefact, model/architecture, study design, participants, metrics, findings, limitations. *Outcome:* no `TODO` left in the core columns.
- [ ] **M-MA-03.5** Compare generation methods (single-call, structured, multi-agent, retrieval-grounded, human-in-the-loop) and evaluation methods (expert ratings, teacher self-report, LLM judge, agreement statistics, blinding). *Outcome:* a methods comparison table (Ch. 3 §3.5).
- [ ] **M-MA-03.6** Read in full the sources that are only checked at abstract level and are central to the gap: LessonPlanner (Fan et al. 2024), Ripplet (Cui et al. 2026), Borchers et al. (2026), plus the stream-4 candidates. *Outcome:* the evidence codes in the HITL matrix are updated from abstract to full-text level.
- [ ] **M-MA-03.7** Re-assess the candidate gaps (HITL matrix, "Candidate gaps" table) on the full sample; keep the "supporting / contradicting evidence / verdict" format. *Outcome:* a gap statement of at most one page.
- [ ] **M-MA-03.8** Revise the Ch. 3 draft to cover the full sample. Drop the "bounded by this sample" caveat only if the search protocol justifies it. *Outcome:* Ch. 3 draft v2 builds without errors.
- [ ] **M-MA-03.9** Review the findings with the supervisor (can be combined with G2). *Outcome:* feedback recorded.

## 7. Expected outputs and artefacts

- `lit/search-protocol.md` (search questions, databases, criteria, date of each search)
- Screening log with counts per stage
- Completed `lit/literature-matrix.md`; reading notes in `lit/notes/<citekey>.md`
- Gap statement; Ch. 3 draft v2

## 8. Acceptance criteria (Definition of Done)

- At least 20 included papers, each with a filled matrix row and a verified Zotero entry.
- The search is reproducible from the protocol (databases, query strings, dates, criteria).
- The gap statement cites supporting and contradicting evidence and states its limits.
- Ch. 3 builds; every claim about a paper uses the evidence codes (demonstrated / described / not reported / absent).

## 9. Verification / supporting evidence

Protocol, screening log, matrix, Zotero library, and the Ch. 3 diff in Git.

## 10. Risks and mitigations

| Risk | Mitigation |
|---|---|
| The full sample closes the evaluation gap (e.g. a study already compares judge and human ratings on lesson content) | Treat this as a result: narrow the gap (e.g. source-grounded course material, specific rubric dimensions) or build on that study; decide at G2 |
| The search explodes in volume | Fixed time box (4 weeks); stream 4 and closely related systems first; snowballing from the 6 seed papers |
| Fast-moving field (2026 preprints) | Record the search date; final update search in M-MA-11 |

## 11. Supervisor review requirements

The gap statement is discussed at G2 together with the RQs. Ask the supervisor whether a structured (documented, non-PRISMA) review is sufficient or whether a systematic review is expected (decision D-03).

## 12. Thesis chapter connections

Ch. 3 Related Work (main), Ch. 2 Background (definitions), Ch. 1 Introduction (problem statement).

## 13. Next milestone / handoff

→ [M-MA-04](M-MA-04.md): the gap statement is the input for the RQ decision. The evaluation-method comparison (M-MA-03.5) feeds the rubric and agreement design in [M-MA-05](M-MA-05.md).
