-- @cf88: id=art-29-A-faixas-texto-literal art=art-29-A status=formalizado ec=EC-109 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
import Constituicao1988.TituloIII.EntesFederados

/-!
# Art. 29-A, I a VI — as faixas populacionais como estão escritas

Exemplo trabalhado de conjectura refutada pelo próprio texto
(`docs/10-definicoes-teoremas-provas-conjecturas.md`).

Texto conferido (`fontes/camara-cf88-atualizada-2026-12-09-ec142.html`; incisos I a IV com
redação da EC 58/2009, V e VI acrescidos por ela):
> I - 7% (sete por cento) para Municípios com população de até 100.000 (cem mil) habitantes;
> II - 6% (seis por cento) para Municípios com população entre 100.000 (cem mil) e 300.000
> (trezentos mil) habitantes;
> III - 5% ... entre 300.001 (trezentos mil e um) e 500.000 (quinhentos mil) habitantes;
> IV - 4,5% ... entre 500.001 (quinhentos mil e um) e 3.000.000 (três milhões) de habitantes;
> V - 4% ... entre 3.000.001 (três milhões e um) e 8.000.000 (oito milhões) de habitantes;
> VI - 3,5% ... acima de 8.000.001 (oito milhões e um) habitantes.

Os incisos III a V começam em "X mil e um", sinal de que "entre a e b" inclui os extremos.
Com essa leitura, 100.000 habitantes cabem no inciso I e no inciso II, com percentuais
diferentes. Já "acima de 8.000.001" deixa 8.000.001 sem inciso se "acima de" for estrito.

`EntesFederados.tetoDespesaCamaraPorMilArt29A` usa limites `≤` e aplica o inciso I em 100.000 e o
inciso VI em 8.000.001. Aqui os incisos ficam literais, a leitura de "acima de" entra como hipótese
explícita, e `teto_segue_leitura_adotada` prova que o teto do modelo é o da leitura adotada.
-/

namespace Constituicao1988.TituloIII.FaixasArt29A

open Constituicao1988.TituloIII

/-! ## Definições -/

/-- Incisos do Art. 29-A. -/
inductive IncisoArt29A where
  | i | ii | iii | iv | v | vi
  deriving Repr, DecidableEq

def todosIncisos : List IncisoArt29A := [.i, .ii, .iii, .iv, .v, .vi]

/-- Hipótese interpretativa sobre "acima de X" no inciso VI. -/
inductive LeituraAcimaDe where
  /-- População estritamente maior que X. -/
  | estrita
  /-- População maior ou igual a X. -/
  | inclusiva
  deriving Repr, DecidableEq

/-- **Definição (pertinência literal).** "Até b" é `≤ b`; "entre a e b" é o intervalo fechado
`[a, b]`; "acima de X" depende da leitura. -/
def aplicaInciso (L : LeituraAcimaDe) (p : Nat) : IncisoArt29A → Bool
  | .i => decide (p ≤ 100000)
  | .ii => decide (100000 ≤ p ∧ p ≤ 300000)
  | .iii => decide (300001 ≤ p ∧ p ≤ 500000)
  | .iv => decide (500001 ≤ p ∧ p ≤ 3000000)
  | .v => decide (3000001 ≤ p ∧ p ≤ 8000000)
  | .vi =>
    match L with
    | .estrita => decide (8000001 < p)
    | .inclusiva => decide (8000001 ≤ p)

/-- Percentual de cada inciso, em décimos de ponto (por mil), como em `EntesFederados`. -/
def percentualPorMil : IncisoArt29A → Nat
  | .i => 70
  | .ii => 60
  | .iii => 50
  | .iv => 45
  | .v => 40
  | .vi => 35

/-- Incisos que se aplicam a uma população, na ordem do texto. -/
def incisosAplicaveis (L : LeituraAcimaDe) (p : Nat) : List IncisoArt29A :=
  todosIncisos.filter (aplicaInciso L p)

/-- Enunciado de partição: toda população cai em exatamente um inciso. -/
def particao (L : LeituraAcimaDe) : Prop :=
  ∀ p : Nat, (incisosAplicaveis L p).length = 1

/-- Enunciado de cobertura: toda população cai em ao menos um inciso. -/
def cobertura (L : LeituraAcimaDe) : Prop :=
  ∀ p : Nat, incisosAplicaveis L p ≠ []

/-! ## Teoremas -/

/-- **Teorema 1 (sobreposição em 100.000).** Em qualquer leitura de "acima de", os incisos I e II
se aplicam a um município de exatamente 100.000 habitantes. -/
theorem sobreposicao_cem_mil (L : LeituraAcimaDe) :
    incisosAplicaveis L 100000 = [.i, .ii] := by
  cases L <;> decide

/-- Os dois incisos sobrepostos fixam percentuais diferentes (7% e 6%). -/
theorem percentuais_distintos_cem_mil : percentualPorMil .i ≠ percentualPorMil .ii := by
  decide

/-- **Teorema 2 (lacuna em 8.000.001).** Na leitura estrita de "acima de", nenhum inciso se aplica
a um município de exatamente 8.000.001 habitantes. -/
theorem lacuna_oito_milhoes_e_um : incisosAplicaveis .estrita 8000001 = [] := by
  decide

/-- **Teorema 3 (refutação da partição).** Em nenhuma leitura os incisos formam partição. -/
theorem particao_falsa (L : LeituraAcimaDe) : ¬ particao L := by
  intro h
  have h1 := h 100000
  rw [sobreposicao_cem_mil] at h1
  cases h1

