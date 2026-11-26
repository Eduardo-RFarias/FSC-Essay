# Ensaio de FSC

Este projeto compila o ensaio em LaTeX usando Docker. Não é necessária uma instalação local de TeX.

## Requisitos

- [Docker Desktop](https://www.docker.com/products/docker-desktop/) com Docker Compose v2

## Comandos

Execute estes comandos dentro do diretório `essay/`.

### Compilar o PDF

```sh
docker compose run --build --rm build
```

O documento gerado é gravado em `build/main.pdf`. A opção `--build` reconstrói a imagem, incluindo quaisquer alterações em `latex/`.

### Formatar os arquivos LaTeX e BibTeX

```sh
docker compose run --build --rm format
```

Este comando atualiza diretamente os arquivos em `latex/` usando:

- [`latexindent`](https://github.com/cmhughes/latexindent.pl) para `main.tex`;
- [`bibtex-tidy`](https://github.com/FlamingTempura/bibtex-tidy) para `referencias.bib`.

## Estrutura do projeto

```text
.
├── Dockerfile                 # Imagem com TeX e ferramentas de formatação
├── docker-compose.yaml        # Serviços `build` e `format`
├── latex/
│   ├── main.tex               # Código-fonte do documento
│   └── referencias.bib        # Base de referências BibTeX
├── scripts/
│   ├── build.sh               # Pipeline LaTeX → BibTeX → LaTeX ×2
│   └── format.sh              # Pipeline de formatação dos arquivos-fonte
└── build/                     # PDF e arquivos auxiliares gerados
```

## Bibliografia

O projeto usa a estrutura padrão do BibTeX com o estilo IEEEtran:

- `latex/main.tex` cita as entradas com `\cite{chave}` e seleciona a base de dados com `\bibliography{referencias}`;
- `latex/referencias.bib` é a única fonte das entradas bibliográficas;
- durante a compilação, o BibTeX gera `build/main.bbl`. Não edite esse arquivo gerado.

## Solução de problemas

No Windows, um visualizador de PDF pode bloquear `build/main.pdf` e impedir que o Docker o substitua. Feche o visualizador ou a aba de pré-visualização e execute o comando de compilação novamente.
