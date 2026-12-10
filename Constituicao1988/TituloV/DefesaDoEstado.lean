-- @cf88: id=titulo-5-arts-136-a-144-defesa-estado art=arts-136-144 status=formalizado ec=EC-142 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
-- @cf88: id=titulo-5-art-144-A-susp art=art-144-A status=formalizado ec=EC-142 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
-- @cf88: id=titulo-5-art-144-B-politicas-penais art=art-144-B status=formalizado ec=EC-142 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
import Constituicao1988.Nucleo.Estrutura
import Constituicao1988.TituloIV.ProcessoLegislativo.Quoruns
import Constituicao1988.TituloIV.ProcessoLegislativo.EmendaConstitucional

/-!
# Título V — Da Defesa do Estado e das Instituições Democráticas (Arts. 136 a 144, 144-A e 144-B)

Formalização conferida contra `fontes/camara-cf88-atualizada-2026-12-09-ec142.html`:
- **Capítulo I — Estado de Defesa e Estado de Sítio (Arts. 136–141):**
  - **Art. 136:** Estado de Defesa decretado pelo Presidente da República (ouvidos Conselho da
    República e Conselho de Defesa Nacional), duração máxima de 30 dias prorrogável uma única vez
    por igual período (máx. 60 dias), prisão por crime contra o Estado ≤ 10 dias salvo autorização
    judicial, vedação absoluta de incomunicabilidade, submissão ao Congresso em 24 horas, convocação
    em recesso em 5 dias, apreciação em 10 dias por maioria absoluta;
  - **Arts. 137–139:** Estado de Sítio condicionado a prévia autorização do Congresso Nacional por
    maioria absoluta; hipóteses do inciso I (máx. 30 dias por decreto/prorrogação e rol taxativo de
    7 medidas coercitivas do Art. 139) e inciso II (guerra ou agressão armada estrangeira, enquanto
    durar); convocação em recesso em 5 dias;
  - **Arts. 140–141:** Comissão parlamentar de 5 membros para fiscalização e prestação de contas;
  - **Ligação direta com Art. 60, § 1º:** tanto Estado de Defesa quanto Estado de Sítio bloqueiam
    a aprovação válida de Emenda à Constituição;
- **Capítulo II — Forças Armadas (Arts. 142–143, EC 18/1998 e EC 77/2014):**
  - Marinha, Exército e Aeronáutica sob autoridade suprema do Presidente da República;
  - Não cabimento de habeas corpus em punições disciplinares militares (§ 2º);
  - Vedações aos militares: sindicalização, greve e filiação partidária na ativa (§ 3º, IV–V);
  - Perda do posto e patente do oficial apenas por decisão de tribunal militar/especial, inclusive
    após condenação > 2 anos transitada em julgado (§ 3º, VI–VII); serviço militar obrigatório (Art. 143);
- **Capítulo III — Segurança Pública (Arts. 144, 144-A e 144-B — EC 104/2019 e EC 142/2026):**
  - **Art. 144 (EC 142/2026):** 6 órgãos vigentes após revogação do inciso III (Polícia Ferroviária
    Federal) e acréscimo do inciso VII (**polícias municipais**, § 8º-A com acreditação periódica,
    elegibilidade e vedação de sobreposição, sujeitas a controle externo do MP no § 8º-B);
  - PRF ampliada para rodovias, ferrovias e hidrovias federais (§§ 2º e 2º-A); sistema socioeducativo
    (§ 5º-B); repasse obrigatório de **50%** do FNSP e do FUNPEN aos Estados e DF (§§ 11–12);
    corregedorias e ouvidorias autônomas (§§ 13–14) e competências comuns (§ 15);
  - **Art. 144-A (EC 142/2026):** Sistema Único de Segurança Pública (SUSP), forças-tarefa,
    interoperabilidade e proteção a agentes no combate a organizações criminosas e milícias;
  - **Art. 144-B (EC 142/2026):** Sistema de Políticas Penais e 5 competências das polícias penais.
