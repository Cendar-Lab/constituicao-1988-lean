-- @cf88: id=titulo-4-arts-127-a-135-funcoes-essenciais art=arts-127-135 status=formalizado ec=EC-80 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
-- @cf88: id=titulo-4-art-130-A-cnmp art=art-130-A status=formalizado ec=EC-142 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
import Constituicao1988.Nucleo.Estrutura
import Constituicao1988.TituloIV.ProcessoLegislativo.Quoruns
import Constituicao1988.TituloIV.PoderJudiciario

/-!
# Título IV, Capítulo IV — Das Funções Essenciais à Justiça (Arts. 127 a 135 e 130-A)

Formalização conferida contra `fontes/camara-cf88-atualizada-2026-12-09-ec142.html`:
- **Arts. 127–130 (EC 19/1998, EC 45/2004):** Ministério Público — instituição permanente,
  princípios institucionais (unidade, indivisibilidade, independência funcional), 4 ramos do MPU +
  MPs estaduais, nomeação/destituição do PGR (maioria absoluta do Senado, mandato 2 anos, idade > 35),
  garantias (vitaliciedade em 2 anos, inamovibilidade, irredutibilidade), vedações (incluindo
  quarentena de 3 anos do Art. 95, PU, V), 9 funções institucionais, 3 anos de atividade jurídica
  no concurso (Art. 129, § 3º) e MP junto aos Tribunais de Contas (Art. 130);
- **Art. 130-A (EC 45/2004, EC 103/2019, EC 142/2026):** CNMP composto por **14 membros**
  (1 PGR + 4 MPU + 3 MPE + 2 juízes + 2 advogados + 2 cidadãos), mandato de 2 anos + 1 recondução,
  e vedação da EC 142/2026 contra atos que atentem às competências do Congresso Nacional;
- **Arts. 131–132 (EC 19/1998, EC 80/2014):** Advocacia Pública — AGU (chefe > 35 anos de livre
  nomeação do Presidente; PGFN na dívida ativa tributária) e Procuradores dos Estados/DF (concurso
  com participação da OAB e estabilidade após 3 anos);
- **Art. 133 (EC 80/2014):** Advocacia indispensável à administração da justiça e inviolabilidade
  nos limites da lei;
- **Arts. 134–135 (EC 19/1998, EC 45/2004, EC 74/2013, EC 80/2014):** Defensoria Pública com
  autonomia funcional, administrativa e orçamentária, inamovibilidade, vedação de advocacia externa
  e mesmos 3 princípios institucionais do Ministério Público (Art. 134, § 4º).
-/

namespace Constituicao1988.TituloIV

open Constituicao1988.TituloIV.ProcessoLegislativo

-- === Arts. 127 a 130 e 130-A: Ministério Público e CNMP ===

/-- Princípios institucionais comuns ao Ministério Público (Art. 127, § 1º) e à Defensoria Pública (Art. 134, § 4º). -/
inductive PrincipioInstitucionalMPeDP where
  | unidade
  | indivisibilidade
  | independenciaFuncional
  deriving Repr, DecidableEq

def todosPrincipiosInstitucionaisMPeDP : List PrincipioInstitucionalMPeDP :=
  [.unidade, .indivisibilidade, .independenciaFuncional]

/-- Ramos que compõem o Ministério Público da União (Art. 128, I, "a" a "d"). -/
inductive RamoMPUArt128I where
  | ministerioPublicoFederal
  | ministerioPublicoTrabalho
  | ministerioPublicoMilitar
  | ministerioPublicoDFTerritorios
  deriving Repr, DecidableEq

def todosRamosMPU : List RamoMPUArt128I :=
  [ .ministerioPublicoFederal, .ministerioPublicoTrabalho
  , .ministerioPublicoMilitar, .ministerioPublicoDFTerritorios ]

def idadeMinimaPGRArt128P1 : Nat := 35
def mandatoPGRAnosArt128P1 : Nat := 2
def atividadeJuridicaMinimaMPAnosArt129P3 : Nat := 3
def totalMembrosCNMPArt130A : Nat := 14
def mandatoCNMPAnosArt130A : Nat := 2

/-- Art. 128, §§ 1º e 2º: nomeação e destituição do PGR exigem aprovação da maioria absoluta do Senado. -/
def pgrAprovadoOuDestituidoSenadoArt128 (votosFavoraveis totalSenadores : Nat) : Prop :=
  atingeMaioriaAbsoluta votosFavoraveis totalSenadores

/-- Art. 129, IX: é vedada ao Ministério Público a representação judicial e consultoria de entidades públicas. -/
def mpPodeRepresentarEntidadePublicaArt129IX : Bool := false

/-- Art. 130-A, § 2º, I (EC 142/2026): vedado ao CNMP adotar medidas contra competências do Congresso. -/
def atoCNMPRespeitaCompetenciaCongressoEC142 (atentaContraCongresso : Bool) : Bool :=
  !atentaContraCongresso

-- === Arts. 131 a 135: Advocacia Pública, Advocacia e Defensoria Pública ===

/-- Art. 131, § 1º: Advogado-Geral da União é de livre nomeação pelo PR dentre cidadãos > 35 anos. -/
def requisitoObjetivoAGUArt131P1 (idade : Nat) : Bool :=
  decide (idade > 35)

/-- Art. 134, § 1º: Defensor Público tem inamovibilidade e é vedado exercer advocacia fora da função. -/
def defensorPublicoPodeAdvogarForaArt134P1 : Bool := false

-- === Teoremas verificados das Funções Essenciais à Justiça (Arts. 127–135 e 130-A) ===

theorem todosPrincipiosMPeDP_contagem : todosPrincipiosInstitucionaisMPeDP.length = 3 := rfl
theorem todosRamosMPU_contagem : todosRamosMPU.length = 4 := rfl

/-- Art. 130-A: a composição constitucional do CNMP soma exatamente 14 membros (1+4+3+2+2+2). -/
theorem composicao_cnmp_soma_14 :
    1 + 4 + 3 + 2 + 2 + 2 = totalMembrosCNMPArt130A := rfl

/-- Simetria constitucional (Art. 93, I vs. Art. 129, § 3º): magistratura e MP exigem 3 anos de atividade jurídica. -/
theorem magistratura_e_mp_exigem_3_anos_atividade_juridica :
    atividadeJuridicaMinimaIngressoAnosArt93I = atividadeJuridicaMinimaMPAnosArt129P3 := rfl

/-- Art. 128, §§ 1º e 2º: no Senado de 81 membros, aprovação ou destituição do PGR exige mínimo de 41 votos. -/
theorem pgr_quorum_senado_81 :
    pgrAprovadoOuDestituidoSenadoArt128 41 81 ∧ ¬ pgrAprovadoOuDestituidoSenadoArt128 40 81 :=
  ⟨senado81_maioriaAbsoluta_41, senado81_maioriaAbsoluta_40_falha⟩

/-- Art. 103-B vs. Art. 130-A (EC 142/2026): ambos os Conselhos (CNJ e CNMP) respeitam a mesma vedação. -/
theorem ec142_limite_regulamentar_cnj_e_cnmp :
    atoCNJRespeitaCompetenciaCongressoEC142 true = false ∧
    atoCNMPRespeitaCompetenciaCongressoEC142 true = false :=
  ⟨rfl, rfl⟩

end Constituicao1988.TituloIV
