-- @cf88: id=titulo-6-arts-163-a-169-financas-orcamentos art=arts-163-169 status=formalizado ec=EC-136 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
-- @cf88: id=titulo-6-art-163-A-transparencia-fiscal art=art-163-A status=formalizado ec=EC-108 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
-- @cf88: id=titulo-6-art-164-A-sustentabilidade-divida art=art-164-A status=formalizado ec=EC-109 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
-- @cf88: id=titulo-6-art-166-A-transferencias-especiais art=art-166-A status=formalizado ec=EC-105 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
-- @cf88: id=titulo-6-art-167-A-gatilho-fiscal-95 art=art-167-A status=formalizado ec=EC-109 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
-- @cf88: id=titulo-6-art-167-B-calamidade-nacional art=art-167-B status=formalizado ec=EC-109 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
-- @cf88: id=titulo-6-art-167-C-contratacoes-calamidade art=art-167-C status=formalizado ec=EC-109 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
-- @cf88: id=titulo-6-art-167-D-dispensa-limitacoes-calamidade art=art-167-D status=formalizado ec=EC-109 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
-- @cf88: id=titulo-6-art-167-E-dispensa-regra-ouro-calamidade art=art-167-E status=formalizado ec=EC-109 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
-- @cf88: id=titulo-6-art-167-F-credito-superavit-calamidade art=art-167-F status=formalizado ec=EC-109 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
-- @cf88: id=titulo-6-art-167-G-vedacoes-uniao-calamidade art=art-167-G status=formalizado ec=EC-109 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
import Constituicao1988.Nucleo.Estrutura
import Constituicao1988.TituloIV.ProcessoLegislativo.Quoruns
import Constituicao1988.TituloIV.ProcessoLegislativo.MedidasProvisorias

/-!
# Título VI, Capítulo II — Das Finanças Públicas e dos Orçamentos (Arts. 163 a 169, 163-A, 164-A, 166-A e 167-A..G)

Formalização conferida contra `fontes/camara-cf88-atualizada-2026-12-09-ec142.html`
(atualizada até EC 108/2020, EC 109/2021, EC 126/2022, EC 128/2022, EC 135/2024 e EC 136/2025):
- **Normas Gerais (Arts. 163, 163-A, 164, 164-A):** reserva de lei complementar para finanças,
  dívida sustentável (VIII) e limites de renúncias tributárias (IX — EC 135/2024); publicidade
  fiscal eletrônica (`163-A`); monopólio de emissão de moeda pelo Banco Central e **vedação de
  empréstimo ao Tesouro Nacional** (Art. 164, § 1º); condução sustentável da dívida (`164-A`);
- **Orçamentos e Emendas Impositivas (Arts. 165, 166 e 166-A):**
  - Três leis orçamentárias (PPA, LDO, LOA); três peças da LOA (fiscal, investimento, seguridade);
    relatório bimestral em 30 dias; incorporação gradual dos precatórios na meta primária a partir
    de 2027 à razão mínima de **10% ao ano** (Art. 165, §§ 18–22 — EC 136/2025);
  - **Art. 166, §§ 9º, 9º-A e 12 (EC 126/2022):** emendas individuais até **2,00% da RCL**
    (**1,55%** Deputados + **0,45%** Senadores, metade destinada à saúde), emendas de bancada até
    **1,00% da RCL**;
  - **Art. 166-A (EC 105/2019):** transferências especiais (mín. **70%** em despesas de capital;
    vedado pagamento de pessoal/encargos e serviço da dívida);
- **Vedações Orçamentárias, Regra de Ouro e Regime de Calamidade (Arts. 167 e 167-A..G):**
  - Regra de Ouro (Art. 167, III): operações de crédito ≤ despesas de capital, salvo créditos com
    finalidade precisa aprovados por maioria absoluta (dispensada em calamidade nacional pelo `167-E`);
  - Crédito extraordinário (Art. 167, § 3º): despesas imprevisíveis e urgentes (guerra, comoção
    interna ou calamidade pública) observado o Art. 62 (ligação direta com `MedidasProvisorias`);
  - Vedação de criação de encargos a entes federados sem fonte financeira (Art. 167, § 7º — EC 128/2022);
  - **Art. 167-A (EC 109/2021):** gatilhos fiscais de ajuste (> 85% facultado ao Executivo por até
    180 dias; > 95% despesas/receitas correntes em 12 meses);
  - **Arts. 167-B a 167-G (EC 109/2021):** regime fiscal extraordinário em calamidade nacional;
- **Duodécimos e Despesas com Pessoal (Arts. 168 e 169):** repasse até o **dia 20** de cada mês
  (vedada transferência a fundos — § 1º), redução de cargos em comissão em ≥ **20%** antes de
  exonerar não estáveis/estáveis e vedação de recriação de cargo extinto por **4 anos** (§ 6º).
