# Perfis de hardware

| Perfil | Nó representa | Configuração | Payload por nó |
|---|---|---|---|
| A — atual | placa com dois ADS1299 | até 4 × 16 canais = 64 | 18 palavras de 24 bits (16 canais + 2 status) |
| B — futuro | um ADS1299 | até 8 × 8 canais = 64 | 9 palavras de 24 bits (8 canais + 1 status) |

Perfil A é a proposta de referência para firmware/síntese, sujeita à confirmação com a empresa parceira. Perfil B deve permanecer parametrizável e coberto pelo modelo/testes.

Parâmetros de partida: 24 bits por canal, 8 ou 16 canais por nó, máximo de 64 canais, 500 amostras/s como referência inicial. A taxa de amostragem deve ser configurável.
