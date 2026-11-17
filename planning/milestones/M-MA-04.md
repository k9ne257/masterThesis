# M-MA-04 — Research Questions & Methodology

← [Milestone index](milestone.md)

| Field | Value |
|---|---|
| Workstream | A (scientific research) · C (Ch. 1, Ch. 5) |
| Baseline period | late Nov – early Dec 2026 |
| Planned period (revised) | 23 Nov – 11 Dec 2026 |
| Status | `IN_PROGRESS` (preparatory proposal exists; nothing approved) |
| Actual completion | — |
| Depends on | M-MA-02 (G1), M-MA-03 (gap statement) |
| Supervisor gate | **G2 — Research-question and scope approval** (target: by 11 December 2026) |
| Last updated | 4 November 2026 |

## 1. Scientific objective

Fix a manageable set of research questions, define how each one is measured, formulate hypotheses for the confirmatory part, and choose the overall research design and scope. After G2, the RQs are frozen for the rest of the thesis unless a documented decision changes them.

## 2. Motivation and relevance

Everything downstream (rubric, sample, analysis plan, Ogun changes) follows from the RQs. Unclear or too many RQs are the main way a six-month thesis runs out of time.

## 3. Schedule

- Start: 23 November 2026 (after G1)
- G2: by 11 December 2026
- End: 11 December 2026

## 4. Current status (as of 4 November 2026)

- `planning/research/hitl-experimental-design.md` §6 recommends three RQs (automated strategies / human refinement / judge agreement).
- The planning brief proposes three candidate RQs (generation quality / strategy comparison / evaluation reliability).
- The roadmap §3 assesses both and recommends **one primary RQ, one secondary RQ and one optional exploratory question** (see the table below). Nothing has been approved.

### Candidate RQs (provisional) and feasibility assessment

