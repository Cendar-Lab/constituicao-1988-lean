-- @cf88: id=titulo-2-arts-6-a-11-direitos-sociais art=arts-6-11 status=formalizado ec=EC-141 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
import Constituicao1988.Nucleo.Estrutura

/-!
# Título II, Capítulo II — Dos Direitos Sociais (Arts. 6º a 11)

Formalização conferida contra `fontes/camara-cf88-atualizada-2026-12-09-ec142.html` e, para a
transição da jornada, `fontes/camara-ec141-2026-10-16-original.html`:
- **Art. 6º (EC 90/2015 e EC 114/2021):** onze direitos sociais expressos + renda básica familiar
  em programa permanente de transferência de renda (parágrafo único);
- **Art. 7º (EC 20/1998, EC 28/2000, EC 53/2006, EC 72/2013, EC 141/2026):**
  - **XIII (EC 141/2026):** jornada normal não superior a **8 horas diárias e 40 horas semanais**,
    com implementação progressiva (EC 141, art. 6º): 42h dois meses após a publicação e 40h um ano
    depois (`FaseJornadaEC141`);
  - **XIV:** turno ininterrupto de revezamento de 6 horas (salvo negociação coletiva);
  - **XVI:** hora extraordinária superior em pelo menos 50% à normal (`2 * extra ≥ 3 * normal`);
  - **XVII:** férias anuais remuneradas com pelo menos 1/3 a mais (`3 * ferias ≥ 4 * normal`);
  - **XVIII:** licença à gestante de 120 dias; **XXI:** aviso prévio mínimo de 30 dias;
  - **XXV (EC 53/2006):** creche/pré-escola gratuita de 0 até 5 anos;
  - **XXIX (EC 28/2000):** prescrição trabalhista de 5 anos, até o limite de 2 anos após extinção do contrato;
  - **XXXIII (EC 20/1998):** vedação de trabalho noturno/perigoso/insalubre a < 18 anos e qualquer trabalho
    a < 16 anos, salvo aprendiz a partir de 14 anos;
  - **§§ 1º–3º (EC 72/2013 e EC 141/2026):** trabalhadores domésticos e regime compensatório excepcional
    assegurando na média 2 dias de repouso semanal no mês-calendário, garantido ≥ 1 dia na semana;
- **Art. 8º:** liberdade sindical, unicidade em base territorial mínima de 1 Município e estabilidade do
  dirigente sindical até 1 ano após o mandato;
- **Arts. 9º, 10 e 11:** direito de greve, participação em colegiados e representante dos empregados
  em empresas com mais de 200 empregados.
-/

namespace Constituicao1988.TituloII

-- === Art. 6º: Rol dos Direitos Sociais ===

/-- Os onze direitos sociais enumerados no caput do Art. 6º (EC 90/2015). -/
inductive DireitoSocialArt6 where
  | educacao
  | saude
  | alimentacao
  | trabalho
  | moradia
  | transporte
  | lazer
  | seguranca
  | previdenciaSocial
  | protecaoMaternidadeEInfancia
  | assistenciaAosDesamparados
  deriving Repr, DecidableEq

def todosDireitosSociaisArt6 : List DireitoSocialArt6 :=
  [ .educacao, .saude, .alimentacao, .trabalho, .moradia, .transporte
  , .lazer, .seguranca, .previdenciaSocial, .protecaoMaternidadeEInfancia
  , .assistenciaAosDesamparados ]

-- === Art. 7º: Direitos dos Trabalhadores (até EC 141/2026) ===

def jornadaDiariaMaximaArt7XIII : Nat := 8

/--
Art. 7º, XIII, na redação da EC 141/2026: patamar **final** de horas semanais (40h). Não vale desde a
publicação (16/10/2026): pelo art. 6º, II, da EC 141, vale 1 ano após o decurso dos 2 meses do
inciso I, isto é, a partir de dezembro de 2027. Antes disso, ver `tetoSemanalArt7XIII`.

