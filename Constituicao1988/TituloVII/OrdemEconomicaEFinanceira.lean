-- @cf88: id=titulo-7-arts-170-a-192-ordem-economica art=arts-170-192 status=formalizado ec=EC-132 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
import Constituicao1988.Nucleo.Estrutura

/-!
# Título VII — Da Ordem Econômica e Financeira (Arts. 170 a 192)

Formalização conferida contra `fontes/camara-cf88-atualizada-2026-12-09-ec142.html`:
- **Capítulo I — Princípios Gerais da Atividade Econômica (Arts. 170–181):**
  - **Art. 170:** valorização do trabalho humano, livre iniciativa e 9 princípios expressos
    (incisos I a IX, EC 6/1995 e EC 42/2003);
  - **Art. 171:** expressamente **revogado pela Emenda Constitucional nº 6, de 1995**;
  - **Arts. 172–175:** capital estrangeiro, exploração econômica estatal excepcional (segurança
    nacional ou relevante interesse coletivo) sem privilégios fiscais (§ 2º), planejamento
    determinante para o setor público e indicativo para o privado (Art. 174) e licitação
    obrigatória na concessão/permissão de serviços públicos (Art. 175);
  - **Arts. 176–177:** propriedade da União sobre jazidas e potenciais hidráulicos, monopólio
    da União sobre petróleo/gás natural/minerais nucleares e CIDE-combustíveis (Art. 177, § 4º,
    com destinação inclusive a subsídio de transporte coletivo pela EC 132/2023);
  - **Arts. 178–181:** transportes, tratamento favorecido a micro e pequenas empresas, turismo
    e requisição estrangeira condicionada à autorização do Poder competente;
- **Capítulo II — Política Urbana (Arts. 182–183):**
  - **Art. 182:** plano diretor obrigatório para cidades com **mais de 20.000 habitantes** (§ 1º),
    desapropriação urbana ordinária em dinheiro (§ 3º) e sanção progressiva com títulos de resgate
    em até **10 anos** (§ 4º, III);
  - **Art. 183:** usucapião especial urbano (área ≤ **250 m²**, posse de **5 anos** ininterruptos
    sem oposição, moradia, sem outro imóvel, uma única vez; vedado sobre imóveis públicos);
- **Capítulo III — Política Agrícola, Fundiária e Reforma Agrária (Arts. 184–191):**
  - **Arts. 184–186:** desapropriação para reforma agrária mediante TDA resgatável em até **20 anos**
    (benfeitorias úteis e necessárias em dinheiro), imunidade da pequena/média propriedade única e
    da propriedade produtiva (Art. 185), e os 4 requisitos simultâneos da função social rural (Art. 186);
  - **Arts. 187–190:** política agrícola, aprovação prévia do Congresso Nacional para alienação/concessão
    de terras públicas **> 2.500 hectares** (salvo reforma agrária — Art. 188, §§ 1º–2º), inegociabilidade
    por **10 anos** dos títulos da reforma agrária (Art. 189);
  - **Art. 191:** usucapião especial rural (área ≤ **50 hectares**, **5 anos** ininterruptos sem oposição,
    produtiva e moradia, sem outro imóvel; vedado sobre imóveis públicos);
- **Capítulo IV — Sistema Financeiro Nacional (Art. 192 — EC 40/2003):** regulação por leis
  complementares abrangendo cooperativas de crédito e capital estrangeiro.
-/

namespace Constituicao1988.TituloVII

open Constituicao1988.Nucleo

-- === Capítulo I: Princípios Gerais e Monopólios ===

/-- Os nove princípios da ordem econômica enumerados no Art. 170, I a IX. -/
inductive PrincipioOrdemEconomicaArt170 where
  | soberaniaNacional
  | propriedadePrivada
  | funcaoSocialPropriedade
  | livreConcorrencia
  | defesaConsumidor
  | defesaMeioAmbiente
  | reducaoDesigualdadesRegionaisESociais
  | buscaPlenoEmprego
  | tratamentoFavorecidoPequenasEmpresas
  deriving Repr, DecidableEq

