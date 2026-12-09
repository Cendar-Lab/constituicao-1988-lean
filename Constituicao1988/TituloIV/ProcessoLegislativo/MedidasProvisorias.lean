-- @cf88: id=art-62-medidas-provisorias art=art-62 status=formalizado ec=EC-32 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
import Constituicao1988.Nucleo.Estrutura
import Constituicao1988.Nucleo.Deontica
import Constituicao1988.TituloIV.ProcessoLegislativo.Quoruns

/-!
# Medidas Provisórias (Art. 62 — redação da EC 32/2001)

Formalização integral do Art. 62 conferida contra `fontes/camara-cf88-atualizada-2026-12-09-ec142.html`:
- **Caput:** competência do Presidente da República em caso de relevância e urgência
  (conceitos jurídicos abertos modelados explicitamente como `HipoteseInterpretativa`);
- **§ 1º, I (a, b, c, d), II, III, IV:** vedações materiais expressas, incluindo a ressalva
  do art. 167, § 3º (créditos extraordinários);
- **§ 2º:** regra de anterioridade de exercício para impostos (exceto arts. 153 I, II, IV, V e 154 II);
- **§§ 3º, 4º, 6º, 7º:** prazo de 60 dias, prorrogação única por mais 60 dias (máximo 120),
  suspensão durante o recesso e trancamento de pauta após 45 dias;
- **§§ 5º, 8º, 9º:** juízo prévio de pressupostos, início obrigatório na Câmara e comissão mista;
- **§§ 10, 11, 12:** vedação de reedição na mesma sessão legislativa, prazo de 60 dias para decreto
  legislativo e conservação de relações jurídicas, e vigência integral durante PLV até sanção ou veto.
-/

namespace Constituicao1988.TituloIV.ProcessoLegislativo

open Constituicao1988.Nucleo

/-- Premissa interpretativa explícita para os pressupostos abertos do Art. 62, caput. -/
def hipoteseRelevanciaEUrgenciaArt62 : HipoteseInterpretativa :=
  { identificador := "art-62-relevancia-urgencia"
  , origem := "Art. 62, caput e § 5º (EC 32/2001)"
  , enunciado := "Relevância e urgência são pressupostos constitucionais sujeitos a juízo prévio do Congresso Nacional (§ 5º) e controle judicial excepcional."
  }

/-- Constantes temporais fixadas literalmente pelo Art. 62 (EC 32/2001). -/
def prazoInicialMPDias : Nat := 60
def prazoProrrogacaoMPDias : Nat := 60
def prazoTrancamentoPautaMPDias : Nat := 45
def prazoDecretoLegislativoMPDias : Nat := 60

/-- Classificação material do objeto de uma Medida Provisória segundo o Art. 62, § 1º. -/
inductive MateriaMedidaProvisoria where
  | geralPermitida
  | nacionalidadeCidadaniaDireitosPoliticosEleitoral        -- § 1º, I, a
  | direitoPenalProcessualPenalProcessualCivil              -- § 1º, I, b
  | organizacaoJudiciarioMinisterioPublicoCarreiraGarantias -- § 1º, I, c
  | orcamentoPpaLdoCreditos (creditoExtraordinarioArt167P3 : Bool) -- § 1º, I, d
  | detencaoOuSequestroBensPoupancaAtivoFinanceiro          -- § 1º, II
  | reservadaALeiComplementar                               -- § 1º, III
  | disciplinadaEmProjetoPendenteSancaoOuVeto               -- § 1º, IV
  deriving Repr, DecidableEq

/-- Verifica se a matéria é vedada à Medida Provisória segundo o Art. 62, § 1º. -/
def materiaVedadaMP : MateriaMedidaProvisoria → Bool
  | .geralPermitida                                    => false
  | .orcamentoPpaLdoCreditos true                      => false -- ressalva do art. 167, § 3º
  | .orcamentoPpaLdoCreditos false                     => true
  | .nacionalidadeCidadaniaDireitosPoliticosEleitoral  => true
  | .direitoPenalProcessualPenalProcessualCivil        => true
  | .organizacaoJudiciarioMinisterioPublicoCarreiraGarantias => true
  | .detencaoOuSequestroBensPoupancaAtivoFinanceiro    => true
  | .reservadaALeiComplementar                         => true
  | .disciplinadaEmProjetoPendenteSancaoOuVeto         => true

