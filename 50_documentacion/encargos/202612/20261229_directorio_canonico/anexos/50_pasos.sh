#!/usr/bin/env bash
# Pasos mecánicos del encargo 20261229_directorio_canonico (D39-1).
# Uso, desde la raíz del repositorio: bash <esta ruta> PASO [...]
#   iniciar                  crea la carpeta de trabajo, o retoma la que haya
#   premisas                 rama, rutas del encargo sin cambios, lector del kit, anexos y parches
#   entorno                  sonda de entorno del kit contra lo esperado
#   directorio [--plantar]   csv local contra el parquet de _canonico (solo conteos)
#   construir                corre 00_build.R
#   guardar                  guarda las ocho salidas de antes del cambio
#   comparar [--plantar]     las ocho salidas contra las guardadas
#   aplicar T1|T2            aplica el parche de la tarea y lo deja en staging
#   blobs T1|T2              lo que está en staging o en HEAD, contra lo que probó el redactor
#   referencias [--plantar]  citas del csv que quedan en el código
#   baterias                 las dos baterías de verificación
#   deshacer T1              retira de staging y del disco el parche de T1, si nadie lo tocó
#   ensayo_push              git push --dry-run a main
#   candado 1|2|3|4          los candados
# Cada paso imprime una línea final sin tildes, que es la que se compara; el detalle
# queda en la carpeta de trabajo. No borra nada y no descarga nada.
# Los scripts del proyecto corren con su .Rprofile (renv); los del kit, sin él.
# Códigos: 0; 1, algo no calza; 2, uso o entorno.
set -u
RAIZ=$(git rev-parse --show-toplevel 2>/dev/null) || { echo "esto no es un repositorio" >&2; exit 2; }
cd "$RAIZ" || exit 2
A=50_documentacion/encargos/202612/20261229_directorio_canonico/anexos
PARTIDA=61e0573
ENV="${TMPDIR:-/tmp}/directorio_canonico.env"
CSV=20_insumos/auxiliares/directorio_oficial_ee.csv
paso=${1:-}; [ $# -gt 0 ] && shift
uso() { sed -n '2,23p' "$0" >&2; exit 2; }
md5() { md5sum "$1" 2>/dev/null | cut -c1-32; }
# La última línea que calza; falla si no hay ninguna.
ultima() { tr -d '\r' < "$1" | grep "$2" | tail -1 | grep .; }

if [ "$paso" = iniciar ]; then
  if [ -f "$ENV" ] && . "$ENV" && [ -d "$T" ]; then echo "RETOMADA"; exit 0; fi
  T=$(mktemp -d "${TMPDIR:-/tmp}/directorio.XXXXXX") || exit 2
  printf "export T='%s'\n" "$T" > "$ENV"; echo "CREADA"; exit 0
fi
[ -f "$ENV" ] || { echo "falta el paso iniciar" >&2; exit 2; }
. "$ENV"
[ -d "$T" ] || { echo "la carpeta de trabajo ya no existe: borra $ENV y repite iniciar" >&2; exit 2; }
# Rutas de una tarea, sacadas de su lista de blobs.
rutas() { tr -d '\r' < "$A/50_$1_blobs.txt" | cut -d' ' -f2; }

case "$paso" in
premisas)
  n=0; ok() { if [ "$2" = "$3" ]; then n=$((n+1)); else echo "no calza: $1 ($2, se esperaba $3)"; fi; }
  ok "rama" "$(git rev-parse --abbrev-ref HEAD)" main
  ok "rutas de las tareas que cambiaron desde la partida" "$( { rutas T1; rutas T2; } | xargs git diff --name-only $PARTIDA -- | wc -l | tr -d ' ')" 0
  ok "lector del kit" "$(git hash-object "$HERRAMIENTAS_DEV_PATH/compartido/datos/10_leer_canonico.R")" "$(tr -d '\r' < $A/50_T1_blobs.txt | grep 10_leer_canonico.R | cut -d' ' -f1)"
  ok "anexos" "$(tr -d '\r' < $A/50_md5_anexos.txt | while read -r m f; do [ "$(tr -d '\r' < "$A/$f" | md5sum | cut -c1-32)" = "$m" ] && echo x; done | wc -l | tr -d ' ')" "$(wc -l < $A/50_md5_anexos.txt | tr -d ' ')"
  ok "parches" "$(for t in T1 T2; do git apply --check "$A/50_${t}_parche.txt" 2>/dev/null && echo x; done | wc -l | tr -d ' ')" 2
  echo "PREMISAS: $n DE 5"; [ $n -eq 5 ] ;;
entorno)
  Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/sonda_entorno.R" --variables=HERRAMIENTAS_DEV_PATH,CLAUDE_CODE_EFFORT_LEVEL,CLAUDE_CODE_SUBAGENT_MODEL --esperado=$A/50_0_entorno_esperado.txt > "$T/entorno.txt" 2>/dev/null
  tr -d '\r' < "$T/entorno.txt" | grep '^difiere'; ultima "$T/entorno.txt" '^comparadas' ;;
directorio)
  s=$(mktemp "$T/directorio.XXXXXX"); Rscript $A/50_sonda_directorio.R "$@" > "$s" 2>&1; r=$?
  [ $r -eq 0 ] || tr -d '\r' < "$s" | grep -v '[\\/]' | tail -6
  ultima "$s" '^DIRECTORIO' || echo "DIRECTORIO: sin resultado"; exit $r ;;
