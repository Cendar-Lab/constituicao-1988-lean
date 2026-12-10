# Regras do projeto (`Cendar-Lab/constituicao-1988-lean`)

Leia este arquivo antes de qualquer alteração. O padrão geral de Git e máquinas do grupo está em `Msc-Company-Org/factory` (`agentes/padrao-trabalho.md`).

## Regras de rigor (inegociáveis)

1. **Zero Python.** Toda ferramenta auxiliar (auditoria, hashing, extração de texto, geração de tabelas, testes) é escrita em **C (C11)** com `gcc -Wall -Wextra -Werror -Wpedantic` (e shell POSIX mínimo apenas para orquestração). O `cf88_auditar` falha o CI se encontrar qualquer `.py`, `requirements.txt` ou `pyproject.toml`.
2. **Zero provas incompletas no código aceito.** `sorry`, `admit`, `axiom` não autorizado, `native_decide`, `unsafe` e `partial` quebram o `scripts/ci.sh`. Se uma propriedade ainda não foi provada, ela fica documentada como conjectura/pendência, nunca como `sorry` silencioso na `main`.
3. **Texto oficial nunca sai da memória.** Nenhum artigo atinge status `formalizado`, `revisado` ou `auditado` sem que o arquivo da fonte oficial (Planalto ou Senado) esteja registrado em `fontes/MANIFESTO.sha256` e verificado pelo `cf88_hash`. Modelagens criadas antes da captura oficial ficam marcadas explicitamente como `status=esboco` e `fonte=pendente-captura-oficial`.
4. **Rastreabilidade obrigatória.** Cada unidade formalizada em `Constituicao1988/` deve conter comentário de cabeçalho no formato canônico:
   `-- @cf88: id=<identificador> art=<artigo-ou-faixa> status=<esboco|formalizado|revisado|auditado> ec=<original|EC-NNN> fonte=<chave-ou-pendente>`
5. **Ambiguidade jurídica explícita.** Princípios abertos e conceitos jurídicos indeterminados (ex.: dignidade da pessoa humana, relevância e urgência, função social) não podem ser "resolvidos" de forma oculta no código. Devem entrar como parâmetros explícitos (`HipoteseInterpretativa` ou campo de estrutura) indicando qual leitura está sendo assumida.
6. **Quem revisa não é quem formalizou.** Para subir um módulo de `formalizado` para `revisado` ou `auditado`, outro agente ou revisor humano precisa conferir o isomorfismo entre o texto oficial travado e o código Lean 4.
7. **Errata visível.** Erro de leitura jurídica ou falha de modelagem vira errata datada em `docs/erratas.md` (quando surgir a primeira); nunca se apaga o histórico em silêncio.
8. **Estado gerado, nunca manual.** Não mantenha tabelas manuais de progresso. Use `./ferramentas/bin/cf88_auditar --tabela`.
9. **Repositório público (decisão do titular em 10/12/2026).** Não registre aqui IP, hostname, credenciais nem caminhos internos além dos de `scripts/env-kvm4.sh`. Divulgação externa (posts, artigos, contato com outros projetos) segue dependendo de decisão do titular.
10. **Definições, teoremas, provas e conjecturas seguem a convenção** de [docs/10-definicoes-teoremas-provas-conjecturas.md](docs/10-definicoes-teoremas-provas-conjecturas.md): afirmação sem prova entra como conjectura `aberta` em `Constituicao1988/CatalogoConjecturas.lean`; toda escolha interpretativa tem nome; relatórios e materiais públicos contam teoremas com quantificador separados de verificações fechadas (`bash scripts/inventario.sh`). Cada declaração cita os dispositivos que formaliza no parágrafo `Dispositivos:` da docstring, com identificadores de `fontes/dispositivos.tsv`; citação inexistente quebra o `scripts/ci.sh`, e também dispositivo vigente dos arts. 59 a 69 sem definição ou tipo que o cite (trava do Marco 2).

## Operação na KVM 4

- Diretório na KVM 4: `/srv/constituicao-1988-lean/{repo,tmp,runs}`.
- A KVM 4 é o único servidor de produção do grupo. Todo build Lean ou compilação C roda com prioridade mínima (`nice -n 19 ionice -c 3`), `LEAN_NUM_THREADS=2` e `TMPDIR=/srv/constituicao-1988-lean/tmp`.
- Nunca rode `apt`, abra portas, crie serviços/crons ou toque fora de `/srv/constituicao-1988-lean` sem autorização do titular.
- Não crie `.github/workflows/*` (regra do grupo: sem GitHub Actions).

## Git (regra local deste repositório — decisão do titular em 09/12/2026)

- **Fluxo direto na `main`:** este repositório de pesquisa não é operado pelo robô `prs-em-dia`. Não há limite de 2 PRs nem trava de merge manual: após `bash scripts/ci.sh` verde na KVM 4, entregas podem ser commitadas e enviadas direto para a `main` (ou mescladas imediatamente em `main` via squash, caso se use branch/PR).
- Commits no formato `tipo(escopo): descrição objetiva`, em português.
- Antes de encerrar: `bash scripts/ci.sh` verde na KVM 4, `git status` limpo e nenhum commit só local.
