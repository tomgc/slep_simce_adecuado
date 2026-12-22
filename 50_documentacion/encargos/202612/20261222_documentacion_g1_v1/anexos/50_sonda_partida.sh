#!/bin/bash
# 50_sonda_partida.sh: estado de partida del repositorio en FASE 0, antes del
# commit docs(encargo). Escribe anexos/50_0_base.txt (el commit base del
# inventario) y <TMP>/ajeno.txt. No imprime rutas absolutas ni valores de
# identidad.
set -u
export PATH="/usr/bin:$PATH"
EXP=50_documentacion/encargos/202612/20261222_documentacion_g1_v1
AJ=50_documentacion/activa/50_triaje_auditorias.md
T="${TMPDIR:-/tmp}/ssa_g1_v1"
B="$EXP/anexos/50_0_base.txt"
if [ ! -e "$B" ]; then git rev-parse HEAD > "$B"; fi
echo "base: $(git rev-parse --short "$(cat "$B")")"
echo "origin_main: $(git rev-parse --short origin/main 2>/dev/null)"
echo "rama: $(git symbolic-ref --short HEAD 2>/dev/null)"
echo "divergencia: $(git rev-list --left-right --count 'origin/main...HEAD' 2>/dev/null | tr '\t' ' ')"
echo "stash: $(git stash list | wc -l | tr -d ' ')"
echo "staging: $(git diff --cached --name-only | wc -l | tr -d ' ')"
echo "arbol_ajeno: $(git status --porcelain --untracked-files=all | tr -d '"' | cut -c4- | grep -v -e "^$EXP/" -e "^$AJ\$" | wc -l | tr -d ' ')"
if git ls-files --error-unmatch "$AJ" >/dev/null 2>&1; then e=versionado; elif [ -e "$AJ" ]; then e=sin_versionar; else e=ausente; fi
echo "triaje: $e"
if [ -e "$AJ" ]; then md5sum "$AJ" | cut -c1-32 > "$T/ajeno.txt"; else echo ausente > "$T/ajeno.txt"; fi
if [ -n "$(git config --get user.name)" ] && [ -n "$(git config --get user.email)" ]; then d=definida; else d=falta; fi
echo "identidad_git: $d, con herramienta $(printf '%s\n%s\n' "$(git config --get user.name)" "$(git config --get user.email)" | grep -ciE 'anthropic|claude')"
echo "datos_versionados: $(git ls-files | grep -cE '\.(csv|xlsx|parquet|rds|sqlite|db|feather)$')"
