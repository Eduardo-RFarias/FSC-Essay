FROM texlive/texlive:latest

WORKDIR /work/latex

COPY latex/ ./

CMD ["sh", "-lc", "\
  mkdir -p /work/build && \
  pdflatex -interaction=nonstopmode -halt-on-error \
    -output-directory=/work/build main.tex && \
  cd /work/build && \
  BIBINPUTS=/work/latex: bibtex main && \
  cd /work/latex && \
  pdflatex -interaction=nonstopmode -halt-on-error \
    -output-directory=/work/build main.tex && \
  pdflatex -interaction=nonstopmode -halt-on-error \
    -output-directory=/work/build main.tex\
"]
