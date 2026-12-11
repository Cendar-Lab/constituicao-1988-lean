# Roteiro em ondas

A CF/88 tem 250 artigos na parte permanente mais o ADCT (Ato das Disposições Constitucionais Transitórias). O projeto avança por ondas pequenas, verificáveis e entregues em PRs limpos.

Este arquivo tem duas partes: **etapas realizadas** (histórico, sem apagar nada) e **próximas etapas** (com critério de aceite).
O diagnóstico que fundamenta a ordem está em [09-diagnostico-2026-12-10.md](09-diagnostico-2026-12-10.md).

## Etapas realizadas

> **Ressalva medida em 10/12/2026, sobre `e91e737`.** O "100%" das Ondas 6 e 7 é cobertura do índice oficial por etiquetas `@cf88`
> (385 dos 428 artigos entram por etiqueta de faixa). Dos 292 teoremas, 127 têm quantificador e 165 são verificações
> fechadas; o ADCT tem 8 verificações e nenhum teorema. Detalhes em [09](09-diagnostico-2026-12-10.md), seção 3.

### Onda 0 — Fundação e governança (concluída)
- [x] Criar repositório privado `Cendar-Lab/constituicao-1988-lean` no GitHub.
- [x] Preparar ambiente isolado na KVM 4 (`/srv/constituicao-1988-lean`).
- [x] Documentar processo, arquitetura Lean 4 + C, política de fontes e operação na KVM 4.
- [x] Implementar núcleo Lean 4 (`Estrutura`, `Deontica`, `ClausulasPetreas`) + piloto estrutural do Título I (Arts. 1º a 4º) sem `sorry`.
- [x] Implementar ferramentas em C11 (`cf88_auditar`, `cf88_hash`, `test_ferramentas`) com build estrito e ASan/UBSan.
- [x] Validar pipeline único `scripts/ci.sh` na KVM 4.

### Onda 1 — Ingestão oficial e parser em C (concluída)
- [x] Capturar e travar em `fontes/MANIFESTO.sha256` os snapshots oficiais da Câmara dos Deputados (publicação original de 05/10/1988 e texto compilado vigente até a EC 142, de 03/12/2026).
- [x] Escrever `ferramentas/c/cf88_extrair.c` + `cf88_parser_lib.[ch]` em C11 para gerar `fontes/indice-oficial.tsv` (278 artigos permanentes + 150 do ADCT; validado também contra os 245 artigos da redação original de 1988).
- [x] Ampliar `cf88_auditar` com `--manifesto` e `--indice` para validar fontes travadas e calcular cobertura real.
- [x] Elevar o Núcleo (com suporte a artigos com letra como Art. 156-A) e o **Título I (Arts. 1º a 4º)** para `formalizado` contra a fonte oficial travada.

### Onda 2 — Poder Reformador e Processo Legislativo (Art. 59 a 69) (concluída)
- [x] Formalizar aritmética exata de quóruns constitucionais (`Quoruns.lean`: maioria simples, absoluta, 1/3, 3/5, mais da metade das Assembleias e iniciativa popular 1% / 5 Estados / 0,3%) sem ponto flutuante.
- [x] Formalizar os **Arts. 59 a 69 completos** (`DisposicaoGeral.lean`, `EmendaConstitucional.lean`, `MedidasProvisorias.lean` com EC 32/2001, e `Leis.lean` com EC 18/1998, EC 32/2001 e EC 76/2013).
- [x] Provar teoremas normativos e comparativos verificados pelo kernel do Lean 4 (limites circunstanciais/materiais de PEC, prazos de MP 45/60/120d, veto parcial e rejeição por maioria absoluta bicameral, contraste Art. 60 § 5º vs. Art. 67, vedação comum a LC em MP e Lei Delegada).

