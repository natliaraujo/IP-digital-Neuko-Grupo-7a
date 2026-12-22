# Decisões de protocolo

Todas as decisões D01–D11 permanecem pendentes até confirmação com Vinícius e alinhamento com Pâmela/CI Expert e professor Daniel, quando aplicável.

| ID | Tema | Ponto a fechar |
|---|---|---|
| D01 | Perfil de referência | Perfil A para referência? Perfil B parametrizado/testado? |
| D02 | Enlace/clock | Topologia, relação 2,048 MHz/clock serial, regra de `link_ce`, turnaround. |
| D03 | Quadro | Campos, larguras, ordem de bits/bytes e codificação. |
| D04 | Contador | Largura, reset, rollover e comparação entre nós. 32 bits é apenas sugestão inicial. |
| D05 | CRC | Polinômio, init, reflexão, xor final e cobertura. |
| D06 | Erros | Timeout, retry e comportamento se múltiplos nós falharem na janela. |
| D07 | Metadados | Campos, opcodes e consulta sob demanda. |
| D08 | Snapshot | Evento comum e estabilidade dos dados durante leitura. |
| D09 | Modelo | C/C++ recomendado; confirmar API e integração com firmware. |
| D10 | DFT/PHY | PDK, bibliotecas, views, licenças, estágios e critérios de aceite. |
| D11 | Taxa | Faixa de amostragem e parâmetro de síntese versus configuração operacional. |

Nenhuma proposta nesta página é uma decisão homologada.

A [proposta de contrato](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/blob/main/docs/spec/PROTOCOL-DRAFT.md) permite a comparação de vetores e do orçamento estimado antes do fechamento. Registre a aprovação de cada escolha no [documento versionado de decisões](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/blob/main/docs/spec/DECISIONS.md), com evidência, data e responsáveis.
