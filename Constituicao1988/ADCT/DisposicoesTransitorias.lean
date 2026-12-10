-- @cf88: id=adct-arts-1-a-140-disposicoes-transitorias art=adcts-1-140 status=formalizado ec=EC-142 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
-- @cf88: id=adct-art-18-A-tocantins art=adct-18-A status=formalizado ec=EC-110 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
-- @cf88: id=adct-art-54-A-seringueiros art=adct-54-A status=formalizado ec=EC-78 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
-- @cf88: id=adct-art-60-A-revisao-fundeb art=adct-60-A status=formalizado ec=EC-108 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
-- @cf88: id=adct-art-76-A-dre-estados art=adct-76-A status=formalizado ec=EC-132 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
-- @cf88: id=adct-art-76-B-drm-municipios art=adct-76-B status=formalizado ec=EC-136 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
-- @cf88: id=adct-art-92-A-zfm-50-anos art=adct-92-A status=formalizado ec=EC-83 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
-- @cf88: id=adct-art-92-B-zfm-ibs-cbs art=adct-92-B status=formalizado ec=EC-132 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
-- @cf88: id=adct-art-107-A-teto-precatorios art=adct-107-A status=formalizado ec=EC-126 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
-- @cf88: id=adct-art-111-A-revogado-ec126 art=adct-111-A status=formalizado ec=EC-126 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
-- @cf88: id=adct-art-116-A-consorcios-previdencia art=adct-116-A status=formalizado ec=EC-136 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
import Constituicao1988.Nucleo.Estrutura
import Constituicao1988.TituloV.DefesaDoEstado
import Constituicao1988.TituloVIII.OrdemSocial

/-!
# Ato das Disposições Constitucionais Transitórias — ADCT (150 artigos: Arts. 1º a 140 + 10 artigos letrados)

Seleção de regras, constantes e provas. O panorama abaixo inclui disposições apenas descritas, não necessariamente implementadas. Fonte textual: `fontes/camara-cf88-atualizada-2026-12-09-ec142.html`
(atualizada até a **EC 142, de 03/12/2026**):
- **Transição Originária de 1988 (Arts. 1º–70 e 18-A, 54-A, 60-A):**
  - Plebiscito de 1993 (Art. 2º), revisão constitucional em 5 anos por maioria absoluta unicameral
    (Art. 3º), anistia política (Art. 8º), estabilidade provisória da gestante (5 meses após o parto)
    e do cipeiro (1 ano) + licença-paternidade de 5 dias (Art. 10);
  - Criação do Estado do Tocantins (Art. 13) e convalidação de seus atos de instalação em 5 anos
    (`Art. 18-A` — EC 110/2021), transformação de Roraima/Amapá (Art. 14) e incorporação de
    Fernando de Noronha a Pernambuco (Art. 15), estabilidade excepcional de 5 anos (Art. 19);
  - Indenização de R$ 25.000 aos seringueiros (`Art. 54-A` — EC 78/2014), quilombolas (Art. 68),
    escalonamento da complementação da União ao Fundeb 2021–2026 (12% → 23%, Art. 60) e revisão
    decenal (`Art. 60-A` — EC 108/2020);
- **Zona Franca de Manaus (Arts. 40, 92, 92-A e 92-B):** prorrogações sucessivas de 25 + 10 + 50
  = **85 anos** (1988 → **2073**) e salvaguarda de diferencial competitivo sob IBS/CBS (`92-B` — EC 132/2023);
- **Desvinculações de Receitas (Arts. 76, 76-A e 76-B — EC 132/2023, EC 135/2024, EC 136/2025 e EC 142/2026):**
  - DRU (30% até 2032, excluindo seguridade, salário-educação, transferências e **FNSP/FUNPEN**
    pela **EC 142/2026**), DRE Estados/DF (30% até 2032) e DRM Municípios (**50%** até 2026 e
    **30%** de 2027 a 2032 pela **EC 136/2025**);
