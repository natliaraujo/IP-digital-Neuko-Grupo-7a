# Cenários de aceite do MVP

Os cenários são fonte para vetores, testes e assertions. Cada issue funcional inclui o recorte de verificação da própria entrega. O modelo interpreta a especificação de forma independente e o scoreboard compara os resultados observáveis, incluindo flags.

| Cenário | Estímulo | Resultado observável | Requisitos |
|---|---|---|---|
| B01 — Coleta nominal | Gerar valores distintos por nó, canal e conversor em A e B. | Todos os nós ativos contribuem uma vez, até 64 canais; cada status corresponde a seus oito canais. | RF-01, RF-02, RF-07, RF-11 |
| B02 — Integridade e versão | Corromper CRC de consulta/resposta e enviar versão, endereço, tipo ou comprimento inválido. | Só quadros íntegros e compatíveis são aceitos; resposta defeituosa ou ausente deixa causa explícita no concentrador. | RF-01, RF-05, RF-08 |
| B03 — Retry | Corromper a primeira resposta e fornecer uma releitura íntegra antes do prazo. | O nó retorna a mesma sequência e os mesmos dados da janela, é agregado uma vez e o erro inicial fica registrado. | RF-04, RF-05, RF-06 |
| B04 — Timeout e recuperação insuficiente | Remover um nó, truncar uma resposta e forçar mais erros do que a política pode recuperar. | Scheduler avança dentro da janela, expiração encerra cada slot, dados ausentes são explicitados e nenhuma amostra antiga completa o conjunto. | RF-06, RF-11 |
| B05 — Sequência e reset | Exercitar máximo→zero, lacuna, repetição, resposta atrasada e reset comum ou isolado. | Rollover natural permanece contínuo; perda, duplicidade e divergência são observadas; quadro tardio fica fora da janela de destino. | RF-04, RF-10 |
| B06 — Snapshot | Capturar dados, alterá-los entre leituras e forçar nova captura antes e na borda de conclusão da resposta. | O quadro usa um único conjunto coerente, a releitura usa o snapshot da janela e o overrun é explícito quando a leitura anterior ainda estava pendente. | RF-04, RF-07, RF-10 |
| B07 — Metadados | Solicitar com folga, sem folga e durante recuperação de EEG. | Só ocorre após o término da coleta e com orçamento suficiente. O próximo evento e o EEG preservam prioridade. | RF-06, RF-09 |
| B08 — Prazo | Medir ambos os perfis e as duas taxas da configuração escolhida, com todos os nós e retry. | Relatório reproduzível com ciclos por slot, reserva, timeout e folga; a janela acordada fecha com a recuperação prevista. | RF-03, RF-06, RF-10 |
| B09 — Entrada inválida | Disparar evento comum com dados locais inválidos após coleta nominal. | A sequência avança; o nó sinaliza entrada inválida; o agregador não aceita dados antigos ou zerados como EEG válido. | RF-04, RF-07, RF-11 |

## Evidência de contribuição

Registre comando, ferramenta/versão, perfil, taxa, cenário e resultado no PR. Para alterações temporais, inclua a medida em ciclos ou a forma de reproduzi-la. Para alterações de contrato, inclua a decisão correspondente e um vetor independente. Use amostras sintéticas nos exemplos e mantenha o mapa de cobertura atualizado à medida que os testes entrarem.
