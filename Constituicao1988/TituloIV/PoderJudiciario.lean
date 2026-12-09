-- @cf88: id=titulo-4-arts-92-a-126-poder-judiciario art=arts-92-126 status=formalizado ec=EC-142 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
-- @cf88: id=titulo-4-art-103-A-sumula-vinculante art=art-103-A status=formalizado ec=EC-45 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
-- @cf88: id=titulo-4-art-103-B-cnj art=art-103-B status=formalizado ec=EC-142 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
-- @cf88: id=titulo-4-art-111-A-tst art=art-111-A status=formalizado ec=EC-122 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
import Constituicao1988.Nucleo.Estrutura
import Constituicao1988.TituloII.NacionalidadeEDireitosPoliticos
import Constituicao1988.TituloIII.EntesFederados
import Constituicao1988.TituloIV.ProcessoLegislativo.Quoruns

/-!
# Título IV, Capítulo III — Do Poder Judiciário (Arts. 92 a 126, 103-A, 103-B e 111-A)

Formalização conferida contra `fontes/camara-cf88-atualizada-2026-12-09-ec142.html`:
- **Arts. 92–99 (EC 19, 22, 45, 92, 103, 130, 134):** órgãos do Judiciário (9 categorias),
  Estatuto da Magistratura (3 anos de atividade jurídica; órgão especial de 11 a 25 membros em
  tribunais > 25; eleição direta por maioria absoluta em TJs > 170 desembargadores pela EC 134/2024),
  Quinto Constitucional (Art. 94: 1/5 MP e advogados com > 10 anos), garantias (vitaliciedade em 2 anos,
  inamovibilidade, irredutibilidade) e vedações (quarentena de 3 anos), cláusula de reserva de plenário
  (Art. 97: maioria absoluta), Juizados Especiais e Justiça de Paz (Art. 98);
- **Art. 100 (EC 62/2009, EC 94/2016, EC 113/2021, EC 136/2025):** regime de precatórios,
  superpreferência (≥ 60 anos / doença grave / deficiência até 3x RPV), apresentação até **1º de fevereiro**
  e as **9 faixas escalonadas de limite sobre a RCL** (1% a 5%, § 23, EC 136/2025);
- **Arts. 101–103, 103-A e 103-B (EC 45/2004, EC 61/2009, EC 122/2022, EC 142/2026):** STF
  (11 Ministros natos, > 35 e < 70 anos), 9 legitimados à ADI/ADC, repercussão geral (rejeição por 2/3),
  Súmula Vinculante (aprovação por 2/3 = 8 de 11 Ministros) e CNJ (15 membros, mandato 2 anos + 1
  recondução, vedação da EC 142/2026 contra atos que atentem às competências do Congresso Nacional);
- **Arts. 104–105 (EC 45/2004, EC 122/2022, EC 125/2022, EC 132/2023):** STJ (mín. 33 Ministros,
  terços constitucionais, filtro de relevância do REsp rejeitável só por 2/3 e causa > 500 SM,
  conflitos federativos IBS/CBS pela EC 132/2023);
- **Arts. 106–126 e 111-A (EC 24/1999, EC 45/2004, EC 92/2016, EC 122/2022):** Justiça Federal/TRFs
  (mín. 7, > 30 e < 70 anos), Justiça do Trabalho/TST (27 Ministros, > 35 e < 70 anos; TRTs mín. 7;
  **Art. 117 registrado como revogado pela EC 24/1999**), Justiça Eleitoral (TSE mín. 7 = 3+2+2;
  TREs = 2+2+1+2; máx. 2 biênios), Justiça Militar (STM 15 = 3+4+3+5), Justiça Estadual (TJM se
  efetivo > 20.000) e varas agrárias (Art. 126).
-/

namespace Constituicao1988.TituloIV

open Constituicao1988.Nucleo
open Constituicao1988.TituloII
open Constituicao1988.TituloIII
open Constituicao1988.TituloIV.ProcessoLegislativo

-- === Arts. 92 a 99: Estrutura Geral, Garantias e Reserva de Plenário ===

/-- Os nove itens enumerados no Art. 92 (I, I-A, II, II-A, III a VII — EC 45/2004 e EC 92/2016). -/
inductive OrgaoPoderJudiciarioArt92 where
  | supremoTribunalFederal          -- I
  | conselhoNacionalJustica         -- I-A (EC 45/2004)
  | superiorTribunalJustica         -- II
  | tribunalSuperiorTrabalho        -- II-A (EC 92/2016)
  | tribunaisEJuizesFederais        -- III
  | tribunaisEJuizesTrabalho        -- IV
  | tribunaisEJuizesEleitorais      -- V
  | tribunaisEJuizesMilitares       -- VI
  | tribunaisEJuizesEstadosDFTerr   -- VII
  deriving Repr, DecidableEq

