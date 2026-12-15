-- @cf88: id=art-60-dinamica-poder-reformador art=art-60 status=formalizado ec=original fonte=camara-cf88-atualizada-2026-12-09-ec142.html
import Constituicao1988.Nucleo.ClausulasPetreas
import Constituicao1988.TituloIV.ProcessoLegislativo.Quoruns
import Constituicao1988.TituloIV.ProcessoLegislativo.EmendaConstitucional
import Constituicao1988.TituloIV.ProcessoLegislativo.Leis

/-!
# Art. 60 — dinâmica do poder reformador: dupla revisão e rigidez

Exemplo trabalhado da convenção Definição / Teorema / Prova / Conjectura
(`docs/10-definicoes-teoremas-provas-conjecturas.md`).

Texto conferido (`fontes/camara-cf88-atualizada-2026-12-09-ec142.html`, redação original):
> § 4º Não será objeto de deliberação a proposta de emenda tendente a abolir:
> I - a forma federativa de Estado; II - o voto direto, secreto, universal e periódico;
> III - a separação dos Poderes; IV - os direitos e garantias individuais.

**Pergunta.** Uma sequência de emendas, cada uma admissível quando votada, chega a um resultado
que nenhuma emenda isolada alcançaria? Exemplo: a primeira emenda retira a forma federativa do
rol do § 4º; a segunda, já sem o limite, abole a Federação. É a "dupla revisão", ligada ao
paradoxo da autorreferência discutido por Alf Ross (*Mind*, 1969).

O § 4º não diz se retirar um item do próprio rol é "tender a abolir" esse item. A resposta
depende de leitura. Por isso as duas leituras entram como definições nomeadas
(`leituraLiteral` e `leituraLimiteImplicito`), nunca como `axiom`. Os teoremas dizem qual
leitura usam.

**Rigidez.** No fim do arquivo, os Arts. 60, § 2º, e 69 são comparados: toda aprovação de PEC
alcança o quórum de lei complementar, e o contrário falha.
-/

namespace Constituicao1988.TituloIV.ProcessoLegislativo.PoderReformador

open Constituicao1988.Nucleo
open Constituicao1988.TituloIV.ProcessoLegislativo

/-! ## Definições -/

/--
**Definição 1 (estado reformável).** Recorte do texto relevante para o poder reformador:
para cada núcleo do § 4º, se o núcleo vigora no texto e se o § 4º ainda o protege.

Dispositivos: `art60_par4`.
-/
structure EstadoReforma where
  vigora : ClausulaPetrea → Bool
  protegido : ClausulaPetrea → Bool

/-- **Definição 2 (estado de 1988).** Os quatro núcleos vigoram e estão protegidos (redação
original do § 4º, mantida até a EC 142).

Dispositivos: `art60_par4`.
-/
def estadoCF88 : EstadoReforma where
  vigora := fun _ => true
  protegido := fun _ => true

/-- **Definição 3 (efeito de uma emenda).** Para cada núcleo: se a emenda o abole e se a
emenda o retira do rol do § 4º.

Dispositivos: `art60_par4`.
-/
structure EfeitoEmenda where
  abole : ClausulaPetrea → Bool
  retiraDoRol : ClausulaPetrea → Bool

/-- **Definição 4 (promulgação).** Estado resultante de uma emenda. Um núcleo abolido não
volta, e um núcleo retirado do rol não volta a ser protegido. -/
def aplicar (s : EstadoReforma) (e : EfeitoEmenda) : EstadoReforma where
  vigora := fun c => s.vigora c && !e.abole c
  protegido := fun c => s.protegido c && !e.retiraDoRol c

/-- Estado após uma sequência de emendas, na ordem de promulgação. -/
def aplicarTodas : EstadoReforma → List EfeitoEmenda → EstadoReforma
  | s, [] => s
  | s, e :: es => aplicarTodas (aplicar s e) es

/-- **Definição 5 (leitura do § 4º).** Critério que diz, em cada estado, se a proposta pode ser
objeto de deliberação.

Dispositivos: `art60_par4`.
-/
abbrev Leitura := EstadoReforma → EfeitoEmenda → Prop

/-- **Definição 6 (leitura literal).** Só é barrada a emenda que abole núcleo ainda protegido.
Retirar o núcleo do rol não conta, por si, como tendente a aboli-lo.

Dispositivos: `art60_par4`.
-/
def leituraLiteral : Leitura :=
  fun s e => ∀ c, s.protegido c = true → e.abole c = false

/-- **Definição 7 (hipótese interpretativa: limite implícito).** Também é barrada a emenda que
retira do rol um núcleo protegido: o próprio § 4º fica fora do alcance do poder reformador.
Leitura associada, na doutrina brasileira, aos limites materiais implícitos do poder de reforma.
O texto não a enuncia; por isso ela é hipótese, não regra.

