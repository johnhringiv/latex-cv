$pdf_mode = 1;             # build with pdflatex
$out_dir  = 'build';      # PDF and aux files land here
$pdflatex = 'pdflatex -interaction=nonstopmode -halt-on-error -file-line-error %O %S';

# Inject the "last updated" date (git commit date of src/main.tex), passed in
# via the CV_UPDATED env var by the Makefile / CI. main.tex falls back to
# \today if it's not provided (e.g. a bare pdflatex run).
if (defined($ENV{CV_UPDATED}) && $ENV{CV_UPDATED} ne '') {
    $pre_tex_code = '\def\cvupdated{' . $ENV{CV_UPDATED} . '}';
}