def todosOrgaosJudiciarioArt92 : List OrgaoPoderJudiciarioArt92 :=
  [ .supremoTribunalFederal, .conselhoNacionalJustica, .superiorTribunalJustica
  , .tribunalSuperiorTrabalho, .tribunaisEJuizesFederais, .tribunaisEJuizesTrabalho
  , .tribunaisEJuizesEleitorais, .tribunaisEJuizesMilitares, .tribunaisEJuizesEstadosDFTerr ]

def atividadeJuridicaMinimaIngressoAnosArt93I : Nat := 3
def anosVitaliciedadePrimeiroGrauArt95I : Nat := 2
def quarentenaAdvocaciaAnosArt95PUV : Nat := 3
def experienciaMinimaQuintoAnosArt94 : Nat := 10
def desembargadoresLimiarEleicaoDiretaArt96PU_EC134 : Nat := 170

/-- Art. 93, XI: órgão especial permitido em tribunais > 25 julgadores, composto de 11 a 25 membros. -/
def orgaoEspecialValidoArt93XI (totalTribunal membrosOrgaoEspecial : Nat) : Prop :=
  totalTribunal > 25 ∧ 11 ≤ membrosOrgaoEspecial ∧ membrosOrgaoEspecial ≤ 25

/-- Art. 97 (Cláusula de Reserva de Plenário): inconstitucionalidade exige maioria absoluta do pleno/órgão especial. -/
def declaracaoInconstitucionalidadeValidaArt97 (votosInconst totalMembrosPlenoOuOE : Nat) : Prop :=
  atingeMaioriaAbsoluta votosInconst totalMembrosPlenoOuOE

-- === Art. 100: Precatórios e Limites Escalonados da EC 136/2025 ===

/--
Limites anuais de pagamento de precatórios de Estados, DF e Municípios sobre a RCL anterior
(Art. 100, § 23, I a IX — EC 136/2025), em décimos de ponto percentual (por mil: 10 = 1,0% ... 50 = 5,0%),
em função do percentual do estoque em mora em 1º de janeiro sobre a RCL anterior (`estoquePctRCL`).
-/
def limitePrecatoriosPorMilRCLArt100P23 (estoquePctRCL : Nat) : Nat :=
  if estoquePctRCL ≤ 15 then 10      -- I:   1,0%
  else if estoquePctRCL ≤ 25 then 15 -- II:  1,5%
  else if estoquePctRCL ≤ 35 then 20 -- III: 2,0%
  else if estoquePctRCL ≤ 45 then 25 -- IV:  2,5%
  else if estoquePctRCL ≤ 55 then 30 -- V:   3,0%
  else if estoquePctRCL ≤ 65 then 35 -- VI:  3,5%
  else if estoquePctRCL ≤ 75 then 40 -- VII: 4,0%
  else if estoquePctRCL ≤ 85 then 45 -- VIII:4,5%
  else 50                            -- IX:  5,0%

/-- Art. 100, § 2º (EC 94/2016): titular alimentício ≥ 60 anos, doença grave ou deficiência tem superpreferência. -/
def temSuperpreferenciaPrecatorioArt100P2
    (naturezaAlimenticia : Bool) (idadeTitular : Nat) (doencaGrave : Bool) (pessoaDeficiencia : Bool) : Bool :=
  naturezaAlimenticia && (decide (idadeTitular ≥ 60) || doencaGrave || pessoaDeficiencia)

-- === Arts. 101–103, 103-A e 103-B: STF, Súmula Vinculante e CNJ ===

def totalMinistrosSTFArt101 : Nat := 11
def totalLegitimadosADIArt103 : Nat := 9
def totalMembrosCNJArt103B : Nat := 15
def mandatoCNJAnosArt103B : Nat := 2

/-- Art. 101 (EC 122/2022) + Art. 12, § 3º, IV: Ministro do STF exige brasileiro nato, > 35 e < 70 anos. -/
def requisitoObjetivoMinistroSTFArt101 (nac : StatusNacionalidadeArt12) (idade : Nat) : Bool :=
  decide (nac = .brasileiroNato) && decide (idade > 35) && decide (idade < 70)

/-- Art. 103-A (EC 45/2004): Súmula Vinculante exige decisão de 2/3 dos 11 Ministros do STF. -/
def sumulaVinculanteAprovadaArt103A (votosFavoraveis : Nat) : Prop :=
  atingeDoisTerco votosFavoraveis totalMinistrosSTFArt101

/-- Art. 103-B, § 4º, I (EC 142/2026): vedado ao CNJ adotar medidas contra competências do Congresso. -/
def atoCNJRespeitaCompetenciaCongressoEC142 (atentaContraCongresso : Bool) : Bool :=
  !atentaContraCongresso

-- === Arts. 104–126 e 111-A: STJ, Justiça Federal, Trabalho, Eleitoral, Militar e Estadual ===