def todosPrincipiosOrdemEconomicaArt170 : List PrincipioOrdemEconomicaArt170 :=
  [ .soberaniaNacional, .propriedadePrivada, .funcaoSocialPropriedade
  , .livreConcorrencia, .defesaConsumidor, .defesaMeioAmbiente
  , .reducaoDesigualdadesRegionaisESociais, .buscaPlenoEmprego
  , .tratamentoFavorecidoPequenasEmpresas ]

/-- Art. 171: expressamente revogado pela Emenda Constitucional nº 6, de 1995. -/
def vigenciaArt171 : EstadoVigencia :=
  .revogadaPor { numero := 6, ano := 1995 }

/-- Art. 173, § 2º: empresas estatais não podem gozar de privilégios fiscais não extensivos ao setor privado. -/
def privilegioFiscalEstatalPermitidoArt173P2 (extensivoAoSetorPrivado : Bool) : Bool :=
  extensivoAoSetorPrivado

/-- Art. 174: caráter do planejamento estatal segundo o setor. -/
inductive CaraterPlanejamentoArt174 where
  | determinante
  | indicativo
  deriving Repr, DecidableEq

def caraterPlanejamentoPorSetorArt174 (setorPublico : Bool) : CaraterPlanejamentoArt174 :=
  if setorPublico then .determinante else .indicativo

-- === Capítulo II: Política Urbana (Arts. 182 e 183) ===

def limiarHabitantesPlanoDiretorArt182P1 : Nat := 20000
def prazoMaximoTitulosDesapropriacaoUrbanaAnosArt182P4III : Nat := 10
def areaMaximaUsucapiaoUrbanoM2Art183 : Nat := 250
def tempoMinimoUsucapiaoAnosArt183E191 : Nat := 5

/-- Art. 182, § 1º: plano diretor é obrigatório para cidades com mais de 20.000 habitantes. -/
def planoDiretorObrigatorioArt182P1 (habitantes : Nat) : Bool :=
  decide (habitantes > limiarHabitantesPlanoDiretorArt182P1)

/-- Requisitos objetivos da usucapião especial urbana (Art. 183). -/
structure PosseUsucapiaoUrbanoArt183 where
  areaMetrosQuadrados : Nat
  anosPosseIninterruptaSemOposicao : Nat
  utilizaParaMoradia : Bool
  possuiOutroImovel : Bool
  jaReconhecidoAntes : Bool
  imovelPublico : Bool
  deriving Repr, DecidableEq

def atendeUsucapiaoUrbanoArt183 (p : PosseUsucapiaoUrbanoArt183) : Bool :=
  decide (p.areaMetrosQuadrados ≤ areaMaximaUsucapiaoUrbanoM2Art183) &&
  decide (p.anosPosseIninterruptaSemOposicao ≥ tempoMinimoUsucapiaoAnosArt183E191) &&
  p.utilizaParaMoradia &&
  !p.possuiOutroImovel &&
  !p.jaReconhecidoAntes &&
  !p.imovelPublico

-- === Capítulo III: Reforma Agrária e Usucapião Rural (Arts. 184 a 191) ===

def prazoMaximoResgateTDAAnosArt184 : Nat := 20
def limiarHectaresAprovacaoCongressoArt188P1 : Nat := 2500
def prazoInegociabilidadeTituloReformaAnosArt189 : Nat := 10
def areaMaximaUsucapiaoRuralHectaresArt191 : Nat := 50

/-- Art. 185: insuscetibilidade de desapropriação para fins de reforma agrária. -/
def suscetivelDesapropriacaoReformaAgrariaArt185
    (pequenaOuMediaUnica : Bool) (propriedadeProdutiva : Bool) (cumpreFuncaoSocial : Bool) : Bool :=
  !pequenaOuMediaUnica && !propriedadeProdutiva && !cumpreFuncaoSocial

/-- Art. 186: cumprimento simultâneo dos quatro requisitos da função social rural. -/
structure FuncaoSocialRuralArt186 where
  aproveitamentoRacionalAdequado : Bool
  preservacaoMeioAmbienteERecursos : Bool
  observanciaRelacoesTrabalho : Bool
  bemEstarProprietariosETrabalhadores : Bool
  deriving Repr, DecidableEq

