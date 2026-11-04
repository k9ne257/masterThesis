# M-MA-00 — Thesis Initiation & Supervisor Alignment

← [Milestone index](milestone.md)

| Field | Value |
|---|---|
| Workstream | A (scientific research) · C (thesis documentation) |
| Baseline period | 08 – 20 Oct 2026 |
| Planned period (revised) | 08 Oct – 20 Nov 2026 (open formal items close at gate G1) |
| Status | `IN_PROGRESS` |
| Actual completion | — |
| Depends on | — |
| Supervisor gate | none (feeds G1) |
| Last updated | 4 November 2026 |

## 1. Scientific objective

Establish the formal and organisational basis of the thesis: who supervises and examines it, what the provisional topic is, which formal rules apply, and what the agreed next step is. This milestone produces no scientific result; it makes sure later results can be submitted.

## 2. Motivation and relevance

Formal requirements (examiner eligibility, registration date, processing period, title rules, declaration language, AI-use statement) set the time frame. If they are unknown, the March 2027 target cannot be checked against the actual deadline.

## 3. Schedule

- Planned start: 8 October 2026 (initial supervisor meeting)
- Baseline end: 20 October 2026
- Revised end: 20 November 2026. The formal items below are still open, so the baseline end date has passed without the milestone being complete. This is recorded as a schedule deviation, not hidden.

## 4. Current status (as of 4 November 2026)

| Item | Evidence | Assessment |
|---|---|---|
| Initial supervisor meeting on 8 October 2026; agreed outcome: prepare a research roadmap, review it with the supervisor, then execute the agreed plan | Candidate's account; **no written minutes in the repository** | Held (reported), not documented |
| Repository, LaTeX scaffold, CI build | Git history from `3d909ba` (first commit) to `a578ebd`, all dated 4 November 2026; `.github/workflows/build-thesis.yml` | Done |
| Working conventions (British English, honesty rules, LaTeX conventions) | `ai/rules.md` | Done |
| First examiner | Prof. Dr. Markus Kollmann, proposed; `thesis/config/metadata.tex` | **Not confirmed in writing** |
| Second examiner | Day-to-day supervisor; recorded in `metadata.tex` as Tim Kaiser, M.Sc., with the note "confirm eligibility" | **Not confirmed** |
| Formal registration | Planned Nov/Dec 2026 (project notes) | **Not registered**; procedure not documented |

## 5. Prerequisites and dependencies

None. M-MA-02 (roadmap approval) depends on this milestone for the examiner set-up and the formal deadline.

## 6. Tasks

- [x] **M-MA-00.1** Hold the initial supervisor meeting (8 October 2026). *Outcome:* topic direction and next step (roadmap) agreed. *Evidence:* candidate's report only.
- [ ] **M-MA-00.2** Write the minutes of the 8 October meeting retrospectively in `planning/meetings/2026-10-08.md`, marked "reconstructed on <date>". *Outcome:* agreed points and open questions on record.
- [x] **M-MA-00.3** Set up the thesis repository with LaTeX scaffold, local build and CI. *Evidence:* commits `0b5505f`, `25d6999`, `f8bfd71` (4 November 2026).
- [x] **M-MA-00.4** Write down working rules for language, honesty and conventions. *Evidence:* `ai/rules.md`.
- [ ] **M-MA-00.5** Get written confirmation that Prof. Kollmann will act as first examiner. *Outcome:* e-mail or form on file (store in `analysis/data/private/` or outside Git if personal).
- [ ] **M-MA-00.6** Confirm the second examiner's name and formal eligibility under the examination regulations. *Outcome:* `\thesisSecondExaminer` in `metadata.tex` confirmed or corrected.
- [ ] **M-MA-00.7** Clarify the registration procedure with the examination office: form, required signatures, earliest/latest registration date, processing period, extension rules. *Outcome:* `planning/formal-requirements.md` with sources (regulation section or office e-mail).
- [ ] **M-MA-00.8** Clarify the formal thesis requirements: thesis language (English), title page, declaration wording and language, statement on the use of AI tools, length expectations, submission format (print and/or digital). *Outcome:* the same file, one row per requirement, with its source.

## 7. Expected outputs and artefacts

- `planning/meetings/2026-10-08.md` (reconstructed minutes)
- `planning/formal-requirements.md` (registration and submission rules, with sources)
- Confirmed examiner fields in `thesis/config/metadata.tex`

## 8. Acceptance criteria (Definition of Done)

- Both examiners confirmed in writing.
- Registration procedure, processing period and the resulting latest submission date are documented, each with its source.
- Minutes of the initial meeting exist and are marked as reconstructed.

## 9. Verification / supporting evidence

Written confirmations (e-mail or form), the formal-requirements note with sources, and Git history of `metadata.tex`.

## 10. Risks and mitigations

| Risk | Mitigation |
|---|---|
| The second examiner is not formally eligible | Ask now (M-MA-00.6); if not eligible, agree an alternative before registration |
| The processing period is shorter than assumed | M-MA-00.7 before G1; adjust the registration date (M-MA-02.8) |
| Formal requirements discovered late (e.g. AI-use statement) | Collect all of them now in one file (M-MA-00.8) |

## 11. Supervisor review requirements

Confirm the examiners and discuss registration timing at G1 (see M-MA-02).

## 12. Thesis chapter connections

Title page, metadata, declaration (`thesis/frontmatter/`), and the AI-use statement if required.

## 13. Next milestone / handoff

→ [M-MA-02](M-MA-02.md): the formal deadline and examiner set-up feed the roadmap review. Runs in parallel with [M-MA-01](M-MA-01.md).
