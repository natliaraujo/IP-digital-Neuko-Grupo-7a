# Como contribuir

## Da issue ao PR

1. No [Kanban](https://github.com/users/natliaraujo/projects/1), encontre uma issue Ready do incremento atual. Confira dependências e critérios. Use a issue para alinhar o recorte com a trilha.
2. Faça um fork e abra uma branch pequena baseada em `upstream/main`. Nomeie `feat/<issue>-<slug>`, `fix/<issue>-<slug>`, `test/<issue>-<slug>` ou `docs/<issue>-<slug>`.
3. Use Conventional Commits, por exemplo `feat(endpoint): capturar auxiliares` ou `test(protocol): validar truncamento`.
4. Abra uma PR para `natliaraujo/Neuko:main`, referencie a issue e inclua como reproduzir. Use `Closes #N` quando todos os critérios da issue estiverem cumpridos.
5. Peça revisão à trilha. Mudança no pacote compartilhado ou no formato exige revisão cruzada de Natália e Noboru e deve incluir o impacto no modelo de Matheus.

## Padrões de código e documentação

Mantenha interfaces síncronas, nomes coerentes com a especificação e parâmetros verificáveis em ambos os perfis. Para alterações de protocolo, descreva regra de relógio, ordenação de campos, estados a que se aplica e cenário de erro. Para RTL, preserve reset, observabilidade e estabilidade do snapshot, com evidência no testbench. Para documentação, mantenha o contrato versionado e atualize o guia correspondente na mesma PR.

Consulte o [guia completo](https://github.com/natliaraujo/Neuko/blob/main/CONTRIBUTING.md), o [contrato de trabalho](https://github.com/natliaraujo/Neuko/blob/main/docs/spec/PROTOCOL-DRAFT.md) e o [fluxo de publicação da Wiki](https://github.com/natliaraujo/Neuko/blob/main/docs/WIKI_INDEX.md).
