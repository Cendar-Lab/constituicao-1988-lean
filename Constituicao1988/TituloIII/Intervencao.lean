-- @cf88: id=titulo-3-arts-34-a-36-intervencao art=arts-34-36 status=formalizado ec=EC-45 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
import Constituicao1988.Nucleo.Estrutura
import Constituicao1988.TituloIV.ProcessoLegislativo.EmendaConstitucional

/-!
# Título III, Capítulo VI — Da Intervenção (Arts. 34 a 36)

Formalização conferida contra `fontes/camara-cf88-atualizada-2026-12-09-ec142.html`:
- **Art. 34 (EC 14/1996 e EC 29/2000):** regra de não-intervenção da União nos Estados e no DF,
  com 7 hipóteses taxativas, incluindo os 5 princípios constitucionais sensíveis (inciso VII, "a" a "e");
- **Art. 35 (EC 29/2000):** regra de não-intervenção do Estado em seus Municípios (e da União em
  Municípios de Território Federal), com 4 hipóteses taxativas;
- **Art. 36 (EC 45/2004):** pressupostos procedimentais (solicitação/requisição/provimento de
  representação do PGR no STF), submissão ao Legislativo em 24 horas (§§ 1º–2º), dispensa de
  apreciação legislativa quando basta suspender o ato (§ 3º) e retorno das autoridades afastadas (§ 4º);
- **Ligação inter-títulos com o Art. 60, § 1º (Onda 2):** durante a vigência de intervenção
  federal decretada sob os Arts. 34 e 36, a Constituição não pode ser emendada.
-/

namespace Constituicao1988.TituloIII

open Constituicao1988.TituloIV.ProcessoLegislativo

/-- Os cinco princípios constitucionais sensíveis do Art. 34, VII, "a" a "e". -/
inductive PrincipioConstitucionalSensivelArt34VII where
  | formaRepublicanaSistemaRepresentativoRegimeDemocratico -- a
  | direitosDaPessoaHumana                                 -- b
  | autonomiaMunicipal                                     -- c
  | prestacaoContasAdministracaoPublica                    -- d
  | aplicacaoMinimoEnsinoESaude                            -- e (EC 14/1996, EC 29/2000)
  deriving Repr, DecidableEq

def todosPrincipiosSensiveisArt34VII : List PrincipioConstitucionalSensivelArt34VII :=
  [ .formaRepublicanaSistemaRepresentativoRegimeDemocratico
  , .direitosDaPessoaHumana
  , .autonomiaMunicipal
  , .prestacaoContasAdministracaoPublica
  , .aplicacaoMinimoEnsinoESaude ]

/-- Hipóteses taxativas de intervenção federal da União em Estados/DF (Art. 34, I a VII). -/
inductive HipoteseIntervencaoFederalArt34 where
  | manterIntegridadeNacional                            -- I
  | repelirInvasaoEstrangeiraOuInterEstadual             -- II
  | graveComprometimentoOrdemPublica                     -- III
  | livreExercicioPoderes (coacaoContraJudiciario : Bool) -- IV
  | reorganizarFinancasDividaMais2Anos                   -- V, a
  | reorganizarFinancasNaoEntregaReceitasMunicipios      -- V, b
  | proverExecucaoLeiFederal                             -- VI (lei federal)
  | proverExecucaoOrdemOuDecisaoJudicial                 -- VI (decisão judicial)
  | principioSensivel (p : PrincipioConstitucionalSensivelArt34VII) -- VII, a–e
  deriving Repr, DecidableEq

/-- Hipóteses taxativas de intervenção estadual em Municípios (Art. 35, I a IV). -/
inductive HipoteseIntervencaoEstadualArt35 where
  | dividaFundada2AnosSemForcaMaior           -- I
  | naoPrestacaoContasDevidas                 -- II
  | naoAplicacaoMinimoEnsinoESaude            -- III (EC 29/2000)
  | provimentoTJRepresentacaoOuExecucaoOrdem  -- IV
  deriving Repr, DecidableEq

/-- Requisito prévio de provocação exigido pelo Art. 36, I a III (EC 45/2004). -/
inductive ProvocacaoPreviaArt36 where
  | espontaneaPresidente                               -- Art. 34, I, II, III, V
  | solicitacaoLegislativoOuExecutivoCoacto            -- Art. 36, I (1ª parte)
  | requisicaoSTF                                      -- Art. 36, I (2ª parte)
  | requisicaoSTFSTJOutraCorteSuperiorTSE              -- Art. 36, II
  | provimentoSTFRepresentacaoPGR                      -- Art. 36, III (EC 45/2004)
  deriving Repr, DecidableEq

