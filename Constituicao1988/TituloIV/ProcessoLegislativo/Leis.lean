-- @cf88: id=art-61-iniciativa-leis art=art-61 status=formalizado ec=EC-32 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
-- @cf88: id=arts-63-a-69-tramitacao-leis art=arts-63-69 status=formalizado ec=EC-76 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
import Constituicao1988.Nucleo.Estrutura
import Constituicao1988.TituloIV.ProcessoLegislativo.DisposicaoGeral
import Constituicao1988.TituloIV.ProcessoLegislativo.Quoruns
import Constituicao1988.TituloIV.ProcessoLegislativo.EmendaConstitucional
import Constituicao1988.TituloIV.ProcessoLegislativo.MedidasProvisorias

/-!
# Subseção III — Das Leis (Arts. 61 e 63 a 69)

Formalização integral dos Arts. 61, 63, 64, 65, 66, 67, 68 e 69 conferida contra
`fontes/camara-cf88-atualizada-2026-12-09-ec142.html`:
- **Art. 61 (EC 18/1998 e EC 32/2001):** iniciativa geral, iniciativa privativa do Presidente
  da República (§ 1º, I e II, alíneas "a" a "f") e iniciativa popular (§ 2º);
- **Art. 63:** vedação de aumento de despesa prevista (com ressalva do art. 166, §§ 3º e 4º);
- **Art. 64 (EC 32/2001):** início na Câmara dos Deputados e regime de urgência do Presidente
  (45 dias + 45 dias + 10 dias para emendas; suspensão no recesso; inaplicabilidade a códigos);
- **Art. 65:** tramitação bicameral em um só turno na Casa revisora e retorno em caso de emenda;
- **Art. 66 (EC 32/2001 e EC 76/2013):** sanção expressa ou tácita (15 dias úteis), veto total ou
  parcial (somente texto integral de artigo, parágrafo, inciso ou alínea; motivos em 48h),
  apreciação em sessão conjunta em 30 dias, trancamento após 30 dias, rejeição por maioria
  absoluta de Deputados e Senadores, envio do projeto à promulgação quando o veto cai (§ 5º),
  e cadeia de promulgação em 48h (PR → Pres. SF → Vice SF);
- **Art. 67:** irrepetibilidade relativa de projeto de lei rejeitado na mesma sessão legislativa;
- **Art. 68:** leis delegadas (pedido do Presidente da República, resolução do CN com conteúdo e
  termos, vedações do § 1º I–III e votação única sem emendas);
- **Art. 69:** aprovação de leis complementares por maioria absoluta.
-/

namespace Constituicao1988.TituloIV.ProcessoLegislativo

-- === Art. 61: Iniciativa das Leis ===

/-- Legitimados gerais à iniciativa de leis complementares e ordinárias (Art. 61, caput).

Dispositivos: `art61_cpt`. -/
inductive AutorProjetoLei where
  | membroOuComissaoCamara
  | membroOuComissaoSenado
  | comissaoCongressoNacional
  | presidenteRepublica
  | supremoTribunalFederal
  | tribunalSuperior
  | procuradorGeralRepublica
  | cidadaosIniciativaPopular
  deriving Repr, DecidableEq

/-- Matérias de iniciativa privativa do Presidente da República (Art. 61, § 1º, I e II, a–f).

Dispositivos: `art61_par1`, `art61_par1_inc1`, `art61_par1_inc2`, `art61_par1_inc2_ali1`,
`art61_par1_inc2_ali2`, `art61_par1_inc2_ali3`, `art61_par1_inc2_ali4`, `art61_par1_inc2_ali5`,
`art61_par1_inc2_ali6`. -/
inductive MateriaPrivativaPresidenteArt61 where
  | efetivosForcasArmadas                                 -- § 1º, I
  | cargosFuncoesEmpregosRemuneracaoAdmDiretaAutarquica   -- § 1º, II, a
  | organizacaoTerritorios                                -- § 1º, II, b
  | servidoresPublicosUniaoTerritoriosRegime              -- § 1º, II, c (EC 18/1998)
  | organizacaoMinisterioPublicoDefensoriaUniaoNormasGerais -- § 1º, II, d
  | criacaoExtincaoMinisteriosOrgaosAdmPublica            -- § 1º, II, e (EC 32/2001)
  | militaresForcasArmadasRegime                          -- § 1º, II, f (EC 18/1998)
  deriving Repr, DecidableEq

