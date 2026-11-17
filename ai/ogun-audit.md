# Ogun Architecture Audit (for Chapter 4)

Read-only audit of the Ogun repositories, carried out 2026-11-04. Nothing in Ogun was modified. This file is the evidence base for `thesis/chapters/04-system-design.tex`; every implementation claim in the chapter should trace back to a row here.

## Audited state

| Worktree | Branch | Commit | Role in the thesis |
|---|---|---|---|
| `medivio/medivio-ogun` | `main` | `3e339a3` | Merged baseline (M0–M7.3, M-AI.0.1–M-AI.2). No evaluation subsystem, no checkpoints. |
| `medivio/ogun-ai` | `feature/ogun-ai` | `c25b368` | **Primary audit target.** `main` + M-AI.3 (evidence hardening, evaluation subsystem) + M-SEC/M-AI.5–9 planning docs. |
| `medivio/ogun-courses` | `feature/course-generation` | `a0980c6` | `main` + M7.x (cancellation, round comparison) + M8 (checkpoints). |

**Consequence for the thesis:** no single branch contains everything the chapter describes. The evaluation subsystem exists only on `feature/ogun-ai`; checkpoints only on `feature/course-generation`. Neither is merged into `main`. The chapter states this and must be updated once the branches are merged (or the thesis pins a merged commit).

Method: source code first (`backend/src/main`, resources, `build.gradle`, `frontend/package.json`), architecture docs/specs only for rationale. Tests were **not** re-run (Ogun treated as read-only); the last stored JUnit report (`backend/build/test-results/test`, 2026-10-08) shows 418 tests, 417 passed, 1 failure (`MultiStagePromptBuilderTest`, a CRLF line-ending issue that `.gitattributes` added in `7001ab5` should have fixed; not re-verified).

## Architecture inventory

Status: **I** implemented · **P** partially implemented · **D** designed only (specs) · **PL** planned (roadmap mention only).

