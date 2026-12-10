# Constituição Federal de 1988 em Lean 4

Repositório privado de pesquisa da **Cendar Lab** para formalizar a Constituição da República Federativa do Brasil de 1988 em **Lean 4 puro**, com ferramentas auxiliares escritas em **C (C11)** e execução centralizada na **KVM 4**.

Nenhum enunciado normativo conta como formalizado enquanto não estiver ancorado a uma fonte oficial verificada por SHA-256, compilado pelo kernel do Lean 4 sem `sorry` nem axiomas ocultos e auditado pelas ferramentas em C.

**Ponto de pausa:** [resultado do art. 10 do ADCT e fila de retomada](docs/adct-01-a-10.md#fila-de-retomada-não-agendada-para-execução).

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

## Estado atual (EC 142, de 03/12/2026)

- **Cobertura do índice por marcações (inclusive por faixa), não revisão jurídica de cada artigo:** **278/278** artigos da Parte Permanente (`100,00%`) + **150/150** artigos do ADCT (`100,00%`).
- **Profundidade formal (Lean 4.36.0):** `34` arquivos `.lean` (incluindo o [teste de rastreabilidade do art. 153, VIII e § 6º](testes/Rastreio153.lean)), **`303` teoremas/lemas**, `516` definições, `145` tipos, `0 sorry`, `0 axiom`, `0` arquivos Python.

[Comparação documental da EC 132: os oito incisos do § 6º proposto e os sete promulgados](docs/rastreio-ec132-art153.md).

[PEC e lei complementar: matriz de validação dos arts. 60 e 69](docs/matriz-pec-lei-complementar.md) · [Erratas](docs/erratas.md).

## Mapa do repositório

| Caminho | O que contém |
|---|---|
| `Constituicao1988.lean` | Módulo raiz da biblioteca Lean 4 (100% da CF/88 até a EC 142/2026) |
| `Constituicao1988/Nucleo/` | Ontologia normativa (`Estrutura`), modalidades deônticas (`Deontica`) e limites materiais (`ClausulasPetreas`) |
| `Constituicao1988/TituloI/` .. `TituloIX/` | Formalização integral dos 9 Títulos da Parte Permanente (Arts. 1º a 250 + artigos acrescidos com letra) |
| `Constituicao1988/ADCT/` | 150 artigos no índice; regras selecionadas em Lean. [Conferência de profundidade dos arts. 1º–10](docs/adct-01-a-10.md) |
| `Constituicao1988/EvolucaoDiacronica.lean` | Provas formais de evolução constitucional (05/10/1988 ↔ EC 142/2026) |
| `Constituicao1988/AuditoriaTransversal.lean` | Provas universais de consistência inter-títulos (cláusulas pétreas, 7 quóruns, escalas monotônicas, fiscal/tributário e ADCT) |
| `ferramentas/c/` | Utilitários em C11 puro: auditor estático/métricas (`cf88_auditar`), hash SHA-256 (`cf88_hash`), extrator/comparador diacrônico (`cf88_extrair`) e testes ASan/UBSan |
| `fontes/` | Snapshots oficiais travados (Câmara dos Deputados, original 1988 e vigente até EC 142), `MANIFESTO.sha256` e `indice-oficial.tsv` |
| `scripts/` | Ambiente da KVM 4 (`env-kvm4.sh`) e verificação completa (`ci.sh`) |
| `docs/` | Documentação de processo, arquitetura, proveniência, roteiro, guia didático e comparação cruzada |

## Como rodar na KVM 4

Todo build, teste e auditoria roda na KVM 4 (`/srv/constituicao-1988-lean/repo`), nunca no PC:

```bash
cd /srv/constituicao-1988-lean/repo
bash scripts/ci.sh                       # C11 + ASan/UBSan + SHA-256 + comparador + Lean 4 + auditoria
./ferramentas/bin/cf88_auditar --tabela --manifesto fontes/MANIFESTO.sha256 --indice fontes/indice-oficial.tsv .
bash scripts/comparar-1988.sh
```

## Stack travada

- **Assistente de provas:** Lean 4 puro (`leanprover/lean4:v4.36.0`), sem Mathlib no núcleo.
- **Ferramentas auxiliares:** C11 estrito (`gcc -std=c11 -Wall -Wextra -Werror -Wpedantic`), zero Python.
- **Máquina de execução:** KVM 4 (`189.24.15.137`), com `nice -n 19`, `ionice -c 3` e `LEAN_NUM_THREADS=2`.
