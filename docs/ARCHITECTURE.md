# Arquitetura do IP

## 1. Visão de sistema

Cada nó captura, no evento comum de amostragem, sua amostra corrente, contador e palavras auxiliares. O snapshot permanece estável enquanto o concentrador realiza consultas endereçadas e determinísticas pela interface serial. O concentrador valida endereço, versão, tipo/formato, CRC e continuidade antes de aceitar cada resposta; depois agrega os dados e sinaliza se o conjunto está completo e íntegro.

Metadados (identificação da placa, temperatura, contadores/flags de diagnóstico) são consultados por comando separado e somente depois da leitura de todos os nós. Nunca podem atrasar a próxima amostra de EEG.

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

Os dois perfis devem ser suportados por parâmetros; o Perfil A é a proposta para priorização de firmware/síntese, a confirmar com a Neuko.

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

A estimativa documental de 2.160 ciclos para payload + uma releitura de um nó de placa e 1.936 ciclos restantes supõe 1 bit por ciclo. É somente ordem de grandeza, não garantia. Clock comum não é automaticamente baud/bit rate. Medir framing, CRC, endereço, turnaround, link enable/divisor e retry em simulação.

## 7. Domínio de clock

MVP: um único domínio síncrono; clock entra no bloco e não é gerado internamente. Referência inicial de 2,048 MHz. `link_ce` deve ser enable/divisor lógico, não clock gerado. Não incluir PLL, CDC, múltiplos domínios ou tensão no MVP.

## 8. Interfaces lógicas mínimas a fechar

Clock/reset comuns; configuração e endereço; entradas de amostra e auxiliares do endpoint; `serial_rx`/`serial_tx`; indicadores de quadro emitido/recebido; contador; dados agregados; flags de CRC, timeout, lacuna, duplicidade, overrun e conjunto incompleto. Nomes, larguras e handshakes serão congelados na especificação v1.

## 9. Dependências de integração

A fonte externa apresenta uma amostra coerente no evento comum. O endpoint responde a consultas para seu endereço e informa eventos locais de snapshot e transmissão. O concentrador associa respostas à janela em curso e preserva diagnósticos em separado da validade e dos dados agregados. O modelo independente verifica o contrato pela interface serial e explica o resultado de cada slot.

Para a primeira simulação, a [proposta de contrato](spec/PROTOCOL-DRAFT.md) descreve sinais, perfis, formato de quadro, comportamento de retenção, retomada após falha e orçamento estimado. A [especificação de comportamento](spec/BEHAVIOR.md) define os resultados observáveis por requisito. [DECISIONS.md](spec/DECISIONS.md) registra o fechamento das escolhas que afetam interoperabilidade.
