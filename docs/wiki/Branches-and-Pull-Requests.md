# Branches e pull requests

## Começar de uma issue

Confirme o recorte, seus critérios e as entradas de que ele depende. Indique na issue onde pretende trabalhar. Combine antecipadamente a revisão de interfaces comuns com Natália e Noboru e o impacto em vetores e modelo com Matheus.

Faça um fork, clone seu fork e registre o upstream. Um exemplo para a issue de vetores é mostrado abaixo.

```bash
git clone https://github.com/SEU-USUARIO/Neuko.git
cd Neuko
git remote add upstream https://github.com/natliaraujo/Neuko.git
git fetch upstream
git switch -c test/24-vetores-iniciais upstream/main
```

Use `feat/<issue>-<slug>`, `fix/<issue>-<slug>`, `test/<issue>-<slug>` ou `docs/<issue>-<slug>`. Se a branch ficou atrás da principal, atualize a base com as mudanças do upstream e rode novamente o cenário exercitado.

## Enviar para revisão

Abra a PR para `natliaraujo/Neuko:main`. Inclua o objetivo, a relação com a issue, as decisões afetadas e a evidência reproduzível. Use `Closes #N` se a PR satisfizer todos os critérios daquela issue. Use `Refs #N` para entregas parciais ou cruzadas. Para uma PR com mudança de comportamento, informe comando, perfil, taxa, estímulo e resultado.

O merge de contribuições segue a proteção da `main`, com CI e revisão. Depois da integração, confirme a evidência no cartão e revise as dependências que foram liberadas. Se a PR cobre somente uma subissue, o cartão de aceite permanece aberto até a demonstração integrada.