def cumpreFuncaoSocialRuralArt186 (f : FuncaoSocialRuralArt186) : Bool :=
  f.aproveitamentoRacionalAdequado &&
  f.preservacaoMeioAmbienteERecursos &&
  f.observanciaRelacoesTrabalho &&
  f.bemEstarProprietariosETrabalhadores

/-- Art. 188, §§ 1º e 2º: alienação/concessão de terras públicas > 2.500 ha exige aprovação do Congresso (salvo reforma agrária). -/
def exigeAprovacaoCongressoTerraPublicaArt188 (areaHectares : Nat) (paraReformaAgraria : Bool) : Bool :=
  !paraReformaAgraria && decide (areaHectares > limiarHectaresAprovacaoCongressoArt188P1)

/-- Requisitos objetivos da usucapião especial rural (Art. 191). -/
structure PosseUsucapiaoRuralArt191 where
  areaHectares : Nat
  anosPosseIninterruptaSemOposicao : Nat
  tornadaProdutivaComMoradia : Bool
  possuiOutroImovel : Bool
  imovelPublico : Bool
  deriving Repr, DecidableEq

def atendeUsucapiaoRuralArt191 (p : PosseUsucapiaoRuralArt191) : Bool :=
  decide (p.areaHectares ≤ areaMaximaUsucapiaoRuralHectaresArt191) &&
  decide (p.anosPosseIninterruptaSemOposicao ≥ tempoMinimoUsucapiaoAnosArt183E191) &&
  p.tornadaProdutivaComMoradia &&
  !p.possuiOutroImovel &&
  !p.imovelPublico

-- === Teoremas verificados do Título VII ===

theorem todosPrincipiosOrdemEconomicaArt170_contagem :
    todosPrincipiosOrdemEconomicaArt170.length = 9 := rfl

/-- Art. 171 foi revogado pela EC 6/1995 e não está vigente. -/
theorem art171_revogado_nao_vigente : vigenciaArt171.vigente = false := rfl

/-- Art. 182, § 1º: município de 20.000 habitantes não é obrigado a ter plano diretor; 20.001 é obrigado. -/
theorem plano_diretor_limiar_20000_art182P1 :
    planoDiretorObrigatorioArt182P1 20000 = false ∧
    planoDiretorObrigatorioArt182P1 20001 = true :=
  ⟨rfl, rfl⟩

/-- Arts. 183, § 3º e 191, parágrafo único: imóvel público jamais é adquirido por usucapião urbano ou rural. -/
theorem imovel_publico_imprescritivel_usucapiao
    (pu : PosseUsucapiaoUrbanoArt183) (pr : PosseUsucapiaoRuralArt191)
    (hu : pu.imovelPublico = true) (hr : pr.imovelPublico = true) :
    atendeUsucapiaoUrbanoArt183 pu = false ∧ atendeUsucapiaoRuralArt191 pr = false := by
  constructor
  · unfold atendeUsucapiaoUrbanoArt183; simp [hu]
  · unfold atendeUsucapiaoRuralArt191; simp [hr]

/-- Art. 185, II: propriedade produtiva nunca é suscetível de desapropriação para reforma agrária. -/
theorem propriedade_produtiva_imune_reforma_agraria (pm fs : Bool) :
    suscetivelDesapropriacaoReformaAgrariaArt185 pm true fs = false := by
  unfold suscetivelDesapropriacaoReformaAgrariaArt185; simp

/-- Art. 188, §§ 1º e 2º: terra pública > 2.500 ha exige Congresso, exceto para reforma agrária. -/
theorem terras_publicas_art188_limiar_e_excecao :
    exigeAprovacaoCongressoTerraPublicaArt188 2500 false = false ∧
    exigeAprovacaoCongressoTerraPublicaArt188 2501 false = true ∧
    exigeAprovacaoCongressoTerraPublicaArt188 5000 true = false :=
  ⟨rfl, rfl, rfl⟩

end Constituicao1988.TituloVII
