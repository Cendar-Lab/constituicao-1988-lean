-- @cf88: id=titulo-9-arts-233-a-250-disposicoes-gerais art=arts-233-250 status=formalizado ec=EC-135 fonte=camara-cf88-atualizada-2026-12-09-ec142.html
import Constituicao1988.Nucleo.Estrutura

/-!
# Título IX — Das Disposições Constitucionais Gerais (Arts. 233 a 250)

Formalização conferida contra `fontes/camara-cf88-atualizada-2026-12-09-ec142.html`:
- **Art. 233:** expressamente **revogado pela Emenda Constitucional nº 28, de 2000**;
- **Arts. 234–235:** vedação de a União assumir encargos de pessoal inativo ou dívida na criação
  de Estado; regras básicas dos **10 primeiros anos** de Estado novo (Assembleia 17 ou 24 dep.,
  máx. 10 Secretarias, TCE 3 membros, TJ 7 desembargadores = 5 magistrados + 2 quinto, limite
  de pessoal de 50%, transferência escalonada de encargos de ex-Território: 20% no 6º ano + 30%
  no 7º + 50% no 8º = 100%);
- **Art. 236:** serviços notariais e de registro em caráter privado por delegação, concurso
  obrigatório, vedada vacância sem abertura de concurso por mais de **6 meses** (§ 3º);
- **Arts. 237–238:** fiscalização do comércio exterior pelo Ministério da Fazenda e combustíveis;
- **Art. 239 (EC 103/2019 e EC 135/2024):** PIS/PASEP financia seguro-desemprego, previdência e
  abono salarial; mínimo de **28%** destinado ao **BNDES** (§ 1º — EC 103/2019); piso constitucional
  de elegibilidade do abono salarial não inferior a **1,5 salário mínimo** (§ 3º-A — EC 135/2024);
- **Arts. 240–242:** Sistema S (ressalva ao Art. 195), consórcios públicos (EC 19/1998), ensino de
  História do Brasil e manutenção do Colégio Pedro II na órbita federal;
- **Art. 243 (EC 81/2014):** expropriação **sem qualquer indenização** de propriedades rurais ou
  urbanas com culturas ilegais de psicotrópicos ou exploração de **trabalho escravo**;
- **Arts. 244–245:** acessibilidade e assistência a dependentes carentes de vítimas de crime doloso;
- **Art. 246 (EC 6/1995 e EC 32/2001):** vedação de Medida Provisória na regulamentação de artigo
  constitucional alterado por Emenda promulgada entre **1º/01/1995 e 11/09/2001** (EC 32/2001);
- **Arts. 247–250 (EC 19/1998 e EC 20/1998):** garantias especiais em carreiras exclusivas de Estado
  com contraditório e ampla defesa, teto do Art. 37, XI para benefícios previdenciários especiais
  e fundos previdenciários integrados da União, Estados, DF e Municípios.
-/

namespace Constituicao1988.TituloIX

open Constituicao1988.Nucleo

/-- Art. 233: expressamente revogado pela Emenda Constitucional nº 28, de 2000. -/
def vigenciaArt233 : EstadoVigencia :=
  .revogadaPor { numero := 28, ano := 2000 }

-- === Art. 235: Normas dos 10 primeiros anos da criação de Estado ===

def prazoRegimeInicialNovoEstadoAnosArt235 : Nat := 10
def maximoSecretariasNovoEstadoArt235II : Nat := 10
def membrosTCENovoEstadoArt235III : Nat := 3
def desembargadoresTJNovoEstadoArt235IV : Nat := 7
def desembargadoresMagistradosTJNovoEstadoArt235Va : Nat := 5
def desembargadoresQuintoTJNovoEstadoArt235Vb : Nat := 2
def limiteDespesaPessoalNovoEstadoPctArt235XI : Nat := 50

/-- Art. 235, I: número de deputados estaduais nos 10 primeiros anos de Estado novo. -/
def deputadosAssembleiaNovoEstadoArt235I (populacao : Nat) : Nat :=
  if populacao < 600000 then 17 else 24

/-- Art. 235, IX: assunção escalonada dos encargos de pessoal de ex-Território (20% + 30% + 50% = 100%). -/
def percentualEncargosNovoEstadoAno6Art235IXa : Nat := 20
def acrescimoEncargosNovoEstadoAno7Art235IXb : Nat := 30
def acrescimoEncargosNovoEstadoAno8Art235IXb : Nat := 50