| Component | Purpose | Status | Evidence (paths relative to `ogun-ai/backend/src/main/java/com/webfrey/ogun/` unless stated) |
|---|---|---|---|
| Frontend (Next.js 16.2.6, React 19.2.4, Tailwind 4, recharts) | Authoring UI, Ogun AI console | I | `frontend/package.json`, `frontend/app/(dashboard)/admin/{courses,ogun-ai}` |
| Backend modular monolith (Spring Boot 4.0.8-SNAPSHOT, Java 21) | All domain logic, orchestration | I | `backend/build.gradle`; packages `course`, `source`, `generation`, `assessment`, `evaluation`, `shared` |
| Persistence (MySQL 8.4 via JPA; H2 for tests) | Domain storage | I | `application.properties` (`ddl-auto=update`, no migration files) |
| Object storage (MinIO, S3 API, AWS SDK 2.29.52) | Uploaded source files | I | `shared/storage/S3ObjectStorage.java`, bucket `ogun-sources` |
| Course domain | `Course`, `CourseSpecification`, `CourseVersion` (content JSON, LONGTEXT) | I | `course/domain/*` |
| Source ingestion: TEXT, PDF (PDFBox 3.0.3), URL snapshot (JDK HttpClient + Jsoup 1.18.3, SSRF guard) | Grounding material | I | `source/*`, `source/url/PublicUrlGuard.java`, `shared/extraction/PdfContentExtractor.java` |
| Source-context budgeting (250k chars, FULL/PARTIAL/OMITTED) | Bound prompt size | I | `generation/prompt/SourceContextBuilder.java`, `ogun.ai.source-context.max-characters` |
| `GenerationRun` lifecycle (PENDING, RUNNING, AWAITING_REVIEW, AWAITING_CREATOR_INPUT, COMPLETED, FAILED, CANCELLED) + stages | Async run state, telemetry | I | `generation/domain/GenerationRun.java`, `GenerationRunStatus.java` |
| Async execution on bounded in-process pool, stale-run recovery | No queue/broker | I | `generation/application/GenerationConfig.java`, `StaleGenerationRunRecovery.java` |
| BASIC strategy (single minimal prompt, ≥4 modules × 3 lessons) | Experimental baseline | I | `BasicGenerationExecutor.java`, `prompts/course/basic/v1.txt` |
| STRUCTURED strategy (language, pedagogy, STRICT/AUGMENTED source policy, citations, module/lesson blueprint, per-lesson sources, one call) | Configured single-call generation | I | `StructuredGenerationExecutor.java`, `StructuredGenerationOutputValidator.java`, `prompts/course/structured/v2.txt` |
| MULTI_STAGE strategy = STRUCTURED round 1 + creator-driven refinement rounds (max 4 AI calls) + explicit finalize | Human-in-the-loop | I | `MultiStageGenerationExecutor.java`, `RefinementPromptBuilder.java`, `RefinementState/Round/Finalization.java`, `prompts/course/multi-stage/refine/v1.txt` |
| Former autonomous M7 pipeline (PLAN→GENERATE→CRITIQUE→REVISE) | Superseded | code kept, not called | `MultiStagePromptBuilder.java`, `RevisionPolicy.java`, prompt files `plan/generate/critique/revise` |
| Previous-course context (frozen, hashed earlier versions as non-citable context) | Continuity across versions | I | `PreviousCourseContextResolver.java`, `prompt/PreviousCourseContextBuilder.java` |
| Strategy selection | Isolated strategies | **P** | `GenerationExecutorRouter.java` is a `switch` and routes only BASIC; STRUCTURED and MULTI_STAGE have own endpoints/services (see discrepancies) |
| Provider abstraction `AiClient` → `SpringAiClient` (Spring AI 2.0.0; Gemini default `gemini-3.5-flash-lite`, OpenAI alternative), structured output via `BeanOutputConverter`, 180 s timeout | Vendor independence | I | `generation/provider/AiClient.java`, `SpringAiClient.java`, `application.properties` |
| Generation parameters (temperature, seed) | Sampling control | **not set** | No temperature/seed property for generation; provider defaults apply (OpenAI generation reasoning effort `none`) |
| Token accounting (provider-reported input/output/total, never derived) | Usage telemetry | I | `ProviderTokenUsage.java`, `GenerationRun.{inputTokens,outputTokens,tokenUsage}` |
| Monetary cost tracking / pricing | Unit economics | **PL** (M-AI.5–9, docs only) | `docs/specs/013` §AI cost governance, `business_costs.md` |
| Provider latency, failure categories (`M-AI.0`) | Observability | **PL** | `backend/ai/current-state.md` M-AI table |
| Run explorer + operational comparison API/UI (`M-AI.1/2`) | Telemetry analysis | I | `GenerationRunDetailController`, `generation/application/comparison/*`, `/admin/ogun-ai`, `/compare` |
| Run evidence: immutable source snapshots + SHA-256, evidence-set hash, specification snapshot + hash, prompt-template refs (path + SHA-256) | Traceability | I (ogun-ai only) | `GenerationRunSourceSnapshot.java` (`@Immutable`), `EvidenceHashes.java`, `SpecificationEvidence.java`, `PromptTemplateRef.java` |
| Prompt versioning | Named prompt assets | **P** | Templates are files; the `promptVersion` label comes from config while the template path is hard-coded; the template hash is the reliable identity |
| Evaluation domain (`GenerationEvaluation`, `EvaluationScore`, separate from runs, many per run, immutable when finished) | Quality judgments | I (ogun-ai only) | `evaluation/domain/*` |
| Rubric registry (manifest with SHA-256, refuses to start on changed released rubric) | Versioned criteria | I | `evaluation/rubric/RubricRegistry.java`, `resources/evaluation/rubrics/manifest.json` |
| Rubric `ogun-course-quality` v1 (PRODUCT; 6 dimensions, 1–5, weighted mean) | Product quality rubric | I | `resources/evaluation/rubrics/ogun-course-quality/v1.json` |
| Research rubric for the thesis | Thesis measurement | **not created** | `current-state.md` M-AI.3.4 |
| LLM judge: provider-neutral `JudgeClient`, `OpenAiJudgeClient` (JSON schema output, retries 0, reasoning effort low), blind prompt `judge-v1` | Automated evaluation | I, **never run live** | `evaluation/judge/*`, `evaluation/provider/OpenAiJudgeClient.java`, `prompts/evaluation/llm-judge/v1.txt` |
| Evidence integrity check before judging | No judging of unverified runs | I | `EvaluationEvidenceLoader.java` (`EVIDENCE_INTEGRITY_FAILED`) |
| Evaluation comparison & judge agreement (mean, sd, median, distribution; mean abs. diff., exact/±1 agreement) | Judge reliability | I | `evaluation/comparison/EvaluationComparisonService.java`, `GET /api/evaluations/{comparison,agreement}` |
| Human evaluation | Human ratings | **P** (record shape only, no submission API/UI) | `GenerationEvaluation.human`; `current-system-map.md` |
| Deterministic evaluator, claim-level fidelity | — | **D** (deferred) | `014` §19.16 |
| `Experiment` entity | Group runs into studies | **D** (`M-AI.4`) | `docs/specs/013` §Experiment; no code (`grep Experiment` empty) |
| Checkpoints (`CourseCheckpoint`, copy-on-write, restore) | Version history | I (ogun-courses only) | `ogun-courses/.../course/domain/CourseCheckpoint.java` |
| Publication | Release workflow | **PL** (M9) | — |
| Assessment generation | Quiz generation | I | `assessment/*`, `prompts/assessment/v1.txt` |
| Security (Keycloak, OIDC, JWT, RBAC, tenants) | Access control | **D** (M-SEC) — **no security in code** | `docs/architecture/security-architecture.md`, `ai/security/current-state.md`; no Spring Security dependency |
| Tests | Verification | I | 50 test classes; JUnit + Spring Boot ITs on H2 with `FakeAiClient`/in-memory storage |

