-- @cf88: id=titulo-2-arts-12-a-17-nacionalidade-politicos art=arts-12-17 status=formalizado ec=EC-142 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
import Constituicao1988.Nucleo.Estrutura
import Constituicao1988.Nucleo.ClausulasPetreas
import Constituicao1988.TituloII.DireitosEGarantiasIndividuais

/-!
# Título II, Capítulos III, IV e V — Nacionalidade, Direitos Políticos e Partidos (Arts. 12 a 17)

Formalização conferida contra `fontes/camara-cf88-atualizada-2026-12-09-ec142.html`:
- **Art. 12 (ECR 3/1994, EC 23/1999, EC 54/2007, EC 131/2023):**
  - brasileiros natos (I, a–c) e naturalizados (II, a: 1 ano de residência para países de língua
    portuguesa; II, b: > 15 anos ininterruptos sem condenação penal);
  - 7 cargos privativos de brasileiro nato (§ 3º, I–VII);
  - perda da nacionalidade pós-EC 131/2023 (§ 4º, I–II, com proteção absoluta contra apatridia)
    e possibilidade de reaquisição após renúncia (§ 5º);
- **Art. 13:** língua portuguesa e 4 símbolos nacionais (bandeira, hino, armas e selo);
- **Art. 14 (ECR 4/1994, EC 16/1997, EC 111/2021):**
  - sufrágio universal, plebiscito, referendo e iniciativa popular;
  - alistamento e voto (obrigatório, facultativo e inalistável);
  - condições de elegibilidade e idades mínimas exatas (35, 30, 21 e 18 anos);
  - reeleição para 1 único período subsequente (§ 5º), desincompatibilização 6 meses (§ 6º),
    inelegibilidade reflexa até 2º grau (§ 7º), militar alistável < 10 vs. > 10 anos (§ 8º),
    AIME em 15 dias (§ 10) e consultas populares locais em 90 dias (§§ 12–13);
- **Art. 15 (EC 142/2026):** vedação de cassação de direitos políticos e 6 hipóteses taxativas de
  perda ou suspensão (incluindo o inciso III-A da EC 142/2026: prisão provisória durante o recolhimento);
- **Art. 16 (EC 4/1993):** anualidade eleitoral (não se aplica à eleição até 1 ano da vigência);
- **Art. 17 (EC 97/2017, EC 111/2021, EC 117/2022, EC 133/2024):**
  - autonomia partidária, vedação de coligações proporcionais (§ 1º) e paramilitar (§ 4º);
  - cláusula de desempenho (§ 3º, I e II: 3% nacional em ≥ 1/3 UFs com ≥ 2% cada OU ≥ 15 dep em ≥ 1/3 UFs);
  - fidelidade partidária com perda de mandato salvo anuência/justa causa (§ 6º);
  - cotas constitucionais: ≥ 5% fundo partidário mulheres (§ 7º), recursos e tempo de propaganda das
    candidatas ≥ 30% e ≥ a proporção de candidatas (§ 8º) e ≥ 30% dos recursos de campanha para
    candidaturas de pessoas pretas e pardas (§ 9º — EC 133/2024).
-/

namespace Constituicao1988.TituloII

open Constituicao1988.Nucleo

-- === Art. 12 e Art. 13: Nacionalidade e Símbolos ===

inductive StatusNacionalidadeArt12 where
  | brasileiroNato
  | brasileiroNaturalizado
  | estrangeiro
  deriving Repr, DecidableEq

/-- Critérios de aquisição originária de nacionalidade brasileira (Art. 12, I, a–c, EC 54/2007). -/
structure CriteriosNatoArt12I where
  nascidoNoBrasil : Bool
  paisEstrangeirosAServicoDeSeuPais : Bool
  paiOuMaeBrasileiro : Bool
  genitorAServicoDoBrasil : Bool
  registradoEmReparticaoBrasileira : Bool
  resideNoBrasilEOptouAposMaioridade : Bool
  deriving Repr, DecidableEq