/-- Verifica legitimidade da iniciativa quando a matéria é privativa do Presidente (Art. 61, § 1º).

Dispositivos: `art61_par1`. -/
def iniciativaRespeitaPrivativaPR (autor : AutorProjetoLei)
    (materiaPrivativa : Option MateriaPrivativaPresidenteArt61) : Bool :=
  match materiaPrivativa with
  | none   => true
  | some _ => decide (autor = .presidenteRepublica)

/-- Requisitos formais da iniciativa popular (Art. 61, § 2º).

Dispositivos: `art61_par2`. -/
structure ProjetoIniciativaPopular where
  eleitoradoNacional : Nat
  assinaturasTotais : Nat
  apoiosPorEstado : List ApoioEstadualIniciativaPopular
  casaProtocolo : CasaCongresso
  deriving Repr, DecidableEq

/-- Dispositivos: `art61_par2`. -/
def iniciativaPopularValidaArt61P2 (p : ProjetoIniciativaPopular) : Prop :=
  p.casaProtocolo = .camaraDeputados ∧
  atingeUmPorCentoNacional p.assinaturasTotais p.eleitoradoNacional ∧
  ((p.apoiosPorEstado.filter apoioEstadualAtingeTresDecimosPorCento).map (·.estadoId)).eraseDups.length ≥ 5

-- === Art. 63: Vedação de Aumento de Despesa ===

/-- Dispositivos: `art63_cpt`, `art63_cpt_inc1`, `art63_cpt_inc2`. -/
inductive OrigemProjetoArt63 where
  | iniciativaGeral
  | iniciativaExclusivaPR (emendaOrcamentariaArt166P3P4 : Bool) -- Art. 63, I
  | servicosAdministrativosCasasTribunaisMP                     -- Art. 63, II
  deriving Repr, DecidableEq

/-- Verifica se emenda que aumenta a despesa prevista é admitida (Art. 63, I e II).

Dispositivos: `art63_cpt`, `art63_cpt_inc1`, `art63_cpt_inc2`. -/
def aumentoDespesaAdmitidoArt63 : OrigemProjetoArt63 → Bool
  | .iniciativaGeral                              => true
  | .iniciativaExclusivaPR true                   => true  -- ressalva do art. 166, §§ 3º e 4º
  | .iniciativaExclusivaPR false                  => false
  | .servicosAdministrativosCasasTribunaisMP      => false

-- === Art. 64: Início na Câmara e Urgência Presidencial ===

/-- Casa em que deve iniciar a discussão e votação segundo os Arts. 61 § 2º e 64, caput.

Dispositivos: `art61_par2`, `art64_cpt`. -/
def exigeInicioNaCamara : AutorProjetoLei → Bool
  | .presidenteRepublica       => true
  | .supremoTribunalFederal    => true
  | .tribunalSuperior          => true
  | .cidadaosIniciativaPopular => true
  | _                          => false

/-- Dispositivos: `art64_par2`. -/
def prazoUrgenciaCasaArt64Dias : Nat := 45
/-- Dispositivos: `art64_par3`. -/
def prazoUrgenciaEmendasSenadoArt64Dias : Nat := 10

/-- Verifica se o pedido de urgência do Presidente produz sobrestamento na Casa (Art. 64, §§ 1º–4º).

Dispositivos: `art64_par1`, `art64_par2`, `art64_par4`. -/
def urgenciaPRSobrestaCasaArt64
    (iniciativaPR : Bool) (ehProjetoCodigo : Bool) (emRecesso : Bool) (diasDecorridos : Nat) : Bool :=
  iniciativaPR && !ehProjetoCodigo && !emRecesso && decide (diasDecorridos > prazoUrgenciaCasaArt64Dias)

