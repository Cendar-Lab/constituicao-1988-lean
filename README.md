# Constituição Federal de 1988 em Lean 4

Repositório privado de pesquisa da **Cendar Lab** para formalizar a Constituição da República Federativa do Brasil de 1988 em **Lean 4 puro**, com ferramentas auxiliares escritas em **C (C11)** e execução centralizada na **KVM 4**.

Nenhum enunciado normativo conta como formalizado enquanto não estiver ancorado a uma fonte oficial verificada por SHA-256, compilado pelo kernel do Lean 4 sem `sorry` nem axiomas ocultos e auditado pelas ferramentas em C.

**Próximas etapas:** [roteiro em ondas](docs/04-roteiro-ondas.md#próximas-etapas). A fila de retomada do ADCT segue em [adct-01-a-10](docs/adct-01-a-10.md#fila-de-retomada-não-agendada-para-execução).

## Comece por aqui

- [AGENTS.md](AGENTS.md) — regras obrigatórias de rigor formal, C sem Python, Git e KVM 4.
- [docs/01-processo-formalizacao.md](docs/01-processo-formalizacao.md) — fluxo em 6 etapas (da captura do texto oficial até a auditoria independente).
- [docs/02-arquitetura-lean-c.md](docs/02-arquitetura-lean-c.md) — separação em 3 camadas no Lean 4 e papel das ferramentas em C.
- [docs/03-fontes-e-proveniencia.md](docs/03-fontes-e-proveniencia.md) — versão temporal, Emendas Constitucionais, trava SHA-256 e erratas.
- [docs/04-roteiro-ondas.md](docs/04-roteiro-ondas.md) — plano incremental em ondas (Onda 0 até cobertura de 100% + refinamento).
- [docs/05-operacao-kvm4.md](docs/05-operacao-kvm4.md) — operação segura na KVM 4 sem competir com produção.
- [docs/06-guia-didatico-lean-cf88.md](docs/06-guia-didatico-lean-cf88.md) — guia didático para ler e entender as provas em Lean 4 da CF/88.
- [docs/07-comparacao-cruzada-e-evolucao.md](docs/07-comparacao-cruzada-e-evolucao.md) — matriz de comparação cruzada inter-títulos e evolução diacrônica 1988 ↔ EC 142/2026.
- [Validação do art. 60](docs/08-validacao-art60.md) — o que as provas verificam, o que recebem como hipótese e o que falta na promulgação.
- [docs/09-diagnostico-2026-12-10.md](docs/09-diagnostico-2026-12-10.md) — o que a biblioteca prova hoje, fragilidades medidas e decisões pendentes.
- [docs/10-definicoes-teoremas-provas-conjecturas.md](docs/10-definicoes-teoremas-provas-conjecturas.md) — convenção Definição / Teorema / Prova / Conjectura e catálogo de conjecturas.
- [docs/11-paralelos-formalizacao-de-leis.md](docs/11-paralelos-formalizacao-de-leis.md) — outros projetos de formalização de leis e o que adotamos.

## Estado atual (EC 142, de 03/12/2026; medido em 10/12/2026)

- **Cobertura do índice oficial:** **278/278** artigos da Parte Permanente e **150/150** do ADCT têm etiqueta `@cf88` (382 deles só por etiqueta de faixa). Isso mede alcance, não fidelidade de cada dispositivo.
- **Profundidade (inventário em Lean):** 325 teoremas, dos quais **149 com quantificador** (`∀`, `∃`, `→`) e **176 verificações fechadas** (cálculo sobre valores fixos); 534 definições; 150 tipos; **7 conjecturas** (3 provadas, 3 refutadas, 1 aberta).
- **Rigor:** `0 sorry`, `0 axiom`, nenhum axioma além de `propext`, `Quot.sound` e `Classical.choice`; `0` arquivos Python.
- **Revisão:** todas as etiquetas em `formalizado`; nenhuma `revisado` ainda. Pendências de vigência e erratas no [diagnóstico](docs/09-diagnostico-2026-12-10.md).
- **Testes de regressão (`testes/`, no CI):** [rastreio do art. 153 na EC 132](docs/rastreio-ec132-art153.md) e [PEC × lei complementar](docs/matriz-pec-lei-complementar.md). Erros de modelagem já corrigidos ficam em [erratas](docs/erratas.md).

## Mapa do repositório

| Caminho | O que contém |
|---|---|
| `Constituicao1988.lean` | Módulo raiz da biblioteca Lean 4 (importa todos os módulos) |
| `Constituicao1988/Nucleo/` | Ontologia normativa (`Estrutura`), modalidades deônticas (`Deontica`) e limites materiais (`ClausulasPetreas`) |
| `Constituicao1988/TituloI/` .. `TituloIX/` | Regras e provas dos 9 Títulos da Parte Permanente. Todos os artigos têm etiqueta, muitos só por faixa: ver "Estado atual" |
| `Constituicao1988/ADCT/` | 150 artigos no índice; regras selecionadas em Lean. [Conferência de profundidade dos arts. 1º–10](docs/adct-01-a-10.md) |
| `Constituicao1988/EvolucaoDiacronica.lean` | Provas formais de evolução constitucional (05/10/1988 ↔ EC 142/2026) |
| `Constituicao1988/AuditoriaTransversal.lean` | Provas universais de consistência inter-títulos (cláusulas pétreas, 7 quóruns, escalas monotônicas, fiscal/tributário e ADCT) |
| `Constituicao1988/CatalogoConjecturas.lean` | Catálogo de conjecturas com situação conferida pelo kernel (`Nucleo/Conjecturas.lean` define o tipo) |
| `ferramentas/c/` | Utilitários em C11 puro: auditor estático/métricas (`cf88_auditar`), hash SHA-256 (`cf88_hash`), extrator/comparador diacrônico (`cf88_extrair`) e testes ASan/UBSan |
| `ferramentas/lean/` | Inventário D/T/P/C em Lean (`Inventario.lean`): teoremas × verificações, dependências de prova, conjecturas e axiomas |
| `fontes/` | Snapshots oficiais travados (Câmara: original de 1988 e vigente até a EC 142; Senado: ADCT original de 1988), `MANIFESTO.sha256` e `indice-oficial.tsv` |
| `testes/` | Regressões fora da biblioteca, rodadas pelo `ci.sh`: rastreio do art. 153 (EC 132) e PEC × lei complementar |
| `scripts/` | Ambiente da KVM 4 (`env-kvm4.sh`), verificação completa (`ci.sh`), inventário (`inventario.sh`) e comparação 1988 × atual (`comparar-1988.sh`) |
| `docs/` | Documentação de processo, arquitetura, proveniência, roteiro, guia didático, comparação cruzada, diagnóstico, convenção D/T/P/C e paralelos |

## Como rodar na KVM 4

Todo build, teste e auditoria roda na KVM 4 (`/srv/constituicao-1988-lean/repo`), nunca no PC:

```bash
cd /srv/constituicao-1988-lean/repo
bash scripts/ci.sh                       # C11 + ASan/UBSan + SHA-256 + comparador + Lean 4 + auditoria
bash scripts/inventario.sh               # definições, teoremas x verificações, conjecturas (TSV em $TMPDIR)
./ferramentas/bin/cf88_auditar --tabela --manifesto fontes/MANIFESTO.sha256 --indice fontes/indice-oficial.tsv .
bash scripts/comparar-1988.sh
```

## Stack travada

- **Assistente de provas:** Lean 4 puro (`leanprover/lean4:v4.36.0`), sem Mathlib no núcleo.
- **Ferramentas auxiliares:** C11 estrito (`gcc -std=c11 -Wall -Wextra -Werror -Wpedantic`), zero Python.
- **Máquina de execução:** KVM 4 (`189.24.15.137`), com `nice -n 19`, `ionice -c 3` e `LEAN_NUM_THREADS=2`.
