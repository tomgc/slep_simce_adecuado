#!/bin/bash
# 50_verificar_log.sh: verificación del archivo del log en FASE L paso 7, en
# una sola llamada. Imprime conteos; no escribe nada.
set -u
export PATH="/usr/bin:$PATH"
L=50_documentacion/encargos/202612/20261222_documentacion_g2_v1/50_log.md
echo "lineas: $(wc -l < "$L" | tr -d ' ')"
if [ "$(head -n 1 "$L")" = "---" ]; then echo "primera_linea: si"; else echo "primera_linea: no"; fi
if [ "$(tail -c 1 "$L" | wc -l | tr -d ' ')" = 1 ]; then echo "salto_final: si"; else echo "salto_final: no"; fi
echo "retorno_de_carro: $(tr -cd '\r' < "$L" | wc -c | tr -d ' ')"
echo "fases: $(grep -c '^### FASE' "$L")"
e="$(grep -c '^esperado:' "$L")"; f="$(grep -c '^- faltante: esperado de' "$L")"; o="$(grep -c '^obtenido:' "$L")"
if [ "$((e + f))" = "$o" ]; then echo "paridad: si ($o)"; else echo "paridad: no ($e + $f y $o)"; fi
echo "juicio: $(grep -c '^## J' "$L")"
echo "fichas_null: $(sed -n '2,/^---$/p' "$L" | grep -c 'null')"
n=0
for f in 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/*; do if [ "$(tr -cd '\r' < "$f" | wc -c | tr -d ' ')" != 0 ]; then n=$((n + 1)); fi; done
echo "anexos_con_retorno_de_carro: $n"
