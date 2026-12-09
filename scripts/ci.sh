#!/usr/bin/env bash
# Pipeline completo de verificacao na KVM 4 (C11 + ASan/UBSan + Lean 4 + auditoria + SHA-256).
set -euo pipefail

RAIZ="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
cd "$RAIZ"

# shellcheck source=scripts/env-kvm4.sh
source "$RAIZ/scripts/env-kvm4.sh"

echo "== [1/5] Compilando ferramentas C (C11 estrito) =="
nice -n 19 ionice -c 3 make -C ferramentas/c clean all

echo "== [2/5] Executando testes unitarios C (ASan + UBSan) =="
nice -n 19 ionice -c 3 make -C ferramentas/c test

echo "== [3/5] Compilando biblioteca Lean 4 ($(lean --version | head -n 1)) =="
nice -n 19 ionice -c 3 lake build

echo "== [4/5] Auditando codigo Lean, tags @cf88 e ausencia de Python =="
./ferramentas/bin/cf88_auditar --estrito "$RAIZ"

echo "== [5/5] Verificando manifesto SHA-256 das fontes oficiais =="
./ferramentas/bin/cf88_hash --verificar fontes/MANIFESTO.sha256

echo ""
echo "== Tabela de cobertura gerada pelo cf88_auditar =="
./ferramentas/bin/cf88_auditar --tabela "$RAIZ"
echo ""
echo "CI VERDE: C11 + ASan/UBSan + Lean 4 + auditoria + manifesto OK."
