# Master's Thesis — Milestone Index & Progress Tracker

This is the single source of truth for thesis progress. The detailed specifications are in the `M-MA-*.md` files in this folder, and the supervisor-facing summary is in [`../roadmap.pdf`](../roadmap.pdf) (source: [`../roadmap/roadmap.tex`](../roadmap/roadmap.tex)). A month-by-month forecast is in [`../timeline.pdf`](../timeline.pdf) (source: [`../timeline/timeline.tex`](../timeline/timeline.tex)); keep its dates in sync with §3. The moving project state for AI assistants stays in [`../../ai/current-state.md`](../../ai/current-state.md).

**Last updated:** 17 November 2026 (decisions D-19–D-23, traceability §12; statuses otherwise as of 4 November) · **Roadmap version:** 0.9 (draft for G1)

**Status rules:** `NOT_STARTED` · `IN_PROGRESS` · `BLOCKED` · `IN_REVIEW` · `DONE`. A milestone becomes `DONE` only when its acceptance criteria are met **and** the evidence is linked in its file. A milestone does not become `DONE` because its planned end date has passed. Retrospective entries (October 2026) separate documented evidence from the candidate's own account.

---

## 1. Project overview

| Item | Value |
|---|---|
| Working title (provisional) | *Design and Evaluation of an LLM-Based Teacher-Focused Educational Content Authoring System* |
| Title in the LaTeX metadata (to be aligned at G2) | *Teacher-Centred, Source-Grounded Generative AI for Educational Content Authoring* (`thesis/config/metadata.tex`) |
| Candidate | Aaron Agyeman Duah Frey |
| University / programme | Heinrich Heine University Düsseldorf · MSc Computer Science |
| Research group | Mathematical Modelling of Biological Systems (Prof. Dr. Markus Kollmann) |
| First examiner | Prof. Dr. Markus Kollmann — **proposed, written confirmation pending** (M-MA-00.5) |
| Second examiner | Day-to-day supervisor; recorded as Tim Kaiser, M.Sc. — **name and eligibility to be confirmed** (M-MA-00.6) |
| Planning start | 8 October 2026 (initial supervisor meeting). This is the start of research planning, **not** the registration date |
| Formal registration | **Not registered.** Planned Nov/Dec 2026; procedure and processing period to be documented (M-MA-00.7); date decided at G1 (D-17) |
| Target submission | Internal target Wednesday 24 March 2027 (buffer until 31 March 2027). The formal deadline follows from the registration date and is not yet known |
| Research scope | Generation and evaluation of educational content with LLMs; Ogun is the experimental platform, not the contribution |
| Current phase | Research planning and scoping (M-MA-02); preparatory literature and system documentation exist |

### Workstreams

| Stream | Content | Milestones |
|---|---|---|
| **A. Scientific research** | literature, research questions, hypotheses, methodology, evaluation, analysis | M-MA-00 … M-MA-05, M-MA-07 … M-MA-09 |
| **B. Experimental software** | research-specific Ogun functionality, generation and evaluation pipelines, experiment execution, export, reproducibility | M-MA-06 (plus execution in M-MA-07/08) |
| **C. Thesis documentation** | LaTeX chapters, bibliography, figures, tables, results, revision, submission | M-MA-10, M-MA-11 |

Ogun functionality is built only for a numbered research requirement (see [M-MA-06](M-MA-06.md) §6). Billing, marketing, organisation administration, authentication, production deployment and mobile apps are out of the thesis scope. The Ogun repositories are never modified from this repository.

---

## 2. Milestone dashboard

Baseline = the dates from the initial planning brief; Planned = the revised dates after the feasibility check (§4).

