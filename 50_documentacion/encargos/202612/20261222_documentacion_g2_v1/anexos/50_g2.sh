#!/bin/bash
# 50_g2.sh <modo>: corre 50_sonda_g2.R con sus argumentos y deja en <TMP> su
# salida de error (los avisos de la guarda de locale). `rutas` corre antes la
# utilidad del mismo nombre. Los modos `rutas`,
# `lotes` y `manifiesto` reciben de aquí las rutas que no son del repositorio.
set -u
export PATH="/usr/bin:$PATH"
A=50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos
T="${TMPDIR:-/tmp}/ssa_g2_v1"
S="${SISTEMA_DOC:-/c/GitHub/sistema_documentacion_proyectos}"
W="$T"
if command -v cygpath >/dev/null 2>&1; then S="$(cygpath -m "$S")"; W="$(cygpath -m "$T")"; fi
export TMP_G2="$W"
case "${1:-}" in
  rutas) bash "$A/50_utilidad.sh" rutas > /dev/null 2>&1; set -- "$1" "$W/rutas_tecnico.txt" ;;
  manifiesto) set -- "$1" "$S/sistema/pautas/pauta_documentacion_tecnica.md" "$S/sistema/pautas/pauta_guia_uso.md" "$S/sistema/habilidad/documentar_proyecto/SKILL.md" ;;
esac
Rscript --no-init-file "$A/50_sonda_g2.R" "$@" > "$T/g2_salida.txt" 2> "$T/g2_error.txt"
rc=$?
tr -d '\r' < "$T/g2_salida.txt"
if [ "$rc" != 0 ]; then echo "codigo: $rc"; tr -d '\r' < "$T/g2_error.txt" | grep -E '^Error|^error' | head -n 3; fi
exit "$rc"
