---
expediente: 50_documentacion/encargos/202612/20261218_avances_y_alertas
repo: slep_simce_adecuado
protocolo: "v1.16"             # versión del esquema, entre comillas
encargo_md5: "ab54af7a7d47045034df91dda4f4a483"
origen: ninguno
inicio: 2026-12-18T17:00:43+00:00
fin: 2026-12-18T17:17:12+00:00
hash_inicial: "b18146e"
hash_final: "d5f2ad9"
auditoria_redaccion: {nivel: 2, puntaje: 3, rondas: 1, bloquea: 1, corregir: 17, menor: 25, menor_abiertos: 4, completa: "si"}
resultado_meta: cumplida
tareas: {completadas: 2, congeladas: 0, no_ejecutadas: 0}
fase_r: {veredicto: "APROBADO CON ADVERTENCIAS", bloquea: 0, repara: 0, advierte: 1, reparados: 0}
invariantes: {pasa: 4, total: 4}
errores_por_origen: {ejecucion: 2, encargo: 0, protocolo: 0, entorno: 0}
dudas_abiertas: 0
intervenciones_humanas: 0
compactaciones_contexto: {n: 0, fases: []}
subagentes: {opus: 0, intermedios: 0}
ejecucion: {celda: "C-COD", modelo: "claude-opus-5-5", esfuerzo: "high", orquestacion: "secuencial"}
tiempos: {estimacion_min: "sin_base", duracion_min: 16, espera_humana_min: 0, duracion_activa_min: 16, desvio_estimacion: "no_medible"}
push: "no"
---

# Log · avances_y_alertas

- **Meta:** que el motor tenga la pestaña «Avances y alertas» aprobada por el titular (D37-9): reglas y cifras del resumen calculadas en R en `10_utils/10_alertas.R` nuevo, con `.tests_alertas()`, y un bloque `alertas` nuevo del JSON del motor sin cambiar ningún otro bloque; la pestaña en el menú (`#alertas`); el selector de nivel «Básica» y «Media» en las tres pantallas del motor; la batería del motor suma M14, M15 y M16 (16 pruebas) y M4 mide `#alertas`; se corrige el comentario «94 %» de la vista; dos parches verificados por la sesión redactora; commits locales, sin push y sin copiar a `docs/`.
- **Fecha:** 2026-12-18.
- **Repo y rama:** `slep_simce_adecuado`, `main` (declarados por el encargo; se miden en H1).
- **EXPEDIENTE:** `50_documentacion/encargos/202612/20261218_avances_y_alertas` · **ORIGEN:** `ninguno`.
- **ENTORNO:** Claude Code en la estación Windows del titular (`estacion_windows`), Git Bash, lanzado en la raíz de `slep_simce_adecuado`; titular presente de punta a punta, sin FASE −1; sin red (ningún `fetch`, `pull` ni `push`).
- **EJECUCIÓN:** celda C-COD; modelo claude-opus-5-5; esfuerzo high; orquestación secuencial; subagentes 0, total 0. Orquestación real de la sesión: secuencial, sin subagentes.
- **ESTIMACIÓN:** sin base (n < 5).
- **AUDITORÍA DE REDACCIÓN:** nivel 2 (puntaje 3: C1, C8); 1 ronda; anexo del encargo.
- **Grafo:** T1 → T2.
- **Plan de concurrencia:** sin subagentes (por contrato).
- **Topes:** 3 intentos por bug; 0 ciclos de reparación en FASE R; 1 reintento por comando con falla transitoria (lock de git, arranque de Chrome).

## J. Juicio
- Meta y resultado: pestaña «Avances y alertas» del motor con sus reglas y cifras en R (`10_alertas.R`, 16 casos), bloque `alertas` nuevo sin cambiar otro bloque, menú `#alertas`, selector «Básica» y «Media», batería del motor en 16 pruebas, «94%» en la vista; commits locales sin push ni `docs/` → cumplida.
- Estado por tarea: T1 completada (1c217b6) · T2 completada (d5f2ad9)
- Commits: 2 en b18146e..d5f2ad9 (`git log --oneline --first-parent`; sin contar `docs(encargo)`, que es hash_inicial, ni `docs(log)`), de los cuales 0 fix(auditoria).
- Auditoría (FASE R): APROBADO CON ADVERTENCIAS; hallazgos B/R/A = 0/0/1; reparados 0; abiertos 0 (ninguno).
- Auditoría de redacción: nivel 2 (puntaje 3); rondas 1; BLOQUEA/CORREGIR/MENOR = 1/17/25; MENOR abiertos 4.
- Invariantes: 4/4 PASA; FALLA: ninguno.
- Cifras críticas: intactas las existentes (MD5S igual en FASE 0 y FASE R, `943b2de6bfaa f917586bfcec addd251f2e2e 582320ff7b86 2e770dfd00cd d750db61bace`; BLOQUES solo `alertas` nuevo); nuevas como estaba previsto (D37-9): ALERTAS `coinciden TRUE` (SLEP Costa Central 60 15 13 3 7, tarjetas 8 1 2 3 13 19; país 3886, 10.4 y 10.6); TEXTOS `motor 1 1 2 0 vista 1 0`; TRAY da46d8aed288b76ccea9a9a89f48dbfd.
- Decisiones autónomas de mayor riesgo: ninguna (los parches se aplicaron tal cual).
- Desviaciones respecto del encargo: el paso 0 y la lectura del parche de T2 en una tanda (EP-01); una edición del log y una medición en una tanda (EP-02).
- Calidad del encargo: 0 defectos; ninguno.
- Dudas abiertas: 0; ninguna.
- Errores propios: 2 registrados (EP-01 y EP-02); ninguno costó más de un turno.
- Qué debe verificar el revisor por sí mismo: la revisión visual de `40_salidas/motor_comparacion.html#alertas` a 1280 px y 375 px (franja, resumen del SLEP Costa Central, tarjetas y filtro, bloque fijo, recuadro del gráfico, CSV, panel de uso, nombre que abre la comparación, «Básica | Media») y el menú en `40_salidas/trayectorias_traspasos.html`.
- No publicado / queda al usuario: push retenido y copia a `docs/` pendiente; revisión visual de las dos salidas.
- Ejecución: celda C-COD; modelo claude-opus-5-5; esfuerzo high; orquestación secuencial; subagentes 0, por contrato; estimado sin base; duración 00:16 (ficha; activa 16); compactaciones de contexto 0.

## Registro por fase

### FASE 0: log, punto de retorno y línea base

dato: inicio 2026-12-18T17:00:43+00:00
dato: offset `+00:00` de `date` en Git Bash: fricción conocida del encargo, registrada tal cual.
dato: mktemp `bash -c 'mktemp "${TMPDIR:-${TEMP:?}}/simce_s37d_inicio_XXXXXX" > /dev/null && echo mktemp_ok'` → `mktemp_ok` (esperado `mktemp_ok`); primera llamada a la shell de la sesión (escrito después: paso 0)
dato: testigo `bash -c 'test "$(pwd -P)" = "$(cd "$(git rev-parse --show-toplevel)" && pwd -P)" && test -f 00_build.R && printf "testigo s37d\n" > "${TMPDIR:-${TEMP:?}}/simce_s37d_testigo.txt" && echo raiz_ok'` → `raiz_ok` (esperado `raiz_ok`), en la respuesta siguiente al mktemp (escrito después: paso 0)
dato: llamada de las rutas corrida en la respuesta siguiente al testigo (`cygpath -w` de la raíz, del temporal y del kit); salida solo a la terminal (escrito después: paso 0)
dato: herramientas de lectura, edición (`testigo s37d` → `testigo s37d editado`) y escritura ejercidas sobre `"${TMPDIR:-${TEMP:?}}/simce_s37d_testigo.txt"` y `"${TMPDIR:-${TEMP:?}}/simce_s37d_lecturas.txt"` sin denegación (escrito después: paso 0)
dato: lecturas previas al testigo (`"${TMPDIR:-${TEMP:?}}/simce_s37d_lecturas.txt"`): el encargo, completo, con la herramienta de lectura; `CLAUDE.md` lo cargó el entorno (escrito después: paso 0)
dato: lecturas entre las rutas y la creación del log: el log de `<EXP2>` completo (modelo de forma) con la herramienta de lectura; encabezados de `<PROT>` con `command grep -nE` (con `| head -150`); `<PROT>` L1765-2184 (§4 a §4.4) con la herramienta de lectura; una llamada a `date` para la marca de inicio (escrito después: paso 0)

