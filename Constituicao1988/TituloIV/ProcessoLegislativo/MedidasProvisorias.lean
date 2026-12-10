-- @cf88: id=art-62-medidas-provisorias art=art-62 status=formalizado ec=EC-32 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
import Constituicao1988.Nucleo.Estrutura
import Constituicao1988.Nucleo.Deontica
import Constituicao1988.Nucleo.Prazos
import Constituicao1988.TituloIV.ProcessoLegislativo.Quoruns

/-!
# Medidas Provisórias (Art. 62 — redação da EC 32/2001)

Formalização integral do Art. 62 conferida contra `fontes/camara-cf88-atualizada-2026-12-09-ec142.html`:
- **Caput:** competência do Presidente da República em caso de relevância e urgência
  (conceitos jurídicos abertos modelados explicitamente como `HipoteseInterpretativa`);
- **§ 1º, I (a, b, c, d), II, III, IV:** vedações materiais expressas, incluindo a ressalva
  do art. 167, § 3º (créditos extraordinários);
- **§ 2º:** regra de anterioridade de exercício para impostos (exceto arts. 153 I, II, IV, V e 154 II);
- **§§ 3º, 4º, 6º, 7º:** prazo de 60 dias, prorrogação única por mais 60 dias (máximo 120),
  suspensão durante o recesso e trancamento de pauta após 45 dias;
- **§§ 5º, 8º, 9º:** juízo prévio de pressupostos, início obrigatório na Câmara e comissão mista;
- **§§ 10, 11, 12:** vedação de reedição na mesma sessão legislativa, prazo de 60 dias para decreto
  legislativo e conservação de relações jurídicas, e vigência integral durante PLV até sanção ou veto.
-/

namespace Constituicao1988.TituloIV.ProcessoLegislativo

open Constituicao1988.Nucleo

/-- Premissa interpretativa explícita para os pressupostos abertos do Art. 62, caput.

Dispositivos: `art62_cpt`, `art62_par5`. -/
def hipoteseRelevanciaEUrgenciaArt62 : HipoteseInterpretativa :=
  { identificador := "art-62-relevancia-urgencia"
  , origem := "Art. 62, caput e § 5º (EC 32/2001)"
  , enunciado := "Relevância e urgência são pressupostos constitucionais sujeitos a juízo prévio do Congresso Nacional (§ 5º) e controle judicial excepcional."
  }

/-- Constantes temporais fixadas literalmente pelo Art. 62 (EC 32/2001).

Dispositivos: `art62_par3`. -/
def prazoInicialMPDias : Nat := 60
/-- Dispositivos: `art62_par7`. -/
def prazoProrrogacaoMPDias : Nat := 60
/-- Dispositivos: `art62_par6`. -/
def prazoTrancamentoPautaMPDias : Nat := 45
/-- Dispositivos: `art62_par11`. -/
def prazoDecretoLegislativoMPDias : Nat := 60

/-- Classificação material do objeto de uma Medida Provisória segundo o Art. 62, § 1º.

Dispositivos: `art62_par1`, `art62_par1_inc1`, `art62_par1_inc1_ali1`, `art62_par1_inc1_ali2`,
`art62_par1_inc1_ali3`, `art62_par1_inc1_ali4`, `art62_par1_inc2`, `art62_par1_inc3`,
`art62_par1_inc4`. -/
inductive MateriaMedidaProvisoria where
  | geralPermitida
  | nacionalidadeCidadaniaDireitosPoliticosEleitoral        -- § 1º, I, a
  | direitoPenalProcessualPenalProcessualCivil              -- § 1º, I, b
  | organizacaoJudiciarioMinisterioPublicoCarreiraGarantias -- § 1º, I, c
  | orcamentoPpaLdoCreditos (creditoExtraordinarioArt167P3 : Bool) -- § 1º, I, d
  | detencaoOuSequestroBensPoupancaAtivoFinanceiro          -- § 1º, II
  | reservadaALeiComplementar                               -- § 1º, III
  | disciplinadaEmProjetoPendenteSancaoOuVeto               -- § 1º, IV
  deriving Repr, DecidableEq

