# M-MA-05 — Experimental Design & Evaluation Framework

← [Milestone index](milestone.md)

| Field | Value |
|---|---|
| Workstream | A (scientific research) · C (Ch. 5) |
| Baseline period | Dec 2026 |
| Planned period (revised) | 30 Nov – 18 Dec 2026 |
| Status | `NOT_STARTED` (candidate experiments sketched in `planning/research/hitl-experimental-design.md`) |
| Actual completion | — |
| Depends on | M-MA-04 (approved RQs, G2) |
| Supervisor gate | **G3 — Experimental methodology review** (target: 18 December 2026; fallback: 8 January 2027) |
| Last updated | 4 November 2026 |

## 1. Scientific objective

Turn the approved RQs into a complete, written experimental protocol and evaluation framework: conditions, inputs, models, rubric, human and LLM evaluation procedures, agreement methodology, analysis plan, logging, cost, ethics and threats to validity. The protocol is written **before** any data that counts as main data is collected.

## 2. Motivation and relevance

A protocol fixed in advance separates confirmatory from exploratory analysis and protects the thesis against the charge of choosing analyses after seeing the data. The examiners' background (modelling, statistics, machine learning) makes a clean analysis plan especially relevant.

## 3. Schedule

- Start: 30 November 2026 (can begin before G2 on items that do not depend on the final RQ wording, e.g. logging and ethics enquiries)
- Protocol v1.0: by 18 December 2026
- G3: 18 December 2026; if the supervisor is unavailable before the break, 8 January 2027 at the latest
- Protocol v1.1 (after the pilot) is frozen in [M-MA-07](M-MA-07.md)

## 4. Current status (as of 4 November 2026)

Not started. Available inputs: experiment options A/B/C, confounders and measurement table in `planning/research/hitl-experimental-design.md`; open ethics questions in `planning/ethics-and-data-plan.md`; Ogun capabilities and gaps in `ai/ogun-audit.md`.

### Update 17 November 2026

A provisional protocol text exists as the first draft of Ch. 5 (`thesis/chapters/05-methodology.tex`). It is a proposal, not protocol v1.0; status stays `NOT_STARTED` until G2. Mapping of tasks to the draft:

| Task | Draft section | Still open |
|---|---|---|
| 05.1 conditions | §5.2, §5.4 | D-19 (STRUCTURED configuration procedure, source policy) |
| 05.2 input set | §5.3 | D-02, `input-set.md` |
| 05.3 models | §5.4 | D-04, D-05, D-23 (same-family judge arm) |
| 05.4 sampling | §5.4 | D-06 |
| 05.5 research rubric | §5.5 | D-07 (anchors at **every** scale point; product rubric anchors only 1/3/5) |
| 05.6 unit | §5.5 | D-08 |
| 05.7 human protocol | §5.6.2 | D-09, D-22 (configuration shown to raters) |
| 05.8 judge protocol | §5.6.1 | repetitions k, interleaving; D-20 (retry rule) |
| 05.9 agreement | §5.8 | D-10 (κ weighting) |
| 05.10 analysis plan | §5.8 | D-11; `analysis-plan.md` |
| 05.11 sample size | §5.3, §5.8 | D-12 (after pilot) |
| 05.12 logging | §5.3 (run manifest) | manifest format |
| 05.13 cost | §5.7 | D-13; Ogun has **no** cost tracking (tokens only) |
| 05.14 ethics | §5.6.3 | D-14 |
| 05.15 threats | §5.9 | — |

## 5. Prerequisites and dependencies

- Approved RQs, constructs and domain (G2, [M-MA-04](M-MA-04.md))
- Evaluation-method comparison from [M-MA-03](M-MA-03.md) (M-MA-03.5)

## 6. Tasks

Each open experimental choice is a decision (D-xx, see the decision log in [milestone.md](milestone.md)). Nothing below fixes a model, sample size, scale or statistical test in advance; each task asks for a justified choice.

