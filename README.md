# Constituição Federal de 1988 em Lean 4

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25238884.svg)](https://doi.org/10.5281/zenodo.25238884)

Repositório público de pesquisa da **Cendar Lab** para formalizar a Constituição da República Federativa do Brasil de 1988 em **Lean 4 puro**, com ferramentas auxiliares escritas em **C (C11)**.

O foco é o conteúdo da Constituição: definições, teoremas com prova e conjecturas com situação conferida pelo kernel. A estrutura e as remissões do direito federal inteiro já estão cobertas por outros projetos, listados em [paralelos](docs/11-paralelos-formalizacao-de-leis.md). As provas verificam o modelo declarado; a fidelidade da leitura jurídica depende de revisão, e as escolhas interpretativas ficam explícitas no código.

Nenhum enunciado normativo conta como formalizado enquanto não estiver ancorado a uma fonte oficial verificada por SHA-256, compilado pelo kernel do Lean 4 sem `sorry` nem axiomas ocultos e auditado pelas ferramentas em C.

**Próximas etapas:** marcos na ordem 2 → 1 → 4 → 3, começando pelo [Marco 2](docs/12-marco2-processo-legislativo.md); detalhes no [roteiro em ondas](docs/04-roteiro-ondas.md#próximas-etapas). A fila de retomada do ADCT segue em [adct-01-a-10](docs/adct-01-a-10.md#fila-de-retomada-não-agendada-para-execução).

## Comece por aqui

- [AGENTS.md](AGENTS.md) — regras obrigatórias de rigor formal, C sem Python e Git.
- [docs/01-processo-formalizacao.md](docs/01-processo-formalizacao.md) — fluxo em 6 etapas (da captura do texto oficial até a auditoria independente).
- [docs/02-arquitetura-lean-c.md](docs/02-arquitetura-lean-c.md) — separação em 3 camadas no Lean 4 e papel das ferramentas em C.
- [docs/03-fontes-e-proveniencia.md](docs/03-fontes-e-proveniencia.md) — versão temporal, Emendas Constitucionais, trava SHA-256 e erratas.
- [docs/04-roteiro-ondas.md](docs/04-roteiro-ondas.md) — plano incremental em ondas (Onda 0 até cobertura de 100% + refinamento).
- [docs/06-guia-didatico-lean-cf88.md](docs/06-guia-didatico-lean-cf88.md) — guia didático para ler e entender as provas em Lean 4 da CF/88.
- [docs/07-comparacao-cruzada-e-evolucao.md](docs/07-comparacao-cruzada-e-evolucao.md) — matriz de comparação cruzada inter-títulos e evolução diacrônica 1988 ↔ EC 142/2026.
- [Validação do art. 60](docs/08-validacao-art60.md) — o que as provas verificam, o que recebem como hipótese e o que falta na promulgação.
- [docs/09-diagnostico-2026-12-10.md](docs/09-diagnostico-2026-12-10.md) — o que a biblioteca prova hoje, fragilidades medidas e decisões pendentes.
- [docs/10-definicoes-teoremas-provas-conjecturas.md](docs/10-definicoes-teoremas-provas-conjecturas.md) — convenção Definição / Teorema / Prova / Conjectura e catálogo de conjecturas.
- [docs/11-paralelos-formalizacao-de-leis.md](docs/11-paralelos-formalizacao-de-leis.md) — outros projetos de formalização de leis e o que adotamos.
- [docs/12-marco2-processo-legislativo.md](docs/12-marco2-processo-legislativo.md) — Marco 2: arts. 59 a 69 por inteiro, critério de pronto, linha de base por dispositivo e próximos incrementos.

## Estado atual (EC 142, de 03/12/2026; medido em 22/12/2026)

- **Cobertura do índice oficial:** **278/278** artigos da Parte Permanente e **150/150** do ADCT têm etiqueta `@cf88` (382 deles só por etiqueta de faixa). Isso mede alcance, não fidelidade de cada dispositivo.
- **Profundidade (inventário em Lean):** 393 teoremas, dos quais **206 com quantificador** (`∀`, `∃`, `→`) e **187 verificações fechadas** (cálculo sobre valores fixos); 568 definições; 167 tipos; **10 conjecturas** (4 provadas, 6 refutadas, 0 abertas).
- **Cobertura por dispositivo (Marco 2, arts. 59 a 69):** dos 81 dispositivos vigentes, **58 têm teorema** e 23 só definição; nenhum fica sem declaração, e o CI falha se algum perder a definição. A lista dos 3.498 dispositivos da CF/88 está em `fontes/dispositivos.tsv`, e as citações são conferidas no CI. Ver [Marco 2](docs/12-marco2-processo-legislativo.md).
- **Rigor:** `0 sorry`, `0 axiom`, nenhum axioma além de `propext`, `Quot.sound` e `Classical.choice`; `0` arquivos Python.
- **Revisão:** todas as etiquetas em `formalizado`; nenhuma `revisado` ainda. Vigência no índice: 13 artigos revogados, 8 deles pela EC 126/2022 sem nota na compilação ([errata](docs/erratas.md)). Pendências no [diagnóstico](docs/09-diagnostico-2026-12-10.md).
- **Testes de regressão (`testes/`, no CI):** [rastreio do art. 153 na EC 132](docs/rastreio-ec132-art153.md) e [PEC × lei complementar](docs/matriz-pec-lei-complementar.md). Erros de modelagem já corrigidos ficam em [erratas](docs/erratas.md).

## Mapa do repositório

| Caminho | O que contém |
|---|---|
| `Constituicao1988.lean` | Módulo raiz da biblioteca Lean 4 (importa todos os módulos) |
| `Constituicao1988/Nucleo/` | Ontologia normativa (`Estrutura`), modalidades deônticas (`Deontica`), limites materiais (`ClausulasPetreas`) e prazos com recesso (`Prazos`) |
| `Constituicao1988/TituloI/` .. `TituloIX/` | Regras e provas dos 9 Títulos da Parte Permanente. Todos os artigos têm etiqueta, muitos só por faixa: ver "Estado atual" |
| `Constituicao1988/ADCT/` | 150 artigos no índice; regras selecionadas em Lean. [Conferência de profundidade dos arts. 1º–10](docs/adct-01-a-10.md) |
| `Constituicao1988/EvolucaoDiacronica.lean` | Provas formais de evolução constitucional (05/10/1988 ↔ EC 142/2026) |
| `Constituicao1988/AuditoriaTransversal.lean` | Provas universais de consistência inter-títulos (cláusulas pétreas, 7 quóruns, escalas monotônicas, fiscal/tributário e ADCT) |
| `Constituicao1988/CatalogoConjecturas.lean` | Catálogo de conjecturas com situação conferida pelo kernel (`Nucleo/Conjecturas.lean` define o tipo) |
| `ferramentas/c/` | Utilitários em C11 puro: auditor estático/métricas (`cf88_auditar`), hash SHA-256 (`cf88_hash`), extrator/comparador diacrônico (`cf88_extrair`) e testes ASan/UBSan |
| `ferramentas/lean/` | Inventário D/T/P/C em Lean (`Inventario.lean`): teoremas × verificações, dependências de prova, conjecturas e axiomas, citações de dispositivos e cobertura por dispositivo |
| `fontes/` | Snapshots oficiais travados (Câmara: original de 1988 e vigente até a EC 142; Senado: ADCT original de 1988), `MANIFESTO.sha256`, `indice-oficial.tsv` e `dispositivos.tsv` (3.498 dispositivos com identificador LexML) |
| `testes/` | Regressões fora da biblioteca, rodadas pelo `ci.sh`: rastreio do art. 153 (EC 132) e PEC × lei complementar |
| `scripts/` | Ambiente Linux de build (`env-kvm4.sh`), verificação completa (`ci.sh`), inventário (`inventario.sh`) e comparação 1988 × atual (`comparar-1988.sh`) |
| `docs/` | Documentação de processo, arquitetura, proveniência, roteiro, guia didático, comparação cruzada, diagnóstico, convenção D/T/P/C e paralelos |

## Como rodar

Requer Linux com `gcc`, `make`, `ionice` e o [elan](https://github.com/leanprover/elan); a versão do Lean está fixada em `lean-toolchain`. Não há dependências além do Lean core e da biblioteca padrão do C.

```bash
bash scripts/ci.sh                       # C11 + ASan/UBSan + SHA-256 + comparador + Lean 4 + auditoria
bash scripts/inventario.sh               # definições, teoremas x verificações, conjecturas e cobertura por dispositivo (TSVs em $TMPDIR)
./ferramentas/bin/cf88_auditar --tabela --manifesto fontes/MANIFESTO.sha256 --indice fontes/indice-oficial.tsv .
bash scripts/comparar-1988.sh
```

`scripts/env-kvm4.sh` limita o Lean a 2 threads e grava temporários em `tmp/`. No servidor de build do Cendar Lab, usa o toolchain e a pasta temporária já instalados lá.

## Stack travada

- **Assistente de provas:** Lean 4 puro (`leanprover/lean4:v4.36.0`), sem Mathlib no núcleo.
- **Ferramentas auxiliares:** C11 estrito (`gcc -std=c11 -Wall -Wextra -Werror -Wpedantic`), zero Python.
- **Execução:** `nice -n 19`, `ionice -c 3` e `LEAN_NUM_THREADS=2`.

## Licença e contribuições

Código e documentação sob licença [MIT](LICENSE). O texto da Constituição em `fontes/` é ato oficial e não é protegido por direito autoral (Lei nº 9.610/1998, art. 8º, IV).

Correções de leitura jurídica, erratas e provas novas são bem-vindas por issue ou pull request. Toda contribuição segue as regras do [AGENTS.md](AGENTS.md): fonte oficial travada, zero `sorry` e zero `axiom`.
## Como citar

Use os metadados em [CITATION.cff](CITATION.cff) ou o DOI conceitual permanente no Zenodo (`10.5281/zenodo.25238884`, que aponta sempre para a versão mais recente; release `v0.2.0`: `10.5281/zenodo.25523534`; release `v0.1.0`: `10.5281/zenodo.25238885`).
