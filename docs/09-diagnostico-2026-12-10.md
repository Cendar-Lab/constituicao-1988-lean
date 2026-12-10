# Diagnóstico de 10/12/2026: o que a biblioteca prova e para onde ir

Base medida: `main` em `e91e737` (Onda 7), Lean 4.36.0. Os números vêm do `cf88_auditar` e do novo
inventário em Lean (`bash scripts/inventario.sh`, que lê o ambiente compilado e não o texto dos arquivos).
A convenção usada nas medidas está em [10-definicoes-teoremas-provas-conjecturas.md](10-definicoes-teoremas-provas-conjecturas.md).

## 1. Números

| Medida | `main` (`e91e737`) | Como foi medido |
|---|---:|---|
| Arquivos `.lean` | 30 | `cf88_auditar` |
| Artigos do índice com etiqueta `@cf88` | 428/428 (278 permanentes + 150 ADCT) | `cf88_auditar --tabela` |
| Desses, cobertos por etiqueta de faixa (ex.: `arts-1-4`, `adcts-1-140`) | 385 | plano de 09/12 |
| Etiquetas `@cf88` | 69, todas `formalizado`; 0 `revisado`, 0 `auditado` | `grep` |
| Teoremas e lemas | 292 | inventário (bate com o auditor) |
| Com quantificador ou implicação (`∀`, `∃`, `→`) | 127 (43%) | inventário |
| Verificações fechadas (cálculo sobre valores fixos) | 165 (57%) | inventário |
| Definições | 497 (274 constantes, 161 funções, 62 predicados) | inventário; o auditor conta 493 por palavra-chave |
| Tipos | 138 (105 `inductive`, 33 `structure`) | inventário |
| Axiomas usados pelas provas | só `propext`, `Quot.sound`, `Classical.choice` | `collectAxioms` em todos os teoremas |

Teoremas por parte (`main`):

| Parte | Com quantificador | Verificações |
|---|---:|---:|
| Núcleo | 14 | 11 |
| Título I | 10 | 10 |
| Título II | 9 | 16 |
| Título III | 19 | 23 |
| Título IV | 44 | 59 |
| Títulos V a IX | 10 | 33 |
| ADCT (150 artigos) | 0 | 8 |
| Evolução diacrônica | 5 | 4 |
| Auditoria transversal | 16 | 1 |

## 2. O que já está sólido

- **Proveniência:** fontes oficiais travadas por SHA-256, índice oficial reproduzido byte a byte pelo extrator em C11.
- **Disciplina de prova:** zero `sorry`, `axiom`, `native_decide`, `unsafe` e `partial`; CI de 6 etapas com ASan/UBSan.
- **Rastreabilidade:** etiqueta `@cf88` por módulo, com artigo, status, EC e fonte.
- **Resultados universais de verdade:** cadeia dos 7 quóruns (`atingeFracao`), motor `escada_monotona` (24 faixas de
  Vereadores e 9 de precatórios), bicondicional do art. 60, § 1º, e a cadeia de nacionalidade originária.
- **Regra de não-vacuidade** já escrita no processo ([01-processo-formalizacao.md](01-processo-formalizacao.md)).

## 3. Fragilidades

