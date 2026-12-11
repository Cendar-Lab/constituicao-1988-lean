# Erratas

## 09/12/2026 — cobertura do ADCT não significa formalização integral

O mapa e o cabeçalho do módulo confundiam cobertura do índice com prova do conteúdo. Nos arts. 1º–10, há duas constantes específicas do art. 10, sem teorema próprio para as regras do lote. [Comparação artigo a artigo](adct-01-a-10.md).

## 09/12/2026 — ADCT: fonte ausente não significa zero artigos

O comparador aceitava a parte permanente de 1988 isolada e atribuía 150 acréscimos ao ADCT. A comparação assimétrica agora falha. Com a fonte original do Senado, a sequência é 1–70 e a diferença de identificadores passa a 80. [Fontes e reprodução](07-comparacao-cruzada-e-evolucao.md).

## 09/12/2026 — art. 61, § 2º: linhas não são Estados

Em `ec4b6ad`, `iniciativaPopularValidaArt61P2` contava registros que atingiam o piso estadual. Cinco cópias de um mesmo registro podiam satisfazer o mínimo de cinco Estados. A correção conta identificadores estaduais distintos após aplicar o piso. O exemplo válido com cinco Estados continua compilando; o [contraexemplo](../testes/Processo6069.lean) mantém o piso nacional e o protocolo corretos para isolar a falha.

**Limite:** `estadoId` é texto, não cadastro validado de UFs. O modelo pressupõe identificadores canônicos e totais consolidados por Estado. Não deduplica assinaturas nem agrega listas parciais.

## 10/12/2026 — índice: ADCT 91 e 108 constavam vigentes

O extrator só reconhecia a revogação quando a nota do caput começava por "(Revogado". No ADCT, a Câmara grava inclusão e revogação na mesma nota: "(Artigo acrescido pela Emenda Constitucional nº 42, de 2003, e revogado pela Emenda Constitucional nº 109, de 2021)". O `cf88_parser_lib.c` passou a reconhecer essa forma, com teste que separa artigo, parágrafo e inciso. O índice foi regenerado: `revogados=5` (arts. 117, 171 e 233 e ADCT 91 e 108). O Lean já marcava os dois como revogados.

**Limite:** a EC 126/2022, art. 9º, revoga os ADCT 106, 107, 109, 110, 111, 111-A, 112 e 114 após a sanção da lei complementar do seu art. 6º. O texto compilado da Câmara mantém esses artigos com a nota "(Vide art. 9º da Emenda Constitucional nº 126, de 2022)", sem marca de revogação. O extrator não tem como inferir a condição a partir do texto. Fica para a entrega da EC 126.

## 10/12/2026 — índice e Lean: ADCT 106 a 114 constavam vigentes

A EC 126/2022, art. 9º, revogou os arts. 106, 107, 109, 110, 111, 111-A, 112 e 114 do ADCT "após a sanção da lei complementar prevista no art. 6º". A condição se cumpriu com a LC 200, sancionada em 30/08/2023. A compilação da Câmara (EC 142) ainda traz o texto dos oito artigos; a do Planalto já os marca como revogados.

Correção: as publicações originais da EC 126 e da LC 200 entraram em `fontes/` com hash no manifesto. `fontes/revogacoes-sem-nota.tsv` lista os oito artigos, e `cf88_extrair --revogacoes` só aplica cada linha se a fonte citada enumerar o artigo em "Ficam revogados ... do Ato das Disposições Constitucionais Transitórias" e se a compilação ainda o trouxer vigente. Se a Câmara passar a anotar a revogação, o CI falha até a linha sair do arquivo. O índice passou a `revogados=13`. No Lean, `adct_novo_regime_fiscal_revogado_ec126` prova os oito como não vigentes e 107-A e 113 como vigentes; `todos_artigos_revogados_cf88_marcados_nao_vigentes` virou `artigos_revogados_listados_marcados_nao_vigentes`, porque cobre uma lista, não prova que ela é completa.

