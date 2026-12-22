# Organização e publicação da Wiki

A [Wiki pública](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/wiki) é a porta de entrada para ambiente, contribuição, arquitetura, comportamento, verificação, DFT e planejamento. Sua fonte editável fica em [docs/wiki/](wiki/Home.md). O contrato, requisitos, decisões e cenários são versionados em `docs/spec/`. Os guias de [contribuição](wiki/Contributing.md), [issues e dependências](wiki/Issues-and-Dependencies.md) e [testes por comportamento](wiki/Tests-and-Behavior.md) conectam essas fontes ao trabalho diário.

## Como atualizar

1. Edite as fontes em `docs/wiki/` e atualize a barra lateral `_Sidebar.md` se adicionar uma página. Use links relativos com `.md` entre páginas e URLs para documentos do repositório.
2. Abra a PR com as alterações de documentação junto do recorte correspondente. Depois de integrar na `main`, um mantenedor pode publicar a partir de uma cópia atualizada do repositório.
3. Execute `bash scripts/publish-wiki.sh` na raiz. O script publica as páginas revisadas em `HEAD` de `main`, converte links de navegação para o formato da Wiki e preserva o histórico Git da Wiki.

O GitHub precisa de uma página inicial já publicada para disponibilizar o remoto da Wiki. Se houver páginas antigas mantidas diretamente na interface, revise possíveis renomeações e remoções no clone da Wiki.
