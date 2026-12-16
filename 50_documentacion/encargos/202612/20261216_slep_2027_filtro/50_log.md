---
expediente: 50_documentacion/encargos/202612/20261216_slep_2027_filtro
repo: slep_simce_adecuado
protocolo: "v1.16"             # versión del esquema, entre comillas
encargo_md5: "00d13419b061220381ded9958fbf2797"
origen: ninguno
inicio: 2026-12-16T13:49:26+00:00
fin: 2026-12-16T14:07:53+00:00
hash_inicial: "e2f4459"
hash_final: "237785a"
auditoria_redaccion: {nivel: 3, puntaje: 7, rondas: 2, bloquea: 2, corregir: 17, menor: 30, menor_abiertos: 0, completa: "si"}
resultado_meta: cumplida
tareas: {completadas: 2, congeladas: 0, no_ejecutadas: 0}
fase_r: {veredicto: "APROBADO CON ADVERTENCIAS", bloquea: 0, repara: 0, advierte: 3, reparados: 0}
invariantes: {pasa: 4, total: 4}
errores_por_origen: {ejecucion: 7, encargo: 0, protocolo: 1, entorno: 0}
dudas_abiertas: 1
intervenciones_humanas: 0
compactaciones_contexto: {n: 0, fases: []}
subagentes: {opus: 0, intermedios: 0}
ejecucion: {celda: "C-COD", modelo: "claude-opus-5-5", esfuerzo: "high", orquestacion: "secuencial"}
tiempos: {estimacion_min: "sin_base", duracion_min: 18, espera_humana_min: "no_medible", duracion_activa_min: 17, desvio_estimacion: "no_medible"}
push: "no"
---

# Log · slep_2027_filtro

- **Meta:** que el filtro SLEP del motor muestre, con sus comunas y sus establecimientos municipales, los SLEP cuyo traspaso cae en 2027 según el directorio de SLEP por comuna del 2026-11-26 (D37-1, D37-2), sin cambiar ninguna cifra publicada de comunas, regiones, país ni de los SLEP que ya se publican, y sin cambiar la vista de trayectorias (D37-3); `listado_slep_2026.xlsx` se retira y lo reemplaza `20261126_directorio_slep_total_comuna.xlsx` (D37-4); commits locales, sin push y sin copiar a `docs/`.
- **Fecha:** 2026-12-16.
- **Repo y rama:** `slep_simce_adecuado`, `main` (declarados por el encargo; se miden en H1).
- **EXPEDIENTE:** `50_documentacion/encargos/202612/20261216_slep_2027_filtro` · **ORIGEN:** `ninguno`.
- **ENTORNO:** Claude Code en la estación Windows del titular (`estacion_windows`), Git Bash, lanzado en la raíz de `slep_simce_adecuado`; titular presente de punta a punta, sin FASE −1; sin red (ningún `fetch`, `pull` ni `push`).
- **EJECUCIÓN:** celda C-COD; modelo claude-opus-5-5; esfuerzo high; orquestación secuencial; subagentes 0, total 0. Orquestación real de la sesión: secuencial, sin subagentes.
- **ESTIMACIÓN:** sin base (n < 5).
- **AUDITORÍA DE REDACCIÓN:** nivel 3 (puntaje 7: C1, C2, C4, C8); 2 rondas; anexo del encargo.
- **Grafo:** T1 → T2.
- **Plan de concurrencia:** sin subagentes (por contrato).
- **Topes:** 3 intentos por bug; 1 ciclo de reparación en FASE R; 1 reintento por comando con falla transitoria (lock de git, arranque de Chrome).

## J. Juicio
- Meta y resultado: que el filtro SLEP del motor muestre, con sus comunas y sus establecimientos municipales, los SLEP con traspaso 2027 según el directorio de SLEP por comuna del 2026-11-26, sin cambiar cifras publicadas ni la vista de trayectorias, con el listado retirado y el directorio versionado; commits locales sin push ni `docs/` → cumplida.
- Estado por tarea: T1 completada (5ed5957) · T2 completada (237785a)
- Commits: 2 en e2f4459..237785a (`git log --oneline --first-parent`; sin contar `docs(encargo)`, que es hash_inicial, ni `docs(log)`), de los cuales 0 fix(auditoria).
- Auditoría (FASE R): APROBADO CON ADVERTENCIAS; hallazgos B/R/A = 0/0/3; reparados 0; abiertos 0 (ninguno).
- Auditoría de redacción: nivel 3 (puntaje 7); rondas 2; BLOQUEA/CORREGIR/MENOR = 2/17/30; MENOR abiertos 0.
- Invariantes: 4/4 PASA; FALLA: ninguno.
- Cifras críticas: intactas (evidencia: MD5S de cinco intermedios y la vista iguales en FASE 0 y FASE R; `previos_md5` f493dcddacf2b3f04caced138d82eaf6 igual; MOTOR `resto_igual=TRUE sleps_previos_igual=TRUE` con 9 SLEP y 720 RBD nuevos; VTRAY 35/35 igual a su línea base).
- Decisiones autónomas de mayor riesgo: (1) `git rm` del listado y `git add -f` del directorio, bajo la confirmación literal del lanzamiento (alternativa descartada: congelar T2 en su paso 8; reversible con la historia); (2) la constante de la batería de trayectorias va justo antes de la lectura de `sleps` (alternativa: antes de L101; reversible); (3) la re-derivación del aviso de `ANIO_EN_CURSO` midió el año del sistema en R (alternativa: `git grep --no-index` sobre el temporal; reversible).
- Desviaciones respecto del encargo: tandas con dos mediciones o con una edición del log y una medición (EP-02 a EP-05); lecturas o comandos agrupados en una llamada (EP-01, EP-06, EP-07).
- Calidad del encargo: 0 defectos; escapo_a: ninguno.
- Dudas abiertas: 1; ¿se reescribe en un encargo posterior el comentario del inciso (b) de 4.2 de `30_construir_auxiliares.R`, que no describe a los SLEP de 2027 (sí/no)?
- Errores propios: 7 registrados (EP-01 a EP-07); ninguno costó más de un turno.
- Qué debe verificar el revisor por sí mismo: la revisión visual del filtro SLEP en `40_salidas/motor_comparacion.html` (un SLEP de 2027 con sus comunas y su marca de prospectivo); los esperados de los conteos `git grep` de FASE R, pre-registrados desde las ediciones propias.
- No publicado / queda al usuario: push retenido y copia a `docs/` pendiente; revisión visual del filtro; duda del comentario.
- Ejecución: celda C-COD; modelo claude-opus-5-5; esfuerzo high; orquestación secuencial; subagentes 0, por contrato; estimado sin base; duración 00:18 (ficha; activa 17); compactaciones de contexto 0.

## Registro por fase

### FASE 0: log, punto de retorno y línea base

dato: inicio 2026-12-16T13:49:26+00:00
dato: offset `+00:00` de `date` en Git Bash: fricción conocida del encargo, registrada tal cual.
dato: testigo `bash -c 'test "$(pwd -P)" = "$(cd "$(git rev-parse --show-toplevel)" && pwd -P)" && test -f 00_build.R && printf "testigo s37\n" > "${TMPDIR:-${TEMP:?}}/simce_s37_testigo.txt" && echo raiz_ok'` → `raiz_ok` (esperado `raiz_ok`) (escrito después: paso 0)
dato: llamada de las rutas corrida (`cygpath -w` de la raíz, del temporal y del kit); salida solo a la terminal; corrió en la misma tanda que el testigo, no después (escrito después: paso 0)
dato: herramientas de lectura, edición (`testigo s37` → `testigo s37 editado`) y escritura ejercidas sobre `"${TMPDIR:-${TEMP:?}}/simce_s37_testigo.txt"` y `"${TMPDIR:-${TEMP:?}}/simce_s37_lecturas.txt"` sin denegación (escrito después: paso 0)
dato: lecturas previas al testigo (`"${TMPDIR:-${TEMP:?}}/simce_s37_lecturas.txt"`): una llamada de la shell con `ls` del expediente y la lectura del encargo agrupadas, y la lectura del encargo con la herramienta de lectura; `CLAUDE.md` lo cargó el entorno (escrito después: paso 0)
dato: lecturas entre el testigo y la creación del log: `wc -l` y encabezados de `<PROT>`, `<PROT>` L1765-2184 (§4 a §4.5) con la herramienta de lectura; `wc -l` y lectura completa del log de `20261111_modal_simbologia_sin_directorio`; búsqueda de logs con `protocolo: "v1.15"`/`"v1.16"` en el kit y en el repo, y L1-75 del log de `20261203_e2g_protocolo_v1_16` del kit (modelo de ficha v1.16) (escrito después: paso 0)

