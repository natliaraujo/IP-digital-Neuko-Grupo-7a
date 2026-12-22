# Equipe, responsabilidades e interfaces entre trilhas

## Giulio Henrique de Andrade Pasini — PHY / coordenação
- Líder do grupo e coordenação do fechamento de requisitos.
- Arquitetura, timing budget, SDC/ambiente, síntese integrada.
- Floorplan, placement, CTS, route, STA/extração conforme PDK, licenças e recursos fornecidos.
- Articular critérios de aceite com CI Expert; não declarar signoff se o fluxo não o suportar.

## Noboru Luiz Watanabe Monteiro — RTL / concentrador
- Scheduler determinístico e geração de consultas.
- RX/parser, endereço, tipo e versão.
- CRC check, contador/continuidade, timeout, retry.
- Agregação, mapeamento de canais/auxiliares e flags de erro/completude.

## Natália Araújo dos Santos — RTL / endpoint
- Captura comum e snapshot estável.
- Organização de canais e palavras auxiliares.
- Contador associado à amostra.
- Montagem do quadro, CRC de resposta, TX serial.
- Resposta mínima ao comando de metadados.

## Matheus Alves da Silva — VER
- Modelo independente do protocolo (encoder/decoder).
- Scoreboard, assertions, regressão e cobertura.
- Testes dos perfis, CRC, versão, endereçamento, sequência, timeout, retry, overrun e metadados.
- Modelo deve validar protocolo independentemente do RTL; não pode simplesmente reutilizar a implementação RTL.

## Janara Hellen Marques da Silva — DFT
- Requisitos de testabilidade desde o início.
- Reset/test mode, plano de scan e ATPG.
- Cobertura de falhas e limitações/relatórios do fluxo disponível.

## Contrato compartilhado RTL (Noboru + Natália)
- `rtl/common`: parâmetros, tipos/constantes de quadro e definições de interface acordadas.
- Interfaces do endpoint e concentrador, integração e revisão cruzada.
- Mudanças no contrato compartilhado passam por PR, com impactos de interoperabilidade registrados e discutidos entre as trilhas envolvidas.

## Política de integração
- Módulos por responsável em branches independentes.
- Contrato comum aprovado antes de integração funcional.
- Colaboradores com acesso de escrita podem integrar PRs após o CI passar, com revisão humana opcional. A integração funcional deve ser exercitada no nível multi-nó.
- Atribuição de issues no GitHub depende dos usernames reais de cada membro. Não inventar logins: o líder ou mantenedor deve confirmar os perfis antes de assign.
