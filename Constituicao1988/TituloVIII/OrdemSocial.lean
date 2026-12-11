-- @cf88: id=titulo-8-arts-193-a-232-ordem-social art=arts-193-232 status=formalizado ec=EC-140 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
-- @cf88: id=titulo-8-art-212-A-fundeb-permanente art=art-212-A status=formalizado ec=EC-135 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
-- @cf88: id=titulo-8-art-216-A-sistema-nacional-cultura art=art-216-A status=formalizado ec=EC-71 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
-- @cf88: id=titulo-8-art-219-A-cooperacao-cti art=art-219-A status=formalizado ec=EC-85 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
-- @cf88: id=titulo-8-art-219-B-sncti art=art-219-B status=formalizado ec=EC-85 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
import Constituicao1988.Nucleo.Deontica
import Constituicao1988.TituloIV.ProcessoLegislativo.Quoruns

/-!
# Título VIII — Da Ordem Social (Arts. 193 a 232, 212-A, 216-A, 219-A e 219-B)

Fonte oficial travada: `fontes/camara-cf88-atualizada-2026-12-09-ec142.html`.

A etiqueta de faixa `arts-193-232` mede alcance no índice, não conteúdo: neste módulo, só parte dos
artigos tem declaração, e cada declaração cobre apenas os trechos indicados.

## Artigos com declaração

- **Seguridade, saúde e previdência:**
  - Art. 195: anterioridade de 90 dias (§ 6º), parcelamento em até 60 meses (§ 11) e custeio de
    benefício (§ 5º);
  - Art. 198: piso federal de 15% (§ 2º, I), contratação temporária de ACS/ACE (§ 4º-A), 2 salários
    mínimos (§ 9º) e 60% de atendimento SUS (§ 14);
  - Art. 201: idades mínimas (§§ 7º, 8º e 8º-A) e 25 anos de contribuição de ACS/ACE (§ 8º-A).
- **Educação, cultura e desporto:**
  - Art. 208, I: educação obrigatória dos 4 aos 17 anos;
  - Art. 212, caput: pisos de 18% e 25%; Art. 212-A: percentuais do Fundeb;
  - Art. 216-A: princípios (§ 1º), componentes da estrutura (§ 2º) e leis próprias (§ 4º);
  - Art. 217, § 2º: prazo de 60 dias da justiça desportiva.
- **Ciência, tecnologia e inovação:**
  - Art. 219-A: partes, finalidades e contrapartida dos instrumentos de cooperação;
  - Art. 219-B, §§ 1º e 2º: quem legisla sobre normas gerais e sobre peculiaridades.
- **Comunicação social:** Art. 222 (70% do capital, § 1º; 10 anos de naturalização) e Art. 223
  (não renovação, § 2º; prazos de concessão, § 5º).
- **Meio ambiente, família, idoso e povos indígenas:** Art. 225, § 4º (biomas), Art. 228
  (inimputabilidade), Art. 230, § 2º (gratuidade de transporte) e Art. 231, § 4º (terras indígenas).

## Artigos só com a etiqueta de faixa (sem declaração neste módulo)

Arts. 193, 194, 196, 197, 199, 200, 202, 203, 204, 205, 206, 207, 209, 210, 211, 213, 214, 215,
216, 218, 219, 220, 221, 224, 226, 227, 229 e 232.
-/

namespace Constituicao1988.TituloVIII

open Constituicao1988.Nucleo
open Constituicao1988.TituloIV.ProcessoLegislativo

-- === Capítulo II: Seguridade, Saúde, Previdência e Assistência ===

def prazoAnterioridadeContribuicaoSocialDiasArt195P6 : Nat := 90
def prazoMaximoParcelamentoContribuicaoMesesArt195P11 : Nat := 60
def pisoUniaoSaudePorCentoRCLArt198P2I : Nat := 15
def pisoSalariosMinimosACS_ACEArt198P9 : Nat := 2
def percentualMinimoSUSAssistenciaPisoEnfermagemArt198P14 : Nat := 60

/-- Art. 195, § 5º: nenhum benefício da seguridade pode ser criado/majorado sem fonte de custeio total. -/
def criacaoBeneficioSeguridadeValidaArt195P5 (possuiFonteCusteioTotal : Bool) : Bool :=
  possuiFonteCusteioTotal

