# Backlog do IP digital - Neuko - Grupo 7a

As [issues públicas](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/issues) registram os recortes, seus resultados verificáveis e as dependências reais. Cada cartão pertence a um [milestone](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/milestones), e o [GitHub Project](https://github.com/users/natliaraujo/projects/1) mantém prioridade, trilha, papel, datas e status.

## Que trabalho escolher

| Fila | Trabalho |
|---|---|
| [Issues prontas](https://github.com/users/natliaraujo/projects/1/views/4) | Recortes sem pré-requisito crítico pendente. Comece pelos P0 do incremento em curso. |
| [Aceite](https://github.com/users/natliaraujo/projects/1/views/3) | Cartões de demonstração funcional, regressão integrada e entrega, com critérios ponta a ponta. |
| [Bloqueios](https://github.com/users/natliaraujo/projects/1/views/6) | Tarefas à espera de um artefato, interface ou evidência, e aceites com subissues abertas. |
| [Endpoint](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/issues?q=is%3Aissue%20is%3Aopen%20label%3Aendpoint) e [concentrador](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/issues?q=is%3Aissue%20is%3Aopen%20label%3Aconcentrador) | Snapshot, troca serial, agenda, validação, agregação e recuperação. |
| [Verificação](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/issues?q=is%3Aissue%20is%3Aopen%20label%3Averification), [DFT](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/issues?q=is%3Aissue%20is%3Aopen%20label%3Adft) e [PHY](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/issues?q=is%3Aissue%20is%3Aopen%20label%3Aphy) | Vetores, modelo, regressão, requisitos de testabilidade, orçamento e evidências acadêmicas. |

## O que fechar significa

A seção **Demonstração de fechamento** de cada issue descreve o teste ou percurso, e a evidência indica o artefato verificável que fica disponível. Para uma tarefa de RTL, isso pode ser um bloco executado com estímulos sintéticos e saída conferida. Para integração, é uma troca real de quadros ou uma janela agregada. Para documentação e temporização, é uma tabela, vetor ou cálculo que outra pessoa consegue refazer.

Use a issue para localizar a execução na PR e o [roadmap](ROADMAP.md) para identificar o próximo incremento que consome o resultado.

## Como rotular

- Use `feature`, `documentation`, `architecture`, `environment`, `development`, `ci-cd`, `automation` ou `quality` para caracterizar o trabalho.
- Use `endpoint`, `concentrador`, `protocol`, `integration`, `verification`, `firmware`, `timing`, `phy` e `dft` para indicar a área pertinente.
- Use `mvp` para compromissos da primeira entrega e `good first issue` quando a tarefa tem artefato pequeno, instruções e conferência acessíveis.
- Use o Project para prioridade, status e planejamento do cartão. As labels ajudam a descobrir assuntos na lista de issues.

## Dependência e hierarquia

O bloqueio nativo representa uma entrega indispensável. Uma subissue registra um recorte de uma entrega maior. Relações de coordenação permitem começar em paralelo usando stubs, dados sintéticos ou vetores. Um cartão de aceite fecha quando todos os componentes exigidos estiverem disponíveis e o percurso integrado tiver evidência. Veja exemplos no [guia de issues da Wiki](wiki/Issues-and-Dependencies.md) e no [roadmap](ROADMAP.md).
