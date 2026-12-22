# IP digital - Neuko - Grupo 7a

IP digital parametrizável para aquisição serial endereçada de EEG em até 64 canais.

Repositório de desenvolvimento do CI Expert 2026/2027. O concentrador consulta nós de aquisição endereçados, valida integridade e continuidade e agrega os dados e os status da janela.

> **Estado inicial:** base de engenharia e documentação. Os parâmetros marcados como pendentes não devem ser codificados como decisões definitivas até serem aprovados em `docs/spec/DECISIONS.md`.

## Colabore pelo GitHub

**[Issues](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/issues)** · **[Kanban e Roadmap](https://github.com/users/natliaraujo/projects/1)** · **[Milestones](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/milestones)** · **[Wiki](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/wiki)** · **[Contribuição](CONTRIBUTING.md)**

O [contrato de integração](docs/spec/INTEGRATION-DRAFT.md) acompanha uma janela de EEG da captura à publicação nos dois perfis. Ele reúne a [proposta de protocolo](docs/spec/PROTOCOL-DRAFT.md), o orçamento e os vetores de bancada. Os [cenários de aceite](docs/spec/BEHAVIOR.md) orientam implementação e testes. Consulte as [entregas funcionais](docs/ROADMAP.md) e escolha um recorte pronto no [backlog](docs/ISSUES_BACKLOG.md). Cada issue indica o que demonstrar para fechar. Use uma branch do repositório se tiver acesso de escrita, ou um fork.

## Objetivo e entrega

**Entrega final:** 28/02/2027. O pacote deve conter especificação v1, modelo de referência reutilizável pelo firmware, RTL parametrizável, regressão reproduzível, assertions/cobertura e relatórios DFT/PHY compatíveis com os recursos do CI Expert.

O MVP é a coleta endereçada multi-nó. O chip único integrando conversores e concentrador é evolução futura da empresa parceira.

## Perfis funcionais

| Perfil | Nó representa | Máximo | Payload por nó |
|---|---|---:|---:|
| A — hardware atual | Uma placa com dois ADS1299 | 4 nós × 16 canais = 64 | 18 × 24 bits (16 canais + 2 status) |
| B — arquitetura futura | Um ADS1299 | 8 nós × 8 canais = 64 | 9 × 24 bits (8 canais + 1 status) |

Parâmetros de partida: 24 bits por canal; 8 ou 16 canais por nó; até 64 canais; taxa configurável, inicialmente 500 amostras/s (janela de 2 ms). O clock comum informado para o hardware atual é 2,048 MHz. **Não assumir que é a taxa serial.**

## Requisitos que não podem ser cortados

- Consulta endereçada de múltiplos nós e agregação de até 64 canais.
- Palavra(s) auxiliar(es), status do ADS1299 e associação correta com canais.
- Contador de amostras para continuidade, lacunas, duplicidade, reordenação e rollover.
- CRC em cada quadro e rejeição antes da aceitação dos dados.
- Versionamento explícito do formato.
- Timeout, retry conforme orçamento e sinalização explícita de nó ausente/conjunto incompleto.
- Snapshot estável entre captura comum e leitura serial; overrun nunca silencioso.
- Pior caso, incluindo ao menos uma releitura conforme política definida, dentro da janela de referência acordada.
- Metadados separados do fluxo contínuo e sempre subordinados à coleta de EEG.

## Fora do MVP

Daisy-chain/forwarding, descoberta automática, endereço dinâmico, topologias adicionais, escrita/configuração avançada, telemetria completa, FIFO multi-amostra/SRAM, PLL, clock interno, CDC/múltiplos domínios, AFE/ADC analógico, transceptor físico, energy harvester, bandgap, amplificadores/filtros, pads/ESD, fabricação e declaração de signoff/GDS fabricável sem fluxo habilitado.

## Equipe e ownership

| Pessoa | Trilha | Responsabilidade |
|---|---|---|
| Giulio Henrique de Andrade Pasini | PHY / coordenação | Coordenação, arquitetura, timing budget, SDC/ambiente, síntese e fluxo físico disponível. Líder do grupo. |
| Noboru Luiz Watanabe Monteiro | RTL — concentrador | Escalonador, RX/parser, endereços/versão, CRC check, contador/continuidade, timeout/retry, agregação e flags. |
| Natália Araújo dos Santos | RTL — endpoint | Captura/snapshot, canais/auxiliares, contador, CRC de resposta, TX serial e metadados mínimos. |
| Matheus Alves da Silva | VER | Modelo independente, encoder/decoder, scoreboard, assertions, regressão e cobertura. |
| Janara Hellen Marques da Silva | DFT | Plano de scan, reset/test mode, ATPG, cobertura de falhas e limitações. |

**Integração RTL:** Noboru + Natália — pacote comum, parâmetros, formato do quadro, interfaces, integração nó–concentrador, revisão cruzada e síntese inicial.

## Estrutura do repositório

```text
rtl/                 RTL sintetizável (endpoint, concentrador, common)
verification/        testbenches, assertions, regressão e cobertura
reference-model/     modelo de referência portátil C/C++ para firmware
sim/                 scripts e configurações de simulação
synth/               scripts/resultados de síntese
constraints/         SDC e restrições (quando definidos)
dft/                 plano de testabilidade, scan/ATPG e relatórios
physical/            fluxo PHY/implementação física e relatórios
firmware/            integração/exemplos de uso do modelo
docs/                 especificação, arquitetura, decisões, planos e atas
scripts/              automação local/CI
```

## Estado do desenvolvimento

O repositório começa como **bootstrap**: documentação e contratos primeiro, sem inventar larguras de campos, polinômio CRC, pinagem/topologia elétrica, framing serial ou handshakes ainda não aprovados. As decisões estão rastreadas em [`docs/spec/DECISIONS.md`](docs/spec/DECISIONS.md).

## Fluxo de trabalho

1. Escolher uma issue do GitHub e alinhar a responsabilidade com a trilha.
2. Criar branch `feat/<issue>-<slug>`, `fix/...`, `docs/...` ou `test/...`.
3. Implementar com teste correspondente; não misturar responsabilidades independentes.
4. Abrir PR vinculada à issue (`Closes #N`), incluir como validar e evidências.
5. Após o CI passar, qualquer colaborador com acesso de escrita pode integrar a PR em `main` sem aprovação obrigatória.

Ver [`CONTRIBUTING.md`](CONTRIBUTING.md), [`docs/ROADMAP.md`](docs/ROADMAP.md), [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md) e [`docs/TEAM.md`](docs/TEAM.md).

## Primeiro passo local

Veja [`docs/SETUP.md`](docs/SETUP.md) para os comandos de Arch Linux, ferramentas recomendadas e abertura no VS Code/Codex.
