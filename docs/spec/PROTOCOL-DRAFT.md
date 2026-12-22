# Contrato de trabalho do protocolo

Esta proposta especifica a configuração `I00-bancada-1` para simulação, vetores e revisão do MVP. O [percurso de integração](INTEGRATION-DRAFT.md) liga interfaces, vetores e publicação da janela. Registre a aprovação de cada decisão em [DECISIONS.md](DECISIONS.md) antes de congelar interfaces RTL ou anunciar compatibilidade de hardware. O [registro de requisitos](REQUIREMENTS.md) rege o aceite.

## Perfis e interface lógica

| Perfil | Endereços ativos | Canais por nó | Auxiliares por nó |
|---|---:|---:|---:|
| A, uma placa com dois conversores | 1–4 | 16 × 24 bits | 2 × 24 bits |
| B, um conversor por nó | Até 8 | 8 × 24 bits | 1 × 24 bits |

O concentrador usa uma lista estática de endereços únicos, em ordem crescente. As duas configurações de referência são homogêneas. No payload, os canais são ordenados primeiro por conversor e depois pelo índice de canal. Depois vêm os status, na mesma ordem dos conversores. O status acompanha o grupo de oito canais do respectivo ADS1299.

| Interface | Semântica proposta |
|---|---|
| `clk`, `rst` | Domínio comum, borda de subida. Para simulação, reset síncrono ativo em nível alto e aplicado a todos os blocos. Janara e RTL validam a escolha em D10. |
| `sample_tick`, `sample_valid` | Pulso comum de uma borda. Cada fonte local apresenta canais, status e flags estáveis na borda e indica se o conjunto está coerente. Frequência e janela são partilhadas pelo concentrador e pelo estímulo de amostragem. |
| `link_ce`, `serial_rx`, `serial_tx`, `tx_enable` | Enable comum do enlace, recepção, transmissão e qualificação digital de saída. O ambiente lógico encaminha a consulta aos nós e combina a resposta do nó autorizado. As linhas elétricas e o dispositivo de comutação ficam fora do IP. |
| `snapshot_valid`, `sample_seq`, `frame_tx_done` | Validade do snapshot, sequência atual e pulso local quando o último bit chega à borda de recepção acordada. O teste observa esses eventos e a condição de overrun. |
| Saída do concentrador | Resultado por janela com sequência esperada, mapa de validade por nó, canais/status aceitos, flags de erro por nó e indicação de conjunto completo e íntegro. A interface e o handshake com o consumidor fazem parte da revisão de integração. |

Na simulação, a linha ociosa vale 1. Na subida de `clk` com `link_ce=1`, o receptor amostra o bit que o transmissor já deixou estável. Com `link_ce=0`, a captura e o deslocamento serial ficam pausados. O transmissor prepara o primeiro bit antes do primeiro enable de transferência, desloca um bit por enable e solta a saída depois da borda que recebe o último bit. O receptor procura o marcador quando armado, inclusive após idle fora de uma fronteira de byte. O parser confere os campos fixos antes de usar o comprimento e encerra a recepção da tentativa ao obter um quadro, rejeitá-lo ou atingir o prazo. O rearme limpa bytes parciais antes da tentativa seguinte. A [janela provisória](WINDOW-DRAFT.md) descreve as guardas; a relação com a taxa física e a distribuição do enable ainda dependem de D02.

## Wire format de simulação

```text
SYNC (1) | VERSION (1) | OP (1) | NODE_ID (1) | LEN (1) | BODY (LEN) | CRC (2)
```

Comprimentos entre parênteses em bytes. `SYNC=0xA5`, `VERSION=0x01`, endereços entre 0 e 7 sem broadcast. `LEN` conta exclusivamente o corpo. Campos multibyte e bits de cada byte são transmitidos do mais significativo para o menos significativo.