**H1** `bash "${TMPDIR:-${TEMP:?}}/simce_s37d_h1.sh"` (los seis comandos de §4 paso 2, una salida por línea)
esperado: slep_simce_adecuado / 64e3fdb / 64e3fdb / main / 0 / 0

**Árbol** `bash -c 'git -c core.quotePath=false status --porcelain --untracked-files=all | LC_ALL=C sort'`
esperado: exactamente las 8 líneas `??` de §4 paso 2: `50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md`; del expediente `50_encargo.md`, `50_log.md`, `anexos/50_0_entorno_esperado.txt`, `anexos/50_T1_parche.txt`, `anexos/50_T2_parche.txt`, `anexos/50_sonda_alertas.R`, `anexos/50_sonda_motor_bloques.R`

**H3** `bash "${TMPDIR:-${TEMP:?}}/simce_s37d_h3.sh"` (las dos líneas de §4 paso 2)
esperado: `81b4deb1d12c0718cc29d6bdf328d3e0 078c9578ab65fec87b9f4d7b2f74603e 7f8b757db3da00116f78459e0509c574 3524252ee2435781ae34736267e2e185 149549ca0268d1e3cb52eb37f61f761c` / `b5742822a0d98eefdf28421e1ca7c6a4`

**H2** `bash -c 'command -v Rscript >/dev/null && test -n "${HERRAMIENTAS_DEV_PATH:-}" && test -f "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/98_indexar_encargos.R"; echo $?'`
esperado: 0 (distinto va como duda; no detiene)

**BASE f0** `<BASE f0>`; después `bash -c 'test -e 10_utils/10_alertas.R; echo $?'`
esperado: `be92384a5228f9ae07c02075f808d4d3 819300f8dac6f3c8b32a3672e88bba65 16fb9ddf424998113c58345864f327dc c8e97be7b96aa983cf71ba47b6243b85 6fd5940b9bed2572858b3057d2197ba5 ffce0079cb9ff6cc0b4ac519b539b44a a4efdbe89fe184ab0035c8071130e3aa`
esperado: 1 (`10_utils/10_alertas.R` no existe)

**Parches** `bash -c 'git apply --check 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_T1_parche.txt; echo "rc $?"; git apply --check 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_T2_parche.txt; echo "rc $?"'`; después `bash -c 'git apply --numstat 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_T1_parche.txt | tr "\t" " " | paste -sd "#" -; git apply --numstat 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_T2_parche.txt | tr "\t" " "'`
esperado: rc 0 / rc 0
esperado: `408 0 10_utils/10_alertas.R#2 2 10_utils/10_html.R#4 2 30_procesamiento/33_fragmento_sitio.html#13 1 30_procesamiento/33_generar_html.R#705 17 30_procesamiento/33_motor_template.html#225 8 30_procesamiento/33_verificar_motor.R#1 1 30_procesamiento/36_trayectorias_template.html` / `25 3 README.md`

**Entorno** `bash -c 'Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/sonda_entorno.R" --variables=HERRAMIENTAS_DEV_PATH,CLAUDE_CODE_EFFORT_LEVEL,CLAUDE_CODE_SUBAGENT_MODEL --esperado=50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_0_entorno_esperado.txt > 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_0_entorno.txt 2>&1; echo "rc $?"; tail -n 1 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_0_entorno.txt | tr -d "\r"'`
esperado: rc 0 y `comparadas: 8 | difieren: 0` (distinto va como duda con la clave que difiere; no detiene)

**Indexador** (dos llamadas, solo `dato:`, ejercen el permiso) `bash -c 'Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/98_indexar_encargos.R" --repo=. --validar=50_documentacion/encargos/202612/20261218_simbologia_2014/50_log.md > /dev/null 2>&1; echo "rc $?"'`; ídem con `--resumen=`

**Línea base** (una llamada por comando, en este orden)
`<MD5S pre>` (solo `dato:`)
`<BUILD f0>`
esperado: rc 0
`<TAGREG f0>`
esperado: rc 0 y `OK: 9/9 casos de .tests_agregar_ponderado() pasaron.`
`<MD5S f0>` (solo `dato:`; línea base de 🔒1; distinto de `<MD5S pre>` va además como duda)
`<TRAY f0>`
esperado: f8f031324e04e888f4d56c3787b37c10
`bash -c 'cp 40_salidas/motor_comparacion.html "${TMPDIR:-${TEMP:?}}/simce_s37d_motor_f0.html" && echo ok'`
esperado: ok
`<TEXTOS f0>` (`bash "${TMPDIR:-${TEMP:?}}/simce_s37d_textos.sh"`)
esperado: motor 0 0 0 0 vista 0 1
`<VMOTOR f0>` (no detiene; línea base; duración como `dato:`, y más de 400 s va como duda)
esperado: rc 0 y `Resultado: 13 pruebas, 13 pasan, 0 fallan` (la duración no se compara)
`<VTRAY f0>`
esperado: rc 0 y `Resultado: 36 pruebas, 36 pasan, 0 fallan`

