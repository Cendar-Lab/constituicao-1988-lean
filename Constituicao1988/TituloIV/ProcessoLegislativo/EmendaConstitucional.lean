-- @cf88: id=art-60-emenda-constitucional art=art-60 status=formalizado ec=original fonte=camara-cf88-atualizada-2026-12-09-ec142.html
import Constituicao1988.Nucleo.Estrutura
import Constituicao1988.Nucleo.ClausulasPetreas
import Constituicao1988.TituloIV.ProcessoLegislativo.Quoruns

/-!
# Subseção II — Da Emenda à Constituição (Art. 60)

Formalização integral do Art. 60 conferida contra `fontes/camara-cf88-atualizada-2026-12-09-ec142.html`
(redação original de 05/10/1988 mantida até a EC 142):
- **Caput, I a III:** iniciativa (1/3 CD ou SF; Presidente da República; mais da metade das
  Assembleias Legislativas, cada uma pela maioria relativa de seus membros);
- **§ 1º:** limitações circunstanciais (intervenção federal, estado de defesa, estado de sítio);
- **§ 2º:** votação bicameral em dois turnos em cada Casa, exigindo 3/5 dos respectivos membros em ambos;
- **§ 3º:** promulgação pelas Mesas da Câmara dos Deputados e do Senado Federal, com número de ordem;
- **§ 4º:** limites materiais / cláusulas pétreas (reutiliza `Nucleo.ClausulasPetreas`);
- **§ 5º:** irrepetibilidade absoluta na mesma sessão legislativa (proposta rejeitada ou prejudicada).
-/

namespace Constituicao1988.TituloIV.ProcessoLegislativo

open Constituicao1988.Nucleo

/-- Legitimados à propositura de Emenda à Constituição segundo o Art. 60, I a III. -/
inductive IniciativaPEC where
  | membrosCasa (casa : CasaCongresso) (assinaturas totalMembros : Nat)
  | presidenteRepublica
  | assembleiasLegislativas (favoraveisPelaMaioriaRelativa totalUnidadesFederacao : Nat)
  deriving Repr, DecidableEq

/-- Verifica se a iniciativa atende aos requisitos quantitativos do Art. 60, I a III. -/
def iniciativaPECValida : IniciativaPEC → Prop
  | .membrosCasa _ assinaturas total => atingeUmTerco assinaturas total
  | .presidenteRepublica             => True
  | .assembleiasLegislativas fav tot => atingeMaisDaMetade fav tot

/-- Contexto circunstancial do Art. 60, § 1º (limitações circunstanciais ao poder reformador). -/
structure ContextoCircunstancialArt60 where
  emIntervencaoFederal : Bool := false
  emEstadoDeDefesa : Bool := false
  emEstadoDeSitio : Bool := false
  deriving Repr, DecidableEq

/-- A Constituição só pode ser emendada fora de intervenção federal, estado de defesa ou estado de sítio. -/
def semLimitacaoCircunstancial (ctx : ContextoCircunstancialArt60) : Prop :=
  ctx.emIntervencaoFederal = false ∧
  ctx.emEstadoDeDefesa = false ∧
  ctx.emEstadoDeSitio = false

/-- Resultado numérico dos dois turnos de votação na Câmara e no Senado (Art. 60, § 2º). -/
structure VotacaoBicameralPEC where
  totalDeputados : Nat
  votosCamaraTurno1 : Nat
  votosCamaraTurno2 : Nat
  totalSenadores : Nat
  votosSenadoTurno1 : Nat
  votosSenadoTurno2 : Nat
  deriving Repr, DecidableEq

/-- Aprovação bicameral em dois turnos com três quintos dos membros em cada turno (Art. 60, § 2º). -/
def aprovadaBicameralPEC (v : VotacaoBicameralPEC) : Prop :=
  atingeTresQuintos v.votosCamaraTurno1 v.totalDeputados ∧
  atingeTresQuintos v.votosCamaraTurno2 v.totalDeputados ∧
  atingeTresQuintos v.votosSenadoTurno1 v.totalSenadores ∧
  atingeTresQuintos v.votosSenadoTurno2 v.totalSenadores

/-- Situação da matéria na mesma sessão legislativa (Art. 60, § 5º). -/
inductive SituacaoMateriaSessaoPEC where
  | ineditaNaSessao
  | rejeitadaNaMesmaSessao
  | prejudicadaNaMesmaSessao
  deriving Repr, DecidableEq

/-- Irrepetibilidade absoluta na mesma sessão legislativa (Art. 60, § 5º). -/
def admissivelIrrepetibilidadePEC (s : SituacaoMateriaSessaoPEC) : Prop :=
  s = .ineditaNaSessao

/-- Órgão competente para promulgar Emenda Constitucional (Art. 60, § 3º). -/
inductive OrgaoPromulgacaoEC where
  | mesasCamaraESenado
  deriving Repr, DecidableEq

/-- Conjunto completo de requisitos para promulgação válida de uma Emenda Constitucional (Art. 60). -/
structure TramitacaoPEC where
  proposta : PropostaEmenda
  iniciativa : IniciativaPEC
  contexto : ContextoCircunstancialArt60
  situacaoSessao : SituacaoMateriaSessaoPEC
  votacao : VotacaoBicameralPEC

