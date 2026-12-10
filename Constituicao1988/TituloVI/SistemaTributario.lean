-- @cf88: id=titulo-6-arts-145-a-162-sistema-tributario art=arts-145-162 status=formalizado ec=EC-137 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
-- @cf88: id=titulo-6-art-146-A-equilibrio-concorrencial art=art-146-A status=formalizado ec=EC-42 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
-- @cf88: id=titulo-6-art-149-A-cosip-monitoramento art=art-149-A status=formalizado ec=EC-132 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
-- @cf88: id=titulo-6-art-149-B-regras-comuns-ibs-cbs art=art-149-B status=formalizado ec=EC-132 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
-- @cf88: id=titulo-6-art-149-C-compras-publicas-ibs-cbs art=art-149-C status=formalizado ec=EC-132 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
-- @cf88: id=titulo-6-art-156-A-ibs art=art-156-A status=formalizado ec=EC-132 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
-- @cf88: id=titulo-6-art-156-B-comite-gestor-ibs art=art-156-B status=formalizado ec=EC-132 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
-- @cf88: id=titulo-6-art-159-A-fndr art=art-159-A status=formalizado ec=EC-132 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
import Constituicao1988.Nucleo.Estrutura
import Constituicao1988.TituloIV.ProcessoLegislativo.Quoruns
import Constituicao1988.TituloIV.ProcessoLegislativo.MedidasProvisorias

/-!
# Título VI, Capítulo I — Do Sistema Tributário Nacional (Arts. 145 a 162, 146-A, 149-A..C, 156-A..B e 159-A)

Formalização conferida contra `fontes/camara-cf88-atualizada-2026-12-09-ec142.html`
(atualizada até a Reforma Tributária da EC 132/2023 e a EC 137/2025):
- **Princípios Gerais (Arts. 145–149-C):** espécies tributárias (impostos, taxas sem base própria
  de imposto, contribuição de melhoria), os **5 princípios do Sistema Tributário Nacional**
  (Art. 145, § 3º — EC 132/2023: simplicidade, transparência, justiça tributária, cooperação e
  defesa do meio ambiente), lei complementar em normas gerais e critérios concorrenciais (`146`, `146-A`),
  empréstimos compulsórios vinculados (Art. 148), contribuições sociais/CIDE/COSIP-monitoramento
  (`149`, `149-A`), uniformidade IBS/CBS (`149-B`) e compras públicas (`149-C`);
- **Limitações ao Poder de Tributar (Arts. 150–152):** legalidade, isonomia, irretroatividade,
  anterioridade anual (III, b) e nonagesimal de 90 dias (III, c) com **tabela exata de exceções**
  do Art. 150, § 1º (coerente com Art. 62, § 2º), vedação de confisco, imunidades do inciso VI
  (incluindo organizações assistenciais/beneficentes religiosas da EC 132/2023 e templos locados
  do Art. 156, § 1º-A — EC 116/2022);
- **Impostos da União, Estados/DF e Municípios (Arts. 153–156):**
  - Art. 153: 8 impostos federais incluindo **Imposto Seletivo (VIII — EC 132/2023)** com teto de
    **1%** na extração (§ 6º, VII); ouro ativo financeiro 30% Estado / 70% Município (§ 5º);
  - Art. 155: ITCMD progressivo (EC 132/2023), ICMS e **IPVA (EC 132/2023 e EC 137/2025)** com
    incidência em veículos terrestres, aquáticos e aéreos e imunidade expressa para veículos
    terrestres de passageiros/caminhonetes/mistos com **≥ 20 anos** (§ 6º, III, "e", exceto
    micro-ônibus, ônibus, reboques e semirreboques);
  - Art. 156: IPTU, ITBI e ISS;
- **IBS e Comitê Gestor (Arts. 156-A e 156-B — EC 132/2023):** competência compartilhada,
  alíquota no destino (Estado + Município), neutralidade, não cumulatividade plena e **Comitê Gestor**
  com composição paritária (27 Estados/DF + 27 Municípios/DF = 14 igualitários + 13 ponderados) e
  **quórum qualificado cumulativo** (maioria absoluta dos Estados/DF + > 50% da população + maioria
  absoluta dos Municípios/DF);