**Limite:** o momento exato da revogação (sanção em 30/08/2023 ou publicação em 31/08/2023) não é modelado; o estado representado é o da EC 142, posterior às duas datas.

## 10/12/2026 — comparador: EC de inclusão dos artigos acrescidos

O relatório 1988 × EC 142 rotulava cada artigo acrescido com a maior EC citada nele, não com a que o incluiu. Erravam 7 dos 33: 29-A (EC 25/2000, aparecia EC 109), 103-B, 111-A e 130-A (EC 45/2004), 149-A (EC 39/2002), 212-A (EC 108/2020) e 246 (EC 6/1995). O `cf88_parser_lib.c` passou a guardar `ec_inclusao`, lida da primeira nota "(Artigo acrescido pela Emenda Constitucional nº N" ou "Caput do artigo acrescido pela ..." do próprio artigo; notas de parágrafo, inciso e alínea não contam. Os 33 artigos acrescidos têm nota. Artigo sem nota sai marcado como tal, com a maior EC citada. Teste no C11 cobre a nota no caput, a nota no fim do artigo e a nota de parágrafo.

**Limite:** a coluna `ec_ref` do `indice-oficial.tsv` continua sendo a maior EC citada no artigo; só o relatório do comparador mudou.

## 10/12/2026 — art. 29-A: escolha de faixa sem declaração

`tetoDespesaCamaraPorMilArt29A` aplicava o inciso I (7%) a 100.000 habitantes e o inciso VI (3,5%) a 8.000.001 sem dizer que eram escolhas. O texto não decide: 100.000 cabe nos incisos I e II, e 8.000.001 fica sem inciso se "acima de" for estrito (`FaixasArt29A.lean`, Teoremas 1 a 4; conjecturas C-05 a C-07).

Decisão do titular: "acima de 8.000.001" inclui 8.000.001, e em 100.000 vale o inciso I, o primeiro na ordem do texto (o inciso III começa em 300.001, o que indica que o II foi pensado a partir de 100.001). As duas escolhas viraram definições com nome (`leituraAdotada`, `incisoAdotado`), e `teto_segue_leitura_adotada` prova, para toda população, que o teto do modelo é o percentual do inciso adotado. As falhas do texto continuam provadas.

**Limite:** é leitura do modelo, não interpretação oficial. Não há decisão do STF nem do TCU conferida sobre os dois casos de fronteira.

## 10/12/2026 — quórum de um quinto: ADCT 114 apresentado como vigente

As docstrings de `atingeUmQuinto` e de `escada_universal_sete_quoruns_cf88` davam o ADCT, art. 114, como fonte de um quórum constitucional. O artigo foi revogado pela EC 126/2022, art. 9º (errata acima). As duas docstrings agora dizem que o degrau de 1/5 era desse artigo e que nenhum dispositivo vigente usa o quórum. A busca em `fontes/dispositivos.tsv` por "um quinto", "quinta parte" e "vinte por cento" só achou composição de tribunais, lista de antiguidade, percentuais (de receita, despesa e subsídio) e ritmos de redução. O teorema não mudou: é aritmética sobre frações.

## 10/12/2026 — medida provisória: prazo contado em dias corridos

O campo `diasUteisDeContagemForaRecesso` de `MedidaProvisoria` sugeria dias úteis. O art. 62, §§ 3º e 4º, conta 60 dias, prorrogáveis por mais 60, a partir da publicação, com suspensão durante o recesso: dias corridos. O campo passou a `diasForaRecesso`, o nome que `mpSobrestaPauta` já usava. O cálculo não mudou.

## 10/12/2026 — inventário: auxiliares de `match` contados como funções

O filtro de declarações geradas reconhecia `f.match_1`, mas não `f.match_1.splitter`, que o Lean cria quando `simp` divide um `match`. Cinco desses auxiliares entravam como funções do projeto: a `main` mostrava 540 definições, e eram 535. O filtro passou a reconhecer todo nome cujo penúltimo componente começa com `match_`. A cobertura por dispositivo não mudou.