obtenido: H1 `slep_simce_adecuado` / `64e3fdb` / `64e3fdb` / `main` / `0` / `0` → PASA
obtenido: árbol, las 8 líneas `??` esperadas, ninguna otra → PASA
obtenido: H3 `81b4deb1d12c0718cc29d6bdf328d3e0 078c9578ab65fec87b9f4d7b2f74603e 7f8b757db3da00116f78459e0509c574 3524252ee2435781ae34736267e2e185 149549ca0268d1e3cb52eb37f61f761c` / `b5742822a0d98eefdf28421e1ca7c6a4` → PASA
obtenido: H2 `0` → PASA
obtenido: BASE f0 `be92384a5228f9ae07c02075f808d4d3 819300f8dac6f3c8b32a3672e88bba65 16fb9ddf424998113c58345864f327dc c8e97be7b96aa983cf71ba47b6243b85 6fd5940b9bed2572858b3057d2197ba5 ffce0079cb9ff6cc0b4ac519b539b44a a4efdbe89fe184ab0035c8071130e3aa` → PASA
obtenido: `test -e 10_utils/10_alertas.R` `1` → PASA
obtenido: parches `rc 0` / `rc 0` → PASA
obtenido: numstat `408 0 10_utils/10_alertas.R#2 2 10_utils/10_html.R#4 2 30_procesamiento/33_fragmento_sitio.html#13 1 30_procesamiento/33_generar_html.R#705 17 30_procesamiento/33_motor_template.html#225 8 30_procesamiento/33_verificar_motor.R#1 1 30_procesamiento/36_trayectorias_template.html` / `25 3 README.md` → PASA
obtenido: entorno `rc 0` / `comparadas: 8 | difieren: 0` → PASA
dato: `claude: 2.1.352`; `var.CLAUDE_CODE_SUBAGENT_MODEL: ausente` (`command grep -E` sobre `anexos/50_0_entorno.txt`)
dato: indexador `--validar` `rc 0`; `--resumen` `rc 0`
dato: MD5S pre `943b2de6bfaa f917586bfcec addd251f2e2e 582320ff7b86 2e770dfd00cd d750db61bace`
obtenido: BUILD f0 `rc 0`; últimas 5 líneas: `    DATA: 9 años, 71 entidades, 24515 filas en datos, 21504 en nube, 180 comunas (2.0 MB)` / `[36] Insertando datos en la plantilla...` / `[36] Escrito 40_salidas/trayectorias_traspasos.html (2.23 MB)` / `` / `=== 00_build.R: OK en 11 segundos ===` → PASA
dato: [ locale ] 0 líneas (`bash -c 'command grep -c "\[ locale \]" "${TMPDIR:-${TEMP:?}}/simce_s37d_build_f0.txt"'` → `0`, rc 1 sin coincidencias, medido antes de escribir esta línea)
obtenido: TAGREG f0 `rc 0` / `OK: 9/9 casos de .tests_agregar_ponderado() pasaron.` → PASA
dato: MD5S f0 `943b2de6bfaa f917586bfcec addd251f2e2e 582320ff7b86 2e770dfd00cd d750db61bace` (igual a MD5S pre; línea base de 🔒1)
obtenido: TRAY f0 `f8f031324e04e888f4d56c3787b37c10` → PASA
obtenido: copia del motor `ok` → PASA
obtenido: TEXTOS f0 `motor 0 0 0 0 vista 0 1` → PASA
obtenido: VMOTOR f0 `rc 0` / `Resultado: 13 pruebas, 13 pasan, 0 fallan (en 103 segundos)` → PASA
dato: duración de VMOTOR f0 103 s (bajo 400 s: sin duda)
obtenido: VTRAY f0 `rc 0` / `Resultado: 36 pruebas, 36 pasan, 0 fallan` → PASA

**Paso 3** `bash -c 'md5sum "50_documentacion/encargos/202612/20261218_avances_y_alertas/50_encargo.md" | cut -d" " -f1'` → `encargo_md5` (`dato:`)

**Paso 4** (una llamada por comando) `git add -- <las 7 rutas>`; `<STAGED>`; `git commit -m "docs(encargo): avances_y_alertas" -- <las 7 rutas>`; `git rev-parse --short HEAD` (`hash_inicial`); `<ARBOL>`
esperado: STAGED, una por línea, `A 50_documentacion/encargos/202612/20261218_avances_y_alertas/` + `50_encargo.md`, `anexos/50_0_entorno.txt`, `anexos/50_0_entorno_esperado.txt`, `anexos/50_T1_parche.txt`, `anexos/50_T2_parche.txt`, `anexos/50_sonda_alertas.R`, `anexos/50_sonda_motor_bloques.R`; commit rc 0; ARBOL 1 (`<DEC>`, que entra en T2)
dato: encargo_md5 `ab54af7a7d47045034df91dda4f4a483` (igual al md5 del mensaje de lanzamiento); `auditoria_redaccion` copiada del anexo a la ficha (nivel 2, puntaje 3, rondas 1; BLOQUEA 1, CORREGIR 17, MENOR 25; MENOR abiertos 4; condición completa)
obtenido: STAGED = las 7 líneas `A` esperadas; commit `rc 0`, `[main b18146e] docs(encargo): avances_y_alertas`, 7 archivos, 2847 inserciones; `hash_inicial` `b18146e`; ARBOL `1` → PASA
dato: fin 2026-12-18T17:05:28+00:00

- **Estado:** completada.
- **Commits:** `b18146e` docs(encargo): avances_y_alertas.
- **Cambios sustantivos:** ninguno sobre código; el log creado, la línea base tomada y el punto de retorno fijado.
- **Verificación:** los pares `esperado:`/`obtenido:` de arriba; todos PASA.
- **Alcance:** el log, `anexos/50_0_entorno.txt`, archivos `simce_s37d_` del temporal y el commit `docs(encargo)` de las 7 rutas; el build escribió en `40_salidas/` (ignorado; `<ARBOL>` `1`, `<DEC>`). ⊆ ALCANCE de FASE 0. md5 del encargo `ab54af7a7d47045034df91dda4f4a483` (ficha).
- **Regresión:** línea base tomada (BUILD rc 0, TAGREG 9/9, MD5S iguales a pre, TRAY f8f03132..., TEXTOS `motor 0 0 0 0 vista 0 1`, VMOTOR 13/13, VTRAY 36/36).
- **Subagentes:** sin subagentes.
- **Bugs:** ninguno.
- **Decisiones autónomas:** ninguna.
- **Errores propios:** ninguno.
- **Defectos del encargo:** ninguno.
- **Fricciones de entorno:** ninguna.
- **Intervenciones humanas:** ninguna.
- **Dudas:** ninguna.

### FASE T1: pestaña «Avances y alertas» con sus reglas en R (D37-9)

dato: inicio 2026-12-18T17:05:36+00:00

**Paso 0** `bash -c 'git status --porcelain -- 10_utils/10_alertas.R 10_utils/10_html.R 30_procesamiento/33_fragmento_sitio.html 30_procesamiento/33_generar_html.R 30_procesamiento/33_motor_template.html 30_procesamiento/33_verificar_motor.R 30_procesamiento/36_trayectorias_template.html | wc -l | tr -d " "'`
esperado: 0

**Paso 2** `bash -c 'git apply --check 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_T1_parche.txt; echo "rc $?"'`; después `bash -c 'git apply 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_T1_parche.txt; echo "rc $?"'`
esperado: rc 0 / rc 0

**Paso 3** `<BASE T1>`; después `<MD5 10_utils/10_alertas.R>` (`bash -c 'md5sum "10_utils/10_alertas.R" | cut -d" " -f1'`)
esperado: BASE T1 `a8528a435bca2eae1aaa92e779e5c970 8cf07c5f167df6d8e90119bb0408beb1 8d7b3c98580fc397a91e767ea4329d49 af642b068ae647374b3b33efa80116ea b62d64fef73c746d5fac0a0c22bad53d 893107e8f2b7b84587221344e6a33e63 a4efdbe89fe184ab0035c8071130e3aa`
esperado: md5 de `10_utils/10_alertas.R` `028cda8aafda02596fdb9b1465c54036`

**Paso 4** (una llamada por comando, en este orden)
`<BUILD T1>`
esperado: rc 0
`<TALERT T1>`
esperado: rc 0 y `OK: 16 casos de .tests_alertas() pasaron.`
`<MD5S T1>`
esperado: igual a MD5S f0, `943b2de6bfaa f917586bfcec addd251f2e2e 582320ff7b86 2e770dfd00cd d750db61bace`
`<BLOQUES T1>`
esperado: bloques_nuevos alertas|bloques_quitados ninguno|bloques_cambiados ninguno
`<ALERTAS T1>`
esperado: indep_cc 60 15 13 3 7 8 1 2 3 13 19|motor_cc 60 15 13 3 7 8 1 2 3 13 19|indep_pais 3886 10.4 10.6|motor_pais 3886 10.4 10.6|coinciden TRUE
`<TEXTOS T1>`
esperado: motor 1 1 2 0 vista 1 0
`<TRAY T1>`
esperado: distinto de `f8f031324e04e888f4d56c3787b37c10` (TRAY f0); hipótesis `da46d8aed288b76ccea9a9a89f48dbfd` (distinto de la hipótesis va como duda, no detiene)
`<VMOTOR T1>`
esperado: rc 0 y `Resultado: 16 pruebas, 16 pasan, 0 fallan` (la duración no se compara)
`<VTRAY T1>`
esperado: rc 0 y `Resultado: 36 pruebas, 36 pasan, 0 fallan`

