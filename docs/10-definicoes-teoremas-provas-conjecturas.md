# Definições, Teoremas, Provas e Conjecturas

Convenção para escrever e contar o que a biblioteca afirma sobre a CF/88. Vale para todo módulo novo e
para a revisão dos antigos. Exemplos completos: `Constituicao1988/TituloIV/ProcessoLegislativo/PoderReformador.lean`
e `Constituicao1988/TituloIII/FaixasArt29A.lean`.

## As categorias

| Categoria | Em Lean | Como marcar | Exemplo |
|---|---|---|---|
| **Definição** | `def`, `structure`, `inductive` | Docstring `**Definição N (nome).**` e o trecho da fonte travada que ela modela | `aplicaInciso` (art. 29-A) |
| **Hipótese interpretativa** | Definição alternativa nomeada ou parâmetro do teorema; nunca `axiom` | Docstring `**Definição N (hipótese interpretativa: ...)**` dizendo por que o texto não decide | `leituraLimiteImplicito`, `LeituraAcimaDe` |
| **Teorema** | `theorem` cujo enunciado tem `∀`, `∃` ou `→` | `**Teorema N (nome).**`; `Lema` e `Corolário` seguem a mesma regra | `invariancia_limite_implicito` |
| **Verificação** | `theorem` fechado sobre valores fixos (`rfl`, `decide`) | Sem numeração; serve de teste de regressão do modelo | `lacuna_oito_milhoes_e_um` |
| **Prova** | O termo Lean, conferido pelo kernel | Docstring com `*Prova.*` explicando a ideia em português | Teoremas 1 a 5 de `PoderReformador.lean` |
| **Conjectura** | Enunciado `Prop` com nome + entrada em `Constituicao1988.Catalogo.conjecturas` | Situação `aberta`, `provada h` ou `refutada h`, conferida pelo kernel | C-01 a C-10 |

O inventário (`bash scripts/inventario.sh`) separa teorema de verificação pelo enunciado: depois de desdobrar uma
vez os predicados do projeto, conta `∀`, `∃` e `→` no nível lógico (atravessando `∧`, `∨`, `¬` e `↔`). Zero
quantificador é verificação. Para cada teorema, o TSV lista as declarações do projeto usadas na prova.

## Regras

1. **Sem `sorry`.** Afirmação ainda sem prova vira conjectura `aberta` no catálogo, nunca teorema incompleto.
2. **Teorema e verificação contam separado** em README, relatórios e materiais públicos.
3. **Não-vacuidade.** Todo predicado restritivo tem ao menos um exemplo admitido e um barrado
   (`leituras_nao_vacuas` faz isso para as duas leituras do art. 60, § 4º).
4. **Toda escolha interpretativa tem nome.** O teorema que depende dela recebe a leitura como hipótese ou a traz no
   nome (`dupla_revisao_literal`, `invariancia_limite_implicito`).
5. **Ambiguidade achada no texto vira conjectura e errata**, não escolha silenciosa no código.
6. **Dispositivos pela URN LexML** no campo `dispositivos` das conjecturas:
   `urn:lex:br:federal:constituicao:1988-10-05;1988!art60_par4_inc1` (art. 60, § 4º, I).
   Artigo com letra usa número: `art29-1` é o art. 29-A. Caput é `cpt` (`art29-1_cpt_inc6`); parágrafo único é `par1u`;
   alínea é `ali`; item é `ite`. A parte depois do `!` precisa existir em `fontes/dispositivos.tsv`: cite o
   dispositivo, não o artigo (`art69_cpt`, não `art69`).
7. **Cada declaração diz quais dispositivos formaliza**, num parágrafo final da docstring (detalhes abaixo).

## Citação de dispositivos

Definições, tipos, teoremas e verificações citam os dispositivos num parágrafo próprio, no fim da docstring:

```lean
/-- Art. 66, § 6º (EC 32/2001): esgotado o prazo de 30 dias sem deliberação, o veto sobresta a pauta.

Dispositivos: `art66_par6`. -/
def vetoSobrestaPautaArt66P6 (diasDesdeRecebimento : Nat) : Bool := ...
```

- **Identificador:** a parte específica da URN, igual à coluna `dispositivo` de `fontes/dispositivos.tsv`
  (gerada pelo `cf88_extrair` a partir da fonte travada). No ADCT, use o prefixo `adct:` (`adct:art2_cpt`); a URN
  LexML do ADCT ainda não foi confirmada.
