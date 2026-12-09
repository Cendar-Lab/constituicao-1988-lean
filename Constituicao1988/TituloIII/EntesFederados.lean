-- @cf88: id=titulo-3-arts-25-a-33-entes-federados art=arts-25-33 status=formalizado ec=EC-139 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
-- @cf88: id=titulo-3-art-29-A-despesa-camara art=art-29-A status=formalizado ec=EC-109 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
import Constituicao1988.Nucleo.Estrutura
import Constituicao1988.Nucleo.Deontica

/-!
# Título III, Capítulos III, IV e V — Estados, Municípios, DF e Territórios (Arts. 25 a 33 e 29-A)

Formalização conferida contra `fontes/camara-cf88-atualizada-2026-12-09-ec142.html`:
- **Art. 25 (EC 5/1995):** auto-organização estadual, competência residual (§ 1º), gás canalizado
  com vedação expressa a medida provisória (§ 2º) e regiões metropolitanas por LC estadual (§ 3º);
- **Art. 26:** quatro categorias de bens dos Estados;
- **Art. 27 (EC 19/1998):** fórmula exata do número de Deputados Estaduais (`3 * F` até 36; acima
  de 12 federais, `36 + (F - 12)`), mandato de 4 anos e teto de subsídio de 75% dos Deputados Federais;
- **Art. 28 (EC 19/1998 e EC 111/2021):** eleição de Governador/Vice para 4 anos e posse em 6 de janeiro;
- **Art. 29 (EC 1/1992, EC 16/1997, EC 19/1998, EC 25/2000, EC 58/2009):** Lei Orgânica (2 turnos,
  interstício mínimo de 10 dias, aprovação por 2/3), 24 faixas populacionais de Vereadores (9 a 55),
  6 faixas de teto de subsídio de Vereadores (20% a 75% do Deputado Estadual), teto de 5% da receita
  municipal, iniciativa popular local (5% do eleitorado) e segundo turno em Municípios > 200.000 eleitores;
- **Art. 29-A (EC 25/2000, EC 58/2009, EC 109/2021):** 6 faixas percentuais de despesa total do
  Legislativo Municipal (7% a 3,5%), limite de 70% de folha de pagamento (§ 1º), repasse até o dia 20
  de cada mês e crimes de responsabilidade (§§ 2º e 3º);
- **Art. 30 (EC 53/2006):** 9 competências municipais (interesse local, suplementação, tributos, etc.);
- **Art. 31 (EC 139/2026):** controle externo com auxílio dos Tribunais de Contas (vedada extinção,
  criação ou instalação pela EC 139/2026), rejeição do parecer prévio por 2/3, contas à disposição
  por 60 dias anuais;
- **Art. 32 (EC 104/2019):** Distrito Federal — vedada divisão em Municípios, Lei Orgânica (2 turnos,
  10 dias, 2/3), cumulação de competências legislativas de Estados e Municípios (§ 1º);
- **Art. 33:** Territórios Federais (possibilidade de divisão em Municípios, contas ao CN com parecer
  do TCU e órgãos judiciários/MP/DP se população > 100.000 habitantes).
-/

namespace Constituicao1988.TituloIII

open Constituicao1988.Nucleo

-- === Art. 25 e Art. 26: Estados Federados ===

/-- Art. 25, § 1º: competência residual — tudo que não é vedado pela Constituição é reservado aos Estados. -/
def competenciaResidualEstadualArt25P1 (vedadaPelaConstituicao : Bool) : Bool :=
  !vedadaPelaConstituicao

/-- Art. 25, § 2º (EC 5/1995): é vedada medida provisória para regulamentar serviço local de gás canalizado. -/
def medidaProvisoriaGasCanalizadoPermitidaArt25P2 : Bool := false

inductive BemDoEstadoArt26 where
  | aguasSuperficiaisOuSubterraneasSalvoObrasUniao -- I
  | areasIlhasOceanicasCosteirasEmSeuDominio       -- II
  | ilhasFluviaisLacustresNaoDaUniao               -- III
  | terrasDevolutasNaoDaUniao                      -- IV
  deriving Repr, DecidableEq

def todosBensEstadoArt26 : List BemDoEstadoArt26 :=
  [ .aguasSuperficiaisOuSubterraneasSalvoObrasUniao
  , .areasIlhasOceanicasCosteirasEmSeuDominio
  , .ilhasFluviaisLacustresNaoDaUniao
  , .terrasDevolutasNaoDaUniao ]