/-- Verifica se a matéria é vedada à Medida Provisória segundo o Art. 62, § 1º.

Dispositivos: `art62_par1`, `art62_par1_inc1`, `art62_par1_inc1_ali1`, `art62_par1_inc1_ali2`,
`art62_par1_inc1_ali3`, `art62_par1_inc1_ali4`, `art62_par1_inc2`, `art62_par1_inc3`,
`art62_par1_inc4`. -/
def materiaVedadaMP : MateriaMedidaProvisoria → Bool
  | .geralPermitida                                    => false
  | .orcamentoPpaLdoCreditos true                      => false -- ressalva do art. 167, § 3º
  | .orcamentoPpaLdoCreditos false                     => true
  | .nacionalidadeCidadaniaDireitosPoliticosEleitoral  => true
  | .direitoPenalProcessualPenalProcessualCivil        => true
  | .organizacaoJudiciarioMinisterioPublicoCarreiraGarantias => true
  | .detencaoOuSequestroBensPoupancaAtivoFinanceiro    => true
  | .reservadaALeiComplementar                         => true
  | .disciplinadaEmProjetoPendenteSancaoOuVeto         => true

/-- Tributos excepcionados expressamente pelo Art. 62, § 2º.

Dispositivos: `art62_par2`. -/
inductive ImpostoMedidaProvisoria where
  | impostoImportacaoArt153I
  | impostoExportacaoArt153II
  | ipiArt153IV
  | iofArt153V
  | impostoExtraordinarioGuerraArt154II
  | outroImposto
  deriving Repr, DecidableEq

/-- Indica se o imposto está excepcionado no Art. 62, § 2º.

Dispositivos: `art62_par2`. -/
def ImpostoMedidaProvisoria.excepcionadoArt62P2 : ImpostoMedidaProvisoria → Bool
  | .outroImposto => false
  | _             => true

/--
Regra do Art. 62, § 2º: para imposto não excepcionado, a instituição/majoração por MP
só produz efeito no exercício seguinte (`anoEdicao + 1`) se convertida em lei até o último
dia do ano da edição (`anoConversao = some anoEdicao`).

Dispositivos: `art62_par2`.
-/
def produzEfeitoExercicioSeguinteArt62P2
    (imp : ImpostoMedidaProvisoria) (anoEdicao : Nat) (anoConversao : Option Nat) : Bool :=
  if imp.excepcionadoArt62P2 then true
  else decide (anoConversao = some anoEdicao)

/-- Histórico da matéria na mesma sessão legislativa (Art. 62, § 10).

Dispositivos: `art62_par10`. -/
inductive HistoricoSessaoMP where
  | ineditaNaSessao
  | rejeitadaNaMesmaSessao
  | perdeuEficaciaPorDecursoNaMesmaSessao
  deriving Repr, DecidableEq

/-- Estado de vigência e tramitação de uma Medida Provisória (Art. 62, §§ 3º a 12).

Dispositivos: `art62_cpt`, `art62_par1`, `art62_par3`, `art62_par4`, `art62_par5`, `art62_par7`,
`art62_par8`, `art62_par9`, `art62_par10`, `art62_par12`. -/
structure MedidaProvisoria where
  identificacao : String
  materia : MateriaMedidaProvisoria
  historicoSessao : HistoricoSessaoMP
  pressupostosAtendidos : Bool -- juízo prévio do § 5º (parametrizado explicitamente)
  parecerComissaoMista : Bool  -- exigência do § 9º
  casaInicio : CasaCongresso   -- exigência do § 8º (Câmara dos Deputados)
  diasForaRecesso : Nat        -- §§ 3º e 4º: dias corridos desde a publicação, sem o recesso
  prorrogadaUmaVez : Bool
  projetoLeiConversaoAprovadoPendenteSancao : Bool
  deriving Repr, DecidableEq

/-- Admissibilidade inicial da edição de Medida Provisória (caput, § 1º e § 10).

