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

/-- Legitimados à propositura de Emenda à Constituição segundo o Art. 60, I a III.

Dispositivos: `art60_cpt`, `art60_cpt_inc1`, `art60_cpt_inc2`, `art60_cpt_inc3`. -/
inductive IniciativaPEC where
  | membrosCasa (casa : CasaCongresso) (assinaturas totalMembros : Nat)
  | presidenteRepublica
  | assembleiasLegislativas (favoraveisPelaMaioriaRelativa totalUnidadesFederacao : Nat)
  deriving Repr, DecidableEq

/-- Verifica se a iniciativa atende aos requisitos quantitativos do Art. 60, I a III.

Dispositivos: `art60_cpt`, `art60_cpt_inc1`, `art60_cpt_inc2`, `art60_cpt_inc3`. -/
def iniciativaPECValida : IniciativaPEC → Prop
  | .membrosCasa _ assinaturas total => atingeUmTerco assinaturas total
  | .presidenteRepublica             => True
  | .assembleiasLegislativas fav tot => atingeMaisDaMetade fav tot

/-- Contexto circunstancial do Art. 60, § 1º (limitações circunstanciais ao poder reformador).

Dispositivos: `art60_par1`. -/
structure ContextoCircunstancialArt60 where
  emIntervencaoFederal : Bool := false
  emEstadoDeDefesa : Bool := false
  emEstadoDeSitio : Bool := false
  deriving Repr, DecidableEq

/-- A Constituição só pode ser emendada fora de intervenção federal, estado de defesa ou estado de sítio.

Dispositivos: `art60_par1`. -/
def semLimitacaoCircunstancial (ctx : ContextoCircunstancialArt60) : Prop :=
  ctx.emIntervencaoFederal = false ∧
  ctx.emEstadoDeDefesa = false ∧
  ctx.emEstadoDeSitio = false

/-- Resultado numérico dos dois turnos de votação na Câmara e no Senado (Art. 60, § 2º).

Dispositivos: `art60_par2`. -/
structure VotacaoBicameralPEC where
  totalDeputados : Nat
  votosCamaraTurno1 : Nat
  votosCamaraTurno2 : Nat
  totalSenadores : Nat
  votosSenadoTurno1 : Nat
  votosSenadoTurno2 : Nat
  deriving Repr, DecidableEq

/-- Aprovação bicameral em dois turnos com três quintos dos membros em cada turno (Art. 60, § 2º).

Dispositivos: `art60_par2`. -/
def aprovadaBicameralPEC (v : VotacaoBicameralPEC) : Prop :=
  atingeTresQuintos v.votosCamaraTurno1 v.totalDeputados ∧
  atingeTresQuintos v.votosCamaraTurno2 v.totalDeputados ∧
  atingeTresQuintos v.votosSenadoTurno1 v.totalSenadores ∧
  atingeTresQuintos v.votosSenadoTurno2 v.totalSenadores

/-- Situação da matéria na mesma sessão legislativa (Art. 60, § 5º).

Dispositivos: `art60_par5`. -/
inductive SituacaoMateriaSessaoPEC where
  | ineditaNaSessao
  | rejeitadaNaMesmaSessao
  | prejudicadaNaMesmaSessao
  deriving Repr, DecidableEq

/-- Irrepetibilidade absoluta na mesma sessão legislativa (Art. 60, § 5º).

Dispositivos: `art60_par5`. -/
def admissivelIrrepetibilidadePEC (s : SituacaoMateriaSessaoPEC) : Prop :=
  s = .ineditaNaSessao

/-- Dados de iniciativa, admissibilidade e votação; não incluem a promulgação.

Dispositivos: `art60_cpt`, `art60_par1`, `art60_par2`, `art60_par4`, `art60_par5`. -/
structure TramitacaoPEC where
  proposta : PropostaEmenda
  iniciativa : IniciativaPEC
  contexto : ContextoCircunstancialArt60
  situacaoSessao : SituacaoMateriaSessaoPEC
  votacao : VotacaoBicameralPEC

/-- Dispositivos: `art60_cpt`, `art60_par1`, `art60_par2`, `art60_par4`, `art60_par5`. -/
def pecAprovadaNoModelo (t : TramitacaoPEC) : Prop :=
  iniciativaPECValida t.iniciativa ∧
  semLimitacaoCircunstancial t.contexto ∧
  admissivelQuantoAClausulasPetreas t.proposta ∧
  admissivelIrrepetibilidadePEC t.situacaoSessao ∧
  aprovadaBicameralPEC t.votacao

/-- Registro atribuído a esta tramitação, não autenticação de um ato real (art. 60, § 3º).

Dispositivos: `art60_par3`. -/
structure RegistroPromulgacaoEC where
  pelaMesaCamara : Bool
  pelaMesaSenado : Bool
  numeroDeOrdem : Nat

/-- A ausência de registro é distinta de uma votação insuficiente.

Dispositivos: `art60_par3`. -/
def emendaPromulgadaNoModelo (t : TramitacaoPEC) (registro : Option RegistroPromulgacaoEC) : Prop :=
  pecAprovadaNoModelo t ∧
    match registro with
    | none => False
    | some ato => ato.pelaMesaCamara = true ∧ ato.pelaMesaSenado = true