def ehBrasileiroNatoArt12I (c : CriteriosNatoArt12I) : Bool :=
  (c.nascidoNoBrasil && !c.paisEstrangeirosAServicoDeSeuPais) ||             -- I, a
  (c.paiOuMaeBrasileiro && c.genitorAServicoDoBrasil) ||                     -- I, b
  (c.paiOuMaeBrasileiro && (c.registradoEmReparticaoBrasileira || c.resideNoBrasilEOptouAposMaioridade)) -- I, c

/-- Naturalização extraordinária do Art. 12, II, "b" (ECR 3/1994): > 15 anos ininterruptos sem condenação penal. -/
def atendeNaturalizacaoExtraordinariaArt12IIb
    (anosResidenciaIninterrupta : Nat) (semCondenacaoPenal : Bool) (requereu : Bool) : Bool :=
  decide (anosResidenciaIninterrupta > 15) && semCondenacaoPenal && requereu

/-- Os sete cargos privativos de brasileiro nato (Art. 12, § 3º, I a VII — EC 23/1999). -/
inductive CargoPrivativoBrasileiroNatoArt12P3 where
  | presidenteEVicePresidenteRepublica -- I
  | presidenteCamaraDeputados          -- II
  | presidenteSenadoFederal            -- III
  | ministroSTF                        -- IV
  | carreiraDiplomatica                -- V
  | oficialForcasArmadas               -- VI
  | ministroEstadoDefesa               -- VII (EC 23/1999)
  deriving Repr, DecidableEq

def todosCargosPrivativosNato : List CargoPrivativoBrasileiroNatoArt12P3 :=
  [ .presidenteEVicePresidenteRepublica, .presidenteCamaraDeputados
  , .presidenteSenadoFederal, .ministroSTF, .carreiraDiplomatica
  , .oficialForcasArmadas, .ministroEstadoDefesa ]

def podeOcuparCargoPrivativoNatoArt12P3 : StatusNacionalidadeArt12 → Bool
  | .brasileiroNato => true
  | _               => false

/--
Perda da nacionalidade brasileira pós-EC 131/2023 (Art. 12, § 4º, I e II):
- inciso I: cancelamento judicial de naturalização por fraude ou atentado à ordem constitucional;
- inciso II: pedido expresso de renúncia, **vedada se acarretar apatridia**.
-/
inductive PedidoPerdaNacionalidadeEC131 where
  | cancelamentoJudicialNaturalizacao (ehNaturalizado fraudeOuAtentadoOrdem : Bool)
  | pedidoExpressoRenuncia (acarretariaApatridia : Bool)
  deriving Repr, DecidableEq

def perdaNacionalidadePermitidaEC131 : PedidoPerdaNacionalidadeEC131 → Bool
  | .cancelamentoJudicialNaturalizacao nat motivo => nat && motivo
  | .pedidoExpressoRenuncia apatridia             => !apatridia

/-- Os quatro símbolos nacionais do Art. 13, § 1º. -/
inductive SimboloNacionalArt13P1 where
  | bandeira
  | hino
  | armas
  | selo
  deriving Repr, DecidableEq

def todosSimbolosNacionaisArt13P1 : List SimboloNacionalArt13P1 :=
  [.bandeira, .hino, .armas, .selo]

-- === Art. 14, Art. 15 e Art. 16: Direitos Políticos ===

inductive InstrumentoSoberaniaPopularArt14 where
  | plebiscito
  | referendo
  | iniciativaPopular
  deriving Repr, DecidableEq

inductive RegimeVotoArt14 where
  | inalistavel
  | facultativo
  | obrigatorio
  deriving Repr, DecidableEq

/-- Classificação constitucional exata de alistamento e voto (Art. 14, §§ 1º e 2º). -/
def regimeAlistamentoEVotoArt14
    (nacionalidade : StatusNacionalidadeArt12) (conscrito : Bool) (alfabetizado : Bool) (idade : Nat) :
    RegimeVotoArt14 :=
  match nacionalidade with
  | .estrangeiro => .inalistavel
  | _ =>
    if conscrito || idade < 16 then .inalistavel
    else if !alfabetizado || idade < 18 || idade > 70 then .facultativo
    else .obrigatorio

