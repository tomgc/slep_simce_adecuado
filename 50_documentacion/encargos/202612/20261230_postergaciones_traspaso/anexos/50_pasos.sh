#!/usr/bin/env bash
# Pasos mecánicos del encargo 20261230_postergaciones_traspaso (D39-2).
# Uso, desde la raíz del repositorio: bash <esta ruta> PASO [...]
#   iniciar                crea la carpeta de trabajo, o retoma la que haya
#   premisas               rama, rutas del encargo sin cambios, archivo común, anexos y parches
#   entorno                sonda de entorno del kit contra lo esperado
#   construir              corre 00_build.R
#   guardar                guarda las ocho salidas de antes del cambio
#   huella                 la condición de cartera sobre sleps_chile.parquet
#   cambios [--plantar]    qué cambió entre las salidas de antes y las de ahora
#   vista                  md5 de la vista de trayectorias
#   aplicar T1|T2|T3       aplica el parche de la tarea y lo deja en staging
#   deshacer T1            vuelve las rutas de T1 a HEAD, con lo que se les haya editado; antes
#                          guarda el intento en la carpeta de trabajo. Se niega si hay otra ruta
#   blobs T1|T2|T3         lo que está en el índice, contra lo que probó el redactor
#   casos                  .tests_postergaciones()
#   baterias               las dos baterías, a la vez
#   motor_de_antes         la batería del motor sobre el motor de antes (control de M17)
#   candado 1|2|3          los candados
# Cada paso imprime una línea final sin tildes, que es la que se compara; el detalle
# queda en la carpeta de trabajo. No borra nada, no descarga nada y no publica nada.
# Los scripts del proyecto corren con su .Rprofile (renv); los del kit, sin él.
# Códigos: 0; 1, algo no calza; 2, uso o entorno.
set -u
RAIZ=$(git rev-parse --show-toplevel 2>/dev/null) || { echo "esto no es un repositorio" >&2; exit 2; }
cd "$RAIZ" || exit 2
A=50_documentacion/encargos/202612/20261230_postergaciones_traspaso/anexos
PARTIDA=3263107
ENV="${TMPDIR:-/tmp}/postergaciones.env"
POST=20_insumos/auxiliares/20261229_postergaciones_traspaso_slep.csv
PLANILLA=20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx
paso=${1:-}; [ $# -gt 0 ] && shift
uso() { sed -n '2,25p' "$0" >&2; exit 2; }
md5() { md5sum "$1" 2>/dev/null | cut -c1-32; }
# La última línea que calza; falla si no hay ninguna.
ultima() { tr -d '\r' < "$1" | grep "$2" | tail -1 | grep .; }
git cat-file -e "$PARTIDA^{commit}" 2>/dev/null || { echo "no existe el commit de partida $PARTIDA" >&2; exit 2; }

if [ "$paso" = iniciar ]; then
  if [ -f "$ENV" ] && . "$ENV" && [ -d "$T" ]; then echo "RETOMADA"; exit 0; fi
  T=$(mktemp -d "${TMPDIR:-/tmp}/postergaciones.XXXXXX") || exit 2
  printf "export T='%s'\n" "$T" > "$ENV"; echo "CREADA"; exit 0
fi
[ -f "$ENV" ] || { echo "falta el paso iniciar" >&2; exit 2; }
. "$ENV"
[ -d "$T" ] || { echo "la carpeta de trabajo ya no existe: borra $ENV y repite iniciar" >&2; exit 2; }
rutas() { tr -d '\r' < "$A/50_$1_blobs.txt" | cut -d' ' -f2; }
# Corre un script de R con salida a un archivo propio e imprime la línea que calza.
sonda() { # <rotulo> <script> [args]
  r0=$1; shift; s=$(mktemp "$T/sonda.XXXXXX"); Rscript "$@" > "$s" 2>&1; r=$?
  [ $r -eq 0 ] || tr -d '\r' < "$s" | grep -v '[\\/]' | tail -5
  ultima "$s" "^$r0" || echo "$r0: sin resultado"; return $r
}

case "$paso" in
premisas)
  n=0; ok() { if [ "$2" = "$3" ]; then n=$((n+1)); else echo "no calza: $1 ($2, se esperaba $3)"; fi; }
  ok "rama" "$(git rev-parse --abbrev-ref HEAD)" main
  ok "rutas de las tareas que cambiaron desde la partida" "$( { rutas T1; rutas T2; rutas T3; } | xargs git diff --name-only $PARTIDA -- | wc -l | tr -d ' ')" 0
  ok "archivo comun en slep_categoria_desempeno y en slep_idps" "$(md5 "../slep_categoria_desempeno/$POST") $(md5 "../slep_idps/$POST")" "51d5af3c958762831a74cd84c10af6bc 51d5af3c958762831a74cd84c10af6bc"
  ok "anexos" "$(tr -d '\r' < $A/50_md5_anexos.txt | while read -r m f; do [ "$(tr -d '\r' < "$A/$f" | md5sum | cut -c1-32)" = "$m" ] && echo x; done | wc -l | tr -d ' ')" "$(wc -l < $A/50_md5_anexos.txt | tr -d ' ')"
  ok "parches" "$(for t in T1 T2 T3; do git apply --check "$A/50_${t}_parche.txt" 2>/dev/null && echo x; done | wc -l | tr -d ' ')" 3
  echo "PREMISAS: $n DE 5"; [ $n -eq 5 ] ;;