## 10/12/2026 — art. 64: recesso tratado como interruptor da urgência

`urgenciaPRSobrestaCasaArt64` recebia "em recesso" como sim ou não e, quando era sim, desligava o trancamento. O § 4º diz outra coisa: os prazos do § 2º não correm no recesso. A contagem para e, passado o prazo, a pauta fica trancada "até que se ultime a votação". A função também não via a etapa do § 3º (10 dias para as emendas do Senado). Foi substituída por `urgenciaTrancaArt64`, que conta os dias numa linha do tempo com o recesso marcado e separa as três etapas. Os dois teoremas antigos viraram `codigo_nao_tranca_nas_etapas_do_par2` e `recesso_nao_conta_no_prazo_de_urgencia`.

**Limite:** dizer em que dia a linha do tempo de cada etapa começa (recebimento do pedido ou do projeto) fica fora do modelo.

## 10/12/2026 — art. 62, § 6º, e art. 66, § 4º: escolhas sem nome

`mpSobrestaPauta` recebia os dias fora do recesso, ou seja, suspendia no recesso os 45 dias do § 6º. O § 4º só suspende "o prazo a que se refere o § 3º", o de 60 dias. E `vetoRejeitadoArt66P4` contava a maioria absoluta de cada Casa, quando o § 4º diz "maioria absoluta dos Deputados e Senadores". As duas escolhas viraram leituras com nome (`LeituraRecessoArt62P6`, `LeituraMaioriaArt66P4`), e as conjecturas C-08 e C-10 provam que a escolha muda o resultado. O cálculo das funções antigas não mudou. O art. 64, § 4º, ganhou a mesma forma (`LeituraParagrafo4Art64`, C-09), mas ali não havia escolha anterior: o modelo antigo não tinha a etapa do § 3º.