-- === Art. 27 e Art. 28: Assembleia Legislativa e Governador ===

/--
Fórmula constitucional exata do Art. 27, caput:
- até 12 Deputados Federais: triplo (`3 * depFederais`);
- acima de 12 Deputados Federais: `36 + (depFederais - 12)`.
-/
def numeroDeputadosEstaduaisArt27 (depFederais : Nat) : Nat :=
  if depFederais ≤ 12 then 3 * depFederais else 36 + (depFederais - 12)

/-- Art. 27, § 2º: subsídio máximo do Deputado Estadual = 75% do subsídio do Deputado Federal. -/
def subsidioDeputadoEstadualRespeitaTetoArt27P2 (subEst subFed : Nat) : Prop :=
  100 * subEst ≤ 75 * subFed

def mandatoGovernadorAnosArt28 : Nat := 4
def diaPosseGovernadorJaneiroEC111 : Nat := 6

-- === Art. 29: Municípios ===

/-- Aprovação de Lei Orgânica (Municipal — Art. 29; Distrital — Art. 32): 2 turnos, ≥ 10 dias, ≥ 2/3. -/
structure AprovacaoLeiOrganica where
  doisTurnos : Bool
  intersticioDias : Nat
  votosTurno1 : Nat
  votosTurno2 : Nat
  totalMembrosCasa : Nat
  deriving Repr, DecidableEq

def atingeDoisTerco (votos total : Nat) : Prop :=
  total > 0 ∧ votos ≤ total ∧ 3 * votos ≥ 2 * total

def aprovacaoLeiOrganicaValida (a : AprovacaoLeiOrganica) : Prop :=
  a.doisTurnos = true ∧
  a.intersticioDias ≥ 10 ∧
  atingeDoisTerco a.votosTurno1 a.totalMembrosCasa ∧
  atingeDoisTerco a.votosTurno2 a.totalMembrosCasa

/-- Art. 29, II (EC 16/1997): segundo turno em Municípios com mais de 200.000 eleitores. -/
def municipioTemSegundoTurnoArt29II (eleitores : Nat) : Bool :=
  decide (eleitores > 200000)

/--
Limite máximo de Vereadores segundo as 24 faixas populacionais do Art. 29, IV, "a" a "x"
(redação da EC 58/2009).
-/
def limiteMaximoVereadoresArt29IV (populacao : Nat) : Nat :=
  if populacao ≤ 15000 then 9
  else if populacao ≤ 30000 then 11
  else if populacao ≤ 50000 then 13
  else if populacao ≤ 80000 then 15
  else if populacao ≤ 120000 then 17
  else if populacao ≤ 160000 then 19
  else if populacao ≤ 300000 then 21
  else if populacao ≤ 450000 then 23
  else if populacao ≤ 600000 then 25
  else if populacao ≤ 750000 then 27
  else if populacao ≤ 900000 then 29
  else if populacao ≤ 1050000 then 31
  else if populacao ≤ 1200000 then 33
  else if populacao ≤ 1350000 then 35
  else if populacao ≤ 1500000 then 37
  else if populacao ≤ 1800000 then 39
  else if populacao ≤ 2400000 then 41
  else if populacao ≤ 3000000 then 43
  else if populacao ≤ 4000000 then 45
  else if populacao ≤ 5000000 then 47
  else if populacao ≤ 6000000 then 49
  else if populacao ≤ 7000000 then 51
  else if populacao ≤ 8000000 then 53
  else 55

/--
Percentual máximo do subsídio dos Vereadores em relação ao dos Deputados Estaduais
(Art. 29, VI, "a" a "f", EC 25/2000), retornado em pontos percentuais (20..75).
-/
def percentualMaximoSubsidioVereadorArt29VI (populacao : Nat) : Nat :=
  if populacao ≤ 10000 then 20
  else if populacao ≤ 50000 then 30
  else if populacao ≤ 100000 then 40
  else if populacao ≤ 300000 then 50
  else if populacao ≤ 500000 then 60
  else 75

/-- Art. 29, VII: total de remuneração dos vereadores ≤ 5% da receita do Município. -/
def despesaVereadoresRespeita5PorCentoArt29VII (despesaVereadores receitaMunicipio : Nat) : Prop :=
  100 * despesaVereadores ≤ 5 * receitaMunicipio

/-- Art. 29, XIII: iniciativa popular municipal exige pelo menos 5% do eleitorado. -/
def iniciativaPopularMunicipalValidaArt29XIII (assinaturas eleitorado : Nat) : Prop :=
  eleitorado > 0 ∧ assinaturas ≤ eleitorado ∧ 100 * assinaturas ≥ 5 * eleitorado

