# Wiki do Neuko

O Neuko é um IP digital de aquisição serial endereçável de EEG para até 64 canais, desenvolvido no CI Expert 2026/2027. O pacote final inclui a especificação do protocolo, o modelo de referência aplicável ao firmware, RTL, regressão e evidências do fluxo acadêmico disponível. A entrega está prevista para **28 de fevereiro de 2027**.

## Por onde começar

1. Prepare o [ambiente de desenvolvimento](Development-Setup.md).
2. Leia a [arquitetura](Architecture.md), os [perfis](Hardware-Profiles.md) e as [decisões](Protocol-Decisions.md) que afetam sua trilha.
3. Escolha uma [issue](https://github.com/natliaraujo/Neuko/issues) pronta no [Kanban](https://github.com/users/natliaraujo/projects/1) e siga o [fluxo de contribuição](Contributing.md).
4. Valide a entrega pelos [cenários e critérios de aceite](Acceptance-Criteria.md).

## Onde encontrar cada informação

| Informação | Referência |
|---|---|
| Escopo, sinais, ciclos e fronteira do IP | [Arquitetura](Architecture.md) e [contrato em revisão](https://github.com/natliaraujo/Neuko/blob/main/docs/spec/PROTOCOL-DRAFT.md) |
| Captura, serialização, validação e agregação | [Interfaces RTL](RTL-Interfaces.md) |
| Modelo portátil, testes e assertions | [Verificação e modelo](Verification.md) |
| Orçamento, reset, scan e evidências de implementação | [Temporização e DFT](Timing-and-DFT.md) |
| Responsabilidades, critérios e entregas | [Equipe](Team.md), [requisitos](Requirements.md) e [Roadmap](Roadmap.md) |

Os textos da Wiki são revisados no repositório, sob `docs/wiki/`. Atualize a fonte junto com o contrato, comportamento ou comando que mudou. As decisões aprovadas são registradas em [DECISIONS.md](https://github.com/natliaraujo/Neuko/blob/main/docs/spec/DECISIONS.md).
