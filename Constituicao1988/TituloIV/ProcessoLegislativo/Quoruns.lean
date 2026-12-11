-- @cf88: id=proc-leg-quoruns art=nucleo status=formalizado ec=EC-142 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
import Constituicao1988.Nucleo.Estrutura

/-!
# Aritmética Exata de Quóruns e Frações Constitucionais

Modela, em aritmética inteira exata (`Nat`, sem arredondamento de ponto flutuante),
os quóruns e patamares numéricos exigidos na Seção VIII (Arts. 59 a 69) e Art. 47:
- **Maioria simples dos presentes** (`2 * votos > presentes`). O Art. 47 exige maioria dos votos, não dos
  presentes: ver `deliberacaoOrdinariaValidaArt47`. O Art. 60, III, fala em maioria relativa dos membros;
- **Maioria absoluta** (Art. 66, § 4º; Art. 67; Art. 69): mais da metade do total de membros (`2 * votos > total`);
- **Um terço** (Art. 60, I): `3 * assinaturas ≥ total`;
- **Três quintos** (Art. 60, § 2º): `5 * votos ≥ 3 * total`;
- **Mais da metade das Assembleias Legislativas** (Art. 60, III): `2 * assembleiasFavoraveis > totalUnidadesFederacao`;
- **Iniciativa popular** (Art. 61, § 2º): ≥ 1% do eleitorado nacional (`100 * assinaturas ≥ eleitorado`),
  distribuído por ≥ 5 Estados, com ≥ 0,3% dos eleitores em cada um (`1000 * assEst ≥ 3 * eleitEst`).
-/

namespace Constituicao1988.TituloIV.ProcessoLegislativo

/-- Casa do Congresso Nacional. -/
inductive CasaCongresso where
  | camaraDeputados
  | senadoFederal
  deriving Repr, DecidableEq

/-- Retorna a outra Casa no fluxo bicameral (Art. 65).

Dispositivos: `art65_cpt`. -/
def CasaCongresso.outra : CasaCongresso → CasaCongresso
  | .camaraDeputados => .senadoFederal
  | .senadoFederal   => .camaraDeputados

theorem outra_involutiva (c : CasaCongresso) : c.outra.outra = c := by
  cases c <;> rfl

/--
Quórum de instalação / presença mínima do Art. 47: presença da maioria absoluta dos membros.
-/
def presencaMinimaArt47 (presentes totalMembros : Nat) : Prop :=
  totalMembros > 0 ∧ 2 * presentes > totalMembros

/-- Maioria simples (ou relativa): mais da metade dos presentes (sem ponto flutuante). -/
def atingeMaioriaSimples (votosFavoraveis presentes : Nat) : Prop :=
  presentes > 0 ∧ votosFavoraveis ≤ presentes ∧ 2 * votosFavoraveis > presentes

def atingeMaioriaSimplesDec (votosFavoraveis presentes : Nat) : Bool :=
  decide (presentes > 0) && decide (votosFavoraveis ≤ presentes) &&
  decide (2 * votosFavoraveis > presentes)

/-- Maioria absoluta: primeiro inteiro estritamente superior à metade do total de membros. -/
def atingeMaioriaAbsoluta (votosFavoraveis totalMembros : Nat) : Prop :=
  totalMembros > 0 ∧ votosFavoraveis ≤ totalMembros ∧ 2 * votosFavoraveis > totalMembros

def atingeMaioriaAbsolutaDec (votosFavoraveis totalMembros : Nat) : Bool :=
  decide (totalMembros > 0) && decide (votosFavoraveis ≤ totalMembros) &&
  decide (2 * votosFavoraveis > totalMembros)

/-- Quórum fracionário exato `num / den` em aritmética inteira (sem ponto flutuante). -/
def atingeFracao (num den votos total : Nat) : Prop :=
  total > 0 ∧ votos ≤ total ∧ den * votos ≥ num * total

def atingeFracaoDec (num den votos total : Nat) : Bool :=
  decide (total > 0) && decide (votos ≤ total) && decide (den * votos ≥ num * total)

/-- Mínimo de um décimo dos membros (Art. 58, § 2º, I — recurso contra poder terminativo). -/
def atingeUmDecimo (assinaturas totalMembros : Nat) : Prop :=
  atingeFracao 1 10 assinaturas totalMembros

