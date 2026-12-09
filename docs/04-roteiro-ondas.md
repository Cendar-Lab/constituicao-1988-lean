# Roteiro em ondas

A CF/88 tem 250 artigos na parte permanente mais o ADCT (Ato das Disposições Constitucionais Transitórias). O projeto avança por ondas pequenas, verificáveis e entregues em PRs limpos.

## Onda 0 — Fundação e governança (concluída)
- [x] Criar repositório privado `Cendar-Lab/constituicao-1988-lean` no GitHub.
- [x] Preparar ambiente isolado na KVM 4 (`/srv/constituicao-1988-lean`).
- [x] Documentar processo, arquitetura Lean 4 + C, política de fontes e operação na KVM 4.
- [x] Implementar núcleo Lean 4 (`Estrutura`, `Deontica`, `ClausulasPetreas`) + piloto estrutural do Título I (Arts. 1º a 4º) sem `sorry`.
- [x] Implementar ferramentas em C11 (`cf88_auditar`, `cf88_hash`, `test_ferramentas`) com build estrito e ASan/UBSan.
- [x] Validar pipeline único `scripts/ci.sh` na KVM 4.

## Onda 1 — Ingestão oficial e parser em C (concluída)
- [x] Capturar e travar em `fontes/MANIFESTO.sha256` os snapshots oficiais da Câmara dos Deputados (publicação original de 05/10/1988 e texto compilado vigente até a EC 142, de 03/12/2026).
- [x] Escrever `ferramentas/c/cf88_extrair.c` + `cf88_parser_lib.[ch]` em C11 para gerar `fontes/indice-oficial.tsv` (278 artigos permanentes + 150 do ADCT; validado também contra os 245 artigos da redação original de 1988).
- [x] Ampliar `cf88_auditar` com `--manifesto` e `--indice` para validar fontes travadas e calcular cobertura real.
- [x] Elevar o Núcleo (com suporte a artigos com letra como Art. 156-A) e o **Título I (Arts. 1º a 4º)** para `formalizado` contra a fonte oficial travada.

## Onda 2 — Poder Reformador e Processo Legislativo (Art. 59 a 69) (concluída)
- [x] Formalizar aritmética exata de quóruns constitucionais (`Quoruns.lean`: maioria simples, absoluta, 1/3, 3/5, mais da metade das Assembleias e iniciativa popular 1% / 5 Estados / 0,3%) sem ponto flutuante.
- [x] Formalizar os **Arts. 59 a 69 completos** (`DisposicaoGeral.lean`, `EmendaConstitucional.lean`, `MedidasProvisorias.lean` com EC 32/2001, e `Leis.lean` com EC 18/1998, EC 32/2001 e EC 76/2013).
- [x] Provar teoremas normativos e comparativos verificados pelo kernel do Lean 4 (limites circunstanciais/materiais de PEC, prazos de MP 45/60/120d, veto parcial e rejeição por maioria absoluta bicameral, contraste Art. 60 § 5º vs. Art. 67, vedação comum a LC em MP e Lei Delegada).

## Onda 3 — Organização do Estado e Competências Federativas (Título III, Arts. 18 a 43 e 29-A) (concluída)
- [x] Formalizar Federação, vedações, bens da União e repartição completa de competências (`FederacaoECompetencias.lean`, Arts. 18 a 24 — até EC 142/2026: 26 exclusivas, 31 privativas + delegação por LC, 15 comuns, 20 concorrentes + §§ 1º–4º).
- [x] Formalizar Estados, Municípios, DF e Territórios (`EntesFederados.lean`, Arts. 25 a 33 e 29-A — fórmula exata de Deputados Estaduais, 24 faixas de Vereadores, teto composto de subsídio, faixas do Art. 29-A e EC 139/2026).
- [x] Formalizar Intervenção Federal e Estadual (`Intervencao.lean`, Arts. 34 a 36 — princípios sensíveis, provocação no STF/PGR, prazo de 24h e ligação inter-títulos com o Art. 60, § 1º).
- [x] Formalizar Administração Pública, Servidores, RPPS, Militares e Regiões (`AdministracaoPublica.lean`, Arts. 37 a 43 — LIMPE, teto/subteto 90,25%, acumulação com EC 138/2025, mandato eletivo, RPPS com EC 103/2019, EC 140/2026 e EC 142/2026, estabilidade e incentivos regionais com EC 132/2023).