**H1** (seis llamadas, una por comando) `bash -c 'basename "$(git remote get-url origin)" .git'`; `git rev-parse --short HEAD`; `git rev-parse --short origin/main`; `git symbolic-ref --short HEAD`; `bash -c 'git stash list | wc -l | tr -d " "'`; `bash -c 'git diff --cached --name-only | wc -l | tr -d " "'`
esperado: slep_simce_adecuado / d61d3af / d61d3af / main / 0 / 0

**Árbol** `bash -c 'git -c core.quotePath=false status --porcelain --untracked-files=all | LC_ALL=C sort'`
esperado: exactamente las 7 líneas `??` de §4 paso 2 (`50_encargo.md`, `50_log.md`, `anexos/50_0_entorno_esperado.txt`, `anexos/50_sonda_motor.R`, `anexos/50_sonda_rut.R`, `anexos/50_sonda_sleps.R`, `anexos/50_sonda_sleps_alt.R`)

**H3** `bash -c 'cd 50_documentacion/encargos/202612/20261216_slep_2027_filtro/anexos && md5sum 50_0_entorno_esperado.txt 50_sonda_motor.R 50_sonda_rut.R 50_sonda_sleps.R 50_sonda_sleps_alt.R | cut -c1-32 | paste -sd " " -'`
esperado: 81b4deb1d12c0718cc29d6bdf328d3e0 27977f4d1f80a142ea93ff0779848767 1055badb15dbf581182335ce6dd0f8e5 662262fe6486678dccc6312bd690ab8c f3568627cbb827570fe67af924b83b09

**H2** (cuatro llamadas) `<MD5 20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx>`; `bash -c 'git check-ignore -q 20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx; echo $?'`; `bash -c 'git ls-files -- 20_insumos/auxiliares/listado_slep_2026.xlsx | wc -l | tr -d " "'`; `bash -c 'command -v Rscript >/dev/null && test -n "${HERRAMIENTAS_DEV_PATH:-}" && test -f "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/98_indexar_encargos.R"; echo $?'`
esperado: 52602cd9bc9b5acddeffe8c02589e6f7 / 0 / 1 / 0 (el último, distinto, va como duda y no detiene)
obtenido: H1 `slep_simce_adecuado` / `d61d3af` / `d61d3af` / `main` / `0` / `0` → PASA
obtenido: árbol, las 7 líneas `??` esperadas, ninguna otra → PASA
obtenido: H3 `81b4deb1d12c0718cc29d6bdf328d3e0 27977f4d1f80a142ea93ff0779848767 1055badb15dbf581182335ce6dd0f8e5 662262fe6486678dccc6312bd690ab8c f3568627cbb827570fe67af924b83b09` → PASA
obtenido: H2 `52602cd9bc9b5acddeffe8c02589e6f7` / `0` / `1` / `0` → PASA

**Entorno** `bash -c 'Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/sonda_entorno.R" --variables=HERRAMIENTAS_DEV_PATH,CLAUDE_CODE_EFFORT_LEVEL,CLAUDE_CODE_SUBAGENT_MODEL --esperado=50_documentacion/encargos/202612/20261216_slep_2027_filtro/anexos/50_0_entorno_esperado.txt > 50_documentacion/encargos/202612/20261216_slep_2027_filtro/anexos/50_0_entorno.txt 2>&1; echo "rc $?"; tail -n 1 50_documentacion/encargos/202612/20261216_slep_2027_filtro/anexos/50_0_entorno.txt | tr -d "\r"'`
esperado: rc 0 y `comparadas: 8 | difieren: 0` (distinto va como duda con la clave que difiere; no detiene)
obtenido: `rc 0` / `comparadas: 8 | difieren: 0` → PASA
dato: `var.CLAUDE_CODE_SUBAGENT_MODEL: ausente` (`command grep` sobre `anexos/50_0_entorno.txt`)
dato: `anexos/50_0_entorno.txt` 16 líneas; 0 coincidencias del patrón de rutas personales de `<PRIVACIDAD>` (sin la raya larga) en una llamada con dos comandos

**Indexador** `bash -c 'Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/98_indexar_encargos.R" --repo=. --validar=50_documentacion/encargos/202611/20261111_modal_simbologia_sin_directorio/50_log.md > /dev/null 2>&1; echo "rc $?"'` (solo `dato:`, ejerce el permiso)
dato: indexador `rc 0`

**Línea base** (una llamada por comando, en este orden)
`<MD5S pre>` (solo `dato:`)
`<BUILD f0>`
esperado: rc 0
`<TAGREG f0>`
esperado: rc 0 y `OK: 9/9 casos de .tests_agregar_ponderado() pasaron.`
`<MD5S f0>` (solo `dato:`; línea base de 🔒1; distinto de `<MD5S pre>` va además como duda)
`<SLEPS f0>`
esperado: `sleps: filas=2337 slep=36 previos_md5=<m0> nuevos_slep=0 nuevos_com=0 nuevos_rbd=0 nuevos_cod=ninguno anios=2018,2020,2021,2024,2025,2026` (`<m0>` como `dato:`)
`<ALT f0>` (solo `dato:`; línea base de las líneas de 2018 a 2026)
`<MOTOR f0>`
esperado: `motor: resto_igual=TRUE sleps_previos_igual=TRUE previos=2337 nuevos_slep=0 nuevos_rbd=0`
`<VMOTOR f0>` (no detiene; línea base)
esperado: rc 0 y `Resultado: 12 pruebas, 12 pasan, 0 fallan` (la duración no se compara)
`<VTRAY f0>` (no detiene; su línea `Resultado:` completa es `dato:` y línea base de 🔒1)
esperado: rc 0
dato: MD5S pre `f09b1d799354 9727e0078e77 addd251f2e2e 582320ff7b86 2e770dfd00cd e0681b9e4864`
obtenido: BUILD f0 `rc 0`; últimas 5 líneas: `    DATA: 9 años, 74 entidades, 25197 filas en datos, 21504 en nube, 180 comunas (2.1 MB)` / `[36] Insertando datos en la plantilla...` / `[36] Escrito 40_salidas/trayectorias_traspasos.html (2.26 MB)` / `` / `=== 00_build.R: OK en 12 segundos ===` → PASA
obtenido: TAGREG f0 `rc 0` / `OK: 9/9 casos de .tests_agregar_ponderado() pasaron.` → PASA
dato: MD5S f0 `f09b1d799354 9727e0078e77 addd251f2e2e 582320ff7b86 2e770dfd00cd e0681b9e4864` (igual a MD5S pre; línea base de 🔒1)
obtenido: SLEPS f0 `sleps: filas=2337 slep=36 previos_md5=f493dcddacf2b3f04caced138d82eaf6 nuevos_slep=0 nuevos_com=0 nuevos_rbd=0 nuevos_cod=ninguno anios=2018,2020,2021,2024,2025,2026` → PASA
dato: `<m0>` = `f493dcddacf2b3f04caced138d82eaf6` (línea base de 🔒1)
dato: ALT f0 `alt: 2018 4 14 219|alt: 2020 3 11 163|alt: 2021 4 16 236|alt: 2024 4 27 210|alt: 2025 11 54 879|alt: 2026 10 46 630`
obtenido: MOTOR f0 `motor: resto_igual=TRUE sleps_previos_igual=TRUE previos=2337 nuevos_slep=0 nuevos_rbd=0` → PASA (copia `"${TMPDIR:-${TEMP:?}}/simce_s37_motor_f0.html"` hecha)
obtenido: VMOTOR f0 `rc 0` / `Resultado: 12 pruebas, 12 pasan, 0 fallan (en 96 segundos)` → PASA
obtenido: VTRAY f0 `rc 0` / `Resultado: 35 pruebas, 35 pasan, 0 fallan` → PASA
dato: línea base de 🔒1 (VTRAY f0): `Resultado: 35 pruebas, 35 pasan, 0 fallan`
dato: [ locale ] 0 líneas (build f0; `command grep -c "^\[ locale \]"` dio `0`, y `command grep -n "locale"` muestra 3 líneas de la tabla de diagnóstico del build, ninguna con el prefijo `[ locale ]`)

**Paso 3** `bash -c 'md5sum "50_documentacion/encargos/202612/20261216_slep_2027_filtro/50_encargo.md" | cut -d" " -f1'` → `encargo_md5` (`dato:`)
dato: encargo_md5 `00d13419b061220381ded9958fbf2797`; `auditoria_redaccion` copiada del anexo a la ficha (nivel 3, puntaje 7, rondas 2; BLOQUEA 2+0 = 2, CORREGIR 13+4 = 17, MENOR 24+6 = 30; MENOR abiertos 0; condición completa)

