# Erratas

## 09/12/2026 — cobertura do ADCT não significa formalização integral

O mapa e o cabeçalho do módulo confundiam cobertura do índice com prova do conteúdo. Nos arts. 1º–10, há duas constantes específicas do art. 10, sem teorema próprio para as regras do lote. [Comparação artigo a artigo](adct-01-a-10.md).

## 09/12/2026 — ADCT: fonte ausente não significa zero artigos

O comparador aceitava a parte permanente de 1988 isolada e atribuía 150 acréscimos ao ADCT. A comparação assimétrica agora falha. Com a fonte original do Senado, a sequência é 1–70 e a diferença de identificadores passa a 80. [Fontes e reprodução](07-comparacao-cruzada-e-evolucao.md).

## 09/12/2026 — art. 61, § 2º: linhas não são Estados

Em `ec4b6ad`, `iniciativaPopularValidaArt61P2` contava registros que atingiam o piso estadual. Cinco cópias de um mesmo registro podiam satisfazer o mínimo de cinco Estados. A correção conta identificadores estaduais distintos após aplicar o piso. O exemplo válido com cinco Estados continua compilando; o [contraexemplo](../testes/Processo6069.lean) mantém o piso nacional e o protocolo corretos para isolar a falha.

**Limite:** `estadoId` é texto, não cadastro validado de UFs. O modelo pressupõe identificadores canônicos e totais consolidados por Estado. Não deduplica assinaturas nem agrega listas parciais.
