# Interfaces RTL

## Entrada e endpoint

A fonte externa apresenta palavras de 24 bits coerentes no evento comum. Cada nó aceita somente o endereço configurado, registra a entrada num snapshot único e mantém sequência, canais, auxiliares e flags na mesma janela. Uma leitura de EEG pode ser repetida até o próximo evento; metadados ficam em um comando separado.

Quando chega uma captura enquanto a amostra anterior válida ainda está pendente, o nó sinaliza overrun. Um quadro interrompido deve terminar antes de o snapshot mudar. A borda coincidente com o último bit tem uma regra explícita de prioridade na [proposta de contrato](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/blob/main/docs/spec/PROTOCOL-DRAFT.md).

## Concentrador

O agendador percorre endereços estáticos em slots limitados e pede ao emissor que serialize cada consulta. A agenda usa eventos de aceitação e fim de TX; o emissor recebe endereço e comando e pode ser verificado por vetores próprios. O parser verifica formato, versão, endereço, CRC e continuidade antes de aceitar os dados. A agregação publica validade por nó, sequência, status por conversor e flags. Um timeout deixa o nó ou o conjunto observavelmente incompleto. O concentrador consulta metadados apenas no saldo temporal depois da coleta.

## Integração

Use um clock síncrono comum e `link_ce` como enable. A separação entre portas públicas e sinais internos, a ordem de bits e os limites de resposta são revisados em conjunto por Natália e Noboru. O enlace simulado deve provar que só o nó endereçado responde. Os [perfis](Hardware-Profiles.md) e os [cenários de aceite](Acceptance-Criteria.md) orientam os testes das duas instâncias.
