# HITL Experimental Design — options for Chapter 5 (planning, not methodology)

Created 2026-11-04. Status: **proposal for supervisor review**. Nothing here is a result. Builds on [hitl-related-work-matrix.md](hitl-related-work-matrix.md) and [../../ai/ogun-audit.md](../../ai/ogun-audit.md).

## 1. What Ogun can and cannot measure today (code-verified, see audit)

| Needed for HITL research | Ogun today | Gap |
|---|---|---|
| Same inputs, automated output | STRUCTURED round 1 of a MULTI_STAGE run is exactly a STRUCTURED generation (same prompt `structured-v2`); stored as `rounds[0].aiOutputCourse` | — |
| Human-refined output | Each round stores the creator-edited course sent to the model (+ hash), the review notes and the model's output; finalisation stores the final course and whether it was edited after the last AI call | — |
| Separate human vs model contribution | Possible offline: diff `aiOutputCourse` (round n) vs `creatorEditedCourse` (round n+1) vs `aiOutputCourse` (round n+1). Built-in change summary is coarse (which module/lesson changed, no text diff) | Diff/edit metrics must be computed in `analysis/` |
| Judge the automated and the refined artefact | Judge evaluates only the run's `outputSnapshot` (= final course for MULTI_STAGE) | **Instrumentation needed**: evaluate round artefacts, or export them to an external evaluation |
| Editing effort | Round start/end timestamps, `workingCourseUpdatedAt`; no per-save log, no active editing time | **Instrumentation needed** (or measure externally: screen recording / timer) |
| Edits after finalisation (BASIC/STRUCTURED drafts) | Draft edited in place; AI original kept in `outputSnapshot`; no edit history (checkpoints only on `feature/course-generation`) | Use refinement workflow for the study, not free draft editing |
| Controlled sampling | No temperature/seed set; provider defaults | Decide: pin parameters (Ogun change) or measure variance with repeats |
| Human ratings in Ogun | Data model only, no submission API/UI | Collect human ratings outside Ogun (form/spreadsheet) |
| Experiment grouping | `Experiment` designed only | Record run IDs per condition in `analysis/` |

## 2. Candidate experiments

### A — Automated strategy comparison (BASIC vs STRUCTURED)
- **Question:** Do the two automated strategies differ in rubric quality (source grounding, objective coverage, …) on identical inputs?
- **Design:** k course specifications × source sets; each run with BASIC and STRUCTURED, r repeats each (to estimate model variance). Fixed model and prompt versions. LLM judge (blind) on all outputs; human rating on a subsample.
- **Feasibility:** high — no participants, fully within Ogun once the judge runs live. Note: STRUCTURED gets a richer configuration (blueprint, policy), so a difference reflects *strategy + configuration*, not prompt wording alone.

### B — Human refinement (STRUCTURED round 1 vs the same course after refinement)
- **Question:** How does creator refinement change the quality of the same generated course, and how much effort does it take?
- **Design:** within-artefact pre/post. Each participant receives a round-1 course generated from a fixed specification, refines it (edits + notes, ≤ 3 refinement calls), finalises. Compare round-1 output vs final course with blinded raters (raters do not know which version is which; order randomised).
- **Key confounders and controls:** see §3. Main threat: improvement may reflect the participant's expertise, not "HITL" as such — report it as the effect of *this* refinement workflow with *these* participants.
- **Feasibility:** medium — needs participants (see §4) and instrumentation (round-artefact evaluation, timing).

