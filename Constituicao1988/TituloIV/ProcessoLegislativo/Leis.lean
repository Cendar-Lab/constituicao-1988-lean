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

open Constituicao1988.Nucleo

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

/-- Casa em que deve iniciar a discussão e votação segundo os Arts. 61 § 2º e 64, caput. `false`
quer dizer que a Constituição não exige o início na Câmara, não que o projeto comece no Senado.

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

/-- Art. 64, § 1º: o Presidente da República pode pedir urgência para projeto de sua iniciativa.

Dispositivos: `art64_par1`. -/
def urgenciaSolicitavelArt64P1 (solicitante autorDoProjeto : AutorProjetoLei) : Bool :=
  decide (solicitante = .presidenteRepublica) && decide (autorDoProjeto = .presidenteRepublica)

/-- Etapas com prazo no regime de urgência: a Câmara e depois o Senado, 45 dias cada, "cada qual
sucessivamente" (§ 2º), e a Câmara de novo, 10 dias, para as emendas do Senado (§ 3º).

Dispositivos: `art64_par2`, `art64_par3`. -/
inductive EtapaUrgenciaArt64 where
  | camara
  | senado
  | emendasDoSenado
  deriving Repr, DecidableEq

/-- Dispositivos: `art64_par2`, `art64_par3`. -/
def prazoEtapaUrgenciaArt64 : EtapaUrgenciaArt64 → Nat
  | .camara          => prazoUrgenciaCasaArt64Dias
  | .senado          => prazoUrgenciaCasaArt64Dias
  | .emendasDoSenado => prazoUrgenciaEmendasSenadoArt64Dias

/-- Casa cuja pauta a etapa tranca ("da respectiva Casa", § 2º). As emendas do Senado são apreciadas
pela Câmara (§ 3º).

Dispositivos: `art64_par2`, `art64_par3`. -/
def casaDaEtapaUrgenciaArt64 : EtapaUrgenciaArt64 → CasaCongresso
  | .camara          => .camaraDeputados
  | .senado          => .senadoFederal
  | .emendasDoSenado => .camaraDeputados

/-- **Definição (hipótese interpretativa: alcance do § 4º).** O § 4º diz que "os prazos do § 2º" não
correm no recesso nem se aplicam a projeto de código. O § 3º dá 10 dias para as emendas do Senado,
"observado quanto ao mais o disposto no parágrafo anterior". O texto não diz se o § 4º alcança os 10
dias.

Dispositivos: `art64_par3`, `art64_par4`. -/
inductive LeituraParagrafo4Art64 where
  /-- O § 4º alcança os 10 dias do § 3º, que seguem o regime do § 2º. -/
  | alcancaParagrafo3
  /-- O § 4º fala só dos prazos do § 2º: os 10 dias correm no recesso e valem para código. -/
  | literal
  deriving Repr, DecidableEq

/-- Etapas que o § 4º alcança: as do § 2º em qualquer leitura; a do § 3º, conforme a leitura.

Dispositivos: `art64_par4`. -/
def paragrafo4AlcancaEtapaArt64 : LeituraParagrafo4Art64 → EtapaUrgenciaArt64 → Bool
  | _,                  .camara          => true
  | _,                  .senado          => true
  | .alcancaParagrafo3, .emendasDoSenado => true
  | .literal,           .emendasDoSenado => false

/-- Projeto de lei numa etapa do regime de urgência do art. 64. A linha do tempo começa no primeiro
dia contado da etapa (recebimento do pedido ou do projeto pela Casa); dizer qual é esse dia fica
fora do modelo.

Dispositivos: `art64_par1`, `art64_par2`, `art64_par3`, `art64_par4`. -/
structure UrgenciaArt64 where
  solicitante : AutorProjetoLei     -- § 1º: quem pediu a urgência
  autorDoProjeto : AutorProjetoLei  -- § 1º: "projetos de sua iniciativa"
  ehProjetoCodigo : Bool            -- § 4º
  etapa : EtapaUrgenciaArt64        -- §§ 2º e 3º
  linhaDoTempo : LinhaDoTempo       -- dias da etapa; `true` = recesso
  deriving Repr, DecidableEq

