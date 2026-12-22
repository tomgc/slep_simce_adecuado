#!/bin/bash
# 50_utilidad.sh autoverificacion | secciones_tecnico | secciones_guia |
# rutas | huellas_tecnico | huellas_guia: corre 31_verificaciones.R con el
# directorio en la raíz de <SISTEMA> (la utilidad lo exige) y rutas completas
# del proyecto. Imprime el código y las líneas de resumen; la salida completa
# de `rutas` queda en <TMP>/rutas_tecnico.txt.
set -u
export PATH="/usr/bin:$PATH"
S="${SISTEMA_DOC:-/c/GitHub/sistema_documentacion_proyectos}"
T="${TMPDIR:-/tmp}/ssa_g2_v1"
P="$(pwd -P)"
if command -v cygpath >/dev/null 2>&1; then P="$(cygpath -m "$P")"; fi
D="$P/50_documentacion/activa"
A="$P/50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos"
m="${1:-}"
case "$m" in
  autoverificacion) set -- ;;
  secciones_tecnico) set -- secciones "--documento=$D/documentacion_tecnica_v1.md" --exigidas=0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15 ;;
  secciones_guia) set -- secciones "--documento=$D/guia_uso_v1.md" --exigidas=0,1,2,3,4,5,6,7,8,9,10 ;;
  rutas) set -- rutas "--documento=$D/documentacion_tecnica_v1.md" "--repo=$P" ;;
  huellas_tecnico) set -- huellas "--manifiesto=$A/50_t7_manifiesto_tecnico.md" "--repo=$P" "--documento=$D/documentacion_tecnica_v1.md" ;;
  huellas_guia) set -- huellas "--manifiesto=$A/50_t7_manifiesto_guia.md" "--repo=$P" "--documento=$D/guia_uso_v1.md" ;;
  *) echo "uso: ver el encabezado"; exit 2 ;;
esac
cd "$S" || { echo "sin <SISTEMA>"; exit 2; }
Rscript --no-init-file 30_procesamiento/31_verificaciones.R "$@" > "$T/utilidad_salida.txt" 2> "$T/utilidad_error.txt"
rc=$?
echo "codigo: $rc"
tr -d '\r' < "$T/utilidad_salida.txt" | grep -v '^|' | grep .
if [ "$m" = rutas ]; then tr -d '\r' < "$T/utilidad_salida.txt" > "$T/rutas_tecnico.txt"; fi
if [ "$rc" = 2 ]; then tr -d '\r' < "$T/utilidad_error.txt" | tail -n 2; fi
exit 0