### Onda 3 — Organização do Estado e Competências Federativas (Título III, Arts. 18 a 43 e 29-A) (concluída)
- [x] Formalizar Federação, vedações, bens da União e repartição completa de competências (`FederacaoECompetencias.lean`, Arts. 18 a 24 — até EC 142/2026: 26 exclusivas, 31 privativas + delegação por LC, 15 comuns, 20 concorrentes + §§ 1º–4º).
- [x] Formalizar Estados, Municípios, DF e Territórios (`EntesFederados.lean`, Arts. 25 a 33 e 29-A — fórmula exata de Deputados Estaduais, 24 faixas de Vereadores, teto composto de subsídio, faixas do Art. 29-A e EC 139/2026).
- [x] Formalizar Intervenção Federal e Estadual (`Intervencao.lean`, Arts. 34 a 36 — princípios sensíveis, provocação no STF/PGR, prazo de 24h e ligação inter-títulos com o Art. 60, § 1º).
- [x] Formalizar Administração Pública, Servidores, RPPS, Militares e Regiões (`AdministracaoPublica.lean`, Arts. 37 a 43 — LIMPE, teto/subteto 90,25%, acumulação com EC 138/2025, mandato eletivo, RPPS com EC 103/2019, EC 140/2026 e EC 142/2026, estabilidade e incentivos regionais com EC 132/2023).

### Onda 4 — Direitos e Garantias Fundamentais (Título II, Arts. 5º a 17) (concluída)
- [x] Formalizar Direitos e Garantias Individuais e Coletivos (`DireitosEGarantiasIndividuais.lean`, Art. 5º completo — inviolabilidades, garantias penais/extradição, remédios constitucionais, proteção de dados EC 115/2022, regime penal especial e tutela às vítimas EC 142/2026, equivalência de tratados de direitos humanos ao rito do Art. 60 § 2º e ligação com cláusula pétrea).
- [x] Formalizar Direitos Sociais (`DireitosSociais.lean`, Arts. 6º a 11 — 11 direitos + renda básica EC 114/2021, jornada de 8h com transição 44h/42h/40h e regime compensatório da EC 141/2026, adicional de 50% e terço de férias, proteção ao trabalho do menor, sindicatos e representante em empresas > 200 empregados).
- [x] Formalizar Nacionalidade, Direitos Políticos e Partidos (`NacionalidadeEDireitosPoliticos.lean`, Arts. 12 a 17 — natos/naturalizados, proteção contra apatridia EC 131/2023, regimes de voto e elegibilidade, prisão provisória no Art. 15 III-A EC 142/2026, anualidade eleitoral, cláusula de barreira EC 97/2017 e cotas de 5% (§ 7º), de 30% ou da proporção de candidatas, a que for maior (§ 8º), e de 30% para pretos e pardos (§ 9º), EC 117/2022 e EC 133/2024).

### Onda 5 — Organização dos Poderes (Título IV, Arts. 44 a 135, 103-A, 103-B, 111-A e 130-A) (concluída)
- [x] Formalizar Poder Legislativo e TCU (`PoderLegislativoETCU.lean`, Arts. 44–58 e 70–75 — Congresso, pisos/tetos de bancada ligados ao Art. 27, impeachment 2/3, imunidades, CPI 1/3, EC 122/2022, EC 132/2023, EC 139/2026 e EC 142/2026).
- [x] Formalizar Poder Executivo (`PoderExecutivo.lean`, Arts. 76–91 — eleição, posse em 5/jan EC 111/2021, linha sucessória inteiramente ligada ao rol de brasileiro nato do Art. 12 § 3º, dupla vacância 90d/30d, delegações do Art. 84, impeachment e Conselhos).
- [x] Formalizar Poder Judiciário (`PoderJudiciario.lean`, Arts. 92–126 + `103-A`, `103-B`, `111-A` e Art. 117 revogado EC 24/1999 — STF/Súmula Vinculante 8 de 11, CNJ 15 membros, STJ e filtro de relevância EC 125/2022, 9 faixas de precatórios EC 136/2025, TRFs/TST/TSE/TREs/STM e TJM).
- [x] Formalizar Funções Essenciais à Justiça (`FuncoesEssenciaisJustica.lean`, Arts. 127–135 + `130-A` — MP, CNMP 14 membros com limite da EC 142/2026, AGU/PGEs, Advocacia e Defensoria Pública).

