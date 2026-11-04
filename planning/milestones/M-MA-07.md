# M-MA-07 — Pilot Study & Validation

← [Milestone index](milestone.md)

| Field | Value |
|---|---|
| Workstream | A (scientific research) · B (experiment execution) |
| Baseline period | Jan 2027 |
| Planned period (revised) | 11 – 22 Jan 2027 |
| Status | `NOT_STARTED` |
| Actual completion | — |
| Depends on | M-MA-05 (protocol v1.0, G3), M-MA-06 (feature-complete commit, dry run) |
| Supervisor gate | **G4 — Pilot readiness / go-no-go for the main study** (target: 22 January 2027) |
| Last updated | 4 November 2026 |

## 1. Scientific objective

Test the whole protocol on a small, separate set of inputs before main data collection: check that generation, judging, blinding, rating and analysis work end to end; calibrate the raters; measure rating time, judge stability, cost and variance; and use these numbers to set the final sample size. Then freeze the protocol (v1.1).

## 2. Motivation and relevance

Rubric anchors, rater workload and judge behaviour cannot be predicted reliably on paper. Changing them after main data collection would turn a confirmatory study into an exploratory one. The pilot is the last point at which changes are allowed.

## 3. Schedule

- Start: 11 January 2027
- G4 go/no-go: 22 January 2027
- Protocol v1.1 frozen: 22 January 2027

## 4. Current status (as of 4 November 2026)

Not started.

## 5. Prerequisites and dependencies

- Protocol v1.0, rubric v1, rating form, consent templates ([M-MA-05](M-MA-05.md))
- Feature-complete Ogun commit and successful dry run ([M-MA-06](M-MA-06.md), by 8 January 2027)
- Recruited raters for the calibration session; ethics/consent route answered (D-14)

## 6. Tasks

- [ ] **M-MA-07.1** Generate the pilot artefacts on the pilot inputs (kept separate from the main inputs; never reused as main data). *Outcome:* pilot run manifest, labelled `pilot`.
- [ ] **M-MA-07.2** Judge pilot: run the judge repeatedly on the same artefacts to measure judge stability, and record parse failures, latency and cost per evaluation. *Outcome:* judge stability and cost table.
- [ ] **M-MA-07.3** Rater calibration session: raters rate the pilot artefacts with the rubric; collect the time per unit and their comments on unclear anchors. *Outcome:* pilot ratings plus timing.
- [ ] **M-MA-07.4** Compute the pilot agreement (human–human, human–judge) with the methods of M-MA-05.9; revise unclear rubric anchors if the agreement is poor. *Outcome:* pilot agreement report; rubric v1.1 if changed (re-hashed in the registry).
- [ ] **M-MA-07.5** Estimate the variance between repeats and between inputs; set the final sample size and rated subsample with the rule from M-MA-05.11 and the budget cap. *Outcome:* decision D-12 recorded with its calculation.
- [ ] **M-MA-07.6** Run the analysis scripts end to end on the pilot data (load, clean, compute, plot). *Outcome:* scripts work; outputs labelled as pilot.
- [ ] **M-MA-07.7** Write the protocol v1.1 with a changelog against v1.0; freeze it (dated commit). *Outcome:* frozen protocol.
- [ ] **M-MA-07.8** Decide whether RQ-E (HITL sub-study) is run (D-15), based on instrumentation, participants and time. *Outcome:* decision recorded.
- [ ] **M-MA-07.9** G4 go/no-go with the supervisor (meeting or written). *Outcome:* minutes; go, go with changes, or no-go with a fallback plan.

## 7. Expected outputs and artefacts

- Pilot report (`planning/research/pilot-report.md`): what was tested, numbers, changes made
- Protocol v1.1 (frozen), rubric v1.1 if changed, final sample size
- Pilot data in `analysis/data/pilot/` (excluded from the confirmatory analysis)

## 8. Acceptance criteria (Definition of Done)

- The full pipeline has run end to end on pilot data.
- The final sample size is justified from pilot variance, rater capacity and budget.
- The protocol is frozen and dated before the first main run.
- The pilot data is labelled and kept out of the confirmatory analysis.
- The G4 decision is recorded.

## 9. Verification / supporting evidence

Pilot report, protocol changelog, dated freeze commit, G4 minutes.

## 10. Risks and mitigations

| Risk | Mitigation |
|---|---|
| Poor inter-rater agreement in the pilot | Clarify anchors, a second calibration round; reduce dimensions; if it stays poor, report agreement as a finding and adapt RQ-S |
| Rating takes much longer than planned | Smaller unit (lesson), fewer dimensions, smaller rated subsample |
| Judge unstable across repeats | Average over repeated judgements (decided before main data), or report the instability as part of RQ-S |
| Infrastructure bugs | Fix before the freeze on 22 January; the pilot exists to find them |

## 11. Supervisor review requirements

**G4**: go/no-go for the main study; confirmation of the final sample size and the RQ-E decision.

## 12. Thesis chapter connections

Ch. 5 Methodology (§ pilot study, final sample), appendix (pilot details).

## 13. Next milestone / handoff

→ [M-MA-08](M-MA-08.md): main data collection under protocol v1.1.
