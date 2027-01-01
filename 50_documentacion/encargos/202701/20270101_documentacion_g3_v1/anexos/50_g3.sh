#!/bin/bash
# 50_g3.sh <modo>: corre las utilidades del sistema de documentación y la sonda
# del encargo con rutas completas, para que ninguna ruta del temporal ni de la
# estación quede en el log. Se corre desde la raíz del repositorio.
#   sistema          clona el sistema en el temporal y lo deja en su commit fijo
#   ensayo           hace T1 y T2 en un clon de este repositorio, en el
#                    temporal, y comprueba los md5 de lo instalado
#   instalado        md5 de lo instalado en este repositorio
#   autoverificacion coherencia de las dos pautas
#   secciones_guia, secciones_tecnico   secciones exigidas y en orden
#   rutas            rutas que cita la documentación técnica
#   huellas_guia, huellas_tecnico       manifiestos contra lo instalado
#   tasa_guia, tasa_tecnico             tasa de edición contra su anexo
#   registro         toda sección con cambios tiene su fila en el registro
#   privacidad       lo instalado y el expediente, sin datos de personas
#   plantar          la sonda ve cada defecto que se le planta
#   parches          saca los dos parches del expediente, al temporal
# Imprime el código de la utilidad y su línea de resumen. Solo escribe en el
# temporal. Códigos: 0 corrió; 2 uso o entorno.
# Autor: Área de Monitoreo. Fecha: 2026-12-31
set -u
E=50_documentacion/encargos/202701/20270101_documentacion_g3_v1
ORIGEN="${SISTEMA_DOC:-$HOME/Projects/sistema_documentacion_proyectos}"
COMMIT="${SISTEMA_COMMIT:-8c8887c}"
ANTES=2c677af
T="${TMPDIR:-/tmp}/ssa_g3_v1"
S="$T/sistema"
P="$(pwd -P)"
G=50_documentacion/activa/guia_uso_v1.md
D=50_documentacion/activa/documentacion_tecnica_v1.md
O=50_documentacion/encargos/202612/20261222_documentacion_g2_v1
SUITE=50_documentacion/suite
DESTINO=_archivo/20270101/50_documentacion
m="${1:-}"
sonda() { Rscript --no-init-file "$E/anexos/50_sonda_g3.R" "$@" 2>/dev/null | grep -E '^(hallazgo|error|[a-z_]+): '; }
[ -f "$P/$E/anexos/50_sonda_g3.R" ] || { echo "no es la raíz del repositorio"; exit 2; }
mkdir -p "$T" || exit 2
if [ "$m" = sistema ]; then
  [ -d "$S" ] || git clone -q "$ORIGEN" "$S" || { echo "no se pudo clonar el sistema"; exit 2; }
  git -C "$S" checkout -q "$COMMIT" 2>/dev/null || {
    git -C "$S" fetch -q "$ORIGEN" '+refs/remotes/origin/*:refs/remotes/o/*' '+refs/heads/*:refs/remotes/l/*'
    git -C "$S" checkout -q "$COMMIT"
  } || { echo "el sistema no tiene el commit $COMMIT"; exit 2; }
  echo "sistema: $(git -C "$S" rev-parse --short=7 HEAD)"
  exit 0
fi
case "$m" in
  ensayo)
    N="$(mktemp -d "$T/ensayo.XXXXXX")" && git clone -q --no-hardlinks "$P" "$N/repo" && mkdir -p "$N/repo/$E/anexos" && cp -R "$P/$E/anexos/." "$N/repo/$E/anexos/" || exit 2
    cd "$N/repo" || exit 2
    mkdir -p "$DESTINO" && git mv "$SUITE" "$DESTINO/suite" && git apply --index "$E/anexos/50_t1_suite.patch" && git apply --index "$E/anexos/50_t2_documentos.patch"
    echo "codigo: $?"
    sonda md5 "$E/anexos/50_t2_md5_instalado.txt"; exit 0 ;;
  instalado) sonda md5 "$E/anexos/50_t2_md5_instalado.txt"; exit 0 ;;
  registro) sonda registro; exit 0 ;;
  privacidad) sonda privacidad "$G" "$D" README.md 50_documentacion/activa/50_documentacion_reglas.md 50_documentacion/activa/decisiones/20261231_decision_documentacion_aprobada.md "$O/50_aprobacion_guia.md" "$O/50_guia_corregida.md" "$O/50_revision_equipo.md" "$E"; exit 0 ;;
  plantar) sonda plantar; exit 0 ;;
  parches)
    for f in 50_t1_suite.patch 50_t2_documentos.patch; do if [ -e "$E/anexos/$f" ]; then mv "$E/anexos/$f" "$T/"; fi; done
    echo "parches_en_el_expediente: $(ls "$E/anexos" | grep -c '[.]patch$')"; exit 0 ;;
  autoverificacion) set -- ;;
  secciones_guia) set -- secciones "--documento=$P/$G" --exigidas=0,1,2,3,4,5,6,7,8,9,10 ;;
  secciones_tecnico) set -- secciones "--documento=$P/$D" --exigidas=0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15 ;;
  rutas) set -- rutas "--documento=$P/$D" "--repo=$P" ;;
  huellas_guia) set -- huellas "--manifiesto=$P/$E/anexos/50_t3_manifiesto_guia.md" "--repo=$P" "--documento=$P/$G" ;;
  huellas_tecnico) set -- huellas "--manifiesto=$P/$E/anexos/50_t3_manifiesto_tecnico.md" "--repo=$P" "--documento=$P/$D" ;;
  tasa_guia) set -- tasa_edicion "--documento=$G" "--repo=$P" "--antes=$ANTES" "--despues=$(git log -1 --format=%h -- "$G")" ;;
  tasa_tecnico) set -- tasa_edicion "--documento=$D" "--repo=$P" "--antes=$ANTES" "--despues=$(git log -1 --format=%h -- "$D")" ;;
  *) echo "uso: ver el encabezado"; exit 2 ;;
esac
cd "$S" 2>/dev/null || { echo "falta el sistema: corre antes el modo sistema"; exit 2; }
Rscript --no-init-file 30_procesamiento/31_verificaciones.R "$@" > "$T/$m.txt" 2> "$T/$m.err"
echo "codigo: $?"
cd "$P" || exit 2
case "$m" in
  rutas) grep '^rutas:' "$T/$m.txt"; sonda rutas "$T/$m.txt" ;;
  tasa_*) grep '^palabras_base:' "$T/$m.txt"; sonda tasa "$T/$m.txt" "$E/anexos/50_t3_tasa_edicion_${m#tasa_}.md" ;;
  *) grep -v '^|' "$T/$m.txt" | grep . ;;
esac
exit 0