Dispositivos: `art60_par4`.
-/
def leituraLimiteImplicito : Leitura :=
  fun s e => ∀ c, s.protegido c = true → e.abole c = false ∧ e.retiraDoRol c = false

/-- Sequência admissível: cada emenda é admissível no estado em que é votada.

Dispositivos: `art60_par4`. -/
def sequenciaAdmissivel (L : Leitura) : EstadoReforma → List EfeitoEmenda → Prop
  | _, [] => True
  | s, e :: es => L s e ∧ sequenciaAdmissivel L (aplicar s e) es

/-! ### Emendas usadas como testemunhas -/

/-- Emenda que não abole nem retira nada. -/
def emendaNeutra : EfeitoEmenda where
  abole := fun _ => false
  retiraDoRol := fun _ => false

/-- Primeira emenda da dupla revisão: retira a forma federativa do rol, sem aboli-la. -/
def retirarFederacaoDoRol : EfeitoEmenda where
  abole := fun _ => false
  retiraDoRol := fun c => decide (c = .formaFederativaEstado)

/-- Segunda emenda da dupla revisão: abole a forma federativa. -/
def abolirFederacao : EfeitoEmenda where
  abole := fun c => decide (c = .formaFederativaEstado)
  retiraDoRol := fun _ => false

/-! ## Teoremas -/

/-- **Lema 1.** A leitura do limite implícito é mais exigente que a literal.

Dispositivos: `art60_par4`. -/
theorem limiteImplicito_implica_literal (s : EstadoReforma) (e : EfeitoEmenda)
    (h : leituraLimiteImplicito s e) : leituraLiteral s e :=
  fun c hc => (h c hc).1

/-- **Lema 2 (não-vacuidade).** As duas leituras admitem alguma emenda e barram alguma emenda:
nenhuma das duas é trivialmente verdadeira ou falsa.

Dispositivos: `art60_par4`.
-/
theorem leituras_nao_vacuas :
    leituraLimiteImplicito estadoCF88 emendaNeutra ∧
    leituraLiteral estadoCF88 retirarFederacaoDoRol ∧
    ¬ leituraLimiteImplicito estadoCF88 retirarFederacaoDoRol ∧
    ¬ leituraLiteral estadoCF88 abolirFederacao := by
  refine ⟨fun _ _ => ⟨rfl, rfl⟩, fun _ _ => rfl, ?_, ?_⟩
  · intro h
    have := (h .formaFederativaEstado rfl).2
    cases this
  · intro h
    have := h .formaFederativaEstado rfl
    cases this

/--
**Teorema 1 (uma emenda não basta).** Na leitura literal, partindo de 1988, nenhuma emenda
admissível abole um núcleo.

*Prova.* Em 1988 todo núcleo está protegido; a leitura literal barra abolir núcleo protegido.

Dispositivos: `art60_par4`, `art60_par4_inc1`, `art60_par4_inc2`, `art60_par4_inc3`,
`art60_par4_inc4`.
-/
theorem uma_emenda_nao_abole (e : EfeitoEmenda) (h : leituraLiteral estadoCF88 e)
    (c : ClausulaPetrea) : (aplicar estadoCF88 e).vigora c = true := by
  have hc : e.abole c = false := h c rfl
  simp [aplicar, estadoCF88, hc]

/--
**Teorema 2 (dupla revisão na leitura literal).** Duas emendas, cada uma admissível quando
votada, abolem a forma federativa de Estado.

*Prova.* Testemunha explícita: `retirarFederacaoDoRol` e depois `abolirFederacao`. A primeira não
abole nada. Depois dela a Federação deixa de estar protegida, e a segunda só abole a Federação.

Dispositivos: `art60_par4`, `art60_par4_inc1`.
-/
theorem dupla_revisao_literal :
    sequenciaAdmissivel leituraLiteral estadoCF88 [retirarFederacaoDoRol, abolirFederacao] ∧
    (aplicarTodas estadoCF88 [retirarFederacaoDoRol, abolirFederacao]).vigora
      .formaFederativaEstado = false := by
  refine ⟨⟨fun _ _ => rfl, ?_, trivial⟩, rfl⟩
  intro c hc
  cases c
  · simp [aplicar, estadoCF88, retirarFederacaoDoRol] at hc
  all_goals rfl

/--
**Teorema 3 (invariância sob o limite implícito).** Em qualquer sequência admissível na leitura
do limite implícito, um núcleo protegido e vigente continua protegido e vigente.

*Prova.* Indução na sequência. Em cada passo a leitura barra abolir e retirar do rol o núcleo
protegido, então as duas marcas se mantêm no estado seguinte.

