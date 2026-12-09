# Roteiro em ondas

A CF/88 tem 250 artigos na parte permanente mais o ADCT (Ato das Disposições Constitucionais Transitórias). O projeto avança por ondas pequenas, verificáveis e entregues em PRs limpos.

## Onda 0 — Fundação e governança (atual)
- [x] Criar repositório privado `Cendar-Lab/constituicao-1988-lean` no GitHub.
- [x] Preparar ambiente isolado na KVM 4 (`/srv/constituicao-1988-lean`).
- [x] Documentar processo, arquitetura Lean 4 + C, política de fontes e operação na KVM 4.
- [x] Implementar núcleo Lean 4 (`Estrutura`, `Deontica`, `ClausulasPetreas`) + piloto estrutural do Título I (Arts. 1º a 4º) sem `sorry`.
- [x] Implementar ferramentas em C11 (`cf88_auditar`, `cf88_hash`, `test_ferramentas`) com build estrito e ASan/UBSan.
- [x] Validar pipeline único `scripts/ci.sh` na KVM 4.

## Onda 1 — Ingestão oficial e parser em C
- Capturar e travar em `fontes/MANIFESTO.sha256` o snapshot oficial compilado da CF/88 (Planalto) com número da última EC.
- Escrever `ferramentas/c/cf88_extrair.c` em C11 para converter o texto oficial em índice estruturado de artigos, parágrafos, incisos e alíneas.
- Ampliar `cf88_auditar` para conferir cobertura contra o índice oficial extraído (percentual exato de artigos/dispositivos cobertos).
- Elevar o **Título I (Arts. 1º a 4º)** de `esboco` para `formalizado` e `revisado` contra a fonte oficial travada.

## Onda 2 — Poder Reformador e Processo Legislativo (Art. 59 a 69)
- Formalizar o processo legislativo completo (EC, LC, LO, LD, MP, DL, Resolução): iniciativa, quóruns (simples, absoluta, 3/5 em dois turnos), sanção/veto, prazos e limitações do Art. 60 (circunstanciais, formais e materiais).
- Provar propriedades verificáveis sobre aprovação, veto, derrubada de veto e inadmissibilidade de PECs (conectando com `ClausulasPetreas.lean`).
- **Por que atacar aqui cedo?** É a parte mais algorítmica e verificável da Constituição — testa toda a arquitetura de tipos e provas antes de escalar para capítulos maiores.

## Onda 3 — Organização do Estado e Competências Federativas (Título III, Arts. 18 a 43)
- Modelar repartição de competências da União, Estados, DF e Municípios (privativa, exclusiva, comum, concorrente e residual).
- Provar teoremas de detecção de invasão de competência e regras de convivência entre normas gerais da União e competência suplementar dos Estados (Art. 24).

## Onda 4 — Direitos e Garantias Fundamentais (Título II, Arts. 5º a 17)
- Formalizar garantias individuais e processuais (Art. 5º), direitos sociais (Arts. 6º a 11), nacionalidade (Arts. 12 e 13) e direitos políticos/partidos (Arts. 14 a 17 — inclusive condições de elegibilidade, idades mínimas, prazos de desincompatibilização e inelegibilidades objetivas).
- Separar rigorosamente regras objetivas de cláusulas abertas parametrizadas.

## Onda 5 — Organização dos Poderes (Título IV, Arts. 44 a 135)
- Legislativo (estrutura, imunidades, TCU), Executivo (eleição, sucessão, responsabilidades, ministros), Judiciário (competências originárias e recursais de STF, STJ e demais órgãos) e Funções Essenciais à Justiça.

## Onda 6 — Demais Títulos (V a IX) e ADCT
- Defesa do Estado e Instituições Democráticas (Título V).
- Tributação e Orçamento (Título VI — incluindo regras pós-Reforma Tributária conforme snapshot travado).
- Ordem Econômica, Ordem Social, Disposições Gerais (Títulos VII a IX) e disposições vigentes do ADCT.
- Auditoria transversal de referências cruzadas e consistência global.
