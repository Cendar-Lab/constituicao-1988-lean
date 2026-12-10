# Marco 2 — Processo legislativo completo (arts. 59 a 69)

Ordem dos marcos escolhida pelo titular em 10/12/2026: **2 → 1 → 4 → 3**.

| Marco | O que entrega | Depende de |
|---|---|---|
| **2** | Arts. 59 a 69 formalizados por inteiro, com zero `sorry` | — |
| **1** | Uma lacuna, inconsistência ou armadilha real provada em Lean (candidata: travas de pauta) | Marco 2 |
| **4** | Linha do tempo das emendas, com vigência por data | Marco 2 (rito de PEC) |
| **3** | Motor de auditoria para respostas de IA sobre a CF/88 | Marcos 2, 1 e 4 |

O processo legislativo vem primeiro porque é pequeno (81 dispositivos vigentes), já tem a maior parte
modelada e é a base dos outros três.

## Quando o Marco 2 está completo

1. **Representação:** cada um dos 81 dispositivos vigentes dos arts. 59 a 69 é citado por ao menos uma definição
   ou tipo.
2. **Teorema:** cada dispositivo é citado por ao menos um teorema com quantificador. A exceção é uma lista explícita
   de dispositivos sem propriedade a provar, com justificativa por item. Antes de pôr um item nessa lista, tente um
   teorema geral que percorra a enumeração inteira (como `parlamentar_nao_pode_iniciar_materia_privativa_pr`, que
   cobre o art. 61, § 1º, com todos os incisos e alíneas).
3. **Verificador de tramitação:** função computável que recebe os atos de uma proposição (PEC, lei complementar,
   lei ordinária, medida provisória) e diz se o rito foi cumprido, com prova de que ela devolve `true` exatamente
   quando o predicado do rito vale.
4. **Não-vacuidade:** todo predicado restritivo tem exemplo admitido e exemplo barrado (regra 3 do
   [doc 10](10-definicoes-teoremas-provas-conjecturas.md)).
5. **O CI trava o resultado:** o inventário falha se algum dos 81 perder a definição e, no fim, o teorema. A trava
   da definição vale desde o incremento 2; a do teorema entra quando o critério 2 fechar.
6. Zero `sorry`, `axiom` e `native_decide`, como no resto do projeto.

## Linha de base medida (incremento 1, 10/12/2026)

Medida com `bash scripts/inventario.sh` sobre a `main` mais este incremento. Contagem estrita: citar um parágrafo não
conta para os incisos dele.

| Situação | Dispositivos | Quais |
|---|---:|---|
| Com teorema | 35 | art. 59, caput e I a VII; art. 60, §§ 1º a 5º e § 4º, I a IV; art. 61, § 1º, com incisos e alíneas; art. 62, § 1º, I, "b" e "d", § 1º, III, §§ 2º, 6º, 10 e 12; art. 64, § 4º; art. 69 |
| Só definição | 43 | art. 59, parágrafo único; art. 60, caput e I a III; art. 61, caput e § 2º; art. 62, caput, § 1º (o próprio parágrafo, o inciso I com as alíneas "a" e "c", e os incisos II e IV), §§ 3º, 4º, 5º, 7º, 8º, 9º e 11; art. 63 inteiro; art. 64, caput e §§ 1º a 3º; art. 65 inteiro; art. 66, caput e §§ 1º a 4º, 6º e 7º; art. 67; art. 68, § 1º com incisos, e § 3º |
| Só verificação | 0 | — |
| Sem declaração | 3 | art. 66, § 5º (veto rejeitado vai à promulgação); art. 68, caput (o Presidente pede a delegação); art. 68, § 2º (resolução do Congresso fixa conteúdo e termos) |

Outros números do incremento: 178 declarações marcadas, 11 citações no catálogo de conjecturas e 82 dos 3.498
dispositivos da CF/88 citados ao menos uma vez.

Lacunas que pesam para o Marco 1: a urgência do art. 64 (§§ 1º a 3º) e o trancamento por veto (art. 66, § 6º) só
têm definição. O trancamento por medida provisória (art. 62, § 6º) já tem teorema.

## Situação depois do incremento 2 (10/12/2026)

