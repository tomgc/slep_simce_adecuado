#!/bin/bash
# 50_sonda_insumos.sh [grupo]...: compara cada insumo de <SISTEMA> (md5 del
# disco) y cada instrumento del kit (blob) con el valor que fijó la sesión
# redactora. Grupos: habilidad, pautas, plantillas, utilidad, kit; sin
# argumentos, todos. Una línea por grupo y una por diferencia. Solo lee.
set -u
export PATH="/usr/bin:$PATH"
S="${SISTEMA_DOC:-/c/GitHub/sistema_documentacion_proyectos}"
K="${HERRAMIENTAS_DEV_PATH:-}"
tabla() {
  cat <<'TABLA'
habilidad ebf2698b29de071d86cccdf9488d80a3 sistema/habilidad/documentar_proyecto/SKILL.md
pautas ca68c692dcec8b701b408f045e78bf4a sistema/pautas/pauta_documentacion_tecnica.md
pautas 88bd8070096f76bac41e036da136dc9f sistema/pautas/pauta_guia_uso.md
plantillas cb950bf86dc82ae5eb1ab1c66e3728c1 sistema/plantillas/esquema.md
plantillas 2865aa874cdaf4f53ef281ac209eab24 sistema/plantillas/libro_decisiones.md
plantillas 499815dbc63bcdfbb6bfda44c2b2ea14 sistema/plantillas/ficha_arranque.md
utilidad 24dc4fa8617164c26f48a9247ab662d2 10_utils/10_configuracion.R
utilidad dc900c1b0d2d252c9e5730875be5d632 10_utils/10_locale.R
utilidad f5cfcf368a3edde5e56c564418175116 10_utils/10_utils.R
utilidad 40a397e54832fece93c28fbf7cb6e741 30_procesamiento/31_funciones_comunes.R
utilidad 387804e37c812f60a1ea2a167594b2b2 30_procesamiento/31_funciones_huellas.R
utilidad 7b3b339dd23389baee994bd0e81a3843 30_procesamiento/31_funciones_rutas_citadas.R
utilidad 8988101039d7d9310eb6d6106f2cbeed 30_procesamiento/31_funciones_secciones.R
utilidad 02c1a29ea76d3e7867574bb745a3313c 30_procesamiento/31_funciones_tabla_sesiones.R
utilidad cd478f6d6a686548cf4f3c872acf783f 30_procesamiento/31_verificaciones.R
kit 9a2251da3599e8e168f254ec6181e31660481335 encargos_autonomos/98_indexar_encargos.R
kit c6cdf99dec142a2b8fbe9f706afa7dfc8c374f5c encargos_autonomos/medir.R
kit 076855cea5d65a8dab3434c60018ac0ed9d79654 encargos_autonomos/sonda_entorno.R
kit fef0ed3ca3006d3a46386e68a053693e5743d20e plantillas/10_locale.R
TABLA
}
[ "$#" -gt 0 ] || set -- habilidad pautas plantillas utilidad kit
for g in "$@"; do
  n=0; ok=0; dif=""
  while read -r grupo esperado ruta; do
    [ "$grupo" = "$g" ] || continue
    n=$((n + 1))
    if [ "$g" = kit ]; then v="$(git --no-optional-locks -C "$K" hash-object "$ruta" 2>/dev/null)"; else v="$(md5sum "$S/$ruta" 2>/dev/null | tr -d '\\*' | cut -c1-32)"; fi
    if [ "$v" = "$esperado" ]; then ok=$((ok + 1)); else dif="$dif $ruta"; fi
  done < <(tabla)
  echo "$g: iguales $ok de $n"
  for d in $dif; do echo "distinto: $d"; done
done
