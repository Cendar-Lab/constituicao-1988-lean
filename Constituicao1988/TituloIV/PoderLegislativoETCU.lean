-- @cf88: id=titulo-4-arts-44-a-58-poder-legislativo art=arts-44-58 status=formalizado ec=EC-142 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
-- @cf88: id=titulo-4-arts-70-a-75-fiscalizacao-tcu art=arts-70-75 status=formalizado ec=EC-139 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
import Constituicao1988.Nucleo.Estrutura
import Constituicao1988.TituloIII.EntesFederados
import Constituicao1988.TituloIV.ProcessoLegislativo.Quoruns

/-!
# Título IV, Capítulo I — Do Poder Legislativo e do TCU (Arts. 44–58 e Arts. 70–75)

Formalização conferida contra `fontes/camara-cf88-atualizada-2026-12-09-ec142.html`
(complementando a Seção VIII, Arts. 59–69, já formalizada na Onda 2):
- **Arts. 44–47:** Congresso Nacional bicameral, legislatura de 4 anos, Câmara dos Deputados
  (piso de 8 e teto de 70 por UF; 4 por Território), Senado Federal (3 por UF, mandato 8 anos,
  renovação alternada de 1/3 e 2/3, 2 suplentes) e quórum geral do Art. 47;
- **Arts. 48–52 (EC 19, 23, 32, 41, 42, 45, 69, 109, 132, 142):** atribuições do Congresso,
  competências exclusivas (incluindo sustação de atos normativos do CNJ/CNMP e controle da atividade
  de inteligência pela EC 142/2026), convocação incluindo Presidente do Comitê Gestor do IBS (EC 132),
  autorização de processo contra o Presidente por 2/3 na Câmara (Art. 51, I) e julgamento pelo Senado
  por 2/3 com inabilitação por 8 anos (Art. 52, parágrafo único);
- **Arts. 53–58 (EC 35/2001, EC 50/2006, EC 76/2013):** imunidades parlamentares (prisão apenas em
  flagrante de crime inafiançável, remessa em 24h), perda de mandato (maioria absoluta na Casa nos
  incisos I, II e VI — EC 76/2013), licença > 120 dias e vaga > 15 meses sem suplente, sessões
  legislativas (2/fev–17/jul e 1º/ago–22/dez, LDO impede recesso), CPI por 1/3 de membros e recurso
  de 1/10 contra poder terminativo de comissão;
- **Arts. 70–75 (EC 19/1998, EC 20/1998, EC 122/2022, EC 139/2026):** controle externo e TCU
  (9 Ministros = 3 pelo PR + 6 pelo CN; idade > 35 e < 70 anos pela EC 122/2022; parecer prévio
  em 60 dias; sustação de contratos pelo CN em 90 dias; Tribunais de Contas estaduais com 7
  conselheiros e vedação de extinção/criação de TCM/CCM pela EC 139/2026).
-/

namespace Constituicao1988.TituloIV

open Constituicao1988.TituloIII
open Constituicao1988.TituloIV.ProcessoLegislativo

-- === Arts. 44 a 47: Estrutura do Congresso Nacional ===

def duracaoLegislaturaAnosArt44 : Nat := 4
def minimoDeputadosPorUFArt45P1 : Nat := 8
def maximoDeputadosPorUFArt45P1 : Nat := 70
def deputadosPorTerritorioArt45P2 : Nat := 4
def senadoresPorUFArt46P1 : Nat := 3
def mandatoSenadorAnosArt46P1 : Nat := 8
def suplentesPorSenadorArt46P3 : Nat := 2

/-- Art. 45, § 1º: cada Estado e o DF têm no mínimo 8 e no máximo 70 Deputados Federais. -/
def bancadaFederalValidaArt45P1 (depUF : Nat) : Prop :=
  minimoDeputadosPorUFArt45P1 ≤ depUF ∧ depUF ≤ maximoDeputadosPorUFArt45P1

