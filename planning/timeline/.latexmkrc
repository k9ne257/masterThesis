# latexmk configuration for the timeline. Run from planning/timeline/:
#   latexmk -pdf timeline.tex
# Intermediate files go to build/; after a successful run the PDF is copied
# to planning/timeline.pdf (month-by-month forecast).

@default_files = ('timeline.tex');

$pdf_mode = 1;
$pdflatex = 'pdflatex -interaction=nonstopmode -file-line-error %O %S';
$out_dir = 'build';
$aux_dir = 'build';
$bibtex_use = 2;

END {
  if ($? == 0 && -e 'build/timeline.pdf') {
    use File::Copy;
    copy('build/timeline.pdf', '../timeline.pdf')
      or warn "Could not copy build/timeline.pdf to ../timeline.pdf: $!\n";
  }
}