/-- Cargos eletivos e respectivas idades mínimas constitucionais (Art. 14, § 3º, VI, "a" a "d"). -/
inductive CargoEletivoArt14 where
  | presidenteOuViceRepublica
  | senador
  | governadorOuVice
  | deputadoFederal
  | deputadoEstadualOuDistrital
  | prefeitoOuVice
  | juizDePaz
  | vereador
  deriving Repr, DecidableEq

def idadeMinimaElegibilidadeArt14P3VI : CargoEletivoArt14 → Nat
  | .presidenteOuViceRepublica => 35 -- a
  | .senador                   => 35 -- a
  | .governadorOuVice          => 30 -- b
  | .deputadoFederal           => 21 -- c
  | .deputadoEstadualOuDistrital => 21 -- c
  | .prefeitoOuVice            => 21 -- c
  | .juizDePaz                 => 21 -- c
  | .vereador                  => 18 -- d

/-- Verifica elegibilidade básica segundo Art. 14, §§ 3º e 4º. -/
structure CandidatoArt14 where
  nacionalidade : StatusNacionalidadeArt12
  plenoExercicioDireitosPoliticos : Bool
  alistadoEleitor : Bool
  domicilioEleitoralNaCircunscricao : Bool
  filiacaoPartidaria : Bool
  alfabetizado : Bool
  conscrito : Bool
  idade : Nat
  deriving Repr, DecidableEq

def elegivelParaCargoArt14 (cand : CandidatoArt14) (cargo : CargoEletivoArt14) : Bool :=
  let nacValida := match cand.nacionalidade with
    | .estrangeiro => false
    | .brasileiroNaturalizado =>
        match cargo with
        | .presidenteOuViceRepublica => false -- Art. 12, § 3º, I
        | _ => true
    | .brasileiroNato => true
  nacValida &&
  cand.plenoExercicioDireitosPoliticos &&
  cand.alistadoEleitor &&
  cand.domicilioEleitoralNaCircunscricao &&
  cand.filiacaoPartidaria &&
  cand.alfabetizado &&
  !cand.conscrito &&
  decide (cand.idade ≥ idadeMinimaElegibilidadeArt14P3VI cargo)

/-- Art. 14, § 6º: desincompatibilização de chefes do Executivo até 6 meses antes do pleito. -/
def prazoDesincompatibilizacaoMesesArt14P6 : Nat := 6

/-- Art. 14, § 10: prazo de 15 dias da diplomação para ação de impugnação de mandato eletivo. -/
def prazoImpugnacaoMandatoDiasArt14P10 : Nat := 15

/-- Art. 15 (atualizado pela EC 142/2026): cassação vedada; 6 hipóteses taxativas de perda/suspensão. -/
inductive HipotesePerdaOuSuspensaoDireitosPoliticosArt15 where
  | cancelamentoNaturalizacaoSentencaTransitada   -- I
  | incapacidadeCivilAbsoluta                     -- II
  | condenacaoCriminalTransitadaEnquantoEfeitos   -- III
  | prisaoProvisoriaDuranteRecolhimento           -- III-A (EC 142/2026)
  | recusaObrigacaoTodosEPrestacaoAlternativa     -- IV (art. 5º, VIII)
  | improbidadeAdministrativa                     -- V (art. 37, § 4º)
  deriving Repr, DecidableEq

def todasHipotesesArt15 : List HipotesePerdaOuSuspensaoDireitosPoliticosArt15 :=
  [ .cancelamentoNaturalizacaoSentencaTransitada
  , .incapacidadeCivilAbsoluta
  , .condenacaoCriminalTransitadaEnquantoEfeitos
  , .prisaoProvisoriaDuranteRecolhimento
  , .recusaObrigacaoTodosEPrestacaoAlternativa
  , .improbidadeAdministrativa ]

def cassacaoDireitosPoliticosPermitidaArt15 : Bool := false

/-- Art. 16 (EC 4/1993): anualidade eleitoral — lei só se aplica se houver mais de 365 dias (1 ano) até a eleição. -/
def leiEleitoralAplicaAEleicaoArt16 (diasEntreVigenciaEEleicao : Nat) : Bool :=
  decide (diasEntreVigenciaEEleicao > 365)