Dispositivos: `art7_cpt_inc13`. -/
def jornadaSemanalMaximaArt7XIII_EC141 : Nat := 40
def jornadaTurnoIninterruptoArt7XIV : Nat := 6
def licencaGestanteDiasArt7XVIII : Nat := 120
def avisoPrevioMinimoDiasArt7XXI : Nat := 30
def idadeMaximaCrecheArt7XXV : Nat := 5
def prescricaoQuinquenalAnosArt7XXIX : Nat := 5
def prescricaoBienalPosExtincaoAnosArt7XXIX : Nat := 2

/--
Patamar de transição do art. 6º, I, da EC 141/2026: 42h, a partir de 2 meses após a publicação
(`fontes/camara-ec141-2026-10-16-original.html`).

Dispositivos: `art7_cpt_inc13`. -/
def jornadaSemanalTransicaoArt6IEC141 : Nat := 42

/--
**Leitura adotada** para os 2 primeiros meses após a publicação da EC 141/2026: continua o limite de
44h da redação de 05/10/1988. O art. 10, II, põe a nova redação do inciso XIII em vigor na publicação,
mas o art. 6º manda implementar a redução "de forma progressiva" e não fixa patamar para esse
intervalo. A leitura de que o texto da emenda deixaria outro teto no intervalo não é modelada.

Dispositivos: `art7_cpt_inc13`. -/
def jornadaSemanalAnteriorEC141 : Nat := 44

/--
Fases da implementação da jornada semanal (EC 141/2026, art. 6º). A publicação é de 16/10/2026. O
modelo não calcula o dia em que cada prazo vence: quem aplica informa a fase.

- `antesDoPrimeiroPatamar`: da publicação até completar 2 meses (inclui 11/12/2026);
- `patamar42h`: de 2 meses após a publicação (dezembro de 2026) até o patamar final (art. 6º, I);
- `patamar40h`: de 1 ano após o decurso daqueles 2 meses (dezembro de 2027) em diante (art. 6º, II). -/
inductive FaseJornadaEC141 where
  | antesDoPrimeiroPatamar
  | patamar42h
  | patamar40h
  deriving Repr, DecidableEq

/-- Posição da fase na ordem do tempo. -/
def FaseJornadaEC141.ordem : FaseJornadaEC141 → Nat
  | .antesDoPrimeiroPatamar => 0
  | .patamar42h => 1
  | .patamar40h => 2

/-- Teto semanal da jornada normal em cada fase da EC 141/2026.

Dispositivos: `art7_cpt_inc13`. -/
def tetoSemanalArt7XIII : FaseJornadaEC141 → Nat
  | .antesDoPrimeiroPatamar => jornadaSemanalAnteriorEC141
  | .patamar42h => jornadaSemanalTransicaoArt6IEC141
  | .patamar40h => jornadaSemanalMaximaArt7XIII_EC141

/--
Art. 7º, XIII: jornada normal ≤ 8h diárias e ≤ teto semanal da fase (EC 141/2026, art. 6º), sem
acordo de compensação. Não modela a compensação de horários, a ampliação da duração diária por norma
coletiva (EC 141, art. 7º), a exceção do art. 8º, o prazo próprio dos contratos administrativos
(art. 9º) nem eventual lei complementar de transição (art. 5º).

Dispositivos: `art7_cpt_inc13`. -/
def jornadaNormalRespeitaArt7XIII (fase : FaseJornadaEC141) (horasDia horasSemana : Nat) : Bool :=
  decide (horasDia ≤ jornadaDiariaMaximaArt7XIII) &&
  decide (horasSemana ≤ tetoSemanalArt7XIII fase)

/-- Art. 7º, XVI: serviço extraordinário remunerado com adicional mínimo de 50%. -/
def horaExtraRespeitaMinimo50PorCentoArt7XVI (valorHoraExtra valorHoraNormal : Nat) : Prop :=
  2 * valorHoraExtra ≥ 3 * valorHoraNormal

/-- Art. 7º, XVII: férias remuneradas com pelo menos um terço a mais que o salário normal. -/
def feriasRespeitamTercoConstitucionalArt7XVII (valorFerias salarioNormal : Nat) : Prop :=
  3 * valorFerias ≥ 4 * salarioNormal