- **Repartição das Receitas Tributárias e FNDR (Arts. 157–162 e 159-A):**
  - Soma exata do Art. 159, I: `21,5% + 22,5% + 3,0% + 1,0% + 1,0% + 1,0% = 50,0%`;
  - Rateio municipal do IBS (Art. 158, § 2º): `80% + 10% + 5% + 5% = 100%`;
  - Rateio do FNDR (Art. 159-A, § 4º): `30%` população + `70%` coeficiente FPE `= 100%`;
  - Vedação de retenção (Art. 160) e divulgação mensal obrigatória (Art. 162).
-/

namespace Constituicao1988.TituloVI

open Constituicao1988.Nucleo
open Constituicao1988.TituloIV.ProcessoLegislativo

-- === Arts. 145 a 149-C: Princípios Gerais e Regras Comuns IBS/CBS ===

/-- Os cinco princípios constitucionais do Sistema Tributário Nacional (Art. 145, § 3º — EC 132/2023). -/
inductive PrincipioSistemaTributarioArt145P3 where
  | simplicidade
  | transparencia
  | justicaTributaria
  | cooperacao
  | defesaMeioAmbiente
  deriving Repr, DecidableEq

def todosPrincipiosSTNArt145P3 : List PrincipioSistemaTributarioArt145P3 :=
  [.simplicidade, .transparencia, .justicaTributaria, .cooperacao, .defesaMeioAmbiente]

/-- Art. 145, § 2º: taxas não podem ter base de cálculo própria de impostos. -/
def taxaComBaseValidaArt145P2 (usaBasePropriaDeImposto : Bool) : Bool :=
  !usaBasePropriaDeImposto

/-- Art. 148: empréstimos compulsórios exigem lei complementar e vinculação à despesa. -/
inductive MotivoEmprestimoCompulsorioArt148 where
  | calamidadeOuGuerraExterna -- I (dispensa anterioridade anual e nonagesimal)
  | investimentoUrgenteInteresseNacional -- II (observa Art. 150, III, b)
  deriving Repr, DecidableEq

def emprestimoCompulsorioValidoArt148
    (leiComplementar : Bool) (receitaVinculadaADespesa : Bool) : Bool :=
  leiComplementar && receitaVinculadaADespesa

-- === Arts. 150 a 152: Limitações ao Poder de Tributar e Anterioridades ===

/-- Tributos discriminados quanto às regras de anterioridade do Art. 150, III, "b" e "c" e § 1º. -/
inductive TributoAnterioridadeArt150 where
  | emprestimoCompulsorioCalamidadeGuerra -- Art. 148, I
  | impostoImportacao                     -- Art. 153, I
  | impostoExportacao                     -- Art. 153, II
  | impostoRenda                          -- Art. 153, III
  | ipi                                   -- Art. 153, IV
  | iof                                   -- Art. 153, V
  | impostoExtraordinarioGuerra           -- Art. 154, II
  | fixacaoBaseCalculoIPVA                -- Art. 155, III (somente base de cálculo)
  | fixacaoBaseCalculoIPTU                -- Art. 156, I (somente base de cálculo)
  | regraGeral                            -- demais impostos/taxas/contribuições comuns
  deriving Repr, DecidableEq

/-- Indica se o tributo está sujeito à anterioridade anual (Art. 150, III, "b" e § 1º). -/
def sujeitoAnterioridadeAnualArt150 : TributoAnterioridadeArt150 → Bool
  | .emprestimoCompulsorioCalamidadeGuerra => false
  | .impostoImportacao                     => false
  | .impostoExportacao                     => false
  | .ipi                                   => false
  | .iof                                   => false
  | .impostoExtraordinarioGuerra           => false
  | _                                      => true

/-- Indica se o tributo está sujeito à anterioridade nonagesimal de 90 dias (Art. 150, III, "c" e § 1º). -/
def sujeitoAnterioridadeNonagesimalArt150 : TributoAnterioridadeArt150 → Bool
  | .emprestimoCompulsorioCalamidadeGuerra => false
  | .impostoImportacao                     => false
  | .impostoExportacao                     => false
  | .impostoRenda                          => false
  | .iof                                   => false
  | .impostoExtraordinarioGuerra           => false
  | .fixacaoBaseCalculoIPVA                => false
  | .fixacaoBaseCalculoIPTU                => false
  | .ipi                                   => true
  | .regraGeral                            => true