-/

namespace Constituicao1988.TituloV

open Constituicao1988.Nucleo
open Constituicao1988.TituloIV.ProcessoLegislativo

-- === Capítulo I: Estado de Defesa e Estado de Sítio (Arts. 136 a 141) ===

def prazoMaximoEstadoDefesaDiasArt136P2 : Nat := 30
def prazoMaximoTotalEstadoDefesaComProrrogacaoArt136P2 : Nat := 60
def prazoMaximoPrisaoSemJuizEstadoDefesaDiasArt136P3III : Nat := 10
def prazoSubmissaoCongressoEstadoDefesaHorasArt136P4 : Nat := 24
def prazoConvocacaoRecessoDefesaSitioDias : Nat := 5
def prazoApreciacaoCongressoEstadoDefesaDiasArt136P6 : Nat := 10
def membrosComissaoFiscalizacaoDefesaSitioArt140 : Nat := 5

/-- Decreto de Estado de Defesa segundo os requisitos do Art. 136. -/
structure DecretoEstadoDefesaArt136 where
  ouviuConselhoRepublica : Bool
  ouviuConselhoDefesaNacional : Bool
  locaisRestritosEDeterminados : Bool
  diasDuracaoInicial : Nat
  numeroProrrogacoes : Nat
  diasProrrogacao : Nat
  horasAteSubmissaoCongresso : Nat
  votosFavoraveisCongresso : Nat
  totalMembrosCongresso : Nat
  deriving Repr, DecidableEq

/-- Validade formal e material do Estado de Defesa (Art. 136, caput e §§ 1º a 7º). -/
def estadoDefesaValidoArt136 (d : DecretoEstadoDefesaArt136) : Prop :=
  d.ouviuConselhoRepublica = true ∧
  d.ouviuConselhoDefesaNacional = true ∧
  d.locaisRestritosEDeterminados = true ∧
  d.diasDuracaoInicial ≥ 1 ∧
  d.diasDuracaoInicial ≤ prazoMaximoEstadoDefesaDiasArt136P2 ∧
  d.numeroProrrogacoes ≤ 1 ∧
  (d.numeroProrrogacoes = 0 → d.diasProrrogacao = 0) ∧
  (d.numeroProrrogacoes = 1 → d.diasProrrogacao ≤ d.diasDuracaoInicial) ∧
  d.horasAteSubmissaoCongresso ≤ prazoSubmissaoCongressoEstadoDefesaHorasArt136P4 ∧
  atingeMaioriaAbsoluta d.votosFavoraveisCongresso d.totalMembrosCongresso

/-- Prisão durante Estado de Defesa (Art. 136, § 3º, I a IV). -/
structure PrisaoEstadoDefesaArt136P3 where
  comunicadaImediatamenteAoJuiz : Bool
  declaracaoEstadoFisicoMental : Bool
  diasDetencao : Nat
  autorizadaPeloJudiciario : Bool
  incomunicavel : Bool
  deriving Repr, DecidableEq

def prisaoEstadoDefesaRegularArt136P3 (p : PrisaoEstadoDefesaArt136P3) : Bool :=
  p.comunicadaImediatamenteAoJuiz &&
  p.declaracaoEstadoFisicoMental &&
  !p.incomunicavel &&
  (p.autorizadaPeloJudiciario || decide (p.diasDetencao ≤ prazoMaximoPrisaoSemJuizEstadoDefesaDiasArt136P3III))

/-- Hipóteses constitucionais do Estado de Sítio (Art. 137, I e II). -/
inductive HipoteseEstadoSitioArt137 where
  | comocaoGraveOuIneficaciaDefesa -- I (máx. 30 dias por decreto/prorrogação; medidas do Art. 139)
  | guerraOuAgressaoEstrangeira    -- II (enquanto durar a guerra/agressão)
  deriving Repr, DecidableEq