### Onda 6 — Demais Títulos (V a IX), ADCT e Auditoria Transversal (concluída — 100% da CF/88)
- [x] Formalizar Defesa do Estado e Instituições Democráticas (`TituloV/DefesaDoEstado.lean`, Arts. 136–144, `144-A` e `144-B` — Estado de Defesa/Sítio ligados ao Art. 60 § 1º, Forças Armadas e Segurança Pública pós-**EC 142/2026**: polícias municipais, SUSP, Sistema de Políticas Penais e repasse obrigatório de 50% do FNSP/FUNPEN).
- [x] Formalizar Tributação e Orçamento (`TituloVI/SistemaTributario.lean` e `FinancasEOrcamentos.lean`, Arts. 145–169 + 17 artigos letrados — 5 princípios da EC 132/2023, anterioridades coerentes com Art. 62 § 2º, imunidade IPVA ≥ 20 anos da EC 137/2025, IBS e quórum duplo do Comitê Gestor, somas exatas de repartição e FNDR, emendas impositivas 1,55%+0,45%=2,00%, transferência especial ≥ 70% capital, Regra de Ouro, crédito extraordinário ligado ao Art. 62 § 1º I "d", gatilhos de 85%/95% e calamidade nacional).
- [x] Formalizar Ordem Econômica e Financeira (`TituloVII/OrdemEconomicaEFinanceira.lean`, Arts. 170–192 — incluindo Art. 171 revogado pela EC 6/1995, plano diretor > 20.000 hab., usucapião urbano/rural, imprescritibilidade de imóvel público e reforma agrária).
- [x] Formalizar parte da Ordem Social (`TituloVIII/OrdemSocial.lean`; 28 artigos da faixa só têm etiqueta, ver o cabeçalho do módulo; Arts. 193–232 + `212-A`, `216-A`, `219-A`, `219-B` — seguridade/CBS, saúde/SUS e regime efetivo + aposentadoria especial de ACS/ACE da **EC 140/2026**, Fundeb permanente 23% com tempo integral 4% da EC 135/2024, comunicação social, meio ambiente, inimputabilidade < 18 anos e terras indígenas).
- [x] Formalizar Disposições Constitucionais Gerais (`TituloIX/DisposicoesGerais.lean`, Arts. 233–250 — incluindo Art. 233 revogado pela EC 28/2000, criação de Estados, PIS/PASEP 28% BNDES e piso 1,5 SM EC 135/2024, expropriação sem indenização por trabalho escravo/psicotrópicos e janela do Art. 246).
- [x] Formalizar ADCT completo (`ADCT/DisposicoesTransitorias.lean`, 150 artigos: Arts. 1º–140 + 10 artigos letrados — ZFM até 2073, DRU/DRE/DRM com EC 136/2025 e EC 142/2026, revogações dos Arts. 91 e 108, parcelamento previdenciário 300 meses, transição da Reforma Tributária 2026–2078 e blindagem/escalonamento do Fundo Social para segurança pública da EC 142/2026).
- [x] Implementar Auditoria de Consistência Transversal (`AuditoriaTransversal.lean`) com provas mecânicas inter-títulos verificadas pelo kernel do Lean 4 e cobertura **278/278 permanentes (100,00%)** e **150/150 ADCT (100,00%)**.