Dispositivos: `art62_cpt`, `art62_par1`, `art62_par10`. -/
def mpAdmissivelNaEdicao (mp : MedidaProvisoria) : Prop :=
  materiaVedadaMP mp.materia = false ∧
  mp.historicoSessao = .ineditaNaSessao ∧
  mp.pressupostosAtendidos = true

/-- Requisitos procedimentais para deliberação do mérito em plenário (§§ 5º, 8º e 9º).

Dispositivos: `art62_par5`, `art62_par8`, `art62_par9`. -/
def mpAptaADeliberacaoPlenario (mp : MedidaProvisoria) : Prop :=
  mp.pressupostosAtendidos = true ∧
  mp.parecerComissaoMista = true ∧
  mp.casaInicio = .camaraDeputados

/-- Prazo total máximo de vigência ordinária (60 dias, prorrogável uma única vez por mais 60).

Dispositivos: `art62_par3`, `art62_par7`. -/
def prazoLimiteVigenciaMP (prorrogadaUmaVez : Bool) : Nat :=
  if prorrogadaUmaVez then prazoInicialMPDias + prazoProrrogacaoMPDias else prazoInicialMPDias

/-- Indica se a MP entra em regime de urgência com sobrestamento de pauta (Art. 62, § 6º).
Recebe os dias fora do recesso: segue a leitura `LeituraRecessoArt62P6.suspendeComoNoParagrafo3`
(`mpSobrestaPauta_conta_sem_recesso`).

Dispositivos: `art62_par6`. -/
def mpSobrestaPauta (diasForaRecesso : Nat) : Bool :=
  decide (diasForaRecesso > prazoTrancamentoPautaMPDias)

/-- Indica se a MP mantém eficácia vigente segundo os §§ 3º, 7º e 12.

Dispositivos: `art62_par3`, `art62_par4`, `art62_par7`, `art62_par12`. -/
def mpMantemVigencia (mp : MedidaProvisoria) : Bool :=
  mp.projetoLeiConversaoAprovadoPendenteSancao ||
  decide (mp.diasForaRecesso ≤ prazoLimiteVigenciaMP mp.prorrogadaUmaVez)

/--
Art. 62, § 11: não editado o decreto legislativo em até 60 dias após rejeição ou perda de eficácia,
as relações jurídicas constituídas durante a vigência conservam-se regidas pela MP.

Dispositivos: `art62_par11`.
-/
def relacoesJuridicasConservadasArt62P11 (decretoEditado : Bool) (diasAposFimVigencia : Nat) : Bool :=
  !decretoEditado && decide (diasAposFimVigencia > prazoDecretoLegislativoMPDias)

-- Prazos do Art. 62 na linha do tempo (§§ 3º, 4º, 6º e 7º)

/-- **Definição (vigência na linha do tempo).** Art. 62, §§ 3º e 4º: o prazo conta da publicação e
para no recesso. A linha do tempo começa no primeiro dia contado depois da publicação, e o campo
`diasForaRecesso` passa a ser a contagem dela fora do recesso.

Dispositivos: `art62_par3`, `art62_par4`, `art62_par7`, `art62_par12`. -/
def mpVigoraNaLinhaDoTempo (mp : MedidaProvisoria) (linha : LinhaDoTempo) : Bool :=
  mpMantemVigencia { mp with diasForaRecesso := diasForaDoRecesso linha }

/-- **Definição (hipótese interpretativa: recesso nos 45 dias do § 6º).** O § 4º suspende no recesso
"o prazo a que se refere o § 3º", que é o de 60 dias. O § 6º conta 45 dias "de sua publicação" e não
remete ao § 4º. O texto não diz se o recesso também suspende os 45 dias.

Dispositivos: `art62_par4`, `art62_par6`. -/
inductive LeituraRecessoArt62P6 where
  /-- O recesso suspende os 45 dias, como os 60 do § 3º. É a contagem de `mpSobrestaPauta`. -/
  | suspendeComoNoParagrafo3
  /-- O § 4º fala só do prazo do § 3º: os 45 dias correm também no recesso. -/
  | literal
  deriving Repr, DecidableEq

