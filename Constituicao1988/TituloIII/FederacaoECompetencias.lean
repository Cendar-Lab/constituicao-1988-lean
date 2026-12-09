-- @cf88: id=titulo-3-arts-18-a-24-federacao-competencias art=arts-18-24 status=formalizado ec=EC-142 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
import Constituicao1988.Nucleo.Estrutura
import Constituicao1988.Nucleo.Deontica

/-!
# Título III, Capítulos I e II — Organização Político-Administrativa e da União (Arts. 18 a 24)

Formalização conferida contra `fontes/camara-cf88-atualizada-2026-12-09-ec142.html`
(atualizada até a EC 142, de 03/12/2026):
- **Art. 18 (EC 15/1996):** autonomia federativa, Capital Federal (Brasília), Territórios Federais,
  alteração territorial de Estados (§ 3º) e criação/fusão/desmembramento de Municípios (§ 4º);
- **Art. 19:** vedações federativas (laicidade com colaboração de interesse público, fé pública,
  vedação de distinções entre brasileiros ou preferências entre entes);
- **Art. 20 (EC 46/2005 e EC 102/2019):** bens da União (I–XI), participação/compensação por
  recursos naturais (§ 1º) e faixa de fronteira de até 150 km (§ 2º);
- **Art. 21 (até EC 118/2022):** competência material exclusiva da União (26 incisos, incluindo
  proteção de dados pessoais pela EC 115/2022 e radioisótopos pela EC 118/2022);
- **Art. 22 (até EC 142/2026):** competência legislativa privativa da União (31 incisos, incluindo
  dados pessoais pela EC 115/2022 e normas gerais da atividade de inteligência pela EC 142/2026)
  e delegação de questões específicas aos Estados por lei complementar (parágrafo único);
- **Art. 23 (até EC 142/2026):** competência material comum (15 incisos, incluindo segurança
  pública, conselhos e planos pela EC 142/2026) e cooperação por lei complementar (EC 53/2006);
- **Art. 24 (até EC 142/2026):** competência legislativa concorrente da União, Estados e DF
  (20 incisos, incluindo segurança pública, forças-tarefa, guardas municipais e sistema
  socioeducativo pela EC 142/2026) e a sistemática dos §§ 1º a 4º (normas gerais, competência
  suplementar, competência plena na omissão e suspensão de eficácia por norma federal superveniente).
-/

namespace Constituicao1988.TituloIII

open Constituicao1988.Nucleo

-- === Art. 18: Organização Político-Administrativa ===

def capitalFederalArt18P1 : String := "Brasília"

/-- Requisitos cumulativos para desmembramento/fusão/incorporação de Estados (Art. 18, § 3º). -/
structure ReorganizacaoEstadualArt18P3 where
  plebiscitoPopulacaoInteressadaAprovado : Bool
  leiComplementarCongressoNacional : Bool
  deriving Repr, DecidableEq

def reorganizacaoEstadualValida (r : ReorganizacaoEstadualArt18P3) : Bool :=
  r.plebiscitoPopulacaoInteressadaAprovado && r.leiComplementarCongressoNacional

/-- Requisitos cumulativos para criação/fusão/desmembramento de Municípios (Art. 18, § 4º, EC 15/1996). -/
structure ReorganizacaoMunicipalArt18P4 where
  dentroPeriodoLeiComplementarFederal : Bool
  estudosViabilidadeDivulgados : Bool
  plebiscitoMunicipiosEnvolvidosAprovado : Bool
  leiEstadual : Bool
  deriving Repr, DecidableEq

def reorganizacaoMunicipalValida (r : ReorganizacaoMunicipalArt18P4) : Bool :=
  r.dentroPeriodoLeiComplementarFederal &&
  r.estudosViabilidadeDivulgados &&
  r.plebiscitoMunicipiosEnvolvidosAprovado &&
  r.leiEstadual

-- === Art. 19: Vedações Federativas ===

