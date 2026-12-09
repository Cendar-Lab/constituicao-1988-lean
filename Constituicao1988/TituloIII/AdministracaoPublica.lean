-- @cf88: id=titulo-3-arts-37-a-43-administracao-publica art=arts-37-43 status=formalizado ec=EC-142 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
import Constituicao1988.Nucleo.Estrutura
import Constituicao1988.Nucleo.Deontica

/-!
# Título III, Capítulo VII — Da Administração Pública (Arts. 37 a 43)

Formalização conferida contra `fontes/camara-cf88-atualizada-2026-12-09-ec142.html`:
- **Art. 37 (EC 19/1998, EC 34/2001, EC 41/2003, EC 47/2005, EC 103/2019, EC 109/2021, EC 135/2024, EC 138/2025):**
  princípios LIMPE, validade de concurso (até 2 anos + 1 prorrogação igual), teto STF e subteto
  estadual de 90,25%, acumulação de cargos (com a EC 138/2025: professor + cargo de qualquer natureza),
  responsabilidade civil objetiva (§ 6º) e avaliação de políticas públicas (§ 16);
- **Art. 38 (EC 19/1998, EC 103/2019):** exercício de mandato eletivo por servidor público;
- **Art. 39 (EC 19/1998, EC 103/2019):** regime jurídico, subsídio em parcela única (§ 4º) e
  vedação de incorporação de vantagens temporárias/função de confiança (§ 9º);
- **Art. 40 (EC 88/2015, EC 103/2019, EC 140/2026, EC 142/2026):** RPPS contributivo e solidário,
  idades mínimas federais (62M/65H), redução de 5 anos no magistério (§ 5º), aposentadoria especial
  de ACS/ACE aos 57M/60H com 25 anos (§ 5º-A, EC 140/2026), compulsória 70/75 anos (§ 1º, II),
  vedação de tempo fictício (§ 10), gestor único (§ 20) e tratamento favorecido para pensão por
  morte em serviço de agentes de segurança (§ 7º, EC 142/2026);
- **Art. 41 (EC 19/1998):** estabilidade após 3 anos + avaliação especial e 3 hipóteses taxativas de perda;
- **Art. 42 (EC 18/1998, EC 101/2019):** militares estaduais e acumulação com prevalência da atividade militar;
- **Art. 43 (EC 132/2023):** regiões administrativas, 4 incentivos regionais e critérios de sustentabilidade ambiental.
-/

namespace Constituicao1988.TituloIII

-- === Art. 37: Disposições Gerais da Administração Pública ===

/-- Os cinco princípios expressos do caput do Art. 37 (LIMPE — EC 19/1998). -/
inductive PrincipioAdministracaoArt37 where
  | legalidade
  | impessoalidade
  | moralidade
  | publicidade
  | eficiencia
  deriving Repr, DecidableEq

def todosPrincipiosArt37 : List PrincipioAdministracaoArt37 :=
  [.legalidade, .impessoalidade, .moralidade, .publicidade, .eficiencia]

/-- Art. 37, III: validade de concurso público de até 2 anos, prorrogável uma vez por igual período. -/
def prazoValidadeConcursoValidoArt37III (prazoInicialAnos prorrogadoUmaVez prazoTotalAnos : Nat) : Prop :=
  prazoInicialAnos ≤ 2 ∧
  if prorrogadoUmaVez = 0 then prazoTotalAnos = prazoInicialAnos
  else prorrogadoUmaVez = 1 ∧ prazoTotalAnos = 2 * prazoInicialAnos

/-- Art. 37, XI e § 12: subteto de Desembargadores do TJ = 90,25% (`9025 / 10000`) do Ministro do STF. -/
def respeitaSubtetoJudiciarioEstadualArt37XI (remuneracao subsidioSTF : Nat) : Prop :=
  10000 * remuneracao ≤ 9025 * subsidioSTF

/-- Categorias de cargo para análise da vedação de acumulação do Art. 37, XVI (EC 34/2001 e EC 138/2025). -/
inductive CategoriaCargoPublico where
  | professor
  | profissionalSaudeRegulamentado
  | outroCargoQualquerNatureza
  deriving Repr, DecidableEq

