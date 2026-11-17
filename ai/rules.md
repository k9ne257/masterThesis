# Rules & Approaches

Durable rules and working approaches for this thesis, for both the author and AI assistants. Read this before changing anything in the repository. The moving state (what's done, what's open) lives in [current-state.md](current-state.md); setup, build and tooling details live in the root [README.md](../README.md).

## 1. Language & style

- The thesis is written in **English, British spelling and diction**: -ise/-isation (*organise, optimisation*), *modelling, centred, colour, behaviour, analyse, judgement*, *programme* (except software *program*). Exceptions are proper names and quoted titles, which stay as published.
- Dates in British academic style without ordinal suffix: *4 November 2026*. `\today` is configured for this in `thesis/config/packages.tex`.
- babel main language is `british`; LTeX+ checks with `en-GB` (`.vscode/settings.json`). Add project words to the `en-GB` dictionary there instead of ignoring warnings.
- Do not "correct" LaTeX keywords (`\color`, `center`, `gray`, …), which are US spelling by definition.
- Voice, tone and section patterns follow the author's Bachelor's thesis, as summarised in [writing-style.md](writing-style.md), including its list of BA habits not to copy (unsupported claims, metrics without runs).
- The declaration of independent work (`frontmatter/declaration.tex`) stays **German** (verbatim HHU wording inside `otherlanguage{ngerman}`) until the examination office says otherwise.

## 2. Content & honesty

- Never invent facts, citations, numbers or results. Bibliographic data comes from Zotero (Better BibTeX keys), never typed from memory. Until Zotero is set up, `thesis/bibliography/manual.bib` holds interim entries whose metadata was checked against the PDF or the publisher/arXiv page (provenance recorded per entry); import them into Zotero with the same keys later.
- Literature claims: distinguish *demonstrated*, *described*, *not reported* and *explicitly absent*; "not reported" never means "not implemented". Sources checked only at abstract level are marked as such in the text.
- Literature matrix (`lit/literature-matrix.md`): fill a cell only with what the paper itself says; open cells stay `TODO`.
- Not-yet-written text is marked with `\placeholder{...}` or `\todo{...}`, never with plausible-sounding filler.
- Results in chapter 6 come only from scripts in `analysis/scripts/` run on real data; figures are generated into `thesis/figures/`, not drawn by hand.
- Statements about Ogun must match the actual code/specs in the Ogun repos (see §4), not plans or memory. The evidence base is [ogun-audit.md](ogun-audit.md); distinguish implemented / partially implemented / designed / planned, and name the branch when a feature is not on `main`.
- Ogun repositories are read-only from the thesis side: never modify, commit or push there.

## 3. LaTeX conventions

- Root: `thesis/main.tex` (KOMA `scrreprt`). Configuration only in `config/`, content in `frontmatter/`, `chapters/`, `appendix/`. Every sub-file starts with `% !TEX root = ../main.tex`.
- All personal/formal data (title, names, institute, dates, city) lives in `thesis/config/metadata.tex` as `\thesis…` macros; other files use the macros, never hard-coded values.
- Chapters: `chapters/NN-name.tex`, `\chapter{…}\label{ch:…}`; labels use prefixes `ch:`, `sec:`, `fig:`, `tab:`, `lst:`; reference with `\cref`.
- Figures: vector PDF preferred, PNG only when no vector source exists; logos under `figures/logos/`.
- Abbreviations via `acro` (`\ac{…}`), definitions via `glossaries` (`\gls{…}`), both in `thesis/glossary.tex`.
- Build: `latexmk -pdf main.tex` in `thesis/`, settings only in `thesis/.latexmkrc`. The build must finish **without errors**: CI runs with `-halt-on-error`, so any LaTeX error fails the GitHub build.
- Citations with biblatex/Biber (`\autocite`, `\textcite`, `\parencite`); `references.bib` is Zotero-managed, do not edit by hand.

## 4. Research approach

- Topic: teacher-centred, source-grounded generative AI for educational content authoring. **Ogun** (AI course-generation engine, Medivio Academy is one consumer) is the research apparatus.
- Ogun code: `C:\Users\Studium\Documents\webfreyServices\ogun\` (moved from `Documents\medivio\` before 17 November 2026) worktrees `medivio-ogun` (main), `ogun-courses` (course generation), `ogun-ai` (observability/evaluation; specs `013` research design, `014` LLM-judge evaluation). Read those specs and `backend/ai/current-state.md` before advising on methodology.
- Compared generation strategies: V1 BASIC, V2 STRUCTURED, V3 MULTI_STAGE (now human-in-the-loop refinement).
- Outcomes: **system** (faithfulness, coverage, LLM-judge agreement, cost) and **teacher** (acceptance/edit rate, interventions, trust, perceived control, time saved).
- Five literature streams: (1) teacher-centred GenAI / human–AI collaboration, (2) AI-supported instructional design, (3) teacher agency & human-in-the-loop, (4) content quality, LLM-as-judge, human evaluation, (5) teacher–AI interaction.
- The MSc thesis is a separate study from the earlier MBA work on Ogun; do not reuse MBA framing.
- No data from real users before the ethics/consent/GDPR questions in `planning/ethics-and-data-plan.md` are resolved.

## 5. Repository & git

- Commit sources only (`.tex`, `.bib`, figures, scripts, notes); `thesis/build/` and downloaded CI artifacts are not committed.
- Small, descriptive commits with a scope prefix, e.g. `ch02: draft LLM background section`, `lit: add FACET notes`.
- Never commit `.env`, API keys or participant data; personal data goes to `analysis/data/private/` (git-ignored).
- Planning notes go to `planning/`, assistant notes to `ai/`. Update [current-state.md](current-state.md) after meaningful progress (a finished section, a milestone, a supervisor decision), not after every small edit.