inductive VedacaoFederativaArt19 where
  | estabelecerOuSubvencionarCultosReligiosos
  | recusarFeADocumentosPublicos
  | criarDistincoesBrasileirosOuPreferenciasEntreEntes
  deriving Repr, DecidableEq

def todasVedacoesArt19 : List VedacaoFederativaArt19 :=
  [ .estabelecerOuSubvencionarCultosReligiosos
  , .recusarFeADocumentosPublicos
  , .criarDistincoesBrasileirosOuPreferenciasEntreEntes
  ]

/-- Art. 19, I: é vedada aliança/subvenção religiosa, salvo colaboração de interesse público na forma da lei. -/
def relacaoEstadoIgrejaPermitidaArt19I (colaboracaoInteressePublicoEmLei : Bool) : Bool :=
  colaboracaoInteressePublicoEmLei

-- === Art. 20: Bens da União ===

def faixaFronteiraLarguraMaximaKmArt20P2 : Nat := 150

inductive BemDaUniaoArt20 where
  | atualmentePertencentesOuAtribuidos       -- I
  | terrasDevolutasDefesaEAmbiente           -- II
  | lagosRiosDominioOuInterestaduais         -- III
  | ilhasFronteiraPraiasMaritimasCosteiras   -- IV (EC 46/2005)
  | plataformaContinentalEZonaEconomica      -- V
  | marTerritorial                           -- VI
  | terrenosDeMarinhaEAcrescidos             -- VII
  | potenciaisEnergiaHidraulica              -- VIII
  | recursosMineraisESubsolo                 -- IX
  | cavidadesSubterraneasSitiosArqueologicos -- X
  | terrasTradicionalmenteOcupadasIndigenas  -- XI
  deriving Repr, DecidableEq

def todosBensUniaoArt20 : List BemDaUniaoArt20 :=
  [ .atualmentePertencentesOuAtribuidos, .terrasDevolutasDefesaEAmbiente
  , .lagosRiosDominioOuInterestaduais, .ilhasFronteiraPraiasMaritimasCosteiras
  , .plataformaContinentalEZonaEconomica, .marTerritorial
  , .terrenosDeMarinhaEAcrescidos, .potenciaisEnergiaHidraulica
  , .recursosMineraisESubsolo, .cavidadesSubterraneasSitiosArqueologicos
  , .terrasTradicionalmenteOcupadasIndigenas ]

-- === Art. 21: Competência Material Exclusiva da União (26 incisos até EC 118/2022) ===

inductive CompetenciaExclusivaUniaoArt21 where
  | relacoesExteriores                       -- I
  | declararGuerraECelebrarPaz               -- II
  | defesaNacional                           -- III
  | transitoForcasEstrangeiras               -- IV
  | estadoSitioDefesaIntervencaoFederal      -- V
  | materialBelico                           -- VI
  | emitirMoeda                              -- VII
  | reservasCambiaisOperacoesFinanceiras     -- VIII
  | planosNacionaisRegionaisOrdenacao        -- IX
  | servicoPostalCorreioAereo                -- X
  | telecomunicacoes                         -- XI (EC 8/1995)
  | radiodifusaoEnergiaTransportePortos      -- XII
  | judiciarioMPDFTDefensoriaTerritorios     -- XIII (EC 69/2012)
  | segurancaPublicaDF                       -- XIV (EC 104/2019)
  | estatisticaGeografiaCartografiaNacional  -- XV
  | classificacaoIndicativa                  -- XVI
  | concederAnistia                          -- XVII
  | defesaPermanenteCalamidades              -- XVIII
  | sistemaNacionalRecursosHidricos          -- XIX
  | diretrizesDesenvolvimentoUrbano          -- XX
  | sistemaNacionalViacao                    -- XXI
  | policiaMaritimaAeroportuariaFronteiras   -- XXII (EC 19/1998)
  | servicosInstalacoesNucleares             -- XXIII (EC 49/2006, EC 118/2022)
  | inspecaoDoTrabalho                       -- XXIV
  | garimpagemAssociativa                    -- XXV
  | protecaoDadosPessoaisFiscalizacao        -- XXVI (EC 115/2022)
  deriving Repr, DecidableEq

