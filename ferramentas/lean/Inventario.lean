import Lean
import Constituicao1988

/-!
# Inventário D/T/P/C da biblioteca (metaprograma Lean, sem Python)

Lê o ambiente compilado de `Constituicao1988` e classifica cada declaração escrita no projeto:

- **Definições**: `constante` (valor sem argumentos), `funcao` (com argumentos) ou
  `predicado` (resulta em `Prop`, inclusive enunciados de conjectura);
- **Tipos**: `inductive` ou `structure`;
- **Teoremas**: `teorema` quando o enunciado tem quantificador ou implicação no nível lógico
  (`∀`, `∃`, `→`), atravessando `∧`, `∨`, `¬` e `↔`; `verificacao` quando é fechado
  (igualdade, desigualdade ou cálculo sobre valores fixos, como `155 + 45 = 200`).
  Antes da contagem, os predicados do próprio projeto são desdobrados uma vez,
  para que `cobertura .inclusiva` conte como o `∀ p, ...` que ela é;
- **Provas**: para cada teorema, as declarações do projeto usadas no termo de prova;
- **Conjecturas**: entradas de `Constituicao1988.Catalogo.conjecturas`, com a situação
  (`aberta`, `provada`, `refutada`) lida do termo.

Também falha se algum teorema depender de axioma fora de `propext`, `Quot.sound` e
`Classical.choice`.

Uso: `bash scripts/inventario.sh` (grava o TSV em `CF88_INVENTARIO_TSV`, se definido).
Convenção em `docs/10-definicoes-teoremas-provas-conjecturas.md`.
-/

open Lean Elab Command Meta

namespace Cf88Inventario