| ID | Milestone | Stream | Status | Baseline | Planned (revised) | Actual | Depends on | Key deliverables | Gate | Spec |
|---|---|---|---|---|---|---|---|---|---|---|
| M-MA-00 | Thesis Initiation & Supervisor Alignment | A, C | `IN_PROGRESS` | 08–20 Oct 2026 | 08 Oct – 20 Nov 2026 | — | — | confirmed examiners, formal-requirements note, meeting minutes | — | [M-MA-00](M-MA-00.md) |
| M-MA-01 | Research Landscape & Preliminary Literature | A | `IN_PROGRESS` | 13 Oct – 10 Nov 2026 | 13 Oct – 13 Nov 2026 | — | M-MA-00 | stream coverage table, verified seed bibliography, Zotero | — | [M-MA-01](M-MA-01.md) |
| M-MA-02 | Research Proposal & Roadmap Approval | A, C | `IN_PROGRESS` | 04–20 Nov 2026 | 04–20 Nov 2026 | — | M-MA-00, M-MA-01 | `roadmap.pdf` v1.0, G1 minutes | **G1** | [M-MA-02](M-MA-02.md) |
| M-MA-03 | Literature Review & Research Gap | A, C | `IN_PROGRESS` | Nov 2026 | 09 Nov – 04 Dec 2026 | — | M-MA-01 | search protocol, screening log, matrix (≥ 20 papers), gap statement, Ch. 3 v2 | (G2) | [M-MA-03](M-MA-03.md) |
| M-MA-04 | Research Questions & Methodology | A, C | `IN_PROGRESS` | late Nov – early Dec 2026 | 23 Nov – 11 Dec 2026 | — | M-MA-02, M-MA-03 | approved RQ set, constructs, hypotheses, scope, registration title | **G2** | [M-MA-04](M-MA-04.md) |
| M-MA-05 | Experimental Design & Evaluation Framework | A, C | `NOT_STARTED` | Dec 2026 | 30 Nov – 18 Dec 2026 | — | M-MA-04 | protocol v1.0, analysis plan, rubric v1, human-evaluation protocol, ethics answer | **G3** | [M-MA-05](M-MA-05.md) |
| M-MA-06 | Ogun Research Prototype & Infrastructure | B, C | `IN_PROGRESS` | Dec 2026 – Jan 2027 | 30 Nov 2026 – 22 Jan 2027 | — | M-MA-05 (M-MA-04) | research requirements, live judge, export/blinding scripts, frozen Ogun commit | (G4) | [M-MA-06](M-MA-06.md) |
| M-MA-07 | Pilot Study & Validation | A, B | `NOT_STARTED` | Jan 2027 | 11–22 Jan 2027 | — | M-MA-05, M-MA-06 | pilot report, protocol v1.1 frozen, final sample size | **G4** | [M-MA-07](M-MA-07.md) |
| M-MA-08 | Main Experiments & Data Collection | A, B | `NOT_STARTED` | Jan – Feb 2027 | 25 Jan – 19 Feb 2027 (+ 22–26 Feb contingency) | — | M-MA-07 | locked dataset, manifests, deviations log | — | [M-MA-08](M-MA-08.md) |
| M-MA-09 | Statistical Analysis & Interpretation | A, C | `NOT_STARTED` | Feb 2027 | 08 Feb – 05 Mar 2027 | — | M-MA-08, M-MA-05 | scripts, generated figures/tables, interpretation notes | **G5** | [M-MA-09](M-MA-09.md) |
| M-MA-10 | Thesis Writing & Scientific Discussion | C | `IN_PROGRESS` | Nov 2026 – Mar 2027 | 04 Nov 2026 – 24 Mar 2027 | — | parallel to all | chapter drafts; complete draft 8 Mar 2027 | (G2–G6) | [M-MA-10](M-MA-10.md) |
| M-MA-11 | Review, Finalisation & Submission | C | `NOT_STARTED` | Mar 2027 | 08–24 Mar 2027 (buffer to 31 Mar) | — | M-MA-10, M-MA-00 | final PDF, submission confirmation | **G6** | [M-MA-11](M-MA-11.md) |

### Evidence behind the current statuses (4 November 2026)