-- === Art. 65: Bicameralismo e Revisão ===

/-- Dispositivos: `art65_cpt`, `art65_par1u`. -/
inductive ResultadoCasaRevisora where
  | aprovouSemEmendas
  | rejeitou
  | aprovouComEmendas
  deriving Repr, DecidableEq

/-- Dispositivos: `art65_cpt`, `art65_par1u`. -/
inductive DestinoAposRevisao where
  | enviarSancaoOuPromulgacao
  | arquivar
  | retornarACasaIniciadora
  deriving Repr, DecidableEq

/-- Dispositivos: `art65_cpt`, `art65_par1u`. -/
def destinoAposRevisaoArt65 : ResultadoCasaRevisora → DestinoAposRevisao
  | .aprovouSemEmendas => .enviarSancaoOuPromulgacao
  | .rejeitou          => .arquivar
  | .aprovouComEmendas => .retornarACasaIniciadora

-- === Art. 66: Sanção, Veto e Promulgação (EC 32/2001 e EC 76/2013) ===

/-- Dispositivos: `art66_par1`, `art66_par3`. -/
def prazoSancaoVetoDiasUteis : Nat := 15
/-- Dispositivos: `art66_par1`. -/
def prazoComunicacaoVetoHoras : Nat := 48
/-- Dispositivos: `art66_par4`. -/
def prazoApreciacaoVetoDias : Nat := 30
/-- Dispositivos: `art66_par7`. -/
def prazoPromulgacaoHoras : Nat := 48

/-- Abrangência de um veto parcial segundo o Art. 66, § 2º.

Dispositivos: `art66_par2`. -/
inductive AbrangenciaVetoParcial where
  | textoIntegralArtigo
  | textoIntegralParagrafo
  | textoIntegralInciso
  | textoIntegralAlinea
  | trechoOuPalavraIsolada
  deriving Repr, DecidableEq

/-- O veto parcial só é constitucional sobre texto integral de artigo, parágrafo, inciso ou alínea.

Dispositivos: `art66_par2`. -/
def vetoParcialValidoArt66P2 : AbrangenciaVetoParcial → Bool
  | .trechoOuPalavraIsolada => false
  | _                       => true

/-- Fundamento admitido para veto presidencial (Art. 66, § 1º).

Dispositivos: `art66_par1`. -/
inductive MotivoVetoArt66 where
  | inconstitucionalidade
  | contrarioAoInteressePublico
  deriving Repr, DecidableEq

/-- Decisão presidencial sobre projeto de lei aprovado (Art. 66, caput e §§ 1º–3º).

Dispositivos: `art66_cpt`, `art66_par1`, `art66_par3`. -/
inductive AtoPresidencialArt66 where
  | sancaoExpressa
  | silencioAposPrazo (diasUteisDecorridos : Nat)
  | vetoTotal (motivo : MotivoVetoArt66) (diasUteis : Nat)
  | vetoParcial (motivo : MotivoVetoArt66) (abrangencia : AbrangenciaVetoParcial) (diasUteis : Nat)
  deriving Repr, DecidableEq

/-- Art. 66, § 3º: decorrido o prazo de 15 dias úteis, o silêncio do Presidente importa sanção.

Dispositivos: `art66_cpt`, `art66_par3`. -/
def resultaEmSancaoArt66 : AtoPresidencialArt66 → Bool
  | .sancaoExpressa         => true
  | .silencioAposPrazo dias => decide (dias > prazoSancaoVetoDiasUteis)
  | .vetoTotal _ _          => false
  | .vetoParcial _ _ _      => false

/--
Art. 66, § 4º (EC 76/2013): o veto é apreciado em sessão conjunta e só pode ser rejeitado
pelo voto da maioria absoluta dos Deputados e dos Senadores.

