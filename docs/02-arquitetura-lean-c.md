# Arquitetura: Lean 4 puro + ferramentas em C

Este documento explica as escolhas de stack e a organização de código do repositório.

## Por que Lean 4 puro (sem Mathlib na base)

1. **Compilação em segundos na KVM 4:** a KVM 4 hospeda os serviços de produção do grupo (4 vCPU, 15,6 GiB RAM). Lean 4 puro compila em poucos segundos com `LEAN_NUM_THREADS=2`, sem baixar nem manter gigabytes de `.olean` do Mathlib.
2. **Poder suficiente para o domínio constitucional:** o kernel e a biblioteca padrão do Lean 4.36 oferecem tipos indutivos, estruturas dependentes, `Prop`, `Bool`, `Decidable`, `Nat`, `Int`, listas, arrays, e táticas nativas como `decide`, `omega`, `simp` e `cases`. Isso cobre hierarquia normativa, lógica deôntica, competências, prazos, quóruns e aritmética de frações (ex.: 3/5, 2/3, maioria absoluta via inteiros sem ponto flutuante).
3. **Porta aberta sem custo:** se algum módulo futuro (por exemplo, fórmulas eleitorais complexas ou repartição proporcional com álgebra avançada) realmente precisar de Mathlib, ele pode entrar como pacote separado ou dependência opcional com justificativa explícita.

## Por que C11 ao invés de Python

Decisão arquitetural do projeto: **zero Python no repositório**. Todo código auxiliar fora do Lean 4 é escrito em **C11** (`gcc -std=c11 -Wall -Wextra -Werror -Wpedantic`).

| Critério | Benefício do C11 na KVM 4 |
|---|---|
| Dependências | Zero. Usa apenas `gcc`, `make` e libc padrão (POSIX) já presentes no Ubuntu da KVM 4. |
| Desempenho | Varredura de centenas de arquivos `.lean`, análise léxica e SHA-256 rodam em milissegundos. |
| Previsibilidade | Sem virtualenv, sem conflito de versão de interpretador, sem árvore de pacotes de terceiros. |
| Qualidade verificada | Compilação com warnings fatais (`-Werror`) + testes executados sob ASan e UBSan (`-fsanitize=address,undefined`). |
| Alinhamento técnico | O próprio compilador do Lean 4 gera código C e usa runtime em C; manter o ferramental em C simplifica futuras integrações FFI (Lean <-> C). |

## Arquitetura em 3 camadas no Lean 4

```text
Camada 3: Propriedades, Consistência e Simulação
  (teoremas de admissibilidade de PEC, colisões de competência,
   verificação de casos concretos via decide/omega)
          │
          ▼
Camada 2: Dispositivos Constitucionais por Título
  Constituicao1988/TituloI/ ... TituloIX/ + ADCT/
  (cada arquivo espelha a estrutura da CF/88 com tags @cf88)
          │
          ▼
Camada 1: Núcleo Normativo (Constituicao1988/Nucleo/)
  - Estrutura.lean       : árvore normativa, RefNormativa, Emendas, Vigência
  - Deontica.lean        : modalidades normativas, sujeitos, poderes, entes
  - ClausulasPetreas.lean: Art. 60 § 4º e limites materiais do poder reformador
```

## Ferramentas em C (`ferramentas/c/`)

| Binário | Fonte | Responsabilidade |
|---|---|---|
| `cf88_auditar` | `cf88_auditar.c` | Percorre o repo, faz análise léxica real de `.lean` (ignorando comentários `--`, blocos aninhados `/- ... -/` e strings), bloqueia `sorry`/`admit`/`axiom`/`native_decide`/`unsafe`/`partial`, bloqueia `.py`, valida tags `-- @cf88:` e gera tabela de cobertura (`--tabela`). |
| `cf88_hash` | `cf88_hash.c` + `cf88_sha256.[ch]` | Implementação própria de SHA-256 (FIPS 180-4) sem dependências externas. Gera (`--gerar`) e verifica (`--verificar`) o manifesto `fontes/MANIFESTO.sha256`. |
| `test_ferramentas` | `test_ferramentas.c` | Suíte unitária compilada com ASan/UBSan testando vetores oficiais NIST do SHA-256 e os casos positivos/negativos do auditor léxico. |

### Próximas ferramentas em C (Onda 1+)
- `cf88_extrair.c`: parser em C para converter o HTML compilado oficial do Planalto/Senado (ISO-8859-1 -> UTF-8) em catálogo estruturado de artigos/parágrafos/incisos/alíneas, permitindo cruzar automaticamente o que existe no texto oficial com o que já tem tag `-- @cf88:` no Lean 4.
- `cf88_dif_ec.c`: comparador em C entre dois snapshots constitucionais para listar exatamente quais dispositivos mudaram após uma nova Emenda Constitucional.

## Convenções de código

- **Lean 4:** `autoImplicit = false` e `relaxedAutoImplicit = false` obrigatórios no `lakefile.toml` (evita variáveis implícitas acidentais que enfraquecem teoremas). Nomes de tipos em `PascalCase` sem acento (`EnteFederativo`, `ClausulaPetrea`), funções e teoremas em `camelCase` sem acento (`pecAdmissivel`, `art2_protegido_por_clausula_petrea`). Documentação e comentários em português do Brasil.
- **C:** padrão C11 (`-std=c11`), funções internas marcadas `static`, verificação explícita de todos os retornos de I/O e alocação, buffers com tamanho checado (sem `strcpy`/`sprintf` inseguros), limpeza determinística de memória (validada pelo ASan).
