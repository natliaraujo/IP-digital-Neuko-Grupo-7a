# Kanban do projeto

Criar um GitHub Project vinculado ao repositório com layout **Board** e campos:

- **Status:** Backlog, Ready, In progress, In review, Blocked, Done.
- **Priority:** P0 (bloqueia arquitetura/entrega), P1 (MVP), P2 (desejável), P3 (futuro).
- **Track:** RTL-Endpoint, RTL-Concentrator, VER, DFT, PHY, Reference Model, Docs/Integration.
- **Iteration:** W0 (21/12–03/01), W1 (04–17/01), W2 (18–31/01), W3 (01–14/02), W4 (15–28/02).
- **Target date:** data limite do cartão.

## Regras de fluxo

- Backlog: ainda sem refinamento.
- Ready: requisitos, dependências, aceite e responsável definidos.
- In progress: no máximo 1–2 issues ativas por pessoa.
- In review: PR aberta e CI executado.
- Blocked: dependência externa/decisão em aberto explicitada no comentário.
- Done: PR integrada, testes e documentação atualizados.

## Visões salvas sugeridas

1. **MVP / P0-P1:** tudo que é necessário para 28/02.
2. **Por trilha:** agrupar por Track.
3. **Bloqueios:** Status = Blocked.
4. **Roadmap:** timeline usando Target date/Iteration.
5. **Minhas tarefas:** assignee = @me.

## Issues-semente

As issues de criação do repositório ficam no backlog. Use as issues #1–#9 (ou os números atribuídos pelo GitHub) para governança e especificação; depois crie os módulos seguindo as issues de trilha. `docs/ISSUES_BACKLOG.md` contém títulos, descrição e aceite para abrir.