/-- Dispositivos: `art60_par3`. -/
theorem sem_registro_nao_promulgada (t : TramitacaoPEC) :
    ¬ emendaPromulgadaNoModelo t none := fun h => h.2

-- Teoremas normativos do Art. 60

/-- Dispositivos: `art60_par1`. -/
theorem pec_vedada_em_intervencao_federal (t : TramitacaoPEC)
    (h : t.contexto.emIntervencaoFederal = true) :
    ¬ pecAprovadaNoModelo t := by
  intro ⟨_, ⟨hif, _, _⟩, _, _, _⟩
  rw [h] at hif
  cases hif

/-- Dispositivos: `art60_par1`. -/
theorem pec_vedada_em_estado_defesa (t : TramitacaoPEC)
    (h : t.contexto.emEstadoDeDefesa = true) :
    ¬ pecAprovadaNoModelo t := by
  intro ⟨_, ⟨_, hed, _⟩, _, _, _⟩
  rw [h] at hed
  cases hed

/-- Dispositivos: `art60_par1`. -/
theorem pec_vedada_em_estado_sitio (t : TramitacaoPEC)
    (h : t.contexto.emEstadoDeSitio = true) :
    ¬ pecAprovadaNoModelo t := by
  intro ⟨_, ⟨_, _, hes⟩, _, _, _⟩
  rw [h] at hes
  cases hes

/-- Dispositivos: `art60_par4`, `art60_par4_inc1`, `art60_par4_inc2`, `art60_par4_inc3`,
`art60_par4_inc4`. -/
theorem pec_vedada_se_abolir_petrea (t : TramitacaoPEC) (c : ClausulaPetrea)
    (h : t.proposta.efeito c = .tendenteAAbolir) :
    ¬ pecAprovadaNoModelo t := by
  intro ⟨_, _, hadm, _, _⟩
  exact pec_inadmissivel_se_abolir_qualquer_petrea t.proposta c h hadm

/-- Dispositivos: `art60_par5`. -/
theorem pec_vedada_se_rejeitada_mesma_sessao (t : TramitacaoPEC)
    (h : t.situacaoSessao = .rejeitadaNaMesmaSessao) :
    ¬ pecAprovadaNoModelo t := by
  intro ⟨_, _, _, hirr, _⟩
  rw [admissivelIrrepetibilidadePEC, h] at hirr
  cases hirr

/-- Dispositivos: `art60_par5`. -/
theorem pec_vedada_se_prejudicada_mesma_sessao (t : TramitacaoPEC)
    (h : t.situacaoSessao = .prejudicadaNaMesmaSessao) :
    ¬ pecAprovadaNoModelo t := by
  intro ⟨_, _, _, hirr, _⟩
  rw [admissivelIrrepetibilidadePEC, h] at hirr
  cases hirr

/--
Toda PEC aprovada nos termos do Art. 60, § 2º satisfaz necessariamente maioria absoluta
nos quatro turnos (dois na Câmara e dois no Senado).

Dispositivos: `art60_par2`.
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

/-- Dispositivos: `art60_par2`. -/
theorem exemplo_pec_valida_congresso_513_81 :
    pecAprovadaNoModelo tramitacaoPECExemploValida := by
  refine ⟨trivial, ⟨rfl, rfl, rfl⟩, ?_, rfl, ?_⟩
  · apply pec_admissivel_se_preserva_todas
    intro c
    cases c <;> decide
  · exact ⟨camara513_tresQuintos_308, camara513_tresQuintos_308,
           senado81_tresQuintos_49, senado81_tresQuintos_49⟩

/-- Dispositivos: `art60_par2`. -/
theorem exemplo_pec_invalida_307_camara_turno2 :
    ¬ pecAprovadaNoModelo tramitacaoPECExemploQuorumInsuficiente := by
  intro ⟨_, _, _, _, ⟨_, hc2, _, _⟩⟩
  exact camara513_tresQuintos_307_falha hc2

/-- Dispositivos: `art60_par3`. -/
theorem exemplo_aprovada_sem_promulgacao :
    pecAprovadaNoModelo tramitacaoPECExemploValida ∧
    ¬ emendaPromulgadaNoModelo tramitacaoPECExemploValida none :=
  ⟨exemplo_pec_valida_congresso_513_81, sem_registro_nao_promulgada _⟩

/-- Dispositivos: `art60_par3`. -/
theorem exemplo_promulgacao_duas_mesas (n : Nat) :
    emendaPromulgadaNoModelo tramitacaoPECExemploValida (some ⟨true, true, n⟩) :=
  ⟨exemplo_pec_valida_congresso_513_81, rfl, rfl⟩

/-- Dispositivos: `art60_par3`. -/
theorem promulgacao_exige_ambas_mesas (t : TramitacaoPEC) (ato : RegistroPromulgacaoEC)
    (h : emendaPromulgadaNoModelo t (some ato)) :
    ato.pelaMesaCamara = true ∧ ato.pelaMesaSenado = true := h.2

/-- Dispositivos: `art60_par2`, `art60_par3`. -/
theorem exemplo_registro_nao_supre_307_votos (ato : RegistroPromulgacaoEC) :
    ¬ emendaPromulgadaNoModelo tramitacaoPECExemploQuorumInsuficiente (some ato) :=
  fun h => exemplo_pec_invalida_307_camara_turno2 h.1

end Constituicao1988.TituloIV.ProcessoLegislativo