/-- Dias que contam para os 45 do § 6º, conforme a leitura.

Dispositivos: `art62_par6`. -/
def diasContadosArt62P6 : LeituraRecessoArt62P6 → LinhaDoTempo → Nat
  | .suspendeComoNoParagrafo3, linha => diasForaDoRecesso linha
  | .literal, linha => diasCorridos linha

/-- Art. 62, § 6º, na linha do tempo: passados 45 dias da publicação sem apreciação, a medida
provisória tranca a pauta da Casa em que estiver, conforme a leitura do recesso.

Dispositivos: `art62_par6`. -/
def mpTrancaPautaNaLinhaDoTempo (L : LeituraRecessoArt62P6) (linha : LinhaDoTempo) : Bool :=
  mpSobrestaPauta (diasContadosArt62P6 L linha)

/-- Enunciado da conjectura C-08: a leitura do recesso não muda quando a medida provisória tranca a
pauta. -/
def independeDaLeituraRecessoArt62P6 : Prop :=
  ∀ linha : LinhaDoTempo,
    mpTrancaPautaNaLinhaDoTempo .literal linha =
      mpTrancaPautaNaLinhaDoTempo .suspendeComoNoParagrafo3 linha

-- Teoremas verificados do Art. 62

/-- Dispositivos: `art62_par3`, `art62_par7`. -/
theorem mp_prazo_maximo_120_dias :
    prazoLimiteVigenciaMP true = 120 := rfl

/-- Dispositivos: `art62_par3`. -/
theorem mp_prazo_sem_prorrogacao_60_dias :
    prazoLimiteVigenciaMP false = 60 := rfl

/-- Dispositivos: `art62_par1_inc1_ali2`. -/
theorem mp_penal_sempre_vedada (mp : MedidaProvisoria)
    (h : mp.materia = .direitoPenalProcessualPenalProcessualCivil) :
    ¬ mpAdmissivelNaEdicao mp := by
  intro ⟨hmat, _, _⟩
  rw [h] at hmat
  cases hmat

/-- Dispositivos: `art62_par1_inc3`. -/
theorem mp_lei_complementar_sempre_vedada (mp : MedidaProvisoria)
    (h : mp.materia = .reservadaALeiComplementar) :
    ¬ mpAdmissivelNaEdicao mp := by
  intro ⟨hmat, _, _⟩
  rw [h] at hmat
  cases hmat

/-- Dispositivos: `art62_par1_inc1_ali4`. -/
theorem mp_orcamento_comum_vedado :
    materiaVedadaMP (.orcamentoPpaLdoCreditos false) = true := rfl

/-- Dispositivos: `art62_par1_inc1_ali4`. -/
theorem mp_credito_extraordinario_art167_p3_permitido :
    materiaVedadaMP (.orcamentoPpaLdoCreditos true) = false := rfl

/-- Dispositivos: `art62_par10`. -/
theorem mp_rejeitada_nao_reeditavel_mesma_sessao (mp : MedidaProvisoria)
    (h : mp.historicoSessao = .rejeitadaNaMesmaSessao) :
    ¬ mpAdmissivelNaEdicao mp := by
  intro ⟨_, hhist, _⟩
  rw [h] at hhist
  cases hhist

/-- Dispositivos: `art62_par10`. -/
theorem mp_caducada_nao_reeditavel_mesma_sessao (mp : MedidaProvisoria)
    (h : mp.historicoSessao = .perdeuEficaciaPorDecursoNaMesmaSessao) :
    ¬ mpAdmissivelNaEdicao mp := by
  intro ⟨_, hhist, _⟩
  rw [h] at hhist
  cases hhist

/-- Dispositivos: `art62_par6`. -/
theorem mp_tranca_pauta_apos_45_dias (d : Nat) (h : d > 45) :
    mpSobrestaPauta d = true := by
  simp [mpSobrestaPauta, prazoTrancamentoPautaMPDias]
  exact h