-/

namespace Constituicao1988.TituloVI

open Constituicao1988.Nucleo
open Constituicao1988.TituloIV.ProcessoLegislativo

-- === Arts. 163 a 164-A: Finanças Públicas e Banco Central ===

/-- Art. 164, § 1º: é vedado ao Banco Central conceder empréstimos ao Tesouro Nacional. -/
def emprestimoBancoCentralPermitidoArt164P1 (destinatarioEhInstituicaoFinanceira : Bool) : Bool :=
  destinatarioEhInstituicaoFinanceira

-- === Arts. 165, 166 e 166-A: Leis Orçamentárias e Emendas Impositivas ===

inductive LeiOrcamentariaArt165 where
  | planoPlurianual         -- I (PPA)
  | diretrizesOrcamentarias -- II (LDO)
  | orcamentoAnual          -- III (LOA)
  deriving Repr, DecidableEq

def todasLeisOrcamentariasArt165 : List LeiOrcamentariaArt165 :=
  [.planoPlurianual, .diretrizesOrcamentarias, .orcamentoAnual]

inductive EsferaLOAArt165P5 where
  | orcamentoFiscal
  | orcamentoInvestimentoEstatais
  | orcamentoSeguridadeSocial
  deriving Repr, DecidableEq

def todasEsferasLOAArt165P5 : List EsferaLOAArt165P5 :=
  [.orcamentoFiscal, .orcamentoInvestimentoEstatais, .orcamentoSeguridadeSocial]

/-- Art. 165, § 21 (EC 136/2025): percentual mínimo cumulativo de precatórios na meta primária (0% em 2026; +10%/ano desde 2027, máx. 100%). -/
def percentualPrecatoriosMetaPrimariaArt165P21 (ano : Nat) : Nat :=
  if ano ≤ 2026 then 0
  else Nat.min 100 (10 * (ano - 2026))

-- Limites de emendas parlamentares em centésimos de ponto percentual da RCL (200 = 2,00%)
def limiteEmendasIndividuaisCentesimosRCLArt166P9 : Nat := 200
def cotaDeputadosEmendasIndividuaisCentesimosArt166P9A : Nat := 155
def cotaSenadoresEmendasIndividuaisCentesimosArt166P9A : Nat := 45
def minimoSaudeEmendasIndividuaisCentesimosArt166P9 : Nat := 100
def limiteEmendasBancadaCentesimosRCLArt166P12 : Nat := 100

/-- Art. 166-A, §§ 1º e 5º (EC 105/2019): transferência especial exige ≥ 70% em capital e veda pessoal/dívida. -/
def transferenciaEspecialValidaArt166A
    (despesaCapital totalTransferido : Nat)
    (usaParaPessoal : Bool) (usaParaDivida : Bool) : Prop :=
  usaParaPessoal = false ∧
  usaParaDivida = false ∧
  100 * despesaCapital ≥ 70 * totalTransferido

-- === Arts. 167 e 167-A..G: Vedações, Regra de Ouro, Gatilhos e Calamidade ===

/-- Regra de Ouro (Art. 167, III) combinada com a dispensa do Art. 167-E (calamidade pública nacional). -/
def operacaoCreditoCumpreRegraDeOuroArt167III
    (operacoesCredito despesasCapital : Nat)
    (autorizadaMaioriaAbsolutaFinalidadePrecisa : Bool)
    (calamidadePublicaNacionalArt167B : Bool) : Prop :=
  calamidadePublicaNacionalArt167B = true ∨
  operacoesCredito ≤ despesasCapital ∨
  autorizadaMaioriaAbsolutaFinalidadePrecisa = true

/-- Art. 167, § 3º: pressupostos do crédito extraordinário (ligado ao Art. 62, § 1º, I, "d"). -/
structure CreditoExtraordinarioArt167P3 where
  imprevisivel : Bool
  urgente : Bool
  deriving Repr, DecidableEq

def creditoExtraordinarioAdmissivelArt167P3 (c : CreditoExtraordinarioArt167P3) : Bool :=
  c.imprevisivel && c.urgente

/-- Faixa de acionamento dos gatilhos fiscais do Art. 167-A (EC 109/2021). -/
inductive StatusGatilhoFiscalArt167A where
  | normal                        -- ≤ 85%
  | alertaFacultativoExecutivo85  -- > 85% e ≤ 95% (§ 1º, vigência imediata até 180d)
  | ajusteFiscalCritico95         -- > 95% (caput e § 6º)
  deriving Repr, DecidableEq

def classificarGatilhoFiscalArt167A (despesaCorrente receitaCorrente : Nat) : StatusGatilhoFiscalArt167A :=
  if 100 * despesaCorrente > 95 * receitaCorrente then .ajusteFiscalCritico95
  else if 100 * despesaCorrente > 85 * receitaCorrente then .alertaFacultativoExecutivo85
  else .normal

