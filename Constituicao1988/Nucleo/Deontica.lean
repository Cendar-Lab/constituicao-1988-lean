-- @cf88: id=nucleo-deontica art=nucleo status=esboco ec=original fonte=pendente-captura-oficial
import Constituicao1988.Nucleo.Estrutura

/-!
# Núcleo Deôntico e Institucional

Modela os sujeitos federativos, os Poderes da União, as modalidades normativas
e o registro explícito de hipóteses interpretativas (para conceitos jurídicos
indeterminados, nunca escondidos como axiomas ocultos).
-/

namespace Constituicao1988.Nucleo

/-- Entes autônomos da organização político-administrativa da República (Art. 18). -/
inductive EnteFederativo where
  | uniao
  | estado
  | distritoFederal
  | municipio
  deriving Repr, DecidableEq, BEq

/-- Lista exaustiva dos quatro tipos de entes federativos. -/
def todosEntesFederativos : List EnteFederativo :=
  [.uniao, .estado, .distritoFederal, .municipio]

/-- Poderes da União, independentes e harmônicos entre si (Art. 2º). -/
inductive Poder where
  | legislativo
  | executivo
  | judiciario
  deriving Repr, DecidableEq, BEq

/-- Lista exaustiva dos três Poderes da República. -/
def todosPoderes : List Poder :=
  [.legislativo, .executivo, .judiciario]

/-- Modalidade normativa básica de um enunciado constitucional. -/
inductive ModalidadeNormativa where
  | principio
  | obrigacao
  | proibicao
  | permissao
  | competencia
  | garantia
  | definicao
  deriving Repr, DecidableEq, BEq

/--
Duas modalidades normativas são diretamente incompatíveis sobre a mesma conduta
no mesmo contexto quando uma obriga e a outra proíbe.
-/
def ModalidadeNormativa.incompativel : ModalidadeNormativa → ModalidadeNormativa → Bool
  | .obrigacao, .proibicao => true
  | .proibicao, .obrigacao => true
  | _, _                   => false

/--
Registro explícito de premissa doutrinária ou jurisprudencial necessária quando
um dispositivo contém conceito jurídico indeterminado ou aberto.
-/
structure HipoteseInterpretativa where
  identificador : String
  origem : String
  enunciado : String
  deriving Repr, DecidableEq, BEq

/-- Metadados formais mínimos de uma norma constitucional modelada. -/
structure NormaConstitucional where
  ref : RefNormativa
  modalidade : ModalidadeNormativa
  vigencia : EstadoVigencia := .redacaoOriginal
  clausulaPetrea : Bool := false
  deriving Repr, DecidableEq, BEq

theorem todosEntesFederativos_exaustivo (e : EnteFederativo) :
    e ∈ todosEntesFederativos := by
  cases e <;> simp [todosEntesFederativos]

theorem todosPoderes_exaustivo (p : Poder) :
    p ∈ todosPoderes := by
  cases p <;> simp [todosPoderes]

theorem todosPoderes_contagem :
    todosPoderes.length = 3 := rfl

theorem todosEntesFederativos_contagem :
    todosEntesFederativos.length = 4 := rfl

theorem incompativel_simetrica (a b : ModalidadeNormativa) :
    a.incompativel b = b.incompativel a := by
  cases a <;> cases b <;> rfl

theorem nao_incompativel_consigo (a : ModalidadeNormativa) :
    a.incompativel a = false := by
  cases a <;> rfl

theorem obrigacao_proibicao_incompativeis :
    ModalidadeNormativa.obrigacao.incompativel .proibicao = true := rfl

end Constituicao1988.Nucleo
