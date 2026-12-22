# Contribuindo com o IP digital - Neuko Grupo - 7a

Comece pelo [ambiente de desenvolvimento](docs/SETUP.md), [contrato em revisão](docs/spec/PROTOCOL-DRAFT.md) e [Kanban](docs/KANBAN.md). Use as [issues](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/issues) para escolher trabalho com critério de conclusão explícito. Registre na issue a intenção de contribuir e a trilha com quem precisa alinhar a mudança.

## Fork, branch e commits

1. Quem tem acesso de escrita pode criar a branch no repositório. Para contribuir pelo fluxo público, faça um fork e clone o seu fork.
2. Adicione o repositório original como `upstream` e traga `upstream/main` antes de abrir a branch.
3. Use `feat/<issue>-<slug>`, `fix/<issue>-<slug>`, `test/<issue>-<slug>` ou `docs/<issue>-<slug>`.
4. Faça commits pequenos. Use Conventional Commits, por exemplo `feat(endpoint): registrar snapshot`, `test(protocol): cobrir CRC inválido` ou `docs(spec): registrar política de captura`.

```bash
git remote add upstream https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a.git
git fetch upstream
git switch -c docs/1-contrato upstream/main
```

## Recortes, dependências e rótulos

Uma issue de execução entrega um resultado verificável em uma fronteira ou comportamento. Dê a ela objetivo, escopo, critérios testáveis, cenário ou requisito, responsável de trilha e incremento. Use uma subissue quando o recorte contribuir para a conclusão de uma entrega maior.

Em **Demonstração de fechamento**, indique o estímulo, o resultado observável e o artefato que a próxima tarefa conseguirá usar. Para um bloco isolado, informe quais vizinhos são simulados. Para um aceite, execute de ponta a ponta a parte descrita no cartão. Na PR, inclua o comando que realmente foi executado e a evidência do resultado. Para contratos e relatórios, indique o exemplo, a tabela ou o cálculo que outra pessoa consegue conferir.

Registre um bloqueio nativo no GitHub quando a issue consumidora precisar de uma interface, artefato ou evidência da outra para cumprir seu critério de conclusão. Se um stub, vetor ou contrato provisório permitir atingir o recorte isolado, registre a relação em **Coordenação em paralelo** e reserve a dependência para o cartão que de fato integra as duas partes. Consulte os [rótulos do backlog](docs/ISSUES_BACKLOG.md).

## Pull requests

Abra a PR para `natliaraujo/IP-digital-Neuko-Grupo-7a:main` a partir da sua branch. Relacione a issue com `Closes #N` quando a PR cumprir todos os critérios. Inclua objetivo, escopo, decisões usadas, comandos e evidências. Qualquer colaborador com acesso de escrita pode fazer o merge após o CI passar. A revisão humana é opcional. Para mudanças em `rtl/common`, no formato serial ou nas interfaces de topo, consulte Natália e Noboru no alinhamento técnico e Matheus sobre impactos na verificação.

Leia o [registro D01–D11](docs/spec/DECISIONS.md) para distinguir parâmetros de trabalho de decisões aprovadas. Mantenha hipóteses de protótipo identificadas e parametrizadas. Documente como reproduzir os testes disponíveis. Use o [mapa de comportamento](docs/spec/BEHAVIOR.md) para citar o cenário validado. Deixe a automação funcional junto da entrega que ela verifica.

## Regras de arquitetura

- Preserve A e B, associação canal/status e indicação de validade por janela.
- Mantenha o modelo independente do RTL e CRC/timeout/continuidade observáveis.
- Use um domínio síncrono e enable lógico. Mantenha um snapshot corrente por nó.
- Consulte metadados após a coleta e somente com saldo comprovado.
- Mantenha os guias da Wiki em `docs/wiki/` via PR. Veja a [publicação](docs/WIKI_INDEX.md).