/-- Dispositivos: `art62_par6`. -/
theorem mp_nao_tranca_pauta_ate_45_dias (d : Nat) (h : d ≤ 45) :
    mpSobrestaPauta d = false := by
  simp [mpSobrestaPauta, prazoTrancamentoPautaMPDias]
  omega

/-- Dispositivos: `art62_par12`. -/
theorem mp_plv_mantem_vigencia_mesmo_apos_120_dias (mp : MedidaProvisoria)
    (h : mp.projetoLeiConversaoAprovadoPendenteSancao = true) :
    mpMantemVigencia mp = true := by
  simp [mpMantemVigencia, h]

/-- Dispositivos: `art62_par2`. -/
theorem mp_imposto_geral_exige_conversao_mesmo_ano (ano : Nat) :
    produzEfeitoExercicioSeguinteArt62P2 .outroImposto ano (some (ano + 1)) = false := by
  simp [produzEfeitoExercicioSeguinteArt62P2, ImpostoMedidaProvisoria.excepcionadoArt62P2]

/-- Dispositivos: `art62_par2`. -/
theorem mp_imposto_geral_convertida_mesmo_ano_vigora (ano : Nat) :
    produzEfeitoExercicioSeguinteArt62P2 .outroImposto ano (some ano) = true := by
  simp [produzEfeitoExercicioSeguinteArt62P2, ImpostoMedidaProvisoria.excepcionadoArt62P2]

/-- Dispositivos: `art62_par2`. -/
theorem mp_iof_excepcionado_art62_p2 (ano : Nat) :
    produzEfeitoExercicioSeguinteArt62P2 .iofArt153V ano none = true := rfl

/-- Dispositivos: `art62_par11`. -/
theorem mp_relacoes_conservadas_apos_60_dias_sem_decreto :
    relacoesJuridicasConservadasArt62P11 false 61 = true := rfl

-- Teoremas dos prazos na linha do tempo (§§ 3º, 4º, 6º e 7º)

/-- **Teorema (vigência sem projeto de conversão).** Art. 62, §§ 3º, 4º e 7º: sem projeto de lei de
conversão pendente, a medida provisória vigora enquanto os dias fora do recesso não passam de 60, ou
de 120 se prorrogada.

Dispositivos: `art62_par3`, `art62_par4`, `art62_par7`. -/
theorem mp_vigora_sse_dentro_do_prazo (mp : MedidaProvisoria) (linha : LinhaDoTempo)
    (h : mp.projetoLeiConversaoAprovadoPendenteSancao = false) :
    mpVigoraNaLinhaDoTempo mp linha = true ↔
      diasForaDoRecesso linha ≤ prazoLimiteVigenciaMP mp.prorrogadaUmaVez := by
  simp [mpVigoraNaLinhaDoTempo, mpMantemVigencia, h]

/-- **Teorema (o recesso não consome o prazo).** Art. 62, § 4º: dias de recesso, em qualquer ponto
da linha do tempo, não mudam a vigência da medida provisória.

*Prova.* A contagem fora do recesso ignora esses dias (`diasForaDoRecesso_com_recesso`).

Dispositivos: `art62_par4`. -/
theorem mp_recesso_nao_consome_prazo (mp : MedidaProvisoria) (a b : LinhaDoTempo) (n : Nat) :
    mpVigoraNaLinhaDoTempo mp (a ++ List.replicate n true ++ b) =
      mpVigoraNaLinhaDoTempo mp (a ++ b) := by
  simp only [mpVigoraNaLinhaDoTempo, diasForaDoRecesso_com_recesso]

/-- **Teorema (a perda de eficácia é definitiva).** Art. 62, § 3º: sem projeto de conversão
pendente, a medida provisória que perdeu a eficácia não volta a vigorar com o passar do tempo.

*Prova.* A contagem fora do recesso só cresce (`contagens_crescem`).

