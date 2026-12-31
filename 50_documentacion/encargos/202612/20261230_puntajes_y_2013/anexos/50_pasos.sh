#!/usr/bin/env bash
# Pasos mecánicos del encargo 20261230_puntajes_y_2013 (D40-1, D40-2 y D40-3).
# Uso, desde la raíz del repositorio: bash <esta ruta> PASO [...]
#   iniciar                crea la carpeta de trabajo, o retoma la que haya
#   premisas               rama, rutas de las tareas sin cambios, anexos y parches
#   bases                  las 19 bases de 1998 a 2013, con su md5
#   entorno                sonda de entorno del kit contra lo esperado
#   construir              corre 00_build.R
#   guardar partida|T2     guarda las ocho salidas en la carpeta de trabajo, con ese nombre
#   puntajes               el producto de puntajes contra lo que midió la ficha
#   casos                  .tests_puntajes()
#   sonda_2013             recuento independiente de los estándares de 2013
#   huella                 la condición de cartera sobre sleps_chile.parquet
#   cambios partida|T2 [--plantar]   qué cambió entre lo guardado y lo de ahora
#   vista                  md5 de la vista de trayectorias
#   aplicar T1|T2|T3|T4    aplica el parche de la tarea y lo deja en staging
#   deshacer T1|T2|T3      vuelve las rutas de la tarea a HEAD, con lo que se les haya editado;
#                          antes guarda el intento. Se niega si hay cambios en otra ruta. Con T1,
#                          aparta ademas los dos archivos que escribe el paso 35
#   blobs T1|T2|T3|T4      lo que está en el índice, contra lo que probó el redactor
#   baterias               las dos baterías, a la vez
#   motor_de_antes partida|T2   la batería del motor sobre un motor guardado (control)
#   candado 1|2|3|4        los candados
#   ensayo_push            el push sin publicar nada, con su gancho
#   propio [ARCHIVO.R]     corre un script propio de la carpeta de trabajo e imprime su ultima
#                          linea; sin archivo, dice cual es esa carpeta
# Cada paso imprime una línea final sin tildes, que es la que se compara; el detalle
# queda en la carpeta de trabajo. No borra nada, no descarga nada y no publica nada.
# Los scripts del proyecto corren con su .Rprofile (renv); los del kit, sin él.
# Códigos: 0; 1, algo no calza; 2, uso o entorno.
set -u
RAIZ=$(git rev-parse --show-toplevel 2>/dev/null) || { echo "esto no es un repositorio" >&2; exit 2; }
cd "$RAIZ" || exit 2
A=50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos
PARTIDA=bf61d5b
ENV="${TMPDIR:-/tmp}/puntajes_2013.env"
POST=20_insumos/auxiliares/20261229_postergaciones_traspaso_slep.csv
PLANILLA=20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx
paso=${1:-}; [ $# -gt 0 ] && shift
uso() { sed -n '2,30p' "$0" >&2; exit 2; }
md5() { md5sum "$1" 2>/dev/null | cut -c1-32; }
# La última línea que calza; falla si no hay ninguna.
ultima() { tr -d '\r' < "$1" | grep "$2" | tail -1 | grep .; }
git cat-file -e "$PARTIDA^{commit}" 2>/dev/null || { echo "no existe el commit de partida $PARTIDA" >&2; exit 2; }

if [ "$paso" = iniciar ]; then
  if [ -f "$ENV" ] && . "$ENV" && [ -d "$T" ]; then echo "RETOMADA"; exit 0; fi
  T=$(mktemp -d "${TMPDIR:-/tmp}/puntajes_2013.XXXXXX") || exit 2
  printf "export T='%s'\n" "$T" > "$ENV"; echo "CREADA"; exit 0
fi
[ -f "$ENV" ] || { echo "falta el paso iniciar" >&2; exit 2; }
. "$ENV"
[ -d "$T" ] || { echo "la carpeta de trabajo ya no existe: borra $ENV y repite iniciar" >&2; exit 2; }
rutas() { tr -d '\r' < "$A/50_$1_blobs.txt" | cut -d' ' -f2; }
guardada() { case "${1:-}" in partida|T2) [ -d "$T/$1" ] || { echo "falta el paso guardar $1"; exit 1; } ;; *) uso ;; esac; }
# Corre un script de R con salida a un archivo propio e imprime la línea que calza.
sonda() { # <rotulo> <script> [args]
  r0=$1; shift; s=$(mktemp "$T/sonda.XXXXXX"); Rscript "$@" > "$s" 2>&1; r=$?
  [ $r -eq 0 ] || tr -d '\r' < "$s" | grep -v '[\\/]' | tail -5
  [ $r -ne 0 ] || tr -d '\r' < "$s" | grep -E '^(bloques con|l.+neas distintas)'
  ultima "$s" "^$r0" || echo "$r0: sin resultado"; return $r
}

