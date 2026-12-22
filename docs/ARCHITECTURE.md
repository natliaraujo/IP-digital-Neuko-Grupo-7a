# Arquitetura do IP

## 1. Visão de sistema

Cada nó captura, no evento comum de amostragem, sua amostra corrente, contador e palavras auxiliares. O snapshot permanece estável enquanto o concentrador realiza consultas endereçadas e determinísticas pela interface serial. O concentrador valida endereço, versão, tipo/formato, CRC e continuidade antes de aceitar cada resposta; depois agrega os dados e sinaliza se o conjunto está completo e íntegro.

Metadados são consultados sob demanda por comando separado, depois da coleta EEG e quando houver saldo temporal comprovado. Identificação estática e diagnóstico mínimo são a proposta inicial de D07. Nunca podem atrasar a próxima amostra de EEG.

## 2. Perfis

### Perfil A — hardware atual
- Nó = placa; até 4 nós.
- Cada placa contém dois ADS1299, 8 canais por conversor.
- 16 canais + 2 palavras de status por nó; 18 palavras de 24 bits.
- 64 canais agregados no máximo.

### Perfil B — arquitetura futura
- Nó = um ADS1299; até 8 nós.
- 8 canais + 1 palavra de status por nó; 9 palavras de 24 bits.
- 64 canais agregados no máximo.

Os dois perfis devem ser suportados por parâmetros; o Perfil A é a proposta para priorização de firmware/síntese, a confirmar com a empresa parceira.

## 3. Blocos RTL

1. **Endpoint/interface do nó:** captura e snapshot, armazenamento corrente sem FIFO multi-amostra, coleta de canais/auxiliares, resposta a endereço/comando e serialização.
2. **Agendador do concentrador:** percorre endereços em ordem determinística, priorizando aquisição.
3. **RX/parser:** detecta início/fim, separa campos e valida tipo, endereço e versão.
4. **CRC e sequência:** valida quadro, acompanha contador, classifica lacuna/duplicidade/ordenação, solicita retry sob política.
5. **Agregador:** mapeia até 64 canais, mantém status auxiliares e flags de completude/integridade.
6. **Canal de metadados:** consulta de baixa prioridade após a aquisição.

## 4. Ciclo de aquisição

1. Evento de amostragem comum: cada nó captura dados, contador e auxiliares.
2. Snapshot mantém o conjunto estável.
3. Concentrador consulta cada nó dentro da janela.
4. Resposta é validada por endereço, versão/formato, CRC e sequência.
5. CRC inválido pode disparar releitura conforme orçamento e política.
6. Dados aceitos são agregados; falhas persistentes são explicitadas.
7. Metadados só são consultados após todos os nós e se houver tempo residual.

## 5. Contrato lógico provisório de quadro

Campos propostos, ainda sem larguras/codificação congeladas:

`SYNC | VERSION | TYPE/COMMAND | NODE_ID | SAMPLE_SEQ | CHANNEL_DATA | AUX_COUNT + AUX_DATA | CRC`

A ordem dos campos, endianness/bit order, framing elétrico/lógico, larguras, CRC e tipos efetivamente permitidos na v1 dependem das decisões D02–D06.

## 6. Temporização

Referências atuais: 500 SPS → 2 ms; clock comum atual 2,048 MHz → 4.096 ciclos por janela. Payload máximo bruto no pior perfil: 64 canais + 8 status = 72 × 24 = 1.728 bits; a 500 SPS, 864 kbit/s sem overhead.

O [orçamento da janela](spec/WINDOW-DRAFT.md) inclui consulta, quadro completo, turnaround, validação, timeout, reserva de retry e guarda para os dois perfis. O clock comum é a base da contagem de ciclos; `link_ce` determina a cadência das transferências na bancada. A issue #14 mede o tempo da integração.

## 7. Domínio de clock

MVP: um único domínio síncrono; clock entra no bloco e não é gerado internamente. Referência inicial de 2,048 MHz. `link_ce` deve ser enable/divisor lógico, não clock gerado. Não incluir PLL, CDC, múltiplos domínios ou tensão no MVP.

## 8. Interfaces lógicas mínimas a fechar

Clock/reset comuns; configuração e endereço; entradas de amostra e auxiliares do endpoint; `serial_rx`/`serial_tx`; indicadores de quadro emitido/recebido; contador; dados agregados; flags de CRC, timeout, lacuna, duplicidade, overrun e conjunto incompleto. Nomes, larguras e handshakes serão congelados na especificação v1.

## 9. Dependências de integração

A fonte externa apresenta uma amostra coerente no evento comum. O endpoint responde a consultas para seu endereço e informa eventos locais de snapshot e transmissão. O concentrador associa respostas à janela em curso e preserva diagnósticos em separado da validade e dos dados agregados. O modelo independente verifica o contrato pela interface serial e explica o resultado de cada slot.

O [percurso de integração](spec/INTEGRATION-DRAFT.md) identifica produtor, consumidor, borda e evidência de cada fronteira, da captura à publicação do conjunto. A [proposta de protocolo](spec/PROTOCOL-DRAFT.md) descreve a troca de quadros e a [especificação de comportamento](spec/BEHAVIOR.md) define os resultados observáveis por requisito. [DECISIONS.md](spec/DECISIONS.md) registra o fechamento das escolhas que afetam interoperabilidade.

## 10. Fronteiras para integração incremental

Use o contrato em revisão para combinar testes isolados com os percursos de aceitação. Estímulos sintéticos são suficientes para validar uma fronteira antes que a implementação vizinha fique disponível.

| Fronteira | Resultado que o produtor entrega | Como validar antes da integração |
|---|---|---|
| Fonte síncrona → snapshot | Bundle coerente de canais, auxiliares e validade no evento comum, com sequência observável. | Variar canais e status por evento, forçar entrada inválida e injetar conclusão de TX. |
| Parser de consulta → resposta do endpoint | Pedido validado para o endereço do nó. O TX usa o snapshot estável que pertence à janela. | Testar parser com estímulo serial e TX com pedido interno e snapshot sintéticos. |
| Agenda do concentrador → emissor de consultas | Pedido lógico com endereço e comando. O emissor sinaliza aceitação e fim de TX no slot. | Estimular a agenda com um emissor simulado e testar bytes, CRC e bits do emissor com pedidos lógicos sintéticos. |
| Enlace digital → parser de resposta do concentrador | Bits no enable acordado, seguidos de uma resposta decodificada ou rejeição explícita. | Usar vetores independentes e validar um endpoint real com um parser real antes do teste multi-nó. |
| Validação e janela → agregação | Dado aceito com endereço, sequência, canais e status. Erros permanecem observáveis mesmo quando uma releitura recupera o dado. | Injetar respostas aceitas, inválidas ou ausentes e conferir a saída por posição, nos dois perfis. |
| Fim da coleta → admissão de metadados | Resultado terminal da coleta e saldo até a próxima janela, incluindo a guarda. | Simular estados de fim e prazos antes de ligar a requisição ao endpoint. |

A primeira entrega de RTL integrada prova a troca de quadros com um único nó. O aceite nominal exercita o scheduler e a agregação com A e B até 64 canais. A rodada de robustez comprova timeout, continuidade, overrun, releitura e metadados no resultado da janela. O modelo e as evidências acadêmicas evoluem em paralelo com essas integrações, conforme o [roadmap](ROADMAP.md).
