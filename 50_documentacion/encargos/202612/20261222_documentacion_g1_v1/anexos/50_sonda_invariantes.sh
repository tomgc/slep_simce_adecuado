#!/bin/bash
# 50_sonda_invariantes.sh [alcance | atribucion]: los candados 1, 2, 5, 6 y 7
# del encargo (el 3 y el 4 son 50_sonda_privacidad.sh; el 8,
# 50_sonda_insumos.sh). `alcance` imprime solo el 1 y `atribucion`, solo el 5.
# Imprime conteos y estados. Solo lee.
set -u
export PATH="/usr/bin:$PATH"
EXP=50_documentacion/encargos/202612/20261222_documentacion_g1_v1
IDX=50_documentacion/encargos/50_indice_encargos.md
AJ=50_documentacion/activa/50_triaje_auditorias.md
T="${TMPDIR:-/tmp}/ssa_g1_v1"
b="$(cat "$EXP/anexos/50_0_base.txt")"
EXT='\.(csv|xlsx|parquet|rds|sqlite|db|feather)$'
P='^[[:space:]]*(co-authored-by:.*(claude|anthropic)|claude-session:|(🤖[[:space:]]*)?generated with .?claude)'
fuera() { grep -v -e "^$EXP/" -e "^$IDX\$" | wc -l | tr -d ' '; }
alcance() {
  echo "c1_commits: $(git diff --name-only "$b..HEAD" | fuera)"
  echo "c1_arbol: $(git status --porcelain --untracked-files=all | tr -d '"' | cut -c4- | grep -v "^$AJ\$" | fuera)"
  h="$(git log --diff-filter=A --format=%H -- "$EXP/50_encargo.md" | tail -n 1)"
  if [ -n "$h" ] && git diff --quiet --diff-filter=MD "$h" -- "$EXP"; then echo "c1_expediente: intacto"; else echo "c1_expediente: cambiado"; fi
  echo "c1_calibracion: $(printf 'README.md\n%s/x\n' "$EXP" | fuera)"
}
atribucion() {
  echo "c5_trailers: $(git log --format=%B "$b..HEAD" | tr -d '\r' | awk -v p="$P" 'tolower($0) ~ p' | wc -l | tr -d ' ')"
  echo "c5_identidad: $(git log --format='%ae%n%ce%n%an%n%cn' "$b..HEAD" | grep -ciE 'anthropic|claude')"
  if [ "$(git log --format=%B "$b..HEAD" | tr -d '\r' | grep -c .)" = "$(git rev-list --count "$b..HEAD")" ]; then echo "c5_una_linea: si"; else echo "c5_una_linea: no"; fi
}
case "${1:-todo}" in
  alcance) alcance; exit 0 ;;
  atribucion) atribucion; exit 0 ;;
esac
alcance
if [ "$(git ls-files | grep -cE "$EXT")" = "$(git ls-tree -r --name-only "$b" | grep -cE "$EXT")" ]; then echo "c2_datos: igual"; else echo "c2_datos: distinto"; fi
echo "c2_calibracion: $(printf 'x/plantado.csv\n' | grep -cE "$EXT")"
atribucion
if [ "$(git rev-parse origin/main)" = "$b" ]; then echo "c6_origin_main: igual"; else echo "c6_origin_main: distinto"; fi
if [ -n "$(git ls-tree -r --name-only "$b" -- "$AJ")" ]; then echo "c7_triaje: igual"
elif [ "$(if [ -e "$AJ" ]; then md5sum "$AJ" | cut -c1-32; else echo ausente; fi)" = "$(cat "$T/ajeno.txt")" ]; then echo "c7_triaje: igual"
else echo "c7_triaje: distinto"; fi
exit 0