def prazoAnterioridadeNonagesimalDiasArt150IIIc : Nat := 90

/-- Verifica se a cobrança de tributo instituído/majorado observa as anterioridades do Art. 150, III. -/
def cobrancaRespeitaAnterioridadeArt150
    (t : TributoAnterioridadeArt150) (exercicioPosterior : Bool) (diasAposPublicacao : Nat) : Bool :=
  (!sujeitoAnterioridadeAnualArt150 t || exercicioPosterior) &&
  (!sujeitoAnterioridadeNonagesimalArt150 t || decide (diasAposPublicacao ≥ prazoAnterioridadeNonagesimalDiasArt150IIIc))

/-- Correspondência exata entre impostos excepcionados no Art. 62, § 2º e a dispensa de anterioridade anual.

Dispositivos: `art62_par2`. -/
def mapImpostoMPParaAnterioridade : ImpostoMedidaProvisoria → TributoAnterioridadeArt150
  | .impostoImportacaoArt153I           => .impostoImportacao
  | .impostoExportacaoArt153II          => .impostoExportacao
  | .ipiArt153IV                        => .ipi
  | .iofArt153V                         => .iof
  | .impostoExtraordinarioGuerraArt154II => .impostoExtraordinarioGuerra
  | .outroImposto                       => .regraGeral

/-- As cinco alíneas de imunidades tributárias de impostos do Art. 150, VI, "a" a "e" (EC 75/2013 e EC 132/2023). -/
inductive ImunidadeArt150VI where
  | reciprocaEntesFederados          -- a (extensiva a autarquias, fundações e serviço postal — § 2º EC 132)
  | entidadesReligiosasETemplos      -- b (inclusive organizações assistenciais/beneficentes — EC 132)
  | partidosSindicatosEducacaoAssist -- c (sem fins lucrativos)
  | livrosJornaisPeriodicosPapel     -- d
  | fonogramasVideofonogramasBrasil  -- e (EC 75/2013)
  deriving Repr, DecidableEq

def todasImunidadesArt150VI : List ImunidadeArt150VI :=
  [ .reciprocaEntesFederados, .entidadesReligiosasETemplos
  , .partidosSindicatosEducacaoAssist, .livrosJornaisPeriodicosPapel
  , .fonogramasVideofonogramasBrasil ]

-- === Arts. 153 a 156: Impostos Federais, Estaduais e Municipais ===

/-- Art. 153, § 6º, VII (EC 132/2023): teto da alíquota do Imposto Seletivo na extração (1%). -/
def aliquotaMaximaISExtracaoPorCentoArt153P6VII : Nat := 1

/-- Art. 153, § 5º: partilha do IOF-ouro ativo financeiro (30% Estado/DF/Território + 70% Município). -/
def partilhaOuroEstadoPorCentoArt153P5 : Nat := 30
def partilhaOuroMunicipioPorCentoArt153P5 : Nat := 70

/-- Categorias de veículos para avaliação de imunidade do IPVA (Art. 155, § 6º, III — EC 132/2023 e EC 137/2025). -/
inductive CategoriaVeiculoIPVAArt155P6III where
  | terrestrePassageiroCaminhoneteMisto (idadeFabricacaoAnos : Nat)
  | microOnibusOnibusReboqueSemirreboque (idadeFabricacaoAnos : Nat)
  | tratorOuMaquinaAgricola
  | aeronaveAgricolaOuServicoTerceiros
  | aeronaveParticular
  | embarcacaoTransporteOuPesca
  | embarcacaoParticularLazer
  deriving Repr, DecidableEq

/-- Art. 155, § 6º, III (EC 132/2023 e EC 137/2025): verifica se incide IPVA sobre o veículo. -/
def incideIPVAArt155P6III : CategoriaVeiculoIPVAArt155P6III → Bool
  | .terrestrePassageiroCaminhoneteMisto anos => decide (anos < 20) -- EC 137/2025: ≥ 20 anos imune
  | .microOnibusOnibusReboqueSemirreboque _   => true               -- exceção expressa na alínea "e"
  | .tratorOuMaquinaAgricola                  => false              -- alínea "d"
  | .aeronaveAgricolaOuServicoTerceiros       => false              -- alínea "a"
  | .aeronaveParticular                       => true
  | .embarcacaoTransporteOuPesca              => false              -- alínea "b"
  | .embarcacaoParticularLazer                => true