/-- Mínimo de um quinto dos membros. Era o quórum do requerimento do ADCT, art. 114 (suspensão da
tramitação para exame de compatibilidade com o Novo Regime Fiscal), revogado pela EC 126/2022,
art. 9º, depois da sanção da LC 200/2023. Nenhum dispositivo vigente usa esse quórum; ele fica
como degrau aritmético da escada de quóruns. -/
def atingeUmQuinto (assinaturas totalMembros : Nat) : Prop :=
  atingeFracao 1 5 assinaturas totalMembros

/-- Mínimo de dois quintos dos membros (Art. 223, § 2º — não-renovação de concessão de radiodifusão). -/
def atingeDoisQuintos (votosFavoraveis totalMembros : Nat) : Prop :=
  atingeFracao 2 5 votosFavoraveis totalMembros

/-- Mínimo de um terço dos membros (Art. 60, I; Art. 58, § 3º). -/
def atingeUmTerco (assinaturas totalMembros : Nat) : Prop :=
  totalMembros > 0 ∧ assinaturas ≤ totalMembros ∧ 3 * assinaturas ≥ totalMembros

def atingeUmTercoDec (assinaturas totalMembros : Nat) : Bool :=
  decide (totalMembros > 0) && decide (assinaturas ≤ totalMembros) &&
  decide (3 * assinaturas ≥ totalMembros)

/-- Mínimo de três quintos dos membros (Art. 60, § 2º). -/
def atingeTresQuintos (votosFavoraveis totalMembros : Nat) : Prop :=
  totalMembros > 0 ∧ votosFavoraveis ≤ totalMembros ∧ 5 * votosFavoraveis ≥ 3 * totalMembros

def atingeTresQuintosDec (votosFavoraveis totalMembros : Nat) : Bool :=
  decide (totalMembros > 0) && decide (votosFavoraveis ≤ totalMembros) &&
  decide (5 * votosFavoraveis ≥ 3 * totalMembros)

/-- Mais da metade das unidades da Federação (Art. 60, III). -/
def atingeMaisDaMetade (favoraveis total : Nat) : Prop :=
  total > 0 ∧ favoraveis ≤ total ∧ 2 * favoraveis > total

/-- Registro numérico de assinaturas de iniciativa popular num Estado (Art. 61, § 2º).

Dispositivos: `art61_par2`. -/
structure ApoioEstadualIniciativaPopular where
  estadoId : String
  eleitoradoEstadual : Nat
  assinaturasValidas : Nat
  deriving Repr, DecidableEq

/-- Verifica o piso de 0,3% (três décimos por cento) dos eleitores de um Estado (Art. 61, § 2º).

Dispositivos: `art61_par2`. -/
def apoioEstadualAtingeTresDecimosPorCento (a : ApoioEstadualIniciativaPopular) : Bool :=
  decide (a.eleitoradoEstadual > 0) &&
  decide (a.assinaturasValidas ≤ a.eleitoradoEstadual) &&
  decide (1000 * a.assinaturasValidas ≥ 3 * a.eleitoradoEstadual)

/-- Verifica o piso de 1% do eleitorado nacional (Art. 61, § 2º).

Dispositivos: `art61_par2`. -/
def atingeUmPorCentoNacional (assinaturasTotais eleitoradoNacional : Nat) : Prop :=
  eleitoradoNacional > 0 ∧
  assinaturasTotais ≤ eleitoradoNacional ∧
  100 * assinaturasTotais ≥ eleitoradoNacional

-- Teoremas hierárquicos entre quóruns constitucionais (provados em aritmética exata)

/-- Equivalência entre o predicado fracionário geral e seu verificador booleano. -/
theorem atingeFracaoDec_iff (num den v t : Nat) :
    atingeFracaoDec num den v t = true ↔ atingeFracao num den v t := by
  simp [atingeFracaoDec, atingeFracao, Bool.and_eq_true, and_assoc]

/-- Monotonicidade universal de qualquer quórum fracionário: mais votos preservam o atingimento. -/
theorem atingeFracao_monotono {num den v1 v2 total : Nat}
    (h1 : atingeFracao num den v1 total) (hle : v1 ≤ v2) (hmax : v2 ≤ total) :
    atingeFracao num den v2 total := by
  rcases h1 with ⟨ht, _, hq⟩
  refine ⟨ht, hmax, ?_⟩
  have hmul : den * v1 ≤ den * v2 := Nat.mul_le_mul_left den hle
  omega

