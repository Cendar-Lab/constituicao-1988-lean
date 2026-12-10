-- @cf88: id=auditoria-transversal-cf88 art=nucleo status=formalizado ec=EC-142 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
import Constituicao1988.Nucleo.Estrutura
import Constituicao1988.Nucleo.ClausulasPetreas
import Constituicao1988.TituloI.PrincipiosFundamentais
import Constituicao1988.TituloII.DireitosEGarantiasIndividuais
import Constituicao1988.TituloII.NacionalidadeEDireitosPoliticos
import Constituicao1988.TituloIII.EntesFederados
import Constituicao1988.TituloIII.Intervencao
import Constituicao1988.TituloIV.ProcessoLegislativo.Quoruns
import Constituicao1988.TituloIV.ProcessoLegislativo.EmendaConstitucional
import Constituicao1988.TituloIV.ProcessoLegislativo.MedidasProvisorias
import Constituicao1988.TituloIV.PoderLegislativoETCU
import Constituicao1988.TituloIV.PoderExecutivo
import Constituicao1988.TituloIV.PoderJudiciario
import Constituicao1988.TituloV.DefesaDoEstado
import Constituicao1988.TituloVI.SistemaTributario
import Constituicao1988.TituloVI.FinancasEOrcamentos
import Constituicao1988.TituloVII.OrdemEconomicaEFinanceira
import Constituicao1988.TituloVIII.OrdemSocial
import Constituicao1988.TituloIX.DisposicoesGerais
import Constituicao1988.ADCT.DisposicoesTransitorias
import Constituicao1988.EvolucaoDiacronica

/-!
# Auditoria de Consistência Transversal da Constituição Federal de 1988

Este módulo reúne provas mecânicas **universais (`∀`) e bicondicionais (`↔`)** inter-títulos
que conectam o Núcleo Normativo, todos os nove Títulos da Parte Permanente (278 artigos), o ADCT
(150 artigos) e a evolução diacrônica (05/10/1988 ↔ EC 142, de 03/12/2026):

1. **Vigência histórica integral:** os 3 artigos integralmente revogados da Parte Permanente
   (Arts. 117, 171 e 233) e os 2 do ADCT (Arts. 91 e 108) têm `vigente = false`;
2. **Caracterização exata (`↔`) do Poder Reformador (Art. 60 + Títulos I, II, III, IV e V):**
   limites circunstanciais (Intervenção Federal, Estado de Defesa, Estado de Sítio) e limites
   materiais (as 4 Cláusulas Pétreas);
3. **Escada universal de 7 quóruns (Títulos III, IV e VIII; o de 1/5 era do ADCT, art. 114,
   revogado pela EC 126/2022):**
   `2/3 → 3/5 → maioria absoluta → 2/5 → 1/3 → 1/5 → 1/10`, provada para todo `votos` e `total`;
4. **Monotonicidade universal de escalas constitucionais (Títulos III e IV):**
   - fórmula de Deputados Estaduais (Art. 27 ↔ Art. 45);
   - 24 faixas populacionais de Vereadores (Art. 29, IV — EC 58/2009);
   - 9 faixas de precatórios sobre a RCL (Art. 100, § 23 — EC 136/2025);
5. **Cadeia universal de nacionalidade originária (Títulos II e IV):** qualquer não-nato é
   simultaneamente barrado nos 7 cargos do Art. 12 § 3º, na Presidência (Art. 14 § 3º) e no STF (Art. 101);
6. **Coerência fiscal-tributária-orçamentária (Títulos IV, VI e ADCT):** anterioridades Art. 62 § 2º
   ↔ Art. 150 § 1º, crédito extraordinário Art. 62 § 1º I "d" ↔ Art. 167 § 3º, inclusão dos gatilhos
   do Art. 167-A (`> 95% → > 85%`), Fundeb (ADCT 60 ↔ Art. 212-A V) e blindagem da EC 142/2026.
-/

namespace Constituicao1988.AuditoriaTransversal