/-- Art. 198, § 4º-A (EC 140/2026): vedada contratação temporária/terceirizada de ACS/ACE salvo emergência em saúde. -/
def contratacaoTemporariaACS_ACEPermitidaEC140 (emergenciaSaudePublica : Bool) : Bool :=
  emergenciaSaudePublica

/-- Categorias de aposentadoria por idade no RGPS (Art. 201, §§ 7º, 8º e 8º-A — EC 103/2019 e EC 140/2026). -/
inductive CategoriaAposentadoriaRGPSArt201 where
  | urbanaGeral         -- § 7º, I: 65 H / 62 M
  | ruralEconomiaFam    -- § 7º, II: 60 H / 55 M
  | professorBasico     -- § 8º: redução de 5 anos sobre § 7º, I (60 H / 57 M)
  | agenteSaudeEndemias -- § 8º-A (EC 140/2026): 60 H / 57 M + mín. 25 anos
  deriving Repr, DecidableEq

/-- Idade mínima constitucional no RGPS (Art. 201, §§ 7º, 8º e 8º-A). `homem = true` → homem, `false` → mulher. -/
def idadeMinimaRGPSArt201 (cat : CategoriaAposentadoriaRGPSArt201) (homem : Bool) : Nat :=
  match cat, homem with
  | .urbanaGeral,         true  => 65
  | .urbanaGeral,         false => 62
  | .ruralEconomiaFam,    true  => 60
  | .ruralEconomiaFam,    false => 55
  | .professorBasico,     true  => 60
  | .professorBasico,     false => 57
  | .agenteSaudeEndemias, true  => 60
  | .agenteSaudeEndemias, false => 57

def tempoMinimoContribuicaoACS_ACEAnosArt201P8A : Nat := 25

-- === Capítulo III: Educação e Fundeb Permanente (Arts. 205–214 e 212-A) ===

def idadeInicioEducacaoObrigatoriaArt208I : Nat := 4
def idadeFimEducacaoObrigatoriaArt208I : Nat := 17

def pisoUniaoEducacaoImpostosPctArt212 : Nat := 18
def pisoEstadosDFMunicipiosEducacaoImpostosPctArt212 : Nat := 25

/-- Art. 212, caput: verifica cumprimento do piso constitucional de aplicação em ensino. -/
def cumprePisoEducacaoArt212 (ehUniao : Bool) (aplicado receitaImpostos : Nat) : Prop :=
  let pct := if ehUniao then pisoUniaoEducacaoImpostosPctArt212 else pisoEstadosDFMunicipiosEducacaoImpostosPctArt212
  100 * aplicado ≥ pct * receitaImpostos

-- Fundeb permanente (Art. 212-A — EC 108/2020 e EC 135/2024), percentuais em décimos de % (por mil)
def subvinculacaoFundebPctArt212AII : Nat := 20
def complementacaoUniaoFundebTotalPorMilArt212AV : Nat := 230 -- 23,0%
def complementacaoVAAFPorMilArt212AVa : Nat := 100            -- 10,0%
def complementacaoVAATPorMilArt212AVb : Nat := 105            -- 10,5%
def complementacaoVAARPorMilArt212AVc : Nat := 25             --  2,5%
def minimoProfissionaisEducacaoFundebPctArt212AXI : Nat := 70
def minimoCapitalVAATPctArt212AXI : Nat := 15
def minimoEducacaoInfantilVAATPctArt212AP3 : Nat := 50
def minimoTempoIntegralFundeb2026PctArt212AXV : Nat := 4      -- EC 135/2024

def prazoMaximoJusticaDesportivaDiasArt217P2 : Nat := 60

-- === Capítulo III: Sistema Nacional de Cultura (Art. 216-A — EC 71/2012) ===

/-- **Definição 1 (princípios do Sistema Nacional de Cultura).** Art. 216-A, § 1º: o Sistema
"rege-se pelos seguintes princípios", incisos I a XII. O conteúdo de cada princípio fica em aberto:
só a enumeração é modelada.

