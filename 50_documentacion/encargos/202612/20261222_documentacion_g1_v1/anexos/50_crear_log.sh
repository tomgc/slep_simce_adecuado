#!/bin/bash
# 50_crear_log.sh: crea el log del encargo desde anexos/50_log_plantilla.md,
# con la fecha de inicio (date -Iseconds, hora local) y el nombre del
# repositorio. No pisa un log existente.
set -u
export PATH="/usr/bin:$PATH"
EXP=50_documentacion/encargos/202612/20261222_documentacion_g1_v1
L="$EXP/50_log.md"
if [ -e "$L" ]; then echo "log: ya existe"; exit 1; fi
I="$(date -Iseconds)"
R="$(basename "$(git remote get-url origin)" .git)"
I="$I" R="$R" awk 'function rep(s, a, b,   p) { while ((p = index(s, a)) > 0) s = substr(s, 1, p - 1) b substr(s, p + length(a)); return s }
  { print rep(rep($0, "<INICIO>", ENVIRON["I"]), "<REPO>", ENVIRON["R"]) }' "$EXP/anexos/50_log_plantilla.md" > "$L"
if [ ! -s "$L" ]; then echo "log: falla"; exit 1; fi
echo "log: creado"
echo "inicio: $I"
echo "repo: $R"
