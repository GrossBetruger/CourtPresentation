#!/usr/bin/env bash
set -euo pipefail

export PGHOST="${PGHOST:-localhost}"
export PGPORT="${PGPORT:-5432}"
export PGUSER="${PGUSER:-postgres}"
export PGDATABASE="${PGDATABASE:-postgres}"
export PGPASSWORD="${PGPASSWORD:-password}"

if [[ $# -eq 0 ]]; then
  if [[ -t 0 ]]; then
    exec psql
  else
    exec psql -f -
  fi
elif [[ $# -eq 1 && -f "$1" ]]; then
  exec psql -v ON_ERROR_STOP=1 -f "$1"
else
  exec psql -v ON_ERROR_STOP=1 -c "$*"
fi
