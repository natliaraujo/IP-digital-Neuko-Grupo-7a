# Roadmap até 28/02/2027

O GitHub Project reúne as mesmas issues nas visões de [Kanban](https://github.com/users/natliaraujo/projects/1/views/1), [linha do tempo](https://github.com/users/natliaraujo/projects/1/views/2) e [entregas](https://github.com/users/natliaraujo/projects/1/views/3). Os [milestones](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/milestones) organizam os cinco incrementos. Cada incremento precisa produzir um resultado observável e exercitar os testes do próprio recorte.

| Incremento e período | Resultado observável | Critério de saída |
|---|---|---|
| I00 · 21/12–03/01 · Base e contrato | Equipe usa as mesmas interfaces, formatos e cenários. | Contrato, plano de reset/DFT, orçamento inicial e caminho de validação documentados. Hipóteses e aprovações rastreáveis. |
| I01 · 04–17/01 · Coleta nominal | Um endpoint responde na bancada. O parser do concentrador recebe a resposta de um nó real. O coletor reúne até 64 canais em A e B. | Os três percursos geram evidência reproduzível. A rodada em capacidade máxima preserva status e tem medição nominal por perfil. |
| I02 · 18–31/01 · Robustez do enlace | Coleta preserva prazo e integridade com falhas e releitura. | Cobertura de CRC, timeout, sequência, overrun, metadados e duas taxas; pior caso medido nos dois perfis. |
| I03 · 01–14/02 · Congelamento e fluxo acadêmico | Baseline funcional revisada com resultados de DFT e síntese do fluxo disponível. | Critérios MVP rastreados para evidências e limitações de ferramentas registradas. |
| I04 · 15–28/02 · Entrega | Uma clonagem limpa reproduz a demonstração e a regressão. | Pacote final com especificação, RTL, modelo, integração, scripts e relatórios. |

Datas de dezembro se referem a 2026. Os períodos de janeiro e fevereiro se referem a 2027. Os marcos originais de 07–13/12 e 14–20/12 precederam o bootstrap local. O plano de recuperação parte do estado efetivamente publicado.

## Entregas verificáveis

1. **Contratos e bancada.** Revisar captura/seq, bytes e bordas do enlace e janela em recortes distintos. Enquanto isso, verificação prepara vetores e uma bancada capaz de injetar silêncio, truncamento e erro de bit, e DFT revisa reset e observabilidade. O [cartão de contratos](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/issues/1) consolida as decisões.
2. **[Endpoint na bancada](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/issues/29).** Ligar RX, snapshot e TX. Uma consulta endereçada válida produz bytes esperados em A e B, duas leituras na mesma janela têm o mesmo conteúdo e uma consulta a outro nó não habilita TX.
3. **[Um nó ao concentrador](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/issues/30).** Provar da saída serial do nó até o parser de resposta real, com consulta dirigida pelo testbench. Registrar o quadro aceito e o descarte de um quadro inválido em ambos os perfis. Em paralelo, testar o scheduler com emissor e retornos sintéticos, a emissão de consultas com pedidos lógicos simulados e o agregador com quadros já validados.
4. **Até 64 canais.** Integrar scheduler, nós, parser, agregador e modelo independente. A [coleta nominal](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/issues/10) comprova 64 canais e oito status em cada perfil, com dados distintos por endereço, conversor e canal e a duração da janela nominal.
5. **Recuperação e prioridade do EEG.** Exercitar timeout, sequência, overrun e releitura, com eventos injetados nos componentes. A [regressão integrada](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/issues/13) prova erros explícitos e metadados no saldo. A [medição de pior caso](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/issues/14) mostra o prazo em duas taxas.
6. **Baseline e pacote.** Preparar constraints e testabilidade paralelamente à fase funcional. A [baseline](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/issues/17) reúne evidência do MVP, e a [entrega final](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/issues/18) inclui os relatórios acadêmicos disponíveis.

Se o prazo apertar, limite metadados ao comando mínimo sob demanda e reduza diagnósticos opcionais, mantendo os dois perfis, 64 canais, auxiliares, CRC, versionamento, sequência, timeout, retry, erros explícitos e medição temporal. O [contrato em revisão](spec/PROTOCOL-DRAFT.md) e os [cenários](spec/BEHAVIOR.md) definem o percurso técnico.
