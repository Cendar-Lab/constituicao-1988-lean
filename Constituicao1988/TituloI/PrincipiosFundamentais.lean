-- @cf88: id=titulo-1-arts-1-a-4 art=arts-1-4 status=formalizado ec=original fonte=camara-cf88-atualizada-2026-12-09-ec142.html
import Constituicao1988.Nucleo.Estrutura
import Constituicao1988.Nucleo.Deontica
import Constituicao1988.Nucleo.ClausulasPetreas

/-!
# Título I — Dos Princípios Fundamentais (Arts. 1º a 4º)

Formalização conferida dispositivo por dispositivo contra o snapshot oficial travado
em `fontes/MANIFESTO.sha256` (`camara-cf88-atualizada-2026-12-09-ec142.html`, redação
original de 05/10/1988 mantida integralmente até a EC 142):

- **Art. 1º (caput, I a V e parágrafo único):** República Federativa do Brasil formada pela
  união indissolúvel dos Estados e Municípios e do Distrito Federal; Estado democrático de
  direito; cinco fundamentos; soberania popular (exercício indireto ou direto).
- **Art. 2º:** Poderes da União (Legislativo, Executivo e Judiciário), independentes e
  harmônicos entre si.
- **Art. 3º (I a IV):** quatro objetivos fundamentais da República, incluindo os cinco
  critérios expressos de vedação à discriminação e a cláusula aberta do inciso IV.
- **Art. 4º (I a X e parágrafo único):** dez princípios das relações internacionais e
  busca da integração econômica, política, social e cultural dos povos da América Latina.
-/

namespace Constituicao1988.TituloI

open Constituicao1988.Nucleo

/-- Entes expressamente listados no caput do Art. 1º cuja união indissolúvel forma a República. -/
def entesFormadoresArt1 : List EnteFederativo :=
  [.estado, .municipio, .distritoFederal]

/-- Estrutura constitucional do caput do Art. 1º. -/
structure ConfiguracaoRepublicaArt1 where
  uniaoIndissoluvel : Bool
  estadoDemocraticoDeDireito : Bool
  entesFormadores : List EnteFederativo
  deriving Repr, DecidableEq

/-- Configuração normativa vigente estabelecida pelo caput do Art. 1º. -/
def republicaFederativaDoBrasil : ConfiguracaoRepublicaArt1 :=
  { uniaoIndissoluvel := true
  , estadoDemocraticoDeDireito := true
  , entesFormadores := entesFormadoresArt1
  }

/-- Fundamentos da República Federativa do Brasil (Art. 1º, I a V). -/
inductive FundamentoRepublica where
  | soberania
  | cidadania
  | dignidadePessoaHumana
  | valoresSociaisTrabalhoLivreIniciativa
  | pluralismoPolitico
  deriving Repr, DecidableEq

def todosFundamentos : List FundamentoRepublica :=
  [ .soberania
  , .cidadania
  , .dignidadePessoaHumana
  , .valoresSociaisTrabalhoLivreIniciativa
  , .pluralismoPolitico
  ]

def FundamentoRepublica.referencia : FundamentoRepublica → RefNormativa
  | .soberania                             => refIncisoCaput 1 1
  | .cidadania                             => refIncisoCaput 1 2
  | .dignidadePessoaHumana                 => refIncisoCaput 1 3
  | .valoresSociaisTrabalhoLivreIniciativa => refIncisoCaput 1 4
  | .pluralismoPolitico                    => refIncisoCaput 1 5

/-- Titular único do poder constituinte e soberano segundo o Art. 1º, parágrafo único. -/
inductive TitularidadePoder where
  | povo
  deriving Repr, DecidableEq

/-- Formas de exercício do poder que emana do povo (Art. 1º, parágrafo único). -/
inductive ExercicioPoderPopular where
  | representantesEleitos
  | diretamenteNosTermosDaConstituicao
  deriving Repr, DecidableEq

def todosExerciciosPoderPopular : List ExercicioPoderPopular :=
  [.representantesEleitos, .diretamenteNosTermosDaConstituicao]

/-- Atributos estruturais da relação entre os Poderes da União (Art. 2º). -/
structure RelacaoPoderesArt2 where
  poderes : List Poder
  independentes : Bool
  harmonicos : Bool
  deriving Repr, DecidableEq

/-- Configuração constitucional exigida pelo Art. 2º. -/
def modeloArt2 : RelacaoPoderesArt2 :=
  { poderes := todosPoderes
  , independentes := true
  , harmonicos := true
  }

