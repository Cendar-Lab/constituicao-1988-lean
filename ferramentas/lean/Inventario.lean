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

**Dispositivos citados.** Lê `fontes/dispositivos.tsv` e o parágrafo `Dispositivos:` das docstrings
(identificadores entre crases, como `art62_par6`; ADCT com o prefixo `adct:`), mais as citações
`!art...` do catálogo de conjecturas. Falha se algum identificador não existir na lista. Para cada
dispositivo conta definições e tipos, teoremas, verificações e conjecturas que o citam
(contagem estrita: citar o § 1º não conta para os incisos dele).

**Recortes travados.** Também falha se algum dispositivo vigente dos artigos em `recortesTravados`
(hoje os arts. 59 a 69) não for citado por ao menos uma definição ou tipo.

Uso: `bash scripts/inventario.sh` (grava o TSV em `CF88_INVENTARIO_TSV` e a cobertura por
dispositivo em `CF88_DISPOSITIVOS_TSV`; recorte do resumo em `CF88_ESCOPO_ARTIGOS`, padrão `59-69`).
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
  -- Auxiliares de `match` têm sufixo próprio (`f.match_1.splitter`, gerado quando `simp` divide o caso).
  let penultimo := match u with
    | .str (.str _ s) _ => s
    | _ => ""
  u.isInternalDetail || isAuxRecursor env n || isNoConfusion env n
    || sufixosGerados.contains ultimo || penultimo.startsWith "match_"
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

/-- Literais de texto de um termo, na ordem em que aparecem. -/
def literaisDeTexto : Expr → Array String → Array String
  | .lit (.strVal s), acc => acc.push s
  | .app f a, acc => literaisDeTexto a (literaisDeTexto f acc)
  | .mdata _ e, acc => literaisDeTexto e acc
  | _, acc => acc