construir)
  Rscript 00_build.R > "$T/build.txt" 2>&1; r=$?
  [ $r -eq 0 ] || tr -d '\r' < "$T/build.txt" | tail -8
  echo "BUILD: rc $r"; exit $r ;;
guardar)
  [ -d "$T/antes" ] && { echo "GUARDADAS: ya estaban"; exit 1; }
  git diff --quiet $PARTIDA -- 10_utils 30_procesamiento 00_build.R || { echo "GUARDADAS: 0, el codigo ya cambio"; exit 1; }
  mkdir "$T/antes" && cp 40_salidas/intermedios/*.parquet 40_salidas/motor_comparacion.html 40_salidas/trayectorias_traspasos.html "$T/antes/"
  echo "GUARDADAS: $(ls "$T/antes" | wc -l | tr -d ' ')" ;;
comparar)
  s=$(mktemp "$T/comparar.XXXXXX"); Rscript $A/50_sonda_salidas.R "$T/antes" "$@" > "$s" 2>&1; r=$?
  tr -d '\r' < "$s" | grep -E '^(distinta|motor)'
  ultima "$s" '^SALIDAS' || { tr -d '\r' < "$s" | grep -v '[\\/]' | tail -4; echo "SALIDAS: sin resultado"; }; exit $r ;;
aplicar)
  [ -f "$A/50_${1:-x}_parche.txt" ] || uso
  git diff --cached --quiet || { echo "APLICADO: no, hay algo en staging"; exit 1; }
  git apply --index "$A/50_$1_parche.txt" || { echo "APLICADO: no"; exit 1; }
  echo "APLICADO: $1, $(git diff --cached --name-only --no-renames | wc -l | tr -d ' ') archivos" ;;
blobs)
  [ -f "$A/50_${1:-x}_blobs.txt" ] || uso
  n=0; t=0; while read -r h f; do t=$((t+1)); if [ "$(git rev-parse ":$f" 2>/dev/null)" = "$h" ] && git diff --quiet -- "$f"; then n=$((n+1)); else echo "distinto: $f"; fi; done < <(tr -d '\r' < "$A/50_$1_blobs.txt")
  echo "BLOBS: $n DE $t"; [ $n -eq $t ] ;;
referencias)
  p=directorio_oficial_ee; [ "${1:-}" = --plantar ] && p=leer_directorio
  echo "REFERENCIAS: $(git grep -l "$p" -- 00_build.R 10_utils 30_procesamiento | wc -l | tr -d ' ')" ;;
baterias)
  Rscript 30_procesamiento/33_verificar_motor.R > "$T/motor.txt" 2>&1; a=$?
  Rscript 30_procesamiento/36_verificar_trayectorias.R > "$T/vista.txt" 2>&1; b=$?
  for f in motor vista; do tr -d '\r' < "$T/$f.txt" | grep 'FALLA' | head -5; done
  x() { ultima "$T/$1.txt" '^Resultado:' | sed -nE 's/^Resultado: ([0-9]+) pruebas, ([0-9]+) pasan.*/\2 DE \1/p'; }
  echo "BATERIAS: motor $(x motor), vista $(x vista)"; [ $a -eq 0 ] && [ $b -eq 0 ] ;;
deshacer)
  [ "${1:-}" = T1 ] || uso
  bash "$0" blobs T1 > /dev/null && [ "$(git diff --cached --name-only | sort)" = "$(rutas T1 | sort)" ] || { echo "DESHECHO: no, lo que hay no es solo el parche"; exit 1; }
  git apply --index -R "$A/50_T1_parche.txt" && echo "DESHECHO: T1" ;;
ensayo_push)
  git push --dry-run origin HEAD > "$T/push.txt" 2>&1; r=$?; [ $r -eq 0 ] || tail -8 "$T/push.txt"; echo "PUSH: rc $r"; exit $r ;;
candado)
  case "${1:-}" in
  1) echo "CANDADO 1: $( { git diff --name-only $PARTIDA -- docs 20_insumos 40_salidas renv.lock .gitignore; git ls-files --others --exclude-standard -- docs 20_insumos 40_salidas; } | wc -l | tr -d ' ') rutas cambiadas" ;;
  2) bash "$0" comparar | tail -1 | sed 's/^SALIDAS/CANDADO 2/' ;;
  3) c=$(git grep -n -i -E 'mrun|rut_sostenedor' -- 00_build.R 10_utils 30_procesamiento | wc -l | tr -d ' ')
     p=$(git grep -n -i -E 'mrun|rut_sostenedor' -- 50_documentacion/activa/gobernanza_datos.md | wc -l | tr -d ' ')
     echo "CANDADO 3: $c lecturas del dato personal, control $([ "$p" -gt 0 ] && echo si || echo no)" ;;
  4) echo "CANDADO 4: csv $([ "$(md5 $CSV)" = 80be2b37bf1879dd47875422641bd297 ] && echo intacto || echo distinto), $(git ls-files -- $CSV | wc -l | tr -d ' ') versionados" ;;
  *) uso ;;
  esac ;;
*) uso ;;
esac
