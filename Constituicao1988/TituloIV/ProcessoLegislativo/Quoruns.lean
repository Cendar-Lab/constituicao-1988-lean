-- @cf88: id=proc-leg-quoruns art=nucleo status=formalizado ec=EC-142 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
import Constituicao1988.Nucleo.Estrutura

/-!
# Aritmética Exata de Quóruns e Frações Constitucionais

Modela, em aritmética inteira exata (`Nat`, sem arredondamento de ponto flutuante),
os quóruns e patamares numéricos exigidos na Seção VIII (Arts. 59 a 69) e Art. 47:
- **Maioria simples / relativa** (Art. 47; Art. 60, III): mais da metade dos presentes (`2 * votos > presentes`);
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

/-- Retorna a outra Casa no fluxo bicameral (Art. 65). -/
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

/-- Mínimo de um terço dos membros (Art. 60, I). -/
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

/-- Registro numérico de assinaturas de iniciativa popular num Estado (Art. 61, § 2º). -/
structure ApoioEstadualIniciativaPopular where
  estadoId : String
  eleitoradoEstadual : Nat
  assinaturasValidas : Nat
  deriving Repr, DecidableEq

/-- Verifica o piso de 0,3% (três décimos por cento) dos eleitores de um Estado (Art. 61, § 2º). -/
def apoioEstadualAtingeTresDecimosPorCento (a : ApoioEstadualIniciativaPopular) : Bool :=
  decide (a.eleitoradoEstadual > 0) &&
  decide (a.assinaturasValidas ≤ a.eleitoradoEstadual) &&
  decide (1000 * a.assinaturasValidas ≥ 3 * a.eleitoradoEstadual)

/-- Verifica o piso de 1% do eleitorado nacional (Art. 61, § 2º). -/
def atingeUmPorCentoNacional (assinaturasTotais eleitoradoNacional : Nat) : Prop :=
  eleitoradoNacional > 0 ∧
  assinaturasTotais ≤ eleitoradoNacional ∧
  100 * assinaturasTotais ≥ eleitoradoNacional

-- Teoremas hierárquicos entre quóruns constitucionais (provados em aritmética exata)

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