| OP | Tipo | Corpo |
|---|---|---|
| `0x01` | Leitura de EEG | Vazio |
| `0x81` | Resposta de EEG | `SEQ[4] FLAGS[1] CHANNELS[3×N] AUX_COUNT[1] AUX[3×A]` |
| `0x02` | Leitura de metadados | Vazio |
| `0x82` | Resposta de metadados | `NODE_TAG[2] DIAG[1]` |

`FLAGS[0]` indica dados válidos, `FLAGS[1]` informa overrun da janela anterior, `FLAGS[2]` indica entrada inválida na janela atual e `FLAGS[7:3]` transporta flags opcionais da placa. Flags de placa sem fonte são preenchidas com zero. Uma resposta com dados inválidos preserva o comprimento do perfil e zera canais e status. Antes da primeira captura, a sequência é zero, a validade fica desativada e os dados são zerados. `NODE_TAG` é uma identificação estática. Para a bancada de metadados, `DIAG[2:0]` copia as três condições locais do snapshot na ordem de `FLAGS[2:0]` e os bits restantes valem zero. O endpoint responde sob demanda; a agenda decide a admissão conforme o [saldo da janela](WINDOW-DRAFT.md).

CRC provisório de 16 bits. Polinômio `0x1021`, init `0xffff`, xor final `0x0000`, sem reflexão. A cobertura vai de `VERSION` ao último byte do corpo, ou até `LEN` em uma consulta vazia. O receptor valida o CRC de consulta ou resposta antes de usá-la. Comprimento e quantidade de auxiliares devem corresponder ao opcode e ao perfil configurado. O vetor básico de leitura de EEG do nó zero é `A5 01 01 00 00 C5 44`. O valor de referência sobre os bytes ASCII de `123456789` é `29B1`.

Os cinco primeiros bytes são `SYNC`, `VERSION`, `OP`, `NODE_ID` e `LEN`, nos offsets `0…4`. O marcador `A5` ocupa as primeiras oito transferências (`10100101`); todos os outros bytes seguem a mesma ordem, do bit 7 ao bit 0. O CRC ocupa os últimos dois bytes e sai primeiro pelo byte mais significativo.

| Quadro | `LEN` | Campos do corpo (offset de byte a partir de zero) | CRC | Total |
|---|---:|---|---|---:|
| Consulta EEG ou metadados | `00` | Vazio | `5–6` | 7 bytes |
| EEG A | `3C` | Seq `5–8`, flags `9`, canais `10–57`, `AUX_COUNT` `58`, status `59–64` | `65–66` | 67 bytes |
| EEG B | `21` | Seq `5–8`, flags `9`, canais `10–33`, `AUX_COUNT` `34`, status `35–37` | `38–39` | 40 bytes |
| Resposta de metadados | `03` | Identificação `5–6`, diagnóstico `7` | `8–9` | 10 bytes |

Os [vetores de referência](../../verification/vectors/contract_i00.json) contêm os bytes completos. Para o nó 0, a consulta de metadados é `A5 01 02 00 00 9C 14`. Com identificação `1234` e snapshot válido, a resposta é `A5 01 82 00 03 12 34 01 79 60`.

Um comando com versão, operação, endereço, tamanho ou CRC incorreto não gera partida de TX no endpoint. Uma resposta completa rejeitada informa a causa no concentrador e deixa inválida a posição ainda sem dado aceito. Os testes alteram versão, comprimento, tipo, endereço ou quantidade de auxiliares, mantendo o CRC coerente para isolar cada rejeição, e fazem um caso separado de CRC incorreto. Silêncio, truncamento e atraso obedecem ao limite da janela.

## Ciclo e falhas observáveis