Dispositivos: `art216-1_par1`, `art216-1_par1_inc1`, `art216-1_par1_inc2`, `art216-1_par1_inc3`,
`art216-1_par1_inc4`, `art216-1_par1_inc5`, `art216-1_par1_inc6`, `art216-1_par1_inc7`,
`art216-1_par1_inc8`, `art216-1_par1_inc9`, `art216-1_par1_inc10`, `art216-1_par1_inc11`,
`art216-1_par1_inc12`. -/
inductive PrincipioSistemaNacionalCulturaArt216AP1 where
  | diversidadeExpressoesCulturais         -- I
  | universalizacaoAcesso                  -- II
  | fomentoProducaoDifusaoCirculacao       -- III
  | cooperacaoEntesAgentes                 -- IV
  | integracaoInteracaoExecucao            -- V
  | complementaridadePapeis                -- VI
  | transversalidadePoliticas              -- VII
  | autonomiaEntesInstituicoes             -- VIII
  | transparenciaCompartilhamento          -- IX
  | democratizacaoDecisoes                 -- X
  | descentralizacaoArticuladaPactuada     -- XI
  | ampliacaoProgressivaRecursos           -- XII
  deriving Repr, DecidableEq

def todosPrincipiosArt216AP1 : List PrincipioSistemaNacionalCulturaArt216AP1 :=
  [.diversidadeExpressoesCulturais, .universalizacaoAcesso, .fomentoProducaoDifusaoCirculacao,
   .cooperacaoEntesAgentes, .integracaoInteracaoExecucao, .complementaridadePapeis,
   .transversalidadePoliticas, .autonomiaEntesInstituicoes, .transparenciaCompartilhamento,
   .democratizacaoDecisoes, .descentralizacaoArticuladaPactuada, .ampliacaoProgressivaRecursos]

/-- **Definição 2 (estrutura do Sistema Nacional de Cultura).** Art. 216-A, § 2º: "Constitui a
estrutura do Sistema Nacional de Cultura, nas respectivas esferas da Federação", incisos I a IX.
O modelo não afirma que toda esfera precise ter os nove componentes.

Dispositivos: `art216-1_par2`, `art216-1_par2_inc1`, `art216-1_par2_inc2`, `art216-1_par2_inc3`,
`art216-1_par2_inc4`, `art216-1_par2_inc5`, `art216-1_par2_inc6`, `art216-1_par2_inc7`,
`art216-1_par2_inc8`, `art216-1_par2_inc9`. -/
inductive ComponenteSistemaNacionalCulturaArt216AP2 where
  | orgaosGestores                  -- I
  | conselhosPoliticaCultural       -- II
  | conferencias                    -- III
  | comissoesIntergestores          -- IV
  | planos                          -- V
  | sistemasFinanciamento           -- VI
  | sistemasInformacoesIndicadores  -- VII
  | programasFormacao               -- VIII
  | sistemasSetoriais               -- IX
  deriving Repr, DecidableEq

def todosComponentesArt216AP2 : List ComponenteSistemaNacionalCulturaArt216AP2 :=
  [.orgaosGestores, .conselhosPoliticaCultural, .conferencias, .comissoesIntergestores, .planos,
   .sistemasFinanciamento, .sistemasInformacoesIndicadores, .programasFormacao, .sistemasSetoriais]

/-- **Definição 3 (leis próprias de cultura).** Art. 216-A, § 4º: "Os Estados, o Distrito Federal e
os Municípios organizarão seus respectivos sistemas de cultura em leis próprias." Só essa exigência
é modelada; para a União o parágrafo não impõe nada.

Dispositivos: `art216-1_par4`. -/
def atendeLeiPropriaCulturaArt216AP4 (ente : EnteFederativo) (organizadoEmLeiPropria : Bool) : Prop :=
  ente ≠ .uniao → organizadoEmLeiPropria = true

-- === Capítulo IV: Ciência, Tecnologia e Inovação (Arts. 219-A e 219-B — EC 85/2015) ===

/-- **Definição 4 (parceiros da cooperação).** Art. 219-A: cooperação "com órgãos e entidades
públicos e com entidades privadas".