def todasCompetenciasArt21 : List CompetenciaExclusivaUniaoArt21 :=
  [ .relacoesExteriores, .declararGuerraECelebrarPaz, .defesaNacional
  , .transitoForcasEstrangeiras, .estadoSitioDefesaIntervencaoFederal, .materialBelico
  , .emitirMoeda, .reservasCambiaisOperacoesFinanceiras, .planosNacionaisRegionaisOrdenacao
  , .servicoPostalCorreioAereo, .telecomunicacoes, .radiodifusaoEnergiaTransportePortos
  , .judiciarioMPDFTDefensoriaTerritorios, .segurancaPublicaDF
  , .estatisticaGeografiaCartografiaNacional, .classificacaoIndicativa, .concederAnistia
  , .defesaPermanenteCalamidades, .sistemaNacionalRecursosHidricos
  , .diretrizesDesenvolvimentoUrbano, .sistemaNacionalViacao
  , .policiaMaritimaAeroportuariaFronteiras, .servicosInstalacoesNucleares
  , .inspecaoDoTrabalho, .garimpagemAssociativa, .protecaoDadosPessoaisFiscalizacao ]

-- === Art. 22: Competência Legislativa Privativa da União (31 incisos até EC 142/2026) ===

inductive MateriaPrivativaUniaoArt22 where
  | direitoCivilComercialPenalProcessualEleitoralTrabalho -- I
  | desapropriacao                                        -- II
  | requisicoesCivisMilitares                             -- III
  | aguasEnergiaInformaticaTelecomRadiodifusao            -- IV
  | servicoPostal                                         -- V
  | sistemaMonetarioMedidas                               -- VI
  | creditoCambioSeguros                                  -- VII
  | comercioExteriorInterestadual                         -- VIII
  | politicaNacionalTransportes                           -- IX
  | portosNavegacao                                       -- X
  | transitoETransporte                                   -- XI
  | jazidasMinasRecursosMinerais                          -- XII
  | nacionalidadeCidadaniaNaturalizacao                   -- XIII
  | populacoesIndigenas                                   -- XIV
  | emigracaoImigracaoEstrangeiros                        -- XV
  | sistemaNacionalEmpregoProfissoes                      -- XVI
  | organizacaoJudiciariaDFTerritorios                    -- XVII (EC 69/2012)
  | estatisticaCartografiaGeologiaNacionais               -- XVIII
  | poupancaPopular                                       -- XIX
  | consorciosESorteios                                   -- XX
  | normasGeraisPoliciasMilitaresBombeiros                -- XXI (EC 103/2019)
  | competenciaPoliciaFederalERodoviariaFederal           -- XXII (EC 142/2026)
  | seguridadeSocial                                      -- XXIII
  | diretrizesBasesEducacaoNacional                       -- XXIV
  | registrosPublicos                                     -- XXV
  | atividadesNucleares                                   -- XXVI
  | normasGeraisLicitacaoContratacao                      -- XXVII (EC 19/1998)
  | defesaTerritorialCivilMobilizacao                     -- XXVIII
  | propagandaComercial                                   -- XXIX
  | protecaoTratamentoDadosPessoais                       -- XXX (EC 115/2022)
  | normasGeraisAtividadeInteligencia                     -- XXXI (EC 142/2026)
  deriving Repr, DecidableEq