**Paso 4** (una llamada por comando) `git add -- <las 7 rutas>`; `<STAGED>`; `git commit -m "docs(encargo): slep_2027_filtro" -- <las 7 rutas>`; `git rev-parse --short HEAD` (`hash_inicial`); `<ARBOL>`
esperado: STAGED, una por línea, `A 50_documentacion/encargos/202612/20261216_slep_2027_filtro/` + `50_encargo.md`, `anexos/50_0_entorno.txt`, `anexos/50_0_entorno_esperado.txt`, `anexos/50_sonda_motor.R`, `anexos/50_sonda_rut.R`, `anexos/50_sonda_sleps.R`, `anexos/50_sonda_sleps_alt.R`; commit rc 0; ARBOL 0
obtenido: STAGED = las 7 líneas `A` esperadas; commit `rc 0`, `[main e2f4459] docs(encargo): slep_2027_filtro`, 7 archivos, 1101 inserciones; `hash_inicial` `e2f4459`; ARBOL `0` → PASA
dato: el `git add` y `<STAGED>` corrieron en la misma tanda de llamadas, no en secuencia (EP-02); `<STAGED>` mostró las 7 rutas y el commit no se lanzó hasta verlas.
dato: fin 2026-12-16T13:54:25+00:00

- **Estado:** completada.
- **Commits:** `e2f4459` docs(encargo): slep_2027_filtro.
- **Cambios sustantivos:** ninguno sobre código; el log creado, la línea base tomada y el punto de retorno fijado.
- **Alcance:** el log, `anexos/50_0_entorno.txt` y archivos `simce_s37_` del temporal; el build escribió en `40_salidas/` (ignorado; `<ARBOL>` `0`). ⊆ ALCANCE de FASE 0. md5 del encargo `00d13419b061220381ded9958fbf2797` (ficha).
- **Regresión:** línea base tomada (BUILD rc 0, TAGREG 9/9, SLEPS 2337/36, MOTOR igual, VMOTOR 12/12, VTRAY 35/35).
- **Subagentes:** sin subagentes.
- **Bugs:** ninguno.
- **Decisiones autónomas:** ninguna.
- **Errores propios:**
  - EP-01: la primera lectura previa agrupó `ls` del expediente y la lectura del encargo en una llamada de la shell con `cd` delante, y la llamada de las rutas corrió en la misma tanda que el testigo en vez de después; costo: ninguno.
  - EP-02: `git add` y `<STAGED>` del paso 4 en la misma tanda; costo: ninguno.
- **Defectos del encargo:** ninguno.
- **Fricciones de entorno:** ninguna nueva (el offset `+00:00` de `date` es la fricción conocida del encargo).
- **Intervenciones humanas:** ninguna observable.
- **Dudas:** ninguna.

### FASE T1: la vista de trayectorias excluye del catálogo las olas por traspasar (D37-3)

dato: inicio 2026-12-16T13:54:38+00:00

**Paso 0** `bash -c 'git status --porcelain -- 30_procesamiento/36_funciones_trayectorias.R 30_procesamiento/36_verificar_trayectorias.R | wc -l | tr -d " "'`
esperado: 0
obtenido: 0 → PASA
dato: la línea `dato: inicio` se anexó en la misma tanda que la medición del paso 0 (EP-03); el `esperado:` ya estaba escrito en la edición anterior.

**Verificación T1** (una llamada por comando; partidas de FASE 0)
`<BUILD T1>`
esperado: rc 0
`<VTRAY T1>`
esperado: rc 0 y `Resultado: 35 pruebas, 35 pasan, 0 fallan` (la de VTRAY f0)
`<MD5S T1>`
esperado: `f09b1d799354 9727e0078e77 addd251f2e2e 582320ff7b86 2e770dfd00cd e0681b9e4864` (MD5S f0)
`<SLEPS T1>`
esperado: `sleps: filas=2337 slep=36 previos_md5=f493dcddacf2b3f04caced138d82eaf6 nuevos_slep=0 nuevos_com=0 nuevos_rbd=0 nuevos_cod=ninguno anios=2018,2020,2021,2024,2025,2026` (SLEPS f0)
`<MOTOR T1>`
esperado: `motor: resto_igual=TRUE sleps_previos_igual=TRUE previos=2337 nuevos_slep=0 nuevos_rbd=0`
obtenido: BUILD T1 `rc 0`; últimas 5 líneas: `    DATA: 9 años, 74 entidades, 25197 filas en datos, 21504 en nube, 180 comunas (2.1 MB)` / `[36] Insertando datos en la plantilla...` / `[36] Escrito 40_salidas/trayectorias_traspasos.html (2.26 MB)` / `` / `=== 00_build.R: OK en 10 segundos ===` → PASA
obtenido: VTRAY T1 `rc 0` / `Resultado: 35 pruebas, 35 pasan, 0 fallan` → PASA
obtenido: MD5S T1 `f09b1d799354 9727e0078e77 addd251f2e2e 582320ff7b86 2e770dfd00cd e0681b9e4864` → PASA
obtenido: SLEPS T1 `sleps: filas=2337 slep=36 previos_md5=f493dcddacf2b3f04caced138d82eaf6 nuevos_slep=0 nuevos_com=0 nuevos_rbd=0 nuevos_cod=ninguno anios=2018,2020,2021,2024,2025,2026` → PASA
obtenido: MOTOR T1 `motor: resto_igual=TRUE sleps_previos_igual=TRUE previos=2337 nuevos_slep=0 nuevos_rbd=0` → PASA (compara dos builds: `simce_s37_motor_f0.html` y `simce_s37_motor_T1.html`)

**Alcance T1** (una llamada por comando) `<PRECOMMIT>`; `<MD5 50_documentacion/encargos/202612/20261216_slep_2027_filtro/50_encargo.md>`
esperado: `30_procesamiento/36_funciones_trayectorias.R 30_procesamiento/36_verificar_trayectorias.R`; `00d13419b061220381ded9958fbf2797`

**Commit T1** (una llamada por comando) `git add -- 30_procesamiento/36_funciones_trayectorias.R 30_procesamiento/36_verificar_trayectorias.R`; `<STAGED>`; `git commit -m "fix(trayectorias): el catalogo de la vista excluye las olas por traspasar (D37-3)" -- 30_procesamiento/36_funciones_trayectorias.R 30_procesamiento/36_verificar_trayectorias.R`; `<ARBOL>`
esperado: STAGED `M 30_procesamiento/36_funciones_trayectorias.R` y `M 30_procesamiento/36_verificar_trayectorias.R`, una por línea; commit rc 0; ARBOL 0
obtenido: Alcance T1 `30_procesamiento/36_funciones_trayectorias.R 30_procesamiento/36_verificar_trayectorias.R`; `00d13419b061220381ded9958fbf2797` → PASA
dato: el bloque de `esperado:` de Alcance y Commit T1 se anexó en la misma tanda que `<PRECOMMIT>` (EP-04).
obtenido: Commit T1 STAGED = las 2 líneas `M` esperadas; commit `rc 0`, `[main 5ed5957]`, 2 archivos, 8 inserciones y 2 eliminaciones; ARBOL `0` → PASA
dato: fin 2026-12-16T13:56:23+00:00

- **Estado:** completada.
- **Commits:** `5ed5957` fix(trayectorias): el catalogo de la vista excluye las olas por traspasar (D37-3).
- **Cambios sustantivos:** `36_funciones_trayectorias.R`, en `leer_insumos_trayectorias()`, el elemento `sleps` filtra `!as.integer(.data$anio_traspaso) %in% OLAS_FUTURAS` después de `leer_intermedio()`, con el comentario de dos líneas (D37-2, D37-3). `36_verificar_trayectorias.R` declara `OLAS_POR_TRASPASAR_IND <- c(2027L, 2028L, 2029L)` con su comentario (D37-3) y filtra `sleps` con ella al leerlo. Causa raíz: sin el filtro, el paso 36 se detendría cuando el catálogo traiga 2027 (cohorte y ola a la vez) y la batería tomaría 2027 como última cohorte.
- **Alcance:** las 2 rutas tocadas ⊆ ALCANCE de T1; md5 del encargo igual al de la ficha.
- **Regresión:** BUILD T1 rc 0; VTRAY T1 35/35; MD5S, SLEPS y MOTOR iguales a FASE 0 (con los datos de hoy el filtro no excluye filas).
- **Subagentes:** sin subagentes.
- **Bugs:** ninguno.
- **Decisiones autónomas:** la constante de la batería va entre la lectura de `simce` (L101) y la de `sleps`, inmediatamente antes de la lectura que la usa (alternativa descartada: antes de L101, separada de su uso; reversible).
- **Errores propios:**
  - EP-03: la línea `dato: inicio` de T1 se anexó en la misma tanda que la medición del paso 0; costo: ninguno.
  - EP-04: el `esperado:` de Alcance y Commit T1 se anexó en la misma tanda que `<PRECOMMIT>`; costo: ninguno.
