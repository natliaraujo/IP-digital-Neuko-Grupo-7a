# Ambiente de desenvolvimento

## Preparação

Em Arch Linux, instale Git, compilador C/C++, Python e simuladores conforme a trilha. As ferramentas sugeridas para RTL são Icarus Verilog ou Verilator para simular, GTKWave para analisar formas de onda e Yosys para síntese exploratória. PDK, bibliotecas e licenças do curso pertencem ao ambiente de DFT/PHY.

```bash
git clone https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a.git
cd IP-digital-Neuko-Grupo-7a
git status --short
python3 --version
gcc --version
iverilog -V
```

Para enviar uma contribuição, clone seu fork e siga [Como contribuir](Contributing.md). A [issue #2](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/issues/2) acompanha a padronização dos comandos de lint, simulação e modelo. A [página de Actions](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/actions) mostra as checagens já configuradas.

## Onde trabalhar

| Trilha | Diretório |
|---|---|
| RTL de nó, concentrador e tipos comuns | `rtl/endpoint/`, `rtl/concentrator/`, `rtl/common/` |
| Modelo portátil e verificação | `reference-model/`, `verification/`, `sim/` |
| Testabilidade, síntese e temporização | `dft/`, `synth/`, `constraints/`, `physical/` |
| Especificação, decisões e guias | `docs/spec/`, `docs/wiki/` |

[Instruções completas de setup](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/blob/main/docs/SETUP.md) · [Equipe e revisores](Team.md)