obtenido: paso 0 `0` → PASA
dato: paso 1, `anexos/50_T1_parche.txt` leído completo con la herramienta de lectura (1662 líneas, en tres partes), entre el paso 0 y el `--check`
obtenido: `--check` `rc 0`; `git apply` `rc 0` → PASA
obtenido: BASE T1 `a8528a435bca2eae1aaa92e779e5c970 8cf07c5f167df6d8e90119bb0408beb1 8d7b3c98580fc397a91e767ea4329d49 af642b068ae647374b3b33efa80116ea b62d64fef73c746d5fac0a0c22bad53d 893107e8f2b7b84587221344e6a33e63 a4efdbe89fe184ab0035c8071130e3aa` → PASA
obtenido: md5 de `10_utils/10_alertas.R` `028cda8aafda02596fdb9b1465c54036` → PASA
obtenido: BUILD T1 `rc 0`; últimas 5 líneas: `    DATA: 9 años, 71 entidades, 24515 filas en datos, 21504 en nube, 180 comunas (2.0 MB)` / `[36] Insertando datos en la plantilla...` / `[36] Escrito 40_salidas/trayectorias_traspasos.html (2.23 MB)` / `` / `=== 00_build.R: OK en 16 segundos ===` → PASA
obtenido: TALERT T1 `rc 0` / `OK: 16 casos de .tests_alertas() pasaron.` → PASA
obtenido: MD5S T1 `943b2de6bfaa f917586bfcec addd251f2e2e 582320ff7b86 2e770dfd00cd d750db61bace` (igual a MD5S f0 en las seis columnas) → PASA
obtenido: BLOQUES T1 `bloques_nuevos alertas|bloques_quitados ninguno|bloques_cambiados ninguno` → PASA
obtenido: ALERTAS T1 `indep_cc 60 15 13 3 7 8 1 2 3 13 19|motor_cc 60 15 13 3 7 8 1 2 3 13 19|indep_pais 3886 10.4 10.6|motor_pais 3886 10.4 10.6|coinciden TRUE` → PASA
obtenido: TEXTOS T1 `motor 1 1 2 0 vista 1 0` → PASA
obtenido: TRAY T1 `da46d8aed288b76ccea9a9a89f48dbfd` (distinto de TRAY f0 e igual a la hipótesis) → PASA
obtenido: VMOTOR T1 `rc 0` / `Resultado: 16 pruebas, 16 pasan, 0 fallan (en 126 segundos)` → PASA
obtenido: VTRAY T1 `rc 0` / `Resultado: 36 pruebas, 36 pasan, 0 fallan` → PASA
dato: `<BLOQUES T1>` deja la copia `"${TMPDIR:-${TEMP:?}}/simce_s37d_motor_T1.html"`.

**Paso 5** (una llamada por comando) `<PRECOMMIT>`; `<MD5 <EXP>/50_encargo.md>`; `git add -- <los siete archivos de T1>`; `<STAGED>`; `git commit -m "feat(alertas): pestana avances y alertas con reglas en R (D37-9)" -- <los siete archivos>`; `<ARBOL>`
esperado: PRECOMMIT `10_utils/10_alertas.R 10_utils/10_html.R 30_procesamiento/33_fragmento_sitio.html 30_procesamiento/33_generar_html.R 30_procesamiento/33_motor_template.html 30_procesamiento/33_verificar_motor.R 30_procesamiento/36_trayectorias_template.html 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md`
esperado: md5 del encargo `ab54af7a7d47045034df91dda4f4a483` (encargo_md5)
esperado: STAGED, una por línea, `A 10_utils/10_alertas.R`, `M 10_utils/10_html.R`, `M 30_procesamiento/33_fragmento_sitio.html`, `M 30_procesamiento/33_generar_html.R`, `M 30_procesamiento/33_motor_template.html`, `M 30_procesamiento/33_verificar_motor.R`, `M 30_procesamiento/36_trayectorias_template.html`; commit rc 0
esperado: ARBOL 1 (`<DEC>`)

obtenido: PRECOMMIT `10_utils/10_alertas.R 10_utils/10_html.R 30_procesamiento/33_fragmento_sitio.html 30_procesamiento/33_generar_html.R 30_procesamiento/33_motor_template.html 30_procesamiento/33_verificar_motor.R 30_procesamiento/36_trayectorias_template.html 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md` → PASA
obtenido: md5 del encargo `ab54af7a7d47045034df91dda4f4a483` → PASA
obtenido: STAGED = `A 10_utils/10_alertas.R` y las 6 líneas `M` esperadas; commit `rc 0`, `[main 1c217b6] feat(alertas): pestana avances y alertas con reglas en R (D37-9)`, 7 archivos, 1358 inserciones, 31 borrados → PASA
obtenido: ARBOL `1` → PASA
dato: fin 2026-12-18T17:10:07+00:00

- **Estado:** completada.
- **Commits:** `1c217b6` feat(alertas): pestana avances y alertas con reglas en R (D37-9).
- **Cambios sustantivos:** parche de T1 aplicado tal cual: `10_utils/10_alertas.R` nuevo (`percentil_alertas()`, `clasificar_alertas()`, `resumir_alertas()`, `armar_alertas()`, `referencia_nacional()` y `.tests_alertas()`, D37-9); `33_generar_html.R` lo carga y agrega el bloque `alertas` al JSON; la plantilla del motor suma la pestaña (`AlertasSection`), la ruta `#alertas`, la ruta `#comparacion?rbd=…&nivel=…`, el modal con `soloTerritorios` y las etiquetas cortas «Básica» y «Media»; el menú suma la entrada en `33_fragmento_sitio.html` y `10_html.R`; la batería del motor suma M14 a M16 y M4 mide `#alertas`; la vista cambia «94 %» por «94%».
- **Verificación:** los pares `esperado:`/`obtenido:` de arriba; todos PASA.
- **Alcance:** los siete archivos de T1 (BASE T1 y md5 de `10_alertas.R` iguales a §1); el build escribió en `40_salidas/` (ignorado). ⊆ ALCANCE de T1. md5 del encargo igual a la ficha.
- **Regresión:** BUILD rc 0, TALERT 16/16, VMOTOR 16/16, VTRAY 36/36; MD5S igual a FASE 0; BLOQUES solo `alertas` nuevo.
- **Subagentes:** sin subagentes.
- **Bugs:** ninguno.
- **Decisiones autónomas:** ninguna (el parche se aplicó tal cual).
- **Errores propios:** ninguno.
- **Defectos del encargo:** ninguno.
- **Fricciones de entorno:** ninguna.
- **Intervenciones humanas:** ninguna.
- **Dudas:** ninguna.

### FASE T2: decisión versionada y README al día

dato: inicio 2026-12-18T17:10:15+00:00

**Paso 0** `bash -c 'git status --porcelain -- README.md 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md | wc -l | tr -d " "'`
esperado: 1 (`<DEC>`, sin versionar)

**Paso 2** `bash -c 'git apply --check 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_T2_parche.txt; echo "rc $?"'`; después `bash -c 'git apply 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_T2_parche.txt; echo "rc $?"'`
esperado: rc 0 / rc 0

**Paso 3** `<BASE T2>`
esperado: BASE T2 `a8528a435bca2eae1aaa92e779e5c970 8cf07c5f167df6d8e90119bb0408beb1 8d7b3c98580fc397a91e767ea4329d49 af642b068ae647374b3b33efa80116ea b62d64fef73c746d5fac0a0c22bad53d 893107e8f2b7b84587221344e6a33e63 c087a1f51295040f772379ccd96fff69`