| Situação | Dispositivos | Quais |
|---|---:|---|
| Com teorema | 44 | os 35 da linha de base, mais o art. 66, §§ 4º e 5º, e o art. 68 inteiro (caput, § 1º com os incisos I a III, §§ 2º e 3º) |
| Só definição | 37 | art. 59, parágrafo único; art. 60, caput e I a III; art. 61, caput e § 2º; art. 62, caput, § 1º (o próprio parágrafo, o inciso I com as alíneas "a" e "c", e os incisos II e IV), §§ 3º, 4º, 5º, 7º, 8º, 9º e 11; art. 63 inteiro; art. 64, caput e §§ 1º a 3º; art. 65 inteiro; art. 66, caput e §§ 1º a 3º, 6º e 7º; art. 67 |
| Só verificação | 0 | — |
| Sem declaração | 0 | — |

Outros números: 194 declarações marcadas e 85 dos 3.498 dispositivos citados ao menos uma vez. As lacunas que
pesam para o Marco 1 continuam as mesmas: urgência do art. 64 (§§ 1º a 3º) e trancamento por veto (art. 66, § 6º).

## Situação depois do incremento 3, parte 1 (10/12/2026)

| Situação | Dispositivos | Quais |
|---|---:|---|
| Com teorema | 58 | os 44 do incremento 2, mais o art. 61, § 2º; o art. 62, §§ 3º, 4º e 7º; o art. 64, caput e §§ 1º a 3º; e o art. 66, caput e §§ 1º a 3º, 6º e 7º |
| Só definição | 23 | art. 59, parágrafo único; art. 60, caput e I a III; art. 61, caput; art. 62, caput, § 1º (o próprio parágrafo, o inciso I com as alíneas "a" e "c", e os incisos II e IV), §§ 5º, 8º, 9º e 11; art. 63 inteiro; art. 65 inteiro; art. 67 |
| Só verificação | 0 | — |
| Sem declaração | 0 | — |

Outros números: 243 declarações marcadas, 16 citações em conjecturas e 85 dos 3.498 dispositivos citados ao menos
uma vez. As três travas de pauta do Marco 1 (arts. 62, § 6º, 64, § 2º, e 66, § 6º) têm teorema.

## O que o incremento 1 fez

- **Lista de dispositivos:** `fontes/dispositivos.tsv`, gerada em C11 pelo `cf88_extrair --dispositivos` a partir da
  fonte travada. São 3.498 dispositivos (caput, parágrafos, incisos e alíneas), com identificador LexML, vigência e
  texto. O CI confere que ela se reproduz byte a byte.