/-- **Teorema 4 (refutação da cobertura na leitura estrita).** -/
theorem cobertura_estrita_falsa : ¬ cobertura .estrita :=
  fun h => h 8000001 lacuna_oito_milhoes_e_um

/--
**Teorema 5 (cobertura na leitura inclusiva).** Se "acima de X" incluir X, toda população cai
em ao menos um inciso.

*Prova.* Casos sobre a população: até 100.000 aplica-se o inciso I; até 300.000, o II; até
500.000, o III; até 3.000.000, o IV; até 8.000.000, o V; acima disso, o VI.
-/
theorem cobertura_inclusiva : cobertura .inclusiva := by
  intro p
  have pertence : ∀ x, x ∈ todosIncisos → aplicaInciso .inclusiva p x = true →
      incisosAplicaveis .inclusiva p ≠ [] := by
    intro x hx hap hnil
    have hmem : x ∈ incisosAplicaveis .inclusiva p := List.mem_filter.mpr ⟨hx, hap⟩
    rw [hnil] at hmem
    simp at hmem
  have emTodos : ∀ x : IncisoArt29A, x ∈ todosIncisos := by
    intro x
    cases x <;> simp [todosIncisos]
  by_cases h1 : p ≤ 100000
  · exact pertence .i (emTodos _) (by simp [aplicaInciso, h1])
  by_cases h2 : p ≤ 300000
  · exact pertence .ii (emTodos _) (by simp [aplicaInciso]; omega)
  by_cases h3 : p ≤ 500000
  · exact pertence .iii (emTodos _) (by simp [aplicaInciso]; omega)
  by_cases h4 : p ≤ 3000000
  · exact pertence .iv (emTodos _) (by simp [aplicaInciso]; omega)
  by_cases h5 : p ≤ 8000000
  · exact pertence .v (emTodos _) (by simp [aplicaInciso]; omega)
  · exact pertence .vi (emTodos _) (by simp [aplicaInciso]; omega)

/-! ## Leitura adotada (decisão do titular em 10/12/2026)

O texto não forma partição (Teorema 3) e, na leitura estrita, não cobre 8.000.001 (Teorema 2). O modelo
adota uma leitura declarada, e as duas falhas continuam provadas acima:

1. "acima de 8.000.001" inclui 8.000.001 (`leituraAdotada = .inclusiva`), como os incisos III a VI,
   que começam em "X e um";
2. em 100.000 habitantes vale o inciso I, o primeiro aplicável na ordem do texto, porque o inciso III
   começa em 300.001 e indica que o II foi pensado a partir de 100.001.
-/

/-- **Hipótese interpretativa adotada** para "acima de X" no inciso VI. -/
def leituraAdotada : LeituraAcimaDe := .inclusiva

/-- **Definição (inciso adotado).** O primeiro inciso aplicável na ordem do texto, sob a leitura
adotada. O ramo `[]` não ocorre (`cobertura_inclusiva`). -/
def incisoAdotado (p : Nat) : IncisoArt29A :=
  match incisosAplicaveis leituraAdotada p with
  | x :: _ => x
  | [] => .vi

/-- **Teorema 6 (o teto do modelo segue a leitura adotada).** Para toda população,
`tetoDespesaCamaraPorMilArt29A` devolve o percentual do inciso adotado. A escolha que antes era
silenciosa passa a ser consequência das duas hipóteses declaradas. -/
theorem teto_segue_leitura_adotada (p : Nat) :
    tetoDespesaCamaraPorMilArt29A p = percentualPorMil (incisoAdotado p) := by
  unfold tetoDespesaCamaraPorMilArt29A incisoAdotado incisosAplicaveis leituraAdotada
  simp only [todosIncisos, List.filter_cons, List.filter_nil, aplicaInciso]
  by_cases h1 : p ≤ 100000
  · simp [h1, percentualPorMil]
  have l1 : 100000 ≤ p := by omega
  by_cases h2 : p ≤ 300000
  · simp [h1, h2, l1, percentualPorMil]
  have l2 : 300001 ≤ p := by omega
  by_cases h3 : p ≤ 500000
  · simp [h1, h2, h3, l2, percentualPorMil]
  have l3 : 500001 ≤ p := by omega
  by_cases h4 : p ≤ 3000000
  · simp [h1, h2, h3, h4, l3, percentualPorMil]
  have l4 : 3000001 ≤ p := by omega
  by_cases h5 : p ≤ 8000000
  · simp [h1, h2, h3, h4, h5, l4, percentualPorMil]
  have l5 : 8000001 ≤ p := by omega
  simp [h1, h2, h3, h4, h5, l5, percentualPorMil]

/-! ## Escolhas do modelo nos dois pontos críticos (verificações) -/

/-- O modelo de `EntesFederados` aplica o inciso I (7%) em 100.000 habitantes. -/
theorem modelo_anterior_escolhe_inciso_i_em_cem_mil :
    tetoDespesaCamaraPorMilArt29A 100000 = percentualPorMil .i := by
  decide

/-- O modelo de `EntesFederados` aplica o inciso VI (3,5%) em 8.000.001 habitantes. -/
theorem modelo_anterior_escolhe_inciso_vi_em_8000001 :
    tetoDespesaCamaraPorMilArt29A 8000001 = percentualPorMil .vi := by
  decide

end Constituicao1988.TituloIII.FaixasArt29A