-- === Art. 17: Partidos Políticos (EC 97/2017, EC 111/2021, EC 117/2022, EC 133/2024) ===

/-- Art. 17, § 1º (EC 97/2017): coligações permitidas nas majoritárias e vedadas nas proporcionais. -/
inductive TipoEleicaoColigacao where
  | majoritaria
  | proporcional
  deriving Repr, DecidableEq

def coligacaoPermitidaArt17P1 : TipoEleicaoColigacao → Bool
  | .majoritaria  => true
  | .proporcional => false

/--
Cláusula de desempenho partidário do Art. 17, § 3º, I e II (EC 97/2017):
acesso a fundo partidário e rádio/TV gratuitos se o partido atingir:
- I: ≥ 3% dos votos válidos nacionais para CD distribuídos em ≥ 1/3 das UFs com ≥ 2% em cada; OU
- II: ≥ 15 Deputados Federais eleitos distribuídos em ≥ 1/3 das UFs.
-/
structure DesempenhoPartidoArt17P3 where
  votosValidosNacionais : Nat
  votosPartidoNacional : Nat
  totalUnidadesFederacao : Nat
  ufsComPeloMenos2PorCento : Nat
  deputadosFederaisEleitos : Nat
  ufsComDeputadoEleito : Nat
  deriving Repr, DecidableEq

def atingeClausulaDesempenhoArt17P3 (d : DesempenhoPartidoArt17P3) : Prop :=
  d.totalUnidadesFederacao > 0 ∧
  ((d.votosValidosNacionais > 0 ∧
    100 * d.votosPartidoNacional ≥ 3 * d.votosValidosNacionais ∧
    3 * d.ufsComPeloMenos2PorCento ≥ d.totalUnidadesFederacao) ∨
   (d.deputadosFederaisEleitos ≥ 15 ∧
    3 * d.ufsComDeputadoEleito ≥ d.totalUnidadesFederacao))

/-- Art. 17, § 7º (EC 117/2022): mínimo de 5% do fundo partidário para participação política das mulheres. -/
def cumpreCotaFundoPartidarioMulheresArt17P7 (aplicadoMulheres totalFundoPartidario : Nat) : Prop :=
  100 * aplicadoMulheres ≥ 5 * totalFundoPartidario

/--
**Definição 1 (piso das candidatas).** Art. 17, § 8º (EC 117/2022): "deverão ser de no mínimo 30% (trinta
por cento), proporcional ao número de candidatas".

Leitura adotada: o piso é o maior entre 30% e a proporção de candidatas no total de candidaturas do partido.
A comparação multiplica cruzado, sem divisão. A proporção não está definida sem candidaturas, então
`totalCandidaturas = 0` não cumpre; também não cumpre a entrada com mais candidatas que candidaturas.
Havendo candidaturas e nenhuma candidata, a definição continua exigindo os 30%. Ela não exige
`aplicadoCandidatas ≤ totalRecurso`: quem informa os valores responde por isso.

Cada chamada confere um só recurso, `totalRecurso`, do qual `aplicadoCandidatas` é a parte das candidatas:
o montante do Fundo Especial de Financiamento de Campanha, a parcela do fundo partidário destinada a campanhas
ou o tempo de propaganda gratuita no rádio e na televisão. O modelo não decide se os dois fundos se somam ou
se conferem em separado, e não cobre os critérios de distribuição entre as candidatas (órgãos de direção,
estatuto, autonomia e interesse partidário) nem o âmbito em que a proporção é apurada.

Dispositivos: `art17_par8`. -/
def cumprePisoCandidatasArt17P8
    (aplicadoCandidatas totalRecurso candidatas totalCandidaturas : Nat) : Prop :=
  totalCandidaturas > 0 ∧
  candidatas ≤ totalCandidaturas ∧
  100 * aplicadoCandidatas ≥ 30 * totalRecurso ∧
  totalCandidaturas * aplicadoCandidatas ≥ candidatas * totalRecurso

/--
**Definição 2 (hipótese interpretativa: os 30% do § 9º são piso).** Art. 17, § 9º (EC 133/2024): "os partidos
políticos devem, obrigatoriamente, aplicar 30% (trinta por cento) em candidaturas de pessoas pretas e pardas".

