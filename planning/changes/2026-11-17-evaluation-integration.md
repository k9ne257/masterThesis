# Change log — evaluation integration (17 November 2026)

Scope: rubric-based evaluation, LLM judges, judge agreement, human review and HITL in the MSc thesis. Nothing committed; no Ogun file modified (read-only code audit + read-only `GET` requests to the local Ogun stack). MSc scope only — no MBA framing adopted.

## Files changed

| File | Sections | Change |
|---|---|---|
| `thesis/chapters/03-related-work.tex` | intro; §3.4 (new subsections 3.4.1–3.4.5); §3.6 gap + positioning | Rubric-based LLM evaluation (G-Eval, Prometheus, Chiang & Lee), educational LLM-judge studies (He-Yueya et al., He et al., Sebastian & Hoppe), judge limitations (position, verbosity/self-preference, leniency, task dependence, non-determinism), reliability vs validity vs educational effectiveness, weighted κ / Krippendorff α / ICC / kappa paradox, evaluation of teacher intervention. Gap kept as a qualified **evaluation** gap; new bullet on reliability and validity rarely reported together. Old `\citeneeded` (arXiv 2504.12732, 2602.13243, 2403.02795) resolved — all three screened at abstract level and cited. |
| `thesis/chapters/04-system-design.tex` | header; §4.2 tools; §4.5 prompt construction + model integration; **§4.7 rewritten**; §4.9 status table + limitations | Evaluation architecture from code at `feature/ogun-ai` `205381f`: evaluation record fields, rubric v1 details (anchors 1/3/5 only, N/A rule, flags, aggregation as Eq.), four judge adapters on a shared OpenAI-protocol base, settings, judge prompt = resource template + programmatic sections + format instruction/JSON schema (new listing), blinding and its leak, validation/failure categories, exact agreement/repeatability computations, table "recorded vs required", first-live-use smoke test (explicitly not a result). Model defaults per branch; reasoning effort not recorded on runs; cost not tracked. |
| `thesis/chapters/05-methodology.tex` | all sections (was placeholders) | Provisional protocol: RQ-P, RQ-S1 (reliability), RQ-S2 (validity), RQ-E (optional); one hypothesis H-P1; RQ traceability table; three-layer design; randomisation/blinding; pilot/freeze; input criteria; fixed snapshots + run manifest; failure/exclusion rules; strategies/models/judges (cross-provider primary judge, optional same-family arm); research rubric requirements; judge and human protocols; teacher review in RQ-E; four outcome groups; statistical analysis (nesting, mixed models, κ/α/ICC, bootstrap, sample-size rule); threats table. |
| `thesis/bibliography/manual.bib` | new block | 18 entries, metadata checked on arXiv/ACL Anthology/NeurIPS/PubMed/publisher pages; provenance per entry. |
| `thesis/glossary.tex` | acronyms | `ICC`, `RQ`. |
| `planning/milestones/milestone.md` | header, §7 decisions, §8 R-13, §9 mapping, §11 change log, **new §12 traceability** | D-19–D-23; RQ → measure → Ogun → artefact → section → gate → decision matrix; list of claims to keep out of the thesis. |
| `planning/milestones/M-MA-04.md`, `M-MA-05.md`, `M-MA-06.md` | status notes | RQ-S split proposal; task → Ch. 5 section mapping; M-MA-06.4 ticked with evidence; candidate research requirements. |
| `ai/ogun-audit.md` | new section | Re-audit at `205381f` + live data check. |
| `ai/current-state.md`, `ai/rules.md` | status; Ogun path | New repo location `Documents/webfreyServices/ogun/`. |
| `.vscode/settings.json` | LTeX dictionary | GroqCloud, Ollama, Krippendorff, frequentist, HITL, JudgeRelation. |

Not changed: `planning/roadmap/roadmap.tex` and `roadmap.pdf` (v0.9 may already be with the supervisor; changes for v1.0 are listed below), Chapters 1, 2, 6–8, Ogun repositories, CI.

## Implemented vs proposed (as written into the thesis)

| Implemented in Ogun (`feature/ogun-ai` `205381f`) | Proposed / outside Ogun |
|---|---|
| Separate, immutable `GenerationEvaluation` records; many per run | Research rubric (purpose `RESEARCH`, anchors at every point) |
| Rubric registry with SHA-256 guard; product rubric v1 (6 dims, 1–5, anchors 1/3/5, weighted mean) | Chance-corrected agreement (weighted κ, α, ICC), bootstrap intervals, mixed models |
| LLM judge: OpenAI, Gemini, Groq (called live), Ollama (not run); one attempt, recorded settings, no seed | Repeatability over all k repeats and per dimension |
| Judge prompt: resource template + programmatic sections; template hash stored, rendered prompt not | Human rating form, blinded export, key file |
| Evidence pinning + re-verification; validation; 6 failure categories | Run manifest instead of `Experiment` entity |
| Descriptive comparison + inter-judge exact/±1/MAD/signed diff; repeat consistency (first two repeats, overall only); JudgeRelation | Evaluation of refinement rounds, editing-time capture (RQ-E) |
| Token accounting | Cost estimates (tokens × dated prices) — **Ogun has no cost tracking** |
| Human evaluation data model only | Human rating submission |

## Verified directly

- Code of the evaluation package, rubric JSON, judge template, `application.properties`, Ogun `backend/ai/current-state.md` and spec 014 diff since `c25b368`.
- Live data (read-only GET): 7 evaluations, all on run `b8ab450e…` (BASIC, Gemini 4 Hydrogen); 6 COMPLETED, 1 FAILED (`JUDGE_OUTPUT_INVALID`); `runsCompared = 1`; the dashboard example is therefore a single-run smoke test. 51 runs in the DB, most without evidence capture.
- Bibliographic metadata of all new entries (abstract pages / records). Paper **content** is used at abstract level only and marked as such.
- LaTeX build: `latexmk -pdf` exit 0, no undefined citations/references, no overfull boxes; only pre-existing warnings (font shape `T1/lmss/bx/sc`, empty `references.bib`).

## Unresolved questions

1. G2: accept the RQ-S1/RQ-S2 split and H-P1? (D-01)
2. Judge models and whether a same-family judge arm is included (D-05, D-23); generation model and sampling (D-04, D-06).
3. Research rubric design, unit of evaluation (D-07, D-08); κ weighting (D-10); analysis framework (D-11).
4. Retry rule (D-20); STRUCTURED configuration procedure and source policy (D-19); configuration shown to human raters (D-22).
5. RQ-E: how round artefacts are judged (D-21) and whether RQ-E runs at all (D-15).
6. Domain (D-02): the judge prompt template says "healthcare training courses"; a non-healthcare domain needs a new judge prompt version.
7. Citations still needed: contamination in LLM-as-a-judge (Ch. 3), cluster bootstrap, ordinal mixed models, ordinal effect size (Ch. 5), modular monolith (Ch. 4).
8. Messick (1995): subtitle and DOI to be verified in Zotero; Bavaresco et al. to be replaced by the ACL 2025 record.
9. Roadmap v1.0 (after G1) should adopt: smoke-test status of the judge, RQ-S split, D-19–D-23.

## Environment / CI notes (not fixed)

- Ogun repositories moved to `C:\Users\Studium\Documents\webfreyServices\ogun\`; the memory/notes paths were updated.
- Ogun test suite not re-run (read-only rule).
- Nothing about the thesis CI or the logo was changed.
