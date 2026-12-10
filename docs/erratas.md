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