## Claims in the planning prompt, checked

| Claim | Verdict |
|---|---|
| "Token usage and cost tracking" | Token usage: yes. **Cost: no** (planned M-AI.5). |
| "Rubric management, evaluator agreement, stored evaluation results" | Yes, but only on `feature/ogun-ai`; judge never called against a real provider. |
| "Experiment management / experiment configurations" | **No.** `Experiment` is designed only (M-AI.4). Runs can be compared manually. |
| "Immutable source snapshots" | Yes (M-AI.3.0, `feature/ogun-ai` only); runs before 2026-10-08 have none. |
| "Model selection, generation parameters" | Provider/model by configuration only (one active provider per deployment). **No generation parameters** (temperature, seed) are set. |
| "Strategy abstraction enables systematic experimental variation" | Partly: strategies are separate classes, but only BASIC goes through the router; STRUCTURED and MULTI_STAGE have own services. MULTI_STAGE includes human edits, so it is not a pure model condition. |
| "Security: identity, authorization, tenant isolation" | **Designed only.** No authentication exists; every endpoint is open. |
| "Existing ADRs" | No ADR files. Decisions live in `docs/architecture/*.md` and specs; security has decisions D1–D16. |
| "Requirements documents" | No standalone requirements document. Requirements must be derived from `CLAUDE.md`, `arch.md`, specs `001`–`014`. |
| "Ogun supports multiple LLMs" | Two providers (Gemini, OpenAI) for generation, switched by configuration; OpenAI only for judging. |

## Documentation discrepancies found

1. `docs/architecture/arch.md` lists `SimulatedGenerationExecutor` as V3; it was deleted in M7. MULTI_STAGE is the M7.3 refinement executor.
2. `backend/ai/current-state.md` package layout still lists `SimulatedGenerationExecutor`/`SimulationProperties`, and line 889 says "No `evaluation` … packages exist yet" although `evaluation` exists.
3. `current-state.md` milestone table: M10 row says "No `Evaluation` entity anywhere"; M-AI.3 row says "`3.1`+ not started" inside a row marked COMPLETE; M7.2 appears twice with different statuses.
4. `CLAUDE.md` "Not built yet" lists evaluation, contradicting its own M-AI.3 bullet.
5. `current-system-map.md` says STRUCTURED prompt version `structured-v1`; config default is `structured-v2`. It also lists specification snapshot and template hash as missing, which the M-AI.3.0 hardening added.
6. `CLAUDE.md`/`arch.md` require strategy selection "via a resolver, not an if/else or switch chain"; `GenerationExecutorRouter` uses a `switch` (exhaustive, for BASIC only).
7. `docs/specs/014` §8.3 says "no overall score"; superseded by §19.9 (weighted mean). Internally documented, but readers of §8 alone get the wrong picture.
8. `docs/specs/006` "MBA Experiment Requirements" status note (2026-09-25) says source text is not captured; outdated since M-AI.3.0.
9. `ogun-courses` commit `a0980c6` message says "not live tested"; its `current-state.md` reports a 20/20 runtime verification on 2026-10-08.
10. Docs call Ogun an "MBA research prototype"; the MSc thesis is a separate study. The thesis should not adopt the MBA framing.

## HITL findings (second pass, 2026-11-04, all three branches)