Dispositivos: `art62_par3`. -/
theorem mp_perda_de_eficacia_definitiva (mp : MedidaProvisoria) (a b : LinhaDoTempo)
    (h : mp.projetoLeiConversaoAprovadoPendenteSancao = false)
    (hperdeu : mpVigoraNaLinhaDoTempo mp a = false) :
    mpVigoraNaLinhaDoTempo mp (a ++ b) = false := by
  have hfora : ¬ diasForaDoRecesso a ≤ prazoLimiteVigenciaMP mp.prorrogadaUmaVez := by
    intro hle
    have hv := (mp_vigora_sse_dentro_do_prazo mp a h).mpr hle
    rw [hperdeu] at hv
    contradiction
  cases hv : mpVigoraNaLinhaDoTempo mp (a ++ b) with
  | false => rfl
  | true =>
    have hle := (mp_vigora_sse_dentro_do_prazo mp (a ++ b) h).mp hv
    exact absurd (Nat.le_trans (contagens_crescem a b).1 hle) hfora

/-- **Teorema (teto de 120 dias).** Art. 62, §§ 3º e 7º: sem projeto de conversão pendente, nenhuma
medida provisória vigora além de 120 dias fora do recesso, com ou sem prorrogação.

Dispositivos: `art62_par3`, `art62_par7`. -/
theorem mp_sem_conversao_nunca_passa_de_120_dias (mp : MedidaProvisoria)
    (h : mp.projetoLeiConversaoAprovadoPendenteSancao = false)
    (hv : mpMantemVigencia mp = true) :
    mp.diasForaRecesso ≤ prazoInicialMPDias + prazoProrrogacaoMPDias := by
  cases hp : mp.prorrogadaUmaVez <;>
    simp [mpMantemVigencia, prazoLimiteVigenciaMP, prazoInicialMPDias, prazoProrrogacaoMPDias,
      h, hp] at hv ⊢ <;>
    omega

/-- **Teorema (a prorrogação acrescenta exatamente 60 dias).** Art. 62, § 7º: "uma única vez por
igual período". Sem projeto de conversão pendente, a prorrogação muda a vigência exatamente do 61º
ao 120º dia fora do recesso.

Dispositivos: `art62_par3`, `art62_par7`. -/
theorem mp_prorrogacao_acrescenta_sessenta_dias (mp : MedidaProvisoria)
    (h : mp.projetoLeiConversaoAprovadoPendenteSancao = false) :
    (mpMantemVigencia { mp with prorrogadaUmaVez := true } = true ∧
      mpMantemVigencia { mp with prorrogadaUmaVez := false } = false) ↔
      prazoInicialMPDias < mp.diasForaRecesso ∧
        mp.diasForaRecesso ≤ prazoInicialMPDias + prazoProrrogacaoMPDias := by
  simp only [mpMantemVigencia, prazoLimiteVigenciaMP, h, Bool.false_or, decide_eq_true_eq,
    decide_eq_false_iff_not, ite_true, Bool.false_eq_true, ite_false]
  omega

/-- A contagem de `mpSobrestaPauta` é a da leitura que suspende os 45 dias no recesso. -/
theorem mpSobrestaPauta_conta_sem_recesso (linha : LinhaDoTempo) :
    mpTrancaPautaNaLinhaDoTempo .suspendeComoNoParagrafo3 linha =
      mpSobrestaPauta (diasForaDoRecesso linha) := rfl

/-- **Teorema (as leituras coincidem sem recesso).** Art. 62, § 6º: se não houve recesso desde a
publicação, as duas leituras trancam a pauta nos mesmos dias, a partir do 46º.

Dispositivos: `art62_par6`. -/
theorem mp_leituras_recesso_coincidem_sem_recesso (L : LeituraRecessoArt62P6) (n : Nat) :
    mpTrancaPautaNaLinhaDoTempo L (List.replicate n false) =
      decide (prazoTrancamentoPautaMPDias < n) := by
  cases L <;>
    simp [mpTrancaPautaNaLinhaDoTempo, diasContadosArt62P6, mpSobrestaPauta,
      diasForaDoRecesso_sem_recesso, diasCorridos]

/-- **Teorema (a leitura literal tranca primeiro).** Art. 62, §§ 4º e 6º: se a medida provisória
tranca a pauta contando os 45 dias sem o recesso, também tranca contando o recesso.

