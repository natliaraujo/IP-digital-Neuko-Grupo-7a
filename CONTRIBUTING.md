# Contribuição

## Branches

- `feat/<issue>-<slug>` — funcionalidade.
- `fix/<issue>-<slug>` — correção.
- `test/<issue>-<slug>` — testes.
- `docs/<issue>-<slug>` — documentação.

## Commits

Usar Conventional Commits: `feat(rtl): ...`, `fix(endpoint): ...`, `test(protocol): ...`, `docs(spec): ...`, `ci: ...`.

## Pull requests

Toda PR deve:
- referenciar issue (`Closes #N` quando aplicável);
- explicar escopo e decisões assumidas;
- listar como testar e resultados observados;
- incluir testes/assertions adequados;
- atualizar documentação/decisões se o contrato mudou;
- receber revisão de outro integrante da trilha ou da integração.

## Regras técnicas

- Não inventar larguras, CRC, baud rate, framing ou handshakes enquanto decisões estiverem pendentes.
- Não usar o mesmo código RTL como modelo de referência independente.
- Erro de aquisição nunca pode ser silencioso.
- Não introduzir clocks gerados, PLL, CDC ou FIFO multi-amostra no MVP sem aprovação formal de mudança de escopo.
- Não declarar signoff/fabricação sem ferramentas, PDK e evidência correspondentes.