/-- Dias que contam para o prazo da etapa: fora do recesso, se o § 4º alcança a etapa; corridos, se
não.

Dispositivos: `art64_par4`. -/
def diasContadosUrgenciaArt64 (L : LeituraParagrafo4Art64) (u : UrgenciaArt64) : Nat :=
  if paragrafo4AlcancaEtapaArt64 L u.etapa then diasForaDoRecesso u.linhaDoTempo
  else diasCorridos u.linhaDoTempo

/-- **Definição (trancamento pela urgência).** Art. 64, §§ 1º a 4º: com o pedido do Presidente,
passado o prazo da etapa sem manifestação da Casa, a urgência tranca a pauta dela. Projeto de código
fica fora nas etapas que o § 4º alcança.

Dispositivos: `art64_par1`, `art64_par2`, `art64_par3`, `art64_par4`. -/
def urgenciaTrancaArt64 (L : LeituraParagrafo4Art64) (u : UrgenciaArt64) : Bool :=
  urgenciaSolicitavelArt64P1 u.solicitante u.autorDoProjeto &&
    !(u.ehProjetoCodigo && paragrafo4AlcancaEtapaArt64 L u.etapa) &&
    decide (prazoEtapaUrgenciaArt64 u.etapa < diasContadosUrgenciaArt64 L u)

/-- Outra deliberação legislativa na pauta de uma Casa ("todas as demais deliberações", § 2º).

Dispositivos: `art64_par2`. -/
structure DeliberacaoLegislativa where
  casa : CasaCongresso
  temPrazoConstitucionalDeterminado : Bool  -- § 2º: a exceção
  deriving Repr, DecidableEq

/-- Art. 64, § 2º: a deliberação fica sobrestada quando a urgência tranca a pauta da Casa dela e ela
não tem prazo constitucional determinado.

Dispositivos: `art64_par2`, `art64_par3`. -/
def sobrestadaPelaUrgenciaArt64 (L : LeituraParagrafo4Art64) (u : UrgenciaArt64)
    (d : DeliberacaoLegislativa) : Bool :=
  urgenciaTrancaArt64 L u && decide (d.casa = casaDaEtapaUrgenciaArt64 u.etapa) &&
    !d.temPrazoConstitucionalDeterminado

/-- Enunciado da conjectura C-09: a leitura do § 4º não muda quando a urgência tranca a pauta. -/
def independeDaLeituraParagrafo4Art64 : Prop :=
  ∀ u : UrgenciaArt64, urgenciaTrancaArt64 .literal u = urgenciaTrancaArt64 .alcancaParagrafo3 u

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

/-- **Definição (veto válido).** Art. 66, §§ 1º e 2º: o veto, total ou parcial, vale se vier em até
15 dias úteis do recebimento; o parcial, se abranger texto integral de artigo, parágrafo, inciso ou
alínea. O motivo (inconstitucionalidade ou interesse público) já vem restrito pelo tipo
`MotivoVetoArt66`. A comunicação dos motivos em 48 horas fica fora: o texto não diz o que acontece
se ela atrasar.

Dispositivos: `art66_par1`, `art66_par2`. -/
def vetoValidoArt66 : AtoPresidencialArt66 → Bool
  | .vetoTotal _ dias => decide (dias ≤ prazoSancaoVetoDiasUteis)
  | .vetoParcial _ abrangencia dias =>
    decide (dias ≤ prazoSancaoVetoDiasUteis) && vetoParcialValidoArt66P2 abrangencia
  | .sancaoExpressa => false
  | .silencioAposPrazo _ => false

/-- **Definição (hipótese interpretativa: maioria absoluta no § 4º).** O texto diz "maioria absoluta
dos Deputados e Senadores", sem "de cada Casa". `vetoRejeitadoArt66P4` e
`desfechoApreciacaoVetoArt66P5` contam cada Casa em separado.

Dispositivos: `art66_par4`. -/
inductive LeituraMaioriaArt66P4 where
  /-- Maioria absoluta dos Deputados e, em separado, a dos Senadores. É a do modelo. -/
  | porCasa
  /-- Maioria absoluta da soma dos membros das duas Casas. -/
  | somaDasCasas
  deriving Repr, DecidableEq