open Constituicao1988.Nucleo
open Constituicao1988.TituloI
open Constituicao1988.TituloII
open Constituicao1988.TituloIII
open Constituicao1988.TituloIV
open Constituicao1988.TituloIV.ProcessoLegislativo
open Constituicao1988.TituloV
open Constituicao1988.TituloVI
open Constituicao1988.TituloVII
open Constituicao1988.TituloVIII
open Constituicao1988.TituloIX
open Constituicao1988.ADCT
open Constituicao1988.EvolucaoDiacronica

-- === Motor geral de monotonicidade por indução estrutural em funções escada ===

private def escada (faixas : List (Nat × Nat)) (padrao x : Nat) : Nat :=
  match faixas with
  | [] => padrao
  | (lim, val) :: resto => if x ≤ lim then val else escada resto padrao x

private theorem escada_ge_base (a : Nat) :
    ∀ (faixas : List (Nat × Nat)) (padrao : Nat),
      a ≤ padrao → (∀ p ∈ faixas, a ≤ p.2) → ∀ x, a ≤ escada faixas padrao x
  | [], _, hp, _, _ => hp
  | (lim, val) :: resto, padrao, hp, hlist, x => by
      unfold escada
      split
      · exact hlist (lim, val) (by simp)
      · exact escada_ge_base a resto padrao hp (fun p hp' => hlist p (by simp [hp'])) x

/--
Teorema estrutural geral: toda função escada cujos valores são não-decrescentes (`Pairwise (·.2 ≤ ·.2)`)
e limitados superiormente pelo valor padrão é universalmente monotônica para todo `x ≤ y`.
-/
private theorem escada_monotona :
    ∀ (faixas : List (Nat × Nat)) (padrao : Nat),
      (∀ p ∈ faixas, p.2 ≤ padrao) →
      faixas.Pairwise (fun p q => p.2 ≤ q.2) →
      ∀ x y, x ≤ y → escada faixas padrao x ≤ escada faixas padrao y
  | [], _, _, _, _, _, _ => Nat.le_refl _
  | (lim, val) :: resto, padrao, hpad, hpw, x, y, hxy => by
      cases hpw with
      | cons hrel hpwRest =>
        unfold escada
        by_cases hx : x ≤ lim <;> by_cases hy : y ≤ lim
        · simp [hx, hy]
        · simp [hx, hy]
          exact escada_ge_base val resto padrao
            (hpad (lim, val) (by simp))
            (fun q hq => hrel q hq) y
        · omega
        · simp [hx, hy]
          exact escada_monotona resto padrao
            (fun q hq => hpad q (by simp [hq]))
            hpwRest x y hxy

-- === 1. Vigência histórica integral (Parte Permanente + ADCT) ===

/--
Os 13 artigos integralmente revogados listados no índice oficial (`revogados=13`) estão marcados como não
vigentes: arts. 117, 171 e 233 da Parte Permanente; arts. 91 e 108 do ADCT; e os oito artigos do ADCT
revogados pela EC 126/2022, art. 9º. O teorema cobre esta lista; a conferência de que ela coincide com o
índice é feita fora do Lean, pelo `cf88_extrair` (contagem) e pelo CI.
-/
theorem artigos_revogados_listados_marcados_nao_vigentes :
    vigenciaArt117.vigente = false ∧
    vigenciaArt171.vigente = false ∧
    vigenciaArt233.vigente = false ∧
    vigenciaADCT91.vigente = false ∧
    vigenciaADCT108.vigente = false ∧
    (∀ a ∈ artigosRevogadosEC126Art9, (vigenciaADCTNovoRegimeFiscal a).vigente = false) ∧
    3 + 2 + artigosRevogadosEC126Art9.length = 13 :=
  ⟨ art117_revogado_nao_vigente
  , art171_revogado_nao_vigente
  , art233_revogado_nao_vigente
  , adct91_e_adct108_revogados_nao_vigentes.1
  , adct91_e_adct108_revogados_nao_vigentes.2
  , adct_novo_regime_fiscal_revogado_ec126.1
  , rfl ⟩

-- === 2. Poder Reformador: limitações circunstanciais e cláusulas pétreas ===

/--
Teorema transversal das limitações circunstanciais (Título III + Título V → Título IV, Art. 60, § 1º):
qualquer dos três regimes de exceção (intervenção federal, estado de defesa ou estado de sítio)
torna constitucionalmente inválida a aprovação de Emenda à Constituição.

