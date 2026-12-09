-- @cf88: id=titulo-8-arts-193-a-232-ordem-social art=arts-193-232 status=formalizado ec=EC-140 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
-- @cf88: id=titulo-8-art-212-A-fundeb-permanente art=art-212-A status=formalizado ec=EC-135 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
-- @cf88: id=titulo-8-art-216-A-sistema-nacional-cultura art=art-216-A status=formalizado ec=EC-71 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
-- @cf88: id=titulo-8-art-219-A-cooperacao-cti art=art-219-A status=formalizado ec=EC-85 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
-- @cf88: id=titulo-8-art-219-B-sncti art=art-219-B status=formalizado ec=EC-85 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
import Constituicao1988.Nucleo.Estrutura
import Constituicao1988.TituloIV.ProcessoLegislativo.Quoruns

/-!
# Título VIII — Da Ordem Social (Arts. 193 a 232, 212-A, 216-A, 219-A e 219-B)

Formalização conferida contra `fontes/camara-cf88-atualizada-2026-12-09-ec142.html`
(atualizada até EC 103/2019, EC 108/2020, EC 120/2022, EC 124/2022, EC 127/2022, EC 132/2023,
EC 135/2024 e **EC 140/2026**):
- **Capítulo I–II — Seguridade Social (Arts. 193–204):**
  - Tripé saúde, previdência e assistência social; gestão quadripartite (Art. 194);
  - **Art. 195:** financiamento, **CBS sobre bens e serviços (V — EC 132/2023)**, regra da
    contrapartida (§ 5º), **anterioridade nonagesimal de 90 dias** dispensada a anual (§ 6º) e
    parcelamento máximo de **60 meses** (§ 11 — EC 103/2019);
  - **Arts. 196–200 (Saúde / SUS):** piso federal ≥ **15% da RCL** (Art. 198, § 2º, I — EC 86/2015),
    piso nacional de **2 salários mínimos** para ACS/ACE (§ 9º — EC 120/2022), **atividade
    exclusiva de Estado e regime efetivo vedada terceirização salvo emergência em saúde pública**
    (Art. 198, IV e §§ 4º-A e 4º-B — **EC 140/2026**), e assistência federal a entidades com
    ≥ **60%** de atendimento SUS (§§ 14–15 — EC 127/2022);
  - **Arts. 201–202 (Previdência):** RGPS piso de 1 salário mínimo (§ 2º), idades mínimas pós-EC 103/2019
    (**65/62** geral, **60/55** rural, **-5 anos** professor da educação básica) e aposentadoria
    diferenciada de ACS/ACE aos **60 anos (homem) / 57 anos (mulher)** com mínimo de **25 anos**
    de contribuição e efetivo exercício (Art. 201, § 8º-A — **EC 140/2026**);
  - **Arts. 203–204 (Assistência Social):** BPC de 1 salário mínimo a idoso e pessoa com deficiência;
- **Capítulo III — Educação, Cultura e Desporto (Arts. 205–217, 212-A, 216-A):**
  - Educação básica obrigatória e gratuita dos **4 aos 17 anos** (Art. 208, I);
  - **Art. 212:** vinculação mínima de impostos (**União ≥ 18%**, **Estados/DF/Municípios ≥ 25%**);
  - **Art. 212-A (Fundeb permanente — EC 108/2020 e EC 135/2024):** subvinculação de **20%**,
    complementação da União de **23%** (**10,0% VAAF + 10,5% VAAT + 2,5% VAAR**), piso de **70%**
    para profissionais da educação básica, **15%** do VAAT em capital, **50%** do VAAT na educação
    infantil e mínimo de **4%** para tempo integral a partir de 2026 (inciso XV — EC 135/2024);
  - Cultura e Sistema Nacional de Cultura (`215–216-A`); Desporto com justiça desportiva em até
    **60 dias** (Art. 217, § 2º);
- **Capítulo IV — Ciência, Tecnologia e Inovação (Arts. 218–219-B — EC 85/2015);**
- **Capítulo V — Comunicação Social (Arts. 220–224):** vedação de censura e monopólio, mínimo
  de **70%** do capital total e votante para brasileiros natos ou naturalizados > **10 anos**
  (Art. 222, § 1º), concessões de **10 anos (rádio)** e **15 anos (TV)** e não-renovação por
  **2/5 do Congresso Nacional** em votação nominal (Art. 223, §§ 2º e 5º);
- **Capítulo VI — Meio Ambiente (Art. 225):** 5 biomas patrimônio nacional (§ 4º), regime fiscal
  favorecido para biocombustíveis e hidrogênio de baixa emissão (§ 1º, VIII — EC 132/2023);
- **Capítulo VII — Família, Criança, Adolescente, Jovem e Idoso (Arts. 226–230):**
  - Inimputabilidade penal dos **menores de 18 anos** (Art. 228);
  - Gratuidade de transportes coletivos urbanos aos **maiores de 65 anos** (Art. 230, § 2º);
- **Capítulo VIII — Povos Indígenas (Arts. 231–232):** terras tradicionalmente ocupadas
  inalienáveis, indisponíveis e imprescritíveis (§ 4º), autorização do Congresso para lavra/hídricos
  e legitimidade processual com intervenção obrigatória do Ministério Público.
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

end Constituicao1988.TituloVIII
