#!/usr/bin/env bash
# Ambiente isolado do projeto constituicao-1988-lean na KVM 4.
# Reutiliza o toolchain Lean 4.36.0 instalado em /srv/matematica/.elan em modo somente-leitura
# e protege a producao com limite de threads e TMPDIR em disco.

export ELAN_HOME="${ELAN_HOME:-/srv/matematica/.elan}"
export TMPDIR="${TMPDIR:-/srv/constituicao-1988-lean/tmp}"
export LEAN_NUM_THREADS="${LEAN_NUM_THREADS:-2}"

mkdir -p "$TMPDIR"

case ":$PATH:" in
  *":$ELAN_HOME/bin:"*) ;;
  *) export PATH="$ELAN_HOME/bin:$PATH" ;;
esac
