# Requisitos funcionais do MVP

Valores de partida não são parâmetros homologados até aprovação na reunião de requisitos.

| ID | Requisito | Critério verificável |
|---|---|---|---|
| RF-01 | Múltiplos nós endereçáveis | Concentrador consulta/identifica nós; perfis 4×16 e 8×8 parametrizáveis. |
| RF-02 | Dados por canal | 24 bits iniciais; 8 ou 16 canais por nó. |
| RF-03 | Taxa configurável | 500 SPS inicial, não exclusiva; ao menos outra taxa acordada. |
| RF-04 | Contador de amostras | Detecta continuidade, lacuna, duplicidade e ordenação inválida. |
| RF-05 | Integridade | Todo quadro de nó tem CRC; validar antes de aceitar dados. |
| RF-06 | Releitura | Retry dentro da janela quando política/orçamento permitirem. |
| RF-07 | Palavras auxiliares | Quantidade parametrizável; status ADS1299 de 24 bits por conversor; flags adicionais da placa. |
| RF-08 | Versionamento | Versão no cabeçalho; rejeitar versão não suportada. |
| RF-09 | Metadados | Comando separado após aquisição, sem atrasar EEG. |
| RF-10 | Sincronismo | Domínio comum no MVP; clock comum atual 2,048 MHz; sem CDC. |
| RF-11 | Concentrador | Agrega até 64 canais e mantém status/flags de integridade. |

## Critérios transversais de aceite

- Nenhuma perda, lacuna, duplicidade, timeout ou erro de nó fica silencioso.
- CRC inválido não é aceito como amostra; tentar releitura se permitido.
- Erro persistente marca nó/conjunto inválido ou incompleto; não reutilizar silenciosamente amostra anterior.
- Amostra nova antes da leitura anterior gera overrun explícito.
- Regressão funcional reproduzível, assertions/cobertura conforme ferramentas.
- Pior caso, incluindo margem de retry acordada, cabe na janela temporal acordada.
- Metadados somente usam saldo temporal comprovado.