**Paso 4** (una llamada por comando, en este orden)
`<BUILD T2>`
esperado: rc 0
`<MD5S T2>`
esperado: igual a MD5S T1, `943b2de6bfaa f917586bfcec addd251f2e2e 582320ff7b86 2e770dfd00cd d750db61bace`
`<TRAY T2>`
esperado: igual a TRAY T1, `da46d8aed288b76ccea9a9a89f48dbfd`
`<TEXTOS T2>`
esperado: igual a TEXTOS T1, `motor 1 1 2 0 vista 1 0`

obtenido: paso 0 `1` → PASA
dato: paso 1, `anexos/50_T2_parche.txt` leído completo con la herramienta de lectura (67 líneas), en la misma tanda que el paso 0 (EP-01), antes del `--check`
obtenido: `--check` `rc 0`; `git apply` `rc 0` → PASA
obtenido: BASE T2 `a8528a435bca2eae1aaa92e779e5c970 8cf07c5f167df6d8e90119bb0408beb1 8d7b3c98580fc397a91e767ea4329d49 af642b068ae647374b3b33efa80116ea b62d64fef73c746d5fac0a0c22bad53d 893107e8f2b7b84587221344e6a33e63 c087a1f51295040f772379ccd96fff69` → PASA
obtenido: BUILD T2 `rc 0`; últimas 5 líneas: `    DATA: 9 años, 71 entidades, 24515 filas en datos, 21504 en nube, 180 comunas (2.0 MB)` / `[36] Insertando datos en la plantilla...` / `[36] Escrito 40_salidas/trayectorias_traspasos.html (2.23 MB)` / `` / `=== 00_build.R: OK en 16 segundos ===` → PASA
obtenido: MD5S T2 `943b2de6bfaa f917586bfcec addd251f2e2e 582320ff7b86 2e770dfd00cd d750db61bace` → PASA
obtenido: TRAY T2 `da46d8aed288b76ccea9a9a89f48dbfd` → PASA
obtenido: TEXTOS T2 `motor 1 1 2 0 vista 1 0` → PASA

**Paso 5** (una llamada por comando) `<PRECOMMIT>`; `<MD5 <EXP>/50_encargo.md>`; `git add -- <DEC> README.md`; `<STAGED>`; `git commit -m "docs(alertas): decision D37-9 y README al dia" -- <las dos rutas>`; `<ARBOL>`
esperado: PRECOMMIT `50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md README.md`
esperado: md5 del encargo `ab54af7a7d47045034df91dda4f4a483` (encargo_md5)
esperado: STAGED, una por línea, `A 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md`, `M README.md`; commit rc 0
esperado: ARBOL 0

obtenido: PRECOMMIT `50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md README.md` → PASA
obtenido: md5 del encargo `ab54af7a7d47045034df91dda4f4a483` → PASA
obtenido: STAGED `A 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md` / `M README.md`; commit `rc 0`, `[main d5f2ad9] docs(alertas): decision D37-9 y README al dia`, 2 archivos, 64 inserciones, 3 borrados → PASA
obtenido: ARBOL `0` → PASA
dato: fin 2026-12-18T17:11:28+00:00

- **Estado:** completada.
- **Commits:** `d5f2ad9` docs(alertas): decision D37-9 y README al dia.
- **Cambios sustantivos:** parche de T2 aplicado tal cual en `README.md` (la pestaña en la lista de salidas, `10_alertas.R` en el árbol y en las funciones, las dos excepciones a la regla de niveles y los criterios de D37-9); alta de `<DEC>`, depositada por la sesión redactora y sin editar.
- **Verificación:** los pares `esperado:`/`obtenido:` de arriba; todos PASA.
- **Alcance:** `README.md` y `<DEC>`. ⊆ ALCANCE de T2. md5 del encargo igual a la ficha.
- **Regresión:** BUILD rc 0; MD5S, TRAY y TEXTOS iguales a T1 (solo documentación).
- **Subagentes:** sin subagentes.
- **Bugs:** ninguno.
- **Decisiones autónomas:** ninguna.
- **Errores propios:**
  - EP-01 el paso 0 y la lectura del parche de T2 corrieron en la misma tanda de llamadas; costo ninguno (el orden se mantuvo: el `--check` vino después).
  - EP-02 la edición del log con los `obtenido:` del paso 5 y la medición de la marca `fin` corrieron en la misma tanda; costo ninguno.
- **Defectos del encargo:** ninguno.
- **Fricciones de entorno:** ninguna.
- **Intervenciones humanas:** ninguna.
- **Dudas:** ninguna.

### FASE R: auditoría y reparación

dato: inicio 2026-12-18T17:11:37+00:00

**Paso 1. Inventario** `anexos/50_R_inventario.txt` (R-01 a R-37, escrito con la herramienta de escritura antes de auditar)
dato: md5 `bash -c 'md5sum "50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_R_inventario.txt" | cut -d" " -f1'` → `8fb1dd39a103c8a877a2527111d848e5`
dato: líneas `bash -c 'wc -l < 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_R_inventario.txt | tr -d " "'` → `38` (más de 30: no se copia; las dos llamadas en respuestas distintas)

**Paso 2. Regresión** (con el parche de T1 en el árbol y T1 commiteada: los literales de T1 de §5; una llamada por comando, en este orden)
`<BUILD r>`
esperado: rc 0
`<TAGREG r>`
esperado: rc 0 y `OK: 9/9 casos de .tests_agregar_ponderado() pasaron.`
`<TALERT r>`
esperado: rc 0 y `OK: 16 casos de .tests_alertas() pasaron.`
`<VMOTOR r>`
esperado: rc 0 y `Resultado: 16 pruebas, 16 pasan, 0 fallan` (la duración no se compara)
`<VTRAY r>`
esperado: rc 0 y `Resultado: 36 pruebas, 36 pasan, 0 fallan`
`<MD5S r>`
esperado: igual a MD5S f0, `943b2de6bfaa f917586bfcec addd251f2e2e 582320ff7b86 2e770dfd00cd d750db61bace`
`<TRAY r>`
esperado: igual a TRAY T1, `da46d8aed288b76ccea9a9a89f48dbfd`
`<BLOQUES r>`
esperado: bloques_nuevos alertas|bloques_quitados ninguno|bloques_cambiados ninguno
`<ALERTAS r>`
esperado: indep_cc 60 15 13 3 7 8 1 2 3 13 19|motor_cc 60 15 13 3 7 8 1 2 3 13 19|indep_pais 3886 10.4 10.6|motor_pais 3886 10.4 10.6|coinciden TRUE
`<TEXTOS r>`
esperado: motor 1 1 2 0 vista 1 0

**Paso 2. Re-derivación** (comandos distintos)
`bash -c 'Rscript -e "writeLines(unname(tools::md5sum(c(\"40_salidas/intermedios/simce_rbd.parquet\", \"40_salidas/intermedios/sleps_chile.parquet\"))))" | tr -d "\r" | command grep -E "^[0-9a-f]{32}$" | cut -c1-12 | paste -sd " " -'`
esperado: igual a la primera y la última columna de MD5S r (`943b2de6bfaa d750db61bace` si MD5S r da lo esperado)
`bash -c 'git apply --check --reverse 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_T1_parche.txt; echo "rc $?"; git apply --check --reverse 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_T2_parche.txt; echo "rc $?"'`
esperado: rc 0 / rc 0 (los dos parches aplicados enteros)
`bash -c 'git grep -c "data-vista=\"alertas\"" HEAD -- 30_procesamiento/33_fragmento_sitio.html | cut -d: -f3'`
esperado: 1 (T1 commiteada)