- **M-MA-00:** the meeting on 8 October 2026 is reported by the candidate; no minutes exist. Repository and CI exist (Git history starts on 4 November 2026). Examiners and registration are open → `IN_PROGRESS`, behind its baseline end date.
- **M-MA-01:** 6 seed PDFs, 13 verified interim bibliography entries, a focused HITL matrix (6 full text, 5 abstract level). Stream 4 coverage and Zotero are missing → `IN_PROGRESS`.
- **M-MA-02:** this roadmap and milestone system (drafted 4 November 2026), not yet reviewed → `IN_PROGRESS`; becomes `IN_REVIEW` when sent.
- **M-MA-03:** Ch. 3 first draft on the focused sample; no search protocol → `IN_PROGRESS` (ahead of its planned start, but on a small sample).
- **M-MA-04:** RQ proposal in `planning/research/hitl-experimental-design.md` §6 and in roadmap §3; nothing approved → `IN_PROGRESS`.
- **M-MA-06:** Ogun audit done (`ai/ogun-audit.md`); no research-specific changes → `IN_PROGRESS`.
- **M-MA-10:** Ch. 3 and Ch. 4 first drafts; Ch. 1, 2, 5–8 placeholders → `IN_PROGRESS`.
- No milestone is `DONE`.

---

## 3. Timeline

Weeks start on Monday. `█` = planned work, `▒` = contingency/buffer, `░` = reduced capacity (holidays), `◆` = supervisor gate.

```text
                      2026                                   2027
                      Oct         Nov         Dec            Jan         Feb         Mar
Week starting         05 12 19 26 02 09 16 23 30 07 14 21 28 04 11 18 25 01 08 15 22 01 08 15 22 29
M-MA-00 Initiation    █████████████████████
M-MA-01 Landscape        ███████████████
M-MA-02 Roadmap                   █████████ ◆G1
M-MA-03 Lit. review                  ████████████
M-MA-04 RQs & method                       █████████ ◆G2
M-MA-05 Exp. design                           █████████ ◆G3
M-MA-06 Ogun infra                            █████████░░░░░░█████████
M-MA-07 Pilot                                                   ██████ ◆G4
M-MA-08 Main study                                                    ████████████▒▒▒
M-MA-09 Analysis                                                            ████████████ ◆G5
M-MA-10 Writing                   ███████████████████████████████████████████████████████████████
M-MA-11 Final review                                                                    █████████▒▒▒ ◆G6 8–17 Mar, submit 24 Mar
Holidays                                               ░░░░░░               ░░░               ░░░░░░
(Holidays: 21 Dec – 3 Jan · Rosenmontag 8 Feb · Easter 26 – 29 Mar)
```

Key dates:

| Date | Event |
|---|---|
| Thu 8 Oct 2026 | Initial supervisor meeting (planning start) |
| Wed 4 Nov 2026 | Roadmap v0.9 drafted (today) |
| Mon 9 Nov 2026 | Roadmap sent to supervisor (planned) |
| Fri 20 Nov 2026 | **G1** roadmap review (target) |
| Fri 11 Dec 2026 | **G2** RQ and scope approval (target); registration possible afterwards |
| Fri 18 Dec 2026 | **G3** methodology review (fallback: Fri 8 Jan 2027) |
| 21 Dec 2026 – 3 Jan 2027 | Reduced capacity (holidays) |
| Fri 8 Jan 2027 | Ogun research prototype feature-complete |
| Fri 22 Jan 2027 | **G4** pilot go/no-go; protocol v1.1 and Ogun research commit frozen |
| Fri 19 Feb 2027 | Data lock (contingency until Fri 26 Feb) |
| Fri 5 Mar 2027 | **G5** results interpretation |
| Mon 8 Mar 2027 | Complete draft → **G6** final review (8–17 Mar) |
| Wed 24 Mar 2027 | Submission target |
| 26 – 29 Mar 2027 | Good Friday – Easter Monday (public holidays) |
| Wed 31 Mar 2027 | Last buffer day before the end of March |

---

## 4. Feasibility and critical path

### Feasibility assessment

The baseline dates are feasible **only with the reduced core scope** described below. About 20 working weeks remain between 4 November 2026 and 24 March 2027, minus about two weeks of holidays. The plan has two explicit buffers (the contingency week 22–26 February and the submission buffer 25–31 March), roughly 1.5 weeks in total; everything else on the critical path has no slack.