def todasMateriasArt22 : List MateriaPrivativaUniaoArt22 :=
  [ .direitoCivilComercialPenalProcessualEleitoralTrabalho, .desapropriacao
  , .requisicoesCivisMilitares, .aguasEnergiaInformaticaTelecomRadiodifusao
  , .servicoPostal, .sistemaMonetarioMedidas, .creditoCambioSeguros
  , .comercioExteriorInterestadual, .politicaNacionalTransportes, .portosNavegacao
  , .transitoETransporte, .jazidasMinasRecursosMinerais, .nacionalidadeCidadaniaNaturalizacao
  , .populacoesIndigenas, .emigracaoImigracaoEstrangeiros, .sistemaNacionalEmpregoProfissoes
  , .organizacaoJudiciariaDFTerritorios, .estatisticaCartografiaGeologiaNacionais
  , .poupancaPopular, .consorciosESorteios, .normasGeraisPoliciasMilitaresBombeiros
  , .competenciaPoliciaFederalERodoviariaFederal, .seguridadeSocial
  , .diretrizesBasesEducacaoNacional, .registrosPublicos, .atividadesNucleares
  , .normasGeraisLicitacaoContratacao, .defesaTerritorialCivilMobilizacao
  , .propagandaComercial, .protecaoTratamentoDadosPessoais
  , .normasGeraisAtividadeInteligencia ]

/--
Art. 22, caput e parágrafo único: somente a União legisla sobre matéria do Art. 22,
salvo autorização expressa em lei complementar federal para Estados/DF sobre questão específica.
-/
def entePodeLegislarArt22 (ente : EnteFederativo) (autorizadoPorLCQuestaoEspecifica : Bool) : Bool :=
  match ente with
  | .uniao           => true
  | .estado          => autorizadoPorLCQuestaoEspecifica
  | .distritoFederal => autorizadoPorLCQuestaoEspecifica -- Art. 32, § 1º (competências estaduais)
  | .municipio       => false

-- === Art. 23: Competência Material Comum (15 incisos até EC 142/2026) ===

inductive CompetenciaComumArt23 where
  | guardaConstituicaoPatrimonioPublico     -- I
  | saudeAssistenciaPessoasDeficiencia      -- II
  | protegerPatrimonioHistoricoCultural     -- III
  | impedirEvasaoObrasArte                  -- IV
  | acessoCulturaEducacaoCienciaInovacao    -- V (EC 85/2015)
  | protegerMeioAmbienteCombaterPoluicao    -- VI
  | preservarFlorestasFaunaFlora            -- VII
  | producaoAgropecuariaAbastecimento       -- VIII
  | moradiaESaneamentoBasico                -- IX
  | combaterPobrezaMarginalizacao           -- X
  | fiscalizarRecursosHidricosMinerais      -- XI
  | educacaoSegurancaTransito               -- XII
  | meiosSegurancaPublicaDefesaSocial       -- XIII (EC 142/2026)
  | conselhosSegurancaPublicaDefesaSocial   -- XIV (EC 142/2026)
  | politicasPlanosSegurancaPublica         -- XV (EC 142/2026)
  deriving Repr, DecidableEq

def todasCompetenciasArt23 : List CompetenciaComumArt23 :=
  [ .guardaConstituicaoPatrimonioPublico, .saudeAssistenciaPessoasDeficiencia
  , .protegerPatrimonioHistoricoCultural, .impedirEvasaoObrasArte
  , .acessoCulturaEducacaoCienciaInovacao, .protegerMeioAmbienteCombaterPoluicao
  , .preservarFlorestasFaunaFlora, .producaoAgropecuariaAbastecimento
  , .moradiaESaneamentoBasico, .combaterPobrezaMarginalizacao
  , .fiscalizarRecursosHidricosMinerais, .educacaoSegurancaTransito
  , .meiosSegurancaPublicaDefesaSocial, .conselhosSegurancaPublicaDefesaSocial
  , .politicasPlanosSegurancaPublica ]

/-- No Art. 23, todos os quatro entes federativos detêm competência material comum. -/
def enteTemCompetenciaComumArt23 (_ : EnteFederativo) : Bool := true

-- === Art. 24: Competência Legislativa Concorrente (20 incisos até EC 142/2026 + §§ 1º a 4º) ===

