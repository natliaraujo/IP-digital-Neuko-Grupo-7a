# Roadmap — entrega em 28/02/2027

**Data de referência do bootstrap: 21/12/2026.** O cronograma base do documento começa em 07/12 e o GitHub estava previsto para 06/12; esses marcos são históricos, não devem ser apresentados como tarefas futuras.

| Período | Frente integrada | Critério de saída |
|---|---|---|
| 07–13/12/2026 (passado) | Fechar decisões e contratos v1; iniciar modelo e RTL em paralelo. | Especificação v1 congelada e tarefas distribuídas. Confirmar se ocorreu; registrar gaps. |
| 14–20/12/2026 (passado) | Encoder/decoder, pacote comum, esqueletos endpoint/concentrador e smoke tests. | Modelo básico e RTL compilam; síntese inicial. Confirmar estado real. |
| **21/12/2026–03/01/2027 (agora)** | Trabalho modular durante festas; recuperar decisões/contratos pendentes, testes unitários/assertions iniciais e documentação. | Módulos com testes básicos; integração preparada para 04/01. |
| 04–17/01/2027 | Integração nominal: snapshot, canais/auxiliares, endereços, CRC, contador e agregação multi-nó. | Fluxo nominal multi-nó simulado; primeiro budget temporal medido. |
| 18–31/01/2027 | Robustez: retry, timeout, lacunas, duplicidades, overrun, versão, metadados mínimos e dois perfis. | Cenários nominais/erro cobertos; até 64 canais e retry avaliados. |
| 01–14/02/2027 | Congelar MVP; regressão/assertions; scan/ATPG e implementação física inicial. | Baseline estável; relatórios iniciais DFT/PHY. |
| 15–28/02/2027 | Correções finais, regressão reproduzível, STA, demonstração, documentação e contingência. | Pacote final entregue até 28/02/2027. |

## Plano de recuperação a partir de 21/12

1. **21–23/12:** confirmar o que foi realmente concluído em 07–20/12; abrir issues faltantes; encerrar D01–D11 ou explicitar bloqueios; congelar interface/pacote comum em nível mínimo.
2. **24/12–03/01:** cada trilha avança em módulos desacoplados; endpoint, concentrador e modelo têm testes isolados; documentar hipóteses e preparar ambiente de integração.
3. **04–17/01:** integração ponta a ponta nominal com Perfil A primeiro; Perfil B por parametrização/teste; medir ciclos reais por nó e janela.
4. **18–31/01:** fechar erros/robustez e cobertura dos dois perfis; não expandir metadados além do mínimo.
5. **01–14/02:** congelamento funcional. Só correções de defeitos críticos depois deste marco.
6. **15–28/02:** estabilização, relatórios, demonstração e pacote final.

## Prioridade em caso de atraso

Cortar nesta ordem: (1) periodicidade/variedade de metadados; (2) diagnósticos não essenciais; (3) perfis/topologias extras. **Não cortar** multi-nó, até 64 canais, CRC, contador, sinalização explícita de descontinuidade ou validação temporal.

## Marcos de proteção

- 13/12/2026: marco original para congelar decisões v1 — validar o estado, não assumir que ocorreu.
- 17/01/2027: coleta nominal e budget medidos.
- 31/01/2027: robustez nos dois perfis coberta.
- 14/02/2027: MVP congelado.
- 28/02/2027: entrega final.