| # | Fragilidade | Evidência | Encaminhamento |
|---|---|---|---|
| F1 | "100%" mede o índice, não o conteúdo | 385 de 428 artigos entram por etiqueta de faixa; o ADCT tem 8 verificações e nenhum teorema para 150 artigos | Publicar as duas métricas lado a lado (cobertura do índice e profundidade do inventário) |
| F2 | A ligação texto ↔ código é só comentário | Nenhuma checagem mecânica de que o trecho citado no código é igual à fonte travada | Onda 9: texto como dado e conferência de citação |
| F3 | Ambiguidade resolvida em silêncio | Art. 29-A: 100.000 habitantes cabem nos incisos I e II; 8.000.001 não cabe em nenhum se "acima de" for estrito. `tetoDespesaCamaraPorMilArt29A` escolhe o inciso I e o VI sem declarar | Provado nesta entrega (`FaixasArt29A.lean`, C-05 a C-07); falta errata e decisão de leitura |
| F4 | Verificação contada como teorema | 165 de 292 (57%) são cálculos fechados, como `155 + 45 = 200` | Inventário separa as duas classes; README passa a mostrar as duas |
| F5 | `HipoteseInterpretativa` guarda só texto | Nenhum teorema recebe uma hipótese interpretativa como premissa | Hipóteses como definições alternativas nomeadas (exemplo: `leituraLiteral` × `leituraLimiteImplicito`) |
| F6 | Não há camada de regras | `ModalidadeNormativa` mistura modalidade deôntica (dever, permissão, proibição) com tipo de norma; não há "quem, o quê, condição, exceção, prazo" | Onda 10: regras tipadas |
| F7 | Comparador diacrônico com rótulo de EC errado | Em 7 dos 33 artigos acrescidos, o relatório mostra a maior EC citada no artigo, não a que o incluiu: 29-A (EC 25/2000, aparece EC-109), 103-B, 111-A e 130-A (EC 45/2004), 149-A (EC 39/2002), 212-A (EC 108/2020) e 246 (EC 6/1995). Os 150 artigos do ADCT aparecem como acrescidos porque a fonte de 1988 usada não traz o ADCT | Corrigir no C11 com teste; o PR #4 já cadastra a fonte do ADCT original |
| F8 | Vigência errada no índice | Em `fontes/indice-oficial.tsv`, ADCT 91 e 108 constam vigentes, embora o Lean já registre a revogação (EC 109/2021 e EC 113/2021). ADCT 106, 107, 109, 110, 111, 111-A, 112 e 114 constam vigentes no índice e no Lean, mas a EC 126/2022, art. 9º, os revogou com a sanção da LC 200/2023. O teorema `todos_artigos_revogados_cf88_marcados_nao_vigentes` cobre os 5 artigos listados no código (117, 171, 233, ADCT 91 e 108), não prova que a lista é completa | Aplicar o patch P0 (pronto no Drive, `git apply --check` passou) e depois a entrega separada da EC 126 |
| F9 | Nenhuma revisão independente | 69 etiquetas `formalizado`, 0 `revisado` | Onda 12 |
| F10 | Divulgação acima do que o código sustenta | As fontes 02, 03 e 05 do caderno público do NotebookLM dizem "428/428 artigos formalizados (100,00%)" e "292 teoremas", sem separar cobertura do índice de profundidade nem teorema de verificação | Nova fonte didática com as métricas honestas e nota de atualização (ver seção 6) |

Também do plano de 09/12: a jornada semanal usa 40h sem parâmetro de tempo, mas a EC 141/2026 prevê 42h dois meses
após a publicação e 40h um ano depois. A comparação com as 44h de 1988 continua válida para o patamar final.

## 4. Trabalho aberto fora da `main`

| Item | Estado | Decisão pendente |
|---|---|---|
| PR #3 `docs/revisao-art60` | `docs/08-validacao-art60.md`: limites da prova do art. 60 e roteiro de validação | Mesclar ou não (titular) |
| PR #4 `feat/promulgacao-pec` | Separa aprovação e promulgação no art. 60; traz `docs/erratas.md`, a fonte do ADCT original e `testes/`. CI passou em cópia isolada | Mesclar ou não (titular) |
| Plano de 09/12 (Drive) | P0 (vigência ADCT 91/108) → Onda 8 (remissões: arts. 5º, 60 e 67) → revisão semântica | Aplicar o P0 |

Esta entrega não toca os arquivos dos PRs #3 e #4, exceto `Constituicao1988.lean` e `README.md` (conflito trivial de linhas).
O PR #4 usa a mesma testemunha 257/513 e 41/81 da conjectura C-04; os identificadores dos quais esta entrega depende
não mudam lá.

## 5. O que esta entrega acrescenta

- Convenção Definição / Hipótese / Teorema / Verificação / Prova / Conjectura ([doc 10](10-definicoes-teoremas-provas-conjecturas.md)).
- `Nucleo/Conjecturas.lean`: tipo `Conjectura` cuja situação (`aberta`, `provada`, `refutada`) o kernel confere.
- `CatalogoConjecturas.lean`: 7 conjecturas (3 provadas, 3 refutadas, 1 aberta).
- Dois exemplos trabalhados: dupla revisão do art. 60, § 4º (`PoderReformador.lean`) e faixas do art. 29-A (`FaixasArt29A.lean`).
- `ferramentas/lean/Inventario.lean` e `scripts/inventario.sh`: contagem por classe, dependências de prova e conjecturas.
- Saldo: +26 definições, +7 tipos, +22 teoremas (12 com quantificador, 10 verificações), +7 conjecturas.
- Pesquisa de paralelos ([doc 11](11-paralelos-formalizacao-de-leis.md)) e roteiro reorganizado ([doc 04](04-roteiro-ondas.md)).

## 6. Decisões do titular

1. Mesclar ou fechar os PRs #3 e #4.
2. Aplicar o patch P0 (ADCT 91/108) e abrir a entrega da EC 126/2022 (ADCT 106 a 114).
3. Escolher a leitura de "acima de" no art. 29-A, VI, ou manter as duas como hipótese, e registrar a errata.
4. Corrigir a comunicação pública do NotebookLM (o caderno é público).
5. Mais tarde: adotar Verso Blueprint ou LeanArchitect como pacote separado (ver doc 10).