- **O que citar:** o dispositivo cujo conteúdo a declaração modela ou afirma. Um teorema `∀ m : MateriaPrivativa...`
  cita o § 1º e cada inciso e alínea que a variável percorre. Aritmética comum (`atingeFracao`, `Quoruns.lean`),
  equivalências internas genéricas e valores de exemplo não citam; quem cita é a definição que aplica o quórum ao
  dispositivo.
- **Contagem estrita:** citar o § 1º não conta para os incisos dele. Cada inciso precisa ser citado.
- **Conferência:** o inventário falha se um identificador não existir na lista ou se o parágrafo vier vazio. Ele grava,
  por dispositivo, quantas definições, teoremas, verificações e conjecturas o citam, e a situação: `com teorema`,
  `com definição`, `só verificação` ou `sem declaração`.
- **Recortes travados:** nos artigos de `recortesTravados` (em `ferramentas/lean/Inventario.lean`; hoje os arts. 59
  a 69), todo dispositivo vigente precisa ser citado por ao menos uma definição ou tipo, senão o inventário falha.
  Citação só em teorema não basta. A lista só cresce, quando outro recorte fechar a representação.
- **Alcance em 10/12/2026:** marcados os arts. 59 a 69, onde quer que estejam formalizados (inclusive teoremas
  transversais de outros títulos). Os demais artigos entram nos incrementos seguintes; até lá, uma declaração fora
  desse recorte pode ter docstring sem o parágrafo.

## Conjecturas

```lean
inductive SituacaoConjectura (P : Prop) where
  | aberta
  | provada (prova : P)
  | refutada (refutacao : ¬ P)

structure Conjectura where
  id : String
  titulo : String
  dispositivos : List String   -- URNs LexML
  natureza : NaturezaConjectura -- consistência, cobertura, partição, invariância, hierarquia,
                                --   monotonicidade, independência de leitura
  hipoteses : List String      -- leituras assumidas, em português
  enunciado : Prop
  situacao : SituacaoConjectura enunciado
```

Declarar `provada` exige a prova; declarar `refutada` exige a refutação. Uma conjectura mal classificada não
compila. O catálogo prova a própria contagem por `decide` (`contagem_catalogo`).

Para registrar uma conjectura nova:

1. Defina o enunciado como `def nome : Prop := ...` no módulo do tema, com docstring dizendo o que se afirma.
2. Acrescente a entrada em `Constituicao1988/CatalogoConjecturas.lean` com `situacao := .aberta`.
3. Quando houver prova ou contraexemplo, troque para `.provada teorema` ou `.refutada teorema`.
4. Atualize `contagem_catalogo`; o kernel recusa número errado.

## Exemplo 1: art. 60, § 4º — dupla revisão

O § 4º veda a proposta "tendente a abolir" quatro núcleos. Não diz se retirar um núcleo do próprio rol já é tender a
aboli-lo. Se não for, duas emendas, cada uma admissível quando votada, abolem a Federação: a primeira tira a forma
federativa do rol e a segunda a abole. Alf Ross discutiu esse problema de autorreferência em 1969 (*Mind*).

- **Definições:** `EstadoReforma` (cada núcleo vigora? está protegido?), `aplicar` (efeito de uma emenda),
  `sequenciaAdmissivel`.
- **Hipóteses interpretativas:** `leituraLiteral` (só barra abolir núcleo protegido) e `leituraLimiteImplicito`
  (também barra retirar núcleo do rol).
- **Teoremas:** `uma_emenda_nao_abole` (Teorema 1), `dupla_revisao_literal` (Teorema 2, testemunha explícita),
  `invariancia_limite_implicito` (Teorema 3, indução na sequência de emendas), `rigidez_estrita` (Teorema 5).
- **Conjecturas:** C-01 refutada pelo Teorema 2; C-02 provada pelo Teorema 3; C-03 aberta, com plano de prova no
  docstring; C-04 provada pelo Teorema 5.

O resultado não diz qual leitura é a correta. Diz, com prova, o que cada leitura implica.

## Exemplo 2: art. 29-A — faixas de população

Texto dos incisos: I "até 100.000"; II "entre 100.000 e 300.000"; III "entre 300.001 e 500.000"; IV "entre 500.001 e
3.000.000"; V "entre 3.000.001 e 8.000.000"; VI "acima de 8.000.001". Os incisos III a V começam em "mil e um",
sinal de que "entre a e b" inclui os extremos.

- `sobreposicao_cem_mil`: 100.000 habitantes cabem nos incisos I (7%) e II (6%).
- `lacuna_oito_milhoes_e_um`: se "acima de" for estrito, 8.000.001 não cabe em nenhum inciso.
- `cobertura_inclusiva`: se "acima de" incluir o limite, toda população cabe em algum inciso.
- O modelo anterior (`tetoDespesaCamaraPorMilArt29A`) escolhe o inciso I e o VI nesses dois pontos sem declarar;
  as duas escolhas ficam registradas como verificações.