Dispositivos: `art66_par4`.
-/
def vetoRejeitadoArt66P4
    (votosContraVetoDep totalDep votosContraVetoSen totalSen : Nat) : Prop :=
  atingeMaioriaAbsoluta votosContraVetoDep totalDep ∧
  atingeMaioriaAbsoluta votosContraVetoSen totalSen

/-- Desfecho da sessão conjunta que aprecia o veto (Art. 66, §§ 4º e 5º).

Dispositivos: `art66_par5`. -/
inductive DesfechoApreciacaoVeto where
  | vetoMantido
  | projetoEnviadoAoPresidenteParaPromulgacao -- § 5º
  deriving Repr, DecidableEq

/--
Art. 66, § 5º: se o veto não for mantido, isto é, se a maioria absoluta dos Deputados e a dos
Senadores o rejeitarem (§ 4º), o projeto é enviado, para promulgação, ao Presidente da República.

Dispositivos: `art66_par4`, `art66_par5`.
-/
def desfechoApreciacaoVetoArt66P5
    (votosContraVetoDep totalDep votosContraVetoSen totalSen : Nat) : DesfechoApreciacaoVeto :=
  if atingeMaioriaAbsolutaDec votosContraVetoDep totalDep &&
      atingeMaioriaAbsolutaDec votosContraVetoSen totalSen then
    .projetoEnviadoAoPresidenteParaPromulgacao
  else .vetoMantido

/-- Art. 66, § 6º (EC 32/2001): esgotado o prazo de 30 dias sem deliberação, o veto sobresta a pauta.

Dispositivos: `art66_par6`. -/
def vetoSobrestaPautaArt66P6 (diasDesdeRecebimento : Nat) : Bool :=
  decide (diasDesdeRecebimento > prazoApreciacaoVetoDias)

/-- Cadeia subsidiária de promulgação em prazos sucessivos de 48h (Art. 66, § 7º).

Dispositivos: `art66_par7`. -/
inductive AutoridadePromulgadoraLei where
  | presidenteRepublica
  | presidenteSenado
  | vicePresidenteSenado
  deriving Repr, DecidableEq

/-- Dispositivos: `art66_par7`. -/
def autoridadePromulgadoraArt66P7 (horasSemPromulgacaoPR horasSemPromulgacaoPresSF : Nat) :
    AutoridadePromulgadoraLei :=
  if horasSemPromulgacaoPR ≤ prazoPromulgacaoHoras then .presidenteRepublica
  else if horasSemPromulgacaoPresSF ≤ prazoPromulgacaoHoras then .presidenteSenado
  else .vicePresidenteSenado

-- === Art. 67: Irrepetibilidade Relativa de Projeto de Lei Rejeitado ===

/--
Art. 67: matéria de projeto de lei rejeitado só pode voltar na mesma sessão legislativa
mediante proposta da maioria absoluta dos membros de qualquer das Casas do Congresso Nacional.

Dispositivos: `art67_cpt`.
-/
def podeReapresentarPLRejeitadoMesmaSessao
    (proponentesCasa totalMembrosCasa : Nat) : Prop :=
  atingeMaioriaAbsoluta proponentesCasa totalMembrosCasa

-- === Art. 68: Leis Delegadas ===

/-- Art. 68, caput: as leis delegadas são elaboradas pelo Presidente da República, que pede a
delegação ao Congresso Nacional. Nenhum outro legitimado do art. 61 faz esse pedido.

Dispositivos: `art68_cpt`. -/
def pedidoDelegacaoValidoArt68 (solicitante : AutorProjetoLei) : Bool :=
  decide (solicitante = .presidenteRepublica)

/-- Classificação material para aferição das vedações à delegação legislativa (Art. 68, § 1º).