## Onda 4 — Direitos e Garantias Fundamentais (Título II, Arts. 5º a 17) (concluída)
- [x] Formalizar Direitos e Garantias Individuais e Coletivos (`DireitosEGarantiasIndividuais.lean`, Art. 5º completo — inviolabilidades, garantias penais/extradição, remédios constitucionais, proteção de dados EC 115/2022, regime penal especial e tutela às vítimas EC 142/2026, equivalência de tratados de direitos humanos ao rito do Art. 60 § 2º e ligação com cláusula pétrea).
- [x] Formalizar Direitos Sociais (`DireitosSociais.lean`, Arts. 6º a 11 — 11 direitos + renda básica EC 114/2021, jornada de 8h/40h e regime compensatório da EC 141/2026, adicional de 50% e terço de férias, proteção ao trabalho do menor, sindicatos e representante em empresas > 200 empregados).
- [x] Formalizar Nacionalidade, Direitos Políticos e Partidos (`NacionalidadeEDireitosPoliticos.lean`, Arts. 12 a 17 — natos/naturalizados, proteção contra apatridia EC 131/2023, regimes de voto e elegibilidade, prisão provisória no Art. 15 III-A EC 142/2026, anualidade eleitoral, cláusula de barreira EC 97/2017 e cotas de 5%/30% mulheres e 30% pretos e pardos EC 117/2022 e EC 133/2024).

## Onda 5 — Organização dos Poderes (Título IV, Arts. 44 a 135, 103-A, 103-B, 111-A e 130-A) (concluída)
- [x] Formalizar Poder Legislativo e TCU (`PoderLegislativoETCU.lean`, Arts. 44–58 e 70–75 — Congresso, pisos/tetos de bancada ligados ao Art. 27, impeachment 2/3, imunidades, CPI 1/3, EC 122/2022, EC 132/2023, EC 139/2026 e EC 142/2026).
- [x] Formalizar Poder Executivo (`PoderExecutivo.lean`, Arts. 76–91 — eleição, posse em 5/jan EC 111/2021, linha sucessória inteiramente ligada ao rol de brasileiro nato do Art. 12 § 3º, dupla vacância 90d/30d, delegações do Art. 84, impeachment e Conselhos).
- [x] Formalizar Poder Judiciário (`PoderJudiciario.lean`, Arts. 92–126 + `103-A`, `103-B`, `111-A` e Art. 117 revogado EC 24/1999 — STF/Súmula Vinculante 8 de 11, CNJ 15 membros, STJ e filtro de relevância EC 125/2022, 9 faixas de precatórios EC 136/2025, TRFs/TST/TSE/TREs/STM e TJM).
- [x] Formalizar Funções Essenciais à Justiça (`FuncoesEssenciaisJustica.lean`, Arts. 127–135 + `130-A` — MP, CNMP 14 membros com limite da EC 142/2026, AGU/PGEs, Advocacia e Defensoria Pública).