/-- Tributos excepcionados expressamente pelo Art. 62, § 2º. -/
inductive ImpostoMedidaProvisoria where
  | impostoImportacaoArt153I
  | impostoExportacaoArt153II
  | ipiArt153IV
  | iofArt153V
  | impostoExtraordinarioGuerraArt154II
  | outroImposto
  deriving Repr, DecidableEq

/-- Indica se o imposto está excepcionado no Art. 62, § 2º. -/
def ImpostoMedidaProvisoria.excepcionadoArt62P2 : ImpostoMedidaProvisoria → Bool
  | .outroImposto => false
  | _             => true

/--
Regra do Art. 62, § 2º: para imposto não excepcionado, a instituição/majoração por MP
só produz efeito no exercício seguinte (`anoEdicao + 1`) se convertida em lei até o último
dia do ano da edição (`anoConversao = some anoEdicao`).
-/
def produzEfeitoExercicioSeguinteArt62P2
    (imp : ImpostoMedidaProvisoria) (anoEdicao : Nat) (anoConversao : Option Nat) : Bool :=
  if imp.excepcionadoArt62P2 then true
  else decide (anoConversao = some anoEdicao)

/-- Histórico da matéria na mesma sessão legislativa (Art. 62, § 10). -/
inductive HistoricoSessaoMP where
  | ineditaNaSessao
  | rejeitadaNaMesmaSessao
  | perdeuEficaciaPorDecursoNaMesmaSessao
  deriving Repr, DecidableEq

/-- Estado de vigência e tramitação de uma Medida Provisória (Art. 62, §§ 3º a 12). -/
structure MedidaProvisoria where
  identificacao : String
  materia : MateriaMedidaProvisoria
  historicoSessao : HistoricoSessaoMP
  pressupostosAtendidos : Bool -- juízo prévio do § 5º (parametrizado explicitamente)
  parecerComissaoMista : Bool  -- exigência do § 9º
  casaInicio : CasaCongresso   -- exigência do § 8º (Câmara dos Deputados)
  diasUteisDeContagemForaRecesso : Nat
  prorrogadaUmaVez : Bool
  projetoLeiConversaoAprovadoPendenteSancao : Bool
  deriving Repr, DecidableEq

/-- Admissibilidade inicial da edição de Medida Provisória (caput, § 1º e § 10). -/
def mpAdmissivelNaEdicao (mp : MedidaProvisoria) : Prop :=
  materiaVedadaMP mp.materia = false ∧
  mp.historicoSessao = .ineditaNaSessao ∧
  mp.pressupostosAtendidos = true

/-- Requisitos procedimentais para deliberação do mérito em plenário (§§ 5º, 8º e 9º). -/
def mpAptaADeliberacaoPlenario (mp : MedidaProvisoria) : Prop :=
  mp.pressupostosAtendidos = true ∧
  mp.parecerComissaoMista = true ∧
  mp.casaInicio = .camaraDeputados

/-- Prazo total máximo de vigência ordinária (60 dias, prorrogável uma única vez por mais 60). -/
def prazoLimiteVigenciaMP (prorrogadaUmaVez : Bool) : Nat :=
  if prorrogadaUmaVez then prazoInicialMPDias + prazoProrrogacaoMPDias else prazoInicialMPDias

/-- Indica se a MP entra em regime de urgência com sobrestamento de pauta (Art. 62, § 6º). -/
def mpSobrestaPauta (diasForaRecesso : Nat) : Bool :=
  decide (diasForaRecesso > prazoTrancamentoPautaMPDias)

/-- Indica se a MP mantém eficácia vigente segundo os §§ 3º, 7º e 12. -/
def mpMantemVigencia (mp : MedidaProvisoria) : Bool :=
  mp.projetoLeiConversaoAprovadoPendenteSancao ||
  decide (mp.diasUteisDeContagemForaRecesso ≤ prazoLimiteVigenciaMP mp.prorrogadaUmaVez)

/--
Art. 62, § 11: não editado o decreto legislativo em até 60 dias após rejeição ou perda de eficácia,
as relações jurídicas constituídas durante a vigência conservam-se regidas pela MP.
-/
def relacoesJuridicasConservadasArt62P11 (decretoEditado : Bool) (diasAposFimVigencia : Nat) : Bool :=
  !decretoEditado && decide (diasAposFimVigencia > prazoDecretoLegislativoMPDias)

-- Teoremas verificados do Art. 62

theorem mp_prazo_maximo_120_dias :
    prazoLimiteVigenciaMP true = 120 := rfl