/-- Art. 156, § 1º-A (EC 116/2022): IPTU não incide sobre templos mesmo quando apenas locatários. -/
def incideIPTUTemploLocatarioArt156P1A : Bool := false

-- === Arts. 156-A e 156-B (EC 132/2023): IBS e Comitê Gestor ===

def membrosEstadosComiteGestorIBSArt156BP3I : Nat := 27
def membrosMunicipiosVotoIgualIBSArt156BP3IIa : Nat := 14
def membrosMunicipiosVotoPonderadoIBSArt156BP3IIb : Nat := 13
def membrosMunicipiosTotalComiteGestorIBSArt156BP3II : Nat := 27

/-- Resultado de votação na instância máxima do Comitê Gestor do IBS (Art. 156-B, § 4º). -/
structure VotacaoComiteGestorIBSArt156BP4 where
  votosEstadosFavoraveis : Nat
  populacaoEstadosFavoraveis : Nat
  populacaoTotalPais : Nat
  votosMunicipiosFavoraveis : Nat
  deriving Repr, DecidableEq

/--
Art. 156-B, § 4º (EC 132/2023): deliberação do Comitê Gestor do IBS exige cumulativamente:
- I, a: maioria absoluta dos 27 representantes dos Estados/DF;
- I, b: representantes de Estados/DF com mais de 50% da população do País;
- II: maioria absoluta dos 27 representantes dos Municípios/DF.
-/
def deliberacaoComiteGestorIBSAprovadaArt156BP4 (v : VotacaoComiteGestorIBSArt156BP4) : Prop :=
  atingeMaioriaAbsoluta v.votosEstadosFavoraveis membrosEstadosComiteGestorIBSArt156BP3I ∧
  atingeMaisDaMetade v.populacaoEstadosFavoraveis v.populacaoTotalPais ∧
  atingeMaioriaAbsoluta v.votosMunicipiosFavoraveis membrosMunicipiosTotalComiteGestorIBSArt156BP3II

-- === Arts. 157 a 162 e 159-A: Repartição de Receitas e FNDR ===

-- Percentuais do Art. 159, I (em décimos de ponto percentual, i.e., por mil; 500 = 50,0%)
def fpePorMilArt159Ia : Nat := 215
def fpmOrdinarioPorMilArt159Ib : Nat := 225
def fundosRegionaisPorMilArt159Ic : Nat := 30
def fpmDezembroPorMilArt159Id : Nat := 10
def fpmJulhoPorMilArt159Ie : Nat := 10
def fpmSetembroPorMilArt159If : Nat := 10
def totalReparticaoIR_IPI_IS_PorMilArt159I : Nat := 500

-- Rateio municipal do IBS estadual (Art. 158, § 2º — EC 132/2023)
def cotaIBSMunicipioPopulacaoPctArt158P2I : Nat := 80
def cotaIBSMunicipioEducacaoPctArt158P2II : Nat := 10
def cotaIBSMunicipioMeioAmbientePctArt158P2III : Nat := 5
def cotaIBSMunicipioIgualitariaPctArt158P2IV : Nat := 5

-- Pesos do Fundo Nacional de Desenvolvimento Regional (Art. 159-A, § 4º — EC 132/2023)
def pesoPopulacaoFNDRPctArt159AP4I : Nat := 30
def pesoFPEFNDRPctArt159AP4II : Nat := 70

-- === Teoremas verificados do Sistema Tributário Nacional ===

theorem todosPrincipiosSTNArt145P3_contagem : todosPrincipiosSTNArt145P3.length = 5 := rfl
theorem todasImunidadesArt150VI_contagem : todasImunidadesArt150VI.length = 5 := rfl

/-- Art. 150, § 1º: IR dispensa noventena mas exige exercício seguinte; IPI dispensa anual mas exige 90 dias. -/
theorem assimetria_anterioridades_ir_e_ipi_art150P1 :
    sujeitoAnterioridadeAnualArt150 .impostoRenda = true ∧
    sujeitoAnterioridadeNonagesimalArt150 .impostoRenda = false ∧
    sujeitoAnterioridadeAnualArt150 .ipi = false ∧
    sujeitoAnterioridadeNonagesimalArt150 .ipi = true :=
  ⟨rfl, rfl, rfl, rfl⟩