inductive MateriaConcorrenteArt24 where
  | direitoTributarioFinanceiroPenitenciarioEconomicoUrbanistico -- I
  | orcamento                                                    -- II
  | juntasComerciais                                             -- III
  | custasServicosForenses                                       -- IV
  | producaoEConsumo                                             -- V
  | florestasFaunaMeioAmbientePoluicao                           -- VI
  | patrimonioHistoricoCulturalTuristico                         -- VII
  | responsabilidadeDanoMeioAmbienteConsumidor                   -- VIII
  | educacaoCulturaEnsinoDesportoCienciaInovacao                 -- IX (EC 85/2015)
  | juizadoPequenasCausas                                        -- X
  | procedimentosMateriaProcessual                               -- XI
  | previdenciaSocialProtecaoDefesaSaude                         -- XII
  | assistenciaJuridicaDefensoriaPublica                         -- XIII
  | protecaoPessoasDeficiencia                                   -- XIV
  | protecaoInfanciaJuventude                                    -- XV
  | organizacaoPoliciasCivis                                     -- XVI
  | segurancaPublicaDefesaSocial                                 -- XVII (EC 142/2026)
  | forcasTarefaIntergovernamentais                              -- XVIII (EC 142/2026)
  | organizacaoIntegracaoPoliciasGuardasMunicipais               -- XIX (EC 142/2026)
  | organizacaoSistemaSocioeducativo                             -- XX (EC 142/2026)
  deriving Repr, DecidableEq

def todasMateriasArt24 : List MateriaConcorrenteArt24 :=
  [ .direitoTributarioFinanceiroPenitenciarioEconomicoUrbanistico, .orcamento
  , .juntasComerciais, .custasServicosForenses, .producaoEConsumo
  , .florestasFaunaMeioAmbientePoluicao, .patrimonioHistoricoCulturalTuristico
  , .responsabilidadeDanoMeioAmbienteConsumidor, .educacaoCulturaEnsinoDesportoCienciaInovacao
  , .juizadoPequenasCausas, .procedimentosMateriaProcessual
  , .previdenciaSocialProtecaoDefesaSaude, .assistenciaJuridicaDefensoriaPublica
  , .protecaoPessoasDeficiencia, .protecaoInfanciaJuventude, .organizacaoPoliciasCivis
  , .segurancaPublicaDefesaSocial, .forcasTarefaIntergovernamentais
  , .organizacaoIntegracaoPoliciasGuardasMunicipais, .organizacaoSistemaSocioeducativo ]

/-- Escopo normativo no âmbito da legislação concorrente (Art. 24, §§ 1º a 3º). -/
inductive EscopoNormaConcorrente where
  | normaGeral
  | normaSuplementar
  | normaPlenaNaOmissaoFederal
  deriving Repr, DecidableEq

/-- Verifica validade do exercício de competência concorrente segundo Art. 24, caput e §§ 1º–3º. -/
def exercicioConcorrenteValidoArt24
    (ente : EnteFederativo) (escopo : EscopoNormaConcorrente) (existeLeiFederalNormasGerais : Bool) : Bool :=
  match ente, escopo with
  | .uniao, .normaGeral                        => true
  | .uniao, _                                  => false -- § 1º: União limita-se a normas gerais
  | .estado, .normaSuplementar                 => true  -- § 2º
  | .estado, .normaPlenaNaOmissaoFederal       => !existeLeiFederalNormasGerais -- § 3º
  | .estado, .normaGeral                       => !existeLeiFederalNormasGerais -- § 3º (na falta de lei federal)
  | .distritoFederal, .normaSuplementar        => true  -- caput e § 2º
  | .distritoFederal, .normaPlenaNaOmissaoFederal => !existeLeiFederalNormasGerais -- § 3º
  | .distritoFederal, .normaGeral              => !existeLeiFederalNormasGerais
  | .municipio, _                              => false -- Municípios não integram o caput do Art. 24 (atuam via Art. 30, II)