/-- Art. 7º, XXIX (EC 28/2000): ação trabalhista tempestiva se ajuizada em até 2 anos após o fim do contrato. -/
def acaoTrabalhistaTempestivaArt7XXIX (anosAposExtincaoContrato : Nat) : Bool :=
  decide (anosAposExtincaoContrato ≤ prescricaoBienalPosExtincaoAnosArt7XXIX)

/-- Condição do trabalho para verificação da proteção constitucional ao menor (Art. 7º, XXXIII). -/
inductive TipoTrabalhoArt7XXXIII where
  | aprendizSeguroDiurno
  | comumSeguroDiurno
  | noturnoPerigosoOuInsalubre
  deriving Repr, DecidableEq

/--
Art. 7º, XXXIII (EC 20/1998):
- `< 14` anos: vedado qualquer trabalho;
- `14` ou `15` anos: permitido somente na condição de aprendiz (não noturno/perigoso/insalubre);
- `16` ou `17` anos: permitido exceto trabalho noturno, perigoso ou insalubre;
- `≥ 18` anos: permitido em qualquer modalidade.
-/
def trabalhoPermitidoPorIdadeArt7XXXIII (idade : Nat) (tipo : TipoTrabalhoArt7XXXIII) : Bool :=
  if idade < 14 then false
  else if idade < 16 then
    match tipo with
    | .aprendizSeguroDiurno => true
    | _                     => false
  else if idade < 18 then
    match tipo with
    | .noturnoPerigosoOuInsalubre => false
    | _                           => true
  else true

/--
Art. 7º, § 2º (EC 141/2026): regime compensatório excepcional por norma coletiva deve garantir,
na média, 2 dias de repouso semanal remunerado dentro do mês-calendário e pelo menos 1 dia em cada semana.
-/
def regimeCompensatorioValidoArt7P2_EC141
    (previsaoNormaColetiva : Bool) (semanasNoMes : Nat) (totalDiasRepousoMes : Nat) (minRepousoPorSemana : Nat) : Prop :=
  previsaoNormaColetiva = true ∧
  semanasNoMes > 0 ∧
  totalDiasRepousoMes ≥ 2 * semanasNoMes ∧
  minRepousoPorSemana ≥ 1

-- === Arts. 8º a 11: Sindicatos, Greve e Representação ===

/-- Art. 8º, II: unicidade sindical — base territorial não pode ser inferior à área de 1 Município. -/
def baseTerritorialSindicalValidaArt8II (numeroMunicipiosNaBase : Nat) : Bool :=
  decide (numeroMunicipiosNaBase ≥ 1)

/-- Art. 8º, VIII: dirigente sindical eleito tem estabilidade até 1 ano após o fim do mandato, salvo falta grave. -/
def dispensaDirigenteSindicalPermitidaArt8VIII (anosAposFimMandato : Nat) (faltaGraveComprovada : Bool) : Bool :=
  faltaGraveComprovada || decide (anosAposFimMandato > 1)

/-- Art. 11: empresas com mais de 200 empregados asseguram eleição de representante dos empregados. -/
def empresaExigeRepresentanteEmpregadosArt11 (numeroEmpregados : Nat) : Bool :=
  decide (numeroEmpregados > 200)

-- === Teoremas verificados dos Arts. 6º a 11 ===

theorem todosDireitosSociaisArt6_contagem : todosDireitosSociaisArt6.length = 11 := rfl

/--
EC 141/2026, art. 6º: uma jornada de 8h diárias e 44h semanais cabe no modelo antes do primeiro
patamar e deixa de caber nas fases de 42h e de 40h.

Dispositivos: `art7_cpt_inc13`. -/
theorem jornada_44h_cabe_so_antes_do_primeiro_patamar_ec141 :
    jornadaNormalRespeitaArt7XIII .antesDoPrimeiroPatamar 8 44 = true ∧
    jornadaNormalRespeitaArt7XIII .patamar42h 8 44 = false ∧
    jornadaNormalRespeitaArt7XIII .patamar40h 8 44 = false :=
  ⟨rfl, rfl, rfl⟩

