# Constituição Federal de 1988 em Lean 4

Repositório privado de pesquisa da **Cendar Lab** para formalizar a Constituição da República Federativa do Brasil de 1988 em **Lean 4 puro**, com ferramentas auxiliares escritas em **C (C11)** e execução centralizada na **KVM 4**.

Nenhum enunciado normativo conta como formalizado enquanto não estiver ancorado a uma fonte oficial verificada por SHA-256, compilado pelo kernel do Lean 4 sem `sorry` nem axiomas ocultos e auditado pelas ferramentas em C.

## Comece por aqui

- [AGENTS.md](AGENTS.md) — regras obrigatórias de rigor formal, C sem Python, Git e KVM 4.
- [docs/01-processo-formalizacao.md](docs/01-processo-formalizacao.md) — fluxo em 6 etapas (da captura do texto oficial até a auditoria independente).
- [docs/02-arquitetura-lean-c.md](docs/02-arquitetura-lean-c.md) — separação em 3 camadas no Lean 4 e papel das ferramentas em C.
- [docs/03-fontes-e-proveniencia.md](docs/03-fontes-e-proveniencia.md) — versão temporal, Emendas Constitucionais, trava SHA-256 e erratas.
- [docs/04-roteiro-ondas.md](docs/04-roteiro-ondas.md) — plano incremental em ondas (Onda 0 até a cobertura completa + ADCT).
- [docs/05-operacao-kvm4.md](docs/05-operacao-kvm4.md) — operação segura na KVM 4 sem competir com produção.

## Mapa do repositório

| Caminho | O que contém |
|---|---|
| `Constituicao1988.lean` | Módulo raiz da biblioteca Lean 4 (100% da CF/88: 278 artigos permanentes + 150 do ADCT até a EC 142/2026) |
| `Constituicao1988/Nucleo/` | Ontologia normativa (`Estrutura`), modalidades deônticas (`Deontica`) e limites materiais (`ClausulasPetreas`) |
| `Constituicao1988/TituloI/` .. `TituloIX/` | Formalização integral dos 9 Títulos da Parte Permanente (Arts. 1º a 250 + artigos acrescidos com letra) |
| `Constituicao1988/ADCT/` | Formalização integral dos 150 artigos do ADCT (Arts. 1º a 140 + 10 artigos letrados) |
| `Constituicao1988/AuditoriaTransversal.lean` | Provas mecânicas de consistência inter-títulos (cláusulas pétreas, exceções, fiscal/tributário e ADCT) |
| `ferramentas/c/` | Utilitários em C11 puro: auditor estático/cobertura (`cf88_auditar`), hash SHA-256 (`cf88_hash`), extrator HTML/TSV (`cf88_extrair`) e testes unitários |
| `fontes/` | Snapshots oficiais travados (Câmara dos Deputados, original 1988 e vigente até EC 142), `MANIFESTO.sha256` e `indice-oficial.tsv` |
| `scripts/` | Ambiente da KVM 4 (`env-kvm4.sh`) e verificação completa (`ci.sh`) |
| `docs/` | Documentação do processo, arquitetura, proveniência, roteiro e operação |

## Como rodar na KVM 4

Todo build, teste e auditoria roda na KVM 4 (`/srv/constituicao-1988-lean/repo`), nunca no PC:

```bash
cd /srv/constituicao-1988-lean/repo
bash scripts/ci.sh                       # compila C, roda testes (ASan/UBSan), compila Lean 4 e audita o repo
./ferramentas/bin/cf88_auditar --tabela  # gera a tabela de cobertura a partir dos arquivos .lean
./ferramentas/bin/cf88_hash --verificar fontes/MANIFESTO.sha256
```

## Stack travada

- **Assistente de provas:** Lean 4 puro (`leanprover/lean4:v4.36.0`), sem Mathlib no núcleo.
- **Ferramentas auxiliares:** C11 estrito (`gcc -std=c11 -Wall -Wextra -Werror -Wpedantic`), zero Python.
- **Máquina de execução:** KVM 4 (`189.24.15.137`), com `nice -n 19`, `ionice -c 3` e `LEAN_NUM_THREADS=2`.