- **Defectos del encargo:** ninguno.
- **Fricciones de entorno:** ninguna.
- **Intervenciones humanas:** ninguna observable.
- **Dudas:** ninguna.

### FASE T2: el directorio de SLEP del 2026-11-26 reemplaza al listado y la rama prospectiva toma los traspasos hasta el año siguiente al en curso (D37-1, D37-2, D37-4)

dato: inicio 2026-12-16T13:56:37+00:00

**Paso 0** `bash -c 'git status --porcelain -- 30_procesamiento/30_construir_auxiliares.R 50_documentacion/activa/50_datos_versionados_autorizados.md 50_documentacion/activa/gobernanza_datos.md 50_documentacion/activa/manifiesto_insumos.md 50_documentacion/suite/documentar.R | wc -l | tr -d " "'`
esperado: 0

**Paso 1** `<RUT>`; control positivo con `plantar` (una llamada cada uno)
esperado: `rut: hojas=1 celdas=8720 calces=0 columnas_id=0`; `rut: hojas=1 celdas=8721 calces=1 columnas_id=0`
obtenido: Paso 0 `0` → PASA
obtenido: RUT `rut: hojas=1 celdas=8720 calces=0 columnas_id=0`; control `rut: hojas=1 celdas=8721 calces=1 columnas_id=0` → PASA
dato: pasos 2 a 6 aplicados con la herramienta de edición: `30_construir_auxiliares.R` (cabecera, constantes con `ANIO_EN_CURSO` y su aviso, comentario de fuente, esquema, párrafo de las dos ramas, 4.1, 4.2, L314, `n_prospectivos` y su mensaje), `50_datos_versionados_autorizados.md` (cuatro cambios), `manifiesto_insumos.md` (sección nueva), `gobernanza_datos.md` (L21) y `documentar.R` (seis reemplazos).

**Paso 7** (una llamada por comando)
`bash -c 'git grep -c "listado_slep_2026" -- 30_procesamiento 10_utils 00_build.R | wc -l | tr -d " "'`
esperado: 0
`bash -c 'git grep -c "ANIO_EN_CURSO <- 2026L" -- 30_procesamiento/30_construir_auxiliares.R'`
esperado: 30_procesamiento/30_construir_auxiliares.R:1
`<BUILD T2>`
esperado: rc 0
`bash -c 'command grep -c "ANIO_EN_CURSO es" "${TMPDIR:-${TEMP:?}}/simce_s37_build_T2.txt" | tr -d " "'`
esperado: 0
`<TAGREG T2>`
esperado: rc 0 y `OK: 9/9 casos de .tests_agregar_ponderado() pasaron.`
`<VMOTOR T2>`
esperado: rc 0 y `Resultado: 12 pruebas, 12 pasan, 0 fallan` (la duración no se compara)
`<VTRAY T2>`
esperado: rc 0 y `Resultado: 35 pruebas, 35 pasan, 0 fallan`
`<MD5S T2>`
esperado: `f09b1d799354 9727e0078e77 addd251f2e2e 582320ff7b86 2e770dfd00cd e0681b9e4864`
`<SLEPS T2>`
esperado: `sleps: filas=3057 slep=45 previos_md5=f493dcddacf2b3f04caced138d82eaf6 nuevos_slep=9 nuevos_com=48 nuevos_rbd=720 nuevos_cod=201,502,504,602,703,806,1001,1308,1316 anios=2018,2020,2021,2024,2025,2026,2027`
`<ALT T2>`
esperado: `alt: 2018 4 14 219|alt: 2020 3 11 163|alt: 2021 4 16 236|alt: 2024 4 27 210|alt: 2025 11 54 879|alt: 2026 10 46 630|alt: 2027 9 48 720`
`<MOTOR T2>`
esperado: `motor: resto_igual=TRUE sleps_previos_igual=TRUE previos=2337 nuevos_slep=9 nuevos_rbd=720`
obtenido: `git grep` del listado `0` → PASA
obtenido: `30_procesamiento/30_construir_auxiliares.R:1` → PASA
obtenido: BUILD T2 `rc 0`; últimas 5 líneas: `    DATA: 9 años, 74 entidades, 25197 filas en datos, 21504 en nube, 180 comunas (2.1 MB)` / `[36] Insertando datos en la plantilla...` / `[36] Escrito 40_salidas/trayectorias_traspasos.html (2.26 MB)` / `` / `=== 00_build.R: OK en 11 segundos ===` → PASA
obtenido: `ANIO_EN_CURSO es` `0` → PASA
obtenido: TAGREG T2 `rc 0` / `OK: 9/9 casos de .tests_agregar_ponderado() pasaron.` → PASA
obtenido: VMOTOR T2 `rc 0` / `Resultado: 12 pruebas, 12 pasan, 0 fallan (en 96 segundos)` → PASA
obtenido: VTRAY T2 `rc 0` / `Resultado: 35 pruebas, 35 pasan, 0 fallan` → PASA
obtenido: MD5S T2 `f09b1d799354 9727e0078e77 addd251f2e2e 582320ff7b86 2e770dfd00cd e0681b9e4864` → PASA
obtenido: SLEPS T2 `sleps: filas=3057 slep=45 previos_md5=f493dcddacf2b3f04caced138d82eaf6 nuevos_slep=9 nuevos_com=48 nuevos_rbd=720 nuevos_cod=201,502,504,602,703,806,1001,1308,1316 anios=2018,2020,2021,2024,2025,2026,2027` → PASA
obtenido: ALT T2 `alt: 2018 4 14 219|alt: 2020 3 11 163|alt: 2021 4 16 236|alt: 2024 4 27 210|alt: 2025 11 54 879|alt: 2026 10 46 630|alt: 2027 9 48 720` → PASA
obtenido: MOTOR T2 `motor: resto_igual=TRUE sleps_previos_igual=TRUE previos=2337 nuevos_slep=9 nuevos_rbd=720` → PASA
dato: mensajes del bloque 4 del build T2 (`command grep -E` sobre `simce_s37_build_T2.txt`): `Directorio de SLEP leido: 70 SLEPs, 346 combinaciones SLEP x comuna.` / `OK: 45 SLEPs - 216 comunas - 3057 establecimientos.` / `Incluye 19 SLEP(s) con traspaso prospectivo 2026 a 2027 (RBDs municipales).` (19 = 10 de 2026 y 9 de 2027, según ALT T2)

**Paso 8, staging y commit** (una llamada por comando)
`<PRECOMMIT>`
esperado: `30_procesamiento/30_construir_auxiliares.R 50_documentacion/activa/50_datos_versionados_autorizados.md 50_documentacion/activa/gobernanza_datos.md 50_documentacion/activa/manifiesto_insumos.md 50_documentacion/suite/documentar.R`
Confirmación del lanzamiento: presente, literal, en el mensaje que inició la sesión. Procedo bajo la decisión explícita del titular (mensaje de lanzamiento, D37-4).
`git rm -- 20_insumos/auxiliares/listado_slep_2026.xlsx`; `git add -f -- 20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx`; `git add --` de los cinco archivos editados
esperado: rc 0 los tres
`bash -c 'git ls-files | command grep -Eic "\.(xlsx|xls|xlsm|xlsb|csv|tsv|parquet|rds|rdata|sav|dta|db|sqlite|sqlite3|json|geojson)$"'`
esperado: 29
`<STAGED>`
esperado: una por línea `A 20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx`, `D 20_insumos/auxiliares/listado_slep_2026.xlsx`, `M 30_procesamiento/30_construir_auxiliares.R`, `M 50_documentacion/activa/50_datos_versionados_autorizados.md`, `M 50_documentacion/activa/gobernanza_datos.md`, `M 50_documentacion/activa/manifiesto_insumos.md`, `M 50_documentacion/suite/documentar.R`
`<MD5 50_documentacion/encargos/202612/20261216_slep_2027_filtro/50_encargo.md>`
esperado: 00d13419b061220381ded9958fbf2797
`git commit -m "feat(insumos): directorio de SLEP por comuna y SLEP con traspaso 2027 en el motor (D37-1, D37-2)" -- <las 7 rutas>`; `<ARBOL>`
esperado: commit rc 0; ARBOL 0
obtenido: PRECOMMIT `30_procesamiento/30_construir_auxiliares.R 50_documentacion/activa/50_datos_versionados_autorizados.md 50_documentacion/activa/gobernanza_datos.md 50_documentacion/activa/manifiesto_insumos.md 50_documentacion/suite/documentar.R` → PASA
obtenido: `git rm` `rm '20_insumos/auxiliares/listado_slep_2026.xlsx'` / `rc 0`; `git add -f` `rc 0`; `git add --` de los cinco `rc 0` → PASA
obtenido: rutas de datos `29` → PASA
obtenido: STAGED = las 7 líneas esperadas (`A`, `D` y cinco `M`) → PASA
obtenido: md5 del encargo `00d13419b061220381ded9958fbf2797` → PASA
obtenido: commit `rc 0`, `[main 237785a]`, 7 archivos, 79 inserciones y 40 eliminaciones (`create mode` del directorio nuevo, `delete mode` del listado); ARBOL `0` → PASA
dato: fin 2026-12-16T14:01:53+00:00

