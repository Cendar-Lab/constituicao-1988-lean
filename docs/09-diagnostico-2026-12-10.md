# Diagnóstico de 10/12/2026: o que a biblioteca prova e para onde ir

Base medida: `main` em `e91e737` (Onda 7), Lean 4.36.0. Os números vêm do `cf88_auditar` e do novo
inventário em Lean (`bash scripts/inventario.sh`, que lê o ambiente compilado e não o texto dos arquivos).
A convenção usada nas medidas está em [10-definicoes-teoremas-provas-conjecturas.md](10-definicoes-teoremas-provas-conjecturas.md).

## 1. Números

A coluna da direita foi medida depois da consolidação de 10/12/2026, com os PRs #3, #4 e #5 na `main`. A do meio
é a base deste diagnóstico, antes deles.

| Medida | `main` (`e91e737`) | `main` consolidada | Como foi medido |
|---|---:|---:|---|
| Arquivos `.lean` | 30 | 39 | `cf88_auditar` (inclui `testes/` e `ferramentas/lean/`) |
| Artigos do índice com etiqueta `@cf88` | 428/428 (278 permanentes + 150 ADCT) | 428/428 | `cf88_auditar --tabela` |
| Desses, cobertos só por etiqueta de faixa (ex.: `arts-1-4`, `adcts-1-140`) | 385 | 382 | etiquetas × índice oficial (os ADCT 3º, 6º e 10 ganharam etiqueta própria) |
| Etiquetas `@cf88` | 69, todas `formalizado`; 0 `revisado`, 0 `auditado` | 76, todas `formalizado` | `cf88_auditar` |
| Teoremas e lemas | 292 | 325 | inventário (bate com o auditor) |
| Com quantificador ou implicação (`∀`, `∃`, `→`) | 127 (43%) | 149 (46%) | inventário |
| Verificações fechadas (cálculo sobre valores fixos) | 165 (57%) | 176 (54%) | inventário |
| Definições | 497 (274 constantes, 161 funções, 62 predicados) | 534 (285 constantes, 172 funções, 77 predicados) | inventário; o auditor conta por palavra-chave e inclui `testes/` |
| Tipos | 138 (105 `inductive`, 33 `structure`) | 150 (111 `inductive`, 39 `structure`) | inventário |
| Axiomas usados pelas provas | só `propext`, `Quot.sound`, `Classical.choice` | idem | `collectAxioms` em todos os teoremas |

Teoremas por parte:

| Parte | Com quantificador (`e91e737`) | Verificações (`e91e737`) | Com quantificador (consolidada) | Verificações (consolidada) |
|---|---:|---:|---:|---:|
| Núcleo | 14 | 11 | 14 | 14 |
| Título I | 10 | 10 | 10 | 10 |
| Título II | 9 | 16 | 9 | 16 |
| Título III | 19 | 23 | 23 | 27 |
| Título IV | 44 | 59 | 56 | 61 |
| Títulos V a IX | 10 | 33 | 10 | 33 |
| ADCT (150 artigos) | 0 | 8 | 6 | 8 |
| Evolução diacrônica | 5 | 4 | 5 | 4 |
| Auditoria transversal | 16 | 1 | 16 | 1 |
| Catálogo de conjecturas | — | — | 0 | 2 |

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
| F1 | "100%" mede o índice, não o conteúdo | 385 de 428 artigos entram por etiqueta de faixa; o ADCT tem 8 verificações e nenhum teorema para 150 artigos. Após a consolidação: 382 por faixa; o ADCT ganhou 6 teoremas (arts. 3º, 6º e 10, PR #4) | Publicar as duas métricas lado a lado (cobertura do índice e profundidade do inventário). Desde 10/12/2026 o inventário também mede por dispositivo; arts. 59 a 69 no [doc 12](12-marco2-processo-legislativo.md) |
| F2 | A ligação texto ↔ código é só comentário | Nenhuma checagem mecânica de que o trecho citado no código é igual à fonte travada | Onda 9: texto como dado e conferência de citação |
| F3 | Ambiguidade resolvida em silêncio | Art. 29-A: 100.000 habitantes cabem nos incisos I e II; 8.000.001 não cabe em nenhum se "acima de" for estrito. `tetoDespesaCamaraPorMilArt29A` escolhe o inciso I e o VI sem declarar | Provado nesta entrega (`FaixasArt29A.lean`, C-05 a C-07). Decidido em 10/12/2026: leitura adotada declarada (`leituraAdotada`, `incisoAdotado`) e `teto_segue_leitura_adotada`; errata registrada |
| F4 | Verificação contada como teorema | 165 de 292 (57%) são cálculos fechados, como `155 + 45 = 200`. Após a consolidação: 176 de 325 (54%) | Inventário separa as duas classes; README passa a mostrar as duas |
| F5 | `HipoteseInterpretativa` guarda só texto | Nenhum teorema recebe uma hipótese interpretativa como premissa | Hipóteses como definições alternativas nomeadas (exemplo: `leituraLiteral` × `leituraLimiteImplicito`) |
| F6 | Não há camada de regras | `ModalidadeNormativa` mistura modalidade deôntica (dever, permissão, proibição) com tipo de norma; não há "quem, o quê, condição, exceção, prazo" | Onda 10: regras tipadas |
| F7 | Comparador diacrônico com rótulo de EC errado | Em 7 dos 33 artigos acrescidos, o relatório mostra a maior EC citada no artigo, não a que o incluiu: 29-A (EC 25/2000, aparece EC-109), 103-B, 111-A e 130-A (EC 45/2004), 149-A (EC 39/2002), 212-A (EC 108/2020) e 246 (EC 6/1995). Os 150 artigos do ADCT aparecem como acrescidos porque a fonte de 1988 usada não traz o ADCT | Corrigido em 10/12/2026: o comparador lê a nota "(Artigo acrescido ..." ou "(Caput do artigo acrescido ..." do próprio artigo; os 33 acrescidos têm nota e saem com a EC certa ([errata](erratas.md)). A parte do ADCT já tinha sido resolvida no PR #4 |
| F8 | Vigência errada no índice | Em `fontes/indice-oficial.tsv`, ADCT 91 e 108 constam vigentes, embora o Lean já registre a revogação (EC 109/2021 e EC 113/2021). ADCT 106, 107, 109, 110, 111, 111-A, 112 e 114 constam vigentes no índice e no Lean, mas a EC 126/2022, art. 9º, os revogou com a sanção da LC 200/2023. O teorema `todos_artigos_revogados_cf88_marcados_nao_vigentes` cobre os 5 artigos listados no código (117, 171, 233, ADCT 91 e 108), não prova que a lista é completa | P0 aplicado em 10/12/2026: o índice marca ADCT 91 e 108 como não vigentes (`revogados=5`), com teste no C11 ([errata](erratas.md)). EC 126 aplicada em 10/12/2026: `revogados=13`, com as fontes da EC 126 e da LC 200 travadas e `fontes/revogacoes-sem-nota.tsv` conferido pelo extrator |
| F9 | Nenhuma revisão independente | 69 etiquetas `formalizado`, 0 `revisado` (76 e 0 após a consolidação) | Onda 12 |
| F10 | Divulgação acima do que o código sustenta | As fontes 02, 03 e 05 do caderno público do NotebookLM dizem "428/428 artigos formalizados (100,00%)" e "292 teoremas", sem separar cobertura do índice de profundidade nem teorema de verificação | Nova fonte didática com as métricas honestas e nota de atualização (ver seção 6) |

Também do plano de 09/12: a jornada semanal usa 40h sem parâmetro de tempo, mas a EC 141/2026 prevê 42h dois meses
após a publicação e 40h um ano depois. A comparação com as 44h de 1988 continua válida para o patamar final.

## 4. Trabalho aberto fora da `main`

| Item | Estado | Decisão pendente |
|---|---|---|
| PR #3 `docs/revisao-art60` | `docs/08-validacao-art60.md`: limites da prova do art. 60 e roteiro de validação | Mesclado em 10/12/2026 (`e340099`) |
| PR #4 `feat/promulgacao-pec` | Separa aprovação e promulgação no art. 60; traz `docs/erratas.md`, a fonte do ADCT original e `testes/`. CI passou em cópia isolada | Mesclado em 10/12/2026 (`33703dc`), com a checagem do comparador reforçada e o doc 08 atualizado |
| Plano de 09/12 (Drive) | P0 (vigência ADCT 91/108) → Onda 8 (remissões: arts. 5º, 60 e 67) → revisão semântica | P0 aplicado em 10/12/2026; seguem a Onda 8 e a revisão semântica |

Na consolidação de 10/12/2026, o titular decidiu mesclar os três PRs em sequência (#3, #4, #5), com CI completo verde
na KVM 4 a cada passo. O PR #4 renomeou `emendaConstitucionalValida` para `pecAprovadaNoModelo`; esta entrega não usa
esse nome. O PR #4 usa a mesma testemunha 257/513 e 41/81 da conjectura C-04.

## 5. O que esta entrega acrescenta

- Convenção Definição / Hipótese / Teorema / Verificação / Prova / Conjectura ([doc 10](10-definicoes-teoremas-provas-conjecturas.md)).
- `Nucleo/Conjecturas.lean`: tipo `Conjectura` cuja situação (`aberta`, `provada`, `refutada`) o kernel confere.
- `CatalogoConjecturas.lean`: 7 conjecturas (3 provadas, 3 refutadas, 1 aberta).
- Dois exemplos trabalhados: dupla revisão do art. 60, § 4º (`PoderReformador.lean`) e faixas do art. 29-A (`FaixasArt29A.lean`).
- `ferramentas/lean/Inventario.lean` e `scripts/inventario.sh`: contagem por classe, dependências de prova e conjecturas.
- Saldo: +26 definições, +7 tipos, +22 teoremas (12 com quantificador, 10 verificações), +7 conjecturas.
- Pesquisa de paralelos ([doc 11](11-paralelos-formalizacao-de-leis.md)) e roteiro reorganizado ([doc 04](04-roteiro-ondas.md)).

## 6. Decisões do titular

1. ~~Mesclar ou fechar os PRs #3 e #4.~~ Decidido em 10/12/2026: mesclados.
2. ~~Aplicar o patch P0 (ADCT 91/108) e abrir a entrega da EC 126/2022 (ADCT 106 a 114).~~ Feitos em 10/12/2026.
3. ~~Escolher a leitura de "acima de" no art. 29-A, VI, ou manter as duas como hipótese, e registrar a errata.~~ Decidido em 10/12/2026: inciso I em 100.000 e "acima de" inclusivo.
4. Corrigir a comunicação pública do NotebookLM (o caderno é público).
5. Mais tarde: adotar Verso Blueprint ou LeanArchitect como pacote separado (ver doc 10).