Dispositivos: `art68_par1`, `art68_par1_inc1`, `art68_par1_inc2`, `art68_par1_inc3`. -/
inductive MateriaLeiDelegada where
  | delegavelComum
  | competenciaExclusivaCongressoNacional
  | competenciaPrivativaCamaraOuSenado
  | reservadaALeiComplementar
  | organizacaoJudiciarioMinisterioPublicoCarreiraGarantias -- § 1º, I
  | nacionalidadeCidadaniaDireitosIndividuaisPoliticosEleitorais -- § 1º, II
  | planosPlurianuaisDiretrizesOrcamentariasOrcamentos      -- § 1º, III
  deriving Repr, DecidableEq

/-- Dispositivos: `art68_par1`, `art68_par1_inc1`, `art68_par1_inc2`, `art68_par1_inc3`. -/
def materiaDelegavelArt68P1 : MateriaLeiDelegada → Bool
  | .delegavelComum => true
  | _               => false

/-- Órgão que edita o ato de delegação (Art. 68, § 2º exige o Congresso Nacional, não uma só Casa).

Dispositivos: `art68_par2`. -/
inductive OrgaoEmissorDelegacao where
  | congressoNacional
  | umaSoCasa (casa : CasaCongresso)
  deriving Repr, DecidableEq

/-- Ato de delegação legislativa ao Presidente da República (Art. 68, caput, §§ 1º e 2º).

Dispositivos: `art68_cpt`, `art68_par1`, `art68_par2`. -/
structure DelegacaoLegislativa where
  solicitante : AutorProjetoLei        -- caput: quem pediu a delegação
  forma : EspecieNormativa             -- § 2º: resolução
  emissor : OrgaoEmissorDelegacao      -- § 2º: do Congresso Nacional
  especificaConteudo : Bool            -- § 2º
  especificaTermosDoExercicio : Bool   -- § 2º
  materia : MateriaLeiDelegada         -- § 1º
  deriving Repr, DecidableEq

/-- Art. 68, § 2º: a delegação tem a forma de resolução do Congresso Nacional, que especifica o
conteúdo e os termos do exercício.

Dispositivos: `art68_par2`. -/
def formaDelegacaoValidaArt68P2 (d : DelegacaoLegislativa) : Bool :=
  decide (d.forma = .resolucao) && decide (d.emissor = .congressoNacional) &&
    d.especificaConteudo && d.especificaTermosDoExercicio

/-- Delegação válida (Art. 68): pedido do Presidente (caput), matéria delegável (§ 1º) e forma
do § 2º.

Dispositivos: `art68_cpt`, `art68_par1`, `art68_par2`. -/
def delegacaoValidaArt68 (d : DelegacaoLegislativa) : Bool :=
  pedidoDelegacaoValidoArt68 d.solicitante && materiaDelegavelArt68P1 d.materia &&
    formaDelegacaoValidaArt68P2 d

/-- Art. 68, § 3º: quando o Congresso aprecia o projeto de lei delegada, é vedada qualquer emenda.

Dispositivos: `art68_par3`. -/
structure ApreciacaoCongressoLeiDelegada where
  votacaoUnica : Bool
  houveEmendas : Bool
  deriving Repr, DecidableEq

/-- Dispositivos: `art68_par3`. -/
def apreciacaoLeiDelegadaValidaArt68P3 (a : ApreciacaoCongressoLeiDelegada) : Bool :=
  a.votacaoUnica && !a.houveEmendas

-- === Art. 69: Quórum das Leis Complementares ===

/-- Art. 69: as leis complementares serão aprovadas por maioria absoluta (em cada Casa).

Dispositivos: `art69_cpt`. -/
def aprovadaLeiComplementarArt69
    (votosCamara totalDep votosSenado totalSen : Nat) : Prop :=
  atingeMaioriaAbsoluta votosCamara totalDep ∧
  atingeMaioriaAbsoluta votosSenado totalSen

-- === Teoremas normativos e comparativos (Arts. 61 e 63–69) ===

/-- Dispositivos: `art61_par1`, `art61_par1_inc1`, `art61_par1_inc2`, `art61_par1_inc2_ali1`,
`art61_par1_inc2_ali2`, `art61_par1_inc2_ali3`, `art61_par1_inc2_ali4`, `art61_par1_inc2_ali5`,
`art61_par1_inc2_ali6`. -/
theorem parlamentar_nao_pode_iniciar_materia_privativa_pr (m : MateriaPrivativaPresidenteArt61) :
    iniciativaRespeitaPrivativaPR .membroOuComissaoCamara (some m) = false := rfl