/-- As sete medidas coercitivas admitidas no Estado de Sítio do Art. 137, I (Art. 139, I a VII). -/
inductive MedidaEstadoSitioArt139 where
  | permanenciaLocalidadeDeterminada     -- I
  | detencaoEdificioNaoComum             -- II
  | restricoesComunicacaoImprensa        -- III (ressalvado parágrafo único)
  | suspensaoLiberdadeReuniao            -- IV
  | buscaApreensaoDomicilio              -- V
  | intervencaoEmpresasServicosPublicos  -- VI
  | requisicaoBens                       -- VII
  deriving Repr, DecidableEq

def todasMedidasArt139 : List MedidaEstadoSitioArt139 :=
  [ .permanenciaLocalidadeDeterminada, .detencaoEdificioNaoComum
  , .restricoesComunicacaoImprensa, .suspensaoLiberdadeReuniao
  , .buscaApreensaoDomicilio, .intervencaoEmpresasServicosPublicos
  , .requisicaoBens ]

/-- Decreto de Estado de Sítio segundo os Arts. 137 e 138. -/
structure DecretoEstadoSitioArt137 where
  hipotese : HipoteseEstadoSitioArt137
  ouviuConselhoRepublica : Bool
  ouviuConselhoDefesaNacional : Bool
  autorizacaoPreviaCongresso : Bool
  votosFavoraveisCongresso : Nat
  totalMembrosCongresso : Nat
  diasPorPeriodo : Nat
  deriving Repr, DecidableEq

def estadoSitioValidoArt137 (s : DecretoEstadoSitioArt137) : Prop :=
  s.ouviuConselhoRepublica = true ∧
  s.ouviuConselhoDefesaNacional = true ∧
  s.autorizacaoPreviaCongresso = true ∧
  atingeMaioriaAbsoluta s.votosFavoraveisCongresso s.totalMembrosCongresso ∧
  (s.hipotese = .comocaoGraveOuIneficaciaDefesa → s.diasPorPeriodo ≤ 30)

-- === Capítulo II: Forças Armadas (Arts. 142 e 143) ===

inductive ForcaArmadaArt142 where
  | marinha
  | exercito
  | aeronautica
  deriving Repr, DecidableEq

def todasForcasArmadasArt142 : List ForcaArmadaArt142 :=
  [.marinha, .exercito, .aeronautica]

def penaMinimaSubmissaoPerdaPatenteAnosArt142P3VII : Nat := 2
def prazoAgregacaoCargoCivilTemporarioAnosArt142P3III : Nat := 2

/-- Art. 142, § 2º: não cabe habeas corpus quanto ao mérito de punição disciplinar militar. -/
def cabeHabeasCorpusPunicaoDisciplinarMilitarArt142P2 : Bool := false

/-- Art. 142, § 3º, IV e V: sindicalização, greve e filiação partidária na ativa são vedadas. -/
def condutaMilitarAtivaPermitidaArt142P3
    (sindicalizacao : Bool) (greve : Bool) (filiacaoPartidaria : Bool) : Bool :=
  !sindicalizacao && !greve && !filiacaoPartidaria

/-- Art. 142, § 3º, VII: condenação transitada em julgado > 2 anos submete oficial a julgamento de perda de patente. -/
def oficialSubmetidoPerdaPatenteArt142P3VII
    (transitoEmJulgado : Bool) (anosPenaPrivativaLiberdade : Nat) : Bool :=
  transitoEmJulgado && decide (anosPenaPrivativaLiberdade > penaMinimaSubmissaoPerdaPatenteAnosArt142P3VII)

-- === Capítulo III: Segurança Pública pós-EC 142/2026 (Arts. 144, 144-A e 144-B) ===