/-- Art. 46, § 1º: total de Senadores dado o número de Estados + DF (`3 * numUFs`). -/
def totalSenadoresArt46 (numUFs : Nat) : Nat :=
  senadoresPorUFArt46P1 * numUFs

/--
Art. 47: "as deliberações de cada Casa e de suas comissões serão tomadas por maioria dos votos,
presente a maioria absoluta de seus membros".

Leitura adotada: a presença é a da maioria absoluta dos membros; a maioria é a dos votos favoráveis
sobre os contrários, e não a dos presentes. A abstenção (e o voto em branco) conta para a presença e
não para a maioria; o empate não aprova. A soma de favoráveis e contrários não passa dos presentes.
A ressalva "salvo disposição constitucional em contrário" fica fora desta definição, que também não
exige que os presentes caibam no total de membros.

Dispositivos: `art47_cpt`.
-/
def deliberacaoOrdinariaValidaArt47
    (votosFavoraveis votosContrarios presentes totalMembros : Nat) : Prop :=
  presencaMinimaArt47 presentes totalMembros ∧
  votosContrarios < votosFavoraveis ∧
  votosFavoraveis + votosContrarios ≤ presentes

-- === Arts. 49 a 52: Competências Exclusivas/Privativas e Impeachment ===

def prazoRespostaPedidoInfoDiasArt50P2 : Nat := 30
def prazoTomadaContasPRDiasArt51II : Nat := 60
def inabilitacaoFuncaoPublicaAnosArt52PU : Nat := 8

/-- Art. 51, I: autorização da Câmara para instauração de processo contra PR/Vice/Ministros exige 2/3. -/
def camaraAutorizaProcessoPRArt51I (votosFavoraveis totalDeputados : Nat) : Prop :=
  atingeDoisTerco votosFavoraveis totalDeputados

/-- Art. 52, parágrafo único: condenação no Senado exige 2/3 (presidido pelo Presidente do STF). -/
def senadoCondenaCrimeRespArt52PU (votosCondenacao totalSenadores : Nat) : Prop :=
  atingeDoisTerco votosCondenacao totalSenadores

-- === Arts. 53 a 58: Imunidades, Mandato, Reuniões e CPI ===

/-- Art. 53, § 2º (EC 35/2001): parlamentar só pode ser preso em flagrante de crime inafiançável. -/
def prisaoParlamentarPermitidaArt53P2 (flagrante : Bool) (crimeInafiancavel : Bool) : Bool :=
  flagrante && crimeInafiancavel

def prazoRemessaAutosPrisaoHorasArt53P2 : Nat := 24
def prazoApreciacaoSustacaoDiasArt53P4 : Nat := 45

/-- Art. 55, §§ 2º e 3º (EC 76/2013): quem decide a perda de mandato conforme o inciso do Art. 55. -/
inductive HipotesePerdaMandatoArt55 where
  | infracaoProibicoesArt54          -- I   (Plenário por maioria absoluta)
  | quebraDecoroParlamentar          -- II  (Plenário por maioria absoluta)
  | faltasTercaParteSessoes          -- III (Mesa declara)
  | perdaOuSuspensaoDireitosPoliticos -- IV  (Mesa declara)
  | decretacaoJusticaEleitoral       -- V   (Mesa declara)
  | condenacaoCriminalTransitada     -- VI  (Plenário por maioria absoluta)
  deriving Repr, DecidableEq

inductive OrgaoDecisaoPerdaMandatoArt55 where
  | plenarioCasaMaioriaAbsoluta
  | mesaCasaDeclaratoria
  deriving Repr, DecidableEq

def orgaoPerdaMandatoArt55 : HipotesePerdaMandatoArt55 → OrgaoDecisaoPerdaMandatoArt55
  | .infracaoProibicoesArt54           => .plenarioCasaMaioriaAbsoluta
  | .quebraDecoroParlamentar           => .plenarioCasaMaioriaAbsoluta
  | .condenacaoCriminalTransitada      => .plenarioCasaMaioriaAbsoluta
  | .faltasTercaParteSessoes           => .mesaCasaDeclaratoria
  | .perdaOuSuspensaoDireitosPoliticos => .mesaCasaDeclaratoria
  | .decretacaoJusticaEleitoral        => .mesaCasaDeclaratoria

