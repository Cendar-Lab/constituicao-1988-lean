-- @cf88: id=art-60-p4-clausulas-petreas art=art-60-p4 status=formalizado ec=original fonte=camara-cf88-atualizada-2026-12-09-ec142.html
import Constituicao1988.Nucleo.Estrutura

/-!
# Limites Materiais ao Poder Reformador (Art. 60, § 4º)

Texto oficial conferido (`fontes/camara-cf88-atualizada-2026-12-09-ec142.html`, redação original
mantida até a EC 142):
> § 4º Não será objeto de deliberação a proposta de emenda tendente a abolir:
> I - a forma federativa de Estado;
> II - o voto direto, secreto, universal e periódico;
> III - a separação dos Poderes;
> IV - os direitos e garantias individuais.
-/

namespace Constituicao1988.Nucleo

/-- Os quatro núcleos materiais protegidos pelo Art. 60, § 4º, I a IV.

Dispositivos: `art60_par4`, `art60_par4_inc1`, `art60_par4_inc2`, `art60_par4_inc3`,
`art60_par4_inc4`. -/
inductive ClausulaPetrea where
  | formaFederativaEstado
  | votoDiretoSecretoUniversalPeriodico
  | separacaoDosPoderes
  | direitosGarantiasIndividuais
  deriving Repr, DecidableEq

/-- Lista exaustiva das cláusulas pétreas expressas no Art. 60, § 4º.

Dispositivos: `art60_par4`, `art60_par4_inc1`, `art60_par4_inc2`, `art60_par4_inc3`,
`art60_par4_inc4`. -/
def todasClausulasPetreas : List ClausulaPetrea :=
  [ .formaFederativaEstado
  , .votoDiretoSecretoUniversalPeriodico
  , .separacaoDosPoderes
  , .direitosGarantiasIndividuais
  ]

/-- Mapeia cada cláusula pétrea ao respectivo inciso do Art. 60, § 4º.

Dispositivos: `art60_par4_inc1`, `art60_par4_inc2`, `art60_par4_inc3`, `art60_par4_inc4`. -/
def ClausulaPetrea.referencia : ClausulaPetrea → RefNormativa
  | .formaFederativaEstado               => refParagrafoInciso 60 4 1
  | .votoDiretoSecretoUniversalPeriodico => refParagrafoInciso 60 4 2
  | .separacaoDosPoderes                 => refParagrafoInciso 60 4 3
  | .direitosGarantiasIndividuais        => refParagrafoInciso 60 4 4

/-- Classificação do efeito de uma proposta de emenda sobre uma cláusula pétrea.

Dispositivos: `art60_par4`. -/
inductive EfeitoSobreClausula where
  | neutro
  | reforca
  | regulamentaSemAbolir
  | tendenteAAbolir
  deriving Repr, DecidableEq

/--
Representação analítica de uma Proposta de Emenda à Constituição (PEC)
quanto ao seu impacto material sobre cada cláusula pétrea.

Dispositivos: `art60_par4`.
-/
structure PropostaEmenda where
  identificacao : String
  ano : Nat
  efeito : ClausulaPetrea → EfeitoSobreClausula

/-- Proposição: a PEC tende a abolir ao menos uma cláusula pétrea.

Dispositivos: `art60_par4`. -/
def tendeAAbolirClausulaPetrea (pec : PropostaEmenda) : Prop :=
  ∃ c : ClausulaPetrea, pec.efeito c = .tendenteAAbolir

/-- Versão computável/decidível da verificação de tendência abolicionista.

Dispositivos: `art60_par4`. -/
def tendeAAbolirDec (pec : PropostaEmenda) : Bool :=
  todasClausulasPetreas.any (fun c => decide (pec.efeito c = .tendenteAAbolir))

/-- Proposição: a PEC é materialmente admissível para deliberação segundo o Art. 60, § 4º.

Dispositivos: `art60_par4`. -/
def admissivelQuantoAClausulasPetreas (pec : PropostaEmenda) : Prop :=
  ¬ tendeAAbolirClausulaPetrea pec

/-- Função computável de admissibilidade material frente às cláusulas pétreas.

Dispositivos: `art60_par4`. -/
def admissivelDec (pec : PropostaEmenda) : Bool :=
  !tendeAAbolirDec pec

/-- Dispositivos: `art60_par4`, `art60_par4_inc1`, `art60_par4_inc2`, `art60_par4_inc3`,
`art60_par4_inc4`. -/
theorem todasClausulasPetreas_exaustivo (c : ClausulaPetrea) :
    c ∈ todasClausulasPetreas := by
  cases c <;> simp [todasClausulasPetreas]