-- === Art. 29-A: Despesa do Poder Legislativo Municipal (EC 25/2000, EC 58/2009, EC 109/2021) ===

/--
Percentual máximo da despesa total da Câmara Municipal sobre a base do Art. 29-A, caput,
expresso em décimos de ponto percentual (por mil: 70 = 7,0%; 45 = 4,5%; 35 = 3,5%).
-/
def tetoDespesaCamaraPorMilArt29A (populacao : Nat) : Nat :=
  if populacao ≤ 100000 then 70       -- I: 7%
  else if populacao ≤ 300000 then 60  -- II: 6%
  else if populacao ≤ 500000 then 50  -- III: 5%
  else if populacao ≤ 3000000 then 45 -- IV: 4,5%
  else if populacao ≤ 8000000 then 40 -- V: 4%
  else 35                             -- VI: 3,5%

/-- Verifica limite global de despesa da Câmara Municipal (Art. 29-A, caput e I–VI). -/
def despesaCamaraRespeitaTetoArt29A (populacao despesaTotal baseReceitaAnterior : Nat) : Prop :=
  1000 * despesaTotal ≤ tetoDespesaCamaraPorMilArt29A populacao * baseReceitaAnterior

/-- Art. 29-A, § 1º: a Câmara não gastará mais de 70% de sua receita com folha de pagamento. -/
def folhaCamaraRespeita70PorCentoArt29AP1 (gastoFolha receitaCamara : Nat) : Prop :=
  100 * gastoFolha ≤ 70 * receitaCamara

def diaLimiteRepasseDuodecimoArt29AP2II : Nat := 20

-- === Art. 30 e Art. 31: Competências e Fiscalização Municipal ===

inductive CompetenciaMunicipalArt30 where
  | legislarInteresseLocal                 -- I
  | suplementarLegislacaoFederalEstadual   -- II
  | tributosMunicipaisERendas              -- III
  | criarOrganizarSuprimirDistritos        -- IV
  | servicosLocaisTransporteColetivo       -- V
  | educacaoInfantilEnsinoFundamental      -- VI (EC 53/2006)
  | atendimentoSaudePopulacao              -- VII
  | ordenamentoTerritorialSoloUrbano       -- VIII
  | patrimonioHistoricoCulturalLocal       -- IX
  deriving Repr, DecidableEq

def todasCompetenciasArt30 : List CompetenciaMunicipalArt30 :=
  [ .legislarInteresseLocal, .suplementarLegislacaoFederalEstadual
  , .tributosMunicipaisERendas, .criarOrganizarSuprimirDistritos
  , .servicosLocaisTransporteColetivo, .educacaoInfantilEnsinoFundamental
  , .atendimentoSaudePopulacao, .ordenamentoTerritorialSoloUrbano
  , .patrimonioHistoricoCulturalLocal ]

/-- Art. 31, § 1º (EC 139/2026) e § 4º: vedadas criação, instalação ou extinção de TCM/CCM existentes. -/
def criacaoOuExtincaoTribunalContasMunicipalPermitidaEC139 : Bool := false

/-- Art. 31, § 2º: parecer prévio sobre contas do Prefeito só cai por decisão de 2/3 da Câmara. -/
def parecerPrevioRejeitadoArt31P2 (votosContra totalVereadores : Nat) : Prop :=
  atingeDoisTerco votosContra totalVereadores

def diasContasMunicipaisDisposicaoContribuinteArt31P3 : Nat := 60

-- === Art. 32 e Art. 33: Distrito Federal e Territórios ===

/-- Art. 32, caput: é vedada a divisão do Distrito Federal em Municípios. -/
def divisaoDFEmMunicipiosPermitidaArt32 : Bool := false

/-- Art. 33, § 1º: Territórios Federais podem ser divididos em Municípios. -/
def divisaoTerritorioEmMunicipiosPermitidaArt33P1 : Bool := true

/-- Art. 33, § 3º: Território com mais de 100.000 habitantes possui Judiciário de 1ª e 2ª instâncias, MP e DP. -/
def territorioExigeEstruturaJudiciariaCompletaArt33P3 (populacao : Nat) : Bool :=
  decide (populacao > 100000)

/-- Art. 32, § 1º: o DF acumula as competências legislativas reservadas aos Estados e aos Municípios. -/
def dfDetemCompetenciaEstadualEMunicipalArt32P1 (eEstadual eMunicipal : Bool) : Bool :=
  eEstadual || eMunicipal