/-- Dispositivos: `art61_par1`, `art61_par1_inc1`, `art61_par1_inc2`, `art61_par1_inc2_ali1`,
`art61_par1_inc2_ali2`, `art61_par1_inc2_ali3`, `art61_par1_inc2_ali4`, `art61_par1_inc2_ali5`,
`art61_par1_inc2_ali6`. -/
theorem presidente_pode_iniciar_materia_privativa_pr (m : MateriaPrivativaPresidenteArt61) :
    iniciativaRespeitaPrivativaPR .presidenteRepublica (some m) = true := rfl

/-- Dispositivos: `art64_par4`. -/
theorem projeto_codigo_nao_sofre_urgencia_pr (d : Nat) :
    urgenciaPRSobrestaCasaArt64 true true false d = false := rfl

/-- Dispositivos: `art64_par4`. -/
theorem recesso_suspende_urgencia_pr (d : Nat) :
    urgenciaPRSobrestaCasaArt64 true false true d = false := rfl

/-- Dispositivos: `art65_par1u`. -/
theorem projeto_emendado_retorna_a_casa_iniciadora :
    destinoAposRevisaoArt65 .aprovouComEmendas = .retornarACasaIniciadora := rfl

/-- Dispositivos: `art66_par2`. -/
theorem veto_parcial_palavra_solta_invalido :
    vetoParcialValidoArt66P2 .trechoOuPalavraIsolada = false := rfl

/-- Dispositivos: `art66_par2`. -/
theorem veto_parcial_inciso_integral_valido :
    vetoParcialValidoArt66P2 .textoIntegralInciso = true := rfl

/-- Dispositivos: `art66_par3`. -/
theorem silencio_pr_16_dias_uteis_importa_sancao :
    resultaEmSancaoArt66 (.silencioAposPrazo 16) = true := rfl

/-- Dispositivos: `art66_par4`. -/
theorem rejeicao_veto_congresso_513_81_valido :
    vetoRejeitadoArt66P4 257 513 41 81 :=
  ⟨camara513_maioriaAbsoluta_257, senado81_maioriaAbsoluta_41⟩

/-- Dispositivos: `art66_par4`. -/
theorem rejeicao_veto_congresso_513_81_falha_senado_40 :
    ¬ vetoRejeitadoArt66P4 300 513 40 81 := by
  intro ⟨_, hsen⟩
  exact senado81_maioriaAbsoluta_40_falha hsen

/--
Art. 66, §§ 4º e 5º: para quaisquer números de votos e de membros, o projeto vetado vai ao
Presidente da República para promulgação exatamente quando o veto é rejeitado pela maioria
absoluta dos Deputados e pela dos Senadores.

Dispositivos: `art66_par4`, `art66_par5`.
-/
theorem veto_vai_a_promulgacao_sse_rejeitado (vd td vs ts : Nat) :
    desfechoApreciacaoVetoArt66P5 vd td vs ts = .projetoEnviadoAoPresidenteParaPromulgacao ↔
      vetoRejeitadoArt66P4 vd td vs ts := by
  unfold desfechoApreciacaoVetoArt66P5 vetoRejeitadoArt66P4
  rw [← atingeMaioriaAbsolutaDec_iff, ← atingeMaioriaAbsolutaDec_iff]
  cases atingeMaioriaAbsolutaDec vd td <;> cases atingeMaioriaAbsolutaDec vs ts <;> simp

/-- Exemplo admitido (Art. 66, § 5º): 257 de 513 Deputados e 41 de 81 Senadores derrubam o veto, e o
projeto segue para promulgação.

Dispositivos: `art66_par5`. -/
theorem veto_derrubado_513_81_segue_para_promulgacao :
    desfechoApreciacaoVetoArt66P5 257 513 41 81 = .projetoEnviadoAoPresidenteParaPromulgacao := rfl