/--
Comparação universal entre dois quóruns fracionários: se `num1 / den1 ≥ num2 / den2`
(expresso em inteiros como `num1 * den2 ≥ num2 * den1`, com `den1 > 0`), então atingir
o quórum mais exigente implica necessariamente atingir o quórum menos exigente.
-/
theorem atingeFracao_enfraquece {num1 den1 num2 den2 v total : Nat}
    (hden1 : den1 > 0)
    (hcmp : num1 * den2 ≥ num2 * den1)
    (h : atingeFracao num1 den1 v total) :
    atingeFracao num2 den2 v total := by
  rcases h with ⟨ht, hle, hq⟩
  refine ⟨ht, hle, ?_⟩
  have h1 : den1 * (den2 * v) ≥ den2 * (num1 * total) := by
    have ha : den2 * (den1 * v) ≥ den2 * (num1 * total) := Nat.mul_le_mul_left den2 hq
    have hcomm : den1 * (den2 * v) = den2 * (den1 * v) := by
      rw [← Nat.mul_assoc, Nat.mul_comm den1 den2, Nat.mul_assoc]
    omega
  have h2 : den2 * (num1 * total) ≥ den1 * (num2 * total) := by
    have hb : (num1 * den2) * total ≥ (num2 * den1) * total := Nat.mul_le_mul_right total hcmp
    have hl : den2 * (num1 * total) = (num1 * den2) * total := by
      rw [Nat.mul_comm den2 (num1 * total), Nat.mul_assoc, Nat.mul_comm total den2, ← Nat.mul_assoc]
    have hr : den1 * (num2 * total) = (num2 * den1) * total := by
      rw [Nat.mul_comm den1 (num2 * total), Nat.mul_assoc, Nat.mul_comm total den1, ← Nat.mul_assoc]
    omega
  have hcomb : den1 * (den2 * v) ≥ den1 * (num2 * total) := Nat.le_trans h2 h1
  exact Nat.le_of_mul_le_mul_left hcomb hden1

/-- Monotonicidade universal da maioria absoluta: mais votos favoráveis preservam a aprovação. -/
theorem maioriaAbsoluta_monotona {v1 v2 total : Nat}
    (h1 : atingeMaioriaAbsoluta v1 total) (hle : v1 ≤ v2) (hmax : v2 ≤ total) :
    atingeMaioriaAbsoluta v2 total := by
  rcases h1 with ⟨ht, _, h2v⟩
  exact ⟨ht, hmax, by omega⟩

/-- Maioria absoluta (> 50%) sempre satisfaz dois quintos (40%). -/
theorem maioriaAbsoluta_implica_doisQuintos {votos total : Nat}
    (h : atingeMaioriaAbsoluta votos total) :
    atingeDoisQuintos votos total := by
  rcases h with ⟨ht, hle, hma⟩
  exact ⟨ht, hle, by omega⟩

/-- Dois quintos (40%) sempre satisfaz um terço (33,3%). -/
theorem doisQuintos_implica_umTerco {votos total : Nat}
    (h : atingeDoisQuintos votos total) :
    atingeUmTerco votos total := by
  rcases h with ⟨ht, hle, h25⟩
  exact ⟨ht, hle, by omega⟩

/-- Um terço (33,3%) sempre satisfaz um quinto (20%). -/
theorem umTerco_implica_umQuinto {votos total : Nat}
    (h : atingeUmTerco votos total) :
    atingeUmQuinto votos total := by
  rcases h with ⟨ht, hle, h13⟩
  exact ⟨ht, hle, by omega⟩

/-- Um quinto (20%) sempre satisfaz um décimo (10%). -/
theorem umQuinto_implica_umDecimo {votos total : Nat}
    (h : atingeUmQuinto votos total) :
    atingeUmDecimo votos total := by
  rcases h with ⟨ht, hle, h15⟩
  exact ⟨ht, hle, by omega⟩

/-- Três quintos (60%) sempre supera estritamente a maioria absoluta (> 50%) quando `total > 0`. -/
theorem tresQuintos_implica_maioriaAbsoluta {votos total : Nat}
    (h : atingeTresQuintos votos total) :
    atingeMaioriaAbsoluta votos total := by
  rcases h with ⟨ht, hle, h35⟩
  exact ⟨ht, hle, by omega⟩