- [ ] **M-MA-05.1** Define the experimental conditions and fixed factors: strategies compared (BASIC vs STRUCTURED for RQ-P; MULTI_STAGE only for RQ-E), what is held constant (model, prompt version, source snapshot, specification), and what actually differs between the conditions. *Outcome:* conditions table.
- [ ] **M-MA-05.2** Select the input set: course specifications and source documents (D-02); document the provenance, licence and permitted use of each; keep pilot inputs separate from main inputs. *Outcome:* `planning/research/input-set.md` with one row per input (no copyrighted full texts in Git; hashes or references instead, per `analysis/data/README.md`).
- [ ] **M-MA-05.3** Choose the generation model(s) (D-04) and the judge model (D-05) with a written justification (availability for the whole study period, cost, documented model version, cross-provider judging to reduce self-preference bias). *Outcome:* exact model identifiers and the date they were checked.
- [ ] **M-MA-05.4** Decide on sampling control (D-06): pin temperature/seed in Ogun, or keep provider defaults and estimate variance with repeated runs. *Outcome:* decision with rationale; requirement passed to M-MA-06 if code is needed.
- [ ] **M-MA-05.5** Design the research rubric (D-07): dimensions from the M-MA-04 constructs, behavioural anchors per scale point, scale length justified; separate from the existing product rubric `ogun-course-quality` v1. *Outcome:* rubric v1 (`thesis/appendix/rubrics.tex` source and a JSON for the Ogun rubric registry).
- [ ] **M-MA-05.6** Define the unit of evaluation (whole course, module or lesson; D-08) and estimate the rating time per unit. *Outcome:* unit decision; workload estimate per rater (to be checked in the pilot).
- [ ] **M-MA-05.7** Write the human evaluation protocol (D-09): rater profile and number, recruitment, compensation (if any), training and calibration, blinding (no strategy labels, uniform formatting), randomised order, rating form, time budget. Start recruiting now. *Outcome:* `planning/research/human-evaluation-protocol.md`; first rater contacts made.
- [ ] **M-MA-05.8** Write the LLM-as-a-judge protocol: prompt version, blind input, repeated judging to measure judge stability, controls for position and verbosity bias (e.g. report length as a covariate), handling of parse failures. *Outcome:* judge protocol section.
- [ ] **M-MA-05.9** Choose the agreement methodology (D-10): statistic(s) per dimension suitable for the scale and the number of raters (candidates: weighted κ, Krippendorff's α, ICC; exact and ±1 agreement as descriptive measures), human–human agreement as the reference level for judge–human agreement. *Outcome:* agreement section with justification.
- [ ] **M-MA-05.10** Write the statistical analysis plan (D-11): estimands per RQ, models or tests (considering the paired/nested structure: inputs × strategies × repeats × raters), effect sizes with uncertainty intervals, multiple-comparison handling, treatment of missing ratings, the primary analysis vs robustness checks. Discuss whether a Bayesian hierarchical model fits the examiners' expertise. *Outcome:* `planning/research/analysis-plan.md`.
- [ ] **M-MA-05.11** Define the sample-size approach (D-12): minimum inputs × repeats and the rated subsample, constrained by rater capacity and budget; final numbers set after the pilot. *Outcome:* rule for setting n (not a number without justification).
- [ ] **M-MA-05.12** Specify logging and reproducibility: run-ID manifest per condition, configuration manifest (Ogun commit, model identifiers, prompt template hashes, rubric hash, source snapshot hashes, date), export format to `analysis/data/`. *Outcome:* reproducibility checklist.
- [ ] **M-MA-05.13** Estimate the cost and set a budget cap (D-13): tokens per run from existing Ogun telemetry or the pilot, multiplied by the provider prices current at that date. *Outcome:* cost estimate with the source of the prices and their date.
- [ ] **M-MA-05.14** Resolve ethics and data protection (D-14): ask the supervisor and, if needed, the faculty whether ethics review is required for a rating study and for a user study; prepare information sheets and consent forms; define pseudonymisation, storage, retention and deletion; check the data-processing terms of the AI providers. *Outcome:* `planning/ethics-and-data-plan.md` updated; consent templates.
- [ ] **M-MA-05.15** List the threats to validity with the planned mitigations (internal, construct, external, statistical conclusion validity; plus the researcher's role as Ogun's owner). *Outcome:* threats table (Ch. 5 §5.9).
- [ ] **M-MA-05.16** Methodology review with the supervisor (G3). *Outcome:* minutes; protocol v1.0 confirmed or revised.

## 7. Expected outputs and artefacts

- `planning/research/experimental-protocol.md` v1.0 (conditions, inputs, models, procedures, logging)
- `planning/research/analysis-plan.md`, `planning/research/human-evaluation-protocol.md`, `planning/research/input-set.md`
- Research rubric v1; rating form; consent templates
- Updated `planning/ethics-and-data-plan.md`
- Requirements list for Ogun changes (handed to M-MA-06)

## 8. Acceptance criteria (Definition of Done)

- Decisions D-02, D-04 to D-11, D-13 and D-14 are resolved, or explicitly deferred to the pilot with a stated decision rule.
- The analysis plan exists before main data collection, is versioned and is dated in Git.
- The ethics/consent question is answered in writing (required or not, and by whom).
- G3 feedback is recorded.

## 9. Verification / supporting evidence

Versioned protocol and analysis plan in Git (dated commits), G3 minutes, written ethics answer.

## 10. Risks and mitigations

| Risk | Mitigation |
|---|---|
| Ethics review required, with a long lead time | Ask in the first week of December (M-MA-05.14); design the RQ-P/RQ-S rating study so that it can run with expert raters under consent; keep RQ-E optional |
| Raters cannot be recruited in time | Recruit from December; small committed panel; reduce the unit size (lesson instead of course) |
| Rubric too long for raters | Limit the dimensions to those required by the RQs; pilot timing |
| Model deprecated during the study | Choose models with a documented availability period; record the identifiers and dates; store all outputs |

## 11. Supervisor review requirements

**G3**: review of the protocol, rubric, agreement methodology and analysis plan; confirmation of the ethics route.

## 12. Thesis chapter connections

Ch. 5 Methodology (§5.2–§5.9), appendix (rubric, prompts), Ch. 7 Discussion (threats to validity).

## 13. Next milestone / handoff

→ [M-MA-06](M-MA-06.md) (implements only the requirements this protocol needs) and [M-MA-07](M-MA-07.md) (pilot tests the protocol).
