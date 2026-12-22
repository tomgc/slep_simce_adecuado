#!/bin/bash
# 50_sonda_partida.sh: estado de partida del repositorio en FASE 0, antes del
# commit docs(encargo). Escribe anexos/50_0_base.txt (el commit que se
# documenta), <TMP>/origin.txt y <TMP>/ajeno.txt. No imprime rutas absolutas
# ni valores de identidad.
set -u
export PATH="/usr/bin:$PATH"
EXP=50_documentacion/encargos/202612/20261222_documentacion_g2_v1
AJ=50_documentacion/activa/50_triaje_auditorias.md
T="${TMPDIR:-/tmp}/ssa_g2_v1"
B="$EXP/anexos/50_0_base.txt"
G=50_documentacion/encargos/202612/20261222_documentacion_g1_v1
CG="${G1_COMMIT:-a0403e7}"
D1=50_documentacion/activa/documentacion_tecnica_v1.md
D2=50_documentacion/activa/guia_uso_v1.md
APR="$G/50_evaluacion.md $G/anexos/50_t2_libro_decisiones.md $G/anexos/50_t4_esquema_tecnico.md $G/anexos/50_t4_esquema_guia.md"
if [ ! -e "$B" ]; then git rev-parse HEAD > "$B"; fi
git rev-parse origin/main > "$T/origin.txt"
if git merge-base --is-ancestor "$CG" HEAD 2>/dev/null; then e=si; else e=no; fi
echo "g1_en_la_historia: $e"
echo "cambios_desde_g1: $(git diff --name-only "$CG..HEAD" 2>/dev/null | wc -l | tr -d ' ')"
echo "detras_de_origin: $(git rev-list --count HEAD..origin/main 2>/dev/null)"
echo "rama: $(git symbolic-ref --short HEAD 2>/dev/null)"
echo "stash: $(git stash list | wc -l | tr -d ' ')"
echo "staging: $(git diff --cached --name-only | wc -l | tr -d ' ')"
echo "arbol_ajeno: $(git status --porcelain --untracked-files=all | tr -d '"' | cut -c4- | grep -v -e "^$EXP/" -e "^$AJ\$" | grep -vxF -e "${APR// /$'\n'}" | wc -l | tr -d ' ')"
if git ls-files --error-unmatch "$AJ" >/dev/null 2>&1; then e=versionado; elif [ -e "$AJ" ]; then e=sin_versionar; else e=ausente; fi
echo "triaje: $e"
if [ -e "$AJ" ]; then md5sum "$AJ" | cut -c1-32 > "$T/ajeno.txt"; else echo ausente > "$T/ajeno.txt"; fi
if [ -n "$(git config --get user.name)" ] && [ -n "$(git config --get user.email)" ]; then d=definida; else d=falta; fi
echo "identidad_git: $d, con herramienta $(printf '%s\n%s\n' "$(git config --get user.name)" "$(git config --get user.email)" | grep -ciE 'anthropic|claude')"
n=0; for f in "$D1" "$D2"; do [ -e "$f" ] && n=$((n + 1)); done
echo "documentos_previos: $n"
echo "datos_versionados: $(git ls-files | grep -cE '\.(csv|xlsx|parquet|rds|sqlite|db|feather)$')"
