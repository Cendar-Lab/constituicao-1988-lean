#!/usr/bin/env bash
# Executar na KVM 4 com as ferramentas C compiladas. Argumentos opcionais: --relatorio caminho.md.
set -euo pipefail
cd "$(dirname "$0")/.."
source scripts/env-kvm4.sh
tmp=$(mktemp -d "$TMPDIR/base-cf88-XXXXXX")
trap 'rm -rf -- "$tmp"' EXIT
./ferramentas/bin/cf88_hash --verificar fontes/MANIFESTO.sha256
cat fontes/camara-cf88-original-1988-10-05.html fontes/senado-adct-original-1988.html > "$tmp/base.html"
./ferramentas/bin/cf88_extrair --entrada "$tmp/base.html" --saida "$tmp/base.tsv"
awk -F '\t' '$1=="permanente" {p++; if ($2 != sprintf("%d",p)) bad=1} $1=="adct" {a++; if ($2 != sprintf("%d",a)) bad=1} END {exit (bad || p!=245 || a!=70)}' "$tmp/base.tsv" || { echo 'Base de 1988 sem a sequência esperada (1–245 e ADCT 1–70)' >&2; exit 1; }
./ferramentas/bin/cf88_extrair --comparar "$tmp/base.html" fontes/camara-cf88-atualizada-2026-12-09-ec142.html "$@"
