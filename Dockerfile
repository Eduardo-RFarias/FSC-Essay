FROM texlive/texlive:latest

RUN apt-get update \
    && apt-get install --no-install-recommends --yes nodejs npm \
    && npm install --global bibtex-tidy@1.15.1 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /work/latex

COPY latex/ ./
COPY scripts/ /usr/local/bin/

RUN sed -i 's/\r$//' /usr/local/bin/build.sh /usr/local/bin/format.sh \
    && chmod +x /usr/local/bin/build.sh /usr/local/bin/format.sh