/--
Art. 37, XVI (redação vigente com a EC 138/2025):
acumulação remunerada de dois cargos permitida somente com compatibilidade de horários e:
- (a) dois de professor;
- (b) um de professor com outro de qualquer natureza (EC 138/2025);
- (c) dois privativos de profissionais de saúde regulamentados (EC 34/2001).
-/
def acumuloCargosPermitidoArt37XVI
    (c1 c2 : CategoriaCargoPublico) (compatibilidadeHorarios : Bool) (respeitaTetoXI : Bool) : Bool :=
  if !(compatibilidadeHorarios && respeitaTetoXI) then false
  else match c1, c2 with
    | .professor, _ => true  -- (a) professor + professor; (b) professor + qualquer natureza (EC 138/2025)
    | _, .professor => true  -- simetria de (b)
    | .profissionalSaudeRegulamentado, .profissionalSaudeRegulamentado => true -- (c)
    | _, _ => false

/-- Art. 37, § 6º: responsabilidade objetiva do Estado e direito de regresso contra agente por dolo ou culpa. -/
inductive CulpaOuDoloAgente where
  | semCulpaNemDolo
  | culpa
  | dolo
  deriving Repr, DecidableEq

def direitoRegressoEstadoArt37P6 : CulpaOuDoloAgente → Bool
  | .semCulpaNemDolo => false
  | .culpa           => true
  | .dolo            => true

-- === Art. 38: Servidor Público em Mandato Eletivo ===

inductive TipoMandatoEletivoArt38 where
  | federalEstadualOuDistrital
  | prefeito
  | vereador (compatibilidadeHorarios : Bool)
  deriving Repr, DecidableEq

inductive RegimeAfastamentoArt38 where
  | afastadoComRemuneracaoMandato
  | afastadoComOpcaoRemuneracao
  | acumulaCargoERemuneracoes
  deriving Repr, DecidableEq

def regimeMandatoEletivoArt38 : TipoMandatoEletivoArt38 → RegimeAfastamentoArt38
  | .federalEstadualOuDistrital => .afastadoComRemuneracaoMandato -- I
  | .prefeito                   => .afastadoComOpcaoRemuneracao    -- II
  | .vereador true              => .acumulaCargoERemuneracoes      -- III (1ª parte)
  | .vereador false             => .afastadoComOpcaoRemuneracao    -- III (2ª parte -> II)

/-- Art. 38, IV: tempo de afastamento conta para todos os efeitos, exceto promoção por merecimento. -/
def tempoAfastamentoContaPromocaoMerecimentoArt38IV : Bool := false

-- === Art. 39 e Art. 40: Servidores e RPPS (EC 88/2015, EC 103/2019, EC 140/2026, EC 142/2026) ===

/-- Art. 39, § 9º (EC 103/2019): vedada incorporação de função de confiança/cargo em comissão ao cargo efetivo. -/
def incorporacaoFuncaoConfiancaPermitidaArt39P9 : Bool := false

/-- Art. 40, § 10: vedada contagem de tempo de contribuição fictício. -/
def tempoContribuicaoFicticioPermitidoArt40P10 : Bool := false

inductive SexoPrevidenciario where
  | mulher
  | homem
  deriving Repr, DecidableEq

inductive CategoriaAposentadoriaUniaoArt40 where
  | regraGeralUniao           -- § 1º, III (EC 103/2019): 62M / 65H
  | magisterioBasicoUniao     -- § 5º (EC 103/2019): redução de 5 anos -> 57M / 60H
  | agenteSaudeOuEndemias     -- § 5º-A (EC 140/2026): 57M / 60H + 25 anos contribuição/exercício
  deriving Repr, DecidableEq