**Paso 3. Invariantes** (una llamada por comando)
🔒1: `<MD5S r>` y `<BLOQUES r>` de arriba
esperado: MD5S r igual a MD5S f0 en las seis columnas y BLOQUES r `bloques_nuevos alertas|bloques_quitados ninguno|bloques_cambiados ninguno`
🔒2 `<ATRIB>`
esperado: 0 0
🔒3 `bash -c 'git -c core.quotePath=false diff --no-renames --name-status 64e3fdb HEAD | tr "\t" " " | command grep -v -e " 50_documentacion/encargos/202612/20261218_avances_y_alertas/" -e " 50_documentacion/encargos/50_indice_encargos.md$" | LC_ALL=C sort | paste -sd "#" -'`
esperado: A 10_utils/10_alertas.R#A 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md#M 10_utils/10_html.R#M 30_procesamiento/33_fragmento_sitio.html#M 30_procesamiento/33_generar_html.R#M 30_procesamiento/33_motor_template.html#M 30_procesamiento/33_verificar_motor.R#M 30_procesamiento/36_trayectorias_template.html#M README.md
🔒4 `bash -c 'git diff --name-only 64e3fdb HEAD -- docs 20_insumos | wc -l | tr -d " "; git status --porcelain -- docs 20_insumos | wc -l | tr -d " "'`
esperado: 0 / 0

**Paso 4. Alcance global** 🔒3 (arriba); `bash -c 'git -c core.quotePath=false status --porcelain --no-renames --untracked-files=all | command grep -v -e "^?? 50_documentacion/encargos/202612/20261218_avances_y_alertas/50_log.md$" -e "^?? 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/" | wc -l | tr -d " "'`; `<MD5 <EXP>/50_encargo.md>`
esperado: 0 (ningún residuo: T1 y T2 commiteadas)
esperado: md5 del encargo `ab54af7a7d47045034df91dda4f4a483`

**Paso 6. Control positivo** (una llamada por comando)
`bash -c 'Rscript 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_sonda_alertas.R 40_salidas/motor_comparacion.html plantar 2>&1 | tr -d "\r" | command grep -E "^(indep_cc|coinciden) " | sed -E "s/ +$//" | paste -sd "|" -'`
esperado: indep_cc 60 15 13 3 7 7 1 2 3 13 22|coinciden FALSE
`bash -c 'Rscript 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_sonda_motor_bloques.R "${TMPDIR:-${TEMP:?}}/simce_s37d_motor_f0.html" "${TMPDIR:-${TEMP:?}}/simce_s37d_motor_r.html" plantar 2>&1 | tr -d "\r" | command grep -E "^bloques_(nuevos|quitados|cambiados) " | sed -E "s/ +$//" | paste -sd "|" -'`
esperado: bloques_nuevos alertas|bloques_quitados ninguno|bloques_cambiados datos

obtenido: BUILD r `rc 0`; últimas 5 líneas: `    DATA: 9 años, 71 entidades, 24515 filas en datos, 21504 en nube, 180 comunas (2.0 MB)` / `[36] Insertando datos en la plantilla...` / `[36] Escrito 40_salidas/trayectorias_traspasos.html (2.23 MB)` / `` / `=== 00_build.R: OK en 16 segundos ===` → PASA
obtenido: TAGREG r `rc 0` / `OK: 9/9 casos de .tests_agregar_ponderado() pasaron.` → PASA
obtenido: TALERT r `rc 0` / `OK: 16 casos de .tests_alertas() pasaron.` → PASA
obtenido: VMOTOR r `rc 0` / `Resultado: 16 pruebas, 16 pasan, 0 fallan (en 126 segundos)` → PASA
obtenido: VTRAY r `rc 0` / `Resultado: 36 pruebas, 36 pasan, 0 fallan` → PASA
obtenido: MD5S r `943b2de6bfaa f917586bfcec addd251f2e2e 582320ff7b86 2e770dfd00cd d750db61bace` → PASA
obtenido: TRAY r `da46d8aed288b76ccea9a9a89f48dbfd` → PASA
obtenido: BLOQUES r `bloques_nuevos alertas|bloques_quitados ninguno|bloques_cambiados ninguno` → PASA (copia `"${TMPDIR:-${TEMP:?}}/simce_s37d_motor_r.html"`)
obtenido: ALERTAS r `indep_cc 60 15 13 3 7 8 1 2 3 13 19|motor_cc 60 15 13 3 7 8 1 2 3 13 19|indep_pais 3886 10.4 10.6|motor_pais 3886 10.4 10.6|coinciden TRUE` → PASA
obtenido: TEXTOS r `motor 1 1 2 0 vista 1 0` → PASA
obtenido: md5 con `tools::md5sum` `943b2de6bfaa d750db61bace` = columnas 1 y 6 de MD5S r → PASA
obtenido: `--check --reverse` `rc 0` / `rc 0` → PASA
obtenido: entrada del menú en `HEAD` `1` → PASA
obtenido: 🔒1 MD5S r igual a MD5S f0 en las seis columnas y BLOQUES r `bloques_nuevos alertas|bloques_quitados ninguno|bloques_cambiados ninguno` → PASA
obtenido: 🔒2 `0 0` → PASA
obtenido: 🔒3 `A 10_utils/10_alertas.R#A 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md#M 10_utils/10_html.R#M 30_procesamiento/33_fragmento_sitio.html#M 30_procesamiento/33_generar_html.R#M 30_procesamiento/33_motor_template.html#M 30_procesamiento/33_verificar_motor.R#M 30_procesamiento/36_trayectorias_template.html#M README.md` → PASA
obtenido: 🔒4 `0` / `0` → PASA
obtenido: alcance global `0` → PASA
obtenido: md5 del encargo `ab54af7a7d47045034df91dda4f4a483` → PASA
obtenido: control `50_sonda_alertas.R ... plantar` `indep_cc 60 15 13 3 7 7 1 2 3 13 22|coinciden FALSE` → PASA (dispara)
obtenido: control `50_sonda_motor_bloques.R ... plantar` `bloques_nuevos alertas|bloques_quitados ninguno|bloques_cambiados datos` → PASA (dispara)

**Paso 7. Veredicto por hallazgo**
- A-1 (R-37) ADVIERTE: lecturas previas a la creación del log (el log de `<EXP2>` y `<PROT>` §4 a §4.4), listadas en FASE 0 (§0.3: FASE R las juzga ADVIERTE). Sin efecto sobre la meta.

**Paso 8. Ciclo de reparación:** ninguno (0 REPARA; tope 0).

**Paso 10. Tabla de auditoría**