- **Dispositivos revogados no ADCT:** `Art. 91` (revogado pela EC 109/2021), `Art. 108` (revogado
  pela EC 113/2021) e os arts. 106, 107, 109, 110, 111, 111-A, 112 e 114 (Novo Regime Fiscal da
  EC 95/2016), revogados pela EC 126/2022, art. 9º, após a sanção da LC 200/2023 (30/08/2023). A
  compilação da Câmara ainda traz o texto desses oito; a revogação vem de `fontes/revogacoes-sem-nota.tsv`;
- **Precatórios, Regime Fiscal e Parcelamentos Previdenciários (Arts. 86–87, 97, 101–117, 107-A, 111-A, 116-A):**
  - RPV subsidiária (40 SM Estados/DF, 30 SM Municípios — Arts. 87 e 97 § 12), atualização IPCA + 2% a.a.
    limitada à Selic (Art. 97 §§ 16 e 16-A — EC 136/2025), estimativa obrigatória de impacto (Art. 113),
    parcelamento previdenciário em até **300 meses** para Estados, Municípios e consórcios públicos
    (`115`, `116`, `116-A` — EC 136/2025) com juros reais escalonados (0%, 1%, 2%, 4%);
- **Transição da Reforma Tributária (Arts. 124–136 — EC 132/2023):**
  - Alíquotas-teste em 2026 (`0,1%` IBS + `0,9%` CBS = `1,0%`, Art. 125) e 2027–2028 (`0,05%` + `0,05%`,
    Art. 127), extinção PIS/COFINS em 2027 (Art. 126), redução decrescente ICMS/ISS em 2029–2032
    (`9/10`, `8/10`, `7/10`, `6/10`, Art. 128), extinção definitiva ICMS/ISS em **2033** (Art. 129),
    transição federativa de 50 anos (2029–2077, Art. 131: 80%, 90% e queda exata de 2% ao ano = 1/45 de 90%)
    e compensação de saldos credores de ICMS em 240 parcelas mensais (Art. 134);
- **Segurança Pública e Limite de Vinculações (Arts. 138–140 — EC 135/2024 e EC 142/2026):**
  - Trava de vinculações até 2032 (Art. 138); vedação de contingenciamento/transposição do FNSP,
    FUNPEN e FUNAPOL (Art. 139); e destinação de **10%** do superávit do Fundo Social ao FNSP/FUNPEN
    em 3 terços anuais (2027: 1/3, 2028: 2/3, 2029+: integral, Art. 140), com repasse obrigatório
    de **50%** aos Estados e DF (Art. 140, § 1º ↔ Art. 144, § 12).
-/

namespace Constituicao1988.ADCT

open Constituicao1988.Nucleo
open Constituicao1988.TituloV
open Constituicao1988.TituloVIII

-- === Transição Originária e Dispositivos Históricos (Arts. 1º a 70) ===

def anoPromulgacaoCF88 : Nat := 1988
def mesesEstabilidadeGestantePosPartoADCT10IIb : Nat := 5
def diasLicencaPaternidadeProvisoriaADCT10P1 : Nat := 5
def anosConvalidacaoAtosTocantinsADCT18A : Nat := 5
def indenizacaoSeringueirosReaisADCT54A : Nat := 25000
def periodicidadeRevisaoFundebAnosADCT60A : Nat := 10

/-- Art. 60 do ADCT (EC 108/2020): escalonamento da complementação da União ao Fundeb (2021–2026). -/
def complementacaoUniaoFundebPorAnoADCT60 (ano : Nat) : Nat :=
  if ano ≤ 2020 then 0
  else if ano = 2021 then 12
  else if ano = 2022 then 15
  else if ano = 2023 then 17
  else if ano = 2024 then 19
  else if ano = 2025 then 21
  else 23

-- === Zona Franca de Manaus (Arts. 40, 92, 92-A e 92-B) ===

def prazoZFMOriginalAnosADCT40 : Nat := 25
def prorrogacaoZFMEC42AnosADCT92 : Nat := 10
def prorrogacaoZFMEC83AnosADCT92A : Nat := 50

def anoTerminoZonaFrancaManausADCT : Nat :=
  anoPromulgacaoCF88 + prazoZFMOriginalAnosADCT40 + prorrogacaoZFMEC42AnosADCT92 + prorrogacaoZFMEC83AnosADCT92A

