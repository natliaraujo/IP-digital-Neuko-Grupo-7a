# Convenções de commits

Use Conventional Commits, no formato `tipo(escopo): resumo`. Mantenha um objetivo coerente por commit e escreva o resumo no imperativo. Coloque contexto e a referência à issue no corpo ou na PR quando forem necessários para a revisão.

| Tipo | Quando usar | Exemplo |
|---|---|---|
| `feat` | Entrega um comportamento funcional. | `feat(endpoint): registrar snapshot no evento comum` |
| `fix` | Corrige um comportamento confirmado. | `fix(concentrador): descartar resposta fora do slot` |
| `test` | Acrescenta ou corrige verificação de um cenário. | `test(protocol): cobrir CRC inválido na consulta` |
| `docs` | Atualiza guias, contratos e decisões. | `docs(spec): registrar a regra de captura` |
| `ci` | Atualiza um alvo ou fluxo da integração contínua. | `ci(sim): executar o teste do perfil B` |

Evite misturar formatação não relacionada com mudança funcional. Separe uma revisão de contrato de refatorações independentes e cite a decisão quando o commit depende de um fechamento em D01–D11.