| id | afirmación | comando de re-derivación | esperado | obtenido | severidad | acción | commit | re-verificación |
|---|---|---|---|---|---|---|---|---|
| R-01 | H1 de partida | 🔒3 y `<ATRIB>` sobre `64e3fdb..HEAD` | rango desde 64e3fdb | 🔒3 y 🔒2 PASA | ninguna | ninguna | ninguno | paso 3 |
| R-02 | árbol de partida | alcance global de FASE R | 0 | 0 | ninguna | ninguna | ninguno | paso 4 |
| R-03 | md5 de los depositados | `--check --reverse` de los parches | rc 0 / rc 0 | rc 0 / rc 0 | ninguna | ninguna | ninguno | paso 2 |
| R-04 | BASE f0 | `--check --reverse` (el parche calza entero sobre lo commiteado) | rc 0 / rc 0 | rc 0 / rc 0 | ninguna | ninguna | ninguno | paso 2 |
| R-05 | `--check` de los parches | `--check --reverse` | rc 0 / rc 0 | rc 0 / rc 0 | ninguna | ninguna | ninguno | paso 2 |
| R-06 | numstat de los parches | 🔒3 (siete rutas de T1 y README.md) | 9 rutas | 9 rutas | ninguna | ninguna | ninguno | paso 3 |
| R-07 | sonda de entorno | `anexos/50_0_entorno.txt` versionado en b18146e | 8/0 | 8/0 | ninguna | ninguna | ninguno | FASE 0 |
| R-08 | BUILD f0 | BUILD r | rc 0 | rc 0 | ninguna | ninguna | ninguno | paso 2 |
| R-09 | TAGREG f0 | TAGREG r | 9/9 | 9/9 | ninguna | ninguna | ninguno | paso 2 |
| R-10 | MD5S f0 = pre | MD5S r y `tools::md5sum` | iguales | iguales | ninguna | ninguna | ninguno | paso 2 |
| R-11 | TRAY f0 | TRAY r distinto (cambio esperado de T1) | da46d8ae... | da46d8aed288b76ccea9a9a89f48dbfd | ninguna | ninguna | ninguno | paso 2 |
| R-12 | TEXTOS f0 | TEXTOS r (cambio esperado de T1) | motor 1 1 2 0 vista 1 0 | igual | ninguna | ninguna | ninguno | paso 2 |
| R-13 | VMOTOR f0 y VTRAY f0 | VMOTOR r y VTRAY r | 16/16 y 36/36 | 16/16 y 36/36 | ninguna | ninguna | ninguno | paso 2 |
| R-14 | docs(encargo) | `git log` y 🔒3 (el expediente queda fuera por el filtro) | b18146e | b18146e | ninguna | ninguna | ninguno | FASE L |
| R-15 | BASE T1 | `--check --reverse` de T1 | rc 0 | rc 0 | ninguna | ninguna | ninguno | paso 2 |
| R-16 | md5 de `10_alertas.R` | `--check --reverse` de T1 (archivo nuevo entero) | rc 0 | rc 0 | ninguna | ninguna | ninguno | paso 2 |
| R-17 | BUILD T1 | BUILD r | rc 0 | rc 0 | ninguna | ninguna | ninguno | paso 2 |
| R-18 | TALERT T1 | TALERT r | 16 casos | 16 casos | ninguna | ninguna | ninguno | paso 2 |
| R-19 | MD5S T1 | MD5S r y `tools::md5sum` | iguales a f0 | iguales | ninguna | ninguna | ninguno | paso 2 |
| R-20 | BLOQUES T1 | BLOQUES r y control `plantar` | solo alertas / cambiados datos | igual / datos | ninguna | ninguna | ninguno | control plantado |
| R-21 | ALERTAS T1 | ALERTAS r y control `plantar` | coinciden TRUE / FALSE | TRUE / FALSE | ninguna | ninguna | ninguno | control plantado |
| R-22 | TEXTOS T1 | TEXTOS r | motor 1 1 2 0 vista 1 0 | igual | ninguna | ninguna | ninguno | paso 2 |
| R-23 | TRAY T1 | TRAY r | da46d8ae... | igual | ninguna | ninguna | ninguno | paso 2 |
| R-24 | VMOTOR T1 y VTRAY T1 | VMOTOR r y VTRAY r | 16/16 y 36/36 | igual | ninguna | ninguna | ninguno | paso 2 |
| R-25 | commit 1c217b6 | 🔒3 | 7 rutas de T1 | igual | ninguna | ninguna | ninguno | paso 3 |
| R-26 | BASE T2 | `--check --reverse` de T2 | rc 0 | rc 0 | ninguna | ninguna | ninguno | paso 2 |
| R-27 | BUILD, MD5S, TRAY, TEXTOS T2 | los de FASE R | iguales a T1 | iguales | ninguna | ninguna | ninguno | paso 2 |
| R-28 | commit d5f2ad9 | 🔒3 | `A <DEC>`, `M README.md` | igual | ninguna | ninguna | ninguno | paso 3 |
| R-29 | 🔒1 | MD5S r y BLOQUES r | literales de T1 | iguales | ninguna | ninguna | ninguno | controles plantados |
| R-30 | 🔒2 | `<ATRIB>` | 0 0 | 0 0 | ninguna | ninguna | ninguno | paso 3 |
| R-31 | 🔒3 | comando de §3 | 9 rutas | 9 rutas | ninguna | ninguna | ninguno | paso 3 |
| R-32 | 🔒4 | comando de §3 | 0 / 0 | 0 / 0 | ninguna | ninguna | ninguno | paso 3 |
| R-33 | alcance global | status filtrado y md5 del encargo | 0 y ab54af7a... | 0 y igual | ninguna | ninguna | ninguno | paso 4 |
| R-34 | parches enteros | `--check --reverse` | rc 0 / rc 0 | rc 0 / rc 0 | ninguna | ninguna | ninguno | paso 2 |
| R-35 | entrada del menú | `git grep -c` en `HEAD` | 1 | 1 | ninguna | ninguna | ninguno | paso 2 |
| R-36 | regresión completa | paso 2 | literales de T1 | iguales | ninguna | ninguna | ninguno | paso 2 |
| R-37 | lecturas previas (§0.3) | lista de FASE 0 | juzgar ADVIERTE | log de `<EXP2>` y `<PROT>` | ADVIERTE | A-1 | ninguno | FASE 0 |

**Veredicto global:** APROBADO CON ADVERTENCIAS (BLOQUEA 0, REPARA 0, ADVIERTE 1; reparados 0; los dos controles positivos dispararon).

dato: fin 2026-12-18T17:16:52+00:00

- **Estado:** completada.
- **Commits:** ninguno.
- **Cambios sustantivos:** ninguno sobre el repo; inventario `anexos/50_R_inventario.txt`.
- **Verificación:** los pares de arriba; todos PASA.
- **Alcance:** el log, `anexos/50_R_inventario.txt`, archivos `simce_s37d_` del temporal y `40_salidas/` (ignorado). ⊆ ALCANCE de FASE R. md5 del encargo igual a la ficha.
- **Regresión:** completa en el paso 2: todo igual a los literales de T1.
- **Subagentes:** sin subagentes.
- **Bugs:** ninguno.
- **Decisiones autónomas:** ninguna.
- **Errores propios:** ninguno.
- **Defectos del encargo:** ninguno.
- **Fricciones de entorno:** ninguna.
- **Intervenciones humanas:** ninguna.
- **Dudas:** ninguna.

## Cierre

**Paso 1** `<ARBOL>`
esperado: 0
obtenido: 0 → PASA
dato: `git log b18146e..HEAD --oneline` (una llamada); `hash_final` `git rev-parse --short HEAD` → `d5f2ad9`; `fin` `bash -c 'TZ=America/Santiago date -Iseconds'` → `2026-12-18T17:17:12+00:00` (escrito después: FASE L)

