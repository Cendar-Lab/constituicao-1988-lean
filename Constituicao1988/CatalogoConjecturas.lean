-- @cf88: id=catalogo-conjecturas art=nucleo status=formalizado ec=EC-142 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
import Constituicao1988.Nucleo.Conjecturas
import Constituicao1988.TituloIII.FaixasArt29A
import Constituicao1988.TituloIV.ProcessoLegislativo.PoderReformador

/-!
# Catálogo de conjecturas

Lista única das conjecturas do projeto. Cada entrada aponta para um enunciado `Prop` definido no
módulo temático e, quando resolvida, para o teorema que a prova ou refuta. O kernel confere a
situação declarada: `provada` sem prova ou `refutada` sem contraexemplo não compila.

Situação em 10/12/2026: seis resolvidas (três provadas, três refutadas) e uma aberta.
Convenção em `docs/10-definicoes-teoremas-provas-conjecturas.md`.
-/

namespace Constituicao1988.Catalogo

open Constituicao1988.Nucleo
open Constituicao1988.TituloIII.FaixasArt29A
open Constituicao1988.TituloIV.ProcessoLegislativo.PoderReformador

/-- URN LexML da Constituição de 1988; dispositivos acrescentam `!art...`. -/
def urnCF88 : String := "urn:lex:br:federal:constituicao:1988-10-05;1988"

def conjecturas : List Conjectura :=
  [ { id := "C-01"
    , titulo := "Na leitura literal do art. 60, § 4º, emendas sucessivas preservam a Federação"
    , dispositivos := [urnCF88 ++ "!art60_par4_inc1"]
    , natureza := .invariancia
    , hipoteses := ["leitura literal do § 4º (retirar do rol não é tender a abolir)"]
    , enunciado := invarianciaLiteral
    , situacao := .refutada invarianciaLiteral_falsa }
  , { id := "C-02"
    , titulo := "Com o limite implícito, emendas sucessivas preservam os quatro núcleos do § 4º"
    , dispositivos := [urnCF88 ++ "!art60_par4"]
    , natureza := .invariancia
    , hipoteses := ["limite material implícito: o próprio § 4º é intocável"]
    , enunciado := invarianciaLimiteImplicito
    , situacao := .provada invarianciaLimiteImplicito_verdadeira }
  , { id := "C-03"
    , titulo := "Na leitura literal, abolir um núcleo exige retirá-lo antes do rol"
    , dispositivos := [urnCF88 ++ "!art60_par4"]
    , natureza := .invariancia
    , hipoteses := ["leitura literal do § 4º (retirar do rol não é tender a abolir)"]
    , enunciado := precedenciaDaRetirada
    , situacao := .aberta }
  , { id := "C-04"
    , titulo := "Emenda constitucional exige estritamente mais que lei complementar"
    , dispositivos := [urnCF88 ++ "!art60_par2", urnCF88 ++ "!art69_cpt"]
    , natureza := .hierarquia
    , hipoteses := []
    , enunciado := rigidezEstrita
    , situacao := .provada rigidez_estrita }
  , { id := "C-05"
    , titulo := "Alguma leitura dos incisos I a VI do art. 29-A dá um único percentual a cada população"
    , dispositivos := [urnCF88 ++ "!art29-1_cpt_inc1", urnCF88 ++ "!art29-1_cpt_inc2"]
    , natureza := .particao
    , hipoteses := ["\"entre a e b\" inclui os extremos"]
    , enunciado := ∃ L : LeituraAcimaDe, particao L
    , situacao := .refutada (fun ⟨L, h⟩ => particao_falsa L h) }
  , { id := "C-06"
    , titulo := "Os incisos I a VI do art. 29-A cobrem toda população (\"acima de\" estrito)"
    , dispositivos := [urnCF88 ++ "!art29-1_cpt_inc5", urnCF88 ++ "!art29-1_cpt_inc6"]
    , natureza := .cobertura
    , hipoteses := ["\"entre a e b\" inclui os extremos", "\"acima de X\" estrito"]
    , enunciado := cobertura .estrita
    , situacao := .refutada cobertura_estrita_falsa }
  , { id := "C-07"
    , titulo := "Os incisos I a VI do art. 29-A cobrem toda população (\"acima de\" inclusivo)"
    , dispositivos := [urnCF88 ++ "!art29-1_cpt_inc5", urnCF88 ++ "!art29-1_cpt_inc6"]
    , natureza := .cobertura
    , hipoteses := ["\"entre a e b\" inclui os extremos", "\"acima de X\" inclusivo"]
    , enunciado := cobertura .inclusiva
    , situacao := .provada cobertura_inclusiva }
  ]

/-- Resumo `(id, situação)` para relatórios. -/
def resumo : List (String × String) :=
  conjecturas.map fun c => (c.id, c.situacao.rotulo)

/-- Os identificadores do catálogo são distintos. -/
theorem ids_distintos : (conjecturas.map (·.id)).Nodup := by
  decide

/-- Contagem verificada pelo kernel: 7 conjecturas, 6 resolvidas. -/
theorem contagem_catalogo :
    conjecturas.length = 7 ∧ (conjecturas.filter (·.resolvida)).length = 6 := by
  decide

end Constituicao1988.Catalogo
