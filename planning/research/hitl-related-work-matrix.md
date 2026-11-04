# HITL Related-Work Matrix (working document)

Created 2026-11-04. Basis for Chapter 3 (§3.3–§3.6). Focused, non-systematic analysis: 6 papers read in full (`lit/papers/`), 5 further sources checked at abstract level only. This is **not** a systematic review; conclusions are bounded by this sample.

## Analytical dimensions (developed for this thesis)

These six dimensions are an analytical framework introduced in this thesis, not an established taxonomy. They draw on the general HITL machine-learning literature (Mosqueira-Rey et al. 2023: control over the learning process shifts between system and human), mixed-initiative interaction (Horvitz 1999) and the agency/transparency/authority perspectives that Yasir et al. (2026, §2.3) summarise. They can overlap.

| # | Dimension | Meaning here | Not sufficient on its own |
|---|---|---|---|
| D1 | Human-initiated generation | Teacher supplies prompt, goals, sources | Every generator has this; not evidence of HITL authoring |
| D2 | Human review | Teacher inspects, accepts or rejects output | — |
| D3 | Human editing | Teacher changes generated material by hand | — |
| D4 | Human-guided regeneration | Teacher feedback or edits are fed into a further model call | Editing alone does not imply D4 |
| D5 | Iterative co-authoring | D2–D4 repeated over several cycles within one artefact | — |
| D6 | Human evaluation | Teachers/experts rate the output | May not influence generation at all |

Two further comparison columns: **traceability** (human and AI contributions can be told apart afterwards) and **HITL evaluation** (the *effect* of human intervention on the artefact or the teacher was studied empirically).

## Evidence codes

- **Dem** – demonstrated: used/observed in the reported study.
- **Des** – described: system description says it exists; not shown to be used or evaluated.
- **NR** – not reported (≠ not implemented).
- **Abs** – explicitly absent or explicitly rejected by the authors.
- **Unc** – unclear from the text.
- **n/a** – not applicable (e.g. a study of a general chatbot rather than a system).

## Matrix (papers read in full)

| System / study | Teacher-focused | Generation | D2 Review | D3 Editing | D4 Feedback-driven regen. | D5 Iterative | Traceability | HITL evaluation | D6 Human evaluation | Evidence |
|---|---|---|---|---|---|---|---|---|---|---|
| **LessonBuilder** — Yasir et al. 2026 (arXiv preprint, *not peer-reviewed*) | Dem (8 secondary computing teachers) | Lesson plan → learning/practice/quiz items; import from PDF/DOCX with retrieval | Dem (plan inspection; teacher decides to proceed; optional LLM Quality Review) | Dem (plan revision; item editor; manual authoring) | Dem/Des (Generator re-invoked with revision instructions; review suggestions applied *collectively*; chatbot proposals approve/discard after publication) | Dem, qualitatively ("ongoing negotiation", think-aloud) | Unc (persistent `LessonPlanningSession` stores inputs, plan, materials, revision instructions, review findings; separation of human vs AI text NR) | Qualitative only (focus groups + think-aloud, n = 8, single session); no output-quality measurement; classroom readiness judged during authoring (Limitations) | NR (LLM Quality Reviewer is advisory, explicitly "not independent verification") | §3.1–3.4, §4, §8; temperatures reported (0.1–0.4) |
| **Shiksha Copilot** — Dennison et al. 2026 (PACM HCI, CSCW, peer-reviewed) | Dem (1,043 teachers, 23 curators) | Learning objectives, 5E lesson plans (RAG), questions, EN→Kannada translation, chat | Dem (curators rate each content block) | Dem (manual and AI-assisted modification; edit logs) | Des (Table 1: "AI-based regeneration of LPs on LO change or with teacher feedback", power users / curators); usage extent NR | Des (curation: LO review → LP generation → review → translation → review) | **Dem** (both original AI version and curated version stored; edits quantified per block, 991 curated + 5,544 teacher LPs) | Descriptive: edit frequency/type, curator ratings (96.13 % of 7,744 English blocks "suitable"), surveys, interviews; no controlled or blinded pre/post quality comparison; student outcomes explicitly not examined (§6.4) | Dem (curator/teacher ratings) | §3.1–3.2, Table 1, §4.3, §5.1.1, §6.4 |
| **FACET** — Gonnermann-Müller et al. 2026 (arXiv v5, *not peer-reviewed*) | Des (teacher-facing web interface; teachers define personas/directives) | Personalised maths worksheets (learner, teacher, evaluator agents) | NR as authoring step | NR | **Abs** for automated loops ("tested several iterative refinement schemes … additional iterations did not improve the results"); teacher-driven regeneration NR | NR | NR | n/a | Dem (5 in-service teachers, 1–6 ratings, think-aloud) **and** LLM evaluator (10 iterations) reported side by side; no agreement statistic | Framework §, Evaluation §, Table 1 |
| **Velander 2026** (C&E Open, peer-reviewed) | Dem (61 questionnaires, 60 log participants) | General GPT-4o chatbot, lesson planning | n/a (chat) | n/a | Possible via chat; **observed rarely**: task delegation 54.8 %, negotiation/coordination 17.0 % of coded turns; 68.8 % low interactional agency | Dem but infrequent | n/a | Interaction patterns (CPS framework); output quality not measured | NR | §3.3.2, §4 |
| **Krushinskaia et al. 2026** (C&E Open, peer-reviewed) | Dem (78 pre-service teachers, randomised: expert bot vs ChatGPT) | Instructional design support | n/a | n/a | n/a | Dem (interaction length, prompts) | n/a | **Controlled** comparison of *interaction designs* on agency indicators (length, ownership, CPS behaviours); participants "often agreed with its output"; artefact quality NR | NR | Abstract, §3 |
| **Wang et al. 2026** (HSSC, systematic review, 28 studies 2015–2025) | — | — | — | — | — | AI as co-designer/partner in 13.3 % of studies; AI as assistant/draft generator most frequent | — | Review notes need for further research on co-design models | — | Table 5, Fig. 4 |