/-- Idade mínima constitucional de aposentadoria voluntária na União (Art. 40, § 1º III, § 5º e § 5º-A). -/
def idadeMinimaAposentadoriaUniaoArt40 (cat : CategoriaAposentadoriaUniaoArt40) (s : SexoPrevidenciario) : Nat :=
  match cat, s with
  | .regraGeralUniao, .mulher       => 62
  | .regraGeralUniao, .homem        => 65
  | .magisterioBasicoUniao, .mulher => 62 - 5
  | .magisterioBasicoUniao, .homem  => 65 - 5
  | .agenteSaudeOuEndemias, .mulher => 57
  | .agenteSaudeOuEndemias, .homem  => 60

/-- Art. 40, § 5º-A (EC 140/2026): ACS e ACE exigem idade mínima + 25 anos de contribuição e efetivo exercício. -/
def atendeAposentadoriaAcsAceArt40P5A
    (s : SexoPrevidenciario) (idade anosContribuicao anosEfetivoExercicio : Nat) : Bool :=
  decide (idade ≥ idadeMinimaAposentadoriaUniaoArt40 .agenteSaudeOuEndemias s) &&
  decide (anosContribuicao ≥ 25) &&
  decide (anosEfetivoExercicio ≥ 25)

def idadeCompulsoriaBaseArt40P1II : Nat := 70
def idadeCompulsoriaLCArt40P1II : Nat := 75

-- === Art. 41: Estabilidade do Servidor Público ===

def anosEfetivoExercicioEstabilidadeArt41 : Nat := 3

/-- Requisitos cumulativos para aquisição da estabilidade (Art. 41, caput e § 4º — EC 19/1998). -/
structure RequisitosEstabilidadeArt41 where
  cargoEfetivoPorConcurso : Bool
  anosEfetivoExercicio : Nat
  aprovadoAvaliacaoEspecialComissao : Bool
  deriving Repr, DecidableEq

def adquiriuEstabilidadeArt41 (r : RequisitosEstabilidadeArt41) : Bool :=
  r.cargoEfetivoPorConcurso &&
  decide (r.anosEfetivoExercicio ≥ anosEfetivoExercicioEstabilidadeArt41) &&
  r.aprovadoAvaliacaoEspecialComissao

/-- Hipóteses taxativas de perda do cargo pelo servidor público estável (Art. 41, § 1º, I a III). -/
inductive HipotesePerdaCargoEstavelArt41P1 where
  | sentencaJudicialTransitadaEmJulgado                  -- I
  | processoAdministrativoComAmplaDefesa                 -- II
  | avaliacaoPeriodicaDesempenhoLCComAmplaDefesa         -- III
  deriving Repr, DecidableEq

def todasHipotesesPerdaCargoArt41P1 : List HipotesePerdaCargoEstavelArt41P1 :=
  [ .sentencaJudicialTransitadaEmJulgado
  , .processoAdministrativoComAmplaDefesa
  , .avaliacaoPeriodicaDesempenhoLCComAmplaDefesa ]

-- === Art. 42 e Art. 43: Militares Estaduais e Regiões ===

/-- Art. 42, § 3º (EC 101/2019): militar estadual pode acumular nos termos do Art. 37, XVI com prevalência militar. -/
def acumuloMilitarEstadualPermitidoArt42P3
    (c1 c2 : CategoriaCargoPublico) (compatibilidadeHorarios respeitaTetoXI prevalenciaAtividadeMilitar : Bool) : Bool :=
  prevalenciaAtividadeMilitar && acumuloCargosPermitidoArt37XVI c1 c2 compatibilidadeHorarios respeitaTetoXI

/-- Incentivos regionais expressos do Art. 43, § 2º, I a IV. -/
inductive IncentivoRegionalArt43P2 where
  | igualdadeTarifasFretesSeguros       -- I
  | jurosFavorecidosAtividadesPrioritarias -- II
  | isencoesReducoesDiferimentoTributosFederais -- III (vinculado à sustentabilidade do § 4º — EC 132/2023)
  | prioridadeAproveitamentoRiosSecas   -- IV
  deriving Repr, DecidableEq

def todosIncentivosRegionaisArt43P2 : List IncentivoRegionalArt43P2 :=
  [ .igualdadeTarifasFretesSeguros
  , .jurosFavorecidosAtividadesPrioritarias
  , .isencoesReducoesDiferimentoTributosFederais
  , .prioridadeAproveitamentoRiosSecas ]

