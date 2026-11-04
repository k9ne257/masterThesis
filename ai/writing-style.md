# Writing Style (derived from the author's Bachelor's thesis)

Reference: Aaron Frey, *Density-Based Uncertainty Estimation for Calibrated Systems*, Bachelor's thesis, HHU Düsseldorf, 2024 (Heider lab). The Master's thesis keeps that author's voice and structure, with the corrections listed at the end.

## Voice and tone

- Formal, explanatory, calm. Short introductory paragraph at the start of each chapter stating what the chapter covers and why.
- Mostly passive voice and past tense for what was built or done ("The project structure was generated …", "Python 3 served as the foundation …", "was employed to evaluate …"). Present tense for how the system works ("The model is designed to predict …", "The architecture consists of …").
- "This thesis" / "this work" instead of "I". No "we".
- Signpost sentences: "This section explains …", "Below is a detailed description of …", "The following … were implemented …".
- After a code listing or figure, one paragraph that explains what it shows and why it matters ("This method provides an intuitive way to interpret …").

## Structure patterns

- **Tools section** ("Material" in the BA): one running paragraph per group of tools, each tool name in **bold** on first mention, followed by what it was used for. Version control and project structure get their own short paragraph.
- **Implementation sections**: per component, a short definition paragraph, then a bullet list of its parts ("The architecture consists of … : • … • …"), then a listing with a caption of the form "*method* method of the **Class** class", then the explanation.
- Component and class names in **bold** when introduced (`\textbf{GenerationRun}`), afterwards in typewriter (`\code{...}`). Methods and files always in typewriter.
- Key concepts introduced in ***bold italic*** once (`\textbf{\textit{...}}`), e.g. *Bayes by Backprop*, *gradient descent*.
- Sub-subsections named after the activity: "Model Architecture", "Training and Visualization", "Model Development", "Evaluation Metrics", "Visualization and Analysis".
- Bullet lists with a bold lead-in ("**Predictive Mean:** Represents …").
- Tables compare alternatives side by side (BA Table 2.1, batch vs stochastic gradient descent).

## Corrections relative to the BA (do not copy these)

- No unsupported strength claims ("significantly", "groundbreaking", "cutting-edge", "comprehensive framework") unless backed by data or a citation.
- Results and metrics only from actual runs; never describe metrics as evaluated when they were not (the BA discussion mentions ECE/PICP/KDE/GMM results that the methods/implementation chapters do not show).
- Every listing and figure referenced from the text; captions without typos; no "??" references.
- British spelling (BA used US: "modeling", "visualization").
- Keep listings short (≤ 25 lines) and ASCII; long code goes to the appendix.
- Future work stays realistic for the thesis (no PhD/quantum digressions).
