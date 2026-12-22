# Registro de decisões de protocolo (D01–D11)

Status inicial de todos os itens: **PENDENTE DE APROVAÇÃO**. Registrar responsável, data, decisão, justificativa e impacto antes de alterar interfaces/RTL.

| ID | Decisão pendente | Proposta do documento para discussão | Impacto |
|---|---|---|---|
| D01 | Perfil de referência | Priorizar até 4 nós × 16 canais; manter 8 × 8 parametrizado e coberto. Confirmar com a empresa parceira. | Parâmetros, testes, firmware e síntese. |
| D02 | Topologia/temporização do enlace e relação 2,048 MHz, serial e `link_ce` | Regra única de transferência por ciclo/enable; medir ida/volta por nó. | Divisor, framing, budget e interface. |
| D03 | Formato do quadro: sync, larguras, ordem bits/bytes, quantidade | Campos mínimos: versão, tipo, endereço, contador, dados, auxiliares e CRC. | Pacote comum, encoder/decoder e RTL. |
| D04 | Contador: largura, reset, rollover e comparação entre nós | Monotônico comum; 32 bits é ponto de partida sugerido, sujeito a validação. | Snapshot, sequência e testes. |
| D05 | CRC: polinômio, init, reflection, xor final e cobertura | Escolher perfil simples e documentar todos os parâmetros. | Interoperabilidade e verificação. |
| D06 | Retry, timeout e múltiplos erros na mesma janela | Reservar ao menos uma releitura; definir falha explícita quando não couber recuperar. | Scheduler, timeout e timing. |
| D07 | Metadados: campos, opcodes e instante | Comando genérico sob demanda; periodicidade apenas se sobrar tempo. | Comando/tipo e firmware. |
| D08 | Instante de captura e estabilidade do snapshot | Captura comum e regra de retenção estável durante serialização. | Endpoint e sincronismo. |
| D09 | Linguagem e integração do modelo | C/C++ recomendado; confirmar I/O e forma de integração com firmware. | Organização do modelo e API. |
| D10 | Escopo DFT/PHY, PDK, bibliotecas, views e aceite | Confirmar fluxo com Pâmela/CI Expert; relatar somente estágios realmente executados. | Constraints, scripts e relatórios. |
| D11 | Faixa de taxas e configuração | 500 SPS inicial; definir outras taxas e se seleção é parâmetro de síntese ou configuração de operação. | Clock enable, testes e temporização. |

## Formato de registro

```text
ID:
Status: PENDENTE | APROVADA | REJEITADA | ADIADA
Decisão:
Responsável pela confirmação:
Aprovado por / reunião:
Data:
Justificativa:
Arquivos/issues afetados:
``` 

Não implementar suposições como padrão normativo. Caso seja necessário prototipar antes da aprovação, marcar explicitamente como hipótese local e mantê-la parametrizada.

## Proposta em revisão

Use o [contrato de trabalho](PROTOCOL-DRAFT.md) como ponto de partida comum para simulação e revisão de D01–D08 e D11. D09 tem C/C++ portátil como ponto de partida e depende da definição da API com verificação e firmware. D10 depende dos recursos do CI Expert e da revisão de reset/testabilidade. Registre quem reviu a decisão, em que evidência se baseou e quais mudanças passam a ser normativas.

### Rastreio das hipóteses da bancada I00

O registro abaixo referencia a proposta entregue em [#1](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/issues/1). Todas as decisões permanecem pendentes de aprovação; as evidências separam comportamento exercitado em bancada de parâmetros e interfaces que ainda precisam de revisão.

| Decisões | Hipótese ou evidência da revisão `I00-bancada-1` | Confirmação técnica esperada |
|---|---|---|
| D01, D04, D08 | Os dois perfis, sequência de 32 bits no quadro de simulação e captura no evento comum. Reset, releitura e bordas de overrun têm [bancadas do endpoint](../../rtl/endpoint/README.md). | Natália e Noboru revisam o uso da sequência no endpoint e no concentrador; Giulio encaminha a referência de hardware. |
| D02, D03, D05 | [Enlace lógico e campos](PROTOCOL-DRAFT.md) e vetores de quadro com ordem MSB primeiro e CRC documentado. | Natália e Noboru revisam interoperabilidade; Matheus confere vetores; Giulio valida a hipótese de enable e turnaround. |
| D06, D11 | [Orçamento](WINDOW-DRAFT.md) com 500/250 SPS, reserva de um retry global, timeout por slot e casos que excedem a janela. | Giulio e Noboru revisam limites; #14 mede a integração antes do aceite temporal. |
| D07 | Metadados mínimos sob demanda e admissão após EEG no saldo calculado. | Natália e Noboru revisam campos e controle; #38 produz evidência integrada. |
| D09, D10 | Saída lógica com pulso na [bancada de integração](INTEGRATION-DRAFT.md) e reset comum em simulação. | Matheus e RTL revisam interface com o consumidor; Janara e Giulio revisam reset e fluxo acadêmico. |