def prazoVigenciaAtoGatilho85DiasArt167AP3II : Nat := 180

-- === Arts. 168 e 169: Duodécimos e Limites de Despesa com Pessoal ===

def diaLimiteEntregaDuodecimosArt168 : Nat := 20
def reducaoMinimaCargosComissaoPctArt169P3I : Nat := 20
def prazoVedacaoRecriacaoCargoExtintoAnosArt169P6 : Nat := 4

/-- Ordem constitucional de corte de pessoal em caso de excesso (Art. 169, §§ 3º e 4º — EC 19/1998). -/
def podeExonerarServidorEstavelArt169P4
    (reduziuComissionadosPeloMenos20Pct : Bool)
    (exonerouNaoEstaveis : Bool)
    (aindaInsuficiente : Bool)
    (atoNormativoMotivado : Bool) : Bool :=
  reduziuComissionadosPeloMenos20Pct &&
  exonerouNaoEstaveis &&
  aindaInsuficiente &&
  atoNormativoMotivado

-- === Teoremas verificados de Finanças Públicas e Orçamentos ===

theorem todasLeisOrcamentariasArt165_contagem : todasLeisOrcamentariasArt165.length = 3 := rfl
theorem todasEsferasLOAArt165P5_contagem : todasEsferasLOAArt165P5.length = 3 := rfl

/-- Art. 164, § 1º: Banco Central jamais pode emprestar ao Tesouro Nacional (que não é instituição financeira). -/
theorem banco_central_vedado_emprestar_tesouro_art164P1 :
    emprestimoBancoCentralPermitidoArt164P1 false = false ∧
    emprestimoBancoCentralPermitidoArt164P1 true = true :=
  ⟨rfl, rfl⟩

/-- Art. 166, §§ 9º e 9º-A (EC 126/2022): 1,55% (Deputados) + 0,45% (Senadores) = 2,00% da RCL; metade = 1,00% saúde. -/
theorem emendas_individuais_art166_aritmetica_exata :
    cotaDeputadosEmendasIndividuaisCentesimosArt166P9A +
      cotaSenadoresEmendasIndividuaisCentesimosArt166P9A =
      limiteEmendasIndividuaisCentesimosRCLArt166P9 ∧
    2 * minimoSaudeEmendasIndividuaisCentesimosArt166P9 =
      limiteEmendasIndividuaisCentesimosRCLArt166P9 :=
  ⟨rfl, rfl⟩

/-- Art. 165, § 21 (EC 136/2025): incorporação gradual de precatórios na meta primária (0% em 2026, 10% em 2027, 100% em 2036). -/
theorem precatorios_meta_primaria_ec136_trajetoria :
    percentualPrecatoriosMetaPrimariaArt165P21 2026 = 0 ∧
    percentualPrecatoriosMetaPrimariaArt165P21 2027 = 10 ∧
    percentualPrecatoriosMetaPrimariaArt165P21 2028 = 20 ∧
    percentualPrecatoriosMetaPrimariaArt165P21 2036 = 100 :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Ligação inter-títulos (Art. 167, § 3º ↔ Art. 62, § 1º, I, "d"): crédito extraordinário regular é admissível em MP; crédito comum é vedado.

Dispositivos: `art62_par1_inc1_ali4`. -/
theorem credito_extraordinario_coerencia_art167P3_art62P1Id (c : CreditoExtraordinarioArt167P3) :
    materiaVedadaMP (.orcamentoPpaLdoCreditos (creditoExtraordinarioAdmissivelArt167P3 c)) = false ↔
    (c.imprevisivel = true ∧ c.urgente = true) := by
  cases c with
  | mk imp urg => cases imp <;> cases urg <;> decide

/-- Art. 167-A (EC 109/2021): classificação exata nos limiares de 85% e 95%. -/
theorem gatilho_fiscal_art167A_limiares :
    classificarGatilhoFiscalArt167A 85 100 = .normal ∧
    classificarGatilhoFiscalArt167A 86 100 = .alertaFacultativoExecutivo85 ∧
    classificarGatilhoFiscalArt167A 95 100 = .alertaFacultativoExecutivo85 ∧
    classificarGatilhoFiscalArt167A 96 100 = .ajusteFiscalCritico95 :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Art. 169, §§ 3º e 4º: não se pode exonerar servidor estável antes de exonerar não estáveis. -/
theorem estavel_nao_exonerado_antes_de_nao_estaveis (red ins ato : Bool) :
    podeExonerarServidorEstavelArt169P4 red false ins ato = false := by
  unfold podeExonerarServidorEstavelArt169P4
  simp

end Constituicao1988.TituloVI
