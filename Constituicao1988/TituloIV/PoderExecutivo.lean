-- @cf88: id=titulo-4-arts-76-a-91-poder-executivo art=arts-76-91 status=formalizado ec=EC-142 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
import Constituicao1988.Nucleo.Estrutura
import Constituicao1988.TituloII.NacionalidadeEDireitosPoliticos
import Constituicao1988.TituloIV.PoderLegislativoETCU

/-!
# Título IV, Capítulo II — Do Poder Executivo (Arts. 76 a 91)

Formalização conferida contra `fontes/camara-cf88-atualizada-2026-12-09-ec142.html`:
- **Arts. 76–83 (EC 16/1997 e EC 111/2021):** eleição presidencial em dois turnos (maioria absoluta
  dos votos válidos no 1º turno; desempate pelo mais idoso), posse no Congresso Nacional (vacância
  após 10 dias salvo força maior), linha sucessória constitucional (Vice → Pres. CD → Pres. SF →
  Pres. STF), dupla vacância (eleição direta em 90 dias nos 2 primeiros anos; indireta pelo CN em
  30 dias nos 2 últimos anos — mandato-tampão), mandato de 4 anos iniciando em **5 de janeiro**
  (EC 111/2021) e licença do Congresso para ausência do País > 15 dias;
- **Art. 84 (EC 23/1999, EC 32/2001, EC 109/2021, EC 142/2026):** 29 incisos de competências
  privativas do Presidente da República (incluindo decreto autônomo do VI, estado de calamidade
  nacional do XXVIII e Política Nacional de Inteligência do XXIX pela EC 142/2026) e delegação
  restrita aos incisos VI, XII e XXV (1ª parte) no parágrafo único;
- **Arts. 85–86:** 7 bens tutelados nos crimes de responsabilidade, juízo de admissibilidade de 2/3
  na Câmara, julgamento pelo STF (crime comum) ou Senado (crime de responsabilidade), suspensão das
  funções por até 180 dias e cláusulas de imunidade formal (§§ 3º e 4º);
- **Arts. 87–88 (EC 32/2001):** requisitos dos Ministros de Estado (> 21 anos, brasileiro, direitos
  políticos — sendo Ministro da Defesa privativo de nato pelo Art. 12, § 3º, VII);
- **Arts. 89–91 (EC 23/1999):** Conselho da República (6 cidadãos natos > 35 anos, mandato 3 anos
  sem recondução) e Conselho de Defesa Nacional (membros natos incluindo os 3 Comandantes das Forças).
-/

namespace Constituicao1988.TituloIV

open Constituicao1988.TituloII
open Constituicao1988.TituloIII

-- === Arts. 77 a 83: Eleição, Posse, Sucessão e Dupla Vacância ===

def mandatoPresidenteAnosArt82 : Nat := 4
def diaPossePresidenteJaneiroEC111 : Nat := 5
def prazoVacanciaNaoPosseDiasArt78PU : Nat := 10
def prazoMaximoAusenciaPaisSemLicencaDiasArt83 : Nat := 15

/-- Art. 77, § 2º: vence no 1º turno quem obtiver maioria absoluta dos votos válidos. -/
def eleitoNoPrimeiroTurnoArt77P2 (votosCandidato votosValidos : Nat) : Prop :=
  votosValidos > 0 ∧ votosCandidato ≤ votosValidos ∧ 2 * votosCandidato > votosValidos

/-- Linha sucessória constitucional do Presidente da República (Arts. 79 e 80). -/
inductive OrdemSucessoriaPresidencia where
  | vicePresidenteRepublica -- Art. 79 (substitui e sucede)
  | presidenteCamara        -- Art. 80 (1º substituto eventual)
  | presidenteSenado        -- Art. 80 (2º substituto eventual)
  | presidenteSTF           -- Art. 80 (3º substituto eventual)
  deriving Repr, DecidableEq

def linhaSucessoriaArt79_80 : List OrdemSucessoriaPresidencia :=
  [.vicePresidenteRepublica, .presidenteCamara, .presidenteSenado, .presidenteSTF]