Changes against the baseline:
- M-MA-00 is extended to 20 November: its formal items (examiners, registration rules) are still open.
- M-MA-03 is given until 4 December: a structured search of 20–30 papers does not fit into November alone next to the roadmap work.
- M-MA-06 is extended to 22 January so that the research freeze comes *after* the pilot fixes; feature-complete stays on 8 January.
- The submission target is moved from "end of March" to 24 March because of Easter (26–29 March 2027).
- RQ-E (HITL refinement study) is optional and decided at G4; it is not on the critical path.

### Critical path

```text
G1 roadmap ─► M-MA-03 gap ─► G2 RQs ─► M-MA-05 protocol + rubric + ethics ─► G3
     ─► M-MA-06 live judge, export, freeze ─► M-MA-07 pilot ─► G4
     ─► M-MA-08 human ratings ─► data lock ─► M-MA-09 analysis ─► G5
     ─► M-MA-10 Results/Discussion ─► G6 ─► submission
```

The longest single dependency is **human raters**: recruitment (December) → consent → calibration (pilot, January) → ratings (February). The ethics/consent answer (D-14) must therefore be available by mid-December.

### Concurrent activities

- M-MA-03 (literature) runs alongside M-MA-02 and M-MA-04.
- M-MA-06 design-independent items (pin commit, first live judge run, export) start before the protocol is final.
- Analysis scripts (M-MA-09) are written on pilot data in January, in parallel to M-MA-08.
- Writing (M-MA-10) runs through all phases: Ch. 2/3 in Nov–Dec, Ch. 5 in Jan, Ch. 4 update in Jan, Ch. 6–8 in Feb–Mar.

### Tasks requiring supervisor approval

G1 roadmap and scope (M-MA-02.4), G2 RQ set, domain and title (M-MA-04.11), G3 protocol and ethics route (M-MA-05.16), G4 go/no-go and RQ-E decision (M-MA-07.9), G5 results reading (M-MA-09.9), G6 final draft (M-MA-11.1).

### Minimum viable scientific contribution (core)

1. **RQ-P:** a controlled comparison of two automated generation strategies (BASIC vs STRUCTURED) on identical, recorded inputs, assessed with a research rubric by an LLM judge (all artefacts) and blinded human raters (subsample).
2. **RQ-S:** judge–human agreement per rubric dimension, with human–human agreement as the reference level.
3. A documented, reproducible protocol (rubric, prompts by hash, analysis scripts).

This core needs no teacher user study, only expert raters, and does not depend on completing the Ogun product.

### Optional / stretch

- **RQ-E:** exploratory HITL refinement sub-study (round-1 vs final course of the same run), needs participants, consent and Ogun instrumentation.
- More inputs, more repeats or a second generation model.
- Human-rating input inside Ogun, edit-time capture, the full `Experiment` entity.

### Fallback plan

| Problem | Fallback |
|---|---|
| Human ratings delayed | Reduce the rated subsample and the unit size (lesson instead of course); extend into the contingency week; RQ-S reports agreement on the reduced set with wider uncertainty |
| Too few qualified raters | Two committed raters minimum; if needed, the domain is changed at G2 to one where experts are reachable (D-02) |
| Ogun judge not ready | Run the same judge prompt and rubric from `analysis/scripts/` on exported artefacts (M-MA-06 fallback) |
| Pilot shows poor agreement | Revise anchors once; if it stays poor, agreement becomes a finding and RQ-S is reframed, not dropped |
| Severe delay (≥ 3 weeks) | Drop RQ-E entirely; reduce RQ-P to fewer inputs with more repeats; keep evaluation quality. Use the formal deadline only as a last resort, agreed with the supervisor |

Scope is reduced before methodological rigour is reduced.

---

## 5. Dependency overview