-- === Teoremas verificados (Arts. 25 a 33 e 29-A) ===

theorem todosBensEstadoArt26_contagem : todosBensEstadoArt26.length = 4 := rfl
theorem todasCompetenciasArt30_contagem : todasCompetenciasArt30.length = 9 := rfl

/-- Art. 27: bancada mínima federal (8) gera 24 deputados estaduais; 12 gera 36; máxima (70) gera 94. -/
theorem deputadosEstaduais_marcos_art27 :
    numeroDeputadosEstaduaisArt27 8 = 24 ∧
    numeroDeputadosEstaduaisArt27 12 = 36 ∧
    numeroDeputadosEstaduaisArt27 70 = 94 :=
  ⟨rfl, rfl, rfl⟩

/-- Fórmula do Art. 27 é estritamente crescente com a bancada federal. -/
theorem deputadosEstaduais_monotona {a b : Nat} (h : a ≤ b) :
    numeroDeputadosEstaduaisArt27 a ≤ numeroDeputadosEstaduaisArt27 b := by
  unfold numeroDeputadosEstaduaisArt27
  split <;> split <;> omega

private theorem ite_preserva (P : Nat → Prop) {c : Prop} [Decidable c] {a b : Nat}
    (ha : P a) (hb : P b) : P (if c then a else b) := by
  split <;> assumption

/-- Art. 29, IV (EC 58/2009): o teto de vereadores fica sempre no intervalo fechado [9, 55] e é sempre ímpar. -/
theorem vereadores_art29IV_limites_e_impar (pop : Nat) :
    9 ≤ limiteMaximoVereadoresArt29IV pop ∧
    limiteMaximoVereadoresArt29IV pop ≤ 55 ∧
    limiteMaximoVereadoresArt29IV pop % 2 = 1 := by
  change (fun v => 9 ≤ v ∧ v ≤ 55 ∧ v % 2 = 1) (limiteMaximoVereadoresArt29IV pop)
  unfold limiteMaximoVereadoresArt29IV
  repeat (first
    | exact ⟨by omega, by omega, by omega⟩
    | apply ite_preserva (fun v => 9 ≤ v ∧ v ≤ 55 ∧ v % 2 = 1))

/-- Art. 29, IV: exemplos concretos (Rio de Janeiro ~6,2M -> 51 vereadores; São Paulo >8M -> 55 vereadores). -/
theorem vereadores_exemplos_rio_e_sp :
    limiteMaximoVereadoresArt29IV 6200000 = 51 ∧
    limiteMaximoVereadoresArt29IV 11500000 = 55 :=
  ⟨rfl, rfl⟩

/--
Art. 27, § 2º combinado com Art. 29, VI: mesmo na maior faixa (> 500.000 hab., 75% do Dep. Estadual),
o subsídio de Vereador não ultrapassa 56,25% (`5625 / 10000`) do subsídio de Deputado Federal.
-/
theorem teto_composto_vereador_sobre_deputado_federal
    {subVer subEst subFed : Nat}
    (hEst : subsidioDeputadoEstadualRespeitaTetoArt27P2 subEst subFed)
    (hVer : 100 * subVer ≤ 75 * subEst) :
    10000 * subVer ≤ 5625 * subFed := by
  unfold subsidioDeputadoEstadualRespeitaTetoArt27P2 at hEst
  omega

/-- Art. 29-A: percentual máximo da Câmara decresce conforme cresce a população (7,0% até 3,5%). -/
theorem tetoDespesaCamara_limites (pop : Nat) :
    35 ≤ tetoDespesaCamaraPorMilArt29A pop ∧ tetoDespesaCamaraPorMilArt29A pop ≤ 70 := by
  change (fun v => 35 ≤ v ∧ v ≤ 70) (tetoDespesaCamaraPorMilArt29A pop)
  unfold tetoDespesaCamaraPorMilArt29A
  repeat (first
    | exact ⟨by omega, by omega⟩
    | apply ite_preserva (fun v => 35 ≤ v ∧ v ≤ 70))

/-- Contraste Art. 32 vs. Art. 33, § 1º: DF não se divide em Municípios, mas Territórios podem. -/
theorem contraste_divisao_municipios_df_vs_territorios :
    divisaoDFEmMunicipiosPermitidaArt32 = false ∧
    divisaoTerritorioEmMunicipiosPermitidaArt33P1 = true :=
  ⟨rfl, rfl⟩

end Constituicao1988.TituloIII
