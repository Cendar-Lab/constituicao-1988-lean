# Guia Didático — Como ler e verificar a CF/88 em Lean 4

Este guia explica, em linguagem direta (para quem vem do Direito ou da Computação), como o texto constitucional é modelado em **Lean 4 puro** neste repositório e como o computador verifica as provas sem margem para erro de cálculo ou omissão.

## 1. Como ler um arquivo `.lean` da CF/88 em 3 minutos

Todo módulo dentro de `Constituicao1988/` segue a mesma anatomia:

1. **Etiqueta de rastreabilidade (`-- @cf88:`) no topo**
   Liga o código diretamente ao artigo oficial, à última Emenda incorporada e ao snapshot travado por SHA-256 em `fontes/MANIFESTO.sha256`.
   ```lean
   -- @cf88: id=art-60-emenda-constitucional art=art-60 status=formalizado ec=original fonte=camara-cf88-atualizada-2026-12-09-ec142.html
   ```
2. **Tipos (`inductive` e `structure`) — o vocabulário da norma**
   - `inductive` representa um **rol fechado** (ex.: os 4 incisos das Cláusulas Pétreas no Art. 60, § 4º, ou os 7 cargos privativos de brasileiro nato no Art. 12, § 3º).
   - `structure` representa um **registro com campos obrigatórios** (ex.: uma `TramitacaoPEC` contém proposta, iniciativa, contexto circunstancial, histórico na sessão e votação nos 4 turnos).
3. **Regras (`def`) — o que a Constituição manda ou proíbe**
   - Funções que retornam **`Bool`** (`true`/`false`) servem para decisões computáveis instantâneas (ex.: `incideIPVAArt155P6III`).
   - Predicados que retornam **`Prop`** expressam propriedades lógicas gerais (ex.: `pecAprovadaNoModelo`, `atingeTresQuintos`), sobre as quais escrevemos provas válidas para **qualquer** entrada possível.
   - Art. 60: `pecAprovadaNoModelo` verifica a aprovação; `emendaPromulgadaNoModelo` exige também registro com número de ordem e as duas Mesas. O registro é informado, não autenticado; o modelo não verifica a sequência dos números.
4. **Teoremas (`theorem`) — garantias verificadas pelo kernel do Lean 4**
   Um `theorem` só compila se a prova for 100% válida segundo a lógica do kernel. Como nosso auditor em C11 (`cf88_auditar`) proíbe `sorry`, `admit`, `axiom`, `native_decide`, `unsafe` e `partial`, **nenhuma afirmação passa sem demonstração real**.

## 2. Por que usamos aritmética inteira exata (e nunca ponto flutuante)

Em computadores comuns, números decimais (`float`/`double`) sofrem arredondamento (`0.1 + 0.2 ≠ 0.3`). Na Constituição, um único voto decide a aprovação de uma Emenda ou de um impeachment.

Por isso, todas as frações e percentuais são expressos em **inteiros exatos (`Nat`)**:

| Regra constitucional | Expressão exata em Lean 4 | Exemplo real |
|---|---|---|
| Maioria absoluta (Art. 69) | `2 * votos > total` | Câmara (513): `257` passa (`514 > 513`), `256` falha (`512 ≤ 513`) |
| Três quintos (Art. 60, § 2º) | `5 * votos ≥ 3 * total` | Senado (81): `49` passa (`245 ≥ 243`), `48` falha (`240 < 243`) |
| Dois terços (Arts. 51 I, 103-A) | `3 * votos ≥ 2 * total` | STF (11): `8` passa (`24 ≥ 22`), `7` falha (`21 < 22`) |
| Emendas individuais (Art. 166, § 9º-A) | `155 + 45 = 200` (centésimos de %) | `1,55%` (CD) + `0,45%` (SF) = `2,00%` da RCL |
| Repartição IR/IPI/IS (Art. 159, I) | `215 + 225 + 30 + 10 + 10 + 10 = 500` | `21,5% + 22,5% + 3% + 1% + 1% + 1% = 50,0%` |

Em `Constituicao1988/TituloIV/ProcessoLegislativo/Quoruns.lean`, o predicado geral `atingeFracao num den votos total` permite provar **de uma só vez** que toda fração mais rigorosa implica qualquer fração mais branda (`atingeFracao_enfraquece`) e que mais votos nunca derrubam um quórum já atingido (`atingeFracao_monotono`).

## 3. De testes pontuais a provas universais (`∀`)

Um teste comum verifica um exemplo ("um município de 20.000 habitantes tem até 11 vereadores"). Uma **prova universal** em Lean 4 verifica **infinitos casos ao mesmo tempo**.

Exemplo real em `Constituicao1988/AuditoriaTransversal.lean`:
- O Art. 29, IV (EC 58/2009) define **24 faixas populacionais** de Vereadores (de 9 até 55).
- O Art. 100, § 23 (EC 136/2025) define **9 faixas escalonadas** de precatórios (de 1,0% até 5,0% da RCL).
- Em vez de testar centenas de combinações na mão, provamos por indução estrutural um único teorema genérico (`escada_monotona`) e o aplicamos às duas tabelas constitucionais. O kernel certifica que, para **quaisquer** populações `p1 ≤ p2` (de `0` até o infinito), o teto constitucional de Vereadores jamais diminui (`vereadores_art29IV_monotono_universal`).

## 4. Onde entra a interpretação jurídica (sem `axiom`)

A Constituição combina **regras objetivas** (prazos, quóruns, idades, percentuais, competências taxativas) com **conceitos abertos** (ex.: "relevância e urgência" no Art. 62; "tendente a abolir" no Art. 60, § 4º).

A disciplina do projeto é clara:
- **Nunca** declaramos `axiom` global para forçar uma tese controversa.
- Premissas abertas entram como **campos explícitos** (ex.: `pressupostosAtendidos : Bool` ou `efeito : ClausulaPetrea → EfeitoSobreClausula`) documentados com `HipoteseInterpretativa` (`Nucleo/Deontica.lean`).
- Assim, o Lean 4 prova rigorosamente as **consequências lógicas** ("*se* uma PEC tende a abolir qualquer cláusula pétrea, *então* é inadmissível"; "*se* vigora Estado de Sítio, *então* nenhuma PEC é válida"), deixando transparente o que vem do texto expresso e o que depende de juízo interpretativo.

## 5. Como elevar uma unidade de `formalizado` para `revisado` e `auditado`

Hoje todas as 69 unidades `@cf88` (428/428 artigos) estão em `formalizado` com `0` erros e `0` `sorry`. O caminho de maturação contínua segue dois degraus objetivos (definidos em `docs/01-processo-formalizacao.md`):

1. **`revisado`:** revisão independente por segunda sessão/revisor conferindo artigo por artigo contra `fontes/camara-cf88-atualizada-2026-12-09-ec142.html`, ampliando teoremas universais e validando casos de fronteira.
2. **`auditado`:** validação humana (jurista ou titular) confirmando fidelidade doutrinária, clareza das premissas interpretativas e ausência de simplificações indevidas.
