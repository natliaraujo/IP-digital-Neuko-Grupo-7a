# Ambiente local — Arch Linux

## Pacotes gerais

```bash
sudo pacman -Syu
sudo pacman -S --needed git base-devel gcc cmake make python python-pip python-pytest python-pyyaml
```

Ferramentas HDL sugeridas (instalar somente as que serão usadas; disponibilidade pode variar nos repositórios/AUR):

```bash
sudo pacman -S --needed iverilog verilator yosys gtkwave
```

Se algum pacote não existir no repositório habilitado, consultar `pacman -Ss <pacote>` e depois AUR (`yay -Ss <pacote>`). Não instalar simuladores alternativos sem combinar a versão com a equipe/CI Expert.

## Clonar e abrir no VS Code

A pasta padrão indicada para este projeto:

```bash
mkdir -p ~/Projetos
cd ~/Projetos
git clone https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a.git
cd IP-digital-Neuko-Grupo-7a
code .
```

Para contribuir, crie uma branch se tiver acesso de escrita ou use um fork. O [guia de contribuição](../CONTRIBUTING.md) descreve os dois fluxos.

## Verificação inicial

```bash
cd ~/Projetos/IP-digital-Neuko-Grupo-7a
git status --short
find . -maxdepth 3 -type f | sort
```

A [checagem do GitHub](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/actions) cobre a presença dos documentos e valida a sintaxe do script de publicação da Wiki. A [issue de ambiente](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/issues/2) acompanha os comandos de lint, simulação e modelo que virão com os primeiros alvos compiláveis.

## Codex no VS Code

1. Abra a pasta raiz do repositório no VS Code (`code .`).
2. Instale/abra a extensão oficial Codex disponível no Marketplace da sua instalação; autentique com a conta autorizada.
3. Primeiro peça ao agente para ler `AGENTS.md`, `README.md`, `docs/ARCHITECTURE.md`, `docs/spec/REQUIREMENTS.md` e `docs/spec/DECISIONS.md`.
4. Peça para trabalhar em uma issue/branch específica, não para implementar o projeto inteiro de uma vez.
5. Revise diffs, execute testes localmente e abra PR. Não aceite implementação de decisões ainda pendentes.

Se usar Codex CLI, confirme a instalação/documentação atual. Execute-o em um terminal interativo dentro da raiz do projeto; não o invoque a partir de processo sem TTY.
