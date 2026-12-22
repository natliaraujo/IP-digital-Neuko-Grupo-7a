# Branches e pull requests

## Começar de uma issue

Confirme o recorte, seus critérios e as entradas de que ele depende. Indique na issue onde pretende trabalhar. Combine antecipadamente a revisão de interfaces comuns com Natália e Noboru e o impacto em vetores e modelo com Matheus.

Colaboradores com acesso de escrita podem abrir uma branch no próprio repositório. Para contribuir pelo fluxo público, faça um fork, clone o fork e registre o upstream. O exemplo abaixo usa a issue de vetores.

```bash
git clone https://github.com/SEU-USUARIO/IP-digital-Neuko-Grupo-7a.git
cd IP-digital-Neuko-Grupo-7a
git remote add upstream https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a.git
git fetch upstream
git switch -c test/24-vetores-iniciais upstream/main
```

Use `feat/<issue>-<slug>`, `fix/<issue>-<slug>`, `test/<issue>-<slug>` ou `docs/<issue>-<slug>`. Se a branch ficou atrás da principal, atualize a base com as mudanças do upstream e rode novamente o cenário exercitado.

## Enviar para revisão

Abra a PR para `natliaraujo/IP-digital-Neuko-Grupo-7a:main`. Inclua o objetivo, a relação com a issue, as decisões afetadas e a evidência reproduzível. Use `Closes #N` se a PR satisfizer todos os critérios daquela issue. Use `Refs #N` para entregas parciais ou cruzadas. Para uma PR com mudança de comportamento, informe comando, perfil, taxa, estímulo e resultado.

Qualquer colaborador com acesso de escrita pode fazer o merge após o CI obrigatório passar. A revisão humana é opcional. Depois da integração, confirme a evidência no cartão e revise as dependências que foram liberadas. Se a PR cobre somente uma subissue, o cartão de aceite permanece aberto até a demonstração integrada.
