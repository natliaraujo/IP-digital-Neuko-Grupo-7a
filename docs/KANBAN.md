# Kanban e planejamento

As visões de [Kanban](https://github.com/users/natliaraujo/projects/1/views/1), [linha do tempo](https://github.com/users/natliaraujo/projects/1/views/2), [aceites](https://github.com/users/natliaraujo/projects/1/views/3), [prontas](https://github.com/users/natliaraujo/projects/1/views/4), [em andamento](https://github.com/users/natliaraujo/projects/1/views/5) e [bloqueios](https://github.com/users/natliaraujo/projects/1/views/6) compartilham os mesmos cartões. Os [milestones](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/milestones) organizam os incrementos. As datas dos cartões mostram a janela de trabalho pretendida dentro do marco.

| Status | Uso |
|---|---|
| Backlog | Trabalho identificado que ainda depende de refinamento. |
| Ready | O recorte pode começar com as entradas que já existem. Priorize P0 no incremento atual. |
| In Progress | Uma pessoa conduz a execução. Limite sugerido de uma issue principal por pessoa, mais uma revisão em paralelo. |
| In Review | PR ou evidência em revisão, com passos de reprodução. |
| Blocked | Falta um pré-requisito obrigatório ou uma subissue para validar o aceite. Use a relação nativa ou a lista de subissues como referência. |
| Done | A demonstração do cartão passou e o artefato pode ser reproduzido a partir da evidência vinculada na issue ou na PR. |

## Papéis dos cartões

**Execução** entrega um artefato ou comportamento testável. **Aceite** executa o percurso integrado e reúne a evidência. **Acompanhamento** consolida decisões ou subissues de uma frente de trabalho. Vincule a PR ao menor recorte que ela entrega. Registre no cartão de aceite a execução do conjunto, reaproveitando os testes já feitos nas subissues.

## Atualização diária

1. Escolha um cartão Ready do incremento em curso e confirme a entrada que ele consome.
2. Anote em **Coordenação em paralelo** a interface provisória, o stub ou o vetor que deixa a tarefa avançar.
3. Ao encerrar um pré-requisito, revise as issues que ele bloqueava. Passe cada uma a Ready quando tiver as entradas indispensáveis.
4. Vincule a PR, registre como reproduzir e atualize o status. Feche o cartão após comprovar os critérios.

[Roadmap](ROADMAP.md) · [Guia de issues](wiki/Issues-and-Dependencies.md) · [Equipe](TEAM.md)
