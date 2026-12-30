#!/usr/bin/env bash
# Aplica patches/*.patch, em ordem, no submódulo engine/ (Wugen-engine).
# Pode rodar de novo: um patch já aplicado é pulado; um que não encaixa
# (o submódulo mudou de commit) falha aqui, antes de compilar.
set -euo pipefail
cd "$(dirname "$0")/.."
[ -f engine/Cargo.toml ] || { echo "engine/ vazio: rode git submodule update --init"; exit 1; }
shopt -s nullglob
for p in patches/*.patch; do
  if git -C engine apply --check "../$p" 2> /dev/null; then
    git -C engine apply "../$p"
    echo "aplicado: $p"
  elif git -C engine apply --reverse --check "../$p" 2> /dev/null; then
    echo "já aplicado: $p"
  else
    echo "::error::$p não encaixa em engine/ ($(git -C engine rev-parse --short HEAD))"
    git -C engine apply --check "../$p"
    exit 1
  fi
done
