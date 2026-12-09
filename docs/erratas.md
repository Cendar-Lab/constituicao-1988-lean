# Erratas

## 09/12/2026 — art. 61, § 2º: linhas não são Estados

Em `ec4b6ad`, `iniciativaPopularValidaArt61P2` contava registros que atingiam o piso estadual. Cinco cópias de um mesmo registro podiam satisfazer o mínimo de cinco Estados. A correção conta identificadores estaduais distintos após aplicar o piso. O exemplo válido com cinco Estados continua compilando; o [contraexemplo](../testes/Processo6069.lean) mantém o piso nacional e o protocolo corretos para isolar a falha.

**Limite:** `estadoId` é texto, não cadastro validado de UFs. O modelo pressupõe identificadores canônicos e totais consolidados por Estado. Não deduplica assinaturas nem agrega listas parciais.