1. **Resumen de la sesión:** entró el encargo `avances_y_alertas` (pestaña «Avances y alertas» del motor con sus reglas en R, D37-9). Cuatro secciones de fase (FASE 0, T1, T2, FASE R) más FASE L. T1 completada (`1c217b6`): parche aplicado tal cual; `10_utils/10_alertas.R` nuevo con 16 casos de prueba; bloque `alertas` nuevo en el JSON del motor sin cambiar ningún otro bloque; motor 16/16 con M14 a M16; vista 36/36. T2 completada (`d5f2ad9`): `README.md` y `<DEC>`. FASE R: `APROBADO CON ADVERTENCIAS`. (escrito después: FASE L)
2. **Inventario de commits** (`git log b18146e..HEAD --oneline`, más el punto de retorno) (escrito después: FASE L):
   - `b18146e` docs(encargo): avances_y_alertas (FASE 0, hash_inicial)
   - `1c217b6` feat(alertas): pestana avances y alertas con reglas en R (D37-9) (T1)
   - `d5f2ad9` docs(alertas): decision D37-9 y README al dia (T2)
   - ningún `fix(auditoria)`; el commit `docs(log)` de este log se anota en el reporte.
3. **Auditoría (FASE R):** tabla en la sección de FASE R (paso 10), referenciada y no copiada; veredicto `APROBADO CON ADVERTENCIAS`; BLOQUEA 0, REPARA 0, ADVIERTE 1 (A-1); reparados 0; abiertos 0; los dos controles positivos dispararon.
4. Verificación de invariantes (FASE R):
   - 🔒1 la pestaña no cambia ninguna cifra existente: PASA (MD5S r `943b2de6bfaa f917586bfcec addd251f2e2e 582320ff7b86 2e770dfd00cd d750db61bace`, igual a MD5S f0 en las seis columnas; BLOQUES r `bloques_nuevos alertas|bloques_quitados ninguno|bloques_cambiados ninguno`)
   - 🔒2 sin atribución: PASA (`0 0`)
   - 🔒3 solo cambian los archivos de T1 y T2, `<DEC>`, el expediente y el índice: PASA (las 9 rutas completas de §3)
   - 🔒4 `docs/` y `20_insumos/` intactos: PASA (`0` y `0`)
5. **Decisiones del usuario:** D37-9 (pestaña «Avances y alertas»: criterios, territorios, excepciones a la regla de niveles, pruebas, cálculo en R y diseño, según `<DEC>`), aplicada por los parches de T1 y T2. Ningún gate nuevo durante la sesión.
6. **Cifras críticas:** MD5S igual en pre, FASE 0, T1, T2 y FASE R: `943b2de6bfaa f917586bfcec addd251f2e2e 582320ff7b86 2e770dfd00cd d750db61bace`. BLOQUES antes: copia de FASE 0 (línea base); después `bloques_nuevos alertas|bloques_quitados ninguno|bloques_cambiados ninguno` (T1 y FASE R). ALERTAS (sin bloque antes de T1) en T1 y FASE R `indep_cc 60 15 13 3 7 8 1 2 3 13 19|motor_cc 60 15 13 3 7 8 1 2 3 13 19|indep_pais 3886 10.4 10.6|motor_pais 3886 10.4 10.6|coinciden TRUE`. TEXTOS antes `motor 0 0 0 0 vista 0 1`, después `motor 1 1 2 0 vista 1 0`. TRAY antes `f8f031324e04e888f4d56c3787b37c10`, después `da46d8aed288b76ccea9a9a89f48dbfd`.
7. **Dudas y pendientes:** ninguna duda abierta; ningún BLOQUEA ni REPARA abierto.
8. **Registro de errores** (escrito después: FASE L):

| id | origen | tipo | fase | cita | que_ocurrio | que_debio_decir | costo | escapo_a | patron | gatillo | regla_propuesta |
|---|---|---|---|---|---|---|---|---|---|---|---|
| EP-01 | ejecucion | otro | T2 | §0 ENTORNO «Una llamada por medición y una por lectura» | el paso 0 de T2 y la lectura del parche de T2 corrieron en la misma tanda de llamadas (dos llamadas, una respuesta); el `--check` vino después | el paso 0 en una respuesta y la lectura del parche en la siguiente | ninguno | no_aplica | otro | medición corta y lectura independientes seguidas | una sola llamada por respuesta también cuando una es lectura |
| EP-02 | ejecucion | medicion_en_tanda | T2 | §0 PRE-REGISTRO «nunca en la misma tanda» | la edición del log con los `obtenido:` del paso 5 de T2 y la medición de la marca `fin` corrieron en la misma tanda | la edición en una respuesta y `date` en la siguiente | ninguno | no_aplica | otro | cierre de sección tras el último `obtenido:` | medir la marca `fin` en una respuesta propia, después de la edición |

9. **Notas para el revisor:** (a) falta la revisión visual de `40_salidas/motor_comparacion.html#alertas` a 1280 px y 375 px (franja, frase de apoyo, resumen del SLEP Costa Central, tarjetas y filtro, bloque fijo, recuadro de la columna gráfica, descarga CSV, panel de uso, nombre de una fila que abre la comparación, selector «Básica | Media» en las otras pantallas y el menú en las dos salidas): esta sesión midió cadenas, JSON, cifras y la batería (M14 a M16), no la mirada. (b) Los dos parches se aplicaron tal cual; md5 y `--numstat` iguales a §1. (c) La batería del motor tardó 126 s con T1 (103 s en FASE 0). (escrito después: FASE L)
10. **Estado de cierre:** commiteados en local `b18146e`, `1c217b6` y `d5f2ad9`, más `docs(log)` (su hash va en el reporte). No se publica: sin push y sin copia a `docs/`. Queda al titular la revisión visual, la copia a `docs/` y el push.
11. **Calidad del encargo:** ninguna fila `encargo` en el registro.
12. **Fricciones de entorno:** ninguna fila `entorno` en el registro (el offset `+00:00` de `date` es la fricción conocida del encargo, registrada como `dato:`).
13. **Intervenciones y tiempos:** (escrito después: FASE L) ninguna intervención del titular durante la ejecución. Inicio `2026-12-18T17:00:43+00:00`, fin `2026-12-18T17:17:12+00:00`, duración 16 min; estimación sin base; `espera_humana_min` 0. Suma de las secciones: FASE 0 4 min 45 s, T1 4 min 31 s, T2 1 min 13 s, FASE R 5 min 15 s; total 15 min 44 s (duración activa 16 min). Compactaciones de contexto: 0. Sondeo del protocolo: la regla de una medición por respuesta y la tanda aparte costaron llamadas sin evitar un riesgo observable en esta corrida, pero sostienen el pre-registro de todos los esperados antes de medir; ninguna fila `protocolo`.

**Paso 5** `bash -c 'Rscript --no-init-file "${HERRAMIENTAS_DEV_PATH:?}/encargos_autonomos/98_indexar_encargos.R" --repo=. --validar=50_documentacion/encargos/202612/20261218_avances_y_alertas/50_log.md; echo "rc $?"'`
esperado: rc 0

**Paso 6** `<PRIVACIDAD>`
esperado: rc 1 / rc 1

obtenido: paso 5 `valida 50_documentacion/encargos/202612/20261218_avances_y_alertas` / `rc 0` → PASA (primer intento)
obtenido: paso 6 `rc 1` / `rc 1` → PASA (sin rutas personales, raya larga ni RUT en el log y los anexos que crea el encargo)
dato: paso 7, forma del log: `-rw-r--r--`; 486 líneas; `head -1` `---`; salto de línea final `1`; `^### FASE` 4, `^esperado:` 69, `^- faltante: esperado de` 0, `^obtenido:` 69, `^## J` 1 (paridad 69 + 0 = 69)
dato: paso 7, `medir.R --revisar`: `esperado: 69 | medidos: 0 | sin_medir: 69 | escrito_despues: 12 | obtenido: 69`, `rc 1` (el encargo no usa `medir.R` para medir: desviación declarada en §0 PRE-REGISTRO, igual que en `<EXP2>`; ninguna fila nueva)
dato: el conteo de líneas del paso 7 es anterior a estas dos líneas `dato:`