Dispositivos: `art62_par4`, `art62_par6`. -/
theorem mp_leitura_literal_tranca_primeiro (linha : LinhaDoTempo)
    (h : mpTrancaPautaNaLinhaDoTempo .suspendeComoNoParagrafo3 linha = true) :
    mpTrancaPautaNaLinhaDoTempo .literal linha = true := by
  have hle := diasForaDoRecesso_le_diasCorridos linha
  simp [mpTrancaPautaNaLinhaDoTempo, diasContadosArt62P6, mpSobrestaPauta] at h ⊢
  omega

/-- **Teorema (o trancamento dura até a votação).** Art. 62, § 6º: "até que se ultime a votação". Em
qualquer leitura, o passar do tempo não desfaz o trancamento.

Dispositivos: `art62_par6`. -/
theorem mp_trancamento_persiste (L : LeituraRecessoArt62P6) (a b : LinhaDoTempo)
    (h : mpTrancaPautaNaLinhaDoTempo L a = true) :
    mpTrancaPautaNaLinhaDoTempo L (a ++ b) = true := by
  have hc := contagens_crescem a b
  cases L <;> simp [mpTrancaPautaNaLinhaDoTempo, diasContadosArt62P6, mpSobrestaPauta] at h ⊢ <;>
    omega

/-- **Teorema (as duas leituras divergem).** Art. 62, §§ 4º e 6º: com 40 dias de sessão e 10 de
recesso desde a publicação, a leitura literal tranca a pauta e a outra não. Refuta a conjectura
C-08.

Dispositivos: `art62_par4`, `art62_par6`. -/
theorem leituras_recesso_art62P6_divergem : ¬ independeDaLeituraRecessoArt62P6 :=
  fun h => absurd (h (List.replicate 40 false ++ List.replicate 10 true)) (by decide)

-- Teste de não-vacuidade positivo para edição e deliberação

private def mpExemploValida : MedidaProvisoria :=
  { identificacao := "MP-Exemplo-Credito-Extraordinario"
  , materia := .orcamentoPpaLdoCreditos true
  , historicoSessao := .ineditaNaSessao
  , pressupostosAtendidos := true
  , parecerComissaoMista := true
  , casaInicio := .camaraDeputados
  , diasForaRecesso := 30
  , prorrogadaUmaVez := false
  , projetoLeiConversaoAprovadoPendenteSancao := false
  }

/-- Dispositivos: `art62_cpt`, `art62_par5`, `art62_par8`, `art62_par9`. -/
theorem exemplo_mp_valida_admissivel_e_apta :
    mpAdmissivelNaEdicao mpExemploValida ∧ mpAptaADeliberacaoPlenario mpExemploValida :=
  ⟨⟨rfl, rfl, rfl⟩, ⟨rfl, rfl, rfl⟩⟩

/-- Exemplos na linha do tempo (Art. 62, §§ 3º, 4º e 7º): sem prorrogação, a medida provisória
vigora no 60º dia fora do recesso e cai no 61º; 30 dias de recesso no meio não contam; prorrogada,
vigora no 120º dia e cai no 121º.

Dispositivos: `art62_par3`, `art62_par4`, `art62_par7`. -/
theorem exemplos_mp_linha_do_tempo :
    mpVigoraNaLinhaDoTempo mpExemploValida (List.replicate 60 false) = true ∧
    mpVigoraNaLinhaDoTempo mpExemploValida (List.replicate 61 false) = false ∧
    mpVigoraNaLinhaDoTempo mpExemploValida
      (List.replicate 30 false ++ List.replicate 30 true ++ List.replicate 30 false) = true ∧
    mpVigoraNaLinhaDoTempo { mpExemploValida with prorrogadaUmaVez := true }
      (List.replicate 120 false) = true ∧
    mpVigoraNaLinhaDoTempo { mpExemploValida with prorrogadaUmaVez := true }
      (List.replicate 121 false) = false := by
  decide

end Constituicao1988.TituloIV.ProcessoLegislativo