theorem mp_prazo_sem_prorrogacao_60_dias :
    prazoLimiteVigenciaMP false = 60 := rfl

theorem mp_penal_sempre_vedada (mp : MedidaProvisoria)
    (h : mp.materia = .direitoPenalProcessualPenalProcessualCivil) :
    ¬ mpAdmissivelNaEdicao mp := by
  intro ⟨hmat, _, _⟩
  rw [h] at hmat
  cases hmat

theorem mp_lei_complementar_sempre_vedada (mp : MedidaProvisoria)
    (h : mp.materia = .reservadaALeiComplementar) :
    ¬ mpAdmissivelNaEdicao mp := by
  intro ⟨hmat, _, _⟩
  rw [h] at hmat
  cases hmat

theorem mp_orcamento_comum_vedado :
    materiaVedadaMP (.orcamentoPpaLdoCreditos false) = true := rfl

theorem mp_credito_extraordinario_art167_p3_permitido :
    materiaVedadaMP (.orcamentoPpaLdoCreditos true) = false := rfl

theorem mp_rejeitada_nao_reeditavel_mesma_sessao (mp : MedidaProvisoria)
    (h : mp.historicoSessao = .rejeitadaNaMesmaSessao) :
    ¬ mpAdmissivelNaEdicao mp := by
  intro ⟨_, hhist, _⟩
  rw [h] at hhist
  cases hhist

theorem mp_caducada_nao_reeditavel_mesma_sessao (mp : MedidaProvisoria)
    (h : mp.historicoSessao = .perdeuEficaciaPorDecursoNaMesmaSessao) :
    ¬ mpAdmissivelNaEdicao mp := by
  intro ⟨_, hhist, _⟩
  rw [h] at hhist
  cases hhist

theorem mp_tranca_pauta_apos_45_dias (d : Nat) (h : d > 45) :
    mpSobrestaPauta d = true := by
  simp [mpSobrestaPauta, prazoTrancamentoPautaMPDias]
  exact h

theorem mp_nao_tranca_pauta_ate_45_dias (d : Nat) (h : d ≤ 45) :
    mpSobrestaPauta d = false := by
  simp [mpSobrestaPauta, prazoTrancamentoPautaMPDias]
  omega

theorem mp_plv_mantem_vigencia_mesmo_apos_120_dias (mp : MedidaProvisoria)
    (h : mp.projetoLeiConversaoAprovadoPendenteSancao = true) :
    mpMantemVigencia mp = true := by
  simp [mpMantemVigencia, h]

theorem mp_imposto_geral_exige_conversao_mesmo_ano (ano : Nat) :
    produzEfeitoExercicioSeguinteArt62P2 .outroImposto ano (some (ano + 1)) = false := by
  simp [produzEfeitoExercicioSeguinteArt62P2, ImpostoMedidaProvisoria.excepcionadoArt62P2]

theorem mp_imposto_geral_convertida_mesmo_ano_vigora (ano : Nat) :
    produzEfeitoExercicioSeguinteArt62P2 .outroImposto ano (some ano) = true := by
  simp [produzEfeitoExercicioSeguinteArt62P2, ImpostoMedidaProvisoria.excepcionadoArt62P2]

theorem mp_iof_excepcionado_art62_p2 (ano : Nat) :
    produzEfeitoExercicioSeguinteArt62P2 .iofArt153V ano none = true := rfl

theorem mp_relacoes_conservadas_apos_60_dias_sem_decreto :
    relacoesJuridicasConservadasArt62P11 false 61 = true := rfl

-- Teste de não-vacuidade positivo para edição e deliberação

private def mpExemploValida : MedidaProvisoria :=
  { identificacao := "MP-Exemplo-Credito-Extraordinario"
  , materia := .orcamentoPpaLdoCreditos true
  , historicoSessao := .ineditaNaSessao
  , pressupostosAtendidos := true
  , parecerComissaoMista := true
  , casaInicio := .camaraDeputados
  , diasUteisDeContagemForaRecesso := 30
  , prorrogadaUmaVez := false
  , projetoLeiConversaoAprovadoPendenteSancao := false
  }

theorem exemplo_mp_valida_admissivel_e_apta :
    mpAdmissivelNaEdicao mpExemploValida ∧ mpAptaADeliberacaoPlenario mpExemploValida :=
  ⟨⟨rfl, rfl, rfl⟩, ⟨rfl, rfl, rfl⟩⟩

end Constituicao1988.TituloIV.ProcessoLegislativo