-- === Desvinculações DRU/DRE/DRM (Arts. 76, 76-A e 76-B — EC 135/2024, EC 136/2025 e EC 142/2026) ===

def anoLimiteDesvinculacoesADCT76 : Nat := 2032
def percentualDRUUniaoADCT76 : Nat := 30
def percentualDREEstadosDFADCT76A : Nat := 30

/-- Art. 76-B do ADCT (EC 136/2025): desvinculação municipal de 50% até 2026, 30% em 2027–2032, 0% depois. -/
def percentualDRMMunicipiosADCT76B (ano : Nat) : Nat :=
  if ano ≤ 2026 then 50
  else if ano ≤ anoLimiteDesvinculacoesADCT76 then 30
  else 0

/-- Art. 76, § 6º (EC 142/2026): receitas dos fundos do Art. 144, § 11 (FNSP e FUNPEN) são imunes à DRU. -/
def druIncideSobreFundosSegurancaArt144P11ADCT76P6 : Bool := false

-- === Dispositivos Revogados no ADCT ===

/-- Art. 91 do ADCT: expressamente revogado pela Emenda Constitucional nº 109, de 2021. -/
def vigenciaADCT91 : EstadoVigencia :=
  .revogadaPor { numero := 109, ano := 2021 }

/-- Art. 108 do ADCT: expressamente revogado pela Emenda Constitucional nº 113, de 2021. -/
def vigenciaADCT108 : EstadoVigencia :=
  .revogadaPor { numero := 113, ano := 2021 }

/-- EC 126/2022, art. 9º: "Ficam revogados os arts. 106, 107, 109, 110, 111, 111-A, 112 e 114 do Ato
das Disposições Constitucionais Transitórias após a sanção da lei complementar prevista no art. 6º".
A condição se cumpriu com a LC 200, de 30/08/2023 (`fontes/camara-lc200-2023-08-30-original.html`).
O estado modelado é o da EC 142 (2026), posterior à condição. -/
def ecRevogacaoNovoRegimeFiscal : EmendaConstitucional := { numero := 126, ano := 2022 }

/-- Artigos do ADCT revogados pela EC 126/2022, art. 9º, na ordem da enumeração. -/
def artigosRevogadosEC126Art9 : List String := ["106", "107", "109", "110", "111", "111-A", "112", "114"]

/-- Vigência, no estado da EC 142, de um artigo do bloco dos arts. 106 a 114 do ADCT (Novo Regime Fiscal
da EC 95/2016). `107-A` (EC 114/2021) e `113` (EC 95/2016) ficam fora da enumeração do art. 9º. -/
def vigenciaADCTNovoRegimeFiscal (artigo : String) : EstadoVigencia :=
  if artigo ∈ artigosRevogadosEC126Art9 then .revogadaPor ecRevogacaoNovoRegimeFiscal
  else if artigo = "107-A" then .incluidaPor { numero := 114, ano := 2021 }
  else if artigo = "113" then .incluidaPor { numero := 95, ano := 2016 }
  else .redacaoOriginal

-- === Precatórios, RPV Subsidiária e Parcelamentos Previdenciários (Arts. 87, 97, 115–117 e 116-A) ===

def rpvSubsidiariaEstadosDFSalariosMinimosADCT87I : Nat := 40
def rpvSubsidiariaMunicipiosSalariosMinimosADCT87II : Nat := 30
def prazoMaximoParcelamentoPrevidenciarioMesesADCT115E116 : Nat := 300

/-- Art. 116, § 3º, II a V (EC 136/2025): juros reais anuais (%) conforme percentual quitado em 18 meses. -/
def jurosReaisParcelamentoMunicipalADCT116P3 (percentualQuitado18Meses : Nat) : Nat :=
  if percentualQuitado18Meses ≥ 20 then 0
  else if percentualQuitado18Meses ≥ 10 then 1
  else if percentualQuitado18Meses ≥ 5 then 2
  else 4

-- === Transição da Reforma Tributária (Arts. 124 a 136 — EC 132/2023) ===

