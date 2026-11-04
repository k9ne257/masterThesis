# MSc Thesis: Ogun

Master's thesis (MSc Computer Science, Heinrich Heine University Düsseldorf) on **Ogun**, an AI-assisted educational content generation system: teacher-oriented generative AI, system design, generation strategies, evaluation methodology and quantitative analysis.

Supervisor: Prof. Dr. Markus Kollmann · Second examiner: Tim Kaiser, M.Sc. (to be confirmed)

## Repository layout

```text
thesis/                 LaTeX source (root: thesis/main.tex)
  config/               packages, layout, metadata, custom commands
  frontmatter/          title page, abstract, acknowledgements, declaration
  chapters/             one file per chapter (01-introduction.tex ...)
  appendix/             prompts, rubrics, supplementary results
  bibliography/         references.bib (Zotero auto-export)
  figures/, tables/     figures (PDF) and table sources
  glossary.tex          abbreviations (acro)
  .latexmkrc            build configuration
  build/                generated output incl. main.pdf (git-ignored)
lit/                    literature: papers/ (PDFs), notes/, literature-matrix.md
analysis/               experiment data, scripts, notebooks, results (see analysis/README.md)
planning/               planning notes (e.g. ethics-and-data-plan.md)
ai/                     AI-assistant notes for this project
misc/                   example theses and background material
templates/              original HHU LaTeX template (reference only, not built)
MA_notes.pdf            early research notes
MA_notes.gdoc, MA_glossary.gdoc   Google Drive links to the online notes/glossary
.vscode/                shared VS Code settings and recommended extensions
```

## Required tooling

