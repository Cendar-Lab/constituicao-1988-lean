-- @cf88: id=adct-3-revisao art=adct-3 status=formalizado ec=original fonte=senado-adct-original-1988.html
-- @cf88: id=adct-6-partidos art=adct-6 status=formalizado ec=original fonte=senado-adct-original-1988.html
import Constituicao1988.TituloIV.ProcessoLegislativo.Quoruns

namespace Constituicao1988.ADCT
open TituloIV.ProcessoLegislativo

/-- Anos completos desde a promulgação, não o número do ano civil. A contagem é
única para o Congresso: não há duas votações independentes como na PEC. -/
def requisitosRevisaoArt3 (anosCompletos votosSim membros : Nat) (sessaoUnicameral : Bool) : Prop :=
  5 ≤ anosCompletos ∧ sessaoUnicameral = true ∧ atingeMaioriaAbsoluta votosSim membros

theorem revisao_requer_cinco_anos {anos votos membros : Nat} {uni : Bool}
    (h : requisitosRevisaoArt3 anos votos membros uni) : 5 ≤ anos := h.1

theorem revisao_requer_sessao_unicameral {anos votos membros : Nat} {uni : Bool}
    (h : requisitosRevisaoArt3 anos votos membros uni) : uni = true := h.2.1

/-- Número de meses civis completos e dias residuais a partir de um marco conhecido.
O chamador converte datas válidas; não se usam aproximações de trinta dias por mês. -/
structure IntervaloCivil where
  meses : Nat
  diasResiduais : Nat
  deriving DecidableEq

/-- Dentro dos N meses seguintes ao marco (não o próprio dia; inclui o vencimento). -/
def nosMesesSeguintes (n : Nat) (i : IntervaloCivil) : Prop :=
  (0 < i.meses ∨ 0 < i.diasResiduais) ∧
  (i.meses < n ∨ (i.meses = n ∧ i.diasResiduais = 0))

structure PedidoArt6 where
  desdePromulgacao : IntervaloCivil
  parlamentaresFederaisDistintos : Nat
  dirigidoAoTSE : Bool
  manifestoAssinado : Bool
  estatutoAssinado : Bool
  programaAssinado : Bool

def podeRequererArt6 (p : PedidoArt6) : Prop :=
  nosMesesSeguintes 6 p.desdePromulgacao ∧ 30 ≤ p.parlamentaresFederaisDistintos ∧
  p.dirigidoAoTSE = true ∧ p.manifestoAssinado = true ∧ p.estatutoAssinado = true ∧ p.programaAssinado = true

/-- § 1º: recorte do direito de disputar sob legenda própria por força do registro
provisório. A concessão é um fato distinto da apresentação do pedido. -/
def participacaoSobLegendaArt6 (registroProvisorioConcedido : Bool) (pleitoDesdeFormacao : IntervaloCivil) : Prop :=
  registroProvisorioConcedido = true ∧ nosMesesSeguintes 12 pleitoDesdeFormacao

/-- § 2º: perda do registro provisório após o vencimento, se não houve registro
 definitivo no prazo. O intervalo conta da formação, não da promulgação. -/
def perdaDoProvisorioArt6 (concedido definitivoNoPrazo : Bool) (desdeFormacao : IntervaloCivil) : Prop :=
  concedido = true ∧ definitivoNoPrazo = false ∧
  (24 < desdeFormacao.meses ∨ (desdeFormacao.meses = 24 ∧ 0 < desdeFormacao.diasResiduais))

theorem pedido_exige_trinta {p : PedidoArt6} (h : podeRequererArt6 p) :
    30 ≤ p.parlamentaresFederaisDistintos := h.2.1

theorem definitivo_no_prazo_impede_perda (i : IntervaloCivil) :
    ¬ perdaDoProvisorioArt6 true true i := fun h => Bool.noConfusion h.2.1

-- Casos de fronteira sintéticos; 100 membros não é uma composição histórica.
example : requisitosRevisaoArt3 5 51 100 true := by
  unfold requisitosRevisaoArt3 atingeMaioriaAbsoluta; decide
example : ¬ requisitosRevisaoArt3 4 100 100 true := by
  unfold requisitosRevisaoArt3 atingeMaioriaAbsoluta; decide
example : ¬ requisitosRevisaoArt3 5 50 100 true := by
  unfold requisitosRevisaoArt3 atingeMaioriaAbsoluta; decide
example : ¬ requisitosRevisaoArt3 5 51 100 false := by
  unfold requisitosRevisaoArt3 atingeMaioriaAbsoluta; decide

private def pedidoLimite : PedidoArt6 := ⟨⟨6, 0⟩, 30, true, true, true, true⟩
example : podeRequererArt6 pedidoLimite := by unfold podeRequererArt6 nosMesesSeguintes; decide
example : ¬ podeRequererArt6 { pedidoLimite with parlamentaresFederaisDistintos := 29 } := by
  unfold podeRequererArt6 nosMesesSeguintes; decide
example : ¬ podeRequererArt6 { pedidoLimite with desdePromulgacao := ⟨6, 1⟩ } := by
  unfold podeRequererArt6 nosMesesSeguintes; decide
example : ¬ podeRequererArt6 { pedidoLimite with estatutoAssinado := false } := by
  unfold podeRequererArt6 nosMesesSeguintes; decide
example : participacaoSobLegendaArt6 true ⟨12, 0⟩ := by unfold participacaoSobLegendaArt6 nosMesesSeguintes; decide
example : ¬ participacaoSobLegendaArt6 true ⟨12, 1⟩ := by unfold participacaoSobLegendaArt6 nosMesesSeguintes; decide
example : ¬ perdaDoProvisorioArt6 true false ⟨24, 0⟩ := by unfold perdaDoProvisorioArt6; decide
example : perdaDoProvisorioArt6 true false ⟨24, 1⟩ := by unfold perdaDoProvisorioArt6; decide

end Constituicao1988.ADCT