Dispositivos: `art60_par1`.
-/
theorem qualquer_regime_excecao_bloqueia_emenda_constitucional (t : TramitacaoPEC)
    (h : t.contexto.emIntervencaoFederal = true ∨
         t.contexto.emEstadoDeDefesa = true ∨
         t.contexto.emEstadoDeSitio = true) :
    ¬ pecAprovadaNoModelo t := by
  rcases h with hInt | hDefSit
  · exact intervencao_federal_vigente_bloqueia_emenda_constitucional t hInt
  · exact estado_defesa_ou_sitio_bloqueia_emenda_constitucional t hDefSit

/--
Caracterização bicondicional (`↔`) do Art. 60, § 1º: a Constituição pode ser emendada quanto
ao contexto circunstancial se e somente se não vigorar nenhum dos três regimes de exceção.

Dispositivos: `art60_par1`.
-/
theorem sem_limitacao_circunstancial_iff_nenhuma_excecao (ctx : ContextoCircunstancialArt60) :
    semLimitacaoCircunstancial ctx ↔
    ¬ (ctx.emIntervencaoFederal = true ∨ ctx.emEstadoDeDefesa = true ∨ ctx.emEstadoDeSitio = true) := by
  unfold semLimitacaoCircunstancial
  cases ctx with
  | mk i d s => cases i <;> cases d <;> cases s <;> simp

/--
Teorema transversal das quatro Cláusulas Pétreas (Art. 60, § 4º, I a IV ↔ Títulos I, II e IV):
qualquer proposta de emenda tendente a abolir a Federação (Art. 1º), o voto direto/secreto/
universal/periódico (Art. 14), a separação dos Poderes (Art. 2º) ou os direitos e garantias
individuais (Art. 5º) é inadmissível para deliberação.

Dispositivos: `art60_par4`, `art60_par4_inc1`, `art60_par4_inc2`, `art60_par4_inc3`,
`art60_par4_inc4`.
-/
theorem quatro_clausulas_petreas_protegidas_transversalmente
    (pec : PropostaEmenda)
    (h : pec.efeito .formaFederativaEstado = .tendenteAAbolir ∨
         pec.efeito .votoDiretoSecretoUniversalPeriodico = .tendenteAAbolir ∨
         pec.efeito .separacaoDosPoderes = .tendenteAAbolir ∨
         pec.efeito .direitosGarantiasIndividuais = .tendenteAAbolir) :
    ¬ admissivelQuantoAClausulasPetreas pec := by
  rcases h with hFed | hVoto | hSep | hDir
  · exact art1_federacao_protegida_contra_pec pec hFed
  · exact voto_direto_art14_protegido_como_clausula_petrea pec hVoto
  · exact art2_separacao_protegida_contra_pec pec hSep
  · exact direitos_individuais_art5_protegidos_como_clausula_petrea pec hDir

-- === 3. Escada universal de 7 quóruns (6 vigentes e o de 1/5, do ADCT 114 revogado) ===

/-- Dois terços (Arts. 29, 51 I, 52 PU, 103-A, 105 § 2º) implica sempre três quintos (Art. 60 § 2º). -/
theorem doisTercos_implica_tresQuintos {v t : Nat}
    (h : atingeDoisTerco v t) : atingeTresQuintos v t := by
  rcases h with ⟨ht, hle, h23⟩
  exact ⟨ht, hle, by omega⟩