```mermaid
flowchart LR
  subgraph A[Workstream A: scientific research]
    L[M-MA-01/03<br/>Literature] --> G[Research gap] --> RQ[M-MA-04<br/>Research questions]
    RQ --> M[Methodology] --> ED[M-MA-05<br/>Experimental design]
    ED --> P[M-MA-07<br/>Pilot] --> X[M-MA-08<br/>Main experiments]
    X --> AN[M-MA-09<br/>Analysis] --> S[M-MA-11<br/>Submission]
  end
  subgraph B[Workstream B: experimental software]
    O[M-MA-06<br/>Ogun research prototype]
  end
  subgraph C[Workstream C: thesis documentation]
    W[M-MA-10<br/>Writing, Nov 2026 – Mar 2027]
  end
  ED -- research requirements --> O
  O -- frozen commit --> P
  L -. Ch. 2–3 .-> W
  RQ -. Ch. 1 .-> W
  ED -. Ch. 5 .-> W
  O -. Ch. 4 .-> W
  AN -. Ch. 6–8 .-> W
  W --> S
  G1((G1)) -.-> RQ
  G2((G2)) -.-> ED
  G3((G3)) -.-> O
  G4((G4)) -.-> X
  G5((G5)) -.-> W
  G6((G6)) -.-> S
```

Plain-text version: Literature → Research gap → Research questions → Methodology → Experimental design → (Ogun research prototype) → Pilot → Main experiments → Analysis → Final submission. Thesis writing runs as a parallel workstream and takes content from every step.

---

## 6. Supervisor checkpoints

| Gate | Purpose | Milestone | Target date | Input sent | Decision expected | Status |
|---|---|---|---|---|---|---|
| **G1** | Roadmap review and approval | M-MA-02 | by 20 Nov 2026 | `roadmap.pdf`, question list | direction, scope in principle, supervision rhythm, registration timing | open |
| **G2** | Research-question and scope approval | M-MA-04 | by 11 Dec 2026 | RQ document, gap statement, Ch. 3 v2 | RQ set, constructs, domain, registration title | open |
| **G3** | Experimental methodology review | M-MA-05 | 18 Dec 2026 (fallback 8 Jan 2027) | protocol v1.0, analysis plan, rubric v1 | protocol confirmed, ethics route | open |
| **G4** | Pilot readiness / go-no-go | M-MA-07 | 22 Jan 2027 | pilot report, protocol v1.1 | go/no-go, final n, RQ-E in or out | open |
| **G5** | Results interpretation | M-MA-09 | 5 Mar 2027 | results tables/figures, interpretation notes | reading of results, discussion framing | open |
| **G6** | Final draft review (subject to availability) | M-MA-11 | 8–17 Mar 2027 | complete draft | revisions before submission | open |

---

## 7. Decision log (open experimental and organisational decisions)

No decision below has been taken. Each one is resolved with a written rationale, and the result is copied into the relevant milestone file.

