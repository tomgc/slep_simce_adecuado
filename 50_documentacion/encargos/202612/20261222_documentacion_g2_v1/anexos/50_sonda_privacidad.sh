#!/bin/bash
# 50_sonda_privacidad.sh <ruta>...: cuenta las líneas de las rutas dadas
# (archivos o carpetas) que calzan con cada patrón de privacidad o de
# atribución, sin imprimir lo que calzó, y calibra los patrones fijos con un
# caso plantado cada uno. Un valor de la estación que falta sale no_medible.
set -u
export PATH="/usr/bin:$PATH"
[ "$#" -gt 0 ] || { echo "uso: una o más rutas"; exit 2; }
P_RUTA='/(U[s]ers|var/folders|private)/|[A-Za-z]:[\\/]+[Uu][s]ers|[Aa]pp[Dd]ata|One[D]rive'
P_RUT='[0-9]{1,2}\.?[0-9]{3}\.?[0-9]{3}-[0-9kK]'
P_CORREO='[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}'
P_RBD='(^|[^A-Za-z_])[Rr][Bb][Dd][^A-Za-z0-9(,]{0,3}[0-9]{2,5}([^0-9.]|$)'
P_ATR='^[[:space:]]*(co-authored-by:.*(claude|anthropic)|claude-session:|(🤖[[:space:]]*)?generated with .?claude)'
contenido() { find "$@" -type f -exec cat {} + 2>/dev/null; }
formas() { [ -n "$1" ] || return 0; printf '%s\n' "$1"; if command -v cygpath >/dev/null 2>&1; then cygpath -u "$1"; cygpath -m "$1"; cygpath -w "$1"; fi; }
cuentas() { u="$(id -un 2>/dev/null)"; printf '%s\n' "${u##*+}" "${USERNAME:-}" "$(basename "${HOME:-}")" | grep -v '^$' | sort -u; }
lista() { o="$1"; shift; n=0; m=0; while IFS= read -r v; do [ -n "$v" ] || continue; m=1; n=$((n + $(contenido "$@" | grep -c"$o" -- "$v"))); done; if [ "$m" = 1 ]; then echo "$n"; else echo no_medible; fi; }
palabra() { if [ -z "$1" ]; then echo no_medible; else contenido "${@:2}" | grep -ciwF -- "$1"; fi; }
# Nombres de personas: los autores de git y el titular de la línea de derechos
# de 00_build.R, entero y como nombre y primer apellido (penúltima palabra).
personas() {
  git log --format=%an | grep -v '\[bot\]'
  sed -n 's/^# Copyright *//p' 00_build.R | tr -d '\r' | sed -e 's/^[0-9 (cC)-]*//' -e 's/ *—.*$//' | awk 'NF { print; if (NF >= 3) print $1, $(NF - 1); if (NF >= 4) print $2, $(NF - 1) }'
}
# Cómo recuperar de la historia el directorio con datos personales.
P_REC="$(printf '%s%s' 61c 3b9b)|git show [0-9a-f]{7,40}:"
k=0
[ "$(printf '/%s/x\n' Users | grep -cE "$P_RUTA")" = 1 ] && k=$((k+1))
[ "$(printf 'x/%s%s - y\n' One Drive | grep -cE "$P_RUTA")" = 1 ] && k=$((k+1))
[ "$(printf '%s.%s.%s-%s\n' 12 345 678 9 | grep -cE "$P_RUT")" = 1 ] && k=$((k+1))
[ "$(printf '%s@%s.cl\n' x y | grep -cE "$P_CORREO")" = 1 ] && k=$((k+1))
[ "$(printf 'el RBD %s\n' 9999 | grep -cE "$P_RBD")" = 1 ] && k=$((k+1))
[ "$(printf 'Co-Authored-By: %s <x>\n' Claude | awk -v p="$P_ATR" 'tolower($0) ~ p' | wc -l | tr -d ' ')" = 1 ] && k=$((k+1))
echo "calibraciones: $k de 6"
echo "ruta_sistema: $(contenido "$@" | grep -cE "$P_RUTA")"
echo "rut: $(contenido "$@" | grep -cE "$P_RUT")"
echo "correo: $(contenido "$@" | grep -cE "$P_CORREO")"
echo "rbd: $(contenido "$@" | grep -cE "$P_RBD")"
echo "persona: $(personas | sort -u | lista iF "$@")"
echo "recuperacion: $(contenido "$@" | grep -cE "$P_REC")"
echo "home: $(formas "${HOME:-}" | sort -u | lista F "$@")"
echo "kit: $(formas "${HERRAMIENTAS_DEV_PATH:-}" | sort -u | lista F "$@")"
echo "equipo: $(palabra "$(uname -n 2>/dev/null)" "$@")"
echo "cuenta: $(cuentas | lista iwF "$@")"
echo "alias: $(palabra "$(git config --global --get slep.estacion 2>/dev/null)" "$@")"
echo "atribucion: $(contenido "$@" | tr -d '\r' | awk -v p="$P_ATR" 'tolower($0) ~ p' | wc -l | tr -d ' ')"
