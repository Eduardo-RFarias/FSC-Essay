# Ensaio de FSC

Ensaio sobre **pipeline de execução, unidade de ponto flutuante e execução superescalar em processadores modernos**, escrito em LaTeX no formato IEEEtran.

**Autores:** Arthur Leite, Eduardo Farias, Leonardo Machado e Renato de Paiva — Universidade de Brasília.

## Compilar o PDF

É necessário ter Docker com Docker Compose v2. Não é preciso instalar LaTeX na máquina.

Na raiz do repositório, execute:

```sh
docker compose run --build --rm build
```

O PDF será gerado em `build/main.pdf`. A primeira execução pode demorar devido ao download e à instalação dos pacotes LaTeX.

## Editar e formatar

- Edite o texto em [`latex/main.tex`](latex/main.tex).
- Adicione referências em [`latex/references.bib`](latex/references.bib) e cite-as no texto com `\cite{chave}`.
- Não edite os arquivos de `build/`: eles são gerados pela compilação.

Para formatar os arquivos LaTeX e BibTeX:

```sh
docker compose run --build --rm format
```

Esse comando altera os arquivos-fonte diretamente. Confira as alterações antes de fazer commit. Depois de editar ou formatar, execute novamente o comando de compilação para atualizar o PDF.

## Organização

| Caminho                              | Conteúdo                                                                 |
| ------------------------------------ | ------------------------------------------------------------------------ |
| `latex/`                             | Texto do ensaio e referências bibliográficas                             |
| `scripts/`                           | Scripts de compilação e formatação                                       |
| `Dockerfile` e `docker-compose.yaml` | Ambiente de desenvolvimento                                              |
| `.github/workflows/pages.yml`        | Compilação e publicação automática no GitHub Pages a cada push em `main` |
| `build/`                             | PDF e arquivos auxiliares gerados localmente                             |

## Solução de problemas

Se o PDF não puder ser substituído no Windows, feche o visualizador ou a aba de pré-visualização e compile novamente.

## Licenças

- **Ensaio, fontes em `latex/` e PDF:** [CC BY 4.0](latex/LICENSE). Ao reutilizar, dê crédito aos autores, indique alterações e inclua a licença.
- **Scripts, configurações e automações:** [MIT](LICENSE).

Materiais de terceiros permanecem sujeitos às respectivas licenças e direitos.