- **Estado:** completada.
- **Commits:** `237785a` feat(insumos): directorio de SLEP por comuna y SLEP con traspaso 2027 en el motor (D37-1, D37-2).
- **Cambios sustantivos:** el paso 30 lee `20261126_directorio_slep_total_comuna.xlsx` (hoja `Sheet 1`, columnas en minúsculas) y toma el año de traspaso de `agno_mes_traspaso_educ` (D37-1), con un `stopifnot` que detiene si un año no es numérico; la rama prospectiva pasa de `anio_traspaso == ANIO_DATOS_VIGENTE + 1` a `ANIO_DATOS_VIGENTE < anio_traspaso <= ANIO_EN_CURSO + 1`, con `ANIO_EN_CURSO <- 2026L` y un `warning()` si el año del sistema difiere (D37-2). El catálogo pasa de 2337 a 3057 filas y de 36 a 45 SLEP; los 9 nuevos son los de 2027, con 48 comunas y 720 RBD municipales, y las 2337 filas previas no cambian (`previos_md5` igual). Documentación: fila del directorio en el bloque y en la tabla de `50_datos_versionados_autorizados.md`, sección del directorio en `manifiesto_insumos.md`, L21 de `gobernanza_datos.md` y seis textos de `documentar.R`. D37-4: `git rm` del listado y `git add -f` del directorio, con 29 rutas de datos antes y después.
- **Alcance:** las 7 rutas del commit ⊆ ALCANCE de T2; md5 del encargo igual al de la ficha.
- **Regresión:** BUILD T2 rc 0 sin aviso de año; TAGREG 9/9; VMOTOR 12/12; VTRAY 35/35; MD5S igual; SLEPS, ALT y MOTOR con los valores esperados.
- **Subagentes:** sin subagentes.
- **Bugs:** ninguno.
- **Decisiones autónomas:** (1) el `stopifnot` del año no numérico va en una sola línea, literal del encargo (alternativa descartada: partirlo en varias líneas; reversible). (2) El comentario de `ANIO_DATOS_VIGENTE` conserva su primera parte y cambia solo la frase de la rama prospectiva, que remite a `ANIO_EN_CURSO` (alternativa descartada: reescribirlo entero; reversible). (3) En el esquema del bloque 4 se mantuvo el texto sin tildes, como el resto de ese bloque (reversible).
- **Errores propios:** ninguno.
- **Defectos del encargo:** ninguno.
- **Fricciones de entorno:** ninguna.
- **Intervenciones humanas:** ninguna observable.
- **Dudas:** ninguna.
- nota: dentro de `30_construir_auxiliares.R` quedan dos textos que el encargo no manda cambiar: el inciso (b) de 4.2 sigue diciendo «administran sus establecimientos desde este año», y la rama (b) ahora también incluye los SLEP de 2026 junto con los de 2027 (como antes incluía solo los de 2026).

### FASE R: auditoría y reparación

dato: inicio 2026-12-16T14:02:10+00:00

**Paso 1, inventario** (27 afirmaciones, R-01 a R-27, escrito antes de auditar): `anexos/50_R_inventario.txt`, 36 líneas (más de 30: no se copia), md5 `2a98e6b207f078ef209ef33af30fdb03` (R-01 a R-08 FASE 0; R-09 a R-11 T1; R-12 a R-20 T2; R-21 alcance global; R-22 a R-25 los cuatro invariantes; R-26 contrato de arranque; R-27 errores propios de forma).

**Pasos 2 y 5, regresión completa** (T2 commiteada: esperados de T2; una llamada por comando)
`<BUILD r>`
esperado: rc 0
`<TAGREG r>`
esperado: rc 0 y `OK: 9/9 casos de .tests_agregar_ponderado() pasaron.`
`<VMOTOR r>`
esperado: rc 0 y `Resultado: 12 pruebas, 12 pasan, 0 fallan` (la duración no se compara)
`<VTRAY r>`
esperado: rc 0 y `Resultado: 35 pruebas, 35 pasan, 0 fallan` (línea base de FASE 0)
`<MD5S r>`
esperado: `f09b1d799354 9727e0078e77 addd251f2e2e 582320ff7b86 2e770dfd00cd e0681b9e4864` (MD5S f0)
`<SLEPS r>`
esperado: `sleps: filas=3057 slep=45 previos_md5=f493dcddacf2b3f04caced138d82eaf6 nuevos_slep=9 nuevos_com=48 nuevos_rbd=720 nuevos_cod=201,502,504,602,703,806,1001,1308,1316 anios=2018,2020,2021,2024,2025,2026,2027`
`<ALT r>`
esperado: `alt: 2018 4 14 219|alt: 2020 3 11 163|alt: 2021 4 16 236|alt: 2024 4 27 210|alt: 2025 11 54 879|alt: 2026 10 46 630|alt: 2027 9 48 720`
`<MOTOR r>`
esperado: `motor: resto_igual=TRUE sleps_previos_igual=TRUE previos=2337 nuevos_slep=9 nuevos_rbd=720`
`<RUT>`
esperado: `rut: hojas=1 celdas=8720 calces=0 columnas_id=0`

**Paso 2, re-derivación con comandos distintos** (una llamada por comando)
`Rscript -e "cat(unname(tools::md5sum(\"40_salidas/intermedios/simce_rbd.parquet\")))"` y lo mismo sobre `40_salidas/trayectorias_traspasos.html` (R-06, R-10, R-14, R-22)
esperado: un md5 que empieza con `f09b1d799354` y otro que empieza con `e0681b9e4864`
`Rscript -e "cat(unname(tools::md5sum(c(\"50_documentacion/encargos/202612/20261216_slep_2027_filtro/50_encargo.md\", \"20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx\"))))"` (R-04, R-07, R-21)
esperado: `00d13419b061220381ded9958fbf2797 52602cd9bc9b5acddeffe8c02589e6f7`
`Rscript -e "cat(format(Sys.Date(), \"%Y\"))"` (R-14: el aviso de `ANIO_EN_CURSO` no puede disparar)
esperado: 2026
`git grep -c "20261126_directorio_slep_total_comuna" -- 30_procesamiento/30_construir_auxiliares.R 50_documentacion/activa/50_datos_versionados_autorizados.md 50_documentacion/activa/gobernanza_datos.md 50_documentacion/activa/manifiesto_insumos.md 50_documentacion/suite/documentar.R` (R-13, R-20)
esperado: `30_construir_auxiliares.R:4`, `50_datos_versionados_autorizados.md:2`, `gobernanza_datos.md:1`, `manifiesto_insumos.md:2`, `documentar.R:1`
`git grep -c "ANIO_EN_CURSO" -- 30_procesamiento/30_construir_auxiliares.R` (R-13)
esperado: `30_procesamiento/30_construir_auxiliares.R:11`
`bash -c 'git ls-files -- 20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx 20_insumos/auxiliares/listado_slep_2026.xlsx | wc -l | tr -d " "'` (R-18, R-19: el alta y el retiro por otra vía)
esperado: 1
`git log --format="%h %s" d61d3af..HEAD` (R-08, R-11, R-19)
esperado: 3 commits: `237785a` feat(insumos), `5ed5957` fix(trayectorias), `e2f4459` docs(encargo)
`git show --name-status --format= 237785a` (R-19)
esperado: `A` del directorio nuevo, `D` del listado y `M` de los cinco archivos editados de T2
`git show --name-status --format= 5ed5957` (R-11)
esperado: `M` de las dos rutas de T1