Dispositivos: `art60_par4`.
-/
theorem invariancia_limite_implicito :
    ∀ (es : List EfeitoEmenda) (s : EstadoReforma) (c : ClausulaPetrea),
      sequenciaAdmissivel leituraLimiteImplicito s es →
      s.protegido c = true → s.vigora c = true →
      (aplicarTodas s es).protegido c = true ∧ (aplicarTodas s es).vigora c = true
  | [], _, _, _, hp, hv => ⟨hp, hv⟩
  | e :: es, s, c, ⟨he, hes⟩, hp, hv => by
      have ⟨hab, hret⟩ := he c hp
      have hp' : (aplicar s e).protegido c = true := by simp [aplicar, hp, hret]
      have hv' : (aplicar s e).vigora c = true := by simp [aplicar, hv, hab]
      exact invariancia_limite_implicito es (aplicar s e) c hes hp' hv'

/-- **Corolário 3.1.** Sob o limite implícito, nenhuma sequência admissível de emendas abole,
a partir de 1988, qualquer dos quatro núcleos do § 4º.

Dispositivos: `art60_par4`, `art60_par4_inc1`, `art60_par4_inc2`, `art60_par4_inc3`,
`art60_par4_inc4`.
-/
theorem nucleos_perpetuos_limite_implicito (es : List EfeitoEmenda)
    (h : sequenciaAdmissivel leituraLimiteImplicito estadoCF88 es) (c : ClausulaPetrea) :
    (aplicarTodas estadoCF88 es).vigora c = true :=
  (invariancia_limite_implicito es estadoCF88 c h rfl rfl).2

/-! ## Enunciados de conjecturas (registradas em `Constituicao1988.Catalogo`) -/

/-- Enunciado da conjectura C-01: na leitura literal, toda sequência admissível preserva a
forma federativa.

Dispositivos: `art60_par4`, `art60_par4_inc1`.
-/
def invarianciaLiteral : Prop :=
  ∀ es : List EfeitoEmenda, sequenciaAdmissivel leituraLiteral estadoCF88 es →
    (aplicarTodas estadoCF88 es).vigora .formaFederativaEstado = true

/-- **Teorema 4 (refutação de C-01).** Segue do Teorema 2.

Dispositivos: `art60_par4`, `art60_par4_inc1`. -/
theorem invarianciaLiteral_falsa : ¬ invarianciaLiteral := by
  intro h
  have hdup := dupla_revisao_literal
  have hv := h _ hdup.1
  rw [hdup.2] at hv
  cases hv

/-- Enunciado da conjectura C-02: sob o limite implícito, toda sequência admissível preserva os
quatro núcleos.

Dispositivos: `art60_par4`, `art60_par4_inc1`, `art60_par4_inc2`, `art60_par4_inc3`,
`art60_par4_inc4`.
-/
def invarianciaLimiteImplicito : Prop :=
  ∀ (es : List EfeitoEmenda) (c : ClausulaPetrea),
    sequenciaAdmissivel leituraLimiteImplicito estadoCF88 es →
    (aplicarTodas estadoCF88 es).vigora c = true

/-- Dispositivos: `art60_par4`, `art60_par4_inc1`, `art60_par4_inc2`, `art60_par4_inc3`,
`art60_par4_inc4`. -/
theorem invarianciaLimiteImplicito_verdadeira : invarianciaLimiteImplicito :=
  fun es c h => nucleos_perpetuos_limite_implicito es h c

/--
Enunciado da conjectura C-03: na leitura literal, partindo de 1988, um núcleo que
continua no rol ao fim de uma sequência admissível continua vigente. Equivale a dizer que abolir
um núcleo exige retirá-lo antes do rol: a dupla revisão é necessária, não só suficiente.

Plano de prova: indução na sequência, generalizando o estado, com o lema de que a proteção,
uma vez perdida, não volta (`aplicar` só desliga `protegido`).

Dispositivos: `art60_par4`.
-/
def precedenciaDaRetirada : Prop :=
  ∀ (es : List EfeitoEmenda) (c : ClausulaPetrea),
    sequenciaAdmissivel leituraLiteral estadoCF88 es →
    (aplicarTodas estadoCF88 es).protegido c = true →
    (aplicarTodas estadoCF88 es).vigora c = true

/-- Uma vez retirada a proteção de um núcleo, nenhuma sequência de emendas a restaura.

Dispositivos: `art60_par4`. -/
theorem protegido_falso_permanece :
    ∀ (es : List EfeitoEmenda) (s : EstadoReforma) (c : ClausulaPetrea),
      s.protegido c = false → (aplicarTodas s es).protegido c = false
  | [], _, _, h => h
  | e :: es, s, c, h =>
      protegido_falso_permanece es (aplicar s e) c (by simp [aplicar, h])

