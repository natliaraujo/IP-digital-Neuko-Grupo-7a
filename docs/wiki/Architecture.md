# Arquitetura

## Visão geral

Os endpoints capturam amostra, contador e auxiliares em um evento de amostragem comum e mantêm um snapshot estável. O concentrador percorre endereços de forma determinística, recebe quadros, verifica endereço, versão, tipo/formato, CRC e continuidade do contador. Só então aceita os dados e agrega o conjunto de até 64 canais.

## Blocos

- Endpoint: snapshot, dados/auxiliares, resposta endereçada e TX serial.
- Scheduler: sequência determinística de consultas, prioridade à aquisição.
- RX/parser: framing e separação dos campos.
- CRC/sequência: integridade, continuidade, retry e erros.
- Agregador: canais/status e flags de completude.
- Metadados: consulta separada, baixa prioridade, após todos os nós.

## Clock

MVP em um único domínio síncrono; clock fornecido externamente ao IP. 2,048 MHz é a referência informada para hardware atual, não uma definição de baud rate. `link_ce` deve ser enable/divisor lógico. Sem PLL ou CDC no MVP.

## Ciclo

Capturar → manter snapshot → consultar nós → validar → retry se permitido → agregar → consultar metadados se houver saldo temporal.

## Ver também

- [Interfaces RTL](RTL-Interfaces.md)
- [Contrato em revisão](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/blob/main/docs/spec/PROTOCOL-DRAFT.md)
- [Arquitetura completa versionada](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/blob/main/docs/ARCHITECTURE.md)