/-- Coerência entre Art. 62, § 2º e Art. 150, § 1º: todo imposto excepcionado no Art. 62, § 2º também dispensa anterioridade anual.

Dispositivos: `art62_par2`. -/
theorem coerencia_excecoes_art62P2_e_art150P1 (imp : ImpostoMedidaProvisoria) :
    imp.excepcionadoArt62P2 = true ↔
    sujeitoAnterioridadeAnualArt150 (mapImpostoMPParaAnterioridade imp) = false := by
  cases imp <;> decide

/-- Art. 155, § 6º, III, "e" (EC 137/2025): carro de 19 anos paga IPVA, de 20 anos é imune, ônibus de 25 anos paga. -/
theorem ec137_imunidade_ipva_20_anos :
    incideIPVAArt155P6III (.terrestrePassageiroCaminhoneteMisto 19) = true ∧
    incideIPVAArt155P6III (.terrestrePassageiroCaminhoneteMisto 20) = false ∧
    incideIPVAArt155P6III (.microOnibusOnibusReboqueSemirreboque 25) = true :=
  ⟨rfl, rfl, rfl⟩

/-- Art. 156-B, § 3º (EC 132/2023): paridade exata no Comitê Gestor do IBS (27 Estados/DF = 14 + 13 Municípios/DF). -/
theorem paridade_comite_gestor_ibs_art156B :
    membrosMunicipiosVotoIgualIBSArt156BP3IIa + membrosMunicipiosVotoPonderadoIBSArt156BP3IIb =
      membrosMunicipiosTotalComiteGestorIBSArt156BP3II ∧
    membrosEstadosComiteGestorIBSArt156BP3I = membrosMunicipiosTotalComiteGestorIBSArt156BP3II :=
  ⟨rfl, rfl⟩

/-- Art. 156-B, § 4º: 14 Estados com 51% da população e 14 Municípios aprovam; 14 Estados com 50% exatos não aprovam. -/
theorem quorum_duplo_comite_gestor_ibs_art156BP4 :
    deliberacaoComiteGestorIBSAprovadaArt156BP4
      { votosEstadosFavoraveis := 14, populacaoEstadosFavoraveis := 51
      , populacaoTotalPais := 100, votosMunicipiosFavoraveis := 14 } ∧
    ¬ deliberacaoComiteGestorIBSAprovadaArt156BP4
      { votosEstadosFavoraveis := 14, populacaoEstadosFavoraveis := 50
      , populacaoTotalPais := 100, votosMunicipiosFavoraveis := 14 } := by
  constructor
  · exact ⟨⟨by decide, by decide, by decide⟩, ⟨by decide, by decide, by decide⟩, ⟨by decide, by decide, by decide⟩⟩
  · intro ⟨_, ⟨_, _, hPop⟩, _⟩; exact absurd hPop (by decide)

/-- Exatidão aritmética das repartições constitucionais (Art. 153 § 5º, Art. 158 § 2º, Art. 159 I e Art. 159-A § 4º). -/
theorem reparticoes_tributarias_somas_exatas :
    (partilhaOuroEstadoPorCentoArt153P5 + partilhaOuroMunicipioPorCentoArt153P5 = 100) ∧
    (fpePorMilArt159Ia + fpmOrdinarioPorMilArt159Ib + fundosRegionaisPorMilArt159Ic +
     fpmDezembroPorMilArt159Id + fpmJulhoPorMilArt159Ie + fpmSetembroPorMilArt159If =
       totalReparticaoIR_IPI_IS_PorMilArt159I) ∧
    (cotaIBSMunicipioPopulacaoPctArt158P2I + cotaIBSMunicipioEducacaoPctArt158P2II +
     cotaIBSMunicipioMeioAmbientePctArt158P2III + cotaIBSMunicipioIgualitariaPctArt158P2IV = 100) ∧
    (pesoPopulacaoFNDRPctArt159AP4I + pesoFPEFNDRPctArt159AP4II = 100) :=
  ⟨rfl, rfl, rfl, rfl⟩

end Constituicao1988.TituloVI