def doProjeto (env : Environment) (n : Name) : Bool :=
  match env.getModuleIdxFor? n with
  | some i => (`Constituicao1988).isPrefixOf env.header.moduleNames[i.toNat]!
  | none => false

def sufixosGerados : List String :=
  ["noConfusionType", "ctorElimType", "ctorElim", "inj", "injEq", "sizeOf_spec", "noConfusion",
   "recOn", "casesOn", "below", "brecOn", "ibelow", "binductionOn", "ctorIdx", "toCtorIdx",
   "ofNat", "mk", "ofNat_ctorIdx", "eq_def"]

/-- Declarações geradas pelo Lean (recursores, projeções, instâncias derivadas etc.). -/
def gerada (env : Environment) (n : Name) : Bool :=
  let u := (privateToUserName? n).getD n
  let ultimo := match u with
    | .str _ s => s
    | _ => ""
  u.isInternalDetail || isAuxRecursor env n || isNoConfusion env n
    || sufixosGerados.contains ultimo
    || ultimo.startsWith "match_" || ultimo.startsWith "proof_" || ultimo.startsWith "eq_"
    || ultimo.startsWith "inst" || ultimo.startsWith "repr" || ultimo.startsWith "decEq"
    || ultimo.startsWith "_"
    || (env.getProjectionFnInfo? n).isSome
    || (u.toString.splitOn "._").length > 1

/-- Desdobra uma vez cada aplicação de predicado do projeto (definição que resulta em `Prop`). -/
def desdobraPredicados (env : Environment) (predicados : NameSet) (e : Expr) : Expr :=
  e.replace fun sub =>
    match sub.getAppFn with
    | .const n us =>
      if predicados.contains n then
        match env.find? n with
        | some (.defnInfo d) =>
          some ((d.value.instantiateLevelParams d.levelParams us).beta sub.getAppArgs)
        | _ => none
      else none
    | _ => none

/-- Conta `∀`, `→` e `∃` no nível lógico, atravessando `∧`, `∨`, `↔` e `¬`.
Termos computacionais (igualdades, listas, `decide`) contam como átomos. -/
def contaQuantificadores : Expr → Nat
  | .forallE _ _ b _ => 1 + contaQuantificadores b
  | .mdata _ e => contaQuantificadores e
  | .lam _ _ b _ => contaQuantificadores b
  | .app (.app (.const n _) a) b =>
    if n == ``And || n == ``Or || n == ``Iff then
      contaQuantificadores a + contaQuantificadores b
    else if n == ``Exists then 1 + contaQuantificadores b
    else 0
  | .app (.const n _) a => if n == ``Not then contaQuantificadores a else 0
  | _ => 0

def rotuloSituacao (s : Expr) : String :=
  match s.getAppFn.constName? with
  | some n =>
    if n == ``Constituicao1988.Nucleo.SituacaoConjectura.aberta then "aberta"
    else if n == ``Constituicao1988.Nucleo.SituacaoConjectura.provada then "provada"
    else if n == ``Constituicao1988.Nucleo.SituacaoConjectura.refutada then "refutada"
    else "?"
  | none => "?"

/-- Coleta `(id, situação)` de cada `Conjectura.mk` completo no termo do catálogo. -/
def coletaConjecturas : Expr → Array (String × String) → Array (String × String)
  | e@(.app f a), acc =>
    let acc := coletaConjecturas a (coletaConjecturas f acc)
    if e.getAppFn.isConstOf ``Constituicao1988.Nucleo.Conjectura.mk && e.getAppNumArgs == 7 then
      match e.getAppArgs[0]! with
      | .lit (.strVal id) => acc.push (id, rotuloSituacao e.getAppArgs[6]!)
      | _ => acc
    else acc
  | .lam _ d b _, acc => coletaConjecturas b (coletaConjecturas d acc)
  | .forallE _ d b _, acc => coletaConjecturas b (coletaConjecturas d acc)
  | .letE _ t v b _, acc => coletaConjecturas b (coletaConjecturas v (coletaConjecturas t acc))
  | .mdata _ e, acc => coletaConjecturas e acc
  | _, acc => acc

end Cf88Inventario

open Cf88Inventario in
#eval show CommandElabM Unit from do
  let env ← getEnv
  let escritaNoProjeto (n : Name) := doProjeto env n && !gerada env n
  -- 1ª passada: predicados do projeto (definições cujo resultado é `Prop`).
  let mut predicados : NameSet := {}
  for (n, ci) in env.constants.toList do
    unless escritaNoProjeto n do continue
    if let .defnInfo d := ci then
      let ehProp ← liftTermElabM <|
        forallTelescopeReducing d.type fun _ corpo => return corpo.isProp
      if ehProp then predicados := predicados.insert n
  -- 2ª passada: classificação.
  let mut linhas : Array String := #[]
  let mut teo := 0
  let mut ver := 0
  let mut constantes := 0
  let mut funcoes := 0
  let mut indutivos := 0
  let mut estruturas := 0
  let mut foraDaLista : Array Name := #[]
  for (n, ci) in env.constants.toList do
    unless escritaNoProjeto n do continue
    if ci.isCtor then continue
    let u := (privateToUserName? n).getD n
    let modulo := match env.getModuleIdxFor? n with
      | some i => env.header.moduleNames[i.toNat]!.toString
      | none => "?"
    match ci with
    | .thmInfo t =>
      let q := contaQuantificadores (desdobraPredicados env predicados t.type)
      let classe := if q == 0 then "verificacao" else "teorema"
      if q == 0 then ver := ver + 1 else teo := teo + 1
      let axs ← liftCoreM <| collectAxioms n
      let ruins := axs.filter fun a => !([``propext, ``Quot.sound, ``Classical.choice].contains a)
      unless ruins.isEmpty do foraDaLista := foraDaLista.push n
      let deps := t.value.getUsedConstants.filter fun c => c != n && escritaNoProjeto c
      let depsTxt := ",".intercalate (deps.toList.eraseDups.map fun c =>
        ((privateToUserName? c).getD c).toString)
      linhas := linhas.push s!"{classe}\t{u}\t{modulo}\t{q}\t{depsTxt}"
    | .defnInfo d =>
      let aridade ← liftTermElabM <|
        forallTelescopeReducing d.type fun xs _ => return xs.size
      let classe :=
        if predicados.contains n then "predicado" else if aridade == 0 then "constante" else "funcao"
      if !predicados.contains n then
        if aridade == 0 then constantes := constantes + 1 else funcoes := funcoes + 1
      linhas := linhas.push s!"{classe}\t{u}\t{modulo}\t{aridade}\t-"
    | .inductInfo _ =>
      let classe := if isStructure env n then "structure" else "inductive"
      if isStructure env n then estruturas := estruturas + 1 else indutivos := indutivos + 1
      linhas := linhas.push s!"{classe}\t{u}\t{modulo}\t-\t-"
    | _ => pure ()
  let conjecturas :=
    match env.find? ``Constituicao1988.Catalogo.conjecturas with
    | some (.defnInfo d) => (coletaConjecturas d.value #[]).qsort (fun a b => a.1 < b.1)
    | _ => #[]
  for (id, sit) in conjecturas do
    linhas := linhas.push s!"conjectura\t{id}\tConstituicao1988.CatalogoConjecturas\t{sit}\t-"
  if let some caminho ← (IO.getEnv "CF88_INVENTARIO_TSV" : IO (Option String)) then
    let corpo := "\n".intercalate (linhas.qsort (· < ·)).toList
    IO.FS.writeFile caminho ("classe\tnome\tmodulo\tdetalhe\tdependencias\n" ++ corpo ++ "\n")
  let conta (s : String) := (conjecturas.filter (·.2 == s)).size
  let nPred := predicados.toList.length
  logInfo s!"Definicoes: {constantes + funcoes + nPred} (constantes {constantes}, funcoes {funcoes}, predicados {nPred}) | Tipos: {indutivos + estruturas} (inductive {indutivos}, structure {estruturas})"
  logInfo s!"Teoremas: {teo + ver} (com quantificador ou implicacao {teo}, verificacoes fechadas {ver}) | Fora da lista de axiomas: {foraDaLista.size}"
  logInfo s!"Conjecturas: {conjecturas.size} (provadas {conta "provada"}, refutadas {conta "refutada"}, abertas {conta "aberta"})"
  unless foraDaLista.isEmpty do
    throwError s!"Teoremas com axioma fora da lista permitida: {foraDaLista.toList}"
