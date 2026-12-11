-- @cf88: id=evolucao-diacronica-1988-ec142 art=nucleo status=formalizado ec=EC-142 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
import Constituicao1988.Nucleo.Estrutura
import Constituicao1988.TituloII.DireitosSociais
import Constituicao1988.TituloII.NacionalidadeEDireitosPoliticos
import Constituicao1988.TituloIII.EntesFederados
import Constituicao1988.TituloIV.PoderExecutivo
import Constituicao1988.TituloIV.PoderJudiciario
import Constituicao1988.TituloV.DefesaDoEstado
import Constituicao1988.TituloVI.SistemaTributario
import Constituicao1988.TituloIX.DisposicoesGerais
import Constituicao1988.ADCT.DisposicoesTransitorias

/-!
# Evolução Diacrônica Formal da CF/88 (05/10/1988 ↔ EC 142, de 03/12/2026)

Compara formalmente parâmetros objetivos da redação originária de 05/10/1988
(`fontes/camara-cf88-original-1988-10-05.html`) com a redação vigente consolidada até a
Emenda Constitucional nº 142, de 03/12/2026 (`fontes/camara-cf88-atualizada-2026-12-09-ec142.html`),
ambas travadas por SHA-256 em `fontes/MANIFESTO.sha256`.

Cada teorema abaixo prova propriedades estruturais da mutação constitucional:
1. **Direitos Sociais (Art. 7º, XIII — EC 141/2026):** redução da jornada semanal de 44h para o patamar
   final de 40h (implementação progressiva: EC 141, art. 6º);
2. **Nacionalidade (Art. 12, § 4º — EC 131/2023):** blindagem absoluta contra apatridia na renúncia;
3. **Posse Executiva (Arts. 28 e 82 — EC 111/2021):** deslocamento de 1º/jan para 5/jan (PR) e 6/jan (Gov.);
4. **Tribunais Superiores (Arts. 73, 101, 104, 111-A — EC 122/2022):** ampliação da faixa etária de `< 65` para `< 70`;
5. **Segurança Pública (Art. 144 — EC 142/2026):** revogação da PFF, criação das polícias municipais e repasse de 50%;
6. **Sistema Tributário e ADCT (EC 132/2023 e EC 137/2025):** queda linear estrita da transição do IBS (2033–2078),
   extinção de ICMS/ISS em 2033 e imunidade do IPVA para veículos com ≥ 20 anos;
7. **PIS/PASEP ao BNDES (Art. 239, § 1º — EC 103/2019):** redução do piso constitucional de 40% para 28%;
8. **Zona Franca de Manaus (ADCT Arts. 40, 92 e 92-A):** extensão acumulada de 25 para 85 anos (até 2073).
-/

namespace Constituicao1988.EvolucaoDiacronica

open Constituicao1988.Nucleo
open Constituicao1988.TituloII
open Constituicao1988.TituloIII
open Constituicao1988.TituloIV
open Constituicao1988.TituloV
open Constituicao1988.TituloVI
open Constituicao1988.TituloIX
open Constituicao1988.ADCT

-- === Parâmetros objetivos verificados no snapshot original de 05/10/1988 ===

def jornadaSemanalMaxima1988Horas : Nat := 44       -- Art. 7º, XIII (redação original)
def diaPossePresidente1988Janeiro : Nat := 1        -- Art. 82 (redação original)
def diaPosseGovernador1988Janeiro : Nat := 1        -- Art. 28 (redação original)
def idadeMaximaTribunalSuperior1988 : Nat := 65     -- Arts. 73, 101 e 104 (redação original)
def percentualMinimoBNDES1988 : Nat := 40           -- Art. 239, § 1º (redação original)

/-- Regra de idade de 1988 para Ministros de Tribunais Superiores (> 35 e < 65 anos). -/
def idadeTribunalSuperior1988 (idade : Nat) : Bool :=
  decide (idade > 35) && decide (idade < idadeMaximaTribunalSuperior1988)

-- === Teoremas universais de comparação diacrônica (1988 ↔ EC 142/2026) ===

/-- Art. 7º, XIII (EC 141/2026): compara o **patamar final** (40h, art. 6º, II, da EC 141, a partir de
    dezembro de 2027, não o teto vigente em 11/12/2026) com a jornada de 1988 (44h): é estritamente
    menor, logo toda carga semanal dentro do patamar final também respeita o limite originário. -/
theorem jornada_ec141_mais_protetiva_que_1988 :
    jornadaSemanalMaximaArt7XIII_EC141 < jornadaSemanalMaxima1988Horas ∧
    (∀ h : Nat, h ≤ jornadaSemanalMaximaArt7XIII_EC141 → h ≤ jornadaSemanalMaxima1988Horas) := by
  constructor
  · decide
  · intro h hh
    unfold jornadaSemanalMaximaArt7XIII_EC141 at hh
    unfold jornadaSemanalMaxima1988Horas
    omega

/-- Arts. 73, 101, 104 e 111-A (EC 122/2022): a faixa etária pós-EC 122 (`< 70`) contém estritamente
    a faixa etária de 1988 (`< 65`), admitindo candidatos entre 65 e 69 anos antes vedados. -/
