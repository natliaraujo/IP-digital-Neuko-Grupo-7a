# Verificação e modelo de referência

O modelo portátil representa o protocolo a partir dos documentos aprovados. Ele recebe e produz bytes, valida a estrutura e devolve erros tipados. Vetores publicados permitem comparar encoder e decoder entre firmware, modelo e RTL. O código do modelo e os resultados esperados são independentes da implementação HDL.

## Camadas de teste

1. **Vetores de codec** cobrem ambos os perfis, ordem de bits e bytes, CRC, versão, comprimento e auxiliares.
2. **Testes isolados de RTL** cobrem captura, retenção, reset, rollover, arbitragem de TX e os casos de fronteira em que dois eventos compartilham a mesma borda.
3. **Regressão multi-nó** usa estímulo distinto por endereço, canal, conversor e janela. O scoreboard compara dados, status, sequência e diagnóstico. Injete CRC inválido, timeout, nó ausente, duplicidade, lacuna e overrun.
4. **Orçamento temporal** mede início e término de cada slot, uma releitura, validação, janela total e saldo para metadados.
5. **Assertions** verificam snapshot estável durante quadro ativo, resposta somente ao endereço selecionado, rejeição antes de agregar e publicação de ausência ao final da janela.

Para contribuir, cite o [cenário B01–B09](https://github.com/natliaraujo/IP-digital-Neuko-Grupo-7a/blob/main/docs/spec/BEHAVIOR.md), o comando e a versão da ferramenta. Use entradas sintéticas e inclua o perfil, a taxa e o resultado observado na PR.
