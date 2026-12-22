# Backlog inicial de issues GitHub

As numerações abaixo são identificadores de planejamento, não números já existentes no GitHub. O GitHub atribuirá os números reais ao criar issues.

## Governança e especificação

### [P0] Definir D01–D11 e congelar especificação v1
**Track:** Docs/Integration · **Responsáveis:** Giulio + Noboru + Natália; validação com Vinícius/Pâmela/Daniel.
- [ ] Resolver perfil de referência (D01).
- [ ] Resolver topologia, clock e `link_ce` (D02).
- [ ] Congelar formato/campos/ordem (D03).
- [ ] Congelar contador/reset/rollover (D04).
- [ ] Congelar parâmetros de CRC (D05).
- [ ] Definir timeout/retry e erros múltiplos (D06).
- [ ] Definir comando mínimo de metadados (D07).
- [ ] Definir evento/snapshot comum (D08).
- [ ] Confirmar interface do modelo C/C++ (D09).
- [ ] Confirmar recursos/aceite DFT/PHY (D10).
- [ ] Definir faixa de taxas/configuração (D11).
**Aceite:** `docs/spec/` contém v1 aprovada, tabela de decisões atualizada e parâmetros reproduzíveis.

### [P0] Definir contrato comum RTL e interfaces de topo
**Track:** Docs/Integration · **Responsáveis:** Noboru + Natália.
- [ ] Parâmetros de nós/canais/auxiliares.
- [ ] Interface do endpoint e do concentrador.
- [ ] Handshake e semântica de snapshot.
- [ ] Flags/status para falhas e conjunto incompleto.
**Aceite:** pacote/interface revisado por ambos, documentado e compilável.

### [P1] Estruturar CI e política de contribuição
**Track:** Docs/Integration · **Responsáveis:** todos, coordenação Giulio.
- [ ] Definir comandos de lint/simulação/síntese disponíveis.
- [ ] CI executa checks sem exigir PDK indisponível.
- [ ] PR template, issue template e branch protection (se permissões permitirem).
**Aceite:** instruções reproduzíveis e pipeline inicial verde.

## RTL — Natália (endpoint)

### [P1] Implementar captura comum e snapshot do endpoint
**Track:** RTL-Endpoint · **Responsável:** Natália.
- [ ] Capturar canais, contador e auxiliares no evento acordado.
- [ ] Manter snapshot estável durante consulta serial.
- [ ] Detectar/sinalizar overrun se houver nova amostra antes da liberação.
**Aceite:** testes demonstram estabilidade do snapshot e overrun explícito.

### [P1] Implementar construção de resposta e TX serial do endpoint
**Track:** RTL-Endpoint · **Responsável:** Natália.
- [ ] Serializar campos do quadro v1.
- [ ] Incluir endereço, sequência, canais e auxiliares.
- [ ] Calcular CRC com parâmetros congelados.
- [ ] Implementar resposta mínima de metadados.
**Aceite:** quadros produzidos passam no decoder independente e nos testes de protocolo.

### [P1] Parametrizar endpoint para Perfil A e Perfil B
**Track:** RTL-Endpoint · **Responsável:** Natália.
- [ ] Suportar 8/16 canais por nó.
- [ ] Quantidade de auxiliares por configuração.
- [ ] Verificar limites e parâmetros inválidos.
**Aceite:** builds/tests para 16+2 e 8+1 palavras de 24 bits.

## RTL — Noboru (concentrador)

### [P1] Implementar scheduler endereçado multi-nó
**Track:** RTL-Concentrator · **Responsável:** Noboru.
- [ ] Percorrer endereços em ordem determinística.
- [ ] Priorizar amostras sobre metadados.
- [ ] Controlar janela/estado da coleta.
**Aceite:** consulta todos os nós configurados sem starvation de amostra.

### [P1] Implementar RX/parser e validação de quadro
**Track:** RTL-Concentrator · **Responsável:** Noboru.
- [ ] Detectar framing e separar campos.
- [ ] Validar tipo, endereço e versão.
- [ ] Rejeitar respostas malformadas/não suportadas.
**Aceite:** testes positivos/negativos para framing, endereço e versão.

