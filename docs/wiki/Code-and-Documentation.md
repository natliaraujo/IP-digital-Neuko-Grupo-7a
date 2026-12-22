# Padrões de código e documentação

## RTL e interfaces

- Preserve os perfis A e B e a ordem lógica de canais e status do conversor. Verifique combinações inválidas na fronteira pertinente.
- Mantenha um domínio síncrono, reset conhecido e `link_ce` como enable. Use um snapshot corrente no endpoint e mantenha seus dados coerentes durante o quadro.
- Dê significado observável a validade, conclusão de TX e rejeição no concentrador. Dado antigo, CRC incorreto e sequência inválida não preenchem uma posição de janela.
- Separe a semântica de campo e protocolo da lógica de captura, do agendamento e da agregação. Compartilhe as definições de HDL revisadas em `rtl/common/`; mantenha o modelo de referência independente dessa implementação.

## Organização e revisão

Descreva perto da interface a borda, o significado de validade, o comportamento em reset e os parâmetros. Use stubs para verificar o resultado de um bloco antes que o vizinho esteja pronto. Para mudanças de framing, configuração comum ou handshake, alinhe a interface com os responsáveis pelo RTL e registre na PR o efeito sobre o decoder independente.

Atualize [DECISIONS.md](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/blob/main/docs/spec/DECISIONS.md) quando uma hipótese virar decisão aprovada. Use [ARCHITECTURE.md](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/blob/main/docs/ARCHITECTURE.md) para fronteiras e [BEHAVIOR.md](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/blob/main/docs/spec/BEHAVIOR.md) para resultados observáveis. Mantenha nesta Wiki o percurso de contribuição e os links para as fontes versionadas.
