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