### Onda 7 — Refinamento Formal, Comparação Cruzada e Documentação Didática (concluída)
- [x] Enriquecer o ferramental em C11 sem adicionar novos binários: métricas de profundidade formal (`teoremas/lemas`, `definições`, `tipos`) no `cf88_auditar` e comparador diacrônico automático (`--comparar`) no `cf88_extrair` (1988 Original ↔ EC 142/2026), com testes ASan/UBSan integrados ao `scripts/ci.sh`.
- [x] Aprofundar `Quoruns.lean` com o predicado fracionário genérico `atingeFracao`, monotonicidade universal e cadeia de implicação entre os 7 quóruns constitucionais (`2/3 → 3/5 → maioria absoluta → 2/5 → 1/3 → 1/5 → 1/10`).
- [x] Criar `Constituicao1988/EvolucaoDiacronica.lean` com provas universais comparando a redação de 05/10/1988 e a vigente na EC 142/2026 (jornada 44h→40h no patamar final, idade `<65`→`<70`, posse 5/jan < 6/jan, ZFM 85 anos, queda linear universal da transição do IBS em 2033–2077, EC 131 e EC 142).
- [x] Aprofundar `AuditoriaTransversal.lean` com motor de indução estrutural `escada_monotona` provando monotonicidade universal das 24 faixas de Vereadores (Art. 29, IV) e 9 faixas de Precatórios (Art. 100, § 23), bicondicional do Art. 60 § 1º e cadeia universal de nacionalidade originária.
- [x] Publicar documentação didática e de referência cruzada (`docs/06-guia-didatico-lean-cf88.md` e `docs/07-comparacao-cruzada-e-evolucao.md`).

### Revisão de 09/12/2026 (mesclada em 10/12/2026)
- [x] PR #3 `docs/revisao-art60`: limites da prova do art. 60 e roteiro de validação. Mesclado em 10/12/2026 (`e340099`).
- [x] PR #4 `feat/promulgacao-pec`: aprovação separada da promulgação, `docs/erratas.md`, fonte do ADCT original, ADCT arts. 3º, 6º e 10, testes de rastreio. Mesclado em 10/12/2026 (`33703dc`).
- [x] Plano de execução e revisão (Drive): P0 da vigência do ADCT, piloto de remissões e revisão semântica. Patch P0 aplicado em 10/12/2026.

### Diagnóstico e convenção D/T/P/C (10/12/2026)
- [x] Diagnóstico medido ([09](09-diagnostico-2026-12-10.md)) e pesquisa de paralelos ([11](11-paralelos-formalizacao-de-leis.md)).
- [x] Convenção Definição / Hipótese / Teorema / Verificação / Prova / Conjectura ([10](10-definicoes-teoremas-provas-conjecturas.md)).
- [x] `Nucleo/Conjecturas.lean` e `CatalogoConjecturas.lean`: 7 conjecturas com situação conferida pelo kernel (3 provadas, 3 refutadas, 1 aberta).
- [x] Exemplos trabalhados: dupla revisão do art. 60, § 4º (`PoderReformador.lean`) e faixas do art. 29-A (`FaixasArt29A.lean`).
- [x] Inventário em Lean (`ferramentas/lean/Inventario.lean`, `scripts/inventario.sh`): teoremas × verificações, dependências de prova, conjecturas e axiomas.

### Marco 2, incremento 1 — medição por dispositivo (10/12/2026)
- [x] `fontes/dispositivos.tsv`: 3.498 dispositivos (caput, parágrafos, incisos e alíneas) extraídos em C11 da fonte travada, com identificador LexML e vigência; o CI confere a reprodução byte a byte.
- [x] Parágrafo `Dispositivos:` em 178 declarações que formalizam os arts. 59 a 69, inclusive teoremas transversais de outros títulos.
- [x] Inventário no `ci.sh`: falha com citação inexistente e grava a cobertura por dispositivo. Linha de base dos arts. 59 a 69: 35 com teorema, 43 só definição, 3 sem declaração ([Marco 2](12-marco2-processo-legislativo.md)).

### Marco 2, incremento 2 — representação completa e trava no CI (10/12/2026)
- [x] Art. 66, § 5º (`desfechoApreciacaoVetoArt66P5`, com `veto_vai_a_promulgacao_sse_rejeitado`) e art. 68, caput e § 2º (`DelegacaoLegislativa`, com `delegacao_valida_sse`), com exemplos admitidos e barrados.
- [x] Teoremas gerais para o art. 68, §§ 1º (com os incisos) e 3º: o art. 68 inteiro tem teorema.
- [x] Trava no inventário (`recortesTravados`): nos arts. 59 a 69, todo dispositivo vigente precisa de definição ou tipo que o cite; o teste de mutação derrubou o CI. Contagem: 44 com teorema, 37 só definição, 0 sem declaração.
- [x] Correções registradas em [erratas](erratas.md): quórum de um quinto (ADCT 114 revogado), campo `diasForaRecesso` da medida provisória e auxiliares `match_N.splitter` fora da contagem de definições.