/-- Art. 56, § 2º: vaga sem suplente só gera eleição se faltarem mais de 15 meses para o término do mandato. -/
def vagaSemSuplenteExigeEleicaoArt56P2 (mesesRestantes : Nat) : Bool :=
  decide (mesesRestantes > 15)

/-- Art. 57, § 2º: a sessão legislativa não pode ser interrompida sem aprovação da LDO. -/
def podeInterromperSessaoLegislativaArt57P2 (ldoAprovada : Bool) : Bool :=
  ldoAprovada

/-- Art. 58, § 2º, I: recurso de 1/10 dos membros afasta caráter terminativo de comissão. -/
def recursoComissaoValidoArt58P2I (assinaturas totalMembros : Nat) : Prop :=
  totalMembros > 0 ∧ assinaturas ≤ totalMembros ∧ 10 * assinaturas ≥ totalMembros

/-- Art. 58, § 3º: criação de CPI exige 1/3 dos membros, fato determinado e prazo certo. -/
structure RequerimentoCPIArt58P3 where
  assinaturas : Nat
  totalMembros : Nat
  fatoDeterminado : Bool
  prazoCerto : Bool
  deriving Repr, DecidableEq

def cpiValidaArt58P3 (r : RequerimentoCPIArt58P3) : Prop :=
  atingeUmTerco r.assinaturas r.totalMembros ∧
  r.fatoDeterminado = true ∧
  r.prazoCerto = true

-- === Arts. 70 a 75: Fiscalização e Tribunal de Contas da União ===

def totalMinistrosTCUArt73 : Nat := 9
def ministrosTCUIndicadosPRArt73 : Nat := 3
def ministrosTCUIndicadosCNArt73 : Nat := 6
def conselheirosTCEArt75PU : Nat := 7
def prazoParecerContasPRDiasArt71I : Nat := 60
def prazoSustacaoContratoDiasArt71P2 : Nat := 90

/-- Art. 73, § 1º, I e IV (EC 122/2022): > 35 e < 70 anos, e > 10 anos de exercício profissional. -/
def requisitoObjetivoMinistroTCUArt73 (idade anosExperiencia : Nat) : Bool :=
  decide (idade > 35) && decide (idade < 70) && decide (anosExperiencia > 10)

/-- Art. 75, caput (EC 139/2026): Tribunais de Contas são instituições permanentes e essenciais. -/
def tribunalContasInstituicaoPermanenteArt75_EC139 : Bool := true

-- === Teoremas verificados (Arts. 44–58 e 70–75) ===

/-- Art. 46: com 27 unidades federadas (26 Estados + DF), o Senado compõe-se de 81 Senadores. -/
theorem senado_27_ufs_igual_81 : totalSenadoresArt46 27 = 81 := rfl

/--
Conexão Art. 45, § 1º ↔ Art. 27 (Onda 3):
respeitados os limites de 8 a 70 deputados federais por Estado, toda Assembleia Legislativa
tem entre 24 e 94 Deputados Estaduais.
-/
theorem bancada_federal_valida_limita_assembleia_estadual {f : Nat}
    (h : bancadaFederalValidaArt45P1 f) :
    24 ≤ numeroDeputadosEstaduaisArt27 f ∧ numeroDeputadosEstaduaisArt27 f ≤ 94 := by
  rcases h with ⟨hmin, hmax⟩
  unfold minimoDeputadosPorUFArt45P1 at hmin
  unfold maximoDeputadosPorUFArt45P1 at hmax
  unfold numeroDeputadosEstaduaisArt27
  split <;> omega

/-- Art. 47: na Câmara (513), com 300 presentes, 140 a favor e 120 contra aprovam, ainda que 140 não
seja a maioria dos presentes.

Dispositivos: `art47_cpt`. -/
theorem art47_abstencoes_nao_contam_contra :
    deliberacaoOrdinariaValidaArt47 140 120 300 513 :=
  ⟨⟨by omega, by omega⟩, by omega, by omega⟩

