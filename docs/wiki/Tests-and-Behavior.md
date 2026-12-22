# Testes e comportamento

Descreva o caso em três partes: **Dado** o estado inicial, **quando** ocorrer o estímulo, **então** observe o resultado na interface. Use os cenários [B01–B09](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/blob/main/docs/spec/BEHAVIOR.md) como referência e mantenha no testbench os detalhes de clocks, fixtures ou de execução.

| Camada | Exemplo de evidência |
|---|---|
| Vetor de protocolo | Bytes de entrada e resposta, perfil, comprimento e causa esperada de rejeição. |
| Teste de bloco | Snapshot repetido dentro da janela, avanço de sequência ou saída de parser após um quadro truncado. Pode usar as fronteiras vizinhas simuladas. |
| Integração de um nó | Um endpoint HDL envia uma resposta que o parser real recebe e valida sem tradução de bits pelo testbench. |
| Entrega ponta a ponta | Todos os nós ativos de A ou B contribuem na janela esperada, com canais e status corretos. Um erro injetado produz diagnóstico sem reaproveitar amostra antiga. |
| Temporização | A duração da coleta, timeout e releitura em ciclos de clock comum e os enables do enlace para interpretar a taxa serial. |

Antes de fechar a issue, execute a demonstração nela descrita. Na PR, indique a versão da ferramenta, comando, perfil, taxa, estímulo, cenário e resultado. Vincule a evidência, como comparação de bytes, saída do scoreboard, mapa de validade ou relatório em ciclos. Quando o recorte precisar de apoios, indique qual interface foi simulada e no cartão de integração onde será exercitada de ponta a ponta. Consulte a [estratégia técnica de verificação](Verification.md) para o papel do modelo, scoreboard e assertions.