## Sources checked at abstract level only (classify after reading in full)

| Source | What the abstract states | Relevance |
|---|---|---|
| LessonPlanner — Fan et al., UIST '24 | Interactive lesson-plan construction (Gagné's nine events); within-subjects study, 12 participants vs ChatGPT baseline; improved lesson-plan quality and reduced workload; 6 expert interviews | Controlled system-vs-baseline comparison of *outcome quality*; does not isolate refinement |
| Ripplet — Cui et al., CHI '26 | Assessment authoring; edit a whole question or part by hand or by prompting; infers reusable commands from edits; 7 classroom teachers; 15-teacher study vs usual practice, teachers judged quality improved | Strong D3/D4/D5 capability; quality judged by teachers themselves |
| SimStep — Kaputa et al., CHI '26 (title only, via Yasir et al.) | "Human-in-the-loop authoring" of interactive simulations via task-level abstractions | Capability evidence; not read |
| Borchers et al., AIED 2026 (arXiv) | 1,349 AI feedback instances, 117 teachers; ~80 % accepted unchanged; edits mostly simplify; argues most evaluations judge LLM feedback quality in isolation and ignore the human review step | Direct support for an *evaluation* gap (different artefact: feedback, not courses) |
| (to screen) Generate-Filter-Edit study on GPT-4 maths items; Wang et al. 2025 multi-agent learning designers (arXiv 2508.16659); LLM-judge vs teacher agreement studies (arXiv 2504.12732, 2602.13243, 2403.02795) | Found in search 2026-11-04; metadata not verified | Read before citing |

## Candidate gaps — assessment

| # | Candidate gap | Supporting evidence | Contradicting evidence | Verdict | Can Ogun help? |
|---|---|---|---|---|---|
| 1 | Limited documentation of human intervention workflows | Wang et al.: co-designer mode only 13.3 % of studies; FACET does not describe teacher editing | LessonBuilder and Shiksha document workflows in detail; Ripplet, LessonPlanner, SimStep are built around them | **Not supported** as a general gap | — |
| 2 | Limited systematic evaluation of human refinement | LessonBuilder qualitative (n = 8); Shiksha descriptive edit logs and self-ratings; Borchers: evaluations judge output in isolation | Shiksha's scale; LessonPlanner/Ripplet controlled studies (but of systems, not of refinement) | **Partially supported**: refinement is observed and counted, but its effect on artefact quality is rarely measured on the same artefacts with independent, blinded raters | Yes, partly (round artefacts stored; judge cannot yet evaluate them) |
| 3 | No comparisons between automated and HITL approaches | Few studies compare same-input automated vs human-refined output | LessonPlanner vs ChatGPT; Krushinskaia expert bot vs ChatGPT (agency only); Ripplet vs usual practice | **Weakly supported**: comparisons exist between *systems/interfaces*, not between automated output and its refined version | Yes (STRUCTURED round 1 = automated baseline of the same run) |
| 4 | Insufficient traceability of human vs AI contributions | LessonBuilder unclear; FACET NR | Shiksha stores original + edited and quantifies edits | **Partially supported**; Shiksha is a counter-example at block level | Yes (per-round creator-edited course + hash + coarse change summary) |
| 5 | Limited reproducibility of iterative workflows | Model parameters often unreported (Shiksha: model named, parameters NR) | LessonBuilder reports temperatures/token limits | **Unclear**; reporting varies; not a robust claim | Partly (evidence hashes; but no sampling control) |
| 6 | Teacher effort vs quality improvement | Shiksha reports reduced planning time (self-report) and edit counts, but not linked to quality change | — | **Plausible, thinly evidenced** | Partly (no edit-time capture today) |
| 7 | Controlled comparison of generation strategies | FACET reports automated iterations did not help (single system) | LessonPlanner baseline comparison | **Plausible, not established** from this sample | Yes (BASIC vs STRUCTURED, same inputs) |

**Overall:** a *capability* gap ("existing systems lack HITL") is **not** supported — several systems implement review, editing and feedback-driven regeneration. A narrower *evaluation* gap is supported by the analysed evidence: how teacher refinement changes the quality of the same generated artefact, measured with blinded and repeatable criteria, and whether LLM judges agree with human raters on original versus refined artefacts. This verdict rests on 6 full-text and 5 abstract-level sources and must be re-checked after the literature matrix (20–30 papers) is complete.
