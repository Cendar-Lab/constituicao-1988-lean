# Roteiro em ondas

A CF/88 tem 250 artigos na parte permanente mais o ADCT (Ato das Disposições Constitucionais Transitórias). O projeto avança por ondas pequenas, verificáveis e entregues em PRs limpos.

## Onda 0 — Fundação e governança (atual)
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

## Onda 5 — Organização dos Poderes (Título IV, Arts. 44 a 135) (próxima)
- Legislativo (estrutura, imunidades, TCU), Executivo (eleição, sucessão, responsabilidades, ministros), Judiciário (competências originárias e recursais de STF, STJ e demais órgãos) e Funções Essenciais à Justiça.

## Onda 6 — Demais Títulos (V a IX) e ADCT
- Defesa do Estado e Instituições Democráticas (Título V).
- Tributação e Orçamento (Título VI — incluindo regras pós-Reforma Tributária conforme snapshot travado).
- Ordem Econômica, Ordem Social, Disposições Gerais (Títulos VII a IX) e disposições vigentes do ADCT.
- Auditoria transversal de referências cruzadas e consistência global.
