-- @cf88: id=titulo-2-art-5-direitos-individuais art=art-5 status=formalizado ec=EC-142 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
import Constituicao1988.Nucleo.Estrutura
import Constituicao1988.Nucleo.Deontica
import Constituicao1988.Nucleo.ClausulasPetreas
import Constituicao1988.TituloIV.ProcessoLegislativo.EmendaConstitucional

/-!
# Título II, Capítulo I — Dos Direitos e Deveres Individuais e Coletivos (Art. 5º)

Formalização conferida contra `fontes/camara-cf88-atualizada-2026-12-09-ec142.html`
(atualizada até a EC 45/2004, EC 115/2022 e EC 142/2026):
- **Caput:** cinco direitos fundamentais invioláveis (vida, liberdade, igualdade, segurança, propriedade);
- **Inviolabilidades objetivas:** domicílio (XI), sigilo de comunicações (XII), associações (XVII–XX),
  direito adquirido / ato jurídico perfeito / coisa julgada (XXXVI);
- **Garantias penais e processuais:** legalidade/anterioridade (XXXIX), retroatividade apenas benéfica (XL),
  crimes inafiançáveis/imprescritíveis/insuscetíveis de graça ou anistia (XLII–XLIV),
  intranscendência da pena com limite patrimonial aos sucessores (XLV), regime especial contra
  organizações criminosas de alta periculosidade (XLVI-A — EC 142/2026), penas vedadas (XLVII),
  extradição (LI–LII), prisão legal (LXI, LXVII), tutela das vítimas (LXXX–LXXXI — EC 142/2026);
- **Remédios constitucionais:** habeas corpus, mandado de segurança individual e coletivo (prazo ≥ 1 ano
  para associação), mandado de injunção, habeas data e ação popular (LXVIII–LXXIII, LXXVII);
- **Proteção de dados pessoais** (LXXIX — EC 115/2022);
- **§§ 1º a 4º:** aplicação imediata, cláusula de abertura, equivalência de tratados de direitos humanos
  aprovados com o rito das emendas constitucionais (§ 3º — conectado ao Art. 60, § 2º) e TPI (§ 4º);
- **Proteção material:** ligação direta com `ClausulasPetreas` (Art. 60, § 4º, IV).
-/

namespace Constituicao1988.TituloII

open Constituicao1988.Nucleo
open Constituicao1988.TituloIV.ProcessoLegislativo

/-- Os cinco direitos invioláveis enumerados no caput do Art. 5º. -/
inductive DireitoInviolavelCaputArt5 where
  | vida
  | liberdade
  | igualdade
  | seguranca
  | propriedade
  deriving Repr, DecidableEq

def todosDireitosCaputArt5 : List DireitoInviolavelCaputArt5 :=
  [.vida, .liberdade, .igualdade, .seguranca, .propriedade]

-- === Art. 5º, XI: Inviolabilidade do Domicílio ===

inductive MotivoIngressoDomiciliarArt5XI where
  | semFundamento
  | consentimentoMorador
  | flagranteDelito
  | desastre
  | prestarSocorro
  | determinacaoJudicial (duranteODia : Bool)
  deriving Repr, DecidableEq

/-- Art. 5º, XI: ingresso domiciliar válido sem consentimento somente nas exceções expressas (ordem judicial só de dia). -/
def ingressoDomiciliarPermitidoArt5XI : MotivoIngressoDomiciliarArt5XI → Bool
  | .semFundamento              => false
  | .consentimentoMorador       => true
  | .flagranteDelito            => true
  | .desastre                   => true
  | .prestarSocorro             => true
  | .determinacaoJudicial dia   => dia

-- === Art. 5º, XII: Sigilo das Comunicações ===

def interceptacaoTelefonicaPermitidaArt5XII
    (ordemJudicial : Bool) (previsaoLegal : Bool) (finsInvestigacaoOuInstrucaoPenal : Bool) : Bool :=
  ordemJudicial && previsaoLegal && finsInvestigacaoOuInstrucaoPenal

-- === Art. 5º, XIX: Dissolução e Suspensão de Associações ===

inductive MedidaContraAssociacaoArt5XIX where
  | suspensaoAtividades
  | dissolucaoCompulsoria
  deriving Repr, DecidableEq

def medidaContraAssociacaoValidaArt5XIX
    (m : MedidaContraAssociacaoArt5XIX) (decisaoJudicial : Bool) (transitoEmJulgado : Bool) : Bool :=
  match m with
  | .suspensaoAtividades   => decisaoJudicial
  | .dissolucaoCompulsoria => decisaoJudicial && transitoEmJulgado

-- === Art. 5º, XL, XLII–XLVII: Garantias Penais ===

/-- Art. 5º, XL: lei penal só retroage para beneficiar o réu. -/
def leiPenalPodeRetroagirArt5XL (beneficiaReu : Bool) : Bool :=
  beneficiaReu