**Paso 3, invariantes** (comandos de §3 del encargo)
🔒1 `<MD5S r>`, `previos_md5` de `<SLEPS r>`, `<MOTOR r>` y la línea `Resultado:` de `<VTRAY r>` (de la regresión)
esperado: MD5S igual a MD5S f0; `previos_md5=f493dcddacf2b3f04caced138d82eaf6`; `resto_igual=TRUE sleps_previos_igual=TRUE`; `Resultado: 35 pruebas, 35 pasan, 0 fallan`
🔒2 `<ATRIB>`
esperado: 0 0
🔒3 `bash -c 'git -c core.quotePath=false diff --no-renames --name-status d61d3af HEAD | tr "\t" " " | command grep -v "50_documentacion/encargos/" | LC_ALL=C sort | paste -sd " " -'`
esperado: `A 20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx D 20_insumos/auxiliares/listado_slep_2026.xlsx M 30_procesamiento/30_construir_auxiliares.R M 30_procesamiento/36_funciones_trayectorias.R M 30_procesamiento/36_verificar_trayectorias.R M 50_documentacion/activa/50_datos_versionados_autorizados.md M 50_documentacion/activa/gobernanza_datos.md M 50_documentacion/activa/manifiesto_insumos.md M 50_documentacion/suite/documentar.R`
🔒4 `bash -c 'git diff --name-only d61d3af HEAD -- docs | wc -l | tr -d " "; git status --porcelain -- docs | wc -l | tr -d " "'`
esperado: 0 y 0

**Paso 4, alcance global** `bash -c 'git -c core.quotePath=false status --porcelain --no-renames --untracked-files=all | command grep -v -e "^?? 50_documentacion/encargos/202612/20261216_slep_2027_filtro/50_log.md$" -e "^?? 50_documentacion/encargos/202612/20261216_slep_2027_filtro/anexos/" | wc -l | tr -d " "'` y `<MD5 50_documentacion/encargos/202612/20261216_slep_2027_filtro/50_encargo.md>`
esperado: 0 y `00d13419b061220381ded9958fbf2797`

**Paso 6, control positivo**
`50_sonda_sleps.R` sobre `"${TMPDIR:-${TEMP:?}}/simce_s37_sleps_r.parquet"` con `plantar`
esperado: un `previos_md5` distinto de `f493dcddacf2b3f04caced138d82eaf6`
`50_sonda_motor.R` con `"${TMPDIR:-${TEMP:?}}/simce_s37_motor_f0.html"`, `"${TMPDIR:-${TEMP:?}}/simce_s37_motor_r.html"` y `plantar`
esperado: `resto_igual=FALSE sleps_previos_igual=FALSE`
`<RUT>` con `plantar`
esperado: `calces=1`
obtenido: BUILD r `rc 0`; últimas 5 líneas: `    DATA: 9 años, 74 entidades, 25197 filas en datos, 21504 en nube, 180 comunas (2.1 MB)` / `[36] Insertando datos en la plantilla...` / `[36] Escrito 40_salidas/trayectorias_traspasos.html (2.26 MB)` / `` / `=== 00_build.R: OK en 11 segundos ===` → PASA
obtenido: TAGREG r `rc 0` / `OK: 9/9 casos de .tests_agregar_ponderado() pasaron.` → PASA
obtenido: VMOTOR r `rc 0` / `Resultado: 12 pruebas, 12 pasan, 0 fallan (en 95 segundos)` → PASA
obtenido: VTRAY r `rc 0` / `Resultado: 35 pruebas, 35 pasan, 0 fallan` → PASA
obtenido: MD5S r `f09b1d799354 9727e0078e77 addd251f2e2e 582320ff7b86 2e770dfd00cd e0681b9e4864` → PASA
obtenido: SLEPS r `sleps: filas=3057 slep=45 previos_md5=f493dcddacf2b3f04caced138d82eaf6 nuevos_slep=9 nuevos_com=48 nuevos_rbd=720 nuevos_cod=201,502,504,602,703,806,1001,1308,1316 anios=2018,2020,2021,2024,2025,2026,2027` → PASA
obtenido: ALT r `alt: 2018 4 14 219|alt: 2020 3 11 163|alt: 2021 4 16 236|alt: 2024 4 27 210|alt: 2025 11 54 879|alt: 2026 10 46 630|alt: 2027 9 48 720` → PASA (las líneas de 2018 a 2026 iguales a ALT f0)
obtenido: MOTOR r `motor: resto_igual=TRUE sleps_previos_igual=TRUE previos=2337 nuevos_slep=9 nuevos_rbd=720` → PASA
obtenido: RUT r `rut: hojas=1 celdas=8720 calces=0 columnas_id=0` → PASA
dato: [ locale ] 0 líneas (build r)
obtenido: md5 en R `f09b1d7993542e8d4403dcb4f1467f39` y `e0681b9e486428a6ab3cc38e2c531cfc` → PASA (prefijos de MD5S)
obtenido: `00d13419b061220381ded9958fbf2797 52602cd9bc9b5acddeffe8c02589e6f7` → PASA
obtenido: `2026` → PASA
obtenido: `30_procesamiento/30_construir_auxiliares.R:4` / `50_documentacion/activa/50_datos_versionados_autorizados.md:2` / `50_documentacion/activa/gobernanza_datos.md:1` / `50_documentacion/activa/manifiesto_insumos.md:2` / `50_documentacion/suite/documentar.R:1` → PASA
obtenido: `30_procesamiento/30_construir_auxiliares.R:11` → PASA
obtenido: `1` → PASA (versionado el directorio nuevo, no el listado)
obtenido: `237785a feat(insumos): directorio de SLEP por comuna y SLEP con traspaso 2027 en el motor (D37-1, D37-2)` / `5ed5957 fix(trayectorias): el catalogo de la vista excluye las olas por traspasar (D37-3)` / `e2f4459 docs(encargo): slep_2027_filtro` → PASA
dato: `git ls-files` del alta y el retiro y `git log` corrieron en la misma tanda (EP-05).
obtenido: `237785a`: `A 20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx`, `D 20_insumos/auxiliares/listado_slep_2026.xlsx`, `M` de `30_construir_auxiliares.R`, `50_datos_versionados_autorizados.md`, `gobernanza_datos.md`, `manifiesto_insumos.md` y `documentar.R` → PASA
obtenido: `5ed5957`: `M 30_procesamiento/36_funciones_trayectorias.R`, `M 30_procesamiento/36_verificar_trayectorias.R` → PASA
obtenido: 🔒1 MD5S r igual a MD5S f0; `previos_md5=f493dcddacf2b3f04caced138d82eaf6`; `resto_igual=TRUE sleps_previos_igual=TRUE`; `Resultado: 35 pruebas, 35 pasan, 0 fallan` → PASA
obtenido: 🔒2 `0 0` → PASA
obtenido: 🔒3 `A 20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx D 20_insumos/auxiliares/listado_slep_2026.xlsx M 30_procesamiento/30_construir_auxiliares.R M 30_procesamiento/36_funciones_trayectorias.R M 30_procesamiento/36_verificar_trayectorias.R M 50_documentacion/activa/50_datos_versionados_autorizados.md M 50_documentacion/activa/gobernanza_datos.md M 50_documentacion/activa/manifiesto_insumos.md M 50_documentacion/suite/documentar.R` → PASA
obtenido: 🔒4 `0` y `0` → PASA
obtenido: alcance global `0` y `00d13419b061220381ded9958fbf2797` → PASA
obtenido: control de SLEPS `previos_md5=90ae953e0eb306d2c655b5a53dbfac37` (distinto de `f493dcddacf2b3f04caced138d82eaf6`) → PASA (la sonda distingue un nombre previo alterado)
obtenido: control de MOTOR `motor: resto_igual=FALSE sleps_previos_igual=FALSE previos=2337 nuevos_slep=9 nuevos_rbd=720` → PASA (la sonda distingue una cifra y un nombre previos alterados)
obtenido: control de RUT `rut: hojas=1 celdas=8721 calces=1 columnas_id=0` → PASA

**Paso 7, hallazgos**