O texto não diz "no mínimo"; a leitura adotada aceita aplicar mais de 30%. `totalRecursosCampanha` são os
recursos do Fundo Especial de Financiamento de Campanha e do fundo partidário destinados às campanhas.
O modelo não cobre a escolha das circunscrições, a identificação das candidaturas nem o início da aplicação
(eleições de 2024).

Dispositivos: `art17_par9`. -/
def cumprePisoPretosPardosArt17P9 (aplicadoPretosPardos totalRecursosCampanha : Nat) : Prop :=
  100 * aplicadoPretosPardos ≥ 30 * totalRecursosCampanha

-- === Teoremas verificados dos Arts. 12 a 17 ===

theorem todosCargosPrivativosNato_contagem : todosCargosPrivativosNato.length = 7 := rfl
theorem todosSimbolosNacionaisArt13P1_contagem : todosSimbolosNacionaisArt13P1.length = 4 := rfl
theorem todasHipotesesArt15_contagem : todasHipotesesArt15.length = 6 := rfl

/-- Art. 12, § 4º, II (EC 131/2023): renúncia que gere apatridia é sempre vedada. -/
theorem ec131_impede_perda_nacionalidade_com_apatridia :
    perdaNacionalidadePermitidaEC131 (.pedidoExpressoRenuncia true) = false ∧
    perdaNacionalidadePermitidaEC131 (.pedidoExpressoRenuncia false) = true :=
  ⟨rfl, rfl⟩

/-- Art. 14, §§ 1º e 2º: estrangeiros e conscritos são sempre inalistáveis; 16-17 e >70 são facultativos. -/
theorem regimes_voto_art14_casos_chave :
    regimeAlistamentoEVotoArt14 .estrangeiro false true 30 = .inalistavel ∧
    regimeAlistamentoEVotoArt14 .brasileiroNato true true 19 = .inalistavel ∧
    regimeAlistamentoEVotoArt14 .brasileiroNato false true 16 = .facultativo ∧
    regimeAlistamentoEVotoArt14 .brasileiroNato false true 30 = .obrigatorio ∧
    regimeAlistamentoEVotoArt14 .brasileiroNato false true 71 = .facultativo ∧
    regimeAlistamentoEVotoArt14 .brasileiroNato false false 30 = .facultativo :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- Art. 14, § 4º: analfabeto pode votar (facultativo), mas jamais é elegível a qualquer cargo. -/
theorem analfabeto_sempre_inelegivel (cand : CandidatoArt14) (cargo : CargoEletivoArt14)
    (h : cand.alfabetizado = false) :
    elegivelParaCargoArt14 cand cargo = false := by
  unfold elegivelParaCargoArt14
  simp [h]

/-- Art. 12, § 3º, I + Art. 14, § 3º: brasileiro naturalizado não pode ser candidato a Presidente. -/
theorem naturalizado_inelegivel_para_presidente (cand : CandidatoArt14)
    (h : cand.nacionalidade = .brasileiroNaturalizado) :
    elegivelParaCargoArt14 cand .presidenteOuViceRepublica = false := by
  unfold elegivelParaCargoArt14
  simp [h]

/-- Art. 14, § 3º, VI: idade mínima para Presidente (35) ≥ Governador (30) ≥ Deputado (21) ≥ Vereador (18). -/
theorem hierarquia_idades_elegibilidade_art14 :
    idadeMinimaElegibilidadeArt14P3VI .vereador < idadeMinimaElegibilidadeArt14P3VI .deputadoFederal ∧
    idadeMinimaElegibilidadeArt14P3VI .deputadoFederal < idadeMinimaElegibilidadeArt14P3VI .governadorOuVice ∧
    idadeMinimaElegibilidadeArt14P3VI .governadorOuVice < idadeMinimaElegibilidadeArt14P3VI .presidenteOuViceRepublica :=
  ⟨by decide, by decide, by decide⟩

/-- Ligação Art. 14 ↔ Art. 60, § 4º, II: PEC tendente a abolir o voto direto/secreto/universal/periódico é inadmissível.

