FROM debian:trixie-slim AS base

RUN apt-get update \
    && DEBIAN_FRONTEND=noninteractive apt-get install --no-install-recommends --yes \
        texlive-fonts-recommended \
        texlive-lang-portuguese \
        texlive-latex-extra \
        texlive-latex-recommended \
        texlive-publishers \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /work/latex

FROM base AS build

COPY scripts/build.sh /usr/local/bin/
COPY latex/ ./

FROM base AS format

RUN apt-get update \
    && DEBIAN_FRONTEND=noninteractive apt-get install --no-install-recommends --yes \
        ca-certificates \
        liblog-log4perl-perl \
        nodejs \
        npm \
        texlive-extra-utils \
    && npm install --global bibtex-tidy@1.15.1 \
    && rm -rf /var/lib/apt/lists/* /root/.npm

COPY scripts/format.sh /usr/local/bin/
COPY latex/ ./