| ID | Decision | Options (not exhaustive) | Decide in | By | Status |
|---|---|---|---|---|---|
| D-01 | Research-question set | proposal: RQ-P primary, RQ-S secondary, RQ-E optional (roadmap §3) | M-MA-04 | G2, 11 Dec 2026 | open |
| D-02 | Content domain and source material | healthcare (Medivio context) vs a domain with easier expert access; openly licensed sources | M-MA-04/05 | G2 | open |
| D-03 | Type of literature review | documented structured review vs systematic review | M-MA-03 | G1 | open |
| D-04 | Generation model(s) | Ogun default Gemini model vs OpenAI; one vs two models | M-MA-05 | G3 | open |
| D-05 | Judge model and provider | cross-provider judging to limit self-preference | M-MA-05 | G3 | open |
| D-06 | Sampling control | pin temperature/seed (Ogun change) vs repeated runs at provider defaults | M-MA-05/06 | G3 | open |
| D-07 | Research rubric | dimensions, scale length, anchors | M-MA-05 (revisable in M-MA-07) | G3 / G4 | open |
| D-08 | Unit of evaluation | course / module / lesson | M-MA-05 | G3 | open |
| D-09 | Human raters | profile, number, recruitment, compensation | M-MA-05 | 18 Dec 2026 | open |
| D-10 | Agreement statistic(s) | weighted κ, Krippendorff's α, ICC; exact/±1 as descriptive | M-MA-05 | G3 | open |
| D-11 | Statistical approach | frequentist mixed models vs Bayesian hierarchical model; tests and corrections | M-MA-05 | G3 | open |
| D-12 | Sample size | rule from pilot variance, rater capacity and budget | M-MA-07 | G4 | open |
| D-13 | API budget cap | from pilot token usage × dated prices | M-MA-05 | G3 | open |
| D-14 | Ethics review and consent procedure | required or not; who approves | M-MA-05 | mid-Dec 2026 | open |
| D-15 | Run RQ-E (HITL sub-study)? | yes / no / reduced | M-MA-07 | G4 | open |
| D-16 | Frozen Ogun research commit | merged `main` vs pinned `feature/ogun-ai` | M-MA-06 | 22 Jan 2027 | open |
| D-17 | Registration date | after G2 vs earlier | M-MA-02 | G1 | open |
| D-18 | Chapter structure | keep 8-chapter scaffold vs provisional 10-part structure | M-MA-10 | G2 | open |
| D-19 | STRUCTURED configuration procedure and source policy | fixed per-input configuration procedure; STRICT vs AUGMENTED for all inputs | M-MA-05 | G3 | open (added 17 Nov 2026) |
| D-20 | Retry rule for failed generations and failed evaluations | maximum attempts per run / per evaluation; replacement policy; failures always reported | M-MA-05 | G3 | open (added 17 Nov 2026) |
| D-21 | How refinement-round artefacts are evaluated (RQ-E) | Ogun change (judge round artefacts) vs export + judge script outside Ogun | M-MA-05/06 | G3 (only if RQ-E kept) | open (added 17 Nov 2026) |
| D-22 | Creator configuration shown to human raters | for all artefacts / for none / as in the judge prompt (leaks STRUCTURED vs BASIC) | M-MA-05 | G3 | open (added 17 Nov 2026) |
| D-23 | Same-family judge arm to estimate self-preference | include (scores excluded from RQ-P) vs omit | M-MA-05 | G3 | open (added 17 Nov 2026) |

---

## 8. Risk register

Likelihood (L) and impact (I): H = high, M = medium, L = low. Reviewed at each gate.

| ID | Risk | L | I | Mitigation | Trigger / early warning | Milestones |
|---|---|---|---|---|---|---|
| R-01 | Scope creep from Ogun product development | H | H | Only R-ID-traced changes; feature-complete 8 Jan; product work outside the thesis plan | Ogun tasks without an R-ID; M-MA-06 slips past 8 Jan | M-MA-06 |
| R-02 | Insufficient or inaccessible evaluation data (sources, permissions) | M | H | Openly licensed sources; provenance and licence per input; decide by G2/G3 | No input set by 18 Dec | M-MA-05 |
| R-03 | Human evaluator availability | H | H | Recruit from early December; small committed panel plus a reserve; small rating units | Fewer than 2 confirmed raters by 8 Jan | M-MA-05/07/08 |
| R-04 | Poor inter-rater agreement | M | H | Anchored rubric; calibration in the pilot; one revision before the freeze; report as a finding | Pilot agreement clearly below the planned threshold | M-MA-07 |
| R-05 | LLM API costs | M | M | Estimate from the pilot; cap; cheaper models for development | Pilot cost per run × planned n above the cap | M-MA-05/08 |
| R-06 | Reproducibility issues (model updates, non-determinism, deprecation) | M | H | Pin model identifiers; store all outputs and hashes; repeats; record dates; frozen commit | Provider announces a model change | M-MA-06/08 |
| R-07 | Experimental design changes after data collection | M | H | Protocol frozen at G4; deviations log; changed analyses labelled exploratory | Wish to change the rubric after 22 Jan | M-MA-07/08/09 |
| R-08 | Delayed supervisor feedback | M | M | Send material early; accept written feedback; continue on documented provisional assumptions | No reply 10 days after sending | all gates |
| R-09 | LaTeX/build failures | M | L | Commit often; CI on every push; fix failing builds at once. Currently at risk: `manual.bib` and `hitl-refinement.tex` are referenced by committed sources but only staged (M-MA-10.4) | Red CI run | M-MA-10/11 |
| R-10 | Formal university submission requirements unknown or missed | M | H | Collect them in November (M-MA-00.7/8) with sources | Not documented by 20 Nov | M-MA-00/11 |
| R-11 | Limited remaining time before March 2027 | H | H | Core scope only; RQ-E optional; two buffers; writing in parallel | Any critical-path milestone more than 1 week late | all |
| R-12 | Ethics/data-protection requirements delay human studies | M | H | Ask in early December; consent templates prepared; rating study designed to minimise personal data | No answer by mid-December | M-MA-05 |
| R-13 | Ogun infrastructure not ready (unmerged branches; judge only smoke-tested on one run on 17 Nov 2026; model defaults changing) | M | H | Smoke test done 17 Nov 2026 (6 completed, 1 failed evaluation on one BASIC run); next: pin judge/generation models explicitly, research rubric, freeze commit; fallback script outside Ogun | Judge failure rate in the pilot above the D-20 retry budget; reported model differs from protocol | M-MA-06 |
| R-14 | Bias: LLM judge (self-preference, verbosity, position) and the researcher's role as Ogun owner | M | M | Cross-provider judge; blinding; length as a covariate; conflict of interest stated in the thesis | — | M-MA-05/09 |
| R-15 | Holidays reduce availability (Christmas, Rosenmontag, Easter at submission) | H | M | Planned as reduced capacity; submission target before Good Friday | — | M-MA-06/08/11 |