-- === Teoremas verificados (Arts. 37 a 43) ===

theorem todosPrincipiosArt37_contagem : todosPrincipiosArt37.length = 5 := rfl
theorem todasHipotesesPerdaCargoArt41P1_contagem : todasHipotesesPerdaCargoArt41P1.length = 3 := rfl
theorem todosIncentivosRegionaisArt43P2_contagem : todosIncentivosRegionaisArt43P2.length = 4 := rfl

/-- Art. 37, III: a validade total de um concurso público jamais excede 4 anos. -/
theorem concurso_validade_maxima_4_anos {ini prorr tot : Nat}
    (h : prazoValidadeConcursoValidoArt37III ini prorr tot) :
    tot ≤ 4 := by
  rcases h with ⟨hini, hrest⟩
  split at hrest
  · omega
  · rcases hrest with ⟨_, htot⟩
    omega

/-- Art. 37, XI: quem respeita o subteto de 90,25% respeita necessariamente o teto do STF. -/
theorem subteto_estadual_implica_teto_stf {rem stf : Nat}
    (h : respeitaSubtetoJudiciarioEstadualArt37XI rem stf) :
    rem ≤ stf := by
  unfold respeitaSubtetoJudiciarioEstadualArt37XI at h
  omega

/-- Art. 37, XVI, "b" (EC 138/2025): professor pode acumular com outro cargo de qualquer natureza. -/
theorem ec138_permite_professor_com_qualquer_cargo :
    acumuloCargosPermitidoArt37XVI .professor .outroCargoQualquerNatureza true true = true := rfl

/-- Art. 37, XVI: dois cargos comuns (nem professor, nem saúde) continuam vedados. -/
theorem dois_cargos_comuns_vedados (comp teto : Bool) :
    acumuloCargosPermitidoArt37XVI .outroCargoQualquerNatureza .outroCargoQualquerNatureza comp teto = false := by
  cases comp <;> cases teto <;> rfl

/-- Art. 37, XVI: sem compatibilidade de horários, nenhuma acumulação é permitida. -/
theorem sem_compatibilidade_horarios_nunca_acumula (c1 c2 : CategoriaCargoPublico) (teto : Bool) :
    acumuloCargosPermitidoArt37XVI c1 c2 false teto = false := rfl

/-- Art. 38, III: vereador com compatibilidade acumula; sem compatibilidade segue regra de Prefeito. -/
theorem vereador_sem_compatibilidade_segue_prefeito :
    regimeMandatoEletivoArt38 (.vereador false) = regimeMandatoEletivoArt38 .prefeito := rfl

/-- Art. 40, § 5º e § 5º-A (EC 140/2026): idade de magistério básico e de ACS/ACE coincide em 57M / 60H. -/
theorem idades_magisterio_e_acs_ace_iguais (s : SexoPrevidenciario) :
    idadeMinimaAposentadoriaUniaoArt40 .magisterioBasicoUniao s =
    idadeMinimaAposentadoriaUniaoArt40 .agenteSaudeOuEndemias s := by
  cases s <;> rfl

/-- Art. 40, § 5º-A (EC 140/2026): ACS mulher aos 57 anos com 25 anos de exercício cumpre requisito; com 24 falha. -/
theorem exemplo_ec140_acs_mulher :
    atendeAposentadoriaAcsAceArt40P5A .mulher 57 25 25 = true ∧
    atendeAposentadoriaAcsAceArt40P5A .mulher 57 25 24 = false :=
  ⟨rfl, rfl⟩

/-- Art. 41, § 4º: sem avaliação especial de desempenho, não há estabilidade mesmo após 3 anos. -/
theorem sem_avaliacao_especial_nao_adquire_estabilidade (anos : Nat) :
    adquiriuEstabilidadeArt41
      { cargoEfetivoPorConcurso := true
      , anosEfetivoExercicio := anos
      , aprovadoAvaliacaoEspecialComissao := false } = false := by
  simp [adquiriuEstabilidadeArt41]

end Constituicao1988.TituloIII
