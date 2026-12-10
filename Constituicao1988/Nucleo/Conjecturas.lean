-- @cf88: id=nucleo-conjecturas art=nucleo status=formalizado ec=EC-142 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
/-!
# Núcleo — conjecturas cuja situação o kernel confere

Convenção completa em `docs/10-definicoes-teoremas-provas-conjecturas.md`.

Uma **conjectura** é um enunciado (`Prop`) sobre as definições do projeto que ainda pode estar
sem prova. Ela nunca entra como `sorry` nem como `axiom`. Entra como um registro
`Conjectura` cuja `situacao` é conferida pelo kernel:

- `aberta`: o enunciado existe e compila, mas não há prova nem refutação no repositório;
- `provada h`: exige `h : enunciado`, isto é, um teorema;
- `refutada h`: exige `h : ¬ enunciado`, isto é, um contraexemplo provado.

Assim, declarar uma conjectura como provada sem prova não compila.
-/

namespace Constituicao1988.Nucleo

/-- Situação de uma conjectura. `provada` e `refutada` carregam a prova correspondente. -/
inductive SituacaoConjectura (P : Prop) where
  | aberta
  | provada (prova : P)
  | refutada (refutacao : ¬ P)

/-- Rótulo da situação, para relatórios e inventário. -/
def SituacaoConjectura.rotulo {P : Prop} : SituacaoConjectura P → String
  | .aberta => "aberta"
  | .provada _ => "provada"
  | .refutada _ => "refutada"

/-- Pergunta a que a conjectura responde. -/
inductive NaturezaConjectura where
  /-- Duas regras não exigem condutas incompatíveis. -/
  | consistencia
  /-- Todo caso recebe ao menos uma resposta (sem lacuna). -/
  | cobertura
  /-- Todo caso recebe exatamente uma resposta (sem lacuna nem sobreposição). -/
  | particao
  /-- Uma propriedade é preservada por emendas ou eventos sucessivos. -/
  | invariancia
  /-- Um rito exige estritamente mais que outro. -/
  | hierarquia
  /-- Uma grandeza nunca diminui (ou nunca aumenta) quando outra cresce. -/
  | monotonicidade
  /-- A resposta é a mesma em todas as leituras de um trecho ambíguo. -/
  | independenciaDeLeitura
  deriving Repr, DecidableEq

/--
Registro de uma conjectura.

- `dispositivos`: URNs LexML dos dispositivos envolvidos
  (ex.: `urn:lex:br:federal:constituicao:1988-10-05;1988!art60_par4`);
- `hipoteses`: leituras interpretativas de que o enunciado depende (vazia se nenhuma);
- `enunciado`: a proposição em Lean;
- `situacao`: aberta, provada ou refutada, conferida pelo kernel.
-/
structure Conjectura where
  id : String
  titulo : String
  dispositivos : List String
  natureza : NaturezaConjectura
  hipoteses : List String
  enunciado : Prop
  situacao : SituacaoConjectura enunciado

/-- Uma conjectura está resolvida quando foi provada ou refutada. -/
def Conjectura.resolvida (c : Conjectura) : Bool :=
  match c.situacao with
  | .aberta => false
  | .provada _ => true
  | .refutada _ => true

-- Verificações de não-vacuidade: os três construtores são utilizáveis.

theorem situacao_provada_rotulo : (SituacaoConjectura.provada (P := True) trivial).rotulo = "provada" := rfl

theorem situacao_refutada_rotulo :
    (SituacaoConjectura.refutada (P := False) (fun h => h)).rotulo = "refutada" := rfl

theorem situacao_aberta_rotulo : (SituacaoConjectura.aberta (P := True)).rotulo = "aberta" := rfl

end Constituicao1988.Nucleo