case "$paso" in
premisas)
  n=0; ok() { if [ "$2" = "$3" ]; then n=$((n+1)); else echo "no calza: $1 ($2, se esperaba $3)"; fi; }
  ok "rama" "$(git rev-parse --abbrev-ref HEAD)" main
  ok "rutas de las tareas que cambiaron desde la partida" "$( { rutas T1; rutas T2; rutas T3; rutas T4; } | sort -u | xargs git diff --name-only $PARTIDA -- | wc -l | tr -d ' ')" 0
  ok "anexos" "$(tr -d '\r' < $A/50_md5_anexos.txt | while read -r m f; do [ "$(tr -d '\r' < "$A/$f" | md5sum | cut -c1-32)" = "$m" ] && echo x; done | wc -l | tr -d ' ')" "$(wc -l < $A/50_md5_anexos.txt | tr -d ' ')"
  # Los cuatro parches, uno sobre otro, en un indice aparte: no toca el arbol ni el indice.
  i=$(mktemp -u "$T/indice.XXXXXX")
  ok "parches" "$(export GIT_INDEX_FILE="$i"; git read-tree HEAD && for t in T1 T2 T3 T4; do git apply --cached "$A/50_${t}_parche.txt" 2>/dev/null && echo x; done | wc -l | tr -d ' ')" 4
  echo "PREMISAS: $n DE 4"; [ $n -eq 4 ] ;;
bases) sonda BASES $A/50_sonda_2013.R --bases ;;
entorno)
  Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/sonda_entorno.R" --variables=HERRAMIENTAS_DEV_PATH,CLAUDE_CODE_EFFORT_LEVEL,CLAUDE_CODE_SUBAGENT_MODEL --esperado=$A/50_0_entorno_esperado.txt > "$T/entorno.txt" 2>/dev/null
  tr -d '\r' < "$T/entorno.txt" | grep '^difiere'; ultima "$T/entorno.txt" '^comparadas' ;;
construir)
  Rscript 00_build.R > "$T/build.txt" 2>&1; r=$?
  [ $r -eq 0 ] || tr -d '\r' < "$T/build.txt" | tail -8
  echo "BUILD: rc $r"; exit $r ;;
guardar)
  case "${1:-}" in partida|T2) ;; *) uso ;; esac
  [ -d "$T/$1" ] && { echo "GUARDADAS: ya estaban"; exit 1; }
  if [ "$1" = partida ]; then
    git diff --quiet $PARTIDA -- 10_utils 30_procesamiento 00_build.R || { echo "GUARDADAS: 0, el codigo ya cambio"; exit 1; }
  fi
  d=$1; S="comunas_chile establecimientos_chile simce_comunal simce_rbd slep_cc_establecimientos sleps_chile"
  set -- $(for s in $S; do echo "40_salidas/intermedios/$s.parquet"; done) 40_salidas/motor_comparacion.html 40_salidas/trayectorias_traspasos.html
  for f in "$@"; do [ -s "$f" ] || { echo "GUARDADAS: 0, falta $f"; exit 1; }; done
  mkdir -p "$T/$d.parcial" && cp "$@" "$T/$d.parcial/" && mv "$T/$d.parcial" "$T/$d" || { echo "GUARDADAS: 0, fallo la copia"; exit 1; }
  echo "GUARDADAS: $(ls "$T/$d" | wc -l | tr -d ' ')" ;;
puntajes) sonda PUNTAJES $A/50_medir_puntajes.R ;;
sonda_2013) sonda "SONDA 2013" $A/50_sonda_2013.R ;;
huella) sonda HUELLA $A/50_huella.R ;;
cambios) guardada "${1:-}"; d=$1; shift; sonda CAMBIOS $A/50_sonda_cambios.R "$T/$d" "$@" ;;
vista) echo "VISTA: $(md5 40_salidas/trayectorias_traspasos.html)" ;;
aplicar)
  [ -f "$A/50_${1:-x}_parche.txt" ] || uso
  git diff --cached --quiet || { echo "APLICADO: no, hay algo en staging"; exit 1; }
  git apply --index "$A/50_$1_parche.txt" || { echo "APLICADO: no"; exit 1; }
  echo "APLICADO: $1, $(git diff --cached --name-only --no-renames | wc -l | tr -d ' ') archivos" ;;
deshacer)
  case "${1:-}" in T1|T2|T3) ;; *) uso ;; esac
  rutas "$1" | sort > "$T/rutas_$1.txt"
  ajenas=$( { git diff --name-only --no-renames HEAD; git ls-files --others --exclude-standard; } | sort -u | grep -v "^${A%/anexos}/" | comm -23 - "$T/rutas_$1.txt")
  [ -z "$ajenas" ] || { echo "$ajenas"; echo "DESHECHO: no, hay cambios en rutas que no son de $1"; exit 1; }
  xargs git update-index --add --remove -- < "$T/rutas_$1.txt" || { echo "DESHECHO: no"; exit 1; }
  p=$(mktemp "$T/$1_intento.XXXXXX"); xargs git diff --cached --binary --no-renames HEAD -- < "$T/rutas_$1.txt" > "$p"
  [ -s "$p" ] || { echo "DESHECHO: no habia nada de $1"; exit 1; }
  git apply --index -R "$p" || { echo "DESHECHO: no"; exit 1; }
  # Un producto de puntajes que no paso su comprobacion no queda donde la ficha lo copia.
  if [ "$1" = T1 ]; then
    for f in 40_salidas/intermedios/simce_puntaje_rbd.parquet 40_salidas/intermedios/simce_puntaje_rbd_registro.csv; do
      [ ! -e "$f" ] || { mv "$f" "$p.${f##*/}" && echo "apartado: $f"; }
    done
  fi
  echo "DESHECHO: $1" ;;