def minimoMinistrosSTJArt104 : Nat := 33
def minimoJuizesTRFArt107 : Nat := 7
def totalMinistrosTSTArt111A : Nat := 27
def minimoJuizesTRTArt115 : Nat := 7
def minimoMembrosTSEArt119 : Nat := 7
def totalMembrosTREArt120 : Nat := 7
def totalMinistrosSTMArt123 : Nat := 15
def efetivoMinimoTJMArt125P3 : Nat := 20000
def valorCausaRelevanciaSTJSalariosMinimosArt105P3III : Nat := 500

/-- Faixa etária unificada pela EC 122/2022 para Ministros de Tribunais Superiores (> 35 e < 70 anos). -/
def idadeTribunalSuperiorEC122 (idade : Nat) : Bool :=
  decide (idade > 35) && decide (idade < 70)

/-- Faixa etária unificada pela EC 122/2022 para juízes de TRF e TRT (> 30 e < 70 anos). -/
def idadeTribunalRegionalEC122 (idade : Nat) : Bool :=
  decide (idade > 30) && decide (idade < 70)

/-- Art. 105, § 2º (EC 125/2022): não conhecimento do REsp por ausência de relevância exige 2/3 do órgão. -/
def respRejeitadoPorFaltaRelevanciaArt105P2 (votosRejeicao totalMembrosOrgao : Nat) : Prop :=
  atingeDoisTerco votosRejeicao totalMembrosOrgao

/-- Art. 117: expressamente revogado pela Emenda Constitucional nº 24, de 1999. -/
def vigenciaArt117 : EstadoVigencia :=
  .revogadaPor { numero := 24, ano := 1999 }

/-- Art. 125, § 3º (EC 45/2004): criação de Tribunal de Justiça Militar estadual exige efetivo > 20.000. -/
def estadoPodeCriarTJMArt125P3 (efetivoMilitarEstadual : Nat) : Bool :=
  decide (efetivoMilitarEstadual > efetivoMinimoTJMArt125P3)

-- === Teoremas verificados do Poder Judiciário (Arts. 92–126) ===

theorem todosOrgaosJudiciarioArt92_contagem : todosOrgaosJudiciarioArt92.length = 9 := rfl

private theorem ite_preserva_jud (P : Nat → Prop) {c : Prop} [Decidable c] {a b : Nat}
    (ha : P a) (hb : P b) : P (if c then a else b) := by
  split <;> assumption

/-- Art. 100, § 23 (EC 136/2025): o limite escalonado de precatórios está sempre entre 1,0% e 5,0% da RCL. -/
theorem precatorios_ec136_limites_1_a_5_por_cento (estoque : Nat) :
    10 ≤ limitePrecatoriosPorMilRCLArt100P23 estoque ∧
    limitePrecatoriosPorMilRCLArt100P23 estoque ≤ 50 := by
  change (fun v => 10 ≤ v ∧ v ≤ 50) (limitePrecatoriosPorMilRCLArt100P23 estoque)
  unfold limitePrecatoriosPorMilRCLArt100P23
  repeat (first
    | exact ⟨by omega, by omega⟩
    | apply ite_preserva_jud (fun v => 10 ≤ v ∧ v ≤ 50))

/-- Art. 103-A: nos 11 Ministros do STF, Súmula Vinculante exige no mínimo 8 votos (7 é insuficiente). -/
theorem sumula_vinculante_exige_8_de_11_ministros :
    sumulaVinculanteAprovadaArt103A 8 ∧ ¬ sumulaVinculanteAprovadaArt103A 7 := by
  constructor
  · exact ⟨by decide, by decide, by decide⟩
  · intro ⟨_, _, h⟩; unfold totalMinistrosSTFArt101 at h; omega

/-- Composição aritmética exata do CNJ (Art. 103-B), TSE (Art. 119), TRE (Art. 120) e STM (Art. 123). -/
theorem composicoes_cortes_e_cnj_exatas :
    (1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 2 + 2 = totalMembrosCNJArt103B) ∧
    (3 + 2 + 2 = minimoMembrosTSEArt119) ∧
    (2 + 2 + 1 + 2 = totalMembrosTREArt120) ∧
    (3 + 4 + 3 + 5 = totalMinistrosSTMArt123) :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Art. 117 foi revogado pela EC 24/1999 e não está vigente. -/
theorem art117_revogado_nao_vigente : vigenciaArt117.vigente = false := rfl

/-- Art. 101 + Art. 12 § 3º IV (EC 122/2022): brasileiro naturalizado não pode ser Ministro do STF. -/
theorem naturalizado_nao_pode_ser_ministro_stf (idade : Nat) :
    requisitoObjetivoMinistroSTFArt101 .brasileiroNaturalizado idade = false := rfl

/-- Art. 125, § 3º: Estado com 20.000 militares não pode criar TJM; com 20.001 pode. -/
theorem tjm_limiar_20000_art125P3 :
    estadoPodeCriarTJMArt125P3 20000 = false ∧ estadoPodeCriarTJMArt125P3 20001 = true :=
  ⟨rfl, rfl⟩

end Constituicao1988.TituloIV
