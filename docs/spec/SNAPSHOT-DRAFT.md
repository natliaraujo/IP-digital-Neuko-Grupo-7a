# Contrato provisório de captura e retenção

Recorte da issue #22 para protótipos isolados. D01, D04, D08 e o reset de D10 continuam em revisão. O concentrador pode usar a mesma sequência de eventos para simular a fonte de amostras.

- Na subida de `clk`, o reset síncrono ativo em alto zera a saída. Na primeira borda com `sample_tick`, a sequência é zero. Nas seguintes ela avança módulo 2 elevado à largura configurada, inclusive com entrada inválida. A largura de trabalho é parametrizada.
- A fonte fornece canais, status, flags e validade estáveis na borda de captura. A palavra de índice zero fica nos 24 bits menos significativos do seu barramento local. Em A são 16 canais e dois status. Em B são oito canais e um status. O status de índice zero corresponde a CH0–CH7, e o de índice um, quando presente, a CH8–CH15.
- `eeg_tx_done` é um pulso síncrono do último bit de uma resposta de EEG da janela corrente. Ele encerra a pendência de leitura, preservando o snapshot para releitura. Uma resposta de metadados ou um quadro abortado não produz esse pulso.
- Uma nova captura com amostra válida anterior pendente registra overrun na nova janela. Na coincidência com `eeg_tx_done`, o último bit encerra a pendência anterior antes da captura. O TX deve encerrar um quadro incompleto na borda de troca de janela e descartar sua conclusão tardia. O deslocador da issue #35 fornece os eventos de conclusão e aborto. A montagem do quadro segue na issue #7.

A e B seguem as mesmas bordas. Os padrões abaixo podem ser montados com `0x100000 + índice` para canais e `0xA00000 + índice` para status. Na captura seguinte, some `0x100` a cada palavra para distinguir as janelas.

| Borda | Evento | Sequência | Validade | Snapshot e diagnóstico |
|---|---|---:|---:|---|
| 0 | Reset | 0 | 0 | Dados zerados e leitura sem pendência. |
| 1 | Captura válida X | 0 | 1 | Captura X e marca leitura pendente. |
| 2 | Último bit EEG | 0 | 1 | Retém X e limpa a pendência. |
| 3 | Releitura, entradas mudam | 0 | 1 | Mantém X. |
| 4 | Captura válida Y | 1 | 1 | Captura Y e marca leitura pendente. |
| 5 | Último bit de Y e entrada inválida | 2 | 0 | Zera canais, status e flags da placa. Sinaliza entrada inválida, sem overrun. |
| 6 | Captura válida Z | 3 | 1 | Captura Z e marca leitura pendente. |
| 7 | Captura válida W antes do fim de Z | 0 em simulação com 2 bits | 1 | Captura W e sinaliza overrun. O TX encerra o quadro parcial de Z. |

O teste usa dois bits para exercitar rollover em quatro eventos. A proposta de 32 bits para a interface final permanece em D04.
