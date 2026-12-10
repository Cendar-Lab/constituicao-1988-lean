-- @cf88: id=adct-10-protecao-emprego art=adct-10 status=formalizado ec=original fonte=senado-adct-original-1988.html
import Constituicao1988.ADCT.DisposicoesTransitorias

/-! Art. 10, II, a/b e § 1º. Leitura literal da transição, não avaliação de caso atual.
As fases são fornecidas a partir de fatos apurados, não calculadas a partir de datas reais. -/
namespace Constituicao1988.ADCT

inductive FaseGestacao where
  | antesDaConfirmacao | confirmadaAntesDoParto | desdeParto (mesesCompletos diasResiduais : Nat)

inductive FaseComissao where
  | antesDoRegistro | registroAteFimDoMandato | desdeFimDoMandato (mesesCompletos diasResiduais : Nat)

inductive SituacaoEmpregoArt10 where
  | gestante (fase : FaseGestacao)
  | direcaoComissaoPrevencao (empregadoEleito : Bool) (fase : FaseComissao)
  | semHipoteseInformada

/-- Inclui o marco inicial e o último dia do período. Os meses são civis, não blocos de 30 dias. -/
private def dentroDoLimite (meses dias limite : Nat) : Bool :=
  decide (meses < limite ∨ (meses = limite ∧ dias = 0))

def periodoProtegidoArt10 : SituacaoEmpregoArt10 → Bool
  | .gestante .confirmadaAntesDoParto => true
  | .gestante (.desdeParto m d) => dentroDoLimite m d mesesEstabilidadeGestantePosPartoADCT10IIb
  | .direcaoComissaoPrevencao eleito .registroAteFimDoMandato => eleito
  | .direcaoComissaoPrevencao eleito (.desdeFimDoMandato m d) => eleito && dentroDoLimite m d 12
  | _ => false

/-- A qualificação da dispensa e a aplicabilidade da transição são premissas externas.
Um resultado negativo não autoriza a dispensa por outros fundamentos. -/
def vedacaoPeloIncisoII (transicaoCaputAplicavel dispensaArbitrariaOuSemJustaCausa : Bool)
    (situacao : SituacaoEmpregoArt10) : Bool :=
  transicaoCaputAplicavel && dispensaArbitrariaOuSemJustaCausa && periodoProtegidoArt10 situacao

/-- Apenas para o titular da licença do art. 7º, XIX. O § 1º fornece a duração,
não fixa expressamente aqui o dia inicial. `none` não significa licença de zero dias. -/
def prazoPaternidadePeloADCT (titularArt7XIX disciplinaLegalSuperveniente : Bool) : Option Nat :=
  if titularArt7XIX && !disciplinaLegalSuperveniente then some diasLicencaPaternidadeProvisoriaADCT10P1 else none

theorem fora_da_transicao_sem_vedacao_pelo_inciso (d : Bool) (s : SituacaoEmpregoArt10) :
    vedacaoPeloIncisoII false d s = false := rfl

theorem lei_superveniente_afasta_prazo_transitorio (titular : Bool) :
    prazoPaternidadePeloADCT titular true = none := by cases titular <;> rfl

#guard !vedacaoPeloIncisoII true true (.gestante .antesDaConfirmacao)
#guard vedacaoPeloIncisoII true true (.gestante .confirmadaAntesDoParto)
#guard vedacaoPeloIncisoII true true (.gestante (.desdeParto 5 0))
#guard !vedacaoPeloIncisoII true true (.gestante (.desdeParto 5 1))
#guard !vedacaoPeloIncisoII true false (.gestante .confirmadaAntesDoParto)
#guard !vedacaoPeloIncisoII true true (.direcaoComissaoPrevencao true .antesDoRegistro)
#guard vedacaoPeloIncisoII true true (.direcaoComissaoPrevencao true .registroAteFimDoMandato)
#guard !vedacaoPeloIncisoII true true (.direcaoComissaoPrevencao false .registroAteFimDoMandato)
#guard vedacaoPeloIncisoII true true (.direcaoComissaoPrevencao true (.desdeFimDoMandato 12 0))
#guard !vedacaoPeloIncisoII true true (.direcaoComissaoPrevencao true (.desdeFimDoMandato 12 1))
#guard prazoPaternidadePeloADCT true false == some 5
#guard prazoPaternidadePeloADCT false false == none

end Constituicao1988.ADCT