### [P1] Implementar CRC, sequência, timeout e retry
**Track:** RTL-Concentrator · **Responsável:** Noboru.
- [ ] Validar CRC antes de aceitar dados.
- [ ] Detectar lacuna, duplicidade e fora de ordem.
- [ ] Aplicar política de retry/timeout aprovada.
- [ ] Sinalizar nó ausente e conjunto incompleto.
**Aceite:** falhas não são silenciosas; tentativa respeita budget.

### [P1] Implementar agregador de até 64 canais
**Track:** RTL-Concentrator · **Responsável:** Noboru.
- [ ] Mapear canais/auxiliares por nó nos dois perfis.
- [ ] Expor flags de integridade/completude.
**Aceite:** comparação com modelo independente para 4×16 e 8×8.

## VER — Matheus

### [P1] Criar modelo independente de protocolo em C/C++
**Track:** Reference Model · **Responsável:** Matheus.
- [ ] Encoder/decoder independente.
- [ ] Endereçamento, versão, contador, auxiliares e CRC.
- [ ] API e exemplos de integração documentados.
**Aceite:** vetores conhecidos e testes unitários; compilação portátil.

### [P1] Criar scoreboard, assertions e regressão multi-nó
**Track:** VER · **Responsável:** Matheus.
- [ ] Casos dos dois perfis.
- [ ] CRC válido/inválido, versão/endereço inválidos.
- [ ] Timeout, retry, nó ausente, lacuna, duplicidade, rollover e overrun.
- [ ] Metadados sem prejudicar aquisição.
**Aceite:** regressão reproduzível e relatório de cobertura/assertions.

## DFT — Janara

### [P1] Elaborar plano DFT e requisitos de testabilidade
**Track:** DFT · **Responsável:** Janara.
- [ ] Revisar reset e test mode com RTL.
- [ ] Identificar registradores/controles relevantes para scan.
- [ ] Documentar estratégia e limitações.
**Aceite:** plano revisado por RTL/PHY antes do congelamento do MVP.

### [P1] Executar scan/ATPG no fluxo disponível
**Track:** DFT · **Responsável:** Janara.
- [ ] Preparar configuração autorizada.
- [ ] Executar ferramentas disponíveis.
- [ ] Reportar cobertura/falhas/limitações.
**Aceite:** relatórios reproduzíveis; não declarar métricas não obtidas.

## PHY / coordenação — Giulio

### [P0] Fechar timing budget do enlace e janela de aquisição
**Track:** PHY · **Responsável:** Giulio com RTL/VER.
- [ ] Definir relação clock/bit rate/link enable.
- [ ] Medir overhead, turnaround e tempo por nó.
- [ ] Incluir retry do pior caso acordado.
**Aceite:** tabela de budget baseada em simulação e margem demonstrada na janela.

### [P1] Preparar constraints e fluxo de síntese/implementação física
**Track:** PHY · **Responsável:** Giulio.
- [ ] Confirmar PDK, bibliotecas, views, licenças e versão de ferramentas.
- [ ] Preparar SDC e scripts.
- [ ] Executar síntese, floorplan/placement/CTS/route/STA conforme recursos.
**Aceite:** scripts e relatórios; limitações registradas.

## Integração e entrega

### [P0] Integrar endpoint, concentrador e modelo independente
**Track:** Docs/Integration · **Responsáveis:** Noboru + Natália + Matheus.
**Aceite:** cenário nominal end-to-end reproduzível nos perfis acordados.

### [P0] Validar robustez, cobertura e orçamento temporal
**Track:** Docs/Integration · **Responsáveis:** todos.
**Aceite:** critérios MVP de `REQUIREMENTS.md` cobertos, sem falhas silenciosas.

### [P0] Preparar demonstração e pacote final de 28/02
**Track:** Docs/Integration · **Responsáveis:** Giulio coordena, todos contribuem.
- [ ] README e wiki atualizados.
- [ ] RTL/modelo/testes/scripts reproduzíveis.
- [ ] Relatórios DFT/PHY e limitações.
- [ ] Demonstração e evidências de aceite.
**Aceite:** pacote final entregue até 28/02/2027.
