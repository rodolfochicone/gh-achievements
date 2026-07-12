#!/usr/bin/env bash
set -euo pipefail

source "$(dirname "$0")/gh-achievements"

falhas=0

verifica() {
  local esperado=$1 obtido=$2
  if [[ $obtido == *"$esperado"* ]]; then
    echo "ok    $esperado"
  else
    echo "FALHA esperado conter '$esperado', veio '$obtido'"
    falhas=$((falhas + 1))
  fi
}

verifica "nao conquistado  (0 de 16)" "$(progresso Starstruck 0 16 128 512 4096)"
verifica "x1  faltam 4 para o x2" "$(progresso "Pull Shark" 12 2 16 128 1024)"
verifica "x2  faltam 112 para o x3" "$(progresso "Pull Shark" 16 2 16 128 1024)"
verifica "x4  nivel maximo" "$(progresso "Pull Shark" 2000 2 16 128 1024)"

if ((falhas > 0)); then
  echo "$falhas teste(s) falharam"
  exit 1
fi
echo "todos os testes passaram"
