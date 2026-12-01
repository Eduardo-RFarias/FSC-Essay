FROM texlive/texlive:latest AS base

WORKDIR /work/latex
COPY scripts/ /usr/local/bin/

RUN sed -i 's/\r$//' /usr/local/bin/build.sh /usr/local/bin/format.sh \
    && chmod +x /usr/local/bin/build.sh /usr/local/bin/format.sh

FROM base AS build

COPY latex/ ./

FROM base AS format

RUN apt-get update \
    && apt-get install --no-install-recommends --yes nodejs npm \
    && npm install --global bibtex-tidy@1.15.1 \
    && rm -rf /var/lib/apt/lists/*

COPY latex/ ./