Dispositivos: `art219-1_cpt`. -/
inductive ParceiroCooperacaoArt219A where
  | orgaoPublico
  | entidadePublica
  | entidadePrivada
  deriving Repr, DecidableEq

/-- **Definição 5 (finalidades da cooperação).** Art. 219-A: "para a execução de projetos de
pesquisa, de desenvolvimento científico e tecnológico e de inovação". O que se enquadra em cada
categoria fica fora do modelo.

Dispositivos: `art219-1_cpt`. -/
inductive FinalidadeProjetoArt219A where
  | pesquisa
  | desenvolvimentoCientificoTecnologico
  | inovacao
  deriving Repr, DecidableEq

/-- **Definição 6 (contrapartida).** Art. 219-A: "contrapartida financeira ou não financeira
assumida pelo ente beneficiário".

Dispositivos: `art219-1_cpt`. -/
inductive ContrapartidaArt219A where
  | financeira
  | naoFinanceira
  deriving Repr, DecidableEq

/-- **Definição 7 (instrumento de cooperação).** Art. 219-A. `ente` é quem firma ("A União, os
Estados, o Distrito Federal e os Municípios poderão firmar"). `observaFormaDaLei` é parâmetro: o
conteúdo da lei ("na forma da lei") não é modelado.

Dispositivos: `art219-1_cpt`. -/
structure InstrumentoCooperacaoArt219A where
  ente : EnteFederativo
  parceiro : ParceiroCooperacaoArt219A
  finalidade : FinalidadeProjetoArt219A
  contrapartidaDoBeneficiario : Option ContrapartidaArt219A
  observaFormaDaLei : Bool
  deriving Repr, DecidableEq

/-- **Definição 8 (condições do caput).** Art. 219-A: há contrapartida do beneficiário, de qualquer
das duas naturezas, e o instrumento observa a forma da lei. São condições necessárias lidas do
caput, não um juízo completo de validade.

Dispositivos: `art219-1_cpt`. -/
def atendeCondicoesCooperacaoArt219A (i : InstrumentoCooperacaoArt219A) : Prop :=
  i.contrapartidaDoBeneficiario.isSome = true ∧ i.observaFormaDaLei = true

/-- **Definição 9 (matérias legislativas do SNCTI).** Art. 219-B, § 1º ("normas gerais") e § 2º
("peculiaridades").

Dispositivos: `art219-2_par1`, `art219-2_par2`. -/
inductive MateriaLegislativaSNCTIArt219B where
  | normasGerais
  | peculiaridades
  deriving Repr, DecidableEq

/-- **Definição 10 (competência atribuída pelo art. 219-B).** § 1º: "Lei federal disporá sobre as
normas gerais"; § 2º: "Os Estados, o Distrito Federal e os Municípios legislarão concorrentemente
sobre suas peculiaridades." `false` significa que o artigo não faz a atribuição, não que outra
norma a proíba.

Dispositivos: `art219-2_par1`, `art219-2_par2`. -/
def atribuiCompetenciaSNCTIArt219B (ente : EnteFederativo) (materia : MateriaLegislativaSNCTIArt219B) : Bool :=
  match ente, materia with
  | .uniao,            .normasGerais   => true
  | .estado,           .peculiaridades => true
  | .distritoFederal,  .peculiaridades => true
  | .municipio,        .peculiaridades => true
  | _, _ => false

-- === Capítulo V: Comunicação Social (Arts. 220 a 224) ===

def capitalMinimoBrasileirosComunicacaoPctArt222P1 : Nat := 70
def prazoNaturalizacaoComunicacaoAnosArt222 : Nat := 10
def prazoConcessaoRadioAnosArt223P5 : Nat := 10
def prazoConcessaoTelevisaoAnosArt223P5 : Nat := 15

/-- Art. 223, § 2º: a não-renovação de concessão/permissão de radiodifusão exige 2/5 do Congresso em votação nominal. -/
def naoRenovacaoRadiodifusaoAprovadaArt223P2 (votosFavoraveis totalCongresso : Nat) (votacaoNominal : Bool) : Prop :=
  votacaoNominal = true ∧ totalCongresso > 0 ∧ votosFavoraveis ≤ totalCongresso ∧
  5 * votosFavoraveis ≥ 2 * totalCongresso

-- === Capítulos VI, VII e VIII: Meio Ambiente, Família/Idoso e Povos Indígenas ===

inductive BiomaPatrimonioNacionalArt225P4 where
  | florestaAmazonicaBrasileira
  | mataAtlantica
  | serraDoMar
  | pantanalMatoGrossense
  | zonaCosteira
  deriving Repr, DecidableEq

def todosBiomasArt225P4 : List BiomaPatrimonioNacionalArt225P4 :=
  [.florestaAmazonicaBrasileira, .mataAtlantica, .serraDoMar, .pantanalMatoGrossense, .zonaCosteira]

def idadeImputabilidadePenalArt228 : Nat := 18
def idadeGratuidadeTransporteUrbanoArt230P2 : Nat := 65

def penalmenteInimputavelArt228 (idade : Nat) : Bool :=
  decide (idade < idadeImputabilidadePenalArt228)

def temGratuidadeTransporteUrbanoArt230P2 (idade : Nat) : Bool :=
  decide (idade > idadeGratuidadeTransporteUrbanoArt230P2)

/-- Art. 231, § 4º: atributos constitucionais das terras tradicionalmente ocupadas pelos povos indígenas. -/
structure RegimeTerrasIndigenasArt231P4 where
  inalienaveis : Bool
  indisponiveis : Bool
  direitosImprescritiveis : Bool
  deriving Repr, DecidableEq

def regimeConstitucionalTerrasIndigenasArt231 : RegimeTerrasIndigenasArt231P4 :=
  { inalienaveis := true, indisponiveis := true, direitosImprescritiveis := true }

-- === Teoremas verificados do Título VIII ===

theorem todosBiomasArt225P4_contagem : todosBiomasArt225P4.length = 5 := rfl

/-- Art. 212-A, V (EC 108/2020): VAAF (10,0%) + VAAT (10,5%) + VAAR (2,5%) = 23,0% de complementação da União. -/
theorem fundeb_complementacao_uniao_soma_exata_23_por_cento :
    complementacaoVAAFPorMilArt212AVa +
    complementacaoVAATPorMilArt212AVb +
    complementacaoVAARPorMilArt212AVc =
    complementacaoUniaoFundebTotalPorMilArt212AV := rfl

/-- Art. 201, §§ 7º, 8º e 8º-A (EC 103/2019 e EC 140/2026): professor e ACS/ACE têm idade exatamente 5 anos menor que a regra geral masculina/feminina. -/
theorem rgps_reducao_5_anos_professor_e_acs_ace (homem : Bool) :
    idadeMinimaRGPSArt201 .professorBasico homem + 5 = idadeMinimaRGPSArt201 .urbanaGeral homem ∧
    idadeMinimaRGPSArt201 .agenteSaudeEndemias homem + 5 = idadeMinimaRGPSArt201 .urbanaGeral homem := by
  cases homem <;> exact ⟨rfl, rfl⟩

/-- Art. 212: o piso de educação de Estados/DF/Municípios (25%) é estritamente superior ao da União (18%). -/
theorem piso_educacao_subnacional_superior_uniao :
    pisoUniaoEducacaoImpostosPctArt212 < pisoEstadosDFMunicipiosEducacaoImpostosPctArt212 := by
  decide

/-- Art. 228: menor de 17 anos é penalmente inimputável; maior de 18 anos é imputável. -/
theorem inimputabilidade_penal_limiar_18_art228 :
    penalmenteInimputavelArt228 17 = true ∧ penalmenteInimputavelArt228 18 = false :=
  ⟨rfl, rfl⟩

/-- Art. 231, § 4º: terras indígenas acumulam inalienabilidade, indisponibilidade e imprescritibilidade. -/
theorem terras_indigenas_tripla_protecao_art231P4 :
    regimeConstitucionalTerrasIndigenasArt231.inalienaveis = true ∧
    regimeConstitucionalTerrasIndigenasArt231.indisponiveis = true ∧
    regimeConstitucionalTerrasIndigenasArt231.direitosImprescritiveis = true :=
  ⟨rfl, rfl, rfl⟩

/-- **Teorema 1 (princípios do art. 216-A, § 1º).** A lista contém todo princípio do tipo, sem
repetição, e tem doze elementos. *Prova.* Análise de casos e decisão sobre a lista.

Dispositivos: `art216-1_par1`, `art216-1_par1_inc1`, `art216-1_par1_inc2`, `art216-1_par1_inc3`,
`art216-1_par1_inc4`, `art216-1_par1_inc5`, `art216-1_par1_inc6`, `art216-1_par1_inc7`,
`art216-1_par1_inc8`, `art216-1_par1_inc9`, `art216-1_par1_inc10`, `art216-1_par1_inc11`,
`art216-1_par1_inc12`. -/
theorem principios_art216AP1_enumeracao_completa :
    (∀ p : PrincipioSistemaNacionalCulturaArt216AP1, p ∈ todosPrincipiosArt216AP1) ∧
    todosPrincipiosArt216AP1.Nodup ∧ todosPrincipiosArt216AP1.length = 12 :=
  ⟨fun p => by cases p <;> decide, by decide, rfl⟩

/-- **Teorema 2 (componentes do art. 216-A, § 2º).** A lista contém todo componente do tipo, sem
repetição, e tem nove elementos. *Prova.* Análise de casos e decisão sobre a lista.

Dispositivos: `art216-1_par2`, `art216-1_par2_inc1`, `art216-1_par2_inc2`, `art216-1_par2_inc3`,
`art216-1_par2_inc4`, `art216-1_par2_inc5`, `art216-1_par2_inc6`, `art216-1_par2_inc7`,
`art216-1_par2_inc8`, `art216-1_par2_inc9`. -/
theorem componentes_art216AP2_enumeracao_completa :
    (∀ c : ComponenteSistemaNacionalCulturaArt216AP2, c ∈ todosComponentesArt216AP2) ∧
    todosComponentesArt216AP2.Nodup ∧ todosComponentesArt216AP2.length = 9 :=
  ⟨fun c => by cases c <;> decide, by decide, rfl⟩

/-- **Teorema 3 (quem precisa de lei própria).** Sistema de cultura sem lei própria descumpre o
§ 4º exatamente para Estados, Distrito Federal e Municípios. *Prova.* Análise do ente.

Dispositivos: `art216-1_par4`. -/
theorem lei_propria_cultura_exigida_dos_subnacionais_art216AP4 :
    ∀ ente : EnteFederativo, ¬ atendeLeiPropriaCulturaArt216AP4 ente false ↔ ente ≠ .uniao := by
  intro ente
  cases ente <;> simp [atendeLeiPropriaCulturaArt216AP4]

/-- **Teorema 4 (contrapartida no art. 219-A).** Observada a forma da lei, as condições do caput são
atendidas exatamente quando há contrapartida, financeira ou não. *Prova.* Desdobramento da
definição.

Dispositivos: `art219-1_cpt`. -/
theorem cooperacao_art219A_exige_contrapartida (ente : EnteFederativo)
    (parceiro : ParceiroCooperacaoArt219A) (finalidade : FinalidadeProjetoArt219A)
    (contrapartida : Option ContrapartidaArt219A) :
    atendeCondicoesCooperacaoArt219A ⟨ente, parceiro, finalidade, contrapartida, true⟩ ↔
      ∃ c, contrapartida = some c := by
  cases contrapartida <;> simp [atendeCondicoesCooperacaoArt219A]

/-- **Teorema 5 (repartição no art. 219-B).** O artigo atribui as normas gerais só à União e as
peculiaridades só a Estados, Distrito Federal e Municípios. *Prova.* Análise do ente.

Dispositivos: `art219-2_par1`, `art219-2_par2`. -/
theorem competencia_sncti_art219B_reparticao :
    ∀ ente : EnteFederativo,
      (atribuiCompetenciaSNCTIArt219B ente .normasGerais = true ↔ ente = .uniao) ∧
      (atribuiCompetenciaSNCTIArt219B ente .peculiaridades = true ↔ ente ≠ .uniao) := by
  intro ente
  cases ente <;> simp [atribuiCompetenciaSNCTIArt219B]

end Constituicao1988.TituloVIII
