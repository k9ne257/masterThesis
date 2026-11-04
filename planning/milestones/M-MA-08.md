# M-MA-08 — Main Experiments & Data Collection

← [Milestone index](milestone.md)

| Field | Value |
|---|---|
| Workstream | A (scientific research) · B (experiment execution) |
| Baseline period | Jan – Feb 2027 |
| Planned period (revised) | 25 Jan – 19 Feb 2027 (contingency week 22 – 26 Feb 2027) |
| Status | `NOT_STARTED` |
| Actual completion | — |
| Depends on | M-MA-07 (G4 go, frozen protocol v1.1, frozen Ogun commit) |
| Supervisor gate | none (G5 follows in M-MA-09) |
| Last updated | 4 November 2026 |

## 1. Scientific objective

Collect the main data exactly as specified in protocol v1.1: generation runs for all conditions × inputs × repeats, LLM-judge evaluations of all artefacts, and blinded human ratings of the agreed subsample; then lock the dataset.

## 2. Motivation and relevance

The answers to RQ-P and RQ-S depend on this dataset. Its value depends on following the protocol and on documenting every deviation.

## 3. Schedule

- Generation and judging: 25 January – 5 February 2027 (automated; parallel to rating preparation)
- Human ratings: about 1 – 19 February 2027 (rater time is the bottleneck; Rosenmontag, 8 February 2027, may reduce availability in Düsseldorf)
- Data lock: 19 February 2027; contingency up to 26 February 2027

## 4. Current status (as of 4 November 2026)

Not started.

## 5. Prerequisites and dependencies

- G4 go decision, protocol v1.1, final sample size ([M-MA-07](M-MA-07.md))
- Frozen Ogun commit, export and blinding scripts ([M-MA-06](M-MA-06.md))
- Signed consent from the raters (and from participants if RQ-E runs)

## 6. Tasks

- [ ] **M-MA-08.1** Execute the generation runs per the main manifest (conditions × inputs × repeats) on the frozen commit; record all run IDs. *Outcome:* complete run manifest.
- [ ] **M-MA-08.2** Integrity checks: failed runs, retries only as pre-specified in the protocol, evidence hashes verified. *Outcome:* integrity report; failures listed, not silently re-run.
- [ ] **M-MA-08.3** LLM-judge evaluation of all main artefacts (including the repeated judgements if the protocol requires them). *Outcome:* judge scores exported.
- [ ] **M-MA-08.4** Build the blinded rating packages and distribute them to the raters with the instructions. *Outcome:* packages sent; key file in `analysis/data/private/`.
- [ ] **M-MA-08.5** Collect the human ratings; monitor completion weekly; send reminders. *Outcome:* ratings complete to the pre-defined minimum.
- [ ] **M-MA-08.6** *(only if RQ-E is go)* Run the exploratory HITL sessions per the protocol; collect artefacts, timings and questionnaires. *Outcome:* RQ-E dataset, labelled exploratory.
- [ ] **M-MA-08.7** Track the API cost against the cap. *Outcome:* cost log (provider-reported tokens × dated prices).
- [ ] **M-MA-08.8** Keep a deviations log (anything not done as specified, with its reason and date). *Outcome:* `planning/research/deviations-log.md`.
- [ ] **M-MA-08.9** Data lock: freeze the dataset, compute checksums, write the dataset entry in `analysis/data/README.md` (Ogun commit, export date, manifest). *Outcome:* locked dataset (dated commit).

## 7. Expected outputs and artefacts

- Main dataset in `analysis/data/main/` (pseudonymised), private key and personal data in `analysis/data/private/`
- Run manifest, integrity report, cost log, deviations log
- Data-lock commit

## 8. Acceptance criteria (Definition of Done)

- All planned runs exist or are documented as failed according to the protocol's rules.
- Human ratings reach the pre-defined minimum coverage.
- The dataset is locked with checksums and provenance.
- Every deviation from the protocol is logged.

## 9. Verification / supporting evidence

Manifest, export files with checksums, data-lock commit, deviations log, cost log.

## 10. Risks and mitigations

| Risk | Mitigation |
|---|---|
| Raters drop out or are late | Buffer raters recruited in M-MA-05; contingency week; a pre-defined minimum coverage rule |
| Provider outage or model change during the runs | Run the generation early in the window; record the model identifiers per run; stop and log if the model version changes |
| Cost overrun | Cap with weekly tracking; prioritise the RQ-P/RQ-S runs over the extras |
| Temptation to change the rubric mid-study | Not allowed after the freeze; changes go into the deviations log and the affected analyses become exploratory |

## 11. Supervisor review requirements

Short written status update at the data lock (no formal gate).

## 12. Thesis chapter connections

Ch. 5 Methodology (§ data collection, as conducted), Ch. 6 Results (data basis).

## 13. Next milestone / handoff

→ [M-MA-09](M-MA-09.md): confirmatory analysis on the locked dataset.