/-- Órgãos de segurança pública vigentes do Art. 144 após a EC 142/2026 (inciso III revogado, VII acrescido). -/
inductive OrgaoSegurancaPublicaArt144 where
  | policiaFederal                         -- I
  | policiaRodoviariaFederal               -- II (rodovias, ferrovias e hidrovias — EC 142/2026)
  | policiasCivis                          -- IV
  | policiasMilitaresEBombeirosMilitares   -- V
  | policiasPenaisFederalEstaduaisDistrital -- VI (EC 104/2019)
  | policiasMunicipais                     -- VII (EC 142/2026)
  deriving Repr, DecidableEq

def todosOrgaosSegurancaArt144Vigentes : List OrgaoSegurancaPublicaArt144 :=
  [ .policiaFederal, .policiaRodoviariaFederal, .policiasCivis
  , .policiasMilitaresEBombeirosMilitares, .policiasPenaisFederalEstaduaisDistrital
  , .policiasMunicipais ]

/-- Art. 144, III e § 3º (Polícia Ferroviária Federal): revogados expressamente pela EC 142/2026. -/
def vigenciaArt144IncisoIII_PFF : EstadoVigencia :=
  .revogadaPor { numero := 142, ano := 2026 }

/-- Percentual obrigatório de repasse do FNSP e do FUNPEN aos Estados e DF (Art. 144, § 12, EC 142/2026). -/
def percentualRepasseObrigatorioFNSPArt144P12 : Nat := 50
def percentualRepasseObrigatorioFUNPENArt144P12 : Nat := 50

/-- Critérios de elegibilidade para criação de Polícia Municipal (Art. 144, § 8º-A, EC 142/2026). -/
structure RequisitosPoliciaMunicipalArt144P8A where
  naturezaCivilCarreira : Bool
  acreditacaoPeriodicaConselhoEstadual : Bool
  capacidadeFinanceiraReceitaPropria : Bool
  cumpreLeiGuardaSeExistente : Bool
  formacaoParametrosNacionais : Bool
  pactuacaoIntegracaoPoliciamento : Bool
  semSobreposicaoOutroOrgaoMunicipal : Bool
  controleExternoMP : Bool -- § 8º-B
  deriving Repr, DecidableEq

def policiaMunicipalValidaEC142 (r : RequisitosPoliciaMunicipalArt144P8A) : Bool :=
  r.naturezaCivilCarreira &&
  r.acreditacaoPeriodicaConselhoEstadual &&
  r.capacidadeFinanceiraReceitaPropria &&
  r.cumpreLeiGuardaSeExistente &&
  r.formacaoParametrosNacionais &&
  r.pactuacaoIntegracaoPoliciamento &&
  r.semSobreposicaoOutroOrgaoMunicipal &&
  r.controleExternoMP

/-- As cinco atribuições do Sistema de Políticas Penais pela Polícia Penal (Art. 144-B, I a V — EC 142/2026). -/
inductive AtribuicaoPoliciaPenalArt144B where
  | alocarETransferirPresos                 -- I
  | policiaAdministrativaExecucaoPenal      -- II
  | regimeDisciplinarInternoESancoes        -- III
  | organizarVisitasAtendimentoJuridicoEscolar -- IV
  | operarTecnologiasSeguranca              -- V
  deriving Repr, DecidableEq

def todasAtribuicoesArt144B : List AtribuicaoPoliciaPenalArt144B :=
  [ .alocarETransferirPresos, .policiaAdministrativaExecucaoPenal
  , .regimeDisciplinarInternoESancoes, .organizarVisitasAtendimentoJuridicoEscolar
  , .operarTecnologiasSeguranca ]

-- === Teoremas verificados do Título V ===

theorem todasMedidasArt139_contagem : todasMedidasArt139.length = 7 := rfl
theorem todasForcasArmadasArt142_contagem : todasForcasArmadasArt142.length = 3 := rfl
theorem todosOrgaosSegurancaArt144Vigentes_contagem : todosOrgaosSegurancaArt144Vigentes.length = 6 := rfl
theorem todasAtribuicoesArt144B_contagem : todasAtribuicoesArt144B.length = 5 := rfl