def emendaConstitucionalValida (t : TramitacaoPEC) : Prop :=
  iniciativaPECValida t.iniciativa ∧
  semLimitacaoCircunstancial t.contexto ∧
  admissivelQuantoAClausulasPetreas t.proposta ∧
  admissivelIrrepetibilidadePEC t.situacaoSessao ∧
  aprovadaBicameralPEC t.votacao

-- Teoremas normativos do Art. 60

theorem pec_vedada_em_intervencao_federal (t : TramitacaoPEC)
    (h : t.contexto.emIntervencaoFederal = true) :
    ¬ emendaConstitucionalValida t := by
  intro ⟨_, ⟨hif, _, _⟩, _, _, _⟩
  rw [h] at hif
  cases hif

theorem pec_vedada_em_estado_defesa (t : TramitacaoPEC)
    (h : t.contexto.emEstadoDeDefesa = true) :
    ¬ emendaConstitucionalValida t := by
  intro ⟨_, ⟨_, hed, _⟩, _, _, _⟩
  rw [h] at hed
  cases hed

theorem pec_vedada_em_estado_sitio (t : TramitacaoPEC)
    (h : t.contexto.emEstadoDeSitio = true) :
    ¬ emendaConstitucionalValida t := by
  intro ⟨_, ⟨_, _, hes⟩, _, _, _⟩
  rw [h] at hes
  cases hes

theorem pec_vedada_se_abolir_petrea (t : TramitacaoPEC) (c : ClausulaPetrea)
    (h : t.proposta.efeito c = .tendenteAAbolir) :
    ¬ emendaConstitucionalValida t := by
  intro ⟨_, _, hadm, _, _⟩
  exact pec_inadmissivel_se_abolir_qualquer_petrea t.proposta c h hadm

theorem pec_vedada_se_rejeitada_mesma_sessao (t : TramitacaoPEC)
    (h : t.situacaoSessao = .rejeitadaNaMesmaSessao) :
    ¬ emendaConstitucionalValida t := by
  intro ⟨_, _, _, hirr, _⟩
  rw [admissivelIrrepetibilidadePEC, h] at hirr
  cases hirr

theorem pec_vedada_se_prejudicada_mesma_sessao (t : TramitacaoPEC)
    (h : t.situacaoSessao = .prejudicadaNaMesmaSessao) :
    ¬ emendaConstitucionalValida t := by
  intro ⟨_, _, _, hirr, _⟩
  rw [admissivelIrrepetibilidadePEC, h] at hirr
  cases hirr

/--
Toda PEC aprovada nos termos do Art. 60, § 2º satisfaz necessariamente maioria absoluta
nos quatro turnos (dois na Câmara e dois no Senado).
-/
theorem pec_aprovada_atinge_maioria_absoluta_quatro_turnos {v : VotacaoBicameralPEC}
    (h : aprovadaBicameralPEC v) :
    atingeMaioriaAbsoluta v.votosCamaraTurno1 v.totalDeputados ∧
    atingeMaioriaAbsoluta v.votosCamaraTurno2 v.totalDeputados ∧
    atingeMaioriaAbsoluta v.votosSenadoTurno1 v.totalSenadores ∧
    atingeMaioriaAbsoluta v.votosSenadoTurno2 v.totalSenadores := by
  rcases h with ⟨hc1, hc2, hs1, hs2⟩
  exact ⟨ tresQuintos_implica_maioriaAbsoluta hc1
        , tresQuintos_implica_maioriaAbsoluta hc2
        , tresQuintos_implica_maioriaAbsoluta hs1
        , tresQuintos_implica_maioriaAbsoluta hs2 ⟩

-- Testes construtivos de não-vacuidade (composição real: 513 deputados, 81 senadores)

private def tramitacaoPECExemploValida : TramitacaoPEC :=
  { proposta := { identificacao := "PEC-Exemplo-Valida", ano := 2026, efeito := fun _ => .neutro }
  , iniciativa := .presidenteRepublica
  , contexto := {}
  , situacaoSessao := .ineditaNaSessao
  , votacao :=
      { totalDeputados := 513, votosCamaraTurno1 := 308, votosCamaraTurno2 := 308
      , totalSenadores := 81,  votosSenadoTurno1 := 49,  votosSenadoTurno2 := 49 }
  }

private def tramitacaoPECExemploQuorumInsuficiente : TramitacaoPEC :=
  { tramitacaoPECExemploValida with
    votacao :=
      { totalDeputados := 513, votosCamaraTurno1 := 308, votosCamaraTurno2 := 307
      , totalSenadores := 81,  votosSenadoTurno1 := 49,  votosSenadoTurno2 := 49 }
  }

theorem exemplo_pec_valida_congresso_513_81 :
    emendaConstitucionalValida tramitacaoPECExemploValida := by
  refine ⟨trivial, ⟨rfl, rfl, rfl⟩, ?_, rfl, ?_⟩
  · apply pec_admissivel_se_preserva_todas
    intro c
    cases c <;> decide
  · exact ⟨camara513_tresQuintos_308, camara513_tresQuintos_308,
           senado81_tresQuintos_49, senado81_tresQuintos_49⟩

theorem exemplo_pec_invalida_307_camara_turno2 :
    ¬ emendaConstitucionalValida tramitacaoPECExemploQuorumInsuficiente := by
  intro ⟨_, _, _, _, ⟨_, hc2, _, _⟩⟩
  exact camara513_tresQuintos_307_falha hc2

end Constituicao1988.TituloIV.ProcessoLegislativo
