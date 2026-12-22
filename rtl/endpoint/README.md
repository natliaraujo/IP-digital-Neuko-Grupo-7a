# Snapshot do endpoint

O [contrato provisório](../../docs/spec/SNAPSHOT-DRAFT.md) descreve a captura síncrona e a releitura. O bloco guarda uma única amostra e exporta sequência, validade, entrada inválida e overrun. A bancada simula a leitura diretamente nas saídas e injeta o fim de TX. O controle de abortar um quadro serial pertence à integração com o TX.

Execute da raiz com Icarus Verilog.

```bash
mkdir -p build
for converters in 2 1; do
  iverilog -g2012 -s endpoint_snapshot_tb \
    -Pendpoint_snapshot_tb.CONVERTERS="$converters" \
    -o "build/snapshot-$converters" \
    rtl/endpoint/endpoint_snapshot.sv verification/tb/endpoint_snapshot_tb.sv &&
  vvp "build/snapshot-$converters" || exit 1
done
```

## Corpo da resposta EEG

`endpoint_eeg_payload` formata as saídas do snapshot em um barramento combinacional. O primeiro byte a ser transmitido fica na extremidade mais significativa. Na configuração provisória de [D03/D04](../../docs/spec/PROTOCOL-DRAFT.md), são 60 bytes no perfil A e 33 no B. As palavras de 24 bits seguem do canal zero ao último, depois vêm `AUX_COUNT` e os status em ordem de conversor. Uma amostra inválida preserva comprimento, sequência e diagnósticos e zera as palavras de canal e status.

O bloco usa o snapshot existente como única memória de amostra. A issue #7 coloca o corpo entre cabeçalho e CRC e usa o deslocador para emitir o quadro completo. A bancada abaixo liga snapshot, montador e deslocador e confere cada byte do corpo recebido.

```bash
mkdir -p build
for converters in 2 1; do
  iverilog -g2012 -Wall -s endpoint_eeg_payload_tb \
    -Pendpoint_eeg_payload_tb.CONVERTERS="$converters" \
    -o "build/payload-$converters" \
    rtl/endpoint/endpoint_{snapshot,eeg_payload,serial_shift}.sv \
    verification/tb/endpoint_eeg_payload_tb.sv &&
  vvp "build/payload-$converters" || exit 1
done
```

## Encerramento de resposta EEG na troca de janela

`endpoint_serial_shift` serializa o barramento do quadro do bit mais significativo ao menos significativo. Arme com `start` somente quando `ready` estiver ativo. Mantenha o barramento estável enquanto o quadro estiver em curso. O receptor amostra `serial_tx` na subida de `clk` quando `link_ce` e `tx_enable` estão ativos.

`eeg_tx_done` e `tx_aborted` qualificam a borda de encerramento. Se a captura coincidir com o último bit habilitado, esse bit ainda é recebido. Em qualquer outro caso de captura durante o TX, a saída é desabilitada antes da borda e o snapshot recebe somente a nova janela. A montagem do quadro e seu CRC pertencem à issue #7. Este deslocador é exclusivo de EEG.

A bancada liga o deslocador ao snapshot real. Ela verifica aborto, prioridade do último bit e o conteúdo completo da resposta seguinte nos dois perfis.

```bash
mkdir -p build
for converters in 2 1; do
  iverilog -g2012 -Wall -s endpoint_overrun_tb \
    -Pendpoint_overrun_tb.CONVERTERS="$converters" \
    -o "build/overrun-$converters" \
    rtl/endpoint/endpoint_{snapshot,serial_shift}.sv verification/tb/endpoint_overrun_tb.sv &&
  vvp "build/overrun-$converters" || exit 1
done
```