### Marco 2, incremento 3, parte 1 — teoremas para as travas de pauta (10/12/2026)
- [x] `Nucleo/Prazos.lean`: linha do tempo com dias de recesso e lemas de contagem.
- [x] Art. 62, §§ 3º, 4º e 7º; art. 64, caput e §§ 1º a 3º; art. 66, caput e §§ 1º a 3º, 6º e 7º; art. 61, § 2º: teoremas gerais, com exemplos admitidos e barrados. As três travas de pauta do Marco 1 têm teorema.
- [x] Três leituras com nome (recesso no art. 62, § 6º; alcance do art. 64, § 4º; maioria do art. 66, § 4º) e conjecturas C-08 a C-10, refutadas. A escolha entre as leituras espera o titular ([doc 12](12-marco2-processo-legislativo.md#observações-para-os-incrementos-3-e-6)).
- [x] Contagem: 58 com teorema, 23 só definição. Correções em [erratas](erratas.md).

## Próximas etapas

### Marcos (ordem do titular em 10/12/2026: 2 → 1 → 4 → 3)

As ondas abaixo continuam valendo como lista de trabalho; os marcos dizem a ordem.

- [ ] **Marco 2 — processo legislativo completo (arts. 59 a 69):** critério de pronto, linha de base e incrementos em [doc 12](12-marco2-processo-legislativo.md). Representação completa e travada no CI desde o incremento 2. Próximo: teoremas para os 23 dispositivos que ainda só têm definição (incremento 3, parte 2: iniciativa, art. 62, arts. 63, 65 e 67).
- [ ] **Marco 1 — achado real provado em Lean:** candidata principal é a pauta com várias travas (art. 62, § 6º; art. 64, § 2º; art. 66, § 6º). Precedentes a conferir antes de afirmar qualquer coisa: MS 27.931 e MS 31.816 no STF.
- [ ] **Marco 4 — linha do tempo das emendas:** vigência por data (Onda 9), começando pelo art. 60, § 1º, contra as intervenções federais de 2018 (RJ e RR) e de 2023 (DF). Datas ainda não conferidas.
- [ ] **Marco 3 — auditoria de respostas de IA:** usa os marcos anteriores como base de conferência; sem data.

### Consolidação (antes da Onda 8)
- [x] Titular decide os PRs #3 e #4: mesclados em 10/12/2026, junto com o #5, com CI verde a cada passo.
- [x] Aplicar o patch P0: ADCT 91 e 108 revogados (EC 109/2021 e EC 113/2021), corrigido no C11 com testes; índice regenerado byte a byte (`revogados=5`). Feito em 10/12/2026; ver [erratas](erratas.md).
- [x] Entrega separada: ADCT 106, 107, 109, 110, 111, 111-A, 112 e 114 revogados pela EC 126/2022, art. 9º (após a LC 200/2023), com 107-A e 113 como controles. O teorema virou `artigos_revogados_listados_marcados_nao_vigentes` (13 artigos). Feito em 10/12/2026; ver [erratas](erratas.md).
- [x] Comparador: usar a EC de inclusão nos artigos acrescidos (errava 29-A, 103-B, 111-A, 130-A, 149-A, 212-A e 246), com teste. Feito em 10/12/2026; ver [erratas](erratas.md).
- [x] Errata do art. 29-A e decisão sobre a leitura de "acima de" (C-06 × C-07). Decisão do titular em 10/12/2026: inciso I em 100.000 e "acima de" inclusivo; `teto_segue_leitura_adotada` prova que o teto do modelo segue essa leitura. Ver [erratas](erratas.md).
- [x] Jornada semanal: patamar de 42h e de 40h da EC 141/2026 com parâmetro de fase (11/12/2026).
- [ ] Jornada semanal: calcular a fase a partir da data.
- [x] Métricas honestas no README: cobertura do índice e profundidade lado a lado (PR #5).
- [ ] Métricas honestas no NotebookLM (o caderno é público).
- [x] Inventário dentro do `ci.sh` (10/12/2026, com a conferência das citações de dispositivos).

Aceite: CI verde na KVM 4; índice com as revogações certas; `scripts/inventario.sh` sem axioma fora da lista; README com cobertura do índice e profundidade lado a lado.

### Onda 8 — Remissões (piloto nos arts. 5º, 60 e 67)
- [ ] `cf88_extrair --remissoes`: arestas com parte, artigo, granularidade (caput, parágrafo, inciso), trecho de origem e fonte. Separar remissão literal, nota editorial, remissão externa e associação temática.
- [ ] Chave com a parte (`permanente:5` × `adct:5`).
- [ ] Remissões como valores Lean, com teorema de que todas apontam para dispositivo existente e em vigor (modelo do lean-us-law).

Aceite: nos três artigos, a única aresta literal é permanente:5/XLVII/a → permanente:84/XIX; controles ADCT 5 → CF 16 e 77 e ADCT 60 → CF 212-A; nenhuma aresta tirada de nota editorial; teorema de resolução compila.

### Onda 9 — Texto como dado e conferência de citação
- [ ] O extrator em C11 gera o texto de cada dispositivo como valor Lean, com o SHA-256 da fonte no cabeçalho.
- [ ] Teorema por módulo: todo trecho citado em docstring ou regra ocorre palavra por palavra no dispositivo.
- [ ] Números por extenso conferidos pelo kernel ("3/5 (três quintos)", "100.000 (cem mil)").
- [ ] Vigência por dispositivo e data (evento de emenda) no lugar do `vigente` booleano.

Aceite: citações dos exemplos do art. 60 e do art. 29-A conferidas pelo kernel; todo número por extenso da CF/88 conferido ou registrado como falha.

### Onda 10 — Camada de regras tipadas
- [ ] `Norma` com modalidade (dever, proibição, permissão, poder, imunidade) separada do tipo de dispositivo, e campos quem, o quê, condição, exceção com prioridade, prazo, valor, remissões e citação.
- [ ] Piloto nos arts. 60 a 69, com conjectura de consistência: nenhum par de regras exige e proíbe o mesmo ato.
- [ ] Jurisprudência do STF (ADI, súmula vinculante, repercussão geral) em camada separada, como hipótese interpretativa.

Aceite: toda regra do piloto com citação conferida (Onda 9) e ao menos uma conjectura de consistência resolvida.

### Onda 11 — Conjecturas transversais e falhas
- [ ] Provar C-03 (precedência da retirada no art. 60, § 4º).
- [ ] Competências (arts. 21 a 24): toda matéria listada tem ente competente; sobreposições viram conjecturas.
- [ ] Sucessão (art. 80): o texto não diz quem assume se o Vice e os presidentes da Câmara, do Senado e do STF estiverem impedidos.
- [ ] Anterioridades tributárias (art. 150, III, b e c) como datas de calendário.
- [ ] Prazos de medida provisória com recesso (art. 62, §§ 3º, 4º e 7º).
- [ ] Prazos vencidos do ADCT ainda redigidos como vigentes; numeração conferida pela LC 95/1998.
- [ ] Falhas registradas por família (remissão, numeração, redação, lógica, desatualização) e evidência (provada, mecânica, leitura).

Aceite: cada item vira conjectura no catálogo, aberta ou resolvida; nenhuma falha sem evidência.

### Onda 12 — Revisão independente e documentação navegável
- [ ] Revisão por Título em sessão limpa (`formalizado` → `revisado`), começando pelos Títulos II, IV e VI.
- [ ] Duas leituras independentes concordando para tudo que não é prova.
- [ ] Documentação HTML com doc-gen4 e avaliação de Verso Blueprint ou LeanArchitect em pacote separado.

Aceite: primeiro Título `revisado` com parecer registrado; HTML gerado na KVM 4, sem Python.

Abrir o repositório ao público continua dependendo de decisão do titular.
