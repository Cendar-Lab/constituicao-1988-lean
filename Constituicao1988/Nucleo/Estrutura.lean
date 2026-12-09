-- @cf88: id=nucleo-estrutura art=nucleo status=formalizado ec=EC-142 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
/-!
# Núcleo Estrutural da Constituição Federal de 1988

Define a ontologia estrutural dos dispositivos constitucionais (parte permanente e ADCT),
o endereçamento canônico (`RefNormativa`, incluindo artigos com sufixo alfabético criados
por Emendas Constitucionais, como Art. 156-A e Art. 212-A) e o versionamento temporal
por Emendas Constitucionais (`EmendaConstitucional` e `EstadoVigencia`).

Fonte oficial conferida: `fontes/camara-cf88-atualizada-2026-12-09-ec142.html`
(Câmara dos Deputados, texto atualizado até a EC 142, de 03/12/2026).
-/

namespace Constituicao1988.Nucleo

/-- Parte da Constituição a que o dispositivo pertence. -/
inductive ParteConstituicao where
  | permanente
  | adct
  deriving Repr, DecidableEq

/-- Identificação de uma Emenda Constitucional (ordinária ou de revisão de 1994). -/
structure EmendaConstitucional where
  numero : Nat
  ano : Nat
  revisao : Bool := false
  deriving Repr, DecidableEq

/-- Situação temporal de vigência de um dispositivo constitucional. -/
inductive EstadoVigencia where
  | redacaoOriginal
  | alteradaPor (ec : EmendaConstitucional)
  | incluidaPor (ec : EmendaConstitucional)
  | revogadaPor (ec : EmendaConstitucional)
  deriving Repr, DecidableEq

/-- Indica se o dispositivo está vigente no estado temporal representado. -/
def EstadoVigencia.vigente : EstadoVigencia → Bool
  | .redacaoOriginal => true
  | .alteradaPor _   => true
  | .incluidaPor _   => true
  | .revogadaPor _   => false

/--
Endereço canônico de um dispositivo constitucional.
Convenções:
- `artigoSufixo`: `none` para artigos numéricos (`Art. 5º`) ou `some 'A'` para artigos
  acrescidos com letra por Emenda Constitucional (`Art. 156-A`, `Art. 212-A`);
- `paragrafo`: `none` = caput, `some 0` = parágrafo único, `some n` (`n > 0`) = `§ nº`.
-/
structure RefNormativa where
  parte : ParteConstituicao := .permanente
  artigo : Nat
  artigoSufixo : Option Char := none
  paragrafo : Option Nat := none
  inciso : Option Nat := none
  alinea : Option Char := none
  item : Option Nat := none
  deriving Repr, DecidableEq

/-- Verifica se o número do artigo respeita os limites estruturais da CF/88 (Arts. 1º a 250). -/
def RefNormativa.artigoPermanenteValido (r : RefNormativa) : Bool :=
  match r.parte with
  | .permanente => r.artigo ≥ 1 && r.artigo ≤ 250
  | .adct       => r.artigo ≥ 1

/-- Constrói a referência canônica de um caput na parte permanente. -/
def refCaput (artigo : Nat) : RefNormativa :=
  { parte := .permanente, artigo := artigo }

/-- Constrói a referência canônica de um artigo com sufixo alfabético (ex.: Art. 156-A). -/
def refArtigoSufixo (artigo : Nat) (sufixo : Char) : RefNormativa :=
  { parte := .permanente, artigo := artigo, artigoSufixo := some sufixo }

/-- Constrói a referência canônica de um artigo do ADCT. -/
def refADCT (artigo : Nat) (sufixo : Option Char := none) : RefNormativa :=
  { parte := .adct, artigo := artigo, artigoSufixo := sufixo }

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

theorem vigente_incluida (ec : EmendaConstitucional) :
    (EstadoVigencia.incluidaPor ec).vigente = true := rfl

theorem artigoPermanenteValido_limites (n : Nat) (h1 : 1 ≤ n) (h2 : n ≤ 250) :
    (refCaput n).artigoPermanenteValido = true := by
  simp [refCaput, RefNormativa.artigoPermanenteValido]
  exact ⟨h1, decide_eq_true h2⟩

theorem artigoPermanenteValido_art156A :
    (refArtigoSufixo 156 'A').artigoPermanenteValido = true := rfl

theorem artigoADCT_valido_art140 :
    (refADCT 140).artigoPermanenteValido = true := rfl

end Constituicao1988.Nucleo