/-- Coleta `(id, situação, dispositivos)` de cada `Conjectura.mk` completo no termo do catálogo.
Os dispositivos vêm dos literais `"!art..."` do campo `dispositivos` (parte depois do `!`). -/
def coletaConjecturas : Expr → Array (String × String × List String) →
    Array (String × String × List String)
  | e@(.app f a), acc =>
    let acc := coletaConjecturas a (coletaConjecturas f acc)
    if e.getAppFn.isConstOf ``Constituicao1988.Nucleo.Conjectura.mk && e.getAppNumArgs == 7 then
      match e.getAppArgs[0]! with
      | .lit (.strVal id) =>
        let citados := (literaisDeTexto e.getAppArgs[2]! #[]).toList.filterMap fun s =>
          match s.splitOn "!" with
          | [_, depois] => some depois
          | _ => none
        acc.push (id, rotuloSituacao e.getAppArgs[6]!, citados)
      | _ => acc
    else acc
  | .lam _ d b _, acc => coletaConjecturas b (coletaConjecturas d acc)
  | .forallE _ d b _, acc => coletaConjecturas b (coletaConjecturas d acc)
  | .letE _ t v b _, acc => coletaConjecturas b (coletaConjecturas v (coletaConjecturas t acc))
  | .mdata _ e, acc => coletaConjecturas e acc
  | _, acc => acc

/-- Linha de `fontes/dispositivos.tsv`. No ADCT o identificador ganha o prefixo `adct:`. -/
structure Dispositivo where
  id : String
  parte : String
  artigo : String
  vigente : Bool

/-- Lê `fontes/dispositivos.tsv`, sem os comentários (`#`) e o cabeçalho. -/
def lerDispositivos (caminho : System.FilePath) : IO (Array Dispositivo) := do
  let mut saida : Array Dispositivo := #[]
  for l in (← IO.FS.readFile caminho).splitOn "\n" do
    if l == "" || l.startsWith "#" || l.startsWith "parte\t" then continue
    match l.splitOn "\t" with
    | parte :: artigo :: id :: _ :: _ :: vigente :: _ =>
      let id := if parte == "adct" then "adct:" ++ id else id
      saida := saida.push { id, parte, artigo, vigente := vigente == "1" }
    | _ => throw <| IO.userError s!"{caminho}: linha fora do formato: {l}"
  return saida

/-- Elementos de posição ímpar (o que fica entre crases depois de `splitOn "`"`). -/
def posicoesImpares : List String → List String
  | _ :: x :: resto => x :: posicoesImpares resto
  | _ => []

/-- Identificadores entre crases no parágrafo da docstring que começa por `Dispositivos:`.
O parágrafo vai até a primeira linha em branco. `none` quando não há o parágrafo. -/
def dispositivosDaDocstring (doc : String) : Option (List String) := Id.run do
  let mut achou := false
  let mut dentro := false
  let mut texto := ""
  for l in doc.splitOn "\n" do
    let t := (String.trimAscii l).copy
    if dentro then
      if t == "" then dentro := false else texto := texto ++ " " ++ t
    else if t.startsWith "Dispositivos:" then
      achou := true
      dentro := true
      texto := texto ++ " " ++ t
  if achou then return some (posicoesImpares (texto.splitOn "`")) else return none

/-- Situação de um dispositivo, do nível mais alto para o mais baixo. -/
def situacaoCobertura (definicoes teoremas verificacoes : Nat) : String :=
  if teoremas > 0 then "com teorema"
  else if definicoes > 0 then "com definicao"
  else if verificacoes > 0 then "so verificacao"
  else "sem declaracao"

/-- Número inicial do artigo (`"29-A"` dá 29). -/
def numeroDoArtigo (artigo : String) : Nat :=
  ((artigo.splitOn "-").headD "").toNat?.getD 0

/-- Recortes travados da parte permanente (faixas de artigos). Todo dispositivo vigente neles precisa
ser citado por ao menos uma definição ou tipo, senão o inventário falha (critério 1 do Marco 2,
`docs/12-marco2-processo-legislativo.md`). A lista só cresce. -/
def recortesTravados : List (Nat × Nat) := [(59, 69)]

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
  -- Citações de dispositivos: contagem por posição em `fontes/dispositivos.tsv`.
  let tabela ← lerDispositivos "fontes/dispositivos.tsv"
  let mut indice : Std.HashMap String Nat := {}
  for d in tabela do
    indice := indice.insert d.id indice.size
  let mut nDef : Array Nat := Array.replicate tabela.size 0
  let mut nTeo : Array Nat := Array.replicate tabela.size 0
  let mut nVer : Array Nat := Array.replicate tabela.size 0
  let mut nConj : Array Nat := Array.replicate tabela.size 0
  let mut citantes : Array (Array String) := Array.replicate tabela.size #[]
  let mut marcadas := 0
  let mut problemas : Array String := #[]
  for (n, ci) in env.constants.toList do
    unless escritaNoProjeto n do continue
    if ci.isCtor then continue
    let u := (privateToUserName? n).getD n
    let modulo := match env.getModuleIdxFor? n with
      | some i => env.header.moduleNames[i.toNat]!.toString
      | none => "?"
    let mut classe := ""
    match ci with
    | .thmInfo t =>
      let q := contaQuantificadores (desdobraPredicados env predicados t.type)
      classe := if q == 0 then "verificacao" else "teorema"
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
      classe :=
        if predicados.contains n then "predicado" else if aridade == 0 then "constante" else "funcao"
      if !predicados.contains n then
        if aridade == 0 then constantes := constantes + 1 else funcoes := funcoes + 1
      linhas := linhas.push s!"{classe}\t{u}\t{modulo}\t{aridade}\t-"
    | .inductInfo _ =>
      classe := if isStructure env n then "structure" else "inductive"
      if isStructure env n then estruturas := estruturas + 1 else indutivos := indutivos + 1
      linhas := linhas.push s!"{classe}\t{u}\t{modulo}\t-\t-"
    | _ => pure ()
    if classe == "" then continue
    let some doc ← (findSimpleDocString? env n : IO (Option String)) | continue
    let some ids := dispositivosDaDocstring doc | continue
    marcadas := marcadas + 1
    if ids.isEmpty then problemas := problemas.push s!"{u}: paragrafo Dispositivos sem identificador"
    for id in ids do
      match indice.get? id with
      | none => problemas := problemas.push s!"{u}: {id} nao existe em fontes/dispositivos.tsv"
      | some k =>
        if classe == "teorema" then nTeo := nTeo.modify k (· + 1)
        else if classe == "verificacao" then nVer := nVer.modify k (· + 1)
        else nDef := nDef.modify k (· + 1)
        citantes := citantes.modify k (·.push u.toString)
  let conjecturas :=
    match env.find? ``Constituicao1988.Catalogo.conjecturas with
    | some (.defnInfo d) => (coletaConjecturas d.value #[]).qsort (fun a b => a.1 < b.1)
    | _ => #[]
  for (id, sit, _) in conjecturas do
    linhas := linhas.push s!"conjectura\t{id}\tConstituicao1988.CatalogoConjecturas\t{sit}\t-"
  let mut citacoesConj := 0
  for (cid, _, citados) in conjecturas do
    if citados.isEmpty then problemas := problemas.push s!"{cid}: conjectura sem dispositivo citado"
    for id in citados do
      match indice.get? id with
      | none => problemas := problemas.push s!"{cid}: {id} nao existe em fontes/dispositivos.tsv"
      | some k =>
        citacoesConj := citacoesConj + 1
        nConj := nConj.modify k (· + 1)
        citantes := citantes.modify k (·.push cid)
  if let some caminho ← (IO.getEnv "CF88_INVENTARIO_TSV" : IO (Option String)) then
    let corpo := "\n".intercalate (linhas.qsort (· < ·)).toList
    IO.FS.writeFile caminho ("classe\tnome\tmodulo\tdetalhe\tdependencias\n" ++ corpo ++ "\n")
  -- Cobertura por dispositivo (todas as linhas da lista) e resumo do recorte.
  let escopo := (← (IO.getEnv "CF88_ESCOPO_ARTIGOS" : IO (Option String))).getD "59-69"
  let (ini, fim) := match escopo.splitOn "-" with
    | [a, b] => (a.toNat?.getD 0, b.toNat?.getD 0)
    | _ => (0, 0)
  let mut cobertura : Array String := #[]
  let mut noRecorte : Array (String × String) := #[]
  let mut naoVigentesNoRecorte := 0
  let mut citados := 0
  let mut vigentesTravados := 0
  let mut semDefinicaoTravados : Array String := #[]
  for h : k in [0:tabela.size] do
    let d := tabela[k]
    let sit := situacaoCobertura nDef[k]! nTeo[k]! nVer[k]!
    if nDef[k]! + nTeo[k]! + nVer[k]! + nConj[k]! > 0 then citados := citados + 1
    let nomes := if citantes[k]!.isEmpty then "-" else ",".intercalate citantes[k]!.toList
    cobertura := cobertura.push
      s!"{d.id}\t{d.parte}\t{d.artigo}\t{if d.vigente then 1 else 0}\t{sit}\t{nDef[k]!}\t{nTeo[k]!}\t{nVer[k]!}\t{nConj[k]!}\t{nomes}"
    let a := numeroDoArtigo d.artigo
    if d.parte == "permanente" && ini ≤ a && a ≤ fim then
      if d.vigente then noRecorte := noRecorte.push (d.id, sit)
      else naoVigentesNoRecorte := naoVigentesNoRecorte + 1
    if d.parte == "permanente" && d.vigente && recortesTravados.any (fun (i, f) => i ≤ a && a ≤ f) then
      vigentesTravados := vigentesTravados + 1
      if nDef[k]! == 0 then semDefinicaoTravados := semDefinicaoTravados.push d.id
  if let some caminho ← (IO.getEnv "CF88_DISPOSITIVOS_TSV" : IO (Option String)) then
    IO.FS.writeFile caminho
      ("dispositivo\tparte\tartigo\tvigente\tsituacao\tdefinicoes\tteoremas\tverificacoes\tconjecturas\tcitado_por\n"
        ++ "\n".intercalate cobertura.toList ++ "\n")
  let contaSit (s : String) := (noRecorte.filter (·.2 == s)).size
  let semDeclaracao := (noRecorte.filter (·.2 == "sem declaracao")).map (·.1)
  let conta (s : String) := (conjecturas.filter (·.2.1 == s)).size
  let nPred := predicados.toList.length
  logInfo s!"Definicoes: {constantes + funcoes + nPred} (constantes {constantes}, funcoes {funcoes}, predicados {nPred}) | Tipos: {indutivos + estruturas} (inductive {indutivos}, structure {estruturas})"
  logInfo s!"Teoremas: {teo + ver} (com quantificador ou implicacao {teo}, verificacoes fechadas {ver}) | Fora da lista de axiomas: {foraDaLista.size}"
  logInfo s!"Conjecturas: {conjecturas.size} (provadas {conta "provada"}, refutadas {conta "refutada"}, abertas {conta "aberta"})"
  logInfo s!"Citacoes de dispositivos: {marcadas} declaracoes marcadas, {citacoesConj} citacoes em conjecturas, {citados} de {tabela.size} dispositivos citados"
  logInfo s!"Arts. {ini}-{fim} (vigentes {noRecorte.size}, nao vigentes {naoVigentesNoRecorte}): com teorema {contaSit "com teorema"} | so definicao {contaSit "com definicao"} | so verificacao {contaSit "so verificacao"} | sem declaracao {semDeclaracao.size} {semDeclaracao.toList}"
  let recortesTxt := ", ".intercalate (recortesTravados.map fun (i, f) => s!"{i}-{f}")
  logInfo s!"Recortes travados (arts. {recortesTxt}): {vigentesTravados - semDefinicaoTravados.size} de {vigentesTravados} vigentes com definicao ou tipo"
  unless problemas.isEmpty do
    throwError s!"Citacoes de dispositivos com problema: {problemas.toList}"
  unless semDefinicaoTravados.isEmpty do
    throwError s!"Dispositivos vigentes sem definicao ou tipo em recorte travado (doc 12, criterio 1): {semDefinicaoTravados.toList}"
  unless foraDaLista.isEmpty do
    throwError s!"Teoremas com axioma fora da lista permitida: {foraDaLista.toList}"