/-- Exemplo barrado (Art. 66, § 5º): com 40 de 81 Senadores o veto é mantido, mesmo com 300
Deputados.

Dispositivos: `art66_par5`. -/
theorem veto_mantido_com_40_senadores :
    desfechoApreciacaoVetoArt66P5 300 513 40 81 = .vetoMantido := rfl

/-- Dispositivos: `art66_par7`. -/
theorem promulgacao_passa_ao_vice_senado_apos_duas_omissoes_48h :
    autoridadePromulgadoraArt66P7 49 49 = .vicePresidenteSenado := rfl

/--
Teorema comparativo sistêmico (Art. 60, § 5º vs. Art. 67):
após rejeição na mesma sessão legislativa, uma PEC nunca pode ser reapresentada,
enquanto um Projeto de Lei pode ser reapresentado por maioria absoluta de qualquer Casa.

Dispositivos: `art60_par5`, `art67_cpt`.
-/
theorem contraste_irrepetibilidade_pec_vs_pl :
    ¬ admissivelIrrepetibilidadePEC .rejeitadaNaMesmaSessao ∧
    podeReapresentarPLRejeitadoMesmaSessao 257 513 := by
  constructor
  · intro h
    cases h
  · exact camara513_maioriaAbsoluta_257

/--
Coerência sistêmica (Art. 62, § 1º, III e Art. 68, § 1º):
matéria reservada à lei complementar é vedada tanto a Medidas Provisórias quanto a Leis Delegadas.

Dispositivos: `art62_par1_inc3`, `art68_par1`.
-/
theorem mp_e_lei_delegada_vedam_materia_lei_complementar :
    materiaVedadaMP .reservadaALeiComplementar = true ∧
    materiaDelegavelArt68P1 .reservadaALeiComplementar = false :=
  ⟨rfl, rfl⟩

/-- Art. 68, § 3º: qualquer emenda invalida a apreciação de lei delegada pelo Congresso.

Dispositivos: `art68_par3`. -/
theorem lei_delegada_nao_admite_emenda :
    apreciacaoLeiDelegadaValidaArt68P3 { votacaoUnica := true, houveEmendas := true } = false := rfl

/-- Art. 68, caput: entre os legitimados do art. 61, só o Presidente da República pede delegação.

Dispositivos: `art68_cpt`. -/
theorem so_o_presidente_pede_delegacao (a : AutorProjetoLei) :
    pedidoDelegacaoValidoArt68 a = true ↔ a = .presidenteRepublica := by
  simp [pedidoDelegacaoValidoArt68]

/-- Art. 68, § 1º, I a III: entre as matérias classificadas, só a comum é delegável.

Dispositivos: `art68_par1`, `art68_par1_inc1`, `art68_par1_inc2`, `art68_par1_inc3`. -/
theorem materia_delegavel_sse_comum (m : MateriaLeiDelegada) :
    materiaDelegavelArt68P1 m = true ↔ m = .delegavelComum := by
  cases m <;> simp [materiaDelegavelArt68P1]

/--
Art. 68, caput, § 1º e § 2º: a delegação vale exatamente quando o Presidente a pediu, a matéria é
delegável e o ato é resolução do Congresso Nacional que especifica conteúdo e termos do exercício.

Dispositivos: `art68_cpt`, `art68_par1`, `art68_par2`.
-/
theorem delegacao_valida_sse (d : DelegacaoLegislativa) :
    delegacaoValidaArt68 d = true ↔
      d.solicitante = .presidenteRepublica ∧ materiaDelegavelArt68P1 d.materia = true ∧
      d.forma = .resolucao ∧ d.emissor = .congressoNacional ∧
      d.especificaConteudo = true ∧ d.especificaTermosDoExercicio = true := by
  simp [delegacaoValidaArt68, pedidoDelegacaoValidoArt68, formaDelegacaoValidaArt68P2, and_assoc]