- Conjecturas: C-05 (partição) refutada, C-06 (cobertura, leitura estrita) refutada, C-07 (cobertura, leitura
  inclusiva) provada.

## Exemplo 3: arts. 62, 64 e 66 — leituras de prazo e de quórum

- `LeituraRecessoArt62P6`: o art. 62, § 4º, suspende no recesso só "o prazo a que se refere o § 3º"; o § 6º conta
  45 dias "de sua publicação". Com 40 dias de sessão e 10 de recesso, uma leitura tranca a pauta e a outra não
  (`leituras_recesso_art62P6_divergem`).
- `LeituraParagrafo4Art64`: o art. 64, § 4º, fala dos "prazos do § 2º", e o § 3º remete ao "parágrafo anterior".
  As leituras coincidem nas etapas do § 2º (`leituras_paragrafo4_coincidem_nas_etapas_do_par2`) e divergem nas
  emendas do Senado (`leituras_paragrafo4_art64_divergem`).
- `LeituraMaioriaArt66P4`: "maioria absoluta dos Deputados e Senadores". Contar cada Casa implica contar a soma
  (`veto_rejeitado_por_casa_implica_soma`); o contrário falha com 300 de 513 e 40 de 81.
- Conjecturas: C-08, C-09 e C-10, de independência de leitura, refutadas. `mpSobrestaPauta` já contava sem o
  recesso e `vetoRejeitadoArt66P4` já contava por Casa; a escolha formal de cada leitura espera o titular.

## Catálogo em 10/12/2026

| Id | Afirmação | Natureza | Situação | Por quê |
|---|---|---|---|---|
| C-01 | Leitura literal do art. 60, § 4º: emendas sucessivas preservam a Federação | invariância | refutada | `invarianciaLiteral_falsa` (dupla revisão) |
| C-02 | Com limite implícito: emendas sucessivas preservam os 4 núcleos | invariância | provada | `invarianciaLimiteImplicito_verdadeira` |
| C-03 | Leitura literal: abolir um núcleo exige retirá-lo antes do rol | invariância | aberta | Plano de prova no docstring de `precedenciaDaRetirada` |
| C-04 | PEC exige estritamente mais que lei complementar (art. 60, § 2º × art. 69) | hierarquia | provada | `rigidez_estrita` (testemunha 257/513 e 41/81) |
| C-05 | Alguma leitura dá um único percentual a cada população (art. 29-A) | partição | refutada | `particao_falsa` (100.000) |
| C-06 | Art. 29-A cobre toda população com "acima de" estrito | cobertura | refutada | `cobertura_estrita_falsa` (8.000.001) |
| C-07 | Art. 29-A cobre toda população com "acima de" inclusivo | cobertura | provada | `cobertura_inclusiva` |
| C-08 | A leitura do recesso não muda quando a medida provisória tranca a pauta (art. 62, § 6º) | independência de leitura | refutada | `leituras_recesso_art62P6_divergem` (40 dias de sessão e 10 de recesso) |
| C-09 | A leitura do art. 64, § 4º, não muda quando a urgência tranca a pauta | independência de leitura | refutada | `leituras_paragrafo4_art64_divergem` (código, 11 dias nas emendas do Senado) |
| C-10 | A leitura da maioria absoluta do art. 66, § 4º, não muda quando o veto cai | independência de leitura | refutada | `leituras_maioria_art66P4_divergem` (300 de 513 e 40 de 81) |

## Ferramentas

- **Inventário:** `bash scripts/inventario.sh` imprime o resumo e grava dois TSVs: o de declarações (`classe`, `nome`,
  `modulo`, `detalhe`, `dependencias`) e o de cobertura por dispositivo (`CF88_DISPOSITIVOS_TSV`). Falha se algum
  teorema depender de axioma fora de `propext`, `Quot.sound` e `Classical.choice`, ou se alguma citação de dispositivo
  não existir. Também falha se um dispositivo vigente de um recorte travado (`recortesTravados`; hoje os arts. 59
  a 69) não for citado por ao menos uma definição ou tipo. Roda no `ci.sh` (etapa 5) desde 10/12/2026.
- **Blueprint:** o `leanblueprint` foi descartado porque exige Python. Verso Blueprint e LeanArchitect são escritos
  em Lean, mas em 10/12/2026 seguiam a linha 4.37. Avaliar mais tarde como pacote Lake separado, sem mexer no núcleo.
  O inventário já entrega o grafo de dependências em TSV.
