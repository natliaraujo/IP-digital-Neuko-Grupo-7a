# Da captura à publicação de uma janela

Contrato de bancada das issues [#1](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/issues/1), [#22](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/issues/22), [#23](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/issues/23) e [#4](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/issues/4). Use esta revisão para combinar stubs e vetores em A e B. O [registro de decisões](DECISIONS.md) identifica as escolhas que ainda precisam de confirmação técnica.

## Quem entrega cada interface

Os nomes abaixo identificam sinais lógicos. Os stubs usam o mesmo `clk` externo e reset síncrono `rst` ativo em alto. Pulsos são consumidos na subida de `clk`. No protótipo existente, `sample_valid` qualifica a entrada na borda de `sample_tick`; o serial usa `link_ce` como enable no mesmo domínio. Configuração estática de perfil e endereços fica estável durante a coleta.

| Fronteira | Produtor → consumidor | Informação e regra de borda | Evidência de aceite |
|---|---|---|---|
| Fonte → captura | Fonte síncrona ou bancada (Matheus) → endpoint (Natália) e referência de janela (Noboru) | `sample_tick` abre a janela. Cada fonte apresenta `sample_valid`, canais, status e flags antes da borda. A sequência começa em zero e avança mesmo com entrada inválida. | [Tabela de bordas](SNAPSHOT-DRAFT.md), testes de snapshot, rollover, entrada inválida e overrun. |
| Snapshot → TX | Snapshot → montador e deslocador (Natália) | O TX lê o snapshot único. `eeg_tx_done` qualifica a borda do último bit EEG. Captura coincidente com o último bit encerra a leitura antes de atualizar os dados. Captura nas demais bordas de um TX ativo gera `tx_aborted`. | [Bancadas do endpoint](../../rtl/endpoint/README.md), releitura e prioridade do último bit. |
| Agenda → emissor de consultas | Agenda → TX do concentrador (Noboru) | Pedido lógico contém endereço, operação e slot ativo. O pedido é aceito uma vez quando o emissor está livre. O fim do TX inicia a fase de retorno após a guarda. | Pedidos em ordem crescente, com `ready` e conclusão injetados pela bancada de #8 e #43. |
| Serial → RX | TX do concentrador → RX do endpoint; TX do nó → RX do concentrador (Natália + Noboru) | `tx_enable` qualifica a saída lógica. Cada borda com `link_ce` recebe um bit estável. O parser se rearma por slot. Só um comando completo e íntegro para o próprio nó chega ao controle; o concentrador confere formato, CRC e endereço do slot. | [Vetores do enlace](#vetores-e-percurso-de-bancada), consulta a outro nó sem resposta e recepção de nó real em #29 e #30. |
| RX → agregação | Validação e agenda → agregador (Noboru) | Na tentativa, o RX reporta quadro decodificado ou motivo de rejeição. O agregador usa sequência esperada e identidade do slot antes de preencher canais e status. Timeout encerra a tentativa mesmo sem quadro. | Vetores aceitos, inválidos e ausentes, depois integração em #10 e #37. |
| Agregador → consumidor | Concentrador (Noboru) → bancada e referência independente (Matheus) | `window_valid` oferece uma publicação por janela; significado dos campos abaixo. A indicação de fim da coleta também libera a decisão de admitir metadados pela agenda. | Um conjunto nominal de 64 canais e oito status, mais casos de retry e janela incompleta nos dois perfis. |

Giulio revisa margens e hipóteses do [orçamento](WINDOW-DRAFT.md). Janara revisa reset e observabilidade em #3. Natália e Noboru revisam em conjunto os handshakes e a associação entre as três fronteiras antes do uso como contrato de integração. Matheus confere os exemplos sem depender do RTL.

## Publicação proposta

Na bancada, o consumidor amostra na borda de subida com `window_valid=1`. O pulso dura um ciclo e a saída está estável na borda de consumo. A agenda publica uma vez depois dos slots nominais e da eventual releitura, antes da próxima captura. O consumidor da bancada aceita a publicação sem contrapressão. A interface externa com firmware e qualquer adaptação de handshake ficam para D09 e para a revisão de integração; os nomes e os campos abaixo são a proposta lógica.

| Campo lógico | Como interpretar |
|---|---|
| `window_seq` | Sequência da janela publicada. A referência é comum a todos os nós e avança na captura seguinte. |
| `node_active[]`, `node_valid[]` | Posições da lista estática de endereços, ordenada e sem repetição. Um bit válido só é ativado após formato, CRC, endereço, sequência e flag de dados válidos. |
| `channels[]`, `aux[]` | Para o slot lógico `k`, a palavra local `i` vai para `k × canais_por_nó + i`; status local `j` vai para `k × auxiliares_por_nó + j`. O status `j` corresponde a oito canais do mesmo conversor. Posições ausentes ou inválidas publicam zero com validade desativada. |
| `node_diag[]` | Diagnóstico acumulado por posição. Distingue rejeição de protocolo/CRC, timeout, ausência de quadro completo, truncamento, falta de snapshot/entrada inválida, lacuna, duplicidade, atraso/divergência, overrun reportado e retry recuperado. A codificação de bits fica em revisão. |
| `complete`, `integrity_ok` | `complete` exige dados válidos em todas as posições ativas. `integrity_ok` exige conjunto completo e ausência de falha não recuperada atribuída à janela atual. CRC inicial com retry íntegro continua no diagnóstico. Um overrun recebido refere-se à amostra anterior e permanece visível no diagnóstico sem invalidar automaticamente o dado atual. |

Uma resposta duplicada preserva o primeiro dado aceito e registra a falha de continuidade. Uma resposta com sequência fora da janela mantém a posição vazia. Depois do fechamento, diagnósticos de metadados são separados do EEG publicado. Consulte a [classificação](PROTOCOL-DRAFT.md#classificação-no-concentrador) e o [prazo de admissão](WINDOW-DRAFT.md).

## Vetores e percurso de bancada

Use estes exemplos com dados sintéticos. Os [bytes esperados e as contas de referência](../../verification/vectors/contract_i00.json) identificam a revisão `I00-bancada-1`. Rode `python3 verification/check_contract.py` na raiz para verificar bytes, campos, rejeições isoladas, agregação de referência e limites de ciclo. É uma checagem de fixtures e fórmulas. A simulação dos módulos existentes continua nos [testes do endpoint](../../rtl/endpoint/README.md), e a medição do enlace completo fica em [#14](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/issues/14).

1. Solte o reset comum e abra a janela de sequência `0`. No endereço `id`, apresente canal local `i = 0…N−1` com valor `0x100000 + 0x100 × id + i`, status local `j` com `0xA00000 + 0x100 × id + j` e entrada válida. Mantenha flags opcionais em zero. A saída da captura tem `sample_seq=0`, `snapshot_valid=1`, `input_invalid=0`, `overrun=0` em A e B.
2. Consulte o nó `0` com `A5 01 01 00 00 C5 44`. Só esse nó entrega resposta. O corpo começa com sequência `00 00 00 00` e flags `01`. Compare com `eeg_frame` do perfil no arquivo de vetores. Repita na mesma janela antes da captura seguinte: a resposta tem os mesmos bytes. O [contrato de enlace](PROTOCOL-DRAFT.md) indica os offsets.
3. Para exercitar o fechamento nominal, consulte os endereços do perfil. Os testes unitários podem fornecer os eventos de RX por estímulo; a integração #10 deve obtê-los dos nós. A tabela dá os valores observáveis no consumidor.

| Perfil | Endereços | Retorno do nó 0 | Saída nominal após a rodada |
|---|---|---|---|
| A | `0…3` | Corpo de 60 bytes, `AUX_COUNT=02`, CRC `5A EE`. | `node_valid=0x0F`, canal 0 `0x100000`, canal 63 `0x10030F`, status 0 `0xA00000`, status 7 `0xA00301`. |
| B | `0…7` | Corpo de 33 bytes, `AUX_COUNT=01`, CRC `5F FE`. | `node_valid=0xFF`, canal 0 `0x100000`, canal 63 `0x100707`, status 0 `0xA00000`, status 7 `0xA00700`. |

Em ambos, `window_seq=0`, `complete=1` e `integrity_ok=1`. Se o CRC do nó 0 falhar na primeira tentativa e a releitura chegar a tempo, o resultado nominal é recuperado uma vez e o diagnóstico do CRC permanece. Se o nó 1 ficar em silêncio, `node_valid` cai para `0x0D` em A ou `0xFD` em B. Os canais do nó 1 (16–31 em A, 8–15 em B) e seus status ficam inválidos e zerados. `complete=0`, `integrity_ok=0` e o diagnóstico identifica timeout e ausência de quadro. A próxima captura avança a sequência e pode produzir um conjunto íntegro.

Na configuração de 500 SPS e `D=1`, o primeiro slot começa no ciclo 0. O concentrador envia a consulta nos ciclos 4–59; o nó responde a partir do ciclo 68. O último bit de A chega no ciclo 603 e o de B no 387. O RX entrega o veredito até 607 ou 391, respectivamente. A agenda inicia o slot seguinte no ciclo 608 ou 392. Se todos os slots forem usados até o limite, a publicação nominal ocorre no ciclo 2.432 em A ou 3.136 em B. Com uma leitura extra, os limites passam a 3.040 e 3.528, antes da guarda e da captura em 4.096. Isso dá à bancada os mesmos marcos para provocar timeout e confirmar a passagem entre interfaces.
