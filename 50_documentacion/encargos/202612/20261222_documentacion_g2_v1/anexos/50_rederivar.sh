#!/bin/bash
# 50_rederivar.sh: re-deriva, sin 50_sonda_g2.R ni la utilidad, las cifras de
# las tareas (FASE R, paso 2). Una línea por cifra. Solo lee.
set -u
export PATH="/usr/bin:$PATH"
A=50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos
G=50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos
D=50_documentacion/activa
b="$(cat "$A/50_0_base.txt")"
sin() { tr -d '\r' < "$1"; }
sec() { sin "$1" | awk -v n="$2" '/^## /{ s = (index($0, "## " n ". ") == 1) } s'; }
echo "fichas_y_fuentes: $(cat "$A"/50_t1_fichas_*.md | grep -c '^## `') $(sin "$A/50_fuentes.txt" | grep -c .)"
echo "scripts_y_fichas: $(git ls-tree -r --name-only "$b" | grep '[.]R$' | grep -cvE '^(renv/|50_documentacion/(encargos|andamios)/)') $(sec "$D/documentacion_tecnica_v1.md" 8 | grep -cE '^### .*[.]R')"
echo "decisiones_y_fichas: $(sin "$G/50_t4_esquema_tecnico.md" | awk '/^## /{ s = ($0 ~ /Decisiones metodol/) } s && /^\| *[0-9]/' | wc -l | tr -d ' ') $(sec "$D/documentacion_tecnica_v1.md" 9 | grep -cE '^### D[0-9]')"
echo "campos_no_registrados_y_preguntas: $(sec "$D/documentacion_tecnica_v1.md" 9 | grep -c '^|.*No registrado') $(sec "$D/documentacion_tecnica_v1.md" 9 | awk '/^### /{ s = ($0 ~ /Lista de vac/) } s && /^- /' | wc -l | tr -d ' ')"
echo "indice: $(sec "$D/documentacion_tecnica_v1.md" 14 | awk '/^### /{ s = ($0 ~ /14[.]2/) } s && /^\|/' | wc -l | awk '{ print $1 - 2 }')"
echo "marcas_y_filas: $(grep -oE '<!-- G-[0-9]{3} -->' "$D/guia_uso_v1.md" | sort -u | wc -l | tr -d ' ') $(grep -cE '^\| G-[0-9]{3} \|' "$A/50_t4_respaldo_guia.md")"
echo "decisiones_en_la_guia: $(sec "$D/guia_uso_v1.md" 6 | grep '^\*Detalle' | grep -oE 'D[0-9]+-[0-9]+' | sort -u | wc -l | tr -d ' ')"
echo "aprobaciones: $(grep -c '^> Aprobación del equipo: pendiente' "$D/guia_uso_v1.md")"