/-- Todos os cargos da linha sucessória exigem nacionalidade brasileira nata (Art. 12, § 3º, I–IV). -/
def cargoLinhaSucessoriaParaArt12P3 : OrdemSucessoriaPresidencia → CargoPrivativoBrasileiroNatoArt12P3
  | .vicePresidenteRepublica => .presidenteEVicePresidenteRepublica
  | .presidenteCamara        => .presidenteCamaraDeputados
  | .presidenteSenado        => .presidenteSenadoFederal
  | .presidenteSTF           => .ministroSTF

/-- Modalidade e prazo de eleição em caso de dupla vacância (Art. 81, caput e §§ 1º–2º). -/
inductive EleicaoDuplaVacanciaArt81 where
  | diretaEm90Dias      -- nos 2 primeiros anos do mandato
  | indiretaCNEm30Dias  -- nos 2 últimos anos do mandato (§ 1º)
  deriving Repr, DecidableEq

def regraDuplaVacanciaArt81 (nosDoisUltimosAnos : Bool) : EleicaoDuplaVacanciaArt81 :=
  if nosDoisUltimosAnos then .indiretaCNEm30Dias else .diretaEm90Dias

def prazoDiasDuplaVacanciaArt81 : EleicaoDuplaVacanciaArt81 → Nat
  | .diretaEm90Dias     => 90
  | .indiretaCNEm30Dias => 30

/-- Art. 83: ausência do País > 15 dias sem licença do Congresso acarreta perda do cargo. -/
def ausenciaExigeLicencaCongressoArt83 (diasAusencia : Nat) : Bool :=
  decide (diasAusencia > prazoMaximoAusenciaPaisSemLicencaDiasArt83)

-- === Art. 84: Atribuições e Delegação ===

/-- Delegação presidencial permitida somente para VI, XII e XXV (1ª parte) no Art. 84, parágrafo único. -/
inductive AtribuicaoDelegavelArt84PU where
  | decretoAutonomoIncisoVI
  | indultoEComutacaoIncisoXII
  | provimentoCargosPublicosIncisoXXVPrimeiraParte
  deriving Repr, DecidableEq

inductive DestinatarioDelegacaoArt84PU where
  | ministroDeEstado
  | procuradorGeralRepublica
  | advogadoGeralUniao
  deriving Repr, DecidableEq

def totalIncisosArt84_EC142 : Nat := 29

-- === Arts. 85 e 86: Crimes de Responsabilidade e Impeachment ===

inductive BemTuteladoCrimeRespArt85 where
  | existenciaDaUniao                                   -- I
  | livreExercicioPoderesMP                             -- II
  | exercicioDireitosPoliticosIndividuaisSociais        -- III
  | segurancaInternaPais                                -- IV
  | probidadeAdministracao                              -- V
  | leiOrcamentaria                                     -- VI
  | cumprimentoLeisEDecisoesJudiciais                   -- VII
  deriving Repr, DecidableEq

def todosBensArt85 : List BemTuteladoCrimeRespArt85 :=
  [ .existenciaDaUniao, .livreExercicioPoderesMP
  , .exercicioDireitosPoliticosIndividuaisSociais, .segurancaInternaPais
  , .probidadeAdministracao, .leiOrcamentaria, .cumprimentoLeisEDecisoesJudiciais ]

inductive TipoInfracaoPresidenteArt86 where
  | infracaoPenalComum
  | crimeDeResponsabilidade
  deriving Repr, DecidableEq

inductive ForoJulgamentoPresidenteArt86 where
  | supremoTribunalFederal
  | senadoFederal
  deriving Repr, DecidableEq

def foroJulgamentoPresidenteArt86 : TipoInfracaoPresidenteArt86 → ForoJulgamentoPresidenteArt86
  | .infracaoPenalComum      => .supremoTribunalFederal
  | .crimeDeResponsabilidade => .senadoFederal

def prazoMaximoSuspensaoPresidenteDiasArt86P2 : Nat := 180