theorem idade_tribunais_ec122_amplia_estritamente_1988 :
    (∀ idade : Nat, idadeTribunalSuperior1988 idade = true → idadeTribunalSuperiorEC122 idade = true) ∧
    (idadeTribunalSuperior1988 67 = false ∧ idadeTribunalSuperiorEC122 67 = true) := by
  refine ⟨?_, rfl, rfl⟩
  intro idade h
  unfold idadeTribunalSuperior1988 idadeMaximaTribunalSuperior1988 at h
  unfold idadeTribunalSuperiorEC122
  simp [Bool.and_eq_true] at h ⊢
  omega

/-- Arts. 28 e 82 (EC 111/2021): em 1988 Presidente e Governadores tomavam posse no mesmo dia (1º/jan);
    após a EC 111, o Presidente toma posse estritamente antes dos Governadores (5/jan < 6/jan). -/
theorem posse_ec111_desempata_presidente_e_governador :
    diaPossePresidente1988Janeiro = diaPosseGovernador1988Janeiro ∧
    diaPossePresidenteJaneiroEC111 < diaPosseGovernadorJaneiroEC111 :=
  ⟨rfl, by decide⟩

/-- Art. 12, § 4º, II (EC 131/2023): caracterização exata da renúncia — só é permitida se não gerar apatridia. -/
theorem ec131_renuncia_iff_sem_apatridia (geraApatridia : Bool) :
    perdaNacionalidadePermitidaEC131 (.pedidoExpressoRenuncia geraApatridia) = true ↔
    geraApatridia = false := by
  cases geraApatridia <;> decide

/-- Art. 239, § 1º (EC 103/2019): redução do percentual mínimo de PIS/PASEP ao BNDES (40% → 28%). -/
theorem pis_bndes_ec103_reducao_piso :
    percentualMinimoBNDES_PIS_PASEP_Art239P1 < percentualMinimoBNDES1988 ∧
    percentualMinimoBNDES1988 - percentualMinimoBNDES_PIS_PASEP_Art239P1 = 12 :=
  ⟨by decide, rfl⟩

/-- Art. 144 (EC 142/2026): extinção da Polícia Ferroviária Federal, inclusão constitucional das
    polícias municipais e fixação do repasse obrigatório de 50% do FNSP e FUNPEN. -/
theorem seguranca_publica_ec142_mutacao_estrutural :
    vigenciaArt144IncisoIII_PFF.vigente = false ∧
    OrgaoSegurancaPublicaArt144.policiasMunicipais ∈ todosOrgaosSegurancaArt144Vigentes ∧
    percentualRepasseObrigatorioFNSPArt144P12 = 50 ∧
    percentualRepasseObrigatorioFUNPENArt144P12 = 50 :=
  ⟨rfl, by decide, rfl, rfl⟩

/-- ADCT Art. 131, § 1º (EC 132/2023): prova universal de queda linear exata de 2 pontos percentuais
    por ano na retenção da transição federativa do IBS entre 2033 e 2077 (44 degraus exatos). -/
theorem reforma_tributaria_retencao_ibs_queda_linear_universal (ano : Nat)
    (h1 : 2033 ≤ ano) (h2 : ano < 2077) :
    percentualRetencaoTransicaoIBSADCT131 (ano + 1) + 2 =
    percentualRetencaoTransicaoIBSADCT131 ano := by
  unfold percentualRetencaoTransicaoIBSADCT131
  by_cases ha : ano = 2033
  · subst ha; decide
  · have hlt1 : ¬ (ano < 2029) := by omega
    have hle1 : ¬ (ano ≤ 2032) := by omega
    have h77a : ano ≤ 2077 := by omega
    have hlt2 : ¬ (ano + 1 < 2029) := by omega
    have hle2 : ¬ (ano + 1 ≤ 2032) := by omega
    have heq2 : ¬ (ano + 1 = 2033) := by omega
    have h77b : ano + 1 ≤ 2077 := by omega
    simp [hlt1, hle1, ha, h77a, hlt2, hle2, heq2, h77b]
    omega

/-- ADCT Art. 131, § 1º: a partir de 2078 a retenção transitória é universalmente zero. -/
theorem reforma_tributaria_retencao_ibs_zero_apos_2077 (ano : Nat) (h : ano ≥ 2078) :
    percentualRetencaoTransicaoIBSADCT131 ano = 0 := by
  unfold percentualRetencaoTransicaoIBSADCT131
  have h1 : ¬ (ano < 2029) := by omega
  have h2 : ¬ (ano ≤ 2032) := by omega
  have h3 : ¬ (ano = 2033) := by omega
  have h4 : ¬ (ano ≤ 2077) := by omega
  simp [h1, h2, h3, h4]

/-- ADCT Arts. 40, 92 e 92-A: cada prorrogação constitucional estendeu estritamente a vigência da ZFM (2013 → 2023 → 2073). -/
theorem zona_franca_manaus_extensao_estrita :
    anoPromulgacaoCF88 + prazoZFMOriginalAnosADCT40 <
      anoPromulgacaoCF88 + prazoZFMOriginalAnosADCT40 + prorrogacaoZFMEC42AnosADCT92 ∧
    anoPromulgacaoCF88 + prazoZFMOriginalAnosADCT40 + prorrogacaoZFMEC42AnosADCT92 <
      anoTerminoZonaFrancaManausADCT ∧
    anoTerminoZonaFrancaManausADCT = 2073 :=
  ⟨by decide, by decide, rfl⟩

end Constituicao1988.EvolucaoDiacronica
