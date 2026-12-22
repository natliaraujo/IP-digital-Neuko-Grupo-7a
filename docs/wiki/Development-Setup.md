# Setup e contribuição

## Arch Linux

```bash
sudo pacman -Syu
sudo pacman -S --needed git base-devel gcc cmake make python python-pip python-pytest python-pyyaml
```

Ferramentas HDL a confirmar com o ambiente CI Expert: Icarus Verilog, Verilator, Yosys e GTKWave.

## Fluxo Git

Branch `feat/<issue>-<slug>`, `fix/...`, `test/...` ou `docs/...`. Commits Conventional Commits. PR deve referenciar issue, explicar validação e atualizar documentação quando o contrato mudar.

## Codex

Abrir a raiz do repositório no VS Code. Ler `AGENTS.md` e a especificação antes de editar. Trabalhar em uma issue por vez. Não codificar parâmetros pendentes como se fossem definitivos.