1. A primeira captura após reset comum corresponde à sequência zero. Cada evento seguinte incrementa a sequência módulo 2³², inclusive se a fonte local não entregar dados válidos. O concentrador usa a sequência comum da janela como referência.
2. O endpoint registra a entrada em uma única posição. Uma resposta de EEG terminada marca a amostra da janela como transmitida. O mesmo snapshot continua disponível para releitura até o próximo evento de captura. Metadados não mudam a condição de transmissão do EEG.
3. Se uma captura chegar antes da conclusão da resposta de uma amostra válida, registre overrun na nova janela. Encerre qualquer quadro parcial antes de substituir o snapshot. Na borda coincidente com a leitura do último bit, contabilize a conclusão antes da nova captura.
4. O concentrador consulta cada endereço em seu slot. Descarte quadro truncado, com tipo, endereço, versão, comprimento ou CRC incorreto. Após o prazo, ignore a resposta atrasada e encerre explicitamente a tentativa. Um slot posterior começa com o estado de recepção limpo.
5. O concentrador reserva uma releitura global após a rodada nominal para o primeiro erro de CRC elegível. Reutilize endereço e janela, preserve o diagnóstico da primeira tentativa e contabilize o nó somente uma vez se houver recuperação. Erros de outros nós, nova falha e timeout ficam explícitos quando não houver recuperação prevista pelo orçamento.
6. Rejeite sequência fora da janela e classifique duplicidade, lacuna ou fora de ordem com referência ao relógio da janela e histórico confiável. O rollover de máximo para zero após um evento é contínuo. Em caso de perda, mantenha a janela afetada identificada e volte a classificar o próximo quadro de sequência esperada sem propagar a perda indefinidamente. Reinício isolado de um nó sinaliza divergência enquanto durar, conforme D04.
7. Uma janela completa contém resposta válida de todos os nós ativos. Preserve flags de protocolo, overrun, perda e retry separadamente da máscara de validade. Nó ausente ou dado inválido fica sem payload aceito para a janela, com a causa disponível; payload de janela anterior não é reutilizado. Uma janela íntegra pode registrar retry recuperado, distinguindo o dado aceito do diagnóstico da primeira tentativa.
8. Após fechar a coleta e eventual retry, inicie no máximo uma consulta de metadados se o pior caso dela couber até a próxima captura, incluindo timeout e guarda. Em caso contrário, adie para uma futura janela.

## Classificação no concentrador

Use o valor de sequência esperado para a janela em curso e a posição de cada nó nessa janela. A comparação ocorre depois de validar formato, endereço e CRC. Um retry pode preencher uma posição que permaneceu vazia após erro, inclusive com a mesma sequência da primeira tentativa rejeitada.

| Observação | Resultado proposto |
|---|---|
| Sequência esperada, nó ainda sem dado aceito, `FLAGS[0]=1` | Aceita canal e status. Preserva flags de diagnóstico separadamente, inclusive overrun. |
| Sequência esperada, `FLAGS[0]=0` | Registra entrada inválida ou ausência de snapshot. A posição EEG permanece inválida. |
| Sequência igual à de um dado já aceito para o mesmo nó | Registra duplicidade e preserva o primeiro dado aceito. |
| Sequência fora da janela | Calcula `delta = (seq_recebida - seq_esperada) mod 2^32`. De 1 até `2^31-1`, registra sequência adiantada/lacuna. Acima de `2^31`, registra sequência atrasada/fora de ordem. No ponto médio, registra divergência ambígua. Nenhuma dessas respostas preenche a posição. |
| Janela encerra sem resposta completa | Registra timeout e ausência, preservando diagnósticos de tentativas parciais. |
| Janela encerra com resposta completa rejeitada | Registra a causa e posição incompleta, distinguindo o caso do nó sem resposta. |

A sequência esperada avança no evento comum mesmo após erro. Isso permite aceitar a próxima janela válida sem apagar o diagnóstico da janela perdida. Um conjunto completo tem todas as posições válidas. A saída conserva flags de qualidade, inclusive falha recuperada, e sinaliza conjunto não íntegro quando uma falha de aquisição persistir.

## Hipótese temporal e medida

O [contrato de janela](WINDOW-DRAFT.md) reúne a conta a 500 e 250 SPS, a expiração, o retry e o saldo de metadados. A medição integrada de #14 valida os números com os blocos reais.

Veja a [tabela de bordas do snapshot](SNAPSHOT-DRAFT.md) para os cenários de captura, releitura e overrun usados na bancada.
