-- @cf88: id=nucleo-prazos art=nucleo status=formalizado ec=EC-142 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
/-!
# Núcleo — prazos em dias, com recesso

Vários prazos do processo legislativo contam dias corridos e param no recesso do Congresso Nacional
(art. 62, § 4º; art. 64, § 4º). Uma **linha do tempo** é a lista dos dias de calendário desde o
início da contagem, na ordem, com `true` nos dias de recesso. O primeiro elemento é o primeiro dia
contado.

Não há datas. Quem aplica a contagem diz onde a linha começa (publicação da medida provisória,
recebimento do projeto pela Casa) e qual regra de recesso vale para o prazo.

Definições e lemas genéricos: não citam dispositivos (doc 10). Cita quem aplica a contagem a um
prazo da Constituição.
-/

namespace Constituicao1988.Nucleo

/-- Dias de calendário desde o início de uma contagem, na ordem; `true` marca dia de recesso. -/
abbrev LinhaDoTempo := List Bool

/-- **Definição (dias fora do recesso).** Quantos dias da linha do tempo não caem no recesso. -/
def diasForaDoRecesso (linha : LinhaDoTempo) : Nat :=
  (linha.filter (fun recesso => !recesso)).length

/-- **Definição (dias corridos).** Todos os dias da linha do tempo, com o recesso. -/
def diasCorridos (linha : LinhaDoTempo) : Nat :=
  linha.length

/-- **Lema (soma).** A contagem de dois trechos seguidos é a soma das contagens. -/
theorem diasForaDoRecesso_append (a b : LinhaDoTempo) :
    diasForaDoRecesso (a ++ b) = diasForaDoRecesso a + diasForaDoRecesso b := by
  simp [diasForaDoRecesso, List.filter_append]

/-- **Lema (recesso não conta).** Dias de recesso no meio da linha não mudam a contagem.

*Prova.* Pela soma, basta ver que `n` dias de recesso contam zero. -/
theorem diasForaDoRecesso_com_recesso (a b : LinhaDoTempo) (n : Nat) :
    diasForaDoRecesso (a ++ List.replicate n true ++ b) = diasForaDoRecesso (a ++ b) := by
  have h : diasForaDoRecesso (List.replicate n true) = 0 := by
    simp [diasForaDoRecesso]
  simp only [diasForaDoRecesso_append, h, Nat.add_zero]

/-- **Lema (sem recesso).** Sem recesso, a contagem é o número de dias corridos. -/
theorem diasForaDoRecesso_sem_recesso (n : Nat) :
    diasForaDoRecesso (List.replicate n false) = n := by
  simp [diasForaDoRecesso]

/-- **Lema (limite).** A contagem sem o recesso nunca passa dos dias corridos. -/
theorem diasForaDoRecesso_le_diasCorridos (linha : LinhaDoTempo) :
    diasForaDoRecesso linha ≤ diasCorridos linha :=
  List.length_filter_le _ _

/-- **Lema (o tempo só soma).** Acrescentar dias nunca diminui nenhuma das duas contagens. -/
theorem contagens_crescem (a b : LinhaDoTempo) :
    diasForaDoRecesso a ≤ diasForaDoRecesso (a ++ b) ∧ diasCorridos a ≤ diasCorridos (a ++ b) := by
  constructor
  · rw [diasForaDoRecesso_append]
    exact Nat.le_add_right _ _
  · simp [diasCorridos]

end Constituicao1988.Nucleo