entorno)
  Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/sonda_entorno.R" --variables=HERRAMIENTAS_DEV_PATH,CLAUDE_CODE_EFFORT_LEVEL,CLAUDE_CODE_SUBAGENT_MODEL --esperado=$A/50_0_entorno_esperado.txt > "$T/entorno.txt" 2>/dev/null
  tr -d '\r' < "$T/entorno.txt" | grep '^difiere'; ultima "$T/entorno.txt" '^comparadas' ;;
construir)
  Rscript 00_build.R > "$T/build.txt" 2>&1; r=$?
  [ $r -eq 0 ] || tr -d '\r' < "$T/build.txt" | tail -8
  echo "BUILD: rc $r"; exit $r ;;
guardar)
  [ -d "$T/antes" ] && { echo "GUARDADAS: ya estaban"; exit 1; }
  git diff --quiet $PARTIDA -- 10_utils 30_procesamiento 00_build.R || { echo "GUARDADAS: 0, el codigo ya cambio"; exit 1; }
  S="comunas_chile establecimientos_chile simce_comunal simce_rbd slep_cc_establecimientos sleps_chile"
  set -- $(for s in $S; do echo "40_salidas/intermedios/$s.parquet"; done) 40_salidas/motor_comparacion.html 40_salidas/trayectorias_traspasos.html
  for f in "$@"; do [ -s "$f" ] || { echo "GUARDADAS: 0, falta $f"; exit 1; }; done
  mkdir -p "$T/antes.parcial" && cp "$@" "$T/antes.parcial/" && mv "$T/antes.parcial" "$T/antes" || { echo "GUARDADAS: 0, fallo la copia"; exit 1; }
  echo "GUARDADAS: $(ls "$T/antes" | wc -l | tr -d ' ')" ;;
huella) sonda HUELLA $A/50_huella.R ;;
cambios) sonda CAMBIOS $A/50_sonda_cambios.R "$T/antes" "$@" ;;
vista) echo "VISTA: $(md5 40_salidas/trayectorias_traspasos.html)" ;;
aplicar)
  [ -f "$A/50_${1:-x}_parche.txt" ] || uso
  git diff --cached --quiet || { echo "APLICADO: no, hay algo en staging"; exit 1; }
  git apply --index "$A/50_$1_parche.txt" || { echo "APLICADO: no"; exit 1; }
  echo "APLICADO: $1, $(git diff --cached --name-only --no-renames | wc -l | tr -d ' ') archivos" ;;