/-- Mapeia cada hipótese do Art. 34 à provocação constitucionalmente exigida pelo Art. 36. -/
def provocacaoExigidaArt36 : HipoteseIntervencaoFederalArt34 → ProvocacaoPreviaArt36
  | .manterIntegridadeNacional                        => .espontaneaPresidente
  | .repelirInvasaoEstrangeiraOuInterEstadual         => .espontaneaPresidente
  | .graveComprometimentoOrdemPublica                 => .espontaneaPresidente
  | .livreExercicioPoderes false                      => .solicitacaoLegislativoOuExecutivoCoacto
  | .livreExercicioPoderes true                       => .requisicaoSTF
  | .reorganizarFinancasDividaMais2Anos               => .espontaneaPresidente
  | .reorganizarFinancasNaoEntregaReceitasMunicipios  => .espontaneaPresidente
  | .proverExecucaoLeiFederal                         => .provimentoSTFRepresentacaoPGR
  | .proverExecucaoOrdemOuDecisaoJudicial             => .requisicaoSTFSTJOutraCorteSuperiorTSE
  | .principioSensivel _                              => .provimentoSTFRepresentacaoPGR

def prazoSubmissaoLegislativoIntervencaoHorasArt36P1 : Nat := 24

/--
Art. 36, § 3º: dispensa apreciação legislativa (limitando-se o decreto à suspensão do ato impugnado,
se bastar) exclusivamente nos casos do Art. 34, VI e VII.
-/
def dispensaApreciacaoCongressoArt36P3 : HipoteseIntervencaoFederalArt34 → Bool
  | .proverExecucaoLeiFederal             => true
  | .proverExecucaoOrdemOuDecisaoJudicial => true
  | .principioSensivel _                  => true
  | _                                     => false

/-- Decreto de intervenção federal formalmente completo segundo os Arts. 34 e 36. -/
structure DecretoIntervencaoFederal where
  hipotese : HipoteseIntervencaoFederalArt34
  provocacao : ProvocacaoPreviaArt36
  especificaAmplitudePrazoCondicoes : Bool
  horasAteSubmissaoCongresso : Nat
  bastaSuspensaoAtoImpugnado : Bool
  deriving Repr, DecidableEq

def decretoIntervencaoFederalValido (d : DecretoIntervencaoFederal) : Prop :=
  d.provocacao = provocacaoExigidaArt36 d.hipotese ∧
  d.especificaAmplitudePrazoCondicoes = true ∧
  (dispensaApreciacaoCongressoArt36P3 d.hipotese = true ∧ d.bastaSuspensaoAtoImpugnado = true ∨
   d.horasAteSubmissaoCongresso ≤ prazoSubmissaoLegislativoIntervencaoHorasArt36P1)

-- === Teoremas verificados dos Arts. 34 a 36 e conexão com o Art. 60, § 1º ===

theorem todosPrincipiosSensiveis_contagem :
    todosPrincipiosSensiveisArt34VII.length = 5 := rfl

theorem intervencao_principio_sensivel_exige_stf_e_pgr (p : PrincipioConstitucionalSensivelArt34VII) :
    provocacaoExigidaArt36 (.principioSensivel p) = .provimentoSTFRepresentacaoPGR := rfl

theorem intervencao_ordem_publica_exige_submissao_24h (d : DecretoIntervencaoFederal)
    (hHip : d.hipotese = .graveComprometimentoOrdemPublica)
    (hVal : decretoIntervencaoFederalValido d) :
    d.horasAteSubmissaoCongresso ≤ 24 := by
  rcases hVal with ⟨_, _, hSub⟩
  rcases hSub with ⟨hDisp, _⟩ | hPrazo
  · rw [hHip] at hDisp
    cases hDisp
  · exact hPrazo

/--
Teorema inter-títulos (Art. 34 + Art. 36 → Art. 60, § 1º):
estando em vigor uma intervenção federal válida, nenhuma Proposta de Emenda à Constituição
pode ser validamente aprovada enquanto perdurar a intervenção.

Dispositivos: `art60_par1`.
-/
theorem intervencao_federal_vigente_bloqueia_emenda_constitucional
    (t : TramitacaoPEC)
    (hInt : t.contexto.emIntervencaoFederal = true) :
    ¬ pecAprovadaNoModelo t :=
  pec_vedada_em_intervencao_federal t hInt

-- Exemplo construtivo de decreto válido (Art. 34, III — grave comprometimento da ordem pública)

private def decretoExemploOrdemPublica : DecretoIntervencaoFederal :=
  { hipotese := .graveComprometimentoOrdemPublica
  , provocacao := .espontaneaPresidente
  , especificaAmplitudePrazoCondicoes := true
  , horasAteSubmissaoCongresso := 12
  , bastaSuspensaoAtoImpugnado := false
  }

theorem exemplo_decreto_intervencao_valido :
    decretoIntervencaoFederalValido decretoExemploOrdemPublica :=
  ⟨rfl, rfl, Or.inr (by decide)⟩

end Constituicao1988.TituloIII
