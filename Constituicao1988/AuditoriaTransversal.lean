-- @cf88: id=auditoria-transversal-cf88 art=nucleo status=formalizado ec=EC-142 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
import Constituicao1988.Nucleo.Estrutura
import Constituicao1988.Nucleo.ClausulasPetreas
import Constituicao1988.TituloI.PrincipiosFundamentais
import Constituicao1988.TituloII.DireitosEGarantiasIndividuais
import Constituicao1988.TituloII.NacionalidadeEDireitosPoliticos
import Constituicao1988.TituloIII.Intervencao
import Constituicao1988.TituloIV.ProcessoLegislativo.EmendaConstitucional
import Constituicao1988.TituloIV.ProcessoLegislativo.MedidasProvisorias
import Constituicao1988.TituloIV.PoderJudiciario
import Constituicao1988.TituloV.DefesaDoEstado
import Constituicao1988.TituloVI.SistemaTributario
import Constituicao1988.TituloVI.FinancasEOrcamentos
import Constituicao1988.TituloVII.OrdemEconomicaEFinanceira
import Constituicao1988.TituloVIII.OrdemSocial
import Constituicao1988.TituloIX.DisposicoesGerais
import Constituicao1988.ADCT.DisposicoesTransitorias

/-!
# Auditoria de Consistência Transversal da Constituição Federal de 1988

Este módulo reúne provas mecânicas inter-títulos que conectam o Núcleo Normativo, todos os
nove Títulos da Parte Permanente (278 artigos) e o ADCT (150 artigos) no texto consolidado
até a Emenda Constitucional nº 142, de 03/12/2026:

1. **Vigência histórica integral:** todos os artigos integralmente revogados da Parte Permanente
   (Arts. 117, 171 e 233) e os revogados do ADCT (Arts. 91 e 108) têm `vigente = false`;
2. **Três estados de exceção vs. Poder Reformador (Art. 60, § 1º):** Intervenção Federal
   (Título III, Art. 34), Estado de Defesa (Título V, Art. 136) e Estado de Sítio (Título V,
   Art. 137) bloqueiam de modo uniforme a aprovação válida de qualquer Emenda Constitucional;
3. **Quatro Cláusulas Pétreas (Art. 60, § 4º, I–IV):** ligação construtiva com o Título I
   (Arts. 1º e 2º), o Título II (Arts. 5º e 14) e o Título IV (Art. 60);
4. **Coerência tributária e orçamentária entre Títulos IV e VI:**
   - anterioridade de impostos em Medida Provisória (Art. 62, § 2º ↔ Art. 150, § 1º);
   - crédito extraordinário por Medida Provisória (Art. 62, § 1º, I, "d" ↔ Art. 167, § 3º);
5. **Coerência de transições constitucionais entre Parte Permanente e ADCT:**
   - Fundeb (ADCT Art. 60 em 2026 = Art. 212-A, V permanente = 23%);
   - Segurança Pública EC 142/2026 (Art. 144, § 12 = 50% de repasse obrigatório, blindado contra
     DRU no ADCT Art. 76, § 6º e contra contingenciamento no ADCT Art. 139, I).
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

/--
Os três artigos integralmente revogados da Parte Permanente da CF/88 (Arts. 117, 171 e 233)
e os artigos revogados do ADCT (Arts. 91 e 108) estão todos formalmente marcados como não vigentes.
-/
theorem todos_artigos_revogados_cf88_marcados_nao_vigentes :
    vigenciaArt117.vigente = false ∧
    vigenciaArt171.vigente = false ∧
    vigenciaArt233.vigente = false ∧
    vigenciaADCT91.vigente = false ∧
    vigenciaADCT108.vigente = false :=
  ⟨ art117_revogado_nao_vigente
  , art171_revogado_nao_vigente
  , art233_revogado_nao_vigente
  , adct91_e_adct108_revogados_nao_vigentes.1
  , adct91_e_adct108_revogados_nao_vigentes.2 ⟩

/--
Teorema transversal das limitações circunstanciais (Título III + Título V → Título IV, Art. 60, § 1º):
qualquer dos três regimes de exceção (intervenção federal, estado de defesa ou estado de sítio)
torna constitucionalmente inválida a aprovação de Emenda à Constituição.
-/
theorem qualquer_regime_excecao_bloqueia_emenda_constitucional (t : TramitacaoPEC)
    (h : t.contexto.emIntervencaoFederal = true ∨
         t.contexto.emEstadoDeDefesa = true ∨
         t.contexto.emEstadoDeSitio = true) :
    ¬ emendaConstitucionalValida t := by
  rcases h with hInt | hDefSit
  · exact intervencao_federal_vigente_bloqueia_emenda_constitucional t hInt
  · exact estado_defesa_ou_sitio_bloqueia_emenda_constitucional t hDefSit

/--
Teorema transversal das quatro Cláusulas Pétreas (Art. 60, § 4º, I a IV ↔ Títulos I, II e IV):
qualquer proposta de emenda tendente a abolir a Federação (Art. 1º), o voto direto/secreto/
universal/periódico (Art. 14), a separação dos Poderes (Art. 2º) ou os direitos e garantias
individuais (Art. 5º) é inadmissível para deliberação.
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

/--
Teorema transversal de coerência fiscal-legislativa (Título IV ↔ Título VI):
as exceções de anterioridade de impostos do Art. 62, § 2º espelham exatamente o Art. 150, § 1º,
e a exceção orçamentária do Art. 62, § 1º, I, "d" espelha exatamente os pressupostos do Art. 167, § 3º.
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
verifica a convergência exata do Fundeb (23%), da reforma tributária (extinção ICMS/ISS em 2033)
e da blindagem dos fundos de segurança pública (50% de repasse obrigatório e imunidade à DRU).
-/
theorem coerencia_permanente_e_adct_emendas_estruturantes :
    (10 * complementacaoUniaoFundebPorAnoADCT60 2026 =
      complementacaoUniaoFundebTotalPorMilArt212AV) ∧
    (proporcaoDecimosICMS_ISS_PorAnoADCT128_129 2033 = 0) ∧
    (druIncideSobreFundosSegurancaArt144P11ADCT76P6 = false) ∧
    (percentualRepasseObrigatorioFNSPArt144P12 = 50) ∧
    (percentualRepasseObrigatorioFUNPENArt144P12 = 50) :=
  ⟨ transicao_fundeb_2026_atinge_piso_permanente_23
  , rfl
  , rfl
  , rfl
  , rfl ⟩

end Constituicao1988.AuditoriaTransversal
