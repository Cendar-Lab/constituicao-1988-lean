import Constituicao1988.TituloIV.ProcessoLegislativo.Leis

namespace Teste.Processo6069
open Constituicao1988.TituloIV.ProcessoLegislativo

-- Mesma composição, requisitos diferentes. Não somar os votos das Casas.
example : aprovadaLeiComplementarArt69 257 513 41 81 :=
  ⟨camara513_maioriaAbsoluta_257, senado81_maioriaAbsoluta_41⟩
example : ¬ aprovadaLeiComplementarArt69 513 513 40 81 :=
  fun h => senado81_maioriaAbsoluta_40_falha h.2
example : ¬ aprovadaLeiComplementarArt69 256 513 81 81 :=
  fun h => camara513_maioriaAbsoluta_256_falha h.1
example : ¬ aprovadaBicameralPEC ⟨513, 257, 257, 81, 41, 41⟩ := by
  intro h
  have hf : 3 * 513 ≤ 5 * 257 := h.1.2.2
  omega
example : ¬ aprovadaBicameralPEC ⟨513, 308, 308, 81, 49, 48⟩ :=
  fun h => senado81_tresQuintos_48_falha h.2.2.2

-- Cinco linhas do mesmo Estado não satisfazem a distribuição nacional do art. 61, § 2º.
example : ¬ iniciativaPopularValidaArt61P2
    ⟨100000, 1000, List.replicate 5 ⟨"SP", 10000, 100⟩, .camaraDeputados⟩ := by
  intro h
  have hf := h.2.2
  revert hf
  decide

example (t : TramitacaoPEC) (n : Nat) :
    ¬ emendaPromulgadaNoModelo t (some ⟨true, false, n⟩) := by
  intro h
  have hf := (promulgacao_exige_ambas_mesas _ _ h).2
  contradiction

#guard destinoAposRevisaoArt65 .aprovouComEmendas == .retornarACasaIniciadora
#guard !vetoParcialValidoArt66P2 .trechoOuPalavraIsolada
#guard !resultaEmSancaoArt66 (.vetoTotal .inconstitucionalidade 10)

-- Art. 66, § 5º: o veto só cai com maioria absoluta em cada Casa; sobra numa Casa não compensa a outra.
#guard desfechoApreciacaoVetoArt66P5 513 513 40 81 == .vetoMantido
#guard desfechoApreciacaoVetoArt66P5 256 513 81 81 == .vetoMantido

-- Art. 68, caput: quem não é o Presidente não pede delegação, ainda que o resto do ato esteja certo.
example (d : DelegacaoLegislativa) (h : d.solicitante = .cidadaosIniciativaPopular) :
    delegacaoValidaArt68 d = false := by
  simp [delegacaoValidaArt68, pedidoDelegacaoValidoArt68, h]
end Teste.Processo6069