/-- Art. 47: empate não aprova, quaisquer que sejam a presença e o tamanho da Casa.

Dispositivos: `art47_cpt`. -/
theorem art47_empate_nao_aprova (votos presentes totalMembros : Nat) :
    ¬ deliberacaoOrdinariaValidaArt47 votos votos presentes totalMembros := by
  intro ⟨_, h, _⟩; omega

/-- Art. 47: sem a presença da maioria absoluta dos membros, nada é aprovado.

Dispositivos: `art47_cpt`. -/
theorem art47_sem_presenca_nada_aprova {presentes totalMembros : Nat}
    (h : ¬ presencaMinimaArt47 presentes totalMembros) (votosFavoraveis votosContrarios : Nat) :
    ¬ deliberacaoOrdinariaValidaArt47 votosFavoraveis votosContrarios presentes totalMembros :=
  fun hv => h hv.1

/-- Art. 47: com a presença exigida, quem tem a maioria dos presentes também tem a maioria dos votos,
desde que os contrários caibam no restante dos presentes.

Dispositivos: `art47_cpt`. -/
theorem art47_maioria_dos_presentes_continua_aprovando
    {votosFavoraveis votosContrarios presentes totalMembros : Nat}
    (hp : presencaMinimaArt47 presentes totalMembros)
    (hm : atingeMaioriaSimples votosFavoraveis presentes)
    (hc : votosFavoraveis + votosContrarios ≤ presentes) :
    deliberacaoOrdinariaValidaArt47 votosFavoraveis votosContrarios presentes totalMembros := by
  rcases hm with ⟨_, _, h⟩
  exact ⟨hp, by omega, hc⟩

/-- Art. 51, I e Art. 52, PU: na composição 513/81, exige-se 342 deputados e 54 senadores (2/3). -/
theorem quoruns_impeachment_513_81 :
    camaraAutorizaProcessoPRArt51I 342 513 ∧
    ¬ camaraAutorizaProcessoPRArt51I 341 513 ∧
    senadoCondenaCrimeRespArt52PU 54 81 ∧
    ¬ senadoCondenaCrimeRespArt52PU 53 81 := by
  refine ⟨⟨by omega, by omega, by omega⟩, ?_, ⟨by omega, by omega, by omega⟩, ?_⟩
  · intro ⟨_, _, h⟩; omega
  · intro ⟨_, _, h⟩; omega

/-- Art. 53, § 2º: sem flagrante OU em crime afiançável, prisão de parlamentar é vedada. -/
theorem prisao_parlamentar_exige_flagrante_e_inafiancavel :
    prisaoParlamentarPermitidaArt53P2 false true = false ∧
    prisaoParlamentarPermitidaArt53P2 true false = false ∧
    prisaoParlamentarPermitidaArt53P2 true true = true :=
  ⟨rfl, rfl, rfl⟩

/-- Art. 73: composição do TCU soma exatamente 9 Ministros (1/3 = 3 pelo PR + 2/3 = 6 pelo CN). -/
theorem composicao_tcu_soma_9 :
    ministrosTCUIndicadosPRArt73 + ministrosTCUIndicadosCNArt73 = totalMinistrosTCUArt73 ∧
    3 * ministrosTCUIndicadosPRArt73 = totalMinistrosTCUArt73 ∧
    3 * ministrosTCUIndicadosCNArt73 = 2 * totalMinistrosTCUArt73 :=
  ⟨rfl, rfl, rfl⟩

/-- Art. 73, § 1º (EC 122/2022): candidato com 69 anos e 11 anos de prática atende; com 70 anos não. -/
theorem tcu_ec122_idade_limite :
    requisitoObjetivoMinistroTCUArt73 69 11 = true ∧
    requisitoObjetivoMinistroTCUArt73 70 20 = false ∧
    requisitoObjetivoMinistroTCUArt73 35 12 = false :=
  ⟨rfl, rfl, rfl⟩

end Constituicao1988.TituloIV