| Tool | Notes |
|---|---|
| [MiKTeX](https://miktex.org/) (Windows) | Provides `pdflatex`, `biber`, `latexmk`. Tested with MiKTeX 26.5. |
| Perl | Needed by `latexmk`. Install [Strawberry Perl](https://strawberryperl.com/) (`winget install StrawberryPerl.StrawberryPerl`), then restart VS Code. The Perl bundled with Git only works inside Git Bash, not in VS Code or PowerShell. |
| VS Code + extensions | **LaTeX Workshop** (`James-Yu.latex-workshop`) and **LTeX+** (`ltex-plus.vscode-ltex-plus`). VS Code suggests them when the folder is opened (`.vscode/extensions.json`). |
| Zotero + Better BibTeX | Reference management, see below. |

### MiKTeX setup on Windows

1. Keep MiKTeX up to date: **MiKTeX Console → Updates → Check for updates → Update now** (or `miktex packages update` in a terminal). Very old versions (e.g. 24.1) print *"You are running MiKTeX on an unsupported version of Windows"*.
2. Allow on-the-fly package installation: **MiKTeX Console → Settings → "Always install missing packages on-the-fly"**. The first build then downloads missing packages automatically and may take a few minutes.
3. Check the installation: `pdflatex --version`, `biber --version`, `latexmk --version`.

## Building the thesis

```powershell
cd thesis
latexmk -pdf main.tex      # builds build/main.pdf (pdfLaTeX + Biber, reruns as needed)
latexmk -pvc -pdf main.tex # continuous mode: rebuilds on every change (Ctrl+C to stop)
latexmk -c                 # remove intermediate files, keep the PDF
latexmk -C                 # remove everything in build/, including the PDF
```

All settings (pdfLaTeX, Biber, SyncTeX, output to `build/`) live in `thesis/.latexmkrc`, so the command line and VS Code build the same way.

To compile only the chapter you're working on, uncomment `\includeonly{...}` in `thesis/main.tex`.

## Writing in VS Code with browser preview

1. Open the repository folder (`masterarbeit/`) in VS Code and install the recommended extensions.
2. Open any `.tex` file in `thesis/`. Each sub-file starts with `% !TEX root = ../main.tex`, so LaTeX Workshop always builds `main.tex`.
3. **Save** → LaTeX Workshop runs `latexmk` automatically.
4. Open the preview: **Ctrl+Alt+V**, or the command palette → *LaTeX Workshop: View LaTeX PDF file*, or the "View LaTeX PDF" icon at the top right of the editor. Because the viewer is set to `browser`, the PDF opens in your web browser (served locally by LaTeX Workshop) and refreshes after every build.
5. SyncTeX: **Ctrl+Alt+J** jumps from the source to the PDF position; **Ctrl+click** in the PDF jumps back to the source.
6. Errors and warnings appear in the **Problems** panel; the full log is in the LaTeX Workshop output (*View → Output → LaTeX Compiler*).

## Automatic PDF build (GitHub Actions)

`.github/workflows/build-thesis.yml` builds the thesis on GitHub on every push to `main` that changes `thesis/**` (or the workflow itself), and can also be started by hand (**Actions → Build Master's Thesis → Run workflow**). It uses [`xu-cheng/latex-action`](https://github.com/xu-cheng/latex-action) (TeX Live 2026) and runs the same `latexmk` + `thesis/.latexmkrc` as the local build. The job fails if compilation fails or `thesis/build/main.pdf` is missing.

Getting the PDF (you or the supervisor):

1. Repository → **Actions** → **Build Master's Thesis**
2. Open the latest run with a green check
3. Under **Artifacts**, download **masterthesis-pdf** (a zip containing `main.pdf`)

Notes:

- The repository is private: the supervisor needs a GitHub account with read access (Settings → Collaborators → add with *Read* role).
- Artifacts are deleted after 30 days. For a version the supervisor should keep (e.g. a review draft), send the PDF directly or create a GitHub release with it.
- Changes outside `thesis/` (README, `lit/`, `analysis/`) don't trigger a build.

## Bibliography management (Zotero + Better BibTeX)

The thesis uses `biblatex` with Biber (style `numeric-comp`; change `style=` in `thesis/config/packages.tex`, e.g. to `authoryear`).

Setup (once):

1. Install [Zotero](https://www.zotero.org/) and the [Better BibTeX](https://retorque.re/zotero-better-bibtex/) plugin.
2. Create a Zotero collection for the thesis.
3. Right-click the collection → **Export Collection…** → format **Better BibLaTeX**, tick **Keep updated** → save as `thesis/bibliography/references.bib` (overwrite the placeholder).
4. Zotero now rewrites the file whenever the collection changes. Don't edit `references.bib` by hand after that.

Citing:

```latex
\autocite{key}     % default citation, follows the style
\textcite{key}     % "Author [1] shows ..." (in running text)
\parencite{key}    % citation in parentheses / brackets
```

Use the Better BibTeX citation keys in `lit/literature-matrix.md` too, so matrix rows and citations match.

## Adding content

- **Chapter**: create `thesis/chapters/NN-name.tex` starting with `% !TEX root = ../main.tex` and `\chapter{...}\label{ch:...}`, then add `\include{chapters/NN-name}` to `main.tex`.
- **Figure**: put a PDF (preferred) or PNG in `thesis/figures/`, then
  ```latex
  \begin{figure}[htbp]
    \centering
    \includegraphics[width=\linewidth]{my-figure}
    \caption{...}\label{fig:my-figure}
  \end{figure}
  ```
  Reference with `\cref{fig:my-figure}`.
- **Table**: use `booktabs` (`\toprule`, `\midrule`, `\bottomrule`) and `siunitx` (`S` columns) for numbers; larger tables can live in `thesis/tables/` and be included with `\input{tables/...}`.
- **Abbreviation**: add `\DeclareAcronym{...}` to `thesis/glossary.tex`, use `\ac{...}` in the text.
- **Glossary term (definition)**: add `\newglossaryentry{key}{name={...}, description={...}}` to `thesis/glossary.tex` (alphabetical; cite the source if the definition comes from the literature), use `\gls{key}` / `\Gls{key}` in the text. All defined entries are printed in the "Glossary" chapter; no extra build step is needed.
- **Placeholder/TODO**: `\placeholder{...}` or `\todo{...}`. To hide them all in the final version, add `disable` to the `todonotes` options in `config/packages.tex`.
- **Code/prompt listing**: `\begin{lstlisting}[style=prompt] ... \end{lstlisting}` or `\lstinputlisting[language=json]{file}`.

## Running analyses (later)

See `analysis/README.md`. In short: real Ogun exports go to `analysis/data/`, scripts in `analysis/scripts/` produce results and save vector PDF figures directly to `thesis/figures/`. No Python environment is set up yet. Personal or sensitive data goes to `analysis/data/private/` (git-ignored), see `analysis/data/README.md`.

## Git conventions

- Commit source files only: `.tex`, `.bib`, figures, scripts, notes. The PDF and intermediate files in `thesis/build/` are ignored.
- Small, descriptive commits, e.g. `ch02: draft LLM background section`, `lit: add FACET notes`.
- `.vscode/settings.json` and `.vscode/extensions.json` are shared; other `.vscode` files are ignored.
- Never commit `.env` files, API keys, or participant data.

## Troubleshooting

| Symptom | Cause / fix |
|---|---|
| `MiKTeX could not find the script engine 'perl'` | Perl isn't on the Windows PATH. Install Strawberry Perl (see *Required tooling*), then restart VS Code completely so it picks up the new PATH. Check with `perl --version` in PowerShell. |
| `! LaTeX Error: File 'xyz.sty' not found.` | Missing package. Enable on-the-fly installation in MiKTeX Console, or install it there (Packages tab). If it says the *package database is locked*, another MiKTeX process (Console, update) is running; wait for it to finish. |
| `error while loading shared libraries: MiKTeX...dll` | A MiKTeX update is in progress and is replacing binaries. Wait until it finishes, then rebuild. |
| Citations show as **bold keys** or `[?]` | Biber hasn't run or failed. Run `latexmk -pdf main.tex` again and check `build/main.blg`. |
| `Biber: data source not found` / `.bcf` errors | Delete the build state with `latexmk -C` and rebuild. Make sure `references.bib` exists. |
| Biber version mismatch (*"Found biblatex control file version X, expected version Y"*) | biblatex and biber are out of sync; update MiKTeX completely (`miktex packages update`). |
| `Empty bibliography` warning | Normal until the first `\autocite` and a filled `references.bib`. |
| References show `??` | Cross-references need another run; latexmk does this automatically. If it persists, check the `\label` name. |
| VS Code builds the wrong file / asks for the root file | Sub-files need `% !TEX root = ../main.tex` as the first line. |
| PDF preview doesn't update | The build failed: check the Problems panel. Also make sure only one build runs (not `latexmk -pvc` in a terminal at the same time). |
| Corrupted build after an aborted compile | `latexmk -C` in `thesis/`, then build again. |