---

## 9. Thesis chapter mapping (provisional)

The planning brief proposes a 10-part structure; the LaTeX scaffold currently has 8 chapters (system before methodology; limitations inside methodology/discussion). Which one is used is decision D-18. The mapping below covers both.

| # | Provisional chapter | Current scaffold file | Main inputs (milestones) | Can be drafted | Depends on results? |
|---|---|---|---|---|---|
| 1 | Introduction | `01-introduction.tex` | M-MA-02, M-MA-04 | Dec 2026 (v1), final Mar 2027 | partly (contributions, summary) |
| 2 | Background | `02-background.tex` | M-MA-01, M-MA-03 | Nov–Dec 2026 | no |
| 3 | Related Work | `03-related-work.tex` (first draft; §3.4 evaluation methodology extended 17 Nov 2026) | M-MA-03 | now; v2 by 11 Dec 2026 | no |
| 4 | Methodology | `05-methodology.tex` (provisional first draft of all sections, 17 Nov 2026) | M-MA-04, M-MA-05, M-MA-07 | Dec 2026 – Jan 2027 | no (pre-specified) |
| 5 | Research System / Ogun | `04-system-design.tex` (first draft) | M-MA-06 | now; update to frozen commit Jan 2027 | no |
| 6 | Experiments | part of `05-methodology.tex` / `06-results.tex` | M-MA-07, M-MA-08 | setup Jan 2027; as conducted Feb 2027 | partly (as conducted) |
| 7 | Results | `06-results.tex` | M-MA-09 | Feb–Mar 2027 | **yes** |
| 8 | Discussion | `07-discussion.tex` | M-MA-09 | Mar 2027 | **yes** |
| 9 | Limitations / Threats to Validity | `05-methodology.tex` §5.9 + `07-discussion.tex` | M-MA-05.15, M-MA-09 | planned threats Dec 2026; actual Mar 2027 | partly |
| 10 | Conclusion and Future Work | `08-conclusion.tex` | M-MA-09 | Mar 2027 | **yes** |

Early drafting candidates: chapters 2, 3, 5 (Ogun), 4 (methodology) and the planned threats. Result-dependent: 7, 8, 10 and the final versions of 1 and the abstract.

---

## 10. Progress reporting

A short weekly report, written every Friday, stored as `planning/progress/YYYY-Www.md` (ISO week, e.g. `2026-W46.md`) and sent to the supervisor in the rhythm agreed at G1 (M-MA-02.7). Update the dashboard statuses in §2 at the same time.