/-- Três quintos sempre satisfaz pelo menos um terço. -/
theorem tresQuintos_implica_umTerco {votos total : Nat}
    (h : atingeTresQuintos votos total) :
    atingeUmTerco votos total := by
  rcases h with ⟨ht, hle, h35⟩
  exact ⟨ht, hle, by omega⟩

/-- Maioria absoluta sempre satisfaz um terço. -/
theorem maioriaAbsoluta_implica_umTerco {votos total : Nat}
    (h : atingeMaioriaAbsoluta votos total) :
    atingeUmTerco votos total := by
  rcases h with ⟨ht, hle, hma⟩
  exact ⟨ht, hle, by omega⟩

/--
Se um projeto atinge maioria absoluta dos membros da Casa e todos os votos favoráveis
foram dados por parlamentares presentes (`votos ≤ presentes ≤ total`), ele também atinge
maioria simples dos presentes.
-/
theorem maioriaAbsoluta_implica_maioriaSimples {votos presentes total : Nat}
    (hma : atingeMaioriaAbsoluta votos total)
    (hvp : votos ≤ presentes)
    (hpt : presentes ≤ total) :
    atingeMaioriaSimples votos presentes := by
  rcases hma with ⟨ht, _, h2v⟩
  exact ⟨by omega, hvp, by omega⟩

/-- Equivalência entre o predicado de maioria absoluta e o verificador computável. -/
theorem atingeMaioriaAbsolutaDec_iff (v t : Nat) :
    atingeMaioriaAbsolutaDec v t = true ↔ atingeMaioriaAbsoluta v t := by
  simp [atingeMaioriaAbsolutaDec, atingeMaioriaAbsoluta, Bool.and_eq_true, and_assoc]

/-- Equivalência entre o predicado de três quintos e o verificador computável. -/
theorem atingeTresQuintosDec_iff (v t : Nat) :
    atingeTresQuintosDec v t = true ↔ atingeTresQuintos v t := by
  simp [atingeTresQuintosDec, atingeTresQuintos, Bool.and_eq_true, and_assoc]

-- Verificações concretas na composição histórica do Congresso (513 deputados, 81 senadores, 27 UFs)

theorem camara513_umTerco_171 : atingeUmTerco 171 513 := ⟨by omega, by omega, by omega⟩
theorem camara513_umTerco_170_falha : ¬ atingeUmTerco 170 513 := by
  intro ⟨_, _, h⟩; omega

theorem camara513_maioriaAbsoluta_257 : atingeMaioriaAbsoluta 257 513 := ⟨by omega, by omega, by omega⟩
theorem camara513_maioriaAbsoluta_256_falha : ¬ atingeMaioriaAbsoluta 256 513 := by
  intro ⟨_, _, h⟩; omega

theorem camara513_tresQuintos_308 : atingeTresQuintos 308 513 := ⟨by omega, by omega, by omega⟩
theorem camara513_tresQuintos_307_falha : ¬ atingeTresQuintos 307 513 := by
  intro ⟨_, _, h⟩; omega

theorem senado81_umTerco_27 : atingeUmTerco 27 81 := ⟨by omega, by omega, by omega⟩
theorem senado81_maioriaAbsoluta_41 : atingeMaioriaAbsoluta 41 81 := ⟨by omega, by omega, by omega⟩
theorem senado81_maioriaAbsoluta_40_falha : ¬ atingeMaioriaAbsoluta 40 81 := by
  intro ⟨_, _, h⟩; omega
theorem senado81_tresQuintos_49 : atingeTresQuintos 49 81 := ⟨by omega, by omega, by omega⟩
theorem senado81_tresQuintos_48_falha : ¬ atingeTresQuintos 48 81 := by
  intro ⟨_, _, h⟩; omega

theorem assembleias27_maisDaMetade_14 : atingeMaisDaMetade 14 27 := ⟨by omega, by omega, by omega⟩
theorem assembleias27_maisDaMetade_13_falha : ¬ atingeMaisDaMetade 13 27 := by
  intro ⟨_, _, h⟩; omega

end Constituicao1988.TituloIV.ProcessoLegislativo
