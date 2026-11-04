# latexmk configuration for the research roadmap. Run from planning/roadmap/:
#   latexmk -pdf roadmap.tex
# Intermediate files go to build/; after a successful run the PDF is copied
# to planning/roadmap.pdf (the file sent to the supervisor).

@default_files = ('roadmap.tex');

$pdf_mode = 1;
$pdflatex = 'pdflatex -interaction=nonstopmode -file-line-error %O %S';
$out_dir = 'build';
$aux_dir = 'build';
$bibtex_use = 2;

END {
  if ($? == 0 && -e 'build/roadmap.pdf') {
    use File::Copy;
    copy('build/roadmap.pdf', '../roadmap.pdf')
      or warn "Could not copy build/roadmap.pdf to ../roadmap.pdf: $!\n";
  }
}
