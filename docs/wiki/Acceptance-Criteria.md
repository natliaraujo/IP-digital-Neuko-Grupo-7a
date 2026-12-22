# Critérios de aceite do MVP

1. Especificação v1 e modelo de referência descrevem o mesmo protocolo e permitem validar quadros independentemente do RTL.
2. Concentrador consulta nós endereçados e reúne até 64 canais e auxiliares nos perfis aprovados.
3. CRC, contador, versão, retry e erros funcionam nos cenários especificados.
4. Perda, lacuna, duplicidade, nó ausente, timeout ou conjunto incompleto nunca ficam silenciosos.
5. Pior caso cabe na janela temporal definida, incluindo a margem de retry acordada; metadados usam apenas saldo comprovado.
6. Regressão funcional reproduzível e relatório de assertions/cobertura conforme ferramentas disponíveis.
7. DFT/PHY apresentam relatórios dos estágios efetivamente executados; sem alegar signoff/GDS fabricável sem condições técnicas.

Revise o [mapa B01–B09](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/blob/main/docs/spec/BEHAVIOR.md) para identificar estímulos e resultados observáveis. A [estratégia de verificação](Verification.md) orienta quais casos entram em vetor, teste isolado ou regressão integrada.