/-- Rejeição do veto conforme a leitura do § 4º.

Dispositivos: `art66_par4`. -/
def vetoRejeitadoNaLeituraArt66P4 (L : LeituraMaioriaArt66P4)
    (votosContraVetoDep totalDep votosContraVetoSen totalSen : Nat) : Prop :=
  match L with
  | .porCasa => vetoRejeitadoArt66P4 votosContraVetoDep totalDep votosContraVetoSen totalSen
  | .somaDasCasas =>
    atingeMaioriaAbsoluta (votosContraVetoDep + votosContraVetoSen) (totalDep + totalSen)

/-- Enunciado da conjectura C-10: a leitura do § 4º não muda quando o veto cai. -/
def independeDaLeituraMaioriaArt66P4 : Prop :=
  ∀ vd td vs ts : Nat,
    vetoRejeitadoNaLeituraArt66P4 .porCasa vd td vs ts ↔
      vetoRejeitadoNaLeituraArt66P4 .somaDasCasas vd td vs ts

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

/-- **Teorema (início na Câmara).** Art. 64, caput, e art. 61, § 2º: a Constituição exige o início
na Câmara dos Deputados exatamente para os projetos do Presidente da República, do Supremo Tribunal
Federal, dos Tribunais Superiores e da iniciativa popular.

Dispositivos: `art61_par2`, `art64_cpt`. -/
theorem inicio_na_camara_sse (a : AutorProjetoLei) :
    exigeInicioNaCamara a = true ↔
      a = .presidenteRepublica ∨ a = .supremoTribunalFederal ∨ a = .tribunalSuperior ∨
        a = .cidadaosIniciativaPopular := by
  cases a <;> simp [exigeInicioNaCamara]

/-- **Teorema (quem pede urgência).** Art. 64, § 1º: só o Presidente da República pede urgência, e
só para projeto de sua iniciativa.

Dispositivos: `art64_par1`. -/
theorem urgencia_solicitavel_sse (solicitante autor : AutorProjetoLei) :
    urgenciaSolicitavelArt64P1 solicitante autor = true ↔
      solicitante = .presidenteRepublica ∧ autor = .presidenteRepublica := by
  simp [urgenciaSolicitavelArt64P1]

/-- **Teorema (sem pedido do Presidente, sem trancamento).** Art. 64, §§ 1º e 2º: o trancamento só
existe "no caso do § 1º".

Dispositivos: `art64_par1`, `art64_par2`. -/
theorem urgencia_tranca_so_com_pedido_do_presidente (L : LeituraParagrafo4Art64) (u : UrgenciaArt64)
    (h : urgenciaTrancaArt64 L u = true) :
    u.solicitante = .presidenteRepublica ∧ u.autorDoProjeto = .presidenteRepublica := by
  simp only [urgenciaTrancaArt64, Bool.and_eq_true] at h
  exact (urgencia_solicitavel_sse _ _).mp h.1.1

/-- **Teorema (prazo esgotado tranca).** Art. 64, §§ 2º e 3º: com o pedido do Presidente e fora de
projeto de código, a pauta tranca exatamente quando os dias contados passam do prazo da etapa (45
dias em cada Casa, 10 para as emendas do Senado).

Dispositivos: `art64_par2`, `art64_par3`. -/
theorem urgencia_tranca_sse_prazo_esgotado (L : LeituraParagrafo4Art64) (u : UrgenciaArt64)
    (hpedido : urgenciaSolicitavelArt64P1 u.solicitante u.autorDoProjeto = true)
    (hcodigo : u.ehProjetoCodigo = false) :
    urgenciaTrancaArt64 L u = true ↔
      prazoEtapaUrgenciaArt64 u.etapa < diasContadosUrgenciaArt64 L u := by
  simp [urgenciaTrancaArt64, hpedido, hcodigo]

/-- **Teorema (só a respectiva Casa).** Art. 64, §§ 2º e 3º: a urgência só sobresta deliberações da
Casa em que o projeto está na etapa.