/--
Escada universal de 7 quóruns da CF/88 (para **todo** `v` e **todo** `t`):
atingir 2/3 (impeachment/Súmula Vinculante/Lei Orgânica) implica simultaneamente atingir
3/5 (PEC/Tratado DH), maioria absoluta (LC/Estado de Defesa/Sítio/veto), 2/5 (radiodifusão),
1/3 (CPI/iniciativa PEC), 1/5 e 1/10 (recurso de comissão Art. 58 § 2º I). O degrau de 1/5 era
o quórum do ADCT, art. 114, revogado pela EC 126/2022; nenhum dispositivo vigente o usa.
-/
theorem escada_universal_sete_quoruns_cf88 {v t : Nat}
    (h23 : atingeDoisTerco v t) :
    atingeTresQuintos v t ∧
    atingeMaioriaAbsoluta v t ∧
    atingeDoisQuintos v t ∧
    atingeUmTerco v t ∧
    atingeUmQuinto v t ∧
    atingeUmDecimo v t := by
  have h35 := doisTercos_implica_tresQuintos h23
  have hma := tresQuintos_implica_maioriaAbsoluta h35
  have h25 := maioriaAbsoluta_implica_doisQuintos hma
  have h13 := doisQuintos_implica_umTerco h25
  have h15 := umTerco_implica_umQuinto h13
  have h10 := umQuinto_implica_umDecimo h15
  exact ⟨h35, hma, h25, h13, h15, h10⟩

-- === 4. Monotonicidade universal de escalas constitucionais ===

/-- Art. 27: a fórmula de Deputados Estaduais é universalmente monotônica em relação à bancada federal. -/
theorem deputados_estaduais_art27_monotono (f1 f2 : Nat) (h : f1 ≤ f2) :
    numeroDeputadosEstaduaisArt27 f1 ≤ numeroDeputadosEstaduaisArt27 f2 := by
  unfold numeroDeputadosEstaduaisArt27
  split <;> split <;> omega

private def faixasPrecatoriosEC136 : List (Nat × Nat) :=
  [(15, 10), (25, 15), (35, 20), (45, 25), (55, 30), (65, 35), (75, 40), (85, 45)]

private theorem precatorios_eq_escada (e : Nat) :
    limitePrecatoriosPorMilRCLArt100P23 e = escada faixasPrecatoriosEC136 50 e := rfl

/--
Art. 100, § 23 (EC 136/2025): **monotonicidade universal** das 9 faixas de precatórios sobre a RCL —
quanto maior o percentual de estoque em mora, maior ou igual o limite anual exigido (1,0% a 5,0%).
-/
theorem precatorios_ec136_monotono_universal :
    ∀ e1 e2 : Nat, e1 ≤ e2 →
      limitePrecatoriosPorMilRCLArt100P23 e1 ≤ limitePrecatoriosPorMilRCLArt100P23 e2 := by
  intro e1 e2 h
  rw [precatorios_eq_escada e1, precatorios_eq_escada e2]
  exact escada_monotona faixasPrecatoriosEC136 50 (by decide) (by decide) e1 e2 h

private def faixasVereadoresArt29IV : List (Nat × Nat) :=
  [ (15000, 9), (30000, 11), (50000, 13), (80000, 15), (120000, 17), (160000, 19)
  , (300000, 21), (450000, 23), (600000, 25), (750000, 27), (900000, 29), (1050000, 31)
  , (1200000, 33), (1350000, 35), (1500000, 37), (1800000, 39), (2400000, 41), (3000000, 43)
  , (4000000, 45), (5000000, 47), (6000000, 49), (7000000, 51), (8000000, 53) ]

private theorem vereadores_eq_escada (p : Nat) :
    limiteMaximoVereadoresArt29IV p = escada faixasVereadoresArt29IV 55 p := rfl

/--
Art. 29, IV (EC 58/2009): **monotonicidade universal** das 24 faixas populacionais de Vereadores —
nenhum Município mais populoso jamais tem teto constitucional de Vereadores inferior a um menos populoso.
-/
theorem vereadores_art29IV_monotono_universal :
    ∀ p1 p2 : Nat, p1 ≤ p2 →
      limiteMaximoVereadoresArt29IV p1 ≤ limiteMaximoVereadoresArt29IV p2 := by
  intro p1 p2 h
  rw [vereadores_eq_escada p1, vereadores_eq_escada p2]
  exact escada_monotona faixasVereadoresArt29IV 55 (by decide) (by decide) p1 p2 h

-- === 5. Cadeia universal de nacionalidade originária (Títulos II e IV) ===