-- Alíquotas-teste de 2026 (em décimos de %: 1 = 0,1%, 9 = 0,9%, 10 = 1,0%) — Art. 125
def aliquotaTesteIBSEstadual2026DecimosADCT125 : Nat := 1
def aliquotaTesteCBS2026DecimosADCT125 : Nat := 9

-- Alíquotas-teste de 2027–2028 (em centésimos de %: 5 = 0,05%, 10 = 0,10%) — Art. 127
def aliquotaTesteIBSEstadual2027CentesimosADCT127 : Nat := 5
def aliquotaTesteIBSMunicipal2027CentesimosADCT127 : Nat := 5

/-- Arts. 128 e 129 do ADCT (EC 132/2023): proporção remanescente (em décimos) das alíquotas de ICMS e ISS por ano. -/
def proporcaoDecimosICMS_ISS_PorAnoADCT128_129 (ano : Nat) : Nat :=
  if ano ≤ 2028 then 10
  else if ano = 2029 then 9
  else if ano = 2030 then 8
  else if ano = 2031 then 7
  else if ano = 2032 then 6
  else 0 -- extinção definitiva a partir de 2033 (Art. 129)

/--
Art. 131, § 1º do ADCT (EC 132/2023): percentual de retenção na transição da distribuição do IBS (2029–2077):
- 2029 a 2032: 80%;
- 2033: 90%;
- 2034 a 2077: redução à razão exata de 1/45 de 90% (= 2 pontos percentuais) por ano, atingindo 2% em 2077 e 0% em 2078.
-/
def percentualRetencaoTransicaoIBSADCT131 (ano : Nat) : Nat :=
  if ano < 2029 then 0
  else if ano ≤ 2032 then 80
  else if ano = 2033 then 90
  else if ano ≤ 2077 then 90 - 2 * (ano - 2033)
  else 0

def parcelasCompensacaoSaldoCredorICMSADCT134P3II : Nat := 240 -- 20 anos

-- === Segurança Pública na EC 142/2026 (Arts. 139 e 140 do ADCT) ===

def percentualSuperavitFundoSocialSegurancaADCT140 : Nat := 10

/-- Art. 140, § 2º do ADCT (EC 142/2026): fração (em terços: 0, 1, 2 ou 3) de vigência da destinação ao FNSP/FUNPEN. -/
def tercosVigenciaFundoSocialSegurancaADCT140P2 (ano : Nat) : Nat :=
  if ano < 2027 then 0
  else if ano = 2027 then 1
  else if ano = 2028 then 2
  else 3

/-- Art. 139 do ADCT (EC 142/2026): contingenciamento só admitido se houver frustração na arrecadação da fonte. -/
def contingenciamentoFundosSegurancaPermitidoADCT139I (frustracaoArrecadacaoFonte : Bool) : Bool :=
  frustracaoArrecadacaoFonte

-- === Teoremas verificados do ADCT ===

/-- Arts. 40, 92 e 92-A: a Zona Franca de Manaus tem prazo constitucional total de 85 anos (até 2073). -/
theorem zona_franca_manaus_ate_2073 :
    prazoZFMOriginalAnosADCT40 + prorrogacaoZFMEC42AnosADCT92 + prorrogacaoZFMEC83AnosADCT92A = 85 ∧
    anoTerminoZonaFrancaManausADCT = 2073 :=
  ⟨rfl, rfl⟩

/-- Art. 60 do ADCT ↔ Art. 212-A, V: no 6º ano (2026), a complementação do Fundeb atinge exatamente os 23% permanentes. -/
theorem transicao_fundeb_2026_atinge_piso_permanente_23 :
    10 * complementacaoUniaoFundebPorAnoADCT60 2026 =
      complementacaoUniaoFundebTotalPorMilArt212AV := rfl

/-- Art. 76-B (EC 136/2025): desvinculação municipal cai de 50% (2026) para 30% (2027–2032) e encerra em 2033. -/
theorem drm_municipios_ec136_trajetoria :
    percentualDRMMunicipiosADCT76B 2026 = 50 ∧
    percentualDRMMunicipiosADCT76B 2027 = 30 ∧
    percentualDRMMunicipiosADCT76B 2032 = 30 ∧
    percentualDRMMunicipiosADCT76B 2033 = 0 :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Arts. 91 e 108 do ADCT foram revogados por emendas constitucionais e não estão vigentes. -/