deshacer)
  [ "${1:-}" = T1 ] || uso
  rutas T1 | sort > "$T/rutas_t1.txt"
  ajenas=$( { git diff --name-only --no-renames HEAD; git ls-files --others --exclude-standard; } | sort -u | grep -v "^${A%/anexos}/" | comm -23 - "$T/rutas_t1.txt")
  [ -z "$ajenas" ] || { echo "$ajenas"; echo "DESHECHO: no, hay cambios en rutas que no son de T1"; exit 1; }
  xargs git update-index --add --remove -- < "$T/rutas_t1.txt" || { echo "DESHECHO: no"; exit 1; }
  p=$(mktemp "$T/T1_intento.XXXXXX"); xargs git diff --cached --binary --no-renames HEAD -- < "$T/rutas_t1.txt" > "$p"
  [ -s "$p" ] || { echo "DESHECHO: no habia nada de T1"; exit 1; }
  git apply --index -R "$p" && echo "DESHECHO: T1" ;;
blobs)
  [ -f "$A/50_${1:-x}_blobs.txt" ] || uso
  n=0; t=0; while read -r h f; do t=$((t+1)); if [ "$(git rev-parse ":$f" 2>/dev/null)" = "$h" ] && git diff --quiet -- "$f"; then n=$((n+1)); else echo "distinto: $f"; fi; done < <(tr -d '\r' < "$A/50_$1_blobs.txt")
  echo "BLOBS: $n DE $t"; [ $n -eq $t ] ;;
casos)
  printf 'source(here::here("10_utils", "10_configuracion.R"))\nsource(here::here("10_utils", "10_postergaciones.R"))\n.tests_postergaciones()\n' > "$T/casos.R"
  Rscript "$T/casos.R" > "$T/casos.txt" 2>&1; r=$?
  [ $r -eq 0 ] || tr -d '\r' < "$T/casos.txt" | tail -3
  n=$(tr -d '\r' < "$T/casos.txt" | sed -nE 's/^OK: ([0-9]+) casos de .tests_postergaciones.*/\1/p'); echo "CASOS: ${n:-0}, rc $r"; exit $r ;;
baterias)
  Rscript 30_procesamiento/33_verificar_motor.R > "$T/motor.txt" 2>&1 & pa=$!
  Rscript 30_procesamiento/36_verificar_trayectorias.R > "$T/vista.txt" 2>&1; b=$?
  wait $pa; a=$?
  for f in motor vista; do tr -d '\r' < "$T/$f.txt" | grep -E '^[A-Z0-9a-z]+ +FALLA' | cut -c1-300; done
  x() { ultima "$T/$1.txt" '^Resultado:' | sed -nE 's/^Resultado: ([0-9]+) pruebas, ([0-9]+) pasan.*/\2 DE \1/p'; }
  echo "BATERIAS: motor $(x motor), vista $(x vista)"; [ $a -eq 0 ] && [ $b -eq 0 ] ;;
motor_de_antes)
  Rscript 30_procesamiento/33_verificar_motor.R "$T/antes/motor_comparacion.html" > "$T/motor_antes.txt" 2>&1
  echo "MOTOR DE ANTES: fallan $(tr -d '\r' < "$T/motor_antes.txt" | grep -oE '^[A-Z0-9]+ +FALLA' | cut -d' ' -f1 | paste -sd, -)" ;;
candado)
  case "${1:-}" in
  1) echo "CANDADO 1: $( { git diff --name-only $PARTIDA -- docs renv.lock 40_salidas; git ls-files --others --exclude-standard -- docs 40_salidas; } | wc -l | tr -d ' ') rutas cambiadas, commits publicados $(git rev-list --count $PARTIDA..origin/main)" ;;
  2) echo "CANDADO 2: planilla $([ "$(md5 $PLANILLA)" = 52602cd9bc9b5acddeffe8c02589e6f7 ] && echo intacta || echo distinta), archivo comun $([ "$(md5 $POST)" = 51d5af3c958762831a74cd84c10af6bc ] && echo intacto || echo distinto)" ;;
  3) bash "$0" cambios | tail -1 | sed -E 's/^CAMBIOS: intermedios ([^|]*) \| motor ([^|]*) \| resto igual ([^ ]*) .*/CANDADO 3: \1; \2; resto igual \3/' ;;
  *) uso ;;
  esac ;;
*) uso ;;
esac
