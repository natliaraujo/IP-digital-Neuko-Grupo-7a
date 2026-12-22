# Instruções para agentes de código (Codex)

Antes de alterar código, leia:
- `README.md`
- `docs/ARCHITECTURE.md`
- `docs/spec/REQUIREMENTS.md`
- `docs/spec/DECISIONS.md`
- `docs/TEAM.md`

## Regras obrigatórias

1. O projeto é um IP digital de aquisição serial endereçável multi-nó para até 64 canais.
2. Preserve os dois perfis: A (até 4 nós × 16 canais, 18 palavras de 24 bits/nó) e B (até 8 nós × 8 canais, 9 palavras de 24 bits/nó).
3. Não trate 500 SPS, 2,048 MHz, 32-bit counter, largura de campo, CRC ou framing como decisões fechadas sem registro aprovado em `docs/spec/DECISIONS.md`.
4. O relógio comum não é automaticamente a taxa serial. O budget temporal precisa de medição.
5. Um nó mantém snapshot da amostra corrente; FIFO multi-amostra não integra o MVP.
6. CRC/timeout/lacuna/duplicidade/overrun/nó ausente devem gerar estado explícito. Nunca mascarar erro reutilizando silenciosamente dado anterior.
7. Metadados são secundários à coleta EEG.
8. Não adicionar AFE/ADC analógico, PHY elétrico, PLL, CDC, múltiplos domínios, pads/ESD ou fabricação ao escopo do IP.
9. Modelo de referência precisa ser independente do RTL.
10. Faça mudanças pequenas e testáveis, vinculadas a issue. Explique arquivos alterados, pressupostos, testes e limitações.

## Divisão

- Endpoint: Natália.
- Concentrador: Noboru.
- Modelo/testes/assertions: Matheus.
- DFT: Janara.
- PHY/coordenação: Giulio.
- Contrato e integração RTL: Noboru + Natália.