/-- Art. 68, § 3º: a apreciação pelo Congresso vale exatamente quando é votação única sem emenda.

Dispositivos: `art68_par3`. -/
theorem apreciacao_lei_delegada_valida_sse (a : ApreciacaoCongressoLeiDelegada) :
    apreciacaoLeiDelegadaValidaArt68P3 a = true ↔
      a.votacaoUnica = true ∧ a.houveEmendas = false := by
  simp [apreciacaoLeiDelegadaValidaArt68P3]

/--
Art. 69: toda lei complementar aprovada satisfaz necessariamente maioria simples dos presentes
em ambas as Casas (quando os votos favoráveis são de parlamentares presentes).

Dispositivos: `art69_cpt`.
-/
theorem lei_complementar_aprovada_atinge_maioria_simples
    {vc pc td vs ps ts : Nat}
    (hlc : aprovadaLeiComplementarArt69 vc td vs ts)
    (hvc : vc ≤ pc) (hpc : pc ≤ td)
    (hvs : vs ≤ ps) (hps : ps ≤ ts) :
    atingeMaioriaSimples vc pc ∧ atingeMaioriaSimples vs ps :=
  ⟨ maioriaAbsoluta_implica_maioriaSimples hlc.1 hvc hpc
  , maioriaAbsoluta_implica_maioriaSimples hlc.2 hvs hps ⟩

-- Exemplo construtivo de iniciativa popular válida (Art. 61, § 2º)

private def exemploIniciativaPopularValida : ProjetoIniciativaPopular :=
  { eleitoradoNacional := 150000000
  , assinaturasTotais := 1500000
  , apoiosPorEstado :=
      [ { estadoId := "SP", eleitoradoEstadual := 30000000, assinaturasValidas := 100000 }
      , { estadoId := "MG", eleitoradoEstadual := 16000000, assinaturasValidas := 50000 }
      , { estadoId := "RJ", eleitoradoEstadual := 12000000, assinaturasValidas := 40000 }
      , { estadoId := "BA", eleitoradoEstadual := 11000000, assinaturasValidas := 35000 }
      , { estadoId := "RS", eleitoradoEstadual := 8000000,  assinaturasValidas := 25000 }
      ]
  , casaProtocolo := .camaraDeputados
  }

/-- Dispositivos: `art61_par2`. -/
theorem exemplo_iniciativa_popular_valida :
    iniciativaPopularValidaArt61P2 exemploIniciativaPopularValida := by
  refine ⟨rfl, ⟨by decide, by decide, by decide⟩, by decide⟩

-- Exemplos de delegação (Art. 68): um admitido e quatro barrados

private def delegacaoExemploValida : DelegacaoLegislativa :=
  { solicitante := .presidenteRepublica
  , forma := .resolucao
  , emissor := .congressoNacional
  , especificaConteudo := true
  , especificaTermosDoExercicio := true
  , materia := .delegavelComum
  }

/-- Dispositivos: `art68_cpt`, `art68_par2`. -/
theorem exemplo_delegacao_valida : delegacaoValidaArt68 delegacaoExemploValida = true := rfl

/-- Barrados: pedido de Deputado (caput), decreto legislativo, resolução só da Câmara e delegação
sem os termos do exercício (§ 2º).

Dispositivos: `art68_cpt`, `art68_par2`. -/
theorem exemplos_delegacao_barrada :
    delegacaoValidaArt68
      { delegacaoExemploValida with solicitante := .membroOuComissaoCamara } = false ∧
    delegacaoValidaArt68 { delegacaoExemploValida with forma := .decretoLegislativo } = false ∧
    delegacaoValidaArt68
      { delegacaoExemploValida with emissor := .umaSoCasa .camaraDeputados } = false ∧
    delegacaoValidaArt68
      { delegacaoExemploValida with especificaTermosDoExercicio := false } = false :=
  ⟨rfl, rfl, rfl, rfl⟩

end Constituicao1988.TituloIV.ProcessoLegislativo