/-- **Lema (invariância condicional na leitura literal).** Partindo de qualquer estado em que
o núcleo `c` vigora, se ao final de uma sequência admissível na leitura literal `c` continua
protegido, então `c` continua vigente.

Dispositivos: `art60_par4`. -/
theorem precedencia_retirada_geral :
    ∀ (es : List EfeitoEmenda) (s : EstadoReforma) (c : ClausulaPetrea),
      sequenciaAdmissivel leituraLiteral s es →
      s.vigora c = true →
      (aplicarTodas s es).protegido c = true →
      (aplicarTodas s es).vigora c = true
  | [], _, _, _, hv, _ => hv
  | e :: es, s, c, ⟨he, hes⟩, hv, hpf => by
      change (aplicarTodas (aplicar s e) es).protegido c = true at hpf
      have hpe : (aplicar s e).protegido c = true := by
        cases h : (aplicar s e).protegido c with
        | true => rfl
        | false =>
          have hbot := protegido_falso_permanece es (aplicar s e) c h
          rw [hbot] at hpf
          cases hpf
      have hps : s.protegido c = true := by
        cases h : s.protegido c with
        | true => rfl
        | false =>
          simp [aplicar, h] at hpe
      have hab : e.abole c = false := he c hps
      have hv' : (aplicar s e).vigora c = true := by simp [aplicar, hv, hab]
      exact precedencia_retirada_geral es (aplicar s e) c hes hv' hpf

/-- **Teorema (prova de C-03).** Na leitura literal, partindo de 1988, todo núcleo que
continua protegido ao fim de uma sequência admissível continua vigente: abolir um núcleo
exige retirá-lo antes do rol.

Dispositivos: `art60_par4`, `art60_par4_inc1`, `art60_par4_inc2`, `art60_par4_inc3`,
`art60_par4_inc4`. -/
theorem precedenciaDaRetirada_verdadeira : precedenciaDaRetirada :=
  fun es c h hpf => precedencia_retirada_geral es estadoCF88 c h rfl hpf

/-! ## Rigidez: Art. 60, § 2º × Art. 69 -/

/-- Votação usada como testemunha: 257/513 e 41/81 nos dois turnos. -/
def votacaoMaioriaAbsolutaSemTresQuintos : VotacaoBicameralPEC :=
  { totalDeputados := 513, votosCamaraTurno1 := 257, votosCamaraTurno2 := 257
  , totalSenadores := 81, votosSenadoTurno1 := 41, votosSenadoTurno2 := 41 }

/-- Enunciado da conjectura C-04: o rito de emenda exige estritamente mais que o de lei
complementar. Toda aprovação de PEC alcança, no primeiro turno de cada Casa, a maioria absoluta
do Art. 69; e há votação com maioria absoluta nas duas Casas sem os três quintos do Art. 60, § 2º.

Dispositivos: `art60_par2`, `art69_cpt`.
-/
def rigidezEstrita : Prop :=
  (∀ v : VotacaoBicameralPEC, aprovadaBicameralPEC v →
      aprovadaLeiComplementarArt69 v.votosCamaraTurno1 v.totalDeputados
        v.votosSenadoTurno1 v.totalSenadores) ∧
  (∃ v : VotacaoBicameralPEC,
      aprovadaLeiComplementarArt69 v.votosCamaraTurno1 v.totalDeputados
        v.votosSenadoTurno1 v.totalSenadores ∧
      ¬ aprovadaBicameralPEC v)

/--
**Teorema 5 (rigidez estrita).**

*Prova.* Primeira parte: três quintos implicam maioria absoluta (`tresQuintos_implica_maioriaAbsoluta`).
Segunda parte: 257/513 e 41/81 alcançam a maioria absoluta, mas 5 × 257 = 1.285 < 3 × 513 = 1.539.

Dispositivos: `art60_par2`, `art69_cpt`.
-/
theorem rigidez_estrita : rigidezEstrita := by
  refine ⟨fun v h => ⟨tresQuintos_implica_maioriaAbsoluta h.1,
                      tresQuintos_implica_maioriaAbsoluta h.2.2.1⟩, ?_⟩
  refine ⟨votacaoMaioriaAbsolutaSemTresQuintos,
          ⟨camara513_maioriaAbsoluta_257, senado81_maioriaAbsoluta_41⟩, ?_⟩
  intro h
  have h1 : atingeTresQuintos 257 513 := h.1
  have := h1.2.2
  omega

end Constituicao1988.TituloIV.ProcessoLegislativo.PoderReformador
