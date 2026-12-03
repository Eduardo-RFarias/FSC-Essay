#!/bin/sh
set -eu

latexindent -w -c=/tmp main.tex
bibtex-tidy referencias.bib -m --sort-fields --trailing-commas
