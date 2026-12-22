#!/bin/bash
# 50_medir.sh '<esperado>' '<comando>': réplica en bash del modo medir de
# medir.R del kit (en Windows, Rscript corta un argumento con una barra
# vertical). Es la de los encargos de sistema_documentacion_proyectos.
# Escribe en el log `medir:` y `esperado:` antes de correr el comando; lo
# corre con el bash de la shell y escribe `obtenido:` con su salida: sin
# retornos de carro, sin líneas vacías finales, con las rutas de la estación
# reemplazadas por <TMP>, <tmpdir>, `.`, <SISTEMA>, <KIT> y <home>, y sus
# líneas unidas por « / ». Una salida de más de 20 líneas o 2000 caracteres
# va completa a anexos/50_medir_NNN.txt. A la terminal (nunca al log): rc,
# coincide y la línea obtenido. Devuelve el código del comando (124 si se
# agotó el tiempo).
set -u
export PATH="/usr/bin:$PATH"
EXP=50_documentacion/encargos/202612/20261222_documentacion_g2_v1
LOG="$EXP/50_log.md"
T="${TMPDIR:-/tmp}/ssa_g2_v1"
S="${SISTEMA_DOC:-/c/GitHub/sistema_documentacion_proyectos}"
e="${1?uso: esperado comando}"
c="${2?uso: esperado comando}"
[ -f "$LOG" ] || { echo "sin log"; exit 2; }
[ -d "$T" ] || { echo "sin <TMP>"; exit 2; }
case "$e$c" in *$'\n'*|*$'\r'*) echo "esperado y comando van en una sola línea"; exit 2 ;; esac
agregar() {
  if [ -s "$LOG" ] && [ "$(tail -c 1 "$LOG" | wc -l | tr -d ' ')" = 0 ]; then printf '\n' >> "$LOG"; fi
  printf '%s\n' "$@" >> "$LOG"
}
pares() {
  for v in "$T|<TMP>" "${TMPDIR:-/tmp}|<tmpdir>" "$(pwd -P)|." "$S|<SISTEMA>" "${HERRAMIENTAS_DEV_PATH:-}|<KIT>" "${HOME:-}|<home>"; do
    r="${v%|*}"; k="${v##*|}"
    [ -n "$r" ] && [ "$r" != / ] || continue
    printf '%s\t%s\n' "$r" "$k"
    if command -v cygpath >/dev/null 2>&1; then
      printf '%s\t%s\n' "$(cygpath -u "$r")" "$k" "$(cygpath -m "$r")" "$k" "$(cygpath -w "$r")" "$k"
    fi
  done
}
agregar "medir: \`$c\`" "esperado: $e"
timeout 500 bash -c "$c" > "$T/medir_salida.txt" 2>&1
rc=$?
pares | awk -F'\t' '{ print length($1) "\t" $0 }' | sort -t "$(printf '\t')" -k1,1nr | cut -f2- > "$T/medir_pares.txt"
tr -d '\r' < "$T/medir_salida.txt" | awk -F'\t' '
  NR == FNR { n++; r[n] = $1; k[n] = $2; next }
  { for (i = 1; i <= n; i++) while ((p = index($0, r[i])) > 0) $0 = substr($0, 1, p - 1) k[i] substr($0, p + length(r[i])); l[++m] = $0 }
  END { while (m > 0 && l[m] ~ /^[[:space:]]*$/) m--; for (i = 1; i <= m; i++) print l[i] }' "$T/medir_pares.txt" - > "$T/medir_limpia.txt"
nl="$(wc -l < "$T/medir_limpia.txt" | tr -d ' ')"
unido="$(awk 'NR > 1 { printf " / " } { printf "%s", $0 }' "$T/medir_limpia.txt")"
if [ "$rc" = 124 ]; then unido="${unido:+$unido / }no_medible (tiempo agotado: 500 s)"; fi
if [ "$nl" -gt 20 ] || [ "${#unido}" -gt 2000 ]; then
  n=1
  while [ -e "$(printf '%s/anexos/50_medir_%03d.txt' "$EXP" "$n")" ]; do n=$((n + 1)); done
  A="$(printf '%s/anexos/50_medir_%03d.txt' "$EXP" "$n")"
  cp "$T/medir_limpia.txt" "$A"
  unido="$(head -n 1 "$A") / ($nl líneas; md5 $(md5sum "$A" | cut -d ' ' -f 1); completo en $A)"
fi
agregar "obtenido: $unido"
echo "rc $rc"
if [ "$unido" = "$e" ]; then echo "coincide: si"; else echo "coincide: no"; fi
echo "obtenido: $unido"
exit "$rc"