Dispositivos: `art64_par2`, `art64_par3`. -/
theorem urgencia_sobresta_so_a_respectiva_casa (L : LeituraParagrafo4Art64) (u : UrgenciaArt64)
    (d : DeliberacaoLegislativa) (h : sobrestadaPelaUrgenciaArt64 L u d = true) :
    d.casa = casaDaEtapaUrgenciaArt64 u.etapa := by
  simp only [sobrestadaPelaUrgenciaArt64, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.1.2

/-- **Teorema (prazo constitucional escapa).** Art. 64, § 2º: deliberação com prazo constitucional
determinado não fica sobrestada pela urgência.

Dispositivos: `art64_par2`. -/
theorem prazo_constitucional_escapa_da_urgencia (L : LeituraParagrafo4Art64) (u : UrgenciaArt64)
    (d : DeliberacaoLegislativa) (h : d.temPrazoConstitucionalDeterminado = true) :
    sobrestadaPelaUrgenciaArt64 L u d = false := by
  simp [sobrestadaPelaUrgenciaArt64, h]

/-- **Teorema (o recesso não conta).** Art. 64, § 4º: nas etapas que o § 4º alcança, dias de recesso
em qualquer ponto da linha do tempo não mudam o trancamento.

*Prova.* A contagem fora do recesso ignora esses dias (`diasForaDoRecesso_com_recesso`).

Dispositivos: `art64_par4`. -/
theorem recesso_nao_conta_no_prazo_de_urgencia (L : LeituraParagrafo4Art64) (u : UrgenciaArt64)
    (a b : LinhaDoTempo) (n : Nat) (h : paragrafo4AlcancaEtapaArt64 L u.etapa = true) :
    urgenciaTrancaArt64 L { u with linhaDoTempo := a ++ List.replicate n true ++ b } =
      urgenciaTrancaArt64 L { u with linhaDoTempo := a ++ b } := by
  simp only [urgenciaTrancaArt64, diasContadosUrgenciaArt64, h, ↓reduceIte,
    diasForaDoRecesso_com_recesso]

/-- **Teorema (código fica fora no § 2º).** Art. 64, §§ 2º e 4º: em qualquer leitura, projeto de
código não tranca a pauta da Câmara nem a do Senado pela urgência.

Dispositivos: `art64_par2`, `art64_par4`. -/
theorem codigo_nao_tranca_nas_etapas_do_par2 (L : LeituraParagrafo4Art64) (u : UrgenciaArt64)
    (hc : u.ehProjetoCodigo = true) (he : u.etapa ≠ .emendasDoSenado) :
    urgenciaTrancaArt64 L u = false := by
  have h : paragrafo4AlcancaEtapaArt64 L u.etapa = true := by
    cases L <;> cases hu : u.etapa <;> simp_all [paragrafo4AlcancaEtapaArt64]
  simp [urgenciaTrancaArt64, hc, h]

/-- **Teorema (o trancamento dura até a votação).** Art. 64, § 2º: "até que se ultime a votação". O
passar do tempo não desfaz o trancamento; só a votação, que muda a etapa.

Dispositivos: `art64_par2`. -/
theorem trancamento_da_urgencia_persiste (L : LeituraParagrafo4Art64) (u : UrgenciaArt64)
    (mais : LinhaDoTempo) (h : urgenciaTrancaArt64 L u = true) :
    urgenciaTrancaArt64 L { u with linhaDoTempo := u.linhaDoTempo ++ mais } = true := by
  have hc := contagens_crescem u.linhaDoTempo mais
  simp only [urgenciaTrancaArt64, diasContadosUrgenciaArt64, Bool.and_eq_true,
    decide_eq_true_eq] at h ⊢
  refine ⟨h.1, ?_⟩
  have hd := h.2
  split at hd <;> simp_all <;> omega

/-- **Teorema (a divergência fica no § 3º).** Art. 64, §§ 3º e 4º: nas etapas da Câmara e do Senado,
as duas leituras do § 4º trancam a pauta nos mesmos casos.

Dispositivos: `art64_par3`, `art64_par4`. -/
theorem leituras_paragrafo4_coincidem_nas_etapas_do_par2 (u : UrgenciaArt64)
    (he : u.etapa ≠ .emendasDoSenado) :
    urgenciaTrancaArt64 .literal u = urgenciaTrancaArt64 .alcancaParagrafo3 u := by
  cases hu : u.etapa <;> simp_all [urgenciaTrancaArt64, diasContadosUrgenciaArt64,
    paragrafo4AlcancaEtapaArt64]

/-- **Teorema (as duas leituras divergem).** Art. 64, §§ 3º e 4º: num projeto de código, com 11 dias
para as emendas do Senado, a leitura literal tranca a pauta da Câmara e a outra não. Refuta a
conjectura C-09.

Dispositivos: `art64_par3`, `art64_par4`. -/
theorem leituras_paragrafo4_art64_divergem : ¬ independeDaLeituraParagrafo4Art64 :=
  fun h => absurd
    (h { solicitante := .presidenteRepublica, autorDoProjeto := .presidenteRepublica,
         ehProjetoCodigo := true, etapa := .emendasDoSenado,
         linhaDoTempo := List.replicate 11 false })
    (by decide)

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

/-- **Teorema (sanção expressa ou tácita).** Art. 66, caput e § 3º: há sanção exatamente quando o
Presidente aquiesce ou fica em silêncio além do prazo. "O prazo de quinze dias" do § 3º é o do § 1º,
em dias úteis: o artigo definido remete a ele.

Dispositivos: `art66_cpt`, `art66_par3`. -/
theorem sancao_sse_expressa_ou_silencio (a : AtoPresidencialArt66) :
    resultaEmSancaoArt66 a = true ↔
      a = .sancaoExpressa ∨
        ∃ dias, a = .silencioAposPrazo dias ∧ prazoSancaoVetoDiasUteis < dias := by
  cases a <;> simp [resultaEmSancaoArt66]

/-- **Teorema (sanção e veto se excluem).** Art. 66, caput, §§ 1º e 3º: nenhum ato do Presidente é,
ao mesmo tempo, sanção e veto válido.

Dispositivos: `art66_cpt`, `art66_par1`, `art66_par3`. -/
theorem sancao_e_veto_se_excluem (a : AtoPresidencialArt66) :
    ¬ (resultaEmSancaoArt66 a = true ∧ vetoValidoArt66 a = true) := by
  cases a <;> simp [resultaEmSancaoArt66, vetoValidoArt66]

/-- **Teorema (veto parcial).** Art. 66, § 2º: o veto parcial vale exatamente quando não recai sobre
trecho ou palavra isolada.

Dispositivos: `art66_par2`. -/
theorem veto_parcial_valido_sse_texto_integral (abrangencia : AbrangenciaVetoParcial) :
    vetoParcialValidoArt66P2 abrangencia = true ↔ abrangencia ≠ .trechoOuPalavraIsolada := by
  cases abrangencia <;> simp [vetoParcialValidoArt66P2]

/-- **Teorema (veto válido).** Art. 66, §§ 1º e 2º: o veto vale exatamente quando é total, em até 15
dias úteis, ou parcial, em até 15 dias úteis e sobre texto integral.

Dispositivos: `art66_par1`, `art66_par2`. -/
theorem veto_valido_sse (a : AtoPresidencialArt66) :
    vetoValidoArt66 a = true ↔
      (∃ motivo dias, a = .vetoTotal motivo dias ∧ dias ≤ prazoSancaoVetoDiasUteis) ∨
        ∃ motivo abrangencia dias, a = .vetoParcial motivo abrangencia dias ∧
          dias ≤ prazoSancaoVetoDiasUteis ∧ abrangencia ≠ .trechoOuPalavraIsolada := by
  cases a with
  | sancaoExpressa => simp [vetoValidoArt66]
  | silencioAposPrazo dias => simp [vetoValidoArt66]
  | vetoTotal motivo dias => simp [vetoValidoArt66, and_assoc]
  | vetoParcial motivo abrangencia dias =>
    simp [vetoValidoArt66, veto_parcial_valido_sse_texto_integral, and_assoc]

/-- **Teorema (trancamento por veto).** Art. 66, §§ 4º e 6º: o veto tranca a pauta exatamente quando
passam os 30 dias do recebimento sem deliberação.

Dispositivos: `art66_par4`, `art66_par6`. -/
theorem veto_tranca_sse_prazo_esgotado (dias : Nat) :
    vetoSobrestaPautaArt66P6 dias = true ↔ prazoApreciacaoVetoDias < dias := by
  simp [vetoSobrestaPautaArt66P6]

/-- **Teorema (o trancamento por veto dura até a votação).** Art. 66, § 6º: "até sua votação final".
O passar do tempo não desfaz o trancamento.

Dispositivos: `art66_par6`. -/
theorem trancamento_por_veto_persiste (dias mais : Nat) (h : vetoSobrestaPautaArt66P6 dias = true) :
    vetoSobrestaPautaArt66P6 (dias + mais) = true := by
  simp [vetoSobrestaPautaArt66P6] at h ⊢
  omega

/-- **Teorema (quem promulga).** Art. 66, § 7º: o Presidente da República promulga nas primeiras 48
horas; depois delas, o Presidente do Senado, nas 48 horas seguintes; depois destas, o
Vice-Presidente do Senado.

Dispositivos: `art66_par7`. -/
theorem quem_promulga (h1 h2 : Nat) :
    (autoridadePromulgadoraArt66P7 h1 h2 = .presidenteRepublica ↔ h1 ≤ prazoPromulgacaoHoras) ∧
    (autoridadePromulgadoraArt66P7 h1 h2 = .presidenteSenado ↔
      prazoPromulgacaoHoras < h1 ∧ h2 ≤ prazoPromulgacaoHoras) ∧
    (autoridadePromulgadoraArt66P7 h1 h2 = .vicePresidenteSenado ↔
      prazoPromulgacaoHoras < h1 ∧ prazoPromulgacaoHoras < h2) := by
  unfold autoridadePromulgadoraArt66P7
  by_cases p1 : h1 ≤ prazoPromulgacaoHoras <;> by_cases p2 : h2 ≤ prazoPromulgacaoHoras <;>
    simp [p1, p2] <;> omega

/-- **Teorema (a leitura por Casa é a mais exigente).** Art. 66, § 4º: quem derruba o veto contando
cada Casa em separado também o derruba somando as duas.

Dispositivos: `art66_par4`. -/
theorem veto_rejeitado_por_casa_implica_soma (vd td vs ts : Nat)
    (h : vetoRejeitadoNaLeituraArt66P4 .porCasa vd td vs ts) :
    vetoRejeitadoNaLeituraArt66P4 .somaDasCasas vd td vs ts := by
  simp only [vetoRejeitadoNaLeituraArt66P4, vetoRejeitadoArt66P4, atingeMaioriaAbsoluta] at h ⊢
  omega

/-- **Teorema (as duas leituras divergem).** Art. 66, § 4º: 300 de 513 Deputados e 40 de 81
Senadores somam maioria absoluta das duas Casas (340 de 594), mas não a dos Senadores. Refuta a
conjectura C-10.

Dispositivos: `art66_par4`. -/
theorem leituras_maioria_art66P4_divergem : ¬ independeDaLeituraMaioriaArt66P4 := by
  intro h
  have hsoma : vetoRejeitadoNaLeituraArt66P4 .somaDasCasas 300 513 40 81 := by
    simp [vetoRejeitadoNaLeituraArt66P4, atingeMaioriaAbsoluta]
  exact rejeicao_veto_congresso_513_81_falha_senado_40 ((h 300 513 40 81).mpr hsoma)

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

/-- Lista cujos elementos são todos iguais tem no máximo um elemento depois de tirar as
repetições. -/
private theorem eraseDups_length_le_one {e : String} :
    ∀ l : List String, (∀ x ∈ l, x = e) → l.eraseDups.length ≤ 1
  | [], _ => by simp
  | a :: resto, h => by
    have ha : a = e := h a (by simp)
    have hvazia : resto.filter (fun b => !b == a) = [] := by
      rw [List.filter_eq_nil_iff]
      intro b hb
      have hb' : b = e := h b (by simp [hb])
      simp [hb', ha]
    rw [List.eraseDups_cons, hvazia]
    simp

/-- **Teorema (um Estado só não basta).** Art. 61, § 2º: se todas as linhas de apoio são do mesmo
Estado, a iniciativa popular não vale, por mais assinaturas que tenha. O texto pede "pelo menos
cinco Estados".

Dispositivos: `art61_par2`. -/
theorem iniciativa_popular_de_um_so_estado_invalida (p : ProjetoIniciativaPopular) (uf : String)
    (h : ∀ a ∈ p.apoiosPorEstado, a.estadoId = uf) :
    ¬ iniciativaPopularValidaArt61P2 p := by
  intro ⟨_, _, hcinco⟩
  have hum : ((p.apoiosPorEstado.filter apoioEstadualAtingeTresDecimosPorCento).map
      (·.estadoId)).eraseDups.length ≤ 1 := by
    apply eraseDups_length_le_one
    intro x hx
    simp only [List.mem_map, List.mem_filter] at hx
    obtain ⟨a, ⟨ha, _⟩, rfl⟩ := hx
    exact h a ha
  omega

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

-- Exemplos de urgência (Art. 64) e de veto (Art. 66): admitidos e barrados

private def urgenciaExemplo : UrgenciaArt64 :=
  { solicitante := .presidenteRepublica
  , autorDoProjeto := .presidenteRepublica
  , ehProjetoCodigo := false
  , etapa := .camara
  , linhaDoTempo := List.replicate 46 false
  }

/-- Admitido (Art. 64, §§ 1º e 2º): urgência pedida pelo Presidente, 46 dias na Câmara sem recesso.
A pauta da Câmara tranca, e uma deliberação dela sem prazo constitucional fica sobrestada.

Dispositivos: `art64_par1`, `art64_par2`. -/
theorem exemplo_urgencia_tranca :
    urgenciaTrancaArt64 .literal urgenciaExemplo = true ∧
    sobrestadaPelaUrgenciaArt64 .literal urgenciaExemplo ⟨.camaraDeputados, false⟩ = true := by
  decide

/-- Barrados (Art. 64, §§ 1º, 2º e 4º): no 45º dia; com 40 dias de sessão e 10 de recesso; com
pedido de Deputado; deliberação do Senado; deliberação com prazo constitucional.

Dispositivos: `art64_par1`, `art64_par2`, `art64_par4`. -/
theorem exemplos_urgencia_barrada :
    urgenciaTrancaArt64 .literal
      { urgenciaExemplo with linhaDoTempo := List.replicate 45 false } = false ∧
    urgenciaTrancaArt64 .literal
      { urgenciaExemplo with
        linhaDoTempo := List.replicate 40 false ++ List.replicate 10 true } = false ∧
    urgenciaTrancaArt64 .literal
      { urgenciaExemplo with solicitante := .membroOuComissaoCamara } = false ∧
    sobrestadaPelaUrgenciaArt64 .literal urgenciaExemplo ⟨.senadoFederal, false⟩ = false ∧
    sobrestadaPelaUrgenciaArt64 .literal urgenciaExemplo ⟨.camaraDeputados, true⟩ = false := by
  decide

/-- Exemplos (Art. 66, §§ 1º e 2º): veto total no 15º dia útil vale e no 16º não; veto parcial de
inciso inteiro vale e de uma palavra não.

Dispositivos: `art66_par1`, `art66_par2`. -/
theorem exemplos_veto_art66 :
    vetoValidoArt66 (.vetoTotal .inconstitucionalidade 15) = true ∧
    vetoValidoArt66 (.vetoTotal .inconstitucionalidade 16) = false ∧
    vetoValidoArt66 (.vetoParcial .contrarioAoInteressePublico .textoIntegralInciso 10) = true ∧
    vetoValidoArt66
      (.vetoParcial .contrarioAoInteressePublico .trechoOuPalavraIsolada 10) = false := by
  decide

end Constituicao1988.TituloIV.ProcessoLegislativo
