#!/bin/bash
# 50_rederivar.sh: re-deriva, sin 50_sonda_g1.R ni la utilidad, las cifras de
# las tareas (FASE R, paso 2). Una línea por cifra. Solo lee.
set -u
export PATH="/usr/bin:$PATH"
EXP=50_documentacion/encargos/202612/20261222_documentacion_g1_v1
A="$EXP/anexos"
D=50_documentacion/activa/decisiones
B=50_documentacion/activa/backlog_acumulativo.md
b="$(cat "$A/50_0_base.txt")"
echo "versionados: $(git ls-tree -r --full-tree "$b" | wc -l | tr -d ' ')"
echo "suma_inventario: $(tr -d '\r' < "$A/50_t1_inventario_fuentes.md" | awk -F'|' '/^## /{ s = ($0 ~ /Inventario/) } s && /^\|/ && $3 ~ /^ *[0-9]+ *$/ { n += $3 } END { print n + 0 }')"
echo "ids_registrados: $(MSYS_NO_PATHCONV=1 git grep -hE '^#{2,6} .*D[0-9]+-[0-9]+|^\| *D[0-9]+-[0-9]+ *\||\*\*ID:\*\*|^\*\*[^*]*\(D[0-9]+-[0-9]+\)\.\*\*' "$b" -- "$D" | wc -l | tr -d ' ')"
echo "filas_del_libro: $(tr -d '\r' < "$A/50_t2_libro_decisiones.md" | awk '/^## /{ s = ($0 ~ /Libro/) } s && /^\|/ { n++ } END { print n - 2 }')"
echo "archivos_del_libro: $(tr -d '\r' < "$A/50_t2_libro_decisiones.md" | awk -F'|' '/^## /{ s = ($0 ~ /Libro/) } s && /^\|/ { gsub(/[ `]/, "", $3); print $3 }' | grep '[.]md$' | sort -u | wc -l | tr -d ' ')"
echo "cambios_del_backlog: $(tr -d '\r' < "$B" | awk -F'|' '/^## /{ s = ($0 ~ /por sesi/) } s && /^\|/ && $2 !~ /Total/ && $4 ~ /^ *[0-9]+ *$/ { n += $4 } END { print n + 0 }')"
echo "entradas_del_backlog: $(tr -d '\r' < "$B" | grep -cE '^[0-9]+[.] ')"
echo "sesiones_por_traspaso: $(git ls-tree -r --name-only "$b" -- 50_documentacion/traspasos | grep -cE 'traspaso_cierre_v[0-9]+[.]md$')"
echo "seleccionadas_libro_y_tecnico: $(tr -d '\r' < "$A/50_t2_libro_decisiones.md" | awk -F'|' '/^## /{ s = ($0 ~ /Libro/) } s && /^\|/ && $12 ~ /^ *s/ && $12 !~ /selecc/ { n++ } END { print n + 0 }') $(tr -d '\r' < "$A/50_t4_esquema_tecnico.md" | awk '/^## /{ s = ($0 ~ /Decisiones metodol/) } s && /^\|/ { n++ } END { print n - 2 }')"