/--
Critérios vedados de preconceito ou discriminação no Art. 3º, IV:
cinco critérios expressos mais a cláusula aberta ("e quaisquer outras formas de discriminação").
-/
inductive CriterioVedadoDiscriminacaoArt3IV where
  | origem
  | raca
  | sexo
  | cor
  | idade
  | outraForma (descricao : String)
  deriving Repr, DecidableEq

/-- Os cinco critérios nominados expressamente no Art. 3º, IV. -/
def criteriosExpressosArt3IV : List CriterioVedadoDiscriminacaoArt3IV :=
  [.origem, .raca, .sexo, .cor, .idade]

/-- Objetivos fundamentais da República Federativa do Brasil (Art. 3º, I a IV). -/
inductive ObjetivoFundamental where
  | sociedadeLivreJustaSolidaria
  | desenvolvimentoNacional
  | erradicarPobrezaReduzirDesigualdades
  | promoverBemTodosSemPreconceito
  deriving Repr, DecidableEq

def todosObjetivos : List ObjetivoFundamental :=
  [ .sociedadeLivreJustaSolidaria
  , .desenvolvimentoNacional
  , .erradicarPobrezaReduzirDesigualdades
  , .promoverBemTodosSemPreconceito
  ]

def ObjetivoFundamental.referencia : ObjetivoFundamental → RefNormativa
  | .sociedadeLivreJustaSolidaria         => refIncisoCaput 3 1
  | .desenvolvimentoNacional              => refIncisoCaput 3 2
  | .erradicarPobrezaReduzirDesigualdades => refIncisoCaput 3 3
  | .promoverBemTodosSemPreconceito       => refIncisoCaput 3 4

/-- Princípios que regem a República nas relações internacionais (Art. 4º, I a X). -/
inductive PrincipioRelacoesInternacionais where
  | independenciaNacional
  | prevalenciaDireitosHumanos
  | autodeterminacaoDosPovos
  | naoIntervencao
  | igualdadeEntreEstados
  | defesaDaPaz
  | solucaoPacificaConflitos
  | repudioTerrorismoRacismo
  | cooperacaoEntrePovosProgressoHumanidade
  | concessaoAsiloPolitico
  deriving Repr, DecidableEq

def todosPrincipiosRI : List PrincipioRelacoesInternacionais :=
  [ .independenciaNacional
  , .prevalenciaDireitosHumanos
  , .autodeterminacaoDosPovos
  , .naoIntervencao
  , .igualdadeEntreEstados
  , .defesaDaPaz
  , .solucaoPacificaConflitos
  , .repudioTerrorismoRacismo
  , .cooperacaoEntrePovosProgressoHumanidade
  , .concessaoAsiloPolitico
  ]

def PrincipioRelacoesInternacionais.referencia : PrincipioRelacoesInternacionais → RefNormativa
  | .independenciaNacional                   => refIncisoCaput 4 1
  | .prevalenciaDireitosHumanos              => refIncisoCaput 4 2
  | .autodeterminacaoDosPovos                => refIncisoCaput 4 3
  | .naoIntervencao                          => refIncisoCaput 4 4
  | .igualdadeEntreEstados                   => refIncisoCaput 4 5
  | .defesaDaPaz                             => refIncisoCaput 4 6
  | .solucaoPacificaConflitos                => refIncisoCaput 4 7
  | .repudioTerrorismoRacismo                => refIncisoCaput 4 8
  | .cooperacaoEntrePovosProgressoHumanidade => refIncisoCaput 4 9
  | .concessaoAsiloPolitico                  => refIncisoCaput 4 10

/-- Dimensões da integração dos povos da América Latina previstas no Art. 4º, parágrafo único. -/
inductive DimensaoIntegracaoLatinaArt4PU where
  | economica
  | politica
  | social
  | cultural
  deriving Repr, DecidableEq

def todasDimensoesIntegracaoLatina : List DimensaoIntegracaoLatinaArt4PU :=
  [.economica, .politica, .social, .cultural]

/-- Catálogo das normas-chave do Título I (Arts. 1º a 4º). -/
def normasTituloI : List NormaConstitucional :=
  [ { ref := refCaput 1,          modalidade := .principio, clausulaPetrea := true }
  , { ref := refParagrafoUnico 1, modalidade := .principio, clausulaPetrea := false }
  , { ref := refCaput 2,          modalidade := .definicao, clausulaPetrea := true }
  , { ref := refCaput 3,          modalidade := .principio, clausulaPetrea := false }
  , { ref := refCaput 4,          modalidade := .principio, clausulaPetrea := false }
  , { ref := refParagrafoUnico 4, modalidade := .principio, clausulaPetrea := false }
  ]