**Limite:** a leitura a adotar em cada caso espera decisão do titular; as recomendações estão no [doc 12](12-marco2-processo-legislativo.md#observações-para-os-incrementos-3-e-6). Nenhuma fonte (regimento, resolução do Congresso ou decisão do STF) foi conferida.

## 11/12/2026 — art. 7º, XIII: teto de 40 horas tratado como vigente antes da hora

`jornadaNormalRespeitaArt7XIII` aplicava o teto de 40 horas semanais como se valesse desde a publicação da EC 141/2026, e `ec141_jornada_40h_valida_e_44h_excede` afirmava que 44 horas excedem o "novo teto". A emenda (DOU de 16/10/2026) tem transição no art. 6º: "2 (dois) meses após a publicação desta Emenda Constitucional, a duração do trabalho normal não excederá a 42 (quarenta e duas) horas semanais" e, "1 (um) ano após o decurso do prazo de que trata o inciso I", não excederá a 40. Em 11/12/2026 nenhum dos dois patamares tinha começado.

Correção: a publicação original da EC 141 entrou em `fontes/` com hash no manifesto. A função passou a receber a fase (`FaseJornadaEC141`), e `tetoSemanalArt7XIII` dá 44h, 42h ou 40h. O teorema antigo foi substituído por `jornada_44h_cabe_so_antes_do_primeiro_patamar_ec141`, `jornada_42h_valida_no_patamar_42h_invalida_no_40h_ec141` e `jornada_valida_em_fase_posterior_vale_na_anterior_ec141`. `jornada_ec141_mais_protetiva_que_1988` não mudou: compara o patamar final com 1988.

**Limite:** as 44h antes do primeiro patamar são leitura do modelo (o art. 10, II, põe o novo inciso XIII em vigor na publicação, e o art. 6º manda implementar a redução de forma progressiva, sem fixar teto para o intervalo). O modelo não calcula o dia em que cada prazo vence: a fase é informada por quem aplica. Ficam fora a compensação de horários, a ampliação da duração diária (art. 7º da EC), a exceção do art. 8º, as jornadas já fixadas em até 40h (art. 4º), o prazo dos contratos administrativos (art. 9º), a lei complementar de transição (art. 5º) e a vigência dos 2 dias de repouso do inciso XV (art. 10, I).

## 11/12/2026 — art. 17, § 8º: piso de 30% sem a proporção de candidatas

`cumprePiso30PorCentoCampanhaArt17` exigia só 30% e citava juntos os §§ 8º e 9º. O § 8º diz "no mínimo 30% (trinta por cento), proporcional ao número de candidatas": com 40% de candidatas, o modelo aceitava 35%. O § 9º trata de outra cota, a de candidaturas de pessoas pretas e pardas.

Correção: `cumprePisoCandidatasArt17P8` exige o maior entre 30% e a proporção de candidatas, e o § 9º ganhou `cumprePisoPretosPardosArt17P9`. `ate_30_por_cento_de_candidatas_vale_o_piso_art17P8` e `piso_art17P8_implica_30_por_cento` ligam o piso novo ao de 30%.

**Limite:** é leitura do modelo, não interpretação oficial. Cada chamada confere um recurso (Fundo Especial, parcela do fundo partidário ou tempo de propaganda), sem decidir se os fundos se somam. Sem candidaturas, ou com mais candidatas que candidaturas, a definição do § 8º não é cumprida. Os 30% do § 9º são lidos como piso, embora o texto não diga "no mínimo". Critérios de distribuição, âmbito de apuração da proporção, circunscrições e vigência temporal não são modelados.

## 11/12/2026 — art. 47: maioria dos presentes no lugar de maioria dos votos

`deliberacaoOrdinariaValidaArt47` exigia que os favoráveis fossem mais da metade dos presentes. O art. 47 diz: "as deliberações de cada Casa e de suas comissões serão tomadas por maioria dos votos, presente a maioria absoluta de seus membros". Com 300 presentes, 140 a favor, 120 contra e 40 abstenções, o modelo reprovava o que a leitura do texto aprova.

Correção: a definição passou a receber os votos favoráveis e contrários, exige a presença da maioria absoluta dos membros, favoráveis em número maior que contrários e a soma dos dois não maior que os presentes. Abstenção e voto em branco contam para a presença e não para a maioria; empate não aprova. Quatro teoremas novos cobrem o caso acima, o empate, a falta de presença e a preservação do que tinha maioria dos presentes.

**Limite:** a ressalva "salvo disposição constitucional em contrário" fica fora da definição; o desempate previsto em regimento (voto de qualidade) não é modelado; o modelo não exige que os presentes caibam no total de membros. `atingeMaioriaSimples` (maioria dos presentes) não mudou e continua em uso fora desta definição.

## 11/12/2026 — Título VIII: arts. 216-A, 219-A e 219-B "formalizados" sem declaração

As etiquetas `@cf88` dos arts. 216-A, 219-A e 219-B diziam `status=formalizado`, mas `OrdemSocial.lean` não tinha nenhuma declaração sobre eles. O cabeçalho do módulo também descrevia conteúdo de artigos que só tinham a etiqueta de faixa `arts-193-232`.

Correção: o módulo ganhou os 12 princípios (art. 216-A, § 1º), os 9 componentes da estrutura (§ 2º) e a exigência de leis próprias (§ 4º); as partes, finalidades e contrapartida dos instrumentos de cooperação (art. 219-A); e quem legisla sobre normas gerais e sobre peculiaridades (art. 219-B, §§ 1º e 2º), com cinco teoremas. O cabeçalho passou a listar os artigos com declaração e os 28 da faixa que só têm a etiqueta. A etiqueta de faixa não mudou.

**Limite:** princípios, componentes e finalidades são só enumerados, sem conteúdo. Não são modelados o caput e o § 3º do art. 216-A, o caput do art. 219-B (regime de colaboração e fins), o conteúdo da lei do art. 219-A nem o sentido de "concorrentemente". `false` em `atribuiCompetenciaSNCTIArt219B` significa que o art. 219-B não faz a atribuição, não que ela seja proibida.