| id | afirmación | comando de re-derivación | esperado | obtenido | severidad | acción | commit | re-verificación |
|---|---|---|---|---|---|---|---|---|
| R-01, R-02, R-08 | punto de partida, árbol y commit del encargo | `git log --format="%h %s" d61d3af..HEAD` | 3 commits sobre `d61d3af` | iguales | ninguna | ninguna | no aplica | no aplica |
| R-03, R-05 | md5 de las sondas; sonda de entorno | sección FASE 0 (H3 y entorno, sin re-derivación propia: las sondas corrieron en FASE R con salidas iguales a las de T2) | iguales a §10; 8/0 | iguales | ninguna | ninguna | no aplica | no aplica |
| R-04, R-07 | md5 del xlsx y del encargo | `tools::md5sum` | `52602cd9...`, `00d13419...` | iguales | ninguna | ninguna | no aplica | no aplica |
| R-06, R-10, R-14 | build, baterías y md5 de intermedios y vista | regresión completa y `tools::md5sum` | rc 0, 9/9, 12/12, 35/35, MD5S f0 | iguales | ninguna | ninguna | no aplica | no aplica |
| R-09, R-11 | cambio de T1 y su commit | `git show --name-status 5ed5957` | 2 rutas `M` | iguales | ninguna | ninguna | no aplica | no aplica |
| R-12 | RUT del xlsx nuevo | `<RUT>` y control `plantar` | `calces=0`; `calces=1` | iguales | ninguna | ninguna | no aplica | no aplica |
| R-13, R-20 | textos del código y de la documentación de T2 | `git grep -c` | 4/2/1/2/1 y 11 | iguales | ninguna | ninguna | no aplica | no aplica |
| R-14 | sin aviso de `ANIO_EN_CURSO` | `Rscript -e "cat(format(Sys.Date(), \"%Y\"))"` | 2026 | 2026 | ninguna | ninguna | no aplica | no aplica |
| R-15, R-16, R-17 | catálogo con los 9 SLEP de 2027 y previos intactos | `<SLEPS r>`, `<ALT r>`, `<MOTOR r>` | 3057/45/9/48/720, `previos_md5` igual, `TRUE TRUE` | iguales | ninguna | ninguna | no aplica | no aplica |
| R-18, R-19 | retiro y alta; commit de T2 | `git ls-files` de las dos rutas y `git show --name-status 237785a` | 1; `A`, `D` y cinco `M` | iguales | ninguna | ninguna | no aplica | no aplica |
| R-21 | alcance global | paso 4 y 🔒3 | 0 y las 9 rutas | iguales | ninguna | ninguna | no aplica | no aplica |
| R-22 a R-25 | invariantes 1 a 4 | paso 3 | §3 del encargo | PASA los cuatro | ninguna | ninguna | no aplica | no aplica |
| R-26 | lecturas previas al testigo | sección FASE 0 y `simce_s37_lecturas.txt` | declaradas | una llamada de la shell con `ls` y la lectura del encargo agrupadas, más la lectura del encargo con la herramienta | ADVIERTE | registrada (EP-01); sin efecto sobre la meta | no aplica | no aplica |
| R-27 | errores propios de forma | secciones de fase | ninguno | 5 (EP-01 a EP-05: tandas con más de una medición o con una edición del log) | ADVIERTE | registrados; ninguno cambió un resultado | no aplica | no aplica |
| R-28 | textos de `30_construir_auxiliares.R` que el encargo no manda cambiar | lectura del archivo en `237785a` | sin textos desfasados | el inciso (b) de 4.2 dice «administran sus establecimientos desde este año», que no describe a los SLEP de 2027 | ADVIERTE | no se toca (§5 T2 paso 2: «nada más cambia»); nota para el revisor | no aplica | no aplica |

**Paso 8, ciclo de reparación:** no se abrió (0 hallazgos REPARA).
**Paso 9, prohibiciones:** ningún criterio, tolerancia ni esperado se ajustó; ningún ALCANCE ampliado; ningún 🔒 tocado; ninguna evidencia editada.
**Paso 10, veredicto global:** `APROBADO CON ADVERTENCIAS` (0 BLOQUEA, 0 REPARA, 3 ADVIERTE: R-26, R-27, R-28), con los tres controles positivos del paso 6 disparando.
dato: fin 2026-12-16T14:07:03+00:00

- **Estado:** completada.
- **Commits:** ninguno.
- **Cambios sustantivos:** ninguno (fase de solo lectura; escribió `anexos/50_R_inventario.txt`).
- **Alcance:** el log y `anexos/50_R_inventario.txt`, más archivos `simce_s37_` del temporal ⊆ ALCANCE de FASE R; md5 del encargo igual al de la ficha.
- **Regresión:** BUILD r rc 0; TAGREG 9/9; VMOTOR 12/12; VTRAY 35/35; MD5S, SLEPS, ALT, MOTOR y RUT con los esperados de T2.
- **Subagentes:** sin subagentes.
- **Bugs:** ninguno.
- **Decisiones autónomas:** la re-derivación del aviso de `ANIO_EN_CURSO` se hizo midiendo el año del sistema en R, en lugar de `git grep` sobre la salida del build, que no está versionada (alternativa descartada: `git grep --no-index` sobre el temporal; reversible).
- **Errores propios:**
  - EP-05: `git ls-files` del alta y el retiro y `git log` corrieron en la misma tanda; costo: ninguno.
- **Defectos del encargo:** ninguno.
- **Fricciones de entorno:** ninguna.
- **Intervenciones humanas:** ninguna observable.
- **Dudas:** ninguna.

## Cierre

**FASE L, paso 1** `<ARBOL>`
esperado: 0
obtenido: 0 → PASA
dato: `hash_final` `git rev-parse --short HEAD` → `237785a`; `fin` `bash -c 'TZ=America/Santiago date -Iseconds'` → `2026-12-16T14:07:53+00:00` (escrito después: FASE L)

1. **Resumen de la sesión:** entró el encargo `slep_2027_filtro` (los SLEP con traspaso 2027 al filtro SLEP del motor, leídos del directorio de SLEP por comuna del 2026-11-26). Cuatro secciones de fase (FASE 0, T1, T2, FASE R) más FASE L. T1 completada (`5ed5957`): la vista de trayectorias y su batería excluyen del catálogo los años de las olas por traspasar. T2 completada (`237785a`): el paso 30 lee el directorio nuevo y la rama prospectiva toma los traspasos hasta `ANIO_EN_CURSO + 1`; el catálogo suma 9 SLEP, 48 comunas y 720 RBD de 2027 sin cambiar las 2337 filas previas; el listado sale del repo y el directorio entra (D37-4). FASE R: `APROBADO CON ADVERTENCIAS`. (escrito después: FASE L)
2. **Inventario de commits** (`git log e2f4459..HEAD --oneline`, más el punto de retorno) (escrito después: FASE L):
   - `e2f4459` docs(encargo): slep_2027_filtro (FASE 0, hash_inicial)
   - `5ed5957` fix(trayectorias): el catalogo de la vista excluye las olas por traspasar (D37-3) (T1)
   - `237785a` feat(insumos): directorio de SLEP por comuna y SLEP con traspaso 2027 en el motor (D37-1, D37-2) (T2)
   - ningún `fix(auditoria)`; el commit `docs(log)` de este log se anota en el reporte.
3. **Auditoría (FASE R):** tabla en la sección de FASE R (pasos 7 y 10), referenciada y no copiada; veredicto `APROBADO CON ADVERTENCIAS`; BLOQUEA 0, REPARA 0, ADVIERTE 3 (R-26, R-27, R-28); reparados 0; abiertos 0; los controles positivos de SLEPS, MOTOR y RUT dispararon.
4. Verificación de invariantes (FASE R):
   - 🔒1 las cifras que ya se publican no cambian: PASA (MD5S r igual a MD5S f0; `previos_md5=f493dcddacf2b3f04caced138d82eaf6` igual a FASE 0; `resto_igual=TRUE sleps_previos_igual=TRUE`; VTRAY `Resultado: 35 pruebas, 35 pasan, 0 fallan`, igual a su línea base)
   - 🔒2 sin atribución: PASA (`0 0`)
   - 🔒3 solo cambian los archivos de T1 y T2, el expediente y el índice: PASA (las 9 rutas completas de §3)
   - 🔒4 nada de publicación, `docs/` intacto: PASA (`0` y `0`)
5. **Decisiones del usuario:** D37-1 (fuente canónica: el directorio del 2026-11-26, año de `agno_mes_traspaso_educ`), D37-2 (`ANIO_EN_CURSO <- 2026L` y las dos ramas), D37-3 (la vista de trayectorias no cambia) y D37-4 (`git rm` del listado y `git add -f` del directorio), aplicadas en T1 y T2. La confirmación literal de D37-4 estaba en el mensaje de lanzamiento; T2 procedió bajo esa decisión explícita del titular. Ningún gate nuevo durante la sesión.
6. **Cifras críticas:** intactas las publicadas. MD5S `f09b1d799354 9727e0078e77 addd251f2e2e 582320ff7b86 2e770dfd00cd e0681b9e4864` en FASE 0, T1, T2 y FASE R; `previos_md5` `f493dcddacf2b3f04caced138d82eaf6` en FASE 0, T1, T2 y FASE R. MOTOR antes (f0 contra sí mismo) `motor: resto_igual=TRUE sleps_previos_igual=TRUE previos=2337 nuevos_slep=0 nuevos_rbd=0`; después (f0 contra r) `motor: resto_igual=TRUE sleps_previos_igual=TRUE previos=2337 nuevos_slep=9 nuevos_rbd=720`. El catálogo pasa de 2337 a 3057 filas y de 36 a 45 SLEP.
7. **Dudas y pendientes:**
- duda: el inciso (b) de 4.2 de `30_construir_auxiliares.R` sigue diciendo que los SLEP prospectivos «administran sus establecimientos desde este año», lo que no describe a los SLEP de 2027 (R-28). ¿Se reescribe ese comentario en un encargo posterior (sí: cambio de comentario, sin efecto en cifras; no: queda como está)? No bloquea nada de este encargo.
8. **Registro de errores** (escrito después: FASE L; EP-06 y EP-07 se registran solo aquí):

