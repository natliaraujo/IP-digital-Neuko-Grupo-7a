# Temporização e DFT

## O que medir

A janela inicial em discussão é de 2 ms a 500 SPS. Com clock comum de 2,048 MHz, há 4.096 ciclos por janela. Determine a taxa efetiva do link pelo intervalo do `link_ce` e pela regra de transferência adotada. Registre consulta, resposta, turnaround, validação, timeout, retry e guarda. Os dois perfis transportam o mesmo total bruto, mas oito nós usam mais cabeçalhos e slots do que quatro.

Meça do evento comum até a saída do conjunto. Exercite A e B, coleta nominal e pior caso com a releitura prevista. Rejeite uma consulta de metadados cujo pior caso ultrapasse o saldo. O [contrato de trabalho](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/blob/main/docs/spec/PROTOCOL-DRAFT.md) contém as hipóteses aritméticas para orientar a primeira simulação.

## Testabilidade e fluxo acadêmico

Janara revisa o reset, a estratégia de scan, os controles de teste e a observabilidade de estado. Giulio coordena constraints, síntese e demais estágios suportados. Cada relatório identifica toolchain, bibliotecas ou views disponíveis, versão, comandos, evidências e limitações. A [decisão D10](Protocol-Decisions.md) registra o fluxo que o CI Expert disponibilizar.
