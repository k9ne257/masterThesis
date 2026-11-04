# latexmk configuration for the thesis. Run from thesis/:  latexmk -pdf main.tex
# VS Code (LaTeX Workshop) calls latexmk from this directory, so this file applies there too.

@default_files = ('main.tex');

$pdf_mode = 1;                      # pdfLaTeX -> PDF
$pdflatex = 'pdflatex -synctex=1 -interaction=nonstopmode -file-line-error %O %S';

# All generated files (aux, log, bbl, synctex, pdf) go to build/.
# latexmk passes this to pdflatex and biber, and creates build/chapters/ etc. for \include.
$out_dir = 'build';
$aux_dir = 'build';

# biblatex/biber is detected automatically from the .bcf file.
# 2 = run biber when needed, and delete .bbl on `latexmk -c`.
$bibtex_use = 2;

# Extra generated files removed by `latexmk -c`
$clean_ext = 'run.xml synctex.gz synctex(busy) lol loa';
