-- @cf88: id=nucleo-estrutura art=nucleo status=esboco ec=original fonte=pendente-captura-oficial
/-!
# Núcleo Estrutural da Constituição Federal de 1988

Define a ontologia estrutural dos dispositivos constitucionais (parte permanente e ADCT),
o endereçamento canônico (`RefNormativa`) e o versionamento temporal por Emendas
Constitucionais (`EmendaConstitucional` e `EstadoVigencia`).
-/

namespace Constituicao1988.Nucleo

/-- Parte da Constituição a que o dispositivo pertence. -/
inductive ParteConstituicao where
  | permanente
  | adct
  deriving Repr, DecidableEq, BEq

/-- Identificação de uma Emenda Constitucional (ordinária ou de revisão de 1994). -/
structure EmendaConstitucional where
  numero : Nat
  ano : Nat
  revisao : Bool := false
  deriving Repr, DecidableEq, BEq

/-- Situação temporal de vigência de um dispositivo constitucional. -/
inductive EstadoVigencia where
  | redacaoOriginal
  | alteradaPor (ec : EmendaConstitucional)
  | incluidaPor (ec : EmendaConstitucional)
  | revogadaPor (ec : EmendaConstitucional)
  deriving Repr, DecidableEq, BEq

/-- Indica se o dispositivo está vigente no estado temporal representado. -/
def EstadoVigencia.vigente : EstadoVigencia → Bool
  | .redacaoOriginal => true
  | .alteradaPor _   => true
  | .incluidaPor _   => true
  | .revogadaPor _   => false

/--
Endereço canônico de um dispositivo constitucional.
Convenção para `paragrafo`:
- `none`: caput do artigo;
- `some 0`: parágrafo único;
- `some n` (`n > 0`): § nº.
-/
structure RefNormativa where
  parte : ParteConstituicao := .permanente
  artigo : Nat
  paragrafo : Option Nat := none
  inciso : Option Nat := none
  alinea : Option Char := none
  item : Option Nat := none
  deriving Repr, DecidableEq, BEq

/-- Verifica se o número do artigo está na faixa histórica da parte permanente (Arts. 1º a 250). -/
def RefNormativa.artigoPermanenteValido (r : RefNormativa) : Bool :=
  match r.parte with
  | .permanente => r.artigo ≥ 1 && r.artigo ≤ 250
  | .adct       => r.artigo ≥ 1

/-- Constrói a referência canônica de um caput na parte permanente. -/
def refCaput (artigo : Nat) : RefNormativa :=
  { parte := .permanente, artigo := artigo }

/-- Constrói a referência canônica de um parágrafo único na parte permanente. -/
def refParagrafoUnico (artigo : Nat) : RefNormativa :=
  { parte := .permanente, artigo := artigo, paragrafo := some 0 }

/-- Constrói a referência canônica de um inciso do caput na parte permanente. -/
def refIncisoCaput (artigo : Nat) (inciso : Nat) : RefNormativa :=
  { parte := .permanente, artigo := artigo, inciso := some inciso }

/-- Constrói a referência canônica de um inciso dentro de um parágrafo na parte permanente. -/
def refParagrafoInciso (artigo : Nat) (paragrafo : Nat) (inciso : Nat) : RefNormativa :=
  { parte := .permanente, artigo := artigo, paragrafo := some paragrafo, inciso := some inciso }

theorem vigente_redacaoOriginal :
    EstadoVigencia.redacaoOriginal.vigente = true := rfl

theorem nao_vigente_revogada (ec : EmendaConstitucional) :
    (EstadoVigencia.revogadaPor ec).vigente = false := rfl

theorem vigente_alterada (ec : EmendaConstitucional) :
    (EstadoVigencia.alteradaPor ec).vigente = true := rfl

theorem artigoPermanenteValido_limites (n : Nat) (h1 : 1 ≤ n) (h2 : n ≤ 250) :
    (refCaput n).artigoPermanenteValido = true := by
  simp [refCaput, RefNormativa.artigoPermanenteValido]
  exact ⟨h1, decide_eq_true h2⟩

end Constituicao1988.Nucleo
