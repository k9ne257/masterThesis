# M-MA-06 — Ogun Research Prototype & Infrastructure

← [Milestone index](milestone.md)

| Field | Value |
|---|---|
| Workstream | **B (experimental software)** · C (Ch. 4) |
| Baseline period | Dec 2026 – Jan 2027 |
| Planned period (revised) | 30 Nov 2026 – 22 Jan 2027 (feature-complete 8 Jan; research freeze 22 Jan, after the pilot) |
| Status | `IN_PROGRESS` (baseline audit done; research-specific changes not started) |
| Actual completion | — |
| Depends on | M-MA-05 (research requirements); for design-independent items only M-MA-04 |
| Supervisor gate | readiness checked at G4 (M-MA-07) |
| Last updated | 4 November 2026 |

## 1. Scientific objective

Provide a research instrument that can run the protocol of M-MA-05 reproducibly: generate artefacts under controlled conditions, evaluate them with the LLM judge using the research rubric, and export runs, artefacts and scores with full provenance to `analysis/`. Ogun is the experimental platform, **not** the scientific contribution.

## 2. Motivation and relevance

The audit (`ai/ogun-audit.md`) shows that Ogun already has most of the research mechanics (strategies, immutable source snapshots with SHA-256, prompt template hashes, a versioned rubric registry, an LLM judge, agreement statistics), but:
- the evaluation subsystem exists only on `feature/ogun-ai`, the checkpoints only on `feature/course-generation`; neither is merged into `main`;
- the LLM judge has **never been run against a real provider**;
- no generation parameters (temperature, seed) are set;
- there is no research rubric, no `Experiment` entity and no human-rating input;
- round artefacts of the refinement workflow cannot be judged, and editing time is not captured.

## 3. Schedule

- Start: 30 November 2026 (design-independent items: pin commit, first live judge run, export)
- Feature-complete: 8 January 2027
- Research freeze (tagged commit): 22 January 2027, after fixes found in the pilot
- 21 December 2026 – 3 January 2027 is planned as reduced capacity

## 4. Current status (as of 4 November 2026)

- Done: read-only audit of all three Ogun worktrees (`ai/ogun-audit.md`, 4 November 2026).
- Ch. 4 first draft describes the implemented state, with explicit status per component.
- Nothing research-specific implemented yet. The Ogun repositories are not changed from the thesis repository; all code changes happen in the Ogun repository under its own conventions.

## 5. Prerequisites and dependencies

- Research requirements from [M-MA-05](M-MA-05.md) (rubric, sampling decision, unit of evaluation, logging spec)
- Approved scope from G2 (decides whether RQ-E instrumentation is needed at all)

## 6. Scope rule

Implement Ogun functionality **only** when it serves a numbered research requirement (R-xx) that traces back to an RQ. Explicitly **out of scope** for the thesis time budget: billing and cost governance UI, marketing, general organisation/tenant administration, authentication/RBAC (M-SEC; unless a participant study needs it, see R-10), production deployment and scaling, mobile applications, publication workflow (M9), and new product features. Product work on Ogun can continue, but it is not counted as thesis work and must not block the research freeze.

## 7. Tasks

- [x] **M-MA-06.1** Audit Ogun against the research needs. *Evidence:* `ai/ogun-audit.md` (inventory, claim check, HITL findings, open technical evidence).
- [ ] **M-MA-06.2** Derive the research requirements list R-01 … R-nn from the protocol; for each: the RQ it serves, the current Ogun status, the planned change or the workaround outside Ogun. *Outcome:* `planning/research/research-requirements.md`.
- [ ] **M-MA-06.3** Choose one Ogun commit that contains the evaluation subsystem (and checkpoints if needed), merged in the Ogun repository. *Outcome:* commit hash recorded (decision D-16 prepared).
- [x] **M-MA-06.4** First live LLM-judge run on 1–2 existing runs; confirm the judge model identifier and record token usage. *Outcome:* evaluation records; issues fixed or listed. *Evidence (17 Nov 2026):* Ogun `feature/ogun-ai` `205381f`, `backend/ai/current-state.md` §"Model switch (2026-11-17)"; read-only check of `GET /api/evaluations/agreement` and `/comparison` on the local stack: 7 evaluations under `ogun-course-quality` v1, **all on one BASIC run** (Gemini generator), 6 COMPLETED, 1 FAILED (`JUDGE_OUTPUT_INVALID`, missing dimension); judges OpenAI ×2 models and Gemini (same model as generator). Smoke test only — no figures usable as results. Issues found: model defaults changed several times that day; generation reasoning effort not recorded on runs; repeat-consistency uses only the first two repeats.
- [ ] **M-MA-06.5** Register the research rubric v1 in the rubric registry (manifest with SHA-256). *Outcome:* rubric hash.
- [ ] **M-MA-06.6** Implement the sampling decision D-06 (pin temperature/seed per run and store it) or document the repeat strategy. *Outcome:* generation parameters visible in the run evidence, or documented as provider defaults.
- [ ] **M-MA-06.7** Group runs into conditions with a minimal mechanism: a run-ID manifest per condition in `analysis/` instead of the full `Experiment` entity (M-AI.4), unless the protocol needs more. *Outcome:* manifest format and a script that validates it.
- [ ] **M-MA-06.8** Export pipeline Ogun → `analysis/data/`: runs, outputs, evidence hashes, judge scores, token usage, with the Ogun commit and export date. *Outcome:* export script plus a dataset entry template in `analysis/data/README.md`.
- [ ] **M-MA-06.9** Export blinded rating material: strip metadata, uniform formatting, random artefact IDs; the key file goes to `analysis/data/private/`. *Outcome:* rating packages reproducible from the export.
- [ ] **M-MA-06.10** *(only if RQ-E is kept at G2)* Make round-1 and final artefacts evaluable (judge or export), and capture editing time (in Ogun or by external timing). *Outcome:* R-IDs for RQ-E fulfilled, or RQ-E dropped at G4.
- [ ] **M-MA-06.11** Re-run the Ogun test suite on the candidate commit and record the result (the last stored report from 8 October 2026 shows 418 tests, 1 failure). *Outcome:* test report summary.
- [ ] **M-MA-06.12** End-to-end dry run: 1 input × 2 strategies → judge → export → analysis script reads it. *Outcome:* dry-run log; feature-complete by 8 January 2027.
- [ ] **M-MA-06.13** Research freeze: tag the commit, record it in `analysis/data/README.md`, update Ch. 4 to describe exactly that commit. *Outcome:* tag + Ch. 4 status table updated (by 22 January 2027).