| id | origen | tipo | fase | cita | que_ocurrio | que_debio_decir | costo | escapo_a | patron | gatillo | regla_propuesta |
|---|---|---|---|---|---|---|---|---|---|---|---|
| EP-01 | ejecucion | lectura_agrupada | FASE 0 | §0.3 «una llamada por lectura»; «la siguiente imprime a la terminal» | una llamada de la shell con `cd`, `ls` del expediente y la lectura del encargo; la llamada de las rutas corrió en la misma tanda que el testigo | una lectura por llamada; las rutas después del testigo | ninguno | no_aplica | otro | primera llamada de la sesión | leer el encargo con la herramienta de lectura antes de cualquier llamada a la shell |
| EP-02 | ejecucion | medicion_en_tanda | FASE 0 | §0 ENTORNO «una llamada por medición» | `git add` y `<STAGED>` del paso 4 en la misma tanda | `<STAGED>` en una llamada posterior al `git add` | ninguno | no_aplica | otro | staging y verificación seguidos | una llamada por respuesta de la herramienta cuando una depende de otra |
| EP-03 | ejecucion | medicion_en_tanda | FASE T1 | §0 PRE-REGISTRO (tanda aparte) | la línea `dato: inicio` de T1 se anexó en la misma tanda que la medición del paso 0 | la edición del log y la medición en tandas distintas | ninguno | no_aplica | otro | apertura de sección y paso 0 seguidos | anexar la apertura y el `esperado:` en una edición y medir en la respuesta siguiente |
| EP-04 | ejecucion | medicion_en_tanda | FASE T1 | §0 PRE-REGISTRO (tanda aparte) | el `esperado:` de Alcance y Commit T1 se anexó en la misma tanda que `<PRECOMMIT>` | el `esperado:` en una edición anterior a la tanda que mide | ninguno | no_aplica | otro | `obtenido:` y siguiente `esperado:` en una sola edición | separar la edición del log de la medición siguiente |
| EP-05 | ejecucion | medicion_en_tanda | FASE R | §0 ENTORNO «una llamada por medición» | `git ls-files` del alta y el retiro y `git log` en la misma tanda | una medición por tanda | ninguno | no_aplica | otro | dos re-derivaciones cortas seguidas | una medición por respuesta de la herramienta |
| EP-06 | ejecucion | lectura_agrupada | FASE 0 | §0 ENTORNO «una llamada por medición y una por lectura» | el chequeo de rutas personales y el `wc -l` de `anexos/50_0_entorno.txt` en una llamada | dos llamadas | ninguno | no_aplica | otro | chequeo auxiliar de un anexo | un comando por llamada aunque la medición sea auxiliar |
| EP-07 | ejecucion | lectura_agrupada | FASE R | §0 ENTORNO «una llamada por medición y una por lectura» | `wc -l` y `md5sum` del inventario en una llamada | dos llamadas | ninguno | no_aplica | otro | md5 y líneas de un anexo para el log | un comando por llamada aunque la medición sea auxiliar |
| DP-01 | protocolo | costo_desproporcionado | FASE 0 | §0 ENTORNO «una llamada por medición y una por lectura (también en H1, H2 y H3…)» | H1 y H2 se corrieron en 10 llamadas (6 y 4) con salidas fijas de una línea; ninguna intercaló salidas ni cambió un resultado | H1 y H2 en un `.sh` por grupo, con las salidas una por línea | llamadas_extra 8 | no_aplica | otro | hipótesis de partida de una línea cada una | permitir un `.sh` por grupo de hipótesis de solo lectura con salida de una línea por comando |

9. **Notas para el revisor:** (a) falta la revisión visual del filtro SLEP en `40_salidas/motor_comparacion.html` (un SLEP de 2027, por ejemplo Los Cerezos o Valle Cachapoal, con sus comunas y su marca de prospectivo): esta sesión midió el catálogo y el JSON, no la interfaz. (b) La rama prospectiva incluye ahora 19 SLEP (10 de 2026 y 9 de 2027), según el mensaje del build T2. (c) El comentario del inciso (b) de 4.2 (duda de arriba, R-28). (d) `ANIO_EN_CURSO` se actualiza a mano cada año; el aviso solo dispara si el año del sistema difiere. (e) Al hacer push, `git diff --stat origin/main..HEAD` mostrará el `.xlsx` nuevo: es el dato autorizado de D37-4. (f) Los conteos `20261126_directorio_slep_total_comuna` 4/2/1/2/1 y `ANIO_EN_CURSO` 11 de FASE R se pre-registraron desde la lectura de las ediciones propias. (escrito después: FASE L)
10. **Estado de cierre:** commiteados en local `e2f4459`, `5ed5957` y `237785a`, más `docs(log)` (su hash va en el reporte). No se publica: sin push y sin copia a `docs/`. Queda al titular la revisión visual del filtro, la copia a `docs/`, el push y la duda del comentario.
11. **Calidad del encargo:** ninguna fila de origen `encargo` en el registro.
12. **Fricciones de entorno:** ninguna fila de origen `entorno` en el registro (el offset `+00:00` de `date` es la fricción conocida del encargo, registrada como `dato:`).
13. **Intervenciones y tiempos:** ninguna denegación ni mensaje del titular durante la ejecución (los diálogos aprobados no son observables; hubo avisos automáticos del entorno pidiendo estado, que no son del titular); `espera_humana_min` `no_medible`. Inicio `2026-12-16T13:49:26+00:00`, fin `2026-12-16T14:07:53+00:00`, duración 18 min; estimación sin base. Suma de las secciones: FASE 0 4 min 59 s, T1 1 min 45 s, T2 5 min 16 s, FASE R 4 min 53 s; total 16 min 53 s (duración activa 17 min; sin fila `entorno` de tipo `pausa`). Compactaciones de contexto: 0. Sondeo del protocolo: la regla de una llamada por medición costó 8 llamadas extra en H1 y H2 sin evitar un riesgo real (DP-01); la regla de la tanda aparte para el pre-registro sí protege contra un `esperado:` escrito después de ver la salida, y sus cuatro incumplimientos (EP-02 a EP-05) no cambiaron ningún resultado porque los esperados venían literales del encargo. (escrito después: FASE L)

**FASE L, paso 5** `bash -c 'Rscript --no-init-file "${HERRAMIENTAS_DEV_PATH:?}/encargos_autonomos/98_indexar_encargos.R" --repo=. --validar=50_documentacion/encargos/202612/20261216_slep_2027_filtro/50_log.md; echo "rc $?"'`
esperado: rc 0

**FASE L, paso 6** `<PRIVACIDAD>`
esperado: rc 1 y rc 1
obtenido: `valida 50_documentacion/encargos/202612/20261216_slep_2027_filtro` / `rc 0` → PASA (primer intento, sin reintento)
obtenido: `rc 1` / `rc 1` → PASA (sin rutas personales, raya larga ni RUT en el log ni en los anexos `.txt`)
dato: lectura del log y de `anexos/50_R_inventario.txt`: sin filas de datos, RBD ni nombres de personas o establecimientos; solo nombres y códigos de SLEP (escrito después: FASE L)

**FASE L, paso 7** (exento de pre-registro; medido después de anexar el `obtenido:` del paso 6 y antes de este bloque)
dato: permisos `-rw-r--r--`; `wc -l` 470; `head -1` `---`; termina en salto de línea `1`; `^### FASE` 4 (FASE 0, T1, T2, FASE R); `^esperado:` 68 más `^- faltante: esperado de` 0, igual a `^obtenido:` 68; `^## J` 1. Sin faltantes.
dato: `medir.R --revisar` → `esperado: 68 | medidos: 0 | sin_medir: 68 | escrito_despues: 12 | obtenido: 68`, `rc 1` (los 68 `sin_medir` son la excepción declarada en §0 PRE-REGISTRO: el encargo no usa `medir.R` para medir)

**FASE L, paso 8** `git add --` del log y de `anexos/50_R_inventario.txt`; `98_indexar_encargos.R --repo=. --escribir`; `git add --` del índice si cambió; `<STAGED>`; `git commit -m "docs(log): slep_2027_filtro" -- <lista>` (una llamada por comando); sus mediciones van solo al reporte.
