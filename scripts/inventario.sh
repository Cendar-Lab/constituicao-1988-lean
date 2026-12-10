#!/usr/bin/env bash
# Inventario D/T/P/C: conta definicoes, teoremas (com quantificador x verificacoes fechadas),
# dependencias de prova e conjecturas do catalogo, lendo o ambiente Lean compilado.
# Tambem confere as citacoes de dispositivos (docstrings "Dispositivos:" e catalogo) contra
# fontes/dispositivos.tsv e grava a cobertura por dispositivo. Roda no ci.sh (etapa 5). Uso:
#   bash scripts/inventario.sh                  # resumo + TSV em $TMPDIR/cf88-inventario.tsv
#   CF88_INVENTARIO_TSV=saida.tsv bash scripts/inventario.sh
set -euo pipefail

RAIZ="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
cd "$RAIZ"

# shellcheck source=scripts/env-kvm4.sh
source "$RAIZ/scripts/env-kvm4.sh"

export CF88_INVENTARIO_TSV="${CF88_INVENTARIO_TSV:-$TMPDIR/cf88-inventario.tsv}"
export CF88_DISPOSITIVOS_TSV="${CF88_DISPOSITIVOS_TSV:-$TMPDIR/cf88-dispositivos-cobertura.tsv}"

nice -n 19 ionice -c 3 lake build
nice -n 19 ionice -c 3 lake env lean ferramentas/lean/Inventario.lean
echo "TSV: $CF88_INVENTARIO_TSV"
echo "Cobertura por dispositivo: $CF88_DISPOSITIVOS_TSV"
