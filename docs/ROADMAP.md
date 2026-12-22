# Roadmap até 28/02/2027

O GitHub Project reúne as mesmas issues nas visões de [Kanban](https://github.com/users/natliaraujo/projects/1/views/1), [linha do tempo](https://github.com/users/natliaraujo/projects/1/views/2) e [entregas](https://github.com/users/natliaraujo/projects/1/views/3). Os [milestones](https://github.com/natliaraujo/Neuko/milestones) organizam os cinco incrementos. Cada incremento precisa produzir um resultado observável e exercitar os testes do próprio recorte.

| Incremento e período | Resultado observável | Critério de saída |
|---|---|---|
| I00 · 21/12–03/01 · Base e contrato | Equipe usa as mesmas interfaces, formatos e cenários. | Contrato, plano de reset/DFT, orçamento inicial e caminho de validação documentados. Hipóteses e aprovações rastreáveis. |
| I01 · 04–17/01 · Coleta nominal | Modelo, endpoint e concentrador coletam em A e B com entradas sintéticas. | Um comando reproduz a integração até 64 canais com status; medição nominal por perfil. |
| I02 · 18–31/01 · Robustez do enlace | Coleta preserva prazo e integridade com falhas e releitura. | Cobertura de CRC, timeout, sequência, overrun, metadados e duas taxas; pior caso medido nos dois perfis. |
| I03 · 01–14/02 · Congelamento e fluxo acadêmico | Baseline funcional revisada com resultados de DFT e síntese do fluxo disponível. | Critérios MVP rastreados para evidências e limitações de ferramentas registradas. |
| I04 · 15–28/02 · Entrega | Uma clonagem limpa reproduz a demonstração e a regressão. | Pacote final com especificação, RTL, modelo, integração, scripts e relatórios. |

Datas de dezembro se referem a 2026. Os períodos de janeiro e fevereiro se referem a 2027. Os marcos originais de 07–13/12 e 14–20/12 precederam o bootstrap local. O plano de recuperação parte do estado efetivamente publicado.

## Paralelismo e caminho crítico

1. Natália e Noboru fecham a menor interface compartilhada, com Matheus revisando os vetores desde I00. Janara revisa reset e testabilidade. Giulio fecha o orçamento inicial.
2. O endpoint desenvolve captura e snapshot em paralelo ao modelo e à agenda do concentrador. A integração nominal começa com vetores independentes e percorre A e B com canais e status sintéticos.
3. Timeout, retry e sinais de continuidade vêm com cenários de falha no mesmo incremento. As medições temporais começam no nominal e fecham depois da integração de retry.
4. Na semana de congelamento, concentre correções em falhas que afetam critérios de aceite. Use o último incremento para reprodução, demonstração e entrega.

Se o prazo apertar, limite metadados ao comando mínimo sob demanda e reduza diagnósticos opcionais, mantendo os dois perfis, 64 canais, auxiliares, CRC, versionamento, sequência, timeout, retry, erros explícitos e medição temporal. O [contrato em revisão](spec/PROTOCOL-DRAFT.md) e os [cenários](spec/BEHAVIOR.md) definem o percurso técnico.
