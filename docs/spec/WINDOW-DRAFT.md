# Janela de EEG e prazo por tentativa

Recorte de simulação da [issue #4](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/issues/4). As contas dimensionam as bancadas de agenda e RX enquanto D02, D06 e D11 estão em revisão. O [enlace](PROTOCOL-DRAFT.md) fornece os tamanhos; a [integração](INTEGRATION-DRAFT.md) define os dados publicados.

## Contagem em ciclos

Conte bordas de subida de `clk` desde `sample_tick` no ciclo `0`. A próxima captura é em `W`. Para a hipótese de 2.048.000 Hz, `W = clock_hz / SPS`: 4.096 ciclos a 500 SPS e 8.192 a 250 SPS, ambos com divisão exata. `D` é a separação em ciclos entre enables nesta bancada. O link envia um bit por enable. O clock de referência e a taxa efetiva do enlace são parâmetros distintos.

Reserve 4 ciclos para lançamento de consulta, 8 para turnaround (incluindo rearme), 4 para validação e 32 de guarda ao fim da janela. São hipóteses de orçamento. Para um slot EEG, `T = (bits_consulta + bits_resposta) × D + 16`. O tempo nominal é `nós × T`; o pior caso de bancada com a reserva é `(nós + 1) × T + 32`.

| Perfil | Consulta | Resposta | Slot `T` em D=1 / D=2 |
|---|---:|---:|---:|
| A, 4 nós | 56 bits | 536 bits | 608 / 1.200 ciclos |
| B, 8 nós | 56 bits | 320 bits | 392 / 768 ciclos |

| Perfil | SPS | `D` | Coleta nominal | Com um retry e guarda | Folga para a próxima captura |
|---|---:|---:|---:|---:|---:|
| A | 500 | 1 | 2.432 | 3.072 | 1.024 |
| A | 500 | 2 | 4.800 | 6.032 | −1.936 |
| A | 250 | 1 | 2.432 | 3.072 | 5.120 |
| A | 250 | 2 | 4.800 | 6.032 | 2.160 |
| B | 500 | 1 | 3.136 | 3.560 | 536 |
| B | 500 | 2 | 6.144 | 6.944 | −2.848 |
| B | 250 | 1 | 3.136 | 3.560 | 4.632 |
| B | 250 | 2 | 6.144 | 6.944 | 1.248 |

A 500 SPS com `D=2`, a rodada nominal já ultrapassa a janela em ambos os perfis. Uma configuração sem orçamento deve aparecer como insuficiente no teste. Durante uma janela em execução, a agenda protege a captura seguinte e deixa explícitos os nós ou tentativas que ficaram sem coleta.

## Borda de timeout e última releitura

- Um slot iniciado em `s` ocupa `[s, E)`, com `E = s + T`. Reserve `[E−4, E)` para concluir a validação. O último bit pode ser recebido até `E−5` inclusive. O veredito final deve chegar até `E−1` inclusive. Em `E` a tentativa está encerrada, inclusive para bits ou vereditos tardios. A bancada do scheduler valida esse limite com resultado sintético, e o RX integra o corte e o rearme em #30 e #37.
- Ao atingir `E`, uma tentativa sem quadro completo registra timeout/ausência. Se houve quadro parcial, preserve a indicação de truncamento. Um quadro completo rejeitado no prazo conserva sua causa. As guardas e o rearme do enlace simulado separam slots; a bancada não encaminha bits residuais de uma tentativa como se pertencessem à seguinte. Como o formato não traz ID de tentativa, um quadro íntegro para o mesmo nó e sequência dentro da releitura seria indistinguível de uma resposta nova sem essa garantia de enlace.
- Depois da rodada nominal, selecione o primeiro CRC inválido elegível na ordem de coleta. O retry usa a mesma janela e o mesmo endereço; o primeiro erro permanece no diagnóstico. Consuma a reserva no máximo uma vez. Para começar em `s_retry`, exija `s_retry + T ≤ W − 32`. Em 500 SPS e `D=1`, o último início permitido é `3456` em A e `3672` em B. Um ciclo depois desses pontos, a tentativa fica sem reserva. O teste com retry íntegro preenche a posição uma vez.
- Publique EEG ao encerrar a rodada e a eventual releitura, com a guarda ainda disponível. Uma consulta de metadados só pode começar após esse fechamento. No exemplo há 56 bits de consulta e 80 de resposta; reserve `(56 + 80) × D + 16` até `W − 32`, incluindo a possibilidade de timeout. Para `W=4096` e `D=1`, o último início permitido é `3912`. Uma expiração de metadados pertence ao diagnóstico próprio desse fluxo.

Para conferir as contas e os limites, rode `python3 verification/check_contract.py`. A medição de [#14](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/issues/14) deve observar lançamento, último bit de ida, turnaround, último bit de volta, validação ou timeout, retry, publicação e captura seguinte na integração real, em A e B e nas duas taxas. Compare os resultados medidos com esta estimativa e registre os desvios em D02, D06 e D11.