-- === Art. 236, § 3º: Vacância de Serventia Notarial/Registral ===

def prazoMaximoVacanciaServentiaMesesArt236P3 : Nat := 6

def vacanciaServentiaRegularArt236P3 (mesesSemAberturaConcurso : Nat) : Bool :=
  decide (mesesSemAberturaConcurso ≤ prazoMaximoVacanciaServentiaMesesArt236P3)

-- === Art. 239 (EC 103/2019 e EC 135/2024): PIS/PASEP e Abono Salarial ===

def percentualMinimoBNDES_PIS_PASEP_Art239P1 : Nat := 28 -- EC 103/2019
def pisoElegibilidadeAbonoDecimosSMArt239P3A : Nat := 15  -- 1,5 salário mínimo (EC 135/2024)

-- === Art. 243 (EC 81/2014): Expropriação por Psicotrópicos ou Trabalho Escravo ===

inductive CausaExpropriacaoArt243 where
  | culturaIlegalPsicotropicos
  | exploracaoTrabalhoEscravo
  deriving Repr, DecidableEq

/-- Art. 243: a expropriação por psicotrópicos ou trabalho escravo jamais gera indenização ao proprietário. -/
def indenizacaoExpropriacaoArt243 (_ : CausaExpropriacaoArt243) : Nat := 0

-- === Art. 246 (EC 32/2001): Vedação Temporal de Medida Provisória ===

/--
Art. 246 (EC 32/2001): vedada Medida Provisória na regulamentação de artigo constitucional cuja
redação tenha sido alterada por Emenda promulgada entre 1º/01/1995 (EC 5/1995) e a EC 32/2001
(inclusive: ECs nº 5 a nº 32).
-/
def mpVedadaPeloArt246 (numeroECAlteradora : Option Nat) : Bool :=
  match numeroECAlteradora with
  | none   => false
  | some n => decide (5 ≤ n && n ≤ 32)

-- === Teoremas verificados do Título IX ===

/-- Art. 233 foi revogado pela EC 28/2000 e não está vigente. -/
theorem art233_revogado_nao_vigente : vigenciaArt233.vigente = false := rfl

/-- Art. 235, IV–V e IX: composição exata do TJ inicial (5 + 2 = 7) e soma exata dos encargos (20% + 30% + 50% = 100%). -/
theorem art235_composicao_tj_e_escalonamento_exatos :
    desembargadoresMagistradosTJNovoEstadoArt235Va + desembargadoresQuintoTJNovoEstadoArt235Vb =
      desembargadoresTJNovoEstadoArt235IV ∧
    percentualEncargosNovoEstadoAno6Art235IXa +
      acrescimoEncargosNovoEstadoAno7Art235IXb +
      acrescimoEncargosNovoEstadoAno8Art235IXb = 100 :=
  ⟨rfl, rfl⟩

/-- Art. 236, § 3º: serventia vaga há 6 meses ainda está no prazo; há 7 meses viola a Constituição. -/
theorem serventia_vacancia_limite_6_meses_art236P3 :
    vacanciaServentiaRegularArt236P3 6 = true ∧ vacanciaServentiaRegularArt236P3 7 = false :=
  ⟨rfl, rfl⟩

/-- Art. 243 (EC 81/2014): tanto psicotrópicos quanto trabalho escravo acarretam indenização zero. -/
theorem expropriacao_art243_sem_indenizacao (c : CausaExpropriacaoArt243) :
    indenizacaoExpropriacaoArt243 c = 0 := rfl

/-- Art. 246 (EC 32/2001): artigos alterados entre a EC 5/1995 e a EC 32/2001 vedam MP; EC 33+ não caem na trava do Art. 246. -/
theorem art246_janela_ec5_a_ec32 :
    mpVedadaPeloArt246 (some 6) = true ∧
    mpVedadaPeloArt246 (some 32) = true ∧
    mpVedadaPeloArt246 (some 33) = false ∧
    mpVedadaPeloArt246 none = false :=
  ⟨rfl, rfl, rfl, rfl⟩

end Constituicao1988.TituloIX
