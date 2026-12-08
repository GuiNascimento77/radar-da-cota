#!/usr/bin/env bash
set -euo pipefail

log=$(mktemp)
trap 'rm -f -- "$log"' EXIT

for espera in 30 60 0; do
  status=0
  mvn -B -ntp verify 2>&1 | tee "$log" || status=$?
  if (( status == 0 )); then
    exit 0
  fi

  # Só repete erros de transferência do Central, não falhas de testes/compilação.
  if (( espera == 0 )) || ! grep -Eq '^\[ERROR\].*Could not transfer artifact .* from/to central \(https://repo\.maven\.apache\.org/maven2/?\):[^[:cntrl:]]*(status code: 429([^0-9]|$)|429 Too Many Requests)' "$log"; then
    exit "$status"
  fi
  echo "Maven Central respondeu HTTP 429; nova tentativa em ${espera}s." >&2
  sleep "$espera"
done
