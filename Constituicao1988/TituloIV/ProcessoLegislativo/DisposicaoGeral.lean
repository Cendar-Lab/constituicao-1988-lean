-- @cf88: id=art-59-especies-normativas art=art-59 status=formalizado ec=original fonte=camara-cf88-atualizada-2026-12-09-ec142.html
import Constituicao1988.Nucleo.Estrutura
import Constituicao1988.Nucleo.Deontica

/-!
# Subseção I — Disposição Geral do Processo Legislativo (Art. 59)

Texto oficial conferido (`fontes/camara-cf88-atualizada-2026-12-09-ec142.html`, redação original
mantida até a EC 142):
> Art. 59. O processo legislativo compreende a elaboração de:
> I - emendas à Constituição;
> II - leis complementares;
> III - leis ordinárias;
> IV - leis delegadas;
> V - medidas provisórias;
> VI - decretos legislativos;
> VII - resoluções.
> Parágrafo único. Lei complementar disporá sobre a elaboração, redação, alteração e
> consolidação das leis.
-/

namespace Constituicao1988.TituloIV.ProcessoLegislativo

open Constituicao1988.Nucleo

/-- As sete espécies normativas primárias enumeradas no Art. 59, I a VII.

Dispositivos: `art59_cpt`, `art59_cpt_inc1`, `art59_cpt_inc2`, `art59_cpt_inc3`, `art59_cpt_inc4`,
`art59_cpt_inc5`, `art59_cpt_inc6`, `art59_cpt_inc7`. -/
inductive EspecieNormativa where
  | emendaConstitucional
  | leiComplementar
  | leiOrdinaria
  | leiDelegada
  | medidaProvisoria
  | decretoLegislativo
  | resolucao
  deriving Repr, DecidableEq

/-- Lista exaustiva das sete espécies normativas do Art. 59.

Dispositivos: `art59_cpt`, `art59_cpt_inc1`, `art59_cpt_inc2`, `art59_cpt_inc3`, `art59_cpt_inc4`,
`art59_cpt_inc5`, `art59_cpt_inc6`, `art59_cpt_inc7`. -/
def todasEspeciesNormativas : List EspecieNormativa :=
  [ .emendaConstitucional
  , .leiComplementar
  , .leiOrdinaria
  , .leiDelegada
  , .medidaProvisoria
  , .decretoLegislativo
  , .resolucao
  ]

/-- Mapeia cada espécie normativa ao respectivo inciso do Art. 59.

Dispositivos: `art59_cpt_inc1`, `art59_cpt_inc2`, `art59_cpt_inc3`, `art59_cpt_inc4`,
`art59_cpt_inc5`, `art59_cpt_inc6`, `art59_cpt_inc7`. -/
def EspecieNormativa.referencia : EspecieNormativa → RefNormativa
  | .emendaConstitucional => refIncisoCaput 59 1
  | .leiComplementar      => refIncisoCaput 59 2
  | .leiOrdinaria         => refIncisoCaput 59 3
  | .leiDelegada          => refIncisoCaput 59 4
  | .medidaProvisoria     => refIncisoCaput 59 5
  | .decretoLegislativo   => refIncisoCaput 59 6
  | .resolucao            => refIncisoCaput 59 7

/-- Indica se a espécie normativa exige sanção ou veto do Presidente da República (Arts. 60 § 3º, 66, 68).

Dispositivos: `art60_par3`, `art66_cpt`. -/
def EspecieNormativa.sujeitaASancaoPresidencial : EspecieNormativa → Bool
  | .emendaConstitucional => false
  | .leiComplementar      => true
  | .leiOrdinaria         => true
  | .leiDelegada          => false
  | .medidaProvisoria     => false
  | .decretoLegislativo   => false
  | .resolucao            => false

/-- Norma do parágrafo único do Art. 59: reserva de lei complementar para técnica legislativa.

Dispositivos: `art59_par1u`. -/
def normaArt59ParagrafoUnico : NormaConstitucional :=
  { ref := refParagrafoUnico 59
  , modalidade := .obrigacao
  , vigencia := .redacaoOriginal
  , clausulaPetrea := false
  }

/-- Espécie exigida pelo Art. 59, parágrafo único, para dispor sobre elaboração e redação das leis.

Dispositivos: `art59_par1u`. -/
def especieExigidaArt59PU : EspecieNormativa := .leiComplementar

/-- Dispositivos: `art59_cpt`, `art59_cpt_inc1`, `art59_cpt_inc2`, `art59_cpt_inc3`, `art59_cpt_inc4`,
`art59_cpt_inc5`, `art59_cpt_inc6`, `art59_cpt_inc7`. -/
theorem todasEspeciesNormativas_exaustivo (e : EspecieNormativa) :
    e ∈ todasEspeciesNormativas := by
  cases e <;> simp [todasEspeciesNormativas]

/-- Dispositivos: `art59_cpt`. -/
theorem todasEspeciesNormativas_contagem :
    todasEspeciesNormativas.length = 7 := rfl

/-- Dispositivos: `art59_cpt_inc1`, `art59_cpt_inc2`, `art59_cpt_inc3`, `art59_cpt_inc4`,
`art59_cpt_inc5`, `art59_cpt_inc6`, `art59_cpt_inc7`. -/
theorem especieNormativa_referencia_injetiva (a b : EspecieNormativa)
    (h : a.referencia = b.referencia) : a = b := by
  cases a <;> cases b <;> first | rfl | (simp [EspecieNormativa.referencia, refIncisoCaput] at h)

/-- Dispositivos: `art60_par3`. -/
theorem emendaConstitucional_sem_sancao :
    EspecieNormativa.emendaConstitucional.sujeitaASancaoPresidencial = false := rfl

/-- Dispositivos: `art66_cpt`. -/
theorem leiComplementar_sujeita_a_sancao :
    EspecieNormativa.leiComplementar.sujeitaASancaoPresidencial = true := rfl

/-- Dispositivos: `art59_par1u`. -/
theorem art59_pu_exige_lei_complementar :
    especieExigidaArt59PU = .leiComplementar := rfl

end Constituicao1988.TituloIV.ProcessoLegislativo