### Candidate research requirements (input for M-MA-06.2, 17 Nov 2026; not yet numbered R-xx)

Derived from the Ch. 5 draft and the re-audit of the evaluation subsystem. Each needs an RQ link before it is implemented.

| Candidate | Serves | Ogun today | Change in Ogun or workaround |
|---|---|---|---|
| Research rubric (purpose `RESEARCH`, anchors at every point) | RQ-P, RQ-S | only product rubric v1, anchors 1/3/5 | register rubric JSON + manifest hash |
| Explicit generation and judge model pinning per study | RQ-P, RQ-S | defaults changed several times on 17 Nov 2026 | config per study + check reported model in export |
| Record generation sampling settings (reasoning effort, temperature, seed) on the run | RQ-P | run records model only | Ogun change, or document settings in manifest |
| Repeatability over all k repeats, per dimension | RQ-S1 | Ogun: first two repeats, overall score only | analysis script on export (no Ogun change needed) |
| Chance-corrected agreement (κ, α, ICC) with intervals | RQ-S1/S2 | not computed (by design) | analysis script |
| Evaluation export (scores, rationales, flags, settings, hashes, status, failures) | all | REST API only | export script |
| Blinded human rating packages + key file | RQ-S2 | — | export script (`analysis/data/private/` for key) |
| Judge template domain wording ("healthcare training courses") | RQ-P, RQ-S (if domain ≠ healthcare, D-02) | fixed in `llm-judge/v1.txt` | new judge prompt version if needed |
| Store rendered judge prompt or prove reconstruction | reproducibility | template hash only | reconstruction test, or Ogun change |
| Evaluate refinement-round artefacts | RQ-E only | final artefact only | D-21 |
| Editing-time capture | RQ-E only | not captured | instrumentation or external timer |

## 8. Expected outputs and artefacts

- `planning/research/research-requirements.md` (traceable R-IDs)
- Tagged Ogun research commit; test report summary
- Export and blinding scripts in `analysis/scripts/`; manifest format
- Updated Ch. 4

## 9. Acceptance criteria (Definition of Done)

- Every code change made for the thesis traces to an R-ID; no out-of-scope features in the thesis effort.
- The end-to-end dry run succeeds on the frozen commit.
- The frozen commit, model identifiers, prompt and rubric hashes are recorded.
- Ch. 4 describes the frozen commit, not a mix of branches.

## 10. Verification / supporting evidence

Ogun tag and commit hash, test report, dry-run log, export files with provenance, Ch. 4 diff.

## 11. Risks and mitigations

| Risk | Mitigation |
|---|---|
| Scope creep from product development (R-01) | R-ID traceability; feature-complete date 8 January; product work explicitly outside the thesis plan |
| Branch merge conflicts | Pin `feature/ogun-ai` plus only the needed commits if a full merge is not ready |
| Judge fails live (schema, timeouts, model name) | First live run in early December, not in January |
| No time for RQ-E instrumentation | RQ-E is optional; the drop decision is at G4 |
| Fallback if Ogun's judge cannot be used | Run the same judge prompt and rubric from a script in `analysis/scripts/` on exported artefacts, with the same logging |

## 12. Supervisor review requirements

No separate gate; the infrastructure readiness is part of the G4 go/no-go.

## 13. Thesis chapter connections

Ch. 4 Design and Implementation of Ogun (Research System), Ch. 5 Methodology (§ experimental infrastructure), appendix (prompts, rubric).

## 14. Next milestone / handoff

→ [M-MA-07](M-MA-07.md): the pilot runs on the feature-complete commit; fixes are made before the freeze on 22 January 2027.