```markdown
# Weekly report YYYY-Www (DD Month YYYY)

## Completed this week
- M-MA-XX.n — <task>: <outcome, with link to evidence>

## Currently in progress
- M-MA-XX.n — <task>: <state, expected completion date>

## Blockers
- <blocker> — needs <person/decision> — since <date>

## Decisions required
- D-xx — <question> — from <whom> — by <date>

## Next actions (next week)
1. M-MA-XX.n — <task>
2. …

## Schedule deviations
- M-MA-XX: planned end <date>, now expected <date>, reason <…>, effect on the critical path <yes/no>
```

---

## 11. Change log

| Date | Version | Change |
|---|---|---|
| 4 November 2026 | 0.9 | Initial milestone system and roadmap draft (for G1) |
| 17 November 2026 | 0.9 (index only) | Evaluation integration: decisions D-19–D-23, R-13 updated after the first live judge smoke test, chapter mapping updated, traceability matrix §12 added. RQ-S split into RQ-S1 (judge reliability) and RQ-S2 (validity against humans) as a proposal for G2. See [`../changes/2026-11-17-evaluation-integration.md`](../changes/2026-11-17-evaluation-integration.md). Roadmap PDF not changed. |

---

## 12. Traceability: research questions → measures → Ogun → chapters → gates

Provisional until G2 (RQs) and G3 (protocol). I = implemented in Ogun at `feature/ogun-ai` `205381f`; R = requirement for M-MA-06 (Ogun change or script); E = outside Ogun (analysis scripts, forms).

| RQ | Construct / outcome group | Measures | Ogun component (status) | Artefacts | Thesis section | Gate | Open decisions |
|---|---|---|---|---|---|---|---|
| RQ-P | Generated-content quality | per-dimension research-rubric scores (judge, humans); generation failure rate; H-P1 on source grounding | strategies BASIC/STRUCTURED (I); run evidence + hashes (I); judge (I); research rubric (R); sampling control (R); run manifest (R) | `input-set.md`, run manifests, export, `analysis-plan.md` | Ch. 4 §4.4–4.8; Ch. 5 §5.1–5.5, §5.8 | G2, G3, G4 | D-01, D-02, D-04, D-06, D-07, D-08, D-11, D-12, D-19, D-20 |
| RQ-S1 | Evaluation reliability | inter-judge exact/±1, MAD, signed diff (I, descriptive); weighted κ, Krippendorff α, per-artefact SD over k repeats (E) | evaluation records, repeated evaluations, JudgeRelation (I); repeatability over all repeats (E: Ogun uses first two only) | evaluation export, agreement script | Ch. 4 §4.7.6; Ch. 5 §5.6–5.8 | G2, G3 | D-05, D-10, D-20, D-23 |
| RQ-S2 | Evaluation validity | judge–human vs human–human agreement per dimension; ICC for averaged scores | human rating submission (not implemented → E: form); blinded export (R) | `human-evaluation-protocol.md`, rating packages, key file (private) | Ch. 3 §3.4; Ch. 5 §5.6–5.8 | G3, G4 | D-09, D-10, D-14, D-22 |
| RQ-E (optional) | Teacher-driven quality change; human edit burden | round-1 vs final scores; edit amount/categories; rounds, AI calls; accept/change/remove per lesson; editing time | round records (I); evaluation of round artefacts (R); edit timing (R) | participant protocol, coding scheme, consent forms | Ch. 4 §4.6; Ch. 5 §5.2, §5.6.3 | G4 | D-14, D-15, D-21 |
| all | System resources | provider-reported tokens, duration/latency (I); estimated cost (E: tokens × dated prices; Ogun has no cost tracking) | token accounting (I); cost (planned in Ogun, not implemented) | cost estimate with price source and date | Ch. 5 §5.7 | G3 | D-13 |

Claims that must stay out of the thesis unless new evidence appears: monetary cost tracked by Ogun; human rating input in Ogun; judging of refinement rounds; any agreement or quality figure from the 17 Nov 2026 smoke test (one run, 7 evaluations).
