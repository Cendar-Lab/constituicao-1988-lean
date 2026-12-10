#!/usr/bin/env bash
# Ambiente de execucao do projeto constituicao-1988-lean.
# Na KVM 4, reutiliza o toolchain Lean 4.36.0 de /srv/matematica/.elan (somente leitura) e grava
# temporarios em /srv/constituicao-1988-lean/tmp. Em qualquer outra maquina, usa o elan do usuario
# (~/.elan) e grava temporarios em tmp/ na raiz do repositorio (ignorado pelo Git).
# Nos dois casos limita as threads do Lean para nao competir com outros servicos.

if [ -z "${ELAN_HOME:-}" ] && [ -d /srv/matematica/.elan ]; then
  export ELAN_HOME=/srv/matematica/.elan
fi

if [ -z "${TMPDIR:-}" ] || [ "${TMPDIR:-}" = /tmp ]; then
  if [ -d /srv/constituicao-1988-lean ]; then
    export TMPDIR=/srv/constituicao-1988-lean/tmp
  else
    export TMPDIR="${RAIZ:-$(pwd -P)}/tmp"
  fi
fi
export LEAN_NUM_THREADS="${LEAN_NUM_THREADS:-2}"

mkdir -p "$TMPDIR"

ELAN_BIN="${ELAN_HOME:-$HOME/.elan}/bin"
case ":$PATH:" in
  *":$ELAN_BIN:"*) ;;
  *) [ -d "$ELAN_BIN" ] && export PATH="$ELAN_BIN:$PATH" ;;
esac