| Finding | Evidence |
|---|---|
| M7.3 refinement workflow exists on **all three branches** (`main`, `feature/ogun-ai`, `feature/course-generation`); the latter adds mid-call cancellation (`GenerationRunEndedException`) and round comparison (frontend) | `application/RefinementRound.java`, `RefinementState.java`, `MultiStageGenerationService.java` on each worktree |
| Round 1 = STRUCTURED prompt (`structured/v2.txt`); refinement rounds use `multi-stage/refine/v1.txt` with placeholders `{{OGUN_WORKING_COURSE}}`, `{{OGUN_IMPROVE_NOTES}}`, `{{OGUN_PRESERVE_NOTES}}`, `{{OGUN_ADDITIONAL_NOTES}}`, `{{OGUN_MANUAL_EDIT_STATE}}`; priority: notes > working course > source policy > previous context > general knowledge | `resources/prompts/course/multi-stage/refine/v1.txt`, `prompt/RefinementPromptBuilder.java` |
| Edited course **is** passed to the next model call (human-guided regeneration), not only stored | `RefinementPromptBuilder`, `MultiStageGenerationService.refine` |
| Per round stored immutably: `aiOutputCourse`, `input.creatorEditedCourse` + hash, `manualChangesPresent`, `manualChangeSummary` (module/lesson level, "never a text diff"), `reviewNotes`, call metrics, errors | `RefinementRound.java`, `WorkingCourses.describeChanges` |
| Finalisation record: `finalizedAfterRound`, `finalizedWithManualEditsAfterLastAiCall`, call counts, `finalCourse` + hash | `RefinementFinalization.java` |
| Saves between rounds keep only the latest working course (`workingRevision`, `workingCourseUpdatedAt`); **no per-save history, no editing-time capture** | `RefinementState.java`, `saveWorkingCourse` |
| Optimistic concurrency on saves (`expectedRevision` → 409) and pessimistic row lock for refine | `MultiStageGenerationService`, `RefinementRunLock` |
| Working course validation after round 1: structural floor + size guardrails + citation provenance (per lesson while blueprint shape holds, run-wide after restructuring) | `WorkingCourseValidator.java` Javadoc |
| Judge evaluates only `GenerationRun.outputSnapshot` (= finalised course for MULTI_STAGE); **round artefacts cannot be judged** | `evaluation/application/EvaluationEvidenceLoader.java` l. 53–79 |
| Free draft editing (BASIC/STRUCTURED): in place on `main`/`ogun-ai`, model original stays in `outputSnapshot`; checkpoints with `basedOnVersionId` only on `feature/course-generation` | `CourseService.updateDraftContent`; ogun-courses `CourseCheckpoint` |
| Prompt composition: one **user** message (no system message) = filled template + Spring AI `BeanOutputConverter` format instruction; assembled prompt not stored | `SpringAiClient.generate`, `callWithTimeout` (`chatClient.prompt().user(prompt)`) |

## Open technical evidence needed before the chapter is final

- Merge state: which commit the thesis will document (ideally one merged commit containing M-AI.3 and M8).
- First real LLM-judge run (OpenAI key, confirm the default judge model name `gpt-5.6-luna`).
- Re-run of the test suite on the chosen commit.
- Whether generation should pin temperature/seed for the experiments (currently provider defaults).
- A research rubric for the thesis (the existing rubric is a product rubric).

## Re-audit of the evaluation subsystem (17 November 2026)