theorem adct91_e_adct108_revogados_nao_vigentes :
    vigenciaADCT91.vigente = false ∧ vigenciaADCT108.vigente = false :=
  ⟨rfl, rfl⟩

/-- EC 126/2022, art. 9º: os oito artigos enumerados não estão vigentes; 107-A e 113, vizinhos fora
da enumeração, continuam vigentes (controles contra uma revogação do bloco inteiro). -/
theorem adct_novo_regime_fiscal_revogado_ec126 :
    (∀ a ∈ artigosRevogadosEC126Art9, (vigenciaADCTNovoRegimeFiscal a).vigente = false) ∧
    (vigenciaADCTNovoRegimeFiscal "107-A").vigente = true ∧
    (vigenciaADCTNovoRegimeFiscal "113").vigente = true ∧
    artigosRevogadosEC126Art9.length = 8 := by
  refine ⟨?_, rfl, rfl, rfl⟩
  intro a ha
  simp [vigenciaADCTNovoRegimeFiscal, ha, EstadoVigencia.vigente]

/-- Art. 125 e Art. 127 (EC 132/2023): soma exata das alíquotas-teste (2026 = 1,0%; 2027–2028 = 0,10%). -/
theorem reforma_tributaria_aliquotas_teste_exatas :
    aliquotaTesteIBSEstadual2026DecimosADCT125 + aliquotaTesteCBS2026DecimosADCT125 = 10 ∧
    aliquotaTesteIBSEstadual2027CentesimosADCT127 + aliquotaTesteIBSMunicipal2027CentesimosADCT127 = 10 :=
  ⟨rfl, rfl⟩

/-- Arts. 128 e 129 (EC 132/2023): trajetória decrescente de ICMS/ISS até extinção definitiva em 2033. -/
theorem reforma_tributaria_extincao_icms_iss_2033 :
    proporcaoDecimosICMS_ISS_PorAnoADCT128_129 2028 = 10 ∧
    proporcaoDecimosICMS_ISS_PorAnoADCT128_129 2029 = 9 ∧
    proporcaoDecimosICMS_ISS_PorAnoADCT128_129 2030 = 8 ∧
    proporcaoDecimosICMS_ISS_PorAnoADCT128_129 2031 = 7 ∧
    proporcaoDecimosICMS_ISS_PorAnoADCT128_129 2032 = 6 ∧
    proporcaoDecimosICMS_ISS_PorAnoADCT128_129 2033 = 0 :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- Art. 131, § 1º (EC 132/2023): transição de 50 anos do IBS cai exatamente 2%/ano de 2033 (90%) até 2077 (2%) e zera em 2078. -/
theorem reforma_tributaria_transicao_ibs_2029_2078 :
    percentualRetencaoTransicaoIBSADCT131 2029 = 80 ∧
    percentualRetencaoTransicaoIBSADCT131 2032 = 80 ∧
    percentualRetencaoTransicaoIBSADCT131 2033 = 90 ∧
    percentualRetencaoTransicaoIBSADCT131 2034 = 88 ∧
    percentualRetencaoTransicaoIBSADCT131 2077 = 2 ∧
    percentualRetencaoTransicaoIBSADCT131 2078 = 0 :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- Arts. 76 § 6º, 139 e 140 do ADCT ↔ Art. 144, § 12 (EC 142/2026): blindagem do FNSP/FUNPEN e escalonamento 1/3 ao ano. -/
theorem ec142_blindagem_fundos_seguranca_e_escalonamento :
    druIncideSobreFundosSegurancaArt144P11ADCT76P6 = false ∧
    contingenciamentoFundosSegurancaPermitidoADCT139I false = false ∧
    tercosVigenciaFundoSocialSegurancaADCT140P2 2027 = 1 ∧
    tercosVigenciaFundoSocialSegurancaADCT140P2 2028 = 2 ∧
    tercosVigenciaFundoSocialSegurancaADCT140P2 2029 = 3 ∧
    percentualRepasseObrigatorioFNSPArt144P12 = 50 :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

end Constituicao1988.ADCT