-- Propriedades estruturais e normativas verificadas do Título I

theorem todosFundamentos_exaustivo (f : FundamentoRepublica) :
    f ∈ todosFundamentos := by
  cases f <;> simp [todosFundamentos]

theorem todosFundamentos_contagem :
    todosFundamentos.length = 5 := rfl

theorem fundamento_referencia_injetiva (a b : FundamentoRepublica)
    (h : a.referencia = b.referencia) : a = b := by
  cases a <;> cases b <;> first | rfl | (simp [FundamentoRepublica.referencia, refIncisoCaput] at h)

theorem todosExerciciosPoderPopular_exaustivo (e : ExercicioPoderPopular) :
    e ∈ todosExerciciosPoderPopular := by
  cases e <;> simp [todosExerciciosPoderPopular]

theorem entesFormadoresArt1_validos :
    entesFormadoresArt1.all (fun e => decide (e ∈ todosEntesFederativos)) = true := rfl

theorem republica_e_indissoluvel :
    republicaFederativaDoBrasil.uniaoIndissoluvel = true := rfl

theorem modeloArt2_exige_independencia_e_harmonia :
    modeloArt2.independentes = true ∧ modeloArt2.harmonicos = true := ⟨rfl, rfl⟩

theorem modeloArt2_contem_tres_poderes :
    modeloArt2.poderes.length = 3 := rfl

theorem todosObjetivos_exaustivo (o : ObjetivoFundamental) :
    o ∈ todosObjetivos := by
  cases o <;> simp [todosObjetivos]

theorem todosObjetivos_contagem :
    todosObjetivos.length = 4 := rfl

theorem objetivo_referencia_injetiva (a b : ObjetivoFundamental)
    (h : a.referencia = b.referencia) : a = b := by
  cases a <;> cases b <;> first | rfl | (simp [ObjetivoFundamental.referencia, refIncisoCaput] at h)

theorem criteriosExpressosArt3IV_contagem :
    criteriosExpressosArt3IV.length = 5 := rfl

theorem todosPrincipiosRI_exaustivo (p : PrincipioRelacoesInternacionais) :
    p ∈ todosPrincipiosRI := by
  cases p <;> simp [todosPrincipiosRI]

theorem todosPrincipiosRI_contagem :
    todosPrincipiosRI.length = 10 := rfl

theorem principioRI_referencia_injetiva (a b : PrincipioRelacoesInternacionais)
    (h : a.referencia = b.referencia) : a = b := by
  cases a <;> cases b <;> first | rfl | (simp [PrincipioRelacoesInternacionais.referencia, refIncisoCaput] at h)

theorem todasDimensoesIntegracaoLatina_exaustivo (d : DimensaoIntegracaoLatinaArt4PU) :
    d ∈ todasDimensoesIntegracaoLatina := by
  cases d <;> simp [todasDimensoesIntegracaoLatina]

theorem todasDimensoesIntegracaoLatina_contagem :
    todasDimensoesIntegracaoLatina.length = 4 := rfl

theorem todos_artigos_tituloI_validos :
    normasTituloI.all (fun n => n.ref.artigoPermanenteValido) = true := rfl

/--
Ligação formal entre o Art. 2º e o Art. 60, § 4º, III:
qualquer PEC que tenda a abolir a separação dos Poderes é materialmente inadmissível.

Dispositivos: `art60_par4_inc3`.
-/
theorem art2_separacao_protegida_contra_pec
    (pec : PropostaEmenda)
    (h : pec.efeito .separacaoDosPoderes = .tendenteAAbolir) :
    ¬ admissivelQuantoAClausulasPetreas pec :=
  pec_inadmissivel_se_abolir_qualquer_petrea pec .separacaoDosPoderes h

/--
Ligação formal entre o Art. 1º (união indissolúvel da República Federativa) e o Art. 60, § 4º, I:
qualquer PEC que tenda a abolir a forma federativa de Estado é materialmente inadmissível.

Dispositivos: `art60_par4_inc1`.
-/
theorem art1_federacao_protegida_contra_pec
    (pec : PropostaEmenda)
    (h : pec.efeito .formaFederativaEstado = .tendenteAAbolir) :
    ¬ admissivelQuantoAClausulasPetreas pec :=
  pec_inadmissivel_se_abolir_qualquer_petrea pec .formaFederativaEstado h

end Constituicao1988.TituloI
