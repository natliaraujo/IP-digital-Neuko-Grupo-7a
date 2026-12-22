# Requisitos funcionais

Ver também `docs/spec/REQUIREMENTS.md` no repositório.

| ID | Requisito | Regra principal |
|---|---|---|
| RF-01 | Múltiplos nós endereçáveis | Consultar e identificar todos os nós configurados nos dois perfis. |
| RF-02 | Dados por canal | 24 bits iniciais; 8 ou 16 canais por nó. |
| RF-03 | Taxa configurável | 500 SPS inicial, não exclusiva. |
| RF-04 | Contador | Detectar continuidade, lacuna, duplicidade e ordenação inválida. |
| RF-05 | Integridade | CRC em cada quadro; validar antes de aceitar dados. |
| RF-06 | Releitura | Repetir leitura quando política e budget permitirem. |
| RF-07 | Auxiliares | Quantidade configurável; status ADS1299 de 24 bits por conversor. |
| RF-08 | Versionamento | Rejeitar versões não suportadas. |
| RF-09 | Metadados | Comando separado após a coleta. |
| RF-10 | Sincronismo | Um domínio de clock comum, sem CDC no MVP. |
| RF-11 | Concentrador | Agregar até 64 canais com status e integridade. |

Falha de CRC persistente, timeout, nó ausente, lacuna, duplicidade e overrun devem ser visíveis. Não substituir dados inválidos pela amostra anterior sem indicação explícita.
