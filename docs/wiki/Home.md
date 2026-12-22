# Projeto Neuko — Wiki

IP digital de aquisição serial endereçável multi-nó — CI Expert 2026/2027.

## Objetivo

Especificar e implementar um protocolo serial e um IP digital parametrizável que permita a um concentrador consultar múltiplos nós de aquisição, validar integridade/continuidade e agregar até 64 canais.

## MVP

- Perfis de referência A (4 nós × 16 canais) e B (8 nós × 8 canais).
- Dados de canal de 24 bits e palavras auxiliares/status.
- Endereçamento, versão, contador de amostras e CRC.
- Retry/timeout com sinalização explícita de erros e conjunto incompleto.
- Snapshot estável por amostra; sem FIFO multi-amostra.
- Modelo de referência aplicável ao firmware.
- Budget temporal medido; metadados subordinados à aquisição.

## Equipe

Giulio (PHY/coordenação), Noboru (RTL/concentrador), Natália (RTL/endpoint), Matheus (VER/modelo), Janara (DFT).

## Navegação

- [Arquitetura](Architecture)
- [Requisitos](Requirements)
- [Decisões de protocolo](Protocol-Decisions)
- [Perfis de hardware](Hardware-Profiles)
- [Divisão da equipe](Team)
- [Roadmap](Roadmap)
- [Setup e contribuição](Development-Setup)
- [Critérios de aceite](Acceptance-Criteria)

**Entrega final: 28/02/2027.** O roadmap está atualizado para o ponto de referência de 21/12/2026.
