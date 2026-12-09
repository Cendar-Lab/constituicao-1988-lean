-- @cf88: id=titulo-1-arts-1-a-4 art=arts-1-4 status=esboco ec=original fonte=pendente-captura-oficial
import Constituicao1988.Nucleo.Estrutura
import Constituicao1988.Nucleo.Deontica
import Constituicao1988.Nucleo.ClausulasPetreas

/-!
# Título I — Dos Princípios Fundamentais (Arts. 1º a 4º)

Piloto estrutural da Onda 0 cobrindo:
- Art. 1º: República Federativa do Brasil, fundamentos (I a V) e soberania popular (parágrafo único);
- Art. 2º: Poderes da União (Legislativo, Executivo e Judiciário), independentes e harmônicos;
- Art. 3º: Objetivos fundamentais da República (I a IV);
- Art. 4º: Princípios das relações internacionais (I a X) e integração latino-americana (parágrafo único).

Estado: `esboco` (aguarda trava SHA-256 da fonte oficial compilada do Planalto na Onda 1
para elevação ao status `formalizado`).
-/

namespace Constituicao1988.TituloI

open Constituicao1988.Nucleo

/-- Fundamentos da República Federativa do Brasil (Art. 1º, I a V). -/
inductive FundamentoRepublica where
  | soberania
  | cidadania
  | dignidadePessoaHumana
  | valoresSociaisTrabalhoLivreIniciativa
  | pluralismoPolitico
  deriving Repr, DecidableEq, BEq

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

/-- Formas de exercício do poder que emana do povo (Art. 1º, parágrafo único). -/
inductive ExercicioPoderPopular where
  | representantesEleitos
  | diretamenteNosTermosDaConstituicao
  deriving Repr, DecidableEq, BEq

/-- Atributos estruturais da relação entre os Poderes da União (Art. 2º). -/
structure RelacaoPoderesArt2 where
  independentes : Bool
  harmonicos : Bool
  deriving Repr, DecidableEq, BEq

/-- Configuração constitucional exigida pelo Art. 2º. -/
def modeloArt2 : RelacaoPoderesArt2 :=
  { independentes := true, harmonicos := true }

/-- Objetivos fundamentais da República Federativa do Brasil (Art. 3º, I a IV). -/
inductive ObjetivoFundamental where
  | sociedadeLivreJustaSolidaria
  | desenvolvimentoNacional
  | erradicarPobrezaReduzirDesigualdades
  | promoverBemTodosSemPreconceito
  deriving Repr, DecidableEq, BEq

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
  deriving Repr, DecidableEq, BEq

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

/-- Catálogo das normas-chave do Título I (Arts. 1º a 4º). -/
def normasTituloI : List NormaConstitucional :=
  [ { ref := refCaput 1,            modalidade := .principio, clausulaPetrea := true }
  , { ref := refParagrafoUnico 1,   modalidade := .principio, clausulaPetrea := false }
  , { ref := refCaput 2,            modalidade := .definicao, clausulaPetrea := true }
  , { ref := refCaput 3,            modalidade := .principio, clausulaPetrea := false }
  , { ref := refCaput 4,            modalidade := .principio, clausulaPetrea := false }
  , { ref := refParagrafoUnico 4,   modalidade := .principio, clausulaPetrea := false }
  ]

-- Propriedades verificadas do Título I

theorem todosFundamentos_exaustivo (f : FundamentoRepublica) :
    f ∈ todosFundamentos := by
  cases f <;> simp [todosFundamentos]

theorem todosFundamentos_contagem :
    todosFundamentos.length = 5 := rfl

theorem todosObjetivos_exaustivo (o : ObjetivoFundamental) :
    o ∈ todosObjetivos := by
  cases o <;> simp [todosObjetivos]

theorem todosObjetivos_contagem :
    todosObjetivos.length = 4 := rfl

theorem todosPrincipiosRI_exaustivo (p : PrincipioRelacoesInternacionais) :
    p ∈ todosPrincipiosRI := by
  cases p <;> simp [todosPrincipiosRI]

theorem todosPrincipiosRI_contagem :
    todosPrincipiosRI.length = 10 := rfl

theorem todos_artigos_tituloI_validos :
    normasTituloI.all (fun n => n.ref.artigoPermanenteValido) = true := rfl

/--
Ligação formal entre o Art. 2º e o Art. 60, § 4º, III:
qualquer PEC que tenda a abolir a separação dos Poderes é materialmente inadmissível.
-/
theorem art2_separacao_protegida_contra_pec
    (pec : PropostaEmenda)
    (h : pec.efeito .separacaoDosPoderes = .tendenteAAbolir) :
    ¬ admissivelQuantoAClausulasPetreas pec :=
  pec_inadmissivel_se_abolir_qualquer_petrea pec .separacaoDosPoderes h

/--
Ligação formal entre o Art. 1º (República Federativa) e o Art. 60, § 4º, I:
qualquer PEC que tenda a abolir a forma federativa de Estado é materialmente inadmissível.
-/
theorem art1_federacao_protegida_contra_pec
    (pec : PropostaEmenda)
    (h : pec.efeito .formaFederativaEstado = .tendenteAAbolir) :
    ¬ admissivelQuantoAClausulasPetreas pec :=
  pec_inadmissivel_se_abolir_qualquer_petrea pec .formaFederativaEstado h

end Constituicao1988.TituloI
