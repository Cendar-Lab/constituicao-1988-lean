# Operação na KVM 4

A KVM 4 (`srv2197171`, IP `189.24.15.137`, 4 vCPU, 15,6 GiB RAM, 193 GB disco) é o **único servidor de produção** do grupo. Toda operação deste projeto na máquina deve ser silenciosa, limitada em CPU/I/O e isolada no seu diretório.

## Layout de diretórios na KVM 4

```text
/srv/constituicao-1988-lean/
├── repo/    # checkout Git oficial do repositório Cendar-Lab/constituicao-1988-lean
├── tmp/     # TMPDIR temporário para compilação C e Lean (evita pressão em /tmp RAM)
└── runs/    # relatórios e saídas descartáveis de auditorias/experimentos
```

## Toolchain reutilizado (zero instalação extra)

O servidor já dispõe de:
- **Lean 4.36.0 + Lake 5.0.0** em `/srv/matematica/.elan` (consumido em modo somente-leitura via `ELAN_HOME=/srv/matematica/.elan`, definido em `scripts/env-kvm4.sh`).
- **GCC 15.2.0 + Make + libasan8** em `/usr/bin`.
- **Git + GitHub CLI (`gh`)** autenticados para a conta do titular.

Não instale pacotes via `apt` nem altere configurações globais do host sem aprovação prévia do titular.

## Limites de proteção à produção

`scripts/env-kvm4.sh` e `scripts/ci.sh` aplicam por padrão:
- `LEAN_NUM_THREADS=2` (mantém 2 vCPUs livres para produção e Caddy/Postgres);
- `nice -n 19 ionice -c 3` em builds C e Lean (prioridade mínima de CPU e disco);
- `TMPDIR=/srv/constituicao-1988-lean/tmp` (evita consumir memória RAM em tmpfs).

## Comandos do dia a dia

```bash
# 1. Conferir saúde rápida da máquina antes de rodar algo pesado
uptime; df -h /; free -h

# 2. Rodar o CI completo (compila C + testa com ASan/UBSan + lake build + auditoria + manifesto)
cd /srv/constituicao-1988-lean/repo
bash scripts/ci.sh

# 3. Gerar tabela de cobertura atualizada
./ferramentas/bin/cf88_auditar --tabela

# 4. Limpar artefatos temporários após sessões longas
rm -rf /srv/constituicao-1988-lean/tmp/* /srv/constituicao-1988-lean/runs/*
```

## Fluxo Git

1. Decisão do titular (09/12/2026): neste repositório de pesquisa, após `bash scripts/ci.sh` verde na KVM 4, as entregas entram direto na `main` (ou via PR mesclado na hora, sem limite de 2 PRs nem espera de robô).
2. Sempre atualizar antes de começar (`git pull --ff-only origin main`).
3. Nunca deixar trabalho só na KVM 4 sem push; conferir `git status` e `git log --branches --not --remotes` antes de encerrar.
4. Não criar `.github/workflows/*` (o grupo não utiliza GitHub Actions; a verificação oficial é `scripts/ci.sh` na KVM 4).
