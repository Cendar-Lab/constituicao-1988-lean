#!/usr/bin/env bash
# Pipeline completo de verificacao na KVM 4 (C11 + ASan/UBSan + extrator + Lean 4 + auditoria + SHA-256).
set -euo pipefail

RAIZ="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
cd "$RAIZ"

# shellcheck source=scripts/env-kvm4.sh
source "$RAIZ/scripts/env-kvm4.sh"

FONTE_ORIGINAL="fontes/camara-cf88-original-1988-10-05.html"
FONTE_ATUAL="fontes/camara-cf88-atualizada-2026-12-09-ec142.html"
INDICE_OFICIAL="fontes/indice-oficial.tsv"
REVOGACOES="fontes/revogacoes-sem-nota.tsv"
DISPOSITIVOS_OFICIAL="fontes/dispositivos.tsv"

echo "== [1/6] Compilando ferramentas C (C11 estrito) =="
nice -n 19 ionice -c 3 make -C ferramentas/c clean all

echo "== [2/6] Executando testes unitarios C (ASan + UBSan) =="
nice -n 19 ionice -c 3 make -C ferramentas/c test

echo "== [3/6] Verificando manifesto SHA-256 das fontes oficiais =="
./ferramentas/bin/cf88_hash --verificar fontes/MANIFESTO.sha256

echo "== [4/6] Validando reprodutibilidade do indice oficial e dos dispositivos (cf88_extrair) =="
INDICE_TMP="$TMPDIR/indice-ci-$$.tsv"
DISPOSITIVOS_TMP="$TMPDIR/dispositivos-ci-$$.tsv"
trap 'rm -f "$INDICE_TMP" "$DISPOSITIVOS_TMP"' EXIT
./ferramentas/bin/cf88_extrair --entrada "$FONTE_ATUAL" --saida "$INDICE_TMP" --revogacoes "$REVOGACOES" \
  --dispositivos "$DISPOSITIVOS_TMP"
if ! cmp -s "$INDICE_TMP" "$INDICE_OFICIAL"; then
  echo "ERRO: $INDICE_OFICIAL diverge da saida atual de cf88_extrair. Regenere-o." >&2
  exit 1
fi
echo "cf88_extrair: $INDICE_OFICIAL reproduzido byte a byte."
if ! cmp -s "$DISPOSITIVOS_TMP" "$DISPOSITIVOS_OFICIAL"; then
  echo "ERRO: $DISPOSITIVOS_OFICIAL diverge da saida atual de cf88_extrair. Regenere-o." >&2
  exit 1
fi
if ! grep -q " duplicados=0 nao_identificados=0$" "$DISPOSITIVOS_OFICIAL"; then
  echo "ERRO: $DISPOSITIVOS_OFICIAL tem identificador duplicado ou rotulo nao identificado." >&2
  exit 1
fi
echo "cf88_extrair: $DISPOSITIVOS_OFICIAL reproduzido byte a byte, sem duplicados."
if SAIDA_SEM_ADCT=$(./ferramentas/bin/cf88_extrair --comparar "$FONTE_ORIGINAL" "$FONTE_ATUAL" 2>&1); then
  echo "ERRO: aceitou comparar uma base sem ADCT com o texto completo" >&2
  exit 1
fi
case "$SAIDA_SEM_ADCT" in
  *"ADCT ausente"*) echo "cf88_extrair: base sem ADCT recusada, como esperado." ;;
  *) echo "ERRO: a comparacao sem ADCT falhou por outro motivo: $SAIDA_SEM_ADCT" >&2; exit 1 ;;
esac
bash scripts/comparar-1988.sh

echo "== [5/6] Compilando biblioteca Lean 4 ($(lean --version | head -n 1)) =="
nice -n 19 ionice -c 3 lake build
echo "== Teste de rastreio documental: art. 153, VIII =="
nice -n 19 ionice -c 3 lake env lean testes/Rastreio153.lean
echo "== Teste comparativo: PEC e lei complementar =="
nice -n 19 ionice -c 3 lake env lean testes/Processo6069.lean
echo "== Inventario D/T/P/C e citacoes de dispositivos (falha com citacao inexistente) =="
bash scripts/inventario.sh

echo "== [6/6] Auditando Lean 4, tags @cf88, manifesto, indice oficial e ausencia de Python =="
./ferramentas/bin/cf88_auditar \
  --estrito \
  --manifesto fontes/MANIFESTO.sha256 \
  --indice "$INDICE_OFICIAL" \
  "$RAIZ"

echo ""
echo "== Tabela de cobertura gerada pelo cf88_auditar =="
./ferramentas/bin/cf88_auditar \
  --tabela \
  --manifesto fontes/MANIFESTO.sha256 \
  --indice "$INDICE_OFICIAL" \
  "$RAIZ"
echo ""
echo "CI VERDE: C11 + ASan/UBSan + SHA-256 + indice oficial + Lean 4 + inventario + auditoria OK."
