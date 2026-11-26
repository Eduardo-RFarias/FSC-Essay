#!/bin/sh
set -eu

output_dir=/work/build

mkdir -p "$output_dir"

pdflatex -interaction=nonstopmode -halt-on-error \
  -output-directory="$output_dir" main.tex

(
  cd "$output_dir"
  BIBINPUTS=/work/latex: bibtex main
)

pdflatex -interaction=nonstopmode -halt-on-error \
  -output-directory="$output_dir" main.tex
pdflatex -interaction=nonstopmode -halt-on-error \
  -output-directory="$output_dir" main.tex