Dispositivos: `art60_par4_inc2`. -/
theorem voto_direto_art14_protegido_como_clausula_petrea
    (pec : PropostaEmenda)
    (h : pec.efeito .votoDiretoSecretoUniversalPeriodico = .tendenteAAbolir) :
    ¬ admissivelQuantoAClausulasPetreas pec :=
  pec_inadmissivel_se_abolir_qualquer_petrea pec .votoDiretoSecretoUniversalPeriodico h

/-- Art. 17, § 3º, II (EC 97/2017): 15 deputados federais em 9 das 27 UFs (1/3) superam a cláusula de desempenho. -/
theorem exemplo_clausula_desempenho_art17P3_II :
    atingeClausulaDesempenhoArt17P3
      { votosValidosNacionais := 100000000
      , votosPartidoNacional := 2000000
      , totalUnidadesFederacao := 27
      , ufsComPeloMenos2PorCento := 5
      , deputadosFederaisEleitos := 15
      , ufsComDeputadoEleito := 9 } := by
  refine ⟨by decide, Or.inr ⟨by decide, by decide⟩⟩

/--
**Teorema 1 (até 30% de candidatas).** Havendo candidaturas e sendo as candidatas no máximo 30% delas, a
definição do § 8º equivale ao piso de 30%.

*Prova.* De 30% do recurso aplicados e candidatas até 30% segue, multiplicando cruzado, que a parte aplicada
alcança a proporção de candidatas.

Dispositivos: `art17_par8`. -/
theorem ate_30_por_cento_de_candidatas_vale_o_piso_art17P8
    (aplicado totalRecurso candidatas totalCandidaturas : Nat)
    (htotal : totalCandidaturas > 0)
    (hprop : 100 * candidatas ≤ 30 * totalCandidaturas) :
    cumprePisoCandidatasArt17P8 aplicado totalRecurso candidatas totalCandidaturas ↔
      100 * aplicado ≥ 30 * totalRecurso := by
  refine ⟨fun h => h.2.2.1, fun h => ⟨htotal, by omega, h, ?_⟩⟩
  have h1 : totalCandidaturas * (30 * totalRecurso) ≤ totalCandidaturas * (100 * aplicado) :=
    Nat.mul_le_mul_left _ h
  have h2 : 100 * candidatas * totalRecurso ≤ 30 * totalCandidaturas * totalRecurso :=
    Nat.mul_le_mul_right _ hprop
  have h3 : 100 * (candidatas * totalRecurso) ≤ 100 * (totalCandidaturas * aplicado) := by
    simp only [Nat.mul_assoc, Nat.mul_left_comm] at h1 h2 ⊢
    exact Nat.le_trans h2 h1
  exact Nat.le_of_mul_le_mul_left h3 (by decide)

/--
**Teorema 2 (o piso de 30% é necessário).** Cumprir o § 8º implica aplicar ao menos 30% do recurso.

*Prova.* É uma das condições da definição.

Dispositivos: `art17_par8`. -/
theorem piso_art17P8_implica_30_por_cento
    (aplicado totalRecurso candidatas totalCandidaturas : Nat)
    (h : cumprePisoCandidatasArt17P8 aplicado totalRecurso candidatas totalCandidaturas) :
    100 * aplicado ≥ 30 * totalRecurso :=
  h.2.2.1

/-- Art. 17, § 8º: com 40% de candidatas, aplicar 35% não basta e aplicar 40% basta.

Dispositivos: `art17_par8`. -/
theorem exemplo_candidatas_40_por_cento_art17P8 :
    ¬ cumprePisoCandidatasArt17P8 35 100 40 100 ∧
    cumprePisoCandidatasArt17P8 40 100 40 100 := by
  unfold cumprePisoCandidatasArt17P8
  omega

/-- Art. 17, § 9º, na leitura de piso: 30% cumpre e 29% não.

Dispositivos: `art17_par9`. -/
theorem exemplo_pretos_pardos_art17P9 :
    cumprePisoPretosPardosArt17P9 30 100 ∧ ¬ cumprePisoPretosPardosArt17P9 29 100 := by
  unfold cumprePisoPretosPardosArt17P9
  omega

end Constituicao1988.TituloII
