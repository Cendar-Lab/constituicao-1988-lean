import Constituicao1988.TituloIV.ProcessoLegislativo.Quoruns

/-! Regressão documental da PEC 45/2019, art. 153, VIII e § 6º. Dados transcritos,
não um verificador de PDFs nem prova da validade da EC.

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

-- Parecer 174/2023–PLEN, p. 5: II na proposta e III logo depois dele.
-- Despacho de 15/12/2023 da proposição 2403910: DTQ 29, 293 sim, 198 não,
-- uma abstenção; texto suprimido. O denominador do quórum é 513, não 492.
private def regraDestacada := "incidirá sobre armas e munições, exceto quando destinadas à administração pública"
private def incidenciaUnica := "incidirá uma única vez sobre o bem ou serviço"
private def camaraDTQ29 : Votacao := ⟨regraDestacada, .destaque regraDestacada, 293⟩

-- EC 132/2023, publicação original da Câmara, art. 1º (art. 153, § 6º, I–VII).
-- Ordem da publicação; pontuação terminal e marcação HTML omitidas.
private def incisosPromulgados : List String := [
  "não incidirá sobre as exportações nem sobre as operações com energia elétrica e com telecomunicações",
  "incidirá uma única vez sobre o bem ou serviço",
  "não integrará sua própria base de cálculo",
  "integrará a base de cálculo dos tributos previstos nos arts. 155, II, 156, III, 156-A e 195, V",
  "poderá ter o mesmo fato gerador e base de cálculo de outros tributos",
  "terá suas alíquotas fixadas em lei ordinária, podendo ser específicas, por unidade de medida adotada, ou ad valorem",
  "na extração, o imposto será cobrado independentemente da destinação, caso em que a alíquota máxima corresponderá a 1% (um por cento) do valor de mercado do produto"]

open Constituicao1988.TituloIV.ProcessoLegislativo in
#guard !(atingeTresQuintosDec camaraDTQ29.votosSim 513)
#guard placarEspecifico camaraDTQ29 regraDestacada == some 293
#guard !(incisosPromulgados.any (fun s => s.contains "armas e munições"))
#guard incisosPromulgados[1]? == some incidenciaUnica  -- II promulgado, não II proposto

-- Transcrição independente da página 5 do Parecer 174 (ordem do Senado).
private def incisosSenado : List String := [
  "não incidirá sobre as exportações nem sobre as operações com energia elétrica e com telecomunicações",
  "incidirá sobre armas e munições, exceto quando destinadas à administração pública",
  "incidirá uma única vez sobre o bem ou serviço",
  "não integrará sua própria base de cálculo",
  "integrará a base de cálculo dos tributos previstos nos arts. 155, II, 156, III, 156-A e 195, V",
  "poderá ter o mesmo fato gerador e base de cálculo de outros tributos",
  "terá suas alíquotas fixadas em lei ordinária, podendo ser específicas, por unidade de medida adotada, ou ad valorem",
  "na extração, o imposto será cobrado independentemente da destinação, caso em que a alíquota máxima corresponderá a 1% (um por cento) do valor de mercado do produto"]

-- O DTQ 25 cita o VIII do § 6º por consequência. Não é uma segunda
-- votação nominal de 333 votos. O VIII do caput é outro dispositivo.
#guard incisosSenado.length == 8 && incisosPromulgados.length == 7
#guard incisosSenado[1]? == some regraDestacada
#guard incisosSenado.eraseIdx 1 == incisosPromulgados
#guard incisosSenado[7]? == incisosPromulgados[6]?
#guard (incisosPromulgados[6]?.getD "").contains "na extração"

end Teste.Rastreio153