Read-only. **The Ogun repositories moved** from `Documents/medivio/` to `C:\Users\Studium\Documents\webfreyServices\ogun\` (`medivio-ogun`, `ogun-ai`, `ogun-courses`, plus new `ogun-billing`, `ogun-ui`, `ogun-homepage`). `feature/ogun-ai` advanced `c25b368` → **`205381f`** (4 commits, 9–17 Nov: judge milestones, Groq/Gemini/Ollama judges, model switch). `main` is at `5416ead` (branding/package files only; still no evaluation subsystem). `feature/course-generation` unchanged (`a0980c6`). Tests were not run.

| Topic | Finding | Evidence (`ogun-ai/backend/src/main/...`) |
|---|---|---|
| Judge adapters | `OpenAiJudgeClient`, `GroqJudgeClient`, `OllamaJudgeClient`, `GeminiJudgeClient`, all on abstract `OpenAiProtocolJudgeClient` (one attempt, `maxRetries(0)`, timeout, JSON-schema structured output + appended format instruction, `format` stripped from non-string schema types) | `evaluation/provider/*` |
| Judge defaults (config, changed several times on 17 Nov) | OpenAI judge `gpt-6-luna`, effort `low`, no temperature, 8,000 output tokens; Groq `openai/gpt-oss-120b`; Gemini `gemini-4-hydrogen` (selectable, never default); Ollama `qwen3:8b`, disabled by default | `resources/application.properties` |
| Generation defaults (evaluation branch) | Gemini `gemini-4-hydrogen` (was `gemini-3.5-flash-lite`); OpenAI `gpt-5-nano`, reasoning effort `minimal` (was `gpt-5.6-luna`/`none`). **Run records model, not reasoning effort.** | `application.properties`, `backend/ai/current-state.md` |
| Rubric v1 anchors | Anchors only at **1, 3, 5**; judge told 2/4 lie between. Not-applicable only for `source_grounding` (no source text). 6 flag types. `judgeInstructions` forbid own medical knowledge. Purpose `PRODUCT` (enum also `RESEARCH`, `EXPERIMENT`). | `resources/evaluation/rubrics/ogun-course-quality/v1.json`, `rubric/RubricPurpose.java` |
| Aggregation | Weighted mean over scored dimensions, weights renormalised, rounded to 3 dp; computed by Ogun | `rubric/Rubric.overallScore` |
| Judge prompt | Resource template `prompts/evaluation/llm-judge/v1.txt` (role says "healthcare training courses") + programmatic `DIMENSIONS`/`SOURCES` sections (`JudgePromptBuilder`), one-pass placeholder substitution, evidence budget 200k chars (per-judge override), cut marked + counted. **Stored: prompt version + template SHA-256, not the rendered prompt.** Configuration section shown only for non-BASIC runs (blinding leak). | `application/JudgePromptBuilder.java`, `EvaluationService` l. 106–108, `EvaluationEvidenceLoader` |
| Evaluation record | Fields: evaluator type, judge provider, model requested/reported, settings JSON, prompt version/hash, reviewer ref/role (HUMAN), rubric key/version/hash/purpose, artefact/source/spec hashes, evidence chars total/provided, overall score, summary, feedback JSON, tokens, latency, failure category/message, created/started/completed. Scores in `EvaluationScore` (score null ⇔ not applicable, rationale). Terminal states immutable. | `domain/GenerationEvaluation.java`, `EvaluationScore.java` |
| Failure categories | `JUDGE_PROVIDER_ERROR`, `JUDGE_TIMEOUT`, `JUDGE_OUTPUT_INVALID`, `EVIDENCE_INTEGRITY_FAILED`, `INTERRUPTED`, `INTERNAL_ERROR` | `domain/EvaluationFailureCategory.java` |
| Inter-judge agreement | Latest completed eval per (run, judge); all pairs of distinct judges per run; judge = provider/reported model; per pair: n runs, mean \|A−B\| and mean A−B of overall; per dimension: n, MAD, exact rate, within-1 rate. A/B order = alphabetical judge id. Per run: spread + SD of overall. Within one rubric version **and hash**. | `comparison/EvaluationComparisonService.agreement` |
| Repeatability ("repeat consistency") | Per judge: runs with ≥2 completed evals; mean \|first − second\| of **overall score only, first two repeats only** | `repeatConsistency` |
| Not computed | κ, α, ICC, CIs, tests (by design: "purely descriptive") | class Javadoc, `ScoreStats` |
| JudgeRelation | SAME_MODEL / SAME_PROVIDER / CROSS_PROVIDER / HUMAN / UNKNOWN from provider **keys** (Groq-hosted OpenAI model counts as cross-provider) | `comparison/JudgeRelation.java`, spec 014 §19.5 |
| Human evaluation | Record shape + `EvaluatorType.HUMAN`; still **no submission API/UI** | `GenerationEvaluation.human`, `EvaluationController` (GET/POST only for LLM judge) |
| Cost | Still **no** cost tracking in code; prices appear only in docs and config comments | `grep -i cost/price` in `src/main/java`: Javadoc mentions only (guardrails), no cost field or computation |

**Live data check (17 Nov 2026, read-only GET on the local Docker stack, `localhost:8080`):** `/api/evaluations/comparison` (group by JUDGE, ALL_EVALUATIONS): 6 completed, 1 failed. `/api/evaluations/agreement`: `runsCompared = 1`. All 7 evaluations belong to run `b8ab450e…` (BASIC, `google-genai`/`gemini-4-hydrogen`). Judges: `openai/gpt-5-nano-2025-08-07` (2 completed, 1 failed `JUDGE_OUTPUT_INVALID`, both completed all 5s), `openai/gpt-6-luna` (3 completed), `google-genai/gemini-4-hydrogen` (1 completed, SAME_MODEL). Repeat consistency for luna uses 2 of its 3 repeats. The database holds 51 runs (most created before evidence capture on 2026-10-08, so not evaluable). **This is a smoke test; no figure from it may appear as a result.**