/-- Art. 136, § 2º: qualquer Estado de Defesa válido dura no máximo 60 dias (30 + 30). -/
theorem estado_defesa_duracao_total_maxima_60_dias (d : DecretoEstadoDefesaArt136)
    (h : estadoDefesaValidoArt136 d) :
    d.diasDuracaoInicial + d.diasProrrogacao ≤ prazoMaximoTotalEstadoDefesaComProrrogacaoArt136P2 := by
  rcases h with ⟨_, _, _, _, hInit, hProrr, h0, h1, _, _⟩
  unfold prazoMaximoEstadoDefesaDiasArt136P2 at hInit
  unfold prazoMaximoTotalEstadoDefesaComProrrogacaoArt136P2
  by_cases hp : d.numeroProrrogacoes = 0
  · have := h0 hp; omega
  · have hp1 : d.numeroProrrogacoes = 1 := by omega
    have := h1 hp1; omega

/-- Art. 136, § 3º, IV: prisão incomunicável é sempre irregular mesmo sob Estado de Defesa. -/
theorem estado_defesa_veda_incomunicabilidade (p : PrisaoEstadoDefesaArt136P3)
    (h : p.incomunicavel = true) :
    prisaoEstadoDefesaRegularArt136P3 p = false := by
  unfold prisaoEstadoDefesaRegularArt136P3
  simp [h]

/-- Art. 136, § 3º, III: prisão sem ordem judicial por 11 dias é irregular; até 10 dias pode ser regular. -/
theorem estado_defesa_prisao_limite_10_dias :
    prisaoEstadoDefesaRegularArt136P3
      { comunicadaImediatamenteAoJuiz := true, declaracaoEstadoFisicoMental := true
      , diasDetencao := 10, autorizadaPeloJudiciario := false, incomunicavel := false } = true ∧
    prisaoEstadoDefesaRegularArt136P3
      { comunicadaImediatamenteAoJuiz := true, declaracaoEstadoFisicoMental := true
      , diasDetencao := 11, autorizadaPeloJudiciario := false, incomunicavel := false } = false :=
  ⟨rfl, rfl⟩

/-- Ligação inter-títulos (Arts. 136–137 ↔ Art. 60, § 1º): Estado de Defesa ou de Sítio bloqueiam PEC.

Dispositivos: `art60_par1`. -/
theorem estado_defesa_ou_sitio_bloqueia_emenda_constitucional (t : TramitacaoPEC)
    (h : t.contexto.emEstadoDeDefesa = true ∨ t.contexto.emEstadoDeSitio = true) :
    ¬ pecAprovadaNoModelo t := by
  rcases h with hed | hes
  · exact pec_vedada_em_estado_defesa t hed
  · exact pec_vedada_em_estado_sitio t hes

/-- Art. 142, § 3º, VII: condenação de exatamente 2 anos não submete à perda de patente; 3 anos submete. -/
theorem perda_patente_exige_pena_superior_2_anos :
    oficialSubmetidoPerdaPatenteArt142P3VII true 2 = false ∧
    oficialSubmetidoPerdaPatenteArt142P3VII true 3 = true :=
  ⟨rfl, rfl⟩

/-- Art. 144, III (EC 142/2026): Polícia Ferroviária Federal foi revogada (não vigente) e repasses FNSP/FUNPEN são de 50%. -/
theorem ec142_revogacao_pff_e_repasses_50_por_cento :
    vigenciaArt144IncisoIII_PFF.vigente = false ∧
    percentualRepasseObrigatorioFNSPArt144P12 = 50 ∧
    percentualRepasseObrigatorioFUNPENArt144P12 = 50 :=
  ⟨rfl, rfl, rfl⟩

end Constituicao1988.TituloV