### C — Evaluation agreement (human vs LLM judge, original vs refined)
- **Question:** Does the LLM judge agree with human raters, and does agreement differ between automated and human-refined artefacts?
- **Design:** the artefacts of A and/or B rated by ≥ 2 human raters and ≥ 1 LLM judge on the same rubric; agreement per dimension (exact, ±1, weighted κ or Krippendorff's α — to be computed in `analysis/`, not in Ogun).
- **Feasibility:** high if A/B artefacts exist; human raters are the bottleneck (e.g. 2 raters × 30 artefacts).

**Do not** compare STRUCTURED runs with finalised MULTI_STAGE runs and attribute differences to "HITL": the two differ in participant, effort, time and number of model calls. Use the within-run comparison (round 1 vs final) instead.

## 3. Confounders (and handling)

| Confounder | Affects | Handling |
|---|---|---|
| Teacher expertise / subject familiarity | B | Record (questionnaire); stratify or report descriptively; same topic for all participants |
| Refinement effort and editing time | B | Cap AI calls (Ogun `max-ai-calls`), time-box the session, measure time |
| Quality of the initial AI output | B | All participants refine the *same* round-1 course per topic (generate once, give copies) — requires starting each participant's run from identical round-1 output, **not supported today** → alternative: same spec/sources, report round-1 quality as covariate |
| Model variability | A, B | Repeats per condition; report variance; pin model version; consider pinning temperature |
| Source difficulty / course complexity | A, B | Fixed set of specs/sources of comparable size; report per item |
| Rubric / criteria differences | A, B, C | One rubric version for all ratings (Ogun hash-checked); research rubric to be written |
| Evaluator bias (LLM: self-preference, verbosity, position; humans: halo, fatigue) | A, B, C | Cross-provider judge (Gemini generates, OpenAI judges); blind presentation; randomised order; length reported as covariate (Zheng et al. 2023) |
| Rater knowledge of condition | B, C | Blind: strip metadata, identical formatting for pre/post |

## 4. Measurements

| Measure | Type | Source | Supported in Ogun? |
|---|---|---|---|
| Source grounding / unsupported claims | Expert judgement (LLM judge + human) | Rubric dimension | Judge yes (final artefact only); human outside Ogun |
| Factual correctness | Expert judgement | Human domain expert | No (judge must not use own medical knowledge by design) |
| Pedagogical quality, objective alignment, clarity, structure, level | Expert judgement | Rubric | Judge yes; human outside Ogun |
| Structural completeness | Objective | Validators already enforce minimums → ceiling effect | Derivable |
| Edit amount (characters/lessons changed, edit type) | Objective | Diff of stored round artefacts | Derivable offline |
| Refinement rounds, AI calls, tokens | Objective | Refinement state, run telemetry | Yes |
| Editing time | Objective | — | **No** (instrument or measure externally) |
| Satisfaction, perceived control, trust | Subjective | Post-task questionnaire | No (outside Ogun) |
| Human–LLM agreement | Derived statistic | Ratings | Partly (judge–judge agreement yes; human ratings no) |

## 5. Feasibility within the schedule (hand-in before end of March 2027)

**Minimum viable study (recommended core):**
1. Experiment A with the LLM judge (no participants): e.g. 6 course specs × 2 strategies × 3 repeats = 36 runs.
2. Experiment C on a subsample: 2 human raters rate ~24 of these artefacts; agreement with the judge.
3. A **small, transparently scoped** Experiment B: 4–8 participants (colleagues, educators or domain experts), one topic each, round-1 vs final comparison, rated blind by the same raters. Reported as exploratory, not generalisable.

**Optional extension:** more participants for B; edit-time instrumentation; human rating UI in Ogun.

**Prerequisites in Ogun (owner decisions, not done from the thesis repo):** first live judge run; judge evaluation of round artefacts (or export); merged branch; optionally temperature pinning and edit timing.

**Ethics/privacy:** B and C involve people → consent, pseudonymised logs, retention (see `planning/ethics-and-data-plan.md`, still open). Do not run B before this is settled.

**If too few participants:** run B with the author plus 2–3 domain experts as refiners, state that refiners are not teachers in authentic practice, and treat B as a feasibility demonstration of the measurement method rather than an effect estimate.

## 6. Research questions — recommendation for supervisor review

No RQs are approved yet (Chapter 1 placeholder; `MA_notes.pdf` gives only an overarching question). Recommendation — **three RQs, HITL as one of them, not as the primary frame:**

- **RQ1 (automated generation):** How do a minimal and a structured, source-grounded generation strategy differ in the quality of the educational content they produce from identical specifications and sources?
- **RQ2 (human refinement):** How does iterative creator refinement change the rubric-assessed quality of the same generated course, and what editing effort does it involve?
- **RQ3 (evaluation):** To what extent do LLM-based judgements agree with human expert ratings of generated and human-refined educational content?

Rationale:
- The evidence supports an *evaluation* gap rather than a *capability* gap, so HITL fits best as an **experimental factor with its own RQ (RQ2)**, connected to the evaluation question (RQ3), not as a claim that Ogun's HITL is novel.
- RQ1 and RQ3 are feasible without participants; RQ2 is the riskiest (participants, ethics, instrumentation). If RQ2 cannot be run properly, it can be downgraded to an exploratory sub-study without breaking RQ1/RQ3.
- Making HITL the *primary* RQ is not recommended: it depends most on participants and on Ogun changes that are not yet made.

Alternatives: (a) HITL only as a system-design consideration (drop RQ2) — safest, least novel; (b) HITL primary — highest risk.