/-- Art. 86, § 2º: decorridos 180 dias sem conclusão do julgamento, cessa o afastamento. -/
def presidentePermaneceAfastadoArt86P2 (diasAfastado : Nat) : Bool :=
  decide (diasAfastado ≤ prazoMaximoSuspensaoPresidenteDiasArt86P2)

-- === Arts. 87 a 91: Ministros de Estado e Conselhos ===

/-- Art. 87 + Art. 12, § 3º, VII: Ministro de Estado exige > 21 anos; se da Defesa, exige brasileiro nato. -/
def podeSerMinistroEstadoArt87
    (nac : StatusNacionalidadeArt12) (idade : Nat) (direitosPoliticos : Bool) (ministroDefesa : Bool) : Bool :=
  let nacOk := match nac with
    | .estrangeiro            => false
    | .brasileiroNaturalizado => !ministroDefesa
    | .brasileiroNato         => true
  nacOk && decide (idade > 21) && direitosPoliticos

/-- Art. 89, VII: 6 cidadãos natos > 35 anos no Conselho da República (2 PR + 2 SF + 2 CD). -/
def cidadaosConselhoRepublicaArt89VII : Nat := 6
def mandatoCidadaoConselhoRepublicaAnosArt89VII : Nat := 3

-- === Teoremas verificados (Arts. 76 a 91) ===

theorem linhaSucessoria_contagem : linhaSucessoriaArt79_80.length = 4 := rfl
theorem todosBensArt85_contagem : todosBensArt85.length = 7 := rfl

/--
Ligação inter-títulos (Arts. 79–80 ↔ Art. 12, § 3º):
todos os quatro cargos da linha sucessória presidencial pertencem ao rol privativo de brasileiro nato.
-/
theorem toda_linha_sucessoria_exige_brasileiro_nato (c : OrdemSucessoriaPresidencia) :
    cargoLinhaSucessoriaParaArt12P3 c ∈ todosCargosPrivativosNato := by
  cases c <;> simp [cargoLinhaSucessoriaParaArt12P3, todosCargosPrivativosNato]

/-- Art. 81: dupla vacância nos 2 últimos anos dispara eleição indireta em 30 dias; antes, direta em 90 dias. -/
theorem dupla_vacancia_prazos_art81 :
    prazoDiasDuplaVacanciaArt81 (regraDuplaVacanciaArt81 false) = 90 ∧
    prazoDiasDuplaVacanciaArt81 (regraDuplaVacanciaArt81 true) = 30 :=
  ⟨rfl, rfl⟩

/-- Art. 86: admissibilidade pela Câmara encaminha crime comum ao STF e crime de responsabilidade ao Senado. -/
theorem bifurcacao_foro_presidente_art86 :
    foroJulgamentoPresidenteArt86 .infracaoPenalComum = .supremoTribunalFederal ∧
    foroJulgamentoPresidenteArt86 .crimeDeResponsabilidade = .senadoFederal :=
  ⟨rfl, rfl⟩

/-- Art. 86, § 2º: no 181º dia cessa o afastamento cautelar do Presidente. -/
theorem afastamento_presidente_cessa_apos_180_dias :
    presidentePermaneceAfastadoArt86P2 180 = true ∧
    presidentePermaneceAfastadoArt86P2 181 = false :=
  ⟨rfl, rfl⟩

/-- Art. 87 + Art. 12, § 3º, VII: brasileiro naturalizado pode ser Ministro comum (>21 anos), mas não da Defesa. -/
theorem naturalizado_ministro_comum_sim_defesa_nao :
    podeSerMinistroEstadoArt87 .brasileiroNaturalizado 30 true false = true ∧
    podeSerMinistroEstadoArt87 .brasileiroNaturalizado 30 true true = false :=
  ⟨rfl, rfl⟩

/-- Art. 82 (EC 111/2021) vs. Art. 28 (EC 111/2021): Presidente toma posse em 5/jan, Governador em 6/jan. -/
theorem ec111_posse_presidente_antes_governador :
    diaPossePresidenteJaneiroEC111 < diaPosseGovernadorJaneiroEC111 := by
  decide

end Constituicao1988.TituloIV