| Candidate | Feasibility (Nov 2026 – Mar 2027) | Recommendation |
|---|---|---|
| **RQ1** How effectively can LLM-based systems generate pedagogically useful content from teacher-provided sources? | "Effectively" has no reference point unless it is tied to a rubric and a comparison. On its own it is a descriptive question that RQ2's data already answer. | **Merge into RQ2** as its descriptive part (absolute rubric levels per strategy). |
| **RQ2** How do different generation strategies affect factual correctness, source fidelity, pedagogical quality and learning-objective alignment? | Feasible: identical inputs, two automated strategies (BASIC, STRUCTURED), no participants needed for generation. Caveat: STRUCTURED differs in configuration (blueprint, source policy), so the factor is "strategy as implemented". Factual correctness needs domain-expert raters (the Ogun judge prompt deliberately excludes the model's own knowledge). | **Primary RQ (RQ-P).** |
| **RQ3** To what extent do LLM-based evaluations agree with human assessments? | Feasible if at least 2 human raters are recruited; reuses the RQ2 artefacts. It also checks whether the judge used at scale for RQ2 is valid. | **Secondary RQ (RQ-S).** |
| HITL refinement (from `hitl-experimental-design.md` RQ2): how does creator refinement change the quality of the same course, at what effort? | Highest risk: participants, ethics/consent, Ogun instrumentation (round artefacts cannot be judged; no editing-time capture). | **Optional exploratory question (RQ-E)**, only if the G4 go/no-go allows it. |

### Update 17 November 2026 (proposal for G2, not approved)

- Ch. 5 §5.1 now contains a provisional draft of the RQs and hypotheses. RQ-S is proposed in two parts: **RQ-S1** (reliability: inter-judge agreement and intra-judge repeatability of LLM judges on identical artefacts and rubric version) and **RQ-S2** (validity: judge–human agreement per dimension, relative to human–human agreement). Reason: Ogun can now run several judges and repeated judgements (live since 17 Nov 2026), and the literature separates reliability from validity (Ch. 3 §3.4.4).
- One directional hypothesis only: **H-P1** (STRUCTURED > BASIC on source grounding), motivated by STRUCTURED's source policy and citation validation. RQ-S1/S2 are estimation questions; RQ-E exploratory.
- Constructs to keep apart (M-MA-04.3): source grounding vs factual correctness; reliability vs validity vs educational effectiveness (the latter is out of scope: no learner outcomes).
- Traceability RQ → measure → Ogun → chapter → gate: [milestone.md §12](milestone.md).

## 5. Prerequisites and dependencies

- G1 outcome ([M-MA-02](M-MA-02.md))
- Gap statement ([M-MA-03](M-MA-03.md), M-MA-03.7)
- Implementation facts on Ogun (`ai/ogun-audit.md`)

## 6. Tasks

- [ ] **M-MA-04.1** Update the feasibility table above with the full literature sample and the G1 feedback. *Outcome:* final feasibility table.
- [ ] **M-MA-04.2** Select the primary and secondary RQs (and whether RQ-E is kept as optional). *Outcome:* RQ set v1.0 with wording. Decision D-01.
- [ ] **M-MA-04.3** Define the constructs in writing, each with a literature anchor: *factual correctness* (agreement with established domain knowledge), *source fidelity* (claims supported by the supplied sources), *pedagogical quality*, *learning-objective alignment*, and optionally *clarity/structure*. Make the difference between correctness and fidelity explicit. *Outcome:* construct table (Ch. 5 §5.1).
- [ ] **M-MA-04.4** Operationalise each construct (rubric dimension, rater type, unit of rating) and map each RQ to its measures and planned analysis. *Outcome:* RQ → construct → measure → analysis table.
- [ ] **M-MA-04.5** Formulate hypotheses for RQ-P with a written rationale (e.g. a directional hypothesis on source fidelity, motivated by STRUCTURED's source policy and per-lesson citations); label RQ-S as estimation (how large is the agreement) rather than hypothesis testing unless justified; label RQ-E as exploratory. *Outcome:* hypothesis list, marked provisional until G3.
- [ ] **M-MA-04.6** Choose the research design: a controlled offline experiment on generated artefacts plus a blinded rating study; optionally an exploratory HITL sub-study. *Outcome:* design statement (one paragraph plus a diagram).
- [ ] **M-MA-04.7** Decide the content domain and the type of source material (D-02): e.g. healthcare (Medivio context, needs medical expert raters) vs a domain where expert raters are easier to recruit; openly licensed sources preferred. *Outcome:* domain decision with rationale.
- [ ] **M-MA-04.8** Write the scope statement: in scope / out of scope, including which Ogun features are used and which are explicitly excluded. *Outcome:* scope section (roadmap v1.0, Ch. 1 §1.3).
- [ ] **M-MA-04.9** Propose the thesis title for registration. *Outcome:* title text agreed at G2.
- [ ] **M-MA-04.10** Draft Ch. 1 §1.4 (research questions) and Ch. 5 §5.1 (RQs and hypotheses). *Outcome:* LaTeX draft builds.
- [ ] **M-MA-04.11** G2 meeting: approval of the RQs, constructs, design and scope; record it. *Outcome:* minutes; decision log updated.

## 7. Expected outputs and artefacts

- RQ set v1.0, construct table, RQ → measure → analysis mapping, hypotheses
- Scope statement, registration title
- Drafts of Ch. 1 §1.4 and Ch. 5 §5.1
- G2 minutes

## 8. Acceptance criteria (Definition of Done)

- The supervisor has approved the RQ set and scope (recorded).
- Every RQ has at least one measure, a data source and a planned analysis.
- Confirmatory and exploratory questions are labelled as such.
- The registration title is agreed.

## 9. Verification / supporting evidence

G2 minutes, the decision log (D-01, D-02), and the Ch. 1/Ch. 5 drafts in Git.

## 10. Risks and mitigations

| Risk | Mitigation |
|---|---|
| Too many RQs for the time | At most 1 primary + 1 secondary; RQ-E optional with a hard go/no-go at G4 |
| Healthcare domain needs medical experts that cannot be recruited | D-02 decided with rater availability as an explicit criterion |
| Construct "factual correctness" cannot be measured without experts | Restrict it to expert-rated subsample or redefine it as source fidelity; decide at G2 |
| G2 slips into the Christmas period | Send the RQ document by 4 December; accept written approval |

## 11. Supervisor review requirements

**G2**: approve the RQs, constructs, hypotheses (provisional), research design, domain and scope; agree the registration title.

## 12. Thesis chapter connections

Ch. 1 Introduction (§1.3 objectives, §1.4 RQs, §1.5 contributions), Ch. 5 Methodology (§5.1).

## 13. Next milestone / handoff

→ [M-MA-05](M-MA-05.md) (experimental design and evaluation framework) and [M-MA-06](M-MA-06.md) (research requirements for Ogun).