/-- Dispositivos: `art60_par4`. -/
theorem todasClausulasPetreas_contagem :
    todasClausulasPetreas.length = 4 := rfl

/-- Cláusulas pétreas distintas correspondem a incisos distintos do Art. 60, § 4º.

Dispositivos: `art60_par4_inc1`, `art60_par4_inc2`, `art60_par4_inc3`, `art60_par4_inc4`. -/
theorem clausulaPetrea_referencia_injetiva (a b : ClausulaPetrea)
    (h : a.referencia = b.referencia) : a = b := by
  cases a <;> cases b <;> first | rfl | (simp [ClausulaPetrea.referencia, refParagrafoInciso] at h)

/-- Dispositivos: `art60_par4`. -/
theorem tendeAAbolirDec_eq_true_iff (pec : PropostaEmenda) :
    tendeAAbolirDec pec = true ↔ tendeAAbolirClausulaPetrea pec := by
  constructor
  · intro h
    simp [tendeAAbolirDec, List.any_eq_true] at h
    rcases h with ⟨c, _, hc⟩
    exact ⟨c, hc⟩
  · intro h
    rcases h with ⟨c, hc⟩
    simp [tendeAAbolirDec, List.any_eq_true]
    exact ⟨c, todasClausulasPetreas_exaustivo c, hc⟩

/-- Dispositivos: `art60_par4`. -/
theorem admissivelDec_eq_true_iff (pec : PropostaEmenda) :
    admissivelDec pec = true ↔ admissivelQuantoAClausulasPetreas pec := by
  simp [admissivelDec, admissivelQuantoAClausulasPetreas, ← tendeAAbolirDec_eq_true_iff]

/--
Teorema central do Art. 60, § 4º: basta que uma PEC tenda a abolir uma única
cláusula pétrea para que não possa ser objeto de deliberação.

Dispositivos: `art60_par4`, `art60_par4_inc1`, `art60_par4_inc2`, `art60_par4_inc3`,
`art60_par4_inc4`.
-/
theorem pec_inadmissivel_se_abolir_qualquer_petrea
    (pec : PropostaEmenda) (c : ClausulaPetrea)
    (h : pec.efeito c = .tendenteAAbolir) :
    ¬ admissivelQuantoAClausulasPetreas pec := by
  intro hadm
  exact hadm ⟨c, h⟩

/-- Se a PEC não tende a abolir nenhuma cláusula pétrea, ela é admissível neste critério.

Dispositivos: `art60_par4`. -/
theorem pec_admissivel_se_preserva_todas
    (pec : PropostaEmenda)
    (h : ∀ c : ClausulaPetrea, pec.efeito c ≠ .tendenteAAbolir) :
    admissivelQuantoAClausulasPetreas pec := by
  intro habol
  rcases habol with ⟨c, hc⟩
  exact h c hc

-- Testes construtivos de não-vacuidade (provam que existem PECs admissíveis e inadmissíveis)

private def pecExemploAdmissivel : PropostaEmenda :=
  { identificacao := "PEC-Exemplo-Neutra"
  , ano := 2026
  , efeito := fun _ => .neutro }

private def pecExemploAbolirFederacao : PropostaEmenda :=
  { identificacao := "PEC-Exemplo-Unitarismo"
  , ano := 2026
  , efeito := fun
      | .formaFederativaEstado => .tendenteAAbolir
      | _                      => .neutro }

/-- Dispositivos: `art60_par4`. -/
theorem exemplo_pec_admissivel_valida :
    admissivelQuantoAClausulasPetreas pecExemploAdmissivel := by
  apply pec_admissivel_se_preserva_todas
  intro c
  cases c <;> decide

/-- Dispositivos: `art60_par4_inc1`. -/
theorem exemplo_pec_abolir_federacao_inadmissivel :
    ¬ admissivelQuantoAClausulasPetreas pecExemploAbolirFederacao := by
  exact pec_inadmissivel_se_abolir_qualquer_petrea
    pecExemploAbolirFederacao .formaFederativaEstado rfl

/-- Dispositivos: `art60_par4`. -/
theorem exemplo_pec_decidivel_admissivel :
    admissivelDec pecExemploAdmissivel = true := rfl

/-- Dispositivos: `art60_par4_inc1`. -/
theorem exemplo_pec_decidivel_inadmissivel :
    admissivelDec pecExemploAbolirFederacao = false := rfl

end Constituicao1988.Nucleo