## Onda 6 — Demais Títulos (V a IX), ADCT e Auditoria Transversal (concluída — 100% da CF/88)
- [x] Formalizar Defesa do Estado e Instituições Democráticas (`TituloV/DefesaDoEstado.lean`, Arts. 136–144, `144-A` e `144-B` — Estado de Defesa/Sítio ligados ao Art. 60 § 1º, Forças Armadas e Segurança Pública pós-**EC 142/2026**: polícias municipais, SUSP, Sistema de Políticas Penais e repasse obrigatório de 50% do FNSP/FUNPEN).
- [x] Formalizar Tributação e Orçamento (`TituloVI/SistemaTributario.lean` e `FinancasEOrcamentos.lean`, Arts. 145–169 + 17 artigos letrados — 5 princípios da EC 132/2023, anterioridades coerentes com Art. 62 § 2º, imunidade IPVA ≥ 20 anos da EC 137/2025, IBS e quórum duplo do Comitê Gestor, somas exatas de repartição e FNDR, emendas impositivas 1,55%+0,45%=2,00%, transferência especial ≥ 70% capital, Regra de Ouro, crédito extraordinário ligado ao Art. 62 § 1º I "d", gatilhos de 85%/95% e calamidade nacional).
- [x] Formalizar Ordem Econômica e Financeira (`TituloVII/OrdemEconomicaEFinanceira.lean`, Arts. 170–192 — incluindo Art. 171 revogado pela EC 6/1995, plano diretor > 20.000 hab., usucapião urbano/rural, imprescritibilidade de imóvel público e reforma agrária).
- [x] Formalizar Ordem Social (`TituloVIII/OrdemSocial.lean`, Arts. 193–232 + `212-A`, `216-A`, `219-A`, `219-B` — seguridade/CBS, saúde/SUS e regime efetivo + aposentadoria especial de ACS/ACE da **EC 140/2026**, Fundeb permanente 23% com tempo integral 4% da EC 135/2024, comunicação social, meio ambiente, inimputabilidade < 18 anos e terras indígenas).
- [x] Formalizar Disposições Constitucionais Gerais (`TituloIX/DisposicoesGerais.lean`, Arts. 233–250 — incluindo Art. 233 revogado pela EC 28/2000, criação de Estados, PIS/PASEP 28% BNDES e piso 1,5 SM EC 135/2024, expropriação sem indenização por trabalho escravo/psicotrópicos e janela do Art. 246).
- [x] Formalizar ADCT completo (`ADCT/DisposicoesTransitorias.lean`, 150 artigos: Arts. 1º–140 + 10 artigos letrados — ZFM até 2073, DRU/DRE/DRM com EC 136/2025 e EC 142/2026, revogações dos Arts. 91 e 108, parcelamento previdenciário 300 meses, transição da Reforma Tributária 2026–2078 e blindagem/escalonamento do Fundo Social para segurança pública da EC 142/2026).
- [x] Implementar Auditoria de Consistência Transversal (`AuditoriaTransversal.lean`) com provas mecânicas inter-títulos verificadas pelo kernel do Lean 4 e cobertura **278/278 permanentes (100,00%)** e **150/150 ADCT (100,00%)**.

## Onda 7 — Refinamento Formal, Comparação Cruzada e Documentação Didática (concluída)
- [x] Enriquecer o ferramental em C11 sem adicionar novos binários: métricas de profundidade formal (`teoremas/lemas`, `definições`, `tipos`) no `cf88_auditar` e comparador diacrônico automático (`--comparar`) no `cf88_extrair` (1988 Original ↔ EC 142/2026), com testes ASan/UBSan integrados ao `scripts/ci.sh`.
- [x] Aprofundar `Quoruns.lean` com o predicado fracionário genérico `atingeFracao`, monotonicidade universal e cadeia de implicação entre os 7 quóruns constitucionais (`2/3 → 3/5 → maioria absoluta → 2/5 → 1/3 → 1/5 → 1/10`).
- [x] Criar `Constituicao1988/EvolucaoDiacronica.lean` com provas universais comparando a redação de 05/10/1988 e a vigente na EC 142/2026 (jornada 44h→40h, idade `<65`→`<70`, posse 5/jan < 6/jan, ZFM 85 anos, queda linear universal da transição do IBS em 2033–2077, EC 131 e EC 142).
- [x] Aprofundar `AuditoriaTransversal.lean` com motor de indução estrutural `escada_monotona` provando monotonicidade universal das 24 faixas de Vereadores (Art. 29, IV) e 9 faixas de Precatórios (Art. 100, § 23), bicondicional do Art. 60 § 1º e cadeia universal de nacionalidade originária.
- [x] Publicar documentação didática e de referência cruzada (`docs/06-guia-didatico-lean-cf88.md` e `docs/07-comparacao-cruzada-e-evolucao.md`).

## Próximos horizontes (maturação contínua)
- Revisão independente (`formalizado` → `revisado` → `auditado`) por Título, começando pelos núcleos de maior densidade normativa (Título II, Título IV e Título VI).
- Aprofundamento inciso a inciso e formalização separada de teses de repercussão geral/ADIs como `HipoteseInterpretativa` explícita.
