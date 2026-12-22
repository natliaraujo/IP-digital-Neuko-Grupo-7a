# Issues, subissues e dependências

## Escolher o tipo de cartão

| Papel | Conteúdo do cartão | Exemplo |
|---|---|---|
| Execução | Um resultado verificável com escopo, entradas, critérios e um responsável de trilha. | [Capturar um snapshot coerente](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/issues/6) |
| Aceite | Um percurso funcional ou um pacote que demonstra o resultado das tarefas integrantes. | [Demonstrar o endpoint em A e B](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/issues/29) |
| Acompanhamento | Um grupo de decisões ou recortes que precisam convergir no mesmo marco. | [Consolidar o contrato](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/issues/1) |

Use **Blocked by** quando o recorte precisa do artefato para concluir. Use **subissue** quando a tarefa compõe um aceite maior. Use **Coordenação em paralelo** para resultados que serão integrados depois. Um mesmo cartão pode ter pai e dependência de outro recorte quando essas relações representam coisas distintas.

## Exemplo de fluxo no IP digital - Neuko Grupo - 7a

- O [contrato de captura](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/issues/22) permite fazer o [snapshot](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/issues/6). A [bancada](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/issues/25) pode ser desenvolvida com fontes e retornos simulados.
- O [agregador](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/issues/31) pode validar mapeamento e completude com respostas injetadas. A [coleta nominal](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/issues/10) é o ponto em que ele precisa do scheduler e da recepção integrados.
- O [retry](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/issues/11) usa a sinalização de tentativa encerrada do [timeout](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/issues/33). [Sequência](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/issues/34) e [overrun](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/issues/35) podem ser testados com estímulo local e se encontram no [aceite de falhas](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/issues/37).

## Fechar com uma demonstração reproduzível

Na issue, descreva o evento ou estímulo e o que deve aparecer na interface. Indique a evidência que ficará disponível, como vetor versionado, teste de módulo, log de integração ou relatório. Um bloco pode ser fechado com entradas sintéticas desde que as fronteiras simuladas estejam claras. O cartão de aceite precisa exercitar a integração que ele anuncia.

Por exemplo, o snapshot tem seu teste com conclusão de TX simulada. No [aceite do endpoint](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/issues/29), a consulta, o snapshot e o TX funcionam juntos e a evidência é o quadro serial produzido em cada perfil.

## Escolher rótulos e atualizar o quadro

Combine uma categoria como `feature`, `architecture`, `documentation`, `automation` ou `quality` com a área afetada, por exemplo `endpoint`, `concentrador`, `protocol` ou `verification`. Use `mvp` para o escopo obrigatório. Prioridade, status, papel e datas são campos do Project.

Depois de fechar uma issue, confira quais entradas ela liberou. Mova um cartão para Ready quando seus bloqueios se resolverem. Use o [backlog versionado](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/blob/main/docs/ISSUES_BACKLOG.md) para localizar as filas e o [roadmap](Roadmap.md) para identificar o próximo aceite.
