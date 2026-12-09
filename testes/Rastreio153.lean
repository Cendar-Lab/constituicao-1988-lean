/-! Regressão documental da PEC 45/2019, art. 153, VIII. Dados transcritos, não um
verificador de PDFs nem prova da validade da EC. Fragmentos restritos ao inciso.

Câmara: RDF 1, codteor 2305786, p. 4 (07/07/2023).
Senado: Parecer 88/2023–CCJ, Emenda 803, PDF p. 173; votação nominal 6773 (08/11).
Câmara: tramitação da proposição 2403910 em 15/12, segundo turno, DTQ 25.
Fontes, links e hashes: PR 4, comentários 7546793138 e 7546827353.
-/
namespace Teste.Rastreio153

inductive Escopo where
  | conjunto
  | destaque (expressao : String)

structure Votacao where
  textoDoInciso : String
  escopo : Escopo
  votosSim : Nat

private def julho := "produção, comercialização ou importação de bens e serviços prejudiciais à saúde ou ao meio ambiente, nos termos da lei"
private def substitutivo := "produção, extração, comercialização ou importação de bens e serviços prejudiciais à saúde ou ao meio ambiente, nos termos de lei complementar"

-- Placar de segundo turno do texto-base da Câmara; a RDF permite confrontar o inciso.
private def camaraJulho : Votacao := ⟨julho, .conjunto, 375⟩
private def senado6773 : Votacao := ⟨substitutivo, .conjunto, 53⟩
private def camaraDTQ25 : Votacao := ⟨substitutivo, .destaque "extração", 333⟩

-- Estar na redação não transforma o placar do conjunto em votação destacada.
private def presente (v : Votacao) (trecho : String) : Bool :=
  v.textoDoInciso.contains trecho

private def placarEspecifico (v : Votacao) (trecho : String) : Option Nat :=
  match v.escopo with
  | .conjunto => none
  | .destaque alvo => if alvo == trecho && presente v trecho then some v.votosSim else none

#guard !(presente camaraJulho "extração")
#guard presente senado6773 "extração"
#guard senado6773.votosSim == 53
#guard placarEspecifico senado6773 "extração" == none
#guard placarEspecifico camaraDTQ25 "extração" == some 333
#guard presente camaraDTQ25 "lei complementar"
#guard placarEspecifico camaraDTQ25 "lei complementar" == none

end Teste.Rastreio153
