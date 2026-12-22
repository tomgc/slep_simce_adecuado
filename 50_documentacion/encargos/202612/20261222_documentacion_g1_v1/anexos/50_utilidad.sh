#!/bin/bash
# 50_utilidad.sh autoverificacion | tabla_sesiones: corre
# 31_verificaciones.R con el directorio en la raíz de <SISTEMA> (la utilidad
# lo exige) y rutas completas del proyecto. Imprime el código y la línea de
# resumen; la tabla va a anexos/50_t3_tabla_sesiones.md.
set -u
export PATH="/usr/bin:$PATH"
S="${SISTEMA_DOC:-/c/GitHub/sistema_documentacion_proyectos}"
T="${TMPDIR:-/tmp}/ssa_g1_v1"
P="$(pwd -P)"
if command -v cygpath >/dev/null 2>&1; then P="$(cygpath -m "$P")"; fi
case "${1:-}" in
  autoverificacion) set -- ;;
  tabla_sesiones) set -- tabla_sesiones "--backlog=$P/50_documentacion/activa/backlog_acumulativo.md" "--salida=$P/50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_t3_tabla_sesiones.md" ;;
  *) echo "uso: autoverificacion | tabla_sesiones"; exit 2 ;;
esac
cd "$S" || { echo "sin <SISTEMA>"; exit 2; }
Rscript --no-init-file 30_procesamiento/31_verificaciones.R "$@" > "$T/utilidad_salida.txt" 2> "$T/utilidad_error.txt"
rc=$?
echo "codigo: $rc"
tr -d '\r' < "$T/utilidad_salida.txt" | tail -n 1
if [ "$rc" = 2 ]; then tr -d '\r' < "$T/utilidad_error.txt" | tail -n 2; fi
exit 0