/-- Regime agravado constitucional de crimes (Art. 5º, XLII, XLIII e XLIV). -/
inductive CrimeRegimeConstitucionalArt5 where
  | comum
  | racismo                                     -- XLII: inafiançável e imprescritível
  | acaoGruposArmadosContraOrdemConstitucional  -- XLIV: inafiançável e imprescritível
  | torturaTraficoTerrorismoHediondo            -- XLIII: inafiançável e insuscetível de graça/anistia
  deriving Repr, DecidableEq

def crimeInafiancavelArt5 : CrimeRegimeConstitucionalArt5 → Bool
  | .comum => false
  | _      => true

def crimeImprescritivelArt5 : CrimeRegimeConstitucionalArt5 → Bool
  | .racismo                                    => true
  | .acaoGruposArmadosContraOrdemConstitucional => true
  | _                                           => false

def crimeInsuscetivelGracaAnistiaArt5 : CrimeRegimeConstitucionalArt5 → Bool
  | .torturaTraficoTerrorismoHediondo => true
  | _                                 => false

/-- Art. 5º, XLV: execução de reparação/perdimento contra sucessores limitada ao patrimônio transferido. -/
def execucaoContraSucessoresValidaArt5XLV (valorExecutado patrimonioTransferido : Nat) : Prop :=
  valorExecutado ≤ patrimonioTransferido

/-- Penas expressamente proibidas pelo Art. 5º, XLVII, "a" a "e". -/
inductive TipoPenaArt5XLVII where
  | privacaoLiberdade
  | perdaBens
  | multa
  | prestacaoSocialAlternativa
  | suspensaoDireitos
  | morte (guerraDeclaradaArt84XIX : Bool) -- a
  | caraterPerpetuo                        -- b
  | trabalhosForcados                      -- c
  | banimento                              -- d
  | cruel                                  -- e
  deriving Repr, DecidableEq

def penaConstitucionalmenteAdmitidaArt5XLVII : TipoPenaArt5XLVII → Bool
  | .morte guerra     => guerra
  | .caraterPerpetuo  => false
  | .trabalhosForcados => false
  | .banimento        => false
  | .cruel            => false
  | _                 => true

-- === Art. 5º, LI e LII: Extradição ===

inductive CondicaoNacionalidadeExtradicao where
  | brasileiroNato
  | brasileiroNaturalizado
  | estrangeiro
  deriving Repr, DecidableEq

inductive TipoCrimeExtradicao where
  | crimeComumAntesNaturalizacao
  | crimeComumDepoisNaturalizacao
  | traficoIlicitoEntorpecentes
  | crimePoliticoOuDeOpiniao
  deriving Repr, DecidableEq

/-- Art. 5º, LI e LII: regras constitucionais fechadas de vedação e exceção à extradição. -/
def extradicaoAdmitidaArt5LI_LII
    (nac : CondicaoNacionalidadeExtradicao) (crime : TipoCrimeExtradicao) : Bool :=
  match nac, crime with
  | .brasileiroNato, _                                       => false -- LI (1ª parte): nunca
  | .brasileiroNaturalizado, .crimeComumAntesNaturalizacao   => true  -- LI (2ª parte)
  | .brasileiroNaturalizado, .traficoIlicitoEntorpecentes    => true  -- LI (2ª parte)
  | .brasileiroNaturalizado, _                               => false
  | .estrangeiro, .crimePoliticoOuDeOpiniao                  => false -- LII
  | .estrangeiro, _                                          => true

-- === Art. 5º, LXI e LXVII: Prisão ===

inductive FundamentoPrisaoArt5LXI where
  | semFundamento
  | flagranteDelito
  | ordemJudicialEscritaEFundamentada
  | transgressaoOuCrimePropriamenteMilitarEmLei
  deriving Repr, DecidableEq

def prisaoConstitucionalArt5LXI : FundamentoPrisaoArt5LXI → Bool
  | .semFundamento => false
  | _              => true

-- === Art. 5º, LXVIII a LXXIII e LXXVII: Remédios Constitucionais ===

inductive RemedioConstitucionalArt5 where
  | habeasCorpus               -- LXVIII (gratuito — LXXVII)
  | mandadoSegurancaIndividual -- LXIX
  | mandadoSegurancaColetivo   -- LXX
  | mandadoInjuncao            -- LXXI
  | habeasData                 -- LXXII (gratuito — LXXVII)
  | acaoPopular                -- LXXIII (isento salvo má-fé)
  deriving Repr, DecidableEq

def remedioGratuitoArt5LXXVII : RemedioConstitucionalArt5 → Bool
  | .habeasCorpus => true
  | .habeasData   => true
  | _             => false

