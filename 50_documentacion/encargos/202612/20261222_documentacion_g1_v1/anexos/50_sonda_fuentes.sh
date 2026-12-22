#!/bin/bash
# 50_sonda_fuentes.sh: fuentes de primer nivel que el perfil de encargo
# exige medir (premisas 1, 4 y 5), sobre lo versionado. Solo lee.
set -u
export PATH="/usr/bin:$PATH"
D=50_documentacion
uno() { if [ "$(git ls-files -- "$1" | wc -l | tr -d ' ')" = 1 ] && [ -s "$1" ]; then echo "$2: si"; else echo "$2: ausente"; fi; }
n() { git ls-files -- "$1" | grep -cE "$2"; }
uno 00_run_all.R 00_run_all.R
uno 00_build.R 00_build.R
uno README.md README.md
uno "$D/activa/ESTADO.md" ESTADO.md
echo "traspasos_vigentes: $(n "$D/traspasos" "^$D/traspasos/traspaso_cierre_v[0-9]+[.]md$")"
uno "$D/activa/backlog_acumulativo.md" backlog
echo "decisiones: $(n "$D/activa/decisiones" '[.]md$')"
uno "$D/estructura/estructura_actual.md" escaner
uno "$D/activa/gobernanza_datos.md" gobernanza_datos.md
echo "maneja_sensibles: $(tr -d '\r' < "$D/activa/ESTADO.md" | sed -n 's/^maneja_sensibles: *//p')"
echo "tests: $(n tests .)"
echo "documentos_previos: $(n "$D/activa" "^$D/activa/(documentacion_tecnica|guia_uso)_v[0-9]+[.]md$")"
echo "reglas_del_proyecto: $(n "$D/activa" "50_documentacion_reglas[.]md$")"