blobs)
  [ -f "$A/50_${1:-x}_blobs.txt" ] || uso
  n=0; t=0; while read -r h f; do t=$((t+1)); if [ "$(git rev-parse ":$f" 2>/dev/null)" = "$h" ] && git diff --quiet -- "$f"; then n=$((n+1)); else echo "distinto: $f"; fi; done < <(tr -d '\r' < "$A/50_$1_blobs.txt")
  echo "BLOBS: $n DE $t"; [ $n -eq $t ] ;;
casos)
  printf 'for (f in c("10_configuracion.R", "10_bases_simce.R", "10_puntajes.R")) source(here::here("10_utils", f))\n.tests_puntajes()\n' > "$T/casos.R"
  Rscript "$T/casos.R" > "$T/casos.txt" 2>&1; r=$?
  [ $r -eq 0 ] || tr -d '\r' < "$T/casos.txt" | tail -3
  n=$(tr -d '\r' < "$T/casos.txt" | sed -nE 's/^OK: ([0-9]+) casos de .tests_puntajes.*/\1/p'); echo "CASOS: ${n:-0}, rc $r"; exit $r ;;
baterias)
  Rscript 30_procesamiento/33_verificar_motor.R > "$T/motor.txt" 2>&1 & pa=$!
  Rscript 30_procesamiento/36_verificar_trayectorias.R > "$T/vista.txt" 2>&1; b=$?
  wait $pa; a=$?
  for f in motor vista; do tr -d '\r' < "$T/$f.txt" | grep -E '^[A-Z0-9a-z]+ +FALLA' | cut -c1-300; done
  x() { ultima "$T/$1.txt" '^Resultado:' | sed -nE 's/^Resultado: ([0-9]+) pruebas, ([0-9]+) pasan.*/\2 DE \1/p'; }
  echo "BATERIAS: motor $(x motor), vista $(x vista)"; [ $a -eq 0 ] && [ $b -eq 0 ] ;;
motor_de_antes)
  guardada "${1:-}"
  Rscript 30_procesamiento/33_verificar_motor.R "$T/$1/motor_comparacion.html" > "$T/motor_antes.txt" 2>&1
  echo "MOTOR DE ANTES: fallan $(tr -d '\r' < "$T/motor_antes.txt" | grep -oE '^[A-Z0-9]+ +FALLA' | cut -d' ' -f1 | paste -sd, -)" ;;
ensayo_push)
  git push --dry-run origin HEAD > "$T/ensayo_push.txt" 2>&1; r=$?
  [ $r -eq 0 ] || tail -8 "$T/ensayo_push.txt"
  echo "ENSAYO: rc $r"; exit $r ;;
propio)
  [ $# -gt 0 ] || { cygpath -m "$T" 2>/dev/null || echo "$T"; exit 0; }
  Rscript "$T/$1" > "$T/$1.txt" 2>&1; r=$?; tr -d '\r' < "$T/$1.txt" | tail -1; exit $r ;;
candado)
  case "${1:-}" in
  1) echo "CANDADO 1: $( { git diff --name-only $PARTIDA -- docs renv.lock 40_salidas; git ls-files --others --exclude-standard -- docs 40_salidas; } | wc -l | tr -d ' ') rutas cambiadas" ;;
  2) echo "CANDADO 2: catalogo $(bash "$0" huella | tail -1 | cut -c9-), planilla $([ "$(md5 $PLANILLA)" = 52602cd9bc9b5acddeffe8c02589e6f7 ] && echo intacta || echo distinta), postergaciones $([ "$(md5 $POST)" = 51d5af3c958762831a74cd84c10af6bc ] && echo intacto || echo distinto)" ;;
  3) bash "$0" cambios partida | tail -1 | sed -E 's/^CAMBIOS: .*(desde 2014 [a-z]+) .*(motivos .*)/CANDADO 3: \1, \2/' ;;
  4) tr -d '\r' < $A/50_bases_esperadas.txt | cut -d' ' -f2 > "$T/nombres.txt"
     # Lo que entra a git, por su extension; y una copia de una base, por su nombre, aunque git la ignore.
     echo "CANDADO 4: $( { { git diff --name-only $PARTIDA; git ls-files --others --exclude-standard; } | grep -iE '\.(csv|parquet|xlsx?|sav|zip|rds)$'; git ls-files --cached --others | grep -F -f "$T/nombres.txt"; } | sort -u | wc -l | tr -d ' ') archivos de datos nuevos o cambiados, $(bash "$0" bases | tail -1)" ;;
  *) uso ;;
  esac ;;
*) uso ;;
esac