/-- Efeito jurídico de lei federal superveniente sobre lei estadual preexistente (Art. 24, § 4º). -/
inductive EfeitoSupervenienciaFederalArt24P4 where
  | permanecePlenamenteEficaz
  | eficaciaSuspensaNoQueContrario
  deriving Repr, DecidableEq

/--
Art. 24, § 4º: a superveniência de lei federal sobre normas gerais **suspende a eficácia**
(não revoga) da lei estadual, estritamente no que lhe for contrário.
-/
def efeitoSupervenienciaArt24P4 (haConflitoComNormaGeralFederal : Bool) :
    EfeitoSupervenienciaFederalArt24P4 :=
  if haConflitoComNormaGeralFederal then .eficaciaSuspensaNoQueContrario
  else .permanecePlenamenteEficaz

-- === Teoremas verificados dos Arts. 18 a 24 ===

theorem todasVedacoesArt19_contagem : todasVedacoesArt19.length = 3 := rfl
theorem todosBensUniaoArt20_contagem : todosBensUniaoArt20.length = 11 := rfl
theorem todasCompetenciasArt21_contagem : todasCompetenciasArt21.length = 26 := rfl
theorem todasMateriasArt22_contagem : todasMateriasArt22.length = 31 := rfl
theorem todasCompetenciasArt23_contagem : todasCompetenciasArt23.length = 15 := rfl
theorem todasMateriasArt24_contagem : todasMateriasArt24.length = 20 := rfl

theorem todasMateriasArt22_exaustivo (m : MateriaPrivativaUniaoArt22) :
    m ∈ todasMateriasArt22 := by
  cases m <;> simp [todasMateriasArt22]

theorem todasMateriasArt24_exaustivo (m : MateriaConcorrenteArt24) :
    m ∈ todasMateriasArt24 := by
  cases m <;> simp [todasMateriasArt24]

/-- Sem lei complementar federal de delegação, Estado invade competência privativa do Art. 22. -/
theorem estado_sem_lc_invade_art22 :
    entePodeLegislarArt22 .estado false = false := rfl

/-- Município jamais recebe delegação legislativa do Art. 22, parágrafo único. -/
theorem municipio_nunca_legisla_art22 (aut : Bool) :
    entePodeLegislarArt22 .municipio aut = false := rfl

/-- Art. 24, § 1º: a União não pode usurpar competência suplementar na legislação concorrente. -/
theorem uniao_limitada_a_normas_gerais_art24 (ex : Bool) :
    exercicioConcorrenteValidoArt24 .uniao .normaSuplementar ex = false := rfl

/-- Art. 24, § 2º: a existência de lei federal de normas gerais não exclui a suplementar estadual. -/
theorem estado_mantem_suplementar_com_lei_federal :
    exercicioConcorrenteValidoArt24 .estado .normaSuplementar true = true := rfl

/-- Art. 24, § 3º: na omissão federal, o Estado exerce competência legislativa plena. -/
theorem estado_exerce_plena_na_omissao_federal :
    exercicioConcorrenteValidoArt24 .estado .normaPlenaNaOmissaoFederal false = true := rfl

/-- Art. 24, § 4º: norma geral federal superveniente suspende a eficácia estadual só no que contraria. -/
theorem superveniencia_federal_suspende_eficacia_contraria :
    efeitoSupervenienciaArt24P4 true = .eficaciaSuspensaNoQueContrario ∧
    efeitoSupervenienciaArt24P4 false = .permanecePlenamenteEficaz :=
  ⟨rfl, rfl⟩

/-- Art. 18, § 4º (EC 15/1996): sem lei complementar federal fixando o período, criação municipal é inválida. -/
theorem municipio_nao_criado_sem_lc_federal (ev pl le : Bool) :
    reorganizacaoMunicipalValida
      { dentroPeriodoLeiComplementarFederal := false
      , estudosViabilidadeDivulgados := ev
      , plebiscitoMunicipiosEnvolvidosAprovado := pl
      , leiEstadual := le } = false := rfl

end Constituicao1988.TituloIII