/--
EC 141/2026, art. 6º, I e II: 42h semanais são válidas na fase de 42h e inválidas no patamar final.

Dispositivos: `art7_cpt_inc13`. -/
theorem jornada_42h_valida_no_patamar_42h_invalida_no_40h_ec141 :
    jornadaNormalRespeitaArt7XIII .patamar42h 8 42 = true ∧
    jornadaNormalRespeitaArt7XIII .patamar40h 8 42 = false :=
  ⟨rfl, rfl⟩

/--
EC 141/2026, art. 6º: toda jornada válida numa fase posterior é válida em qualquer fase anterior
(o teto semanal nunca sobe com o tempo).

Dispositivos: `art7_cpt_inc13`. -/
theorem jornada_valida_em_fase_posterior_vale_na_anterior_ec141
    (anterior posterior : FaseJornadaEC141) (h : anterior.ordem ≤ posterior.ordem)
    (horasDia horasSemana : Nat)
    (hv : jornadaNormalRespeitaArt7XIII posterior horasDia horasSemana = true) :
    jornadaNormalRespeitaArt7XIII anterior horasDia horasSemana = true := by
  have hteto : tetoSemanalArt7XIII posterior ≤ tetoSemanalArt7XIII anterior := by
    cases anterior <;> cases posterior <;> revert h <;> decide
  unfold jornadaNormalRespeitaArt7XIII at hv ⊢
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hv ⊢
  exact ⟨hv.1, Nat.le_trans hv.2 hteto⟩

/-- Art. 7º, XVI vs. XVII: adicional de hora extra (+50%) é sempre maior ou igual ao terço de férias (+33,3%). -/
theorem adicional_hora_extra_supera_terco_ferias {extra normal : Nat}
    (h : horaExtraRespeitaMinimo50PorCentoArt7XVI extra normal) :
    feriasRespeitamTercoConstitucionalArt7XVII extra normal := by
  unfold horaExtraRespeitaMinimo50PorCentoArt7XVI at h
  unfold feriasRespeitamTercoConstitucionalArt7XVII
  omega

/-- Art. 7º, XXXIII: menor de 14 anos jamais pode trabalhar em nenhuma modalidade. -/
theorem menor_14_nunca_trabalha (idade : Nat) (t : TipoTrabalhoArt7XXXIII) (h : idade < 14) :
    trabalhoPermitidoPorIdadeArt7XXXIII idade t = false := by
  unfold trabalhoPermitidoPorIdadeArt7XXXIII
  simp [h]

/-- Art. 7º, XXXIII: menor de 18 anos nunca pode exercer trabalho noturno, perigoso ou insalubre. -/
theorem menor_18_vedado_noturno_perigoso_insalubre (idade : Nat) (h : idade < 18) :
    trabalhoPermitidoPorIdadeArt7XXXIII idade .noturnoPerigosoOuInsalubre = false := by
  unfold trabalhoPermitidoPorIdadeArt7XXXIII
  simp [h]

/-- Art. 7º, XXXIII: aprendiz de 14 anos em atividade segura diurna é permitido; trabalho comum de 15 anos é vedado. -/
theorem exemplos_aprendiz_14_e_comum_15 :
    trabalhoPermitidoPorIdadeArt7XXXIII 14 .aprendizSeguroDiurno = true ∧
    trabalhoPermitidoPorIdadeArt7XXXIII 15 .comumSeguroDiurno = false ∧
    trabalhoPermitidoPorIdadeArt7XXXIII 16 .comumSeguroDiurno = true :=
  ⟨rfl, rfl, rfl⟩

/-- Art. 11: empresa com 201 empregados exige representante; com 200 não exige. -/
theorem limite_200_empregados_art11 :
    empresaExigeRepresentanteEmpregadosArt11 200 = false ∧
    empresaExigeRepresentanteEmpregadosArt11 201 = true :=
  ⟨rfl, rfl⟩

end Constituicao1988.TituloII