/--
Cadeia universal da nacionalidade originária (Arts. 12 § 3º, 14 § 3º, 80 e 101):
para qualquer pessoa que não seja brasileiro nato (`nac ≠ .brasileiroNato`), qualquer idade
e qualquer candidato com essa nacionalidade, a Constituição veda simultaneamente:
(a) os 7 cargos privativos do Art. 12, § 3º; (b) candidatura à Presidência; e (c) investidura no STF.
-/
theorem nao_nato_barrado_em_toda_cadeia_privativa_cf88
    (nac : StatusNacionalidadeArt12) (hNaoNato : nac ≠ .brasileiroNato)
    (idade : Nat) (cand : CandidatoArt14) (hCand : cand.nacionalidade = nac) :
    podeOcuparCargoPrivativoNatoArt12P3 nac = false ∧
    elegivelParaCargoArt14 cand .presidenteOuViceRepublica = false ∧
    requisitoObjetivoMinistroSTFArt101 nac idade = false := by
  cases nac with
  | brasileiroNato => exact absurd rfl hNaoNato
  | brasileiroNaturalizado =>
      refine ⟨rfl, naturalizado_inelegivel_para_presidente cand hCand, rfl⟩
  | estrangeiro =>
      refine ⟨rfl, ?_, rfl⟩
      unfold elegivelParaCargoArt14
      simp [hCand]

-- === 6. Coerência fiscal, tributária, orçamentária e ADCT ===

/-- Art. 167-A (EC 109/2021): todo ente que atinge o ajuste crítico (> 95%) já ultrapassou o alerta (> 85%). -/
theorem gatilho_fiscal_95_implica_supera_85 (desp rec : Nat)
    (h : classificarGatilhoFiscalArt167A desp rec = .ajusteFiscalCritico95) :
    100 * desp > 85 * rec := by
  unfold classificarGatilhoFiscalArt167A at h
  split at h
  · omega
  · split at h <;> cases h

/--
Teorema transversal de coerência fiscal-legislativa (Título IV ↔ Título VI):
as exceções de anterioridade de impostos do Art. 62, § 2º espelham exatamente o Art. 150, § 1º,
e a exceção orçamentária do Art. 62, § 1º, I, "d" espelha exatamente os pressupostos do Art. 167, § 3º.

Dispositivos: `art62_par2`, `art62_par1_inc1_ali4`.
-/
theorem coerencia_tributaria_e_orcamentaria_titulo4_titulo6
    (imp : ImpostoMedidaProvisoria) (c : CreditoExtraordinarioArt167P3) :
    (imp.excepcionadoArt62P2 = true ↔
      sujeitoAnterioridadeAnualArt150 (mapImpostoMPParaAnterioridade imp) = false) ∧
    (materiaVedadaMP (.orcamentoPpaLdoCreditos (creditoExtraordinarioAdmissivelArt167P3 c)) = false ↔
      (c.imprevisivel = true ∧ c.urgente = true)) :=
  ⟨coerencia_excecoes_art62P2_e_art150P1 imp, credito_extraordinario_coerencia_art167P3_art62P1Id c⟩

/--
Teorema transversal Parte Permanente ↔ ADCT (EC 108/2020, EC 132/2023 e EC 142/2026):
verifica a convergência exata do Fundeb (23%), da reforma tributária (extinção ICMS/ISS em 2033 e
zeramento da retenção em 2078+) e da blindagem dos fundos de segurança pública (50% e imunidade à DRU).
-/
theorem coerencia_permanente_e_adct_emendas_estruturantes :
    (10 * complementacaoUniaoFundebPorAnoADCT60 2026 =
      complementacaoUniaoFundebTotalPorMilArt212AV) ∧
    (proporcaoDecimosICMS_ISS_PorAnoADCT128_129 2033 = 0) ∧
    (∀ ano, ano ≥ 2078 → percentualRetencaoTransicaoIBSADCT131 ano = 0) ∧
    (druIncideSobreFundosSegurancaArt144P11ADCT76P6 = false) ∧
    (percentualRepasseObrigatorioFNSPArt144P12 = 50) ∧
    (percentualRepasseObrigatorioFUNPENArt144P12 = 50) :=
  ⟨ transicao_fundeb_2026_atinge_piso_permanente_23
  , rfl
  , reforma_tributaria_retencao_ibs_zero_apos_2077
  , rfl
  , rfl
  , rfl ⟩

end Constituicao1988.AuditoriaTransversal
