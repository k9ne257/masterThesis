# M-MA-01 — Research Landscape & Preliminary Literature

← [Milestone index](milestone.md)

| Field | Value |
|---|---|
| Workstream | A (scientific research) |
| Baseline period | 13 Oct – 10 Nov 2026 |
| Planned period (revised) | 13 Oct – 13 Nov 2026 |
| Status | `IN_PROGRESS` |
| Actual completion | — |
| Depends on | M-MA-00 (topic direction) |
| Supervisor gate | none (feeds G1) |
| Last updated | 4 November 2026 |

## 1. Scientific objective

Get a first, documented overview of the research landscape: which kinds of teacher-focused generative-AI systems exist, how they are evaluated, and in which of the five literature streams the thesis has coverage. The output is a basis for the roadmap and for the structured search in M-MA-03. It is not the literature review itself.

The five streams (from `MA_notes.pdf`, also in `lit/literature-matrix.md`):
1. teacher-centred GenAI / human–AI collaboration
2. AI-supported instructional design
3. teacher agency and human-in-the-loop AI
4. educational content quality, LLM-as-a-judge and human evaluation
5. teacher–AI interaction

## 2. Motivation and relevance

The research questions and the claimed research gap must come from the literature, not from what Ogun happens to do. An early landscape scan shows whether the candidate gap exists before effort goes into experiments.

## 3. Schedule

- Planned start: 13 October 2026
- Baseline end: 10 November 2026; revised end: 13 November 2026 (Friday), so that the scan of stream 4 can be finished before the roadmap review.

## 4. Current status (as of 4 November 2026)

| Item | Evidence |
|---|---|
| 6 seed papers collected as PDFs | `lit/papers/` |
| Bibliographic metadata of the seed papers verified against the PDFs; 7 further entries checked on publisher/arXiv pages or taken from a reference list (marked "secondary") | `thesis/bibliography/manual.bib` (13 entries, `x-provenance` per entry) |
| Focused human-in-the-loop analysis: 6 papers in full, 5 at abstract level; candidate gaps assessed | `planning/research/hitl-related-work-matrix.md` |
| Literature matrix created; seed rows present, analytical cells still `TODO` | `lit/literature-matrix.md` |
| Stream 4 (LLM-as-a-judge, judge–human agreement) | Only Zheng et al. (2023) verified; three arXiv candidates found, metadata **not verified** |
| Zotero + Better BibTeX | Not set up (`references.bib` empty) |

The four starting references named in the planning brief are verified entries in `manual.bib`: Shiksha Copilot (`dennison2026shiksha`, PACM HCI 10(2), CSCW038), FACET (`gonnermannmuller2026facet`, arXiv 2508.11401 v5, preprint), LessonBuilder (`yasir2026lessonbuilder`, arXiv 2610.12834, preprint) and Beyond Operational Skills (`velander2026beyond`, Computers and Education Open 10, 100371).

## 5. Prerequisites and dependencies

The topic direction from M-MA-00. No other dependencies.

## 6. Tasks

- [x] **M-MA-01.1** Collect seed papers on teacher–GenAI collaboration. *Evidence:* 6 PDFs in `lit/papers/`.
- [x] **M-MA-01.2** Verify the bibliographic metadata of the seed papers against primary records. *Evidence:* `manual.bib`, `x-provenance` fields.
- [x] **M-MA-01.3** Analyse human involvement in the seed systems (6 full text, 5 abstract level). *Evidence:* `planning/research/hitl-related-work-matrix.md`.
- [ ] **M-MA-01.4** Map each of the five streams to an initial keyword list and record which streams have fewer than two sources. *Outcome:* a coverage table added to `lit/literature-matrix.md`.
- [ ] **M-MA-01.5** Screen 3–5 stream-4 sources (LLM-judge reliability, judge–teacher agreement, faithfulness and source grounding) at abstract level; verify metadata before adding them to `manual.bib`. *Outcome:* stream 4 has at least 3 verified candidates.
- [ ] **M-MA-01.6** Set up Zotero + Better BibTeX and import `manual.bib` with the same citation keys. *Outcome:* `references.bib` auto-exported; build still error-free.
- [ ] **M-MA-01.7** Write a half-page landscape summary that states what is established, what is contested and what is open. *Outcome:* used in §2 of the roadmap (`planning/roadmap/roadmap.tex`).

## 7. Expected outputs and artefacts

- Coverage table per stream (in `lit/literature-matrix.md`)
- Verified stream-4 candidates in `manual.bib` or Zotero
- Operational Zotero export
- Landscape summary in the roadmap

## 8. Acceptance criteria (Definition of Done)

- Every stream has at least two identified candidate sources with verified metadata.
- All citation metadata has a recorded provenance.
- Streams with weak coverage are listed explicitly as input for M-MA-03.

## 9. Verification / supporting evidence

`manual.bib`/Zotero entries with provenance, the coverage table, and the roadmap section.

## 10. Risks and mitigations

| Risk | Mitigation |
|---|---|
| The seed set is biased towards HCI/CSCW lesson-planning papers | Stream-4 screening (M-MA-01.5) and the structured search in M-MA-03 |
| Preprints (FACET, LessonBuilder) change or remain unreviewed | Cite the version used; mark the peer-review status in the text |
| Metadata typed from memory | Rule in `ai/rules.md` §2: metadata only from primary records |

## 11. Supervisor review requirements

None separately. The landscape summary is reviewed as part of the roadmap at G1.

## 12. Thesis chapter connections

Ch. 2 Background (terminology), Ch. 3 Related Work (seed sample; first draft already exists).

## 13. Next milestone / handoff

→ [M-MA-02](M-MA-02.md) (roadmap) and [M-MA-03](M-MA-03.md) (structured literature review, which takes over the coverage gaps).