- **Citações:** parágrafo `Dispositivos:` na docstring de 178 declarações. Estão nos seis módulos do processo
  legislativo, em `Nucleo/ClausulasPetreas.lean` e em teoremas transversais de sete módulos de outros títulos.
  Convenção no [doc 10](10-definicoes-teoremas-provas-conjecturas.md#citação-de-dispositivos).
- **Inventário no CI:** confere as citações contra a lista, grava a cobertura por dispositivo e falha com
  identificador inexistente. O teste de mutação (`art69_cpt` trocado por `art69_par9`) derrubou a execução, como
  devia.
- **Catálogo:** C-04 cita `art69_cpt` no lugar de `art69`, que não é dispositivo.
- **Sem mudança de conteúdo:** nenhum enunciado, definição ou prova mudou. O incremento mexe só em docstrings,
  ferramentas e documentação.

## O que o incremento 2 fez

- **Art. 66, § 5º:** `DesfechoApreciacaoVeto` e `desfechoApreciacaoVetoArt66P5`, calculado com a maioria absoluta
  de cada Casa (§ 4º). O teorema `veto_vai_a_promulgacao_sse_rejeitado` prova, para quaisquer números de votos e de
  membros, que o projeto vai à promulgação exatamente quando o veto é rejeitado. Exemplo admitido (257 de 513
  Deputados e 41 de 81 Senadores) e barrado (40 Senadores); em `testes/`, sobra de votos numa Casa não compensa a
  falta na outra.
- **Art. 68, caput e § 2º:** `DelegacaoLegislativa` registra quem pediu a delegação, a forma do ato, o órgão que o
  edita, se ele especifica conteúdo e termos, e a matéria. `delegacao_valida_sse` caracteriza a delegação válida:
  pedido do Presidente, matéria delegável (§ 1º) e resolução do Congresso Nacional com conteúdo e termos.
  `so_o_presidente_pede_delegacao` percorre todos os legitimados do art. 61. Um exemplo admitido e quatro barrados
  (pedido de Deputado, decreto legislativo, resolução só da Câmara, delegação sem os termos do exercício).
- **Art. 68, §§ 1º e 3º:** `materia_delegavel_sse_comum` percorre as matérias vedadas (§ 1º e incisos I a III), e
  `apreciacao_lei_delegada_valida_sse` caracteriza a votação única sem emenda (§ 3º).
- **Trava no CI:** `recortesTravados`, no inventário, lista os artigos travados (hoje os arts. 59 a 69). Se um
  dispositivo vigente deles ficar sem definição ou tipo que o cite, o `ci.sh` falha. No teste de mutação, o § 5º
  saiu das duas definições e ficou só nos teoremas; a execução caiu com `[art66_par5]`, como devia. A linha
  `Recortes travados` do resumo mostra 81 de 81.
- **Correções** ([erratas](erratas.md)): o quórum de um quinto apontava o ADCT 114 como vigente; o campo
  `diasUteisDeContagemForaRecesso` virou `diasForaRecesso`, porque o prazo é em dias corridos; e o inventário deixou
  de contar como funções os auxiliares `match_N.splitter` que o Lean gera (a `main` tinha 5).

## O que o incremento 3, parte 1, fez

- **Prazos com recesso** (`Nucleo/Prazos.lean`, módulo novo): a linha do tempo é a lista dos dias desde o início
  da contagem, com os dias de recesso marcados. Lemas gerais: a contagem fora do recesso soma por trechos, ignora
  recesso em qualquer ponto, nunca passa dos dias corridos e só cresce.
- **Art. 62, §§ 3º, 4º e 7º:** `mpVigoraNaLinhaDoTempo` aplica a contagem à medida provisória. Teoremas: o recesso
  não consome o prazo, a perda de eficácia é definitiva, nenhuma medida provisória sem projeto de conversão passa
  de 120 dias, e a prorrogação muda a vigência exatamente do 61º ao 120º dia.
- **Art. 64:** `urgenciaTrancaArt64` e `sobrestadaPelaUrgenciaArt64` modelam as três etapas da urgência (Câmara e
  Senado, 45 dias cada; emendas do Senado na Câmara, 10 dias). Teoremas: quem começa na Câmara (caput); só o
  Presidente pede urgência, e só para projeto seu (§ 1º); a pauta tranca exatamente quando o prazo da etapa passa,
  só na Casa da etapa, sem alcançar deliberação com prazo constitucional, e não destranca com o tempo (§§ 2º e
  3º); recesso não conta e código fica fora nas etapas do § 2º (§ 4º).
- **Art. 66:** `vetoValidoArt66` (prazo de 15 dias úteis e § 2º). Teoremas: sanção é aquiescência ou silêncio
  além do prazo (caput e § 3º); sanção e veto válido se excluem; caracterização do veto válido (§§ 1º e 2º);
  trancamento por veto depois de 30 dias, que não cai com o tempo (§ 6º); quem promulga em cada janela de 48
  horas (§ 7º).
- **Art. 61, § 2º:** apoio de um só Estado não faz iniciativa popular, por mais assinaturas que tenha.
- **Três leituras com nome:** `LeituraRecessoArt62P6`, `LeituraParagrafo4Art64` e `LeituraMaioriaArt66P4`. Os
  teoremas que dependem delas recebem a leitura como parâmetro. As conjecturas C-08, C-09 e C-10 ("a leitura não
  muda o resultado") estão refutadas por contraexemplo. Também provado: sem recesso, as leituras do art. 62, § 6º,
  coincidem; nas etapas do § 2º, as do art. 64, § 4º, coincidem; e quem derruba o veto contando cada Casa também o
  derruba somando as duas.
- **Exemplos admitidos e barrados** para cada predicado novo; em `testes/`, casos de recesso, das duas leituras e
  da promulgação.
- **Correções** ([erratas](erratas.md)): `urgenciaPRSobrestaCasaArt64` tratava o recesso como interruptor e
  ignorava o § 3º; `mpSobrestaPauta` contava os 45 dias sem o recesso sem dizer que era escolha; a contagem por
  Casa do art. 66, § 4º, não tinha nome.

## Próximos incrementos

1. ~~Medição e linha de base.~~ Feito em 10/12/2026.
2. ~~Fechar a representação (3 → 0) e travar no CI.~~ Feito em 10/12/2026.
3. **Teoremas onde só há definição (37 → 23):** parte 1 feita em 10/12/2026 (urgência, veto, prazos de medida
   provisória e art. 61, § 2º). Parte 2: a iniciativa (art. 60, caput e I a III; art. 61, caput), o art. 62
   (caput, § 1º, §§ 5º, 8º, 9º e 11), os arts. 63, 65 e 67 e o art. 59, parágrafo único.
4. **Lista de dispositivos sem propriedade a provar,** com justificativa por item.
5. **Verificador de tramitação** com prova de correção.
6. **Pauta com várias travas:** os arts. 62, § 6º, 64, § 2º, e 66, § 6º, juntos num só modelo de pauta. Esse é o
   ponto de partida do Marco 1.

## Observações para os incrementos 3 e 6

- **Resolvido no incremento 2:** o campo `diasUteisDeContagemForaRecesso` da medida provisória dizia "úteis", mas
  os §§ 3º e 4º do art. 62 contam dias corridos, suspensos no recesso. Virou `diasForaRecesso`, o nome que
  `mpSobrestaPauta` já usava. O cálculo não mudou: compara a contagem com 60 dias, ou 120 com a prorrogação.
- **Resolvido no incremento 3, parte 1:** o recesso do art. 64 virou contagem na linha do tempo, não mais um
  sim ou não. Os 30 dias do art. 66, § 4º, seguem como número de dias, sem recesso: o texto não manda suspender.
  Nenhum prazo está ligado a datas de calendário; quem usa a linha do tempo diz onde ela começa.
- **Decisões pendentes do titular** (as três leituras têm nome desde o incremento 3, parte 1; falta escolher):
  1. *Art. 62, § 6º:* o recesso suspende os 45 dias? `mpSobrestaPauta` já conta sem o recesso. Recomendação:
     adotar `suspendeComoNoParagrafo3`, que é o que o modelo faz. Fonte não conferida.
  2. *Art. 64, § 4º:* alcança os 10 dias do § 3º? Recomendação: `alcancaParagrafo3`. Na leitura literal, um
     projeto de código, livre de prazo nas etapas do § 2º, trancaria a pauta da Câmara se ela não apreciasse as
     emendas do Senado em 10 dias, e esses 10 dias correriam no recesso.
  3. *Art. 66, § 4º:* maioria absoluta de cada Casa ou da soma? O modelo conta cada Casa (257 Deputados e 41
     Senadores). Recomendação: manter `porCasa`, a leitura mais exigente
     (`veto_rejeitado_por_casa_implica_soma`). Fonte não conferida.
- **Fora do modelo, por ora:** o atraso na comunicação dos motivos do veto (48 horas, art. 66, § 1º) e o veto
  feito depois dos 15 dias úteis. `vetoValidoArt66` recusa esse veto, mas `resultaEmSancaoArt66` não o trata
  como silêncio; o § 3º fala só em silêncio. Se o veto fora do prazo vale como sanção tácita é leitura ainda sem
  nome.

## Como acompanhar sem ler Lean

- `bash scripts/inventario.sh` (roda também no CI): a linha `Arts. 59-69` do resumo traz a contagem; a linha
  `Recortes travados` diz quantos dos 81 têm definição (o CI falha se faltar algum); e o TSV de cobertura lista quem
  cita cada dispositivo.
- "Com teorema" quer dizer que existe um enunciado geral, conferido pelo kernel, sobre aquele dispositivo. Não diz
  se é o teorema mais importante; essa escolha é revisão humana.

## Limites

- **Presença, não profundidade.** Um teorema estrutural (`todasEspeciesNormativas_exaustivo`) conta igual a um
  teorema normativo.
- **Citação manual.** O inventário confere que o identificador existe. Não confere se a declaração modela de fato
  aquele dispositivo. Cada incremento revisa as citações por amostragem.
- **Recorte.** Fora dos arts. 59 a 69, as citações ainda não são sistemáticas. Os teoremas transversais citam só a
  parte do art. 60 ou do art. 62.