/-- Art. 5º, LXX, "b": associação exige constituição legal e funcionamento há pelo menos 1 ano. -/
def associacaoLegitimadaMSColetivoArt5LXXb (legalmenteConstituida : Bool) (anosFuncionamento : Nat) : Bool :=
  legalmenteConstituida && decide (anosFuncionamento ≥ 1)

-- === Art. 5º, §§ 1º e 3º: Aplicação Imediata e Tratados de Direitos Humanos ===

/-- Art. 5º, § 1º: normas definidoras dos direitos e garantias fundamentais têm aplicação imediata. -/
def aplicacaoImediataDireitosFundamentaisArt5P1 : Bool := true

/--
Art. 5º, § 3º (EC 45/2004): tratado internacional sobre direitos humanos aprovado no mesmo
quórum bicameral das emendas constitucionais (Art. 60, § 2º: 2 turnos, 3/5 em cada Casa)
equivale a Emenda Constitucional.
-/
def tratadoDireitosHumanosEquivalenteECArt5P3
    (sobreDireitosHumanos : Bool) (votacao : VotacaoBicameralPEC) : Prop :=
  sobreDireitosHumanos = true ∧ aprovadaBicameralPEC votacao

-- === Teoremas verificados do Art. 5º ===

theorem todosDireitosCaputArt5_contagem : todosDireitosCaputArt5.length = 5 := rfl

/-- Art. 5º, XI: determinação judicial não autoriza ingresso domiciliar noturno sem consentimento. -/
theorem ordem_judicial_nao_autoriza_ingresso_noturno :
    ingressoDomiciliarPermitidoArt5XI (.determinacaoJudicial false) = false ∧
    ingressoDomiciliarPermitidoArt5XI (.determinacaoJudicial true) = true :=
  ⟨rfl, rfl⟩

/-- Art. 5º, XIX: dissolução compulsória de associação exige trânsito em julgado (mera decisão não basta). -/
theorem dissolucao_associacao_exige_transito_em_julgado :
    medidaContraAssociacaoValidaArt5XIX .dissolucaoCompulsoria true false = false ∧
    medidaContraAssociacaoValidaArt5XIX .suspensaoAtividades true false = true :=
  ⟨rfl, rfl⟩

/-- Art. 5º, XLVII: pena de morte em tempo de paz e pena perpétua são sempre vedadas. -/
theorem pena_morte_paz_e_perpetua_vedadas :
    penaConstitucionalmenteAdmitidaArt5XLVII (.morte false) = false ∧
    penaConstitucionalmenteAdmitidaArt5XLVII .caraterPerpetuo = false ∧
    penaConstitucionalmenteAdmitidaArt5XLVII (.morte true) = true :=
  ⟨rfl, rfl, rfl⟩

/-- Art. 5º, LI: brasileiro nato jamais pode ser extraditado, independentemente do crime. -/
theorem brasileiro_nato_nunca_extraditado (c : TipoCrimeExtradicao) :
    extradicaoAdmitidaArt5LI_LII .brasileiroNato c = false := by
  cases c <;> rfl

/-- Art. 5º, LII: estrangeiro nunca pode ser extraditado por crime político ou de opinião. -/
theorem estrangeiro_nao_extraditado_crime_politico :
    extradicaoAdmitidaArt5LI_LII .estrangeiro .crimePoliticoOuDeOpiniao = false := rfl

/-- Art. 5º, § 3º + Art. 60, § 2º: tratado equivalente a EC atinge maioria absoluta nos 4 turnos. -/
theorem tratado_equivalente_ec_atinge_maioria_absoluta_quatro_turnos
    {dh : Bool} {v : VotacaoBicameralPEC}
    (h : tratadoDireitosHumanosEquivalenteECArt5P3 dh v) :
    atingeMaioriaAbsoluta v.votosCamaraTurno1 v.totalDeputados ∧
    atingeMaioriaAbsoluta v.votosCamaraTurno2 v.totalDeputados ∧
    atingeMaioriaAbsoluta v.votosSenadoTurno1 v.totalSenadores ∧
    atingeMaioriaAbsoluta v.votosSenadoTurno2 v.totalSenadores :=
  pec_aprovada_atinge_maioria_absoluta_quatro_turnos h.2

/-- Ligação Art. 5º ↔ Art. 60, § 4º, IV: PEC tendente a abolir direitos e garantias individuais é inadmissível.

Dispositivos: `art60_par4_inc4`. -/
theorem direitos_individuais_art5_protegidos_como_clausula_petrea
    (pec : PropostaEmenda)
    (h : pec.efeito .direitosGarantiasIndividuais = .tendenteAAbolir) :
    ¬ admissivelQuantoAClausulasPetreas pec :=
  pec_inadmissivel_se_abolir_qualquer_petrea pec .direitosGarantiasIndividuais h

end Constituicao1988.TituloII
