#!/bin/bash
# 50_g1.sh <modo>: corre 50_sonda_g1.R con sus argumentos y deja en <TMP> su
# salida de error (los avisos de la guarda de locale). Los modos de esquema y
# plantar reciben de aquí las rutas de las pautas de <SISTEMA>.
set -u
export PATH="/usr/bin:$PATH"
A=50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos
T="${TMPDIR:-/tmp}/ssa_g1_v1"
S="${SISTEMA_DOC:-/c/GitHub/sistema_documentacion_proyectos}"
if command -v cygpath >/dev/null 2>&1; then S="$(cygpath -m "$S")"; fi
PT="$S/sistema/pautas/pauta_documentacion_tecnica.md"
PG="$S/sistema/pautas/pauta_guia_uso.md"
case "${1:-}" in
  esquema_tecnico) set -- "$1" "$PT" ;;
  esquema_guia) set -- "$1" "$PG" ;;
  plantar) set -- "$1" "$PT" "$PG" ;;
esac
Rscript --no-init-file "$A/50_sonda_g1.R" "$@" > "$T/g1_salida.txt" 2> "$T/g1_error.txt"
rc=$?
tr -d '\r' < "$T/g1_salida.txt"
if [ "$rc" != 0 ]; then echo "codigo: $rc"; tr -d '\r' < "$T/g1_error.txt" | grep -E '^Error|^error' | head -n 3; fi
exit "$rc"
