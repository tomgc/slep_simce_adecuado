---
expediente: 50_documentacion/encargos/202612/20261218_simbologia_2014
repo: slep_simce_adecuado
protocolo: "v1.16"             # versión del esquema, entre comillas
encargo_md5: "34a7fba0bb9728984af3049c138b68c8"
origen: ninguno
inicio: 2026-12-18T14:27:10+00:00
fin: 2026-12-18T14:49:16+00:00
hash_inicial: "2e8bb03"
hash_final: "ce66696"
auditoria_redaccion: {nivel: 2, puntaje: 3, rondas: 1, bloquea: 0, corregir: 13, menor: 27, menor_abiertos: 1, completa: "si"}
resultado_meta: cumplida
tareas: {completadas: 2, congeladas: 0, no_ejecutadas: 0}
fase_r: {veredicto: "APROBADO CON ADVERTENCIAS", bloquea: 0, repara: 0, advierte: 4, reparados: 0}
invariantes: {pasa: 4, total: 4}
errores_por_origen: {ejecucion: 4, encargo: 2, protocolo: 0, entorno: 1}
dudas_abiertas: 0
intervenciones_humanas: 1
compactaciones_contexto: {n: 0, fases: []}
subagentes: {opus: 0, intermedios: 0}
ejecucion: {celda: "C-COD", modelo: "claude-opus-5-5", esfuerzo: "high", orquestacion: "secuencial"}
tiempos: {estimacion_min: "sin_base", duracion_min: 22, espera_humana_min: "no_medible", duracion_activa_min: "no_medible", desvio_estimacion: "no_medible"}
push: "no"
---

# Log · simbologia_2014

- **Meta:** que el paso 31 tome como marca de simbología adicional la del resultado por estándar (`marca_eda_<prueba><nivel>_rbd` si la base la trae, solo 2014; si no, `marca_<prueba><nivel>_rbd`; D37-7), con lo que las filas con simbología pasan de 2.008 a 1.699 y solo cambia 2014; que la nota de la tabla del motor nombre los años de traspaso de los SLEP posteriores al último dato y diga «administran o administrarán desde su traspaso», que los textos que cuentan comunas digan «1 comuna» y que la nota de simbología explique la marca de 2014 (D37-8); la batería del motor suma M13 y la de la vista espera 1.699; dos parches verificados por la sesión redactora; commits locales, sin push y sin copiar a `docs/`.
- **Fecha:** 2026-12-18.
- **Repo y rama:** `slep_simce_adecuado`, `main` (declarados por el encargo; se miden en H1).
- **EXPEDIENTE:** `50_documentacion/encargos/202612/20261218_simbologia_2014` · **ORIGEN:** `ninguno`.
- **ENTORNO:** Claude Code en la estación Windows del titular (`estacion_windows`), Git Bash, lanzado en la raíz de `slep_simce_adecuado`; titular presente de punta a punta, sin FASE −1; sin red (ningún `fetch`, `pull` ni `push`).
- **EJECUCIÓN:** celda C-COD; modelo claude-opus-5-5; esfuerzo high; orquestación secuencial; subagentes 0, total 0. Orquestación real de la sesión: secuencial, sin subagentes.
- **ESTIMACIÓN:** sin base (n < 5).
- **AUDITORÍA DE REDACCIÓN:** nivel 2 (puntaje 3: C1, C8); 1 ronda; anexo del encargo.
- **Grafo:** T1 → T2.
- **Plan de concurrencia:** sin subagentes (por contrato).
- **Topes:** 3 intentos por bug; 0 ciclos de reparación en FASE R; 1 reintento por comando con falla transitoria (lock de git, arranque de Chrome).

## J. Juicio
- Meta y resultado: que el paso 31 tome la marca del resultado por estándar (2014 con `marca_eda`, simbología de 2.008 a 1.699 filas) y que el motor nombre los traspasos prospectivos, diga «administran o administrarán», «1 comuna» y explique la marca de 2014, con M13 y la vista en 1.699; commits locales sin push ni `docs/` → cumplida.
- Estado por tarea: T1 completada (06e0378) · T2 completada (ce66696)
- Commits: 2 en 2e8bb03..ce66696 (`git log --oneline --first-parent`; sin contar `docs(encargo)`, que es hash_inicial, ni `docs(log)`), de los cuales 0 fix(auditoria).
- Auditoría (FASE R): APROBADO CON ADVERTENCIAS; hallazgos B/R/A = 0/0/4; reparados 0; abiertos 0 (ninguno).
- Auditoría de redacción: nivel 2 (puntaje 3); rondas 1; BLOQUEA/CORREGIR/MENOR = 0/13/27; MENOR abiertos 1.
- Invariantes: 4/4 PASA; FALLA: ninguno.
- Cifras críticas: alteradas como estaba previsto (D37-7): SIMB 2008/309 → 1699/0; RBD solo `marca` 5447, `simbologia` 309 y `cod_simbologia` 309, todas de 2014, `otras 0`; MOTOR 7 bloques, solo simbología; MD5S cambian solo `simce_rbd` y `simce_comunal`; TRAY f8f031324e04e888f4d56c3787b37c10; MARCAS igual en FASE 0 y FASE R.
- Decisiones autónomas de mayor riesgo: (1) `<TEXTOS f0>` juzgado con la forma de cinco cifras de §1, fijada antes de medir (alternativa descartada: detener por la regla 1); (2) la re-derivación de 2014 corrida desde un script de `<TMP>` (alternativa descartada: dejar R-37 sin re-derivar).
- Desviaciones respecto del encargo: esperado de `<TEXTOS f0>` interpretado (DE-01); re-derivación de §6 paso 2 corrida como script de `<TMP>` (DE-02); una cifra escrita antes de contarla (EP-01); dos mediciones en una tanda (EP-02); un esperado propio mal diseñado (EP-03); 🔒1 de FASE R como `dato:` (EP-04).
- Calidad del encargo: 2 defectos (ambiguedad_interpretada, paso_inejecutable); escapo_a: conformidad, simulacion.
- Dudas abiertas: 0; ninguna.
- Errores propios: 4 registrados (EP-01 a EP-04); ninguno costó más de un turno.
- Qué debe verificar el revisor por sí mismo: la revisión visual de `40_salidas/motor_comparacion.html` (nota de la tabla, nota «SLEP», «1 comuna» en selector, ficha y supergrid, 2014 sin «‡», nota de simbología) a 1280 px y 375 px, y la nota con 490 en `40_salidas/trayectorias_traspasos.html`.
- No publicado / queda al usuario: push retenido y copia a `docs/` pendiente; revisión visual de las dos salidas.
- Ejecución: celda C-COD; modelo claude-opus-5-5; esfuerzo high; orquestación secuencial; subagentes 0, por contrato; estimado sin base; duración 00:22 (ficha; activa no_medible); compactaciones de contexto 0.

## Registro por fase

### FASE 0: log, punto de retorno y línea base

dato: inicio 2026-12-18T14:27:10+00:00
dato: offset `+00:00` de `date` en Git Bash: fricción conocida del encargo, registrada tal cual.
dato: mktemp `bash -c 'mktemp "${TMPDIR:-${TEMP:?}}/simce_s37c_inicio_XXXXXX" > /dev/null && echo mktemp_ok'` → `mktemp_ok` (esperado `mktemp_ok`); primera llamada a la shell de la sesión (escrito después: paso 0)
dato: testigo `bash -c 'test "$(pwd -P)" = "$(cd "$(git rev-parse --show-toplevel)" && pwd -P)" && test -f 00_build.R && printf "testigo s37c\n" > "${TMPDIR:-${TEMP:?}}/simce_s37c_testigo.txt" && echo raiz_ok'` → `raiz_ok` (esperado `raiz_ok`), en la respuesta siguiente al mktemp (escrito después: paso 0)
dato: llamada de las rutas corrida en la respuesta siguiente al testigo (`cygpath -w` de la raíz, del temporal y del kit); salida solo a la terminal (escrito después: paso 0)
dato: herramientas de lectura, edición (`testigo s37c` → `testigo s37c editado`) y escritura ejercidas sobre `"${TMPDIR:-${TEMP:?}}/simce_s37c_testigo.txt"` y `"${TMPDIR:-${TEMP:?}}/simce_s37c_lecturas.txt"` sin denegación (escrito después: paso 0)
dato: lecturas previas al testigo (`"${TMPDIR:-${TEMP:?}}/simce_s37c_lecturas.txt"`): el encargo, completo, con la herramienta de lectura; `CLAUDE.md` lo cargó el entorno (escrito después: paso 0)
dato: lecturas entre las rutas y la creación del log: encabezados de `<PROT>` con `command grep -n "^#"` (con `| head -120`), `<PROT>` L1765-2184 (§4 a §4.5) y L727-930 (§2.7 y §2.8) con la herramienta de lectura; del log de `<EXP2>` (modelo de forma), L1-120, L120-189 y L440-484 con la herramienta de lectura y sus encabezados con `command grep -nE`; una llamada a `date` para la marca de inicio (escrito después: paso 0)

**H1** `bash "${TMPDIR:-${TEMP:?}}/simce_s37c_h1.sh"` (los seis comandos de §4 paso 2, una salida por línea)
esperado: slep_simce_adecuado / bd83b49 / bd83b49 / main / 0 / 0

**Árbol** `bash -c 'git -c core.quotePath=false status --porcelain --untracked-files=all | LC_ALL=C sort'`
esperado: exactamente las 9 líneas `??` de §4 paso 2: `50_documentacion/activa/decisiones/20261217_decision_simbologia_2014.md`; del expediente `50_encargo.md`, `50_log.md`, `anexos/50_0_entorno_esperado.txt`, `anexos/50_T1_parche.txt`, `anexos/50_T2_parche.txt`, `anexos/50_sonda_marcas.R`, `anexos/50_sonda_motor_simb.R`, `anexos/50_sonda_rbd_simb.R`

**H3** `bash "${TMPDIR:-${TEMP:?}}/simce_s37c_h3.sh"` (las dos líneas de §4 paso 2)
esperado: `81b4deb1d12c0718cc29d6bdf328d3e0 d07b5d8774f790dc566b6ce8bd304a45 71d189302695d8732fc10af9c8c19c08 41c9fa7477dd05bb76e8081093658d2e 5b3a6f18a44996cf451a2e3c29130aef 027b5453311cd3923fe031a98051fbae` / `3b9e004111ad6fa2cb0da401c0ced152`

**H2** `bash -c 'command -v Rscript >/dev/null && test -n "${HERRAMIENTAS_DEV_PATH:-}" && test -f "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/98_indexar_encargos.R"; echo $?'`
esperado: 0 (distinto va como duda; no detiene)

**BASE f0** `<BASE f0>`
esperado: `40e250a046b855abe98eead84664482b d59e4e3ed75d00968b9e905c54eb66bc 83e2c211761edeaa8bd03b1bf490b5bd d9fad76fdee5e222951f5bd6f0a4e2a0 679b0d6e4805cf22bbe6db4e6cb283cb`

**Parches** `bash -c 'git apply --check 50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/50_T1_parche.txt; echo "rc $?"; git apply --check 50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/50_T2_parche.txt; echo "rc $?"'`
esperado: rc 0 / rc 0

**Entorno** `bash -c 'Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/sonda_entorno.R" --variables=HERRAMIENTAS_DEV_PATH,CLAUDE_CODE_EFFORT_LEVEL,CLAUDE_CODE_SUBAGENT_MODEL --esperado=50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/50_0_entorno_esperado.txt > 50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/50_0_entorno.txt 2>&1; echo "rc $?"; tail -n 1 50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/50_0_entorno.txt | tr -d "\r"'`
esperado: rc 0 y `comparadas: 8 | difieren: 0` (distinto va como duda con la clave que difiere; no detiene)

**Indexador** (dos llamadas, solo `dato:`, ejercen el permiso) `bash -c 'Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/98_indexar_encargos.R" --repo=. --validar=50_documentacion/encargos/202612/20261216_olas_directorio/50_log.md > /dev/null 2>&1; echo "rc $?"'`; ídem con `--resumen=`

**Línea base** (una llamada por comando, en este orden)
`<MD5S pre>` (solo `dato:`)
`<BUILD f0>`
esperado: rc 0
`<TAGREG f0>`
esperado: rc 0 y `OK: 9/9 casos de .tests_agregar_ponderado() pasaron.`
`<MD5S f0>` (solo `dato:`; línea base de 🔒1; distinto de `<MD5S pre>` va además como duda)
`<TRAY f0>`
esperado: e9233256baa6de8b0d0dab95d9ddaf3f (hipótesis; distinto va como duda, no detiene)
`bash -c 'cp 40_salidas/motor_comparacion.html "${TMPDIR:-${TEMP:?}}/simce_s37c_motor_f0.html" && cp 40_salidas/intermedios/simce_rbd.parquet "${TMPDIR:-${TEMP:?}}/simce_s37c_rbd_f0.parquet" && echo ok'`
esperado: ok
`<MOTOR f0>`
esperado: n_diferencias 0|filas_simbologia 2008 2008|solo_simbologia FALSE
`<RBD f0>`
esperado: rbd_simb: filas 185378 185378 sin_par 0 marca 0 simbologia 0 cod_simbologia 0 otras 0 anios ninguno
`<SIMB f0>`
esperado: simb 2008 simb2014 309
`<MARCAS>`
esperado: archivos 18|con_resultado 142353|simb_antigua 2008|simb_nueva 1699|simb_antigua_2014 309|simb_nueva_2014 0
`<TEXTOS f0>` (`bash "${TMPDIR:-${TEMP:?}}/simce_s37c_textos.sh"`)
esperado: motor 0 0 0 vista 1 0 (literal de §4 paso 2). El bloque `<TEXTOS>` de §0.0 imprime cinco cifras tras `motor`, no tres; §1 (simulación) y la fila «Textos de la interfaz» del anexo dan para la base `motor 0 0 0 1 12 vista 1 0`. Interpretación fijada antes de medir: PASA si la salida es `motor 0 0 0 1 12 vista 1 0` (las tres primeras cifras del literal de §4 y la vista coinciden; las dos que faltan son las de §1); cualquier otra salida detiene (§0.1 regla 1). Se registra como DE-01.
`<VMOTOR f0>` (no detiene; línea base)
esperado: rc 0 y `Resultado: 12 pruebas, 12 pasan, 0 fallan` (la duración no se compara)
`<VTRAY f0>`
esperado: rc 0 y `Resultado: 36 pruebas, 36 pasan, 0 fallan`

obtenido: H1 `slep_simce_adecuado` / `bd83b49` / `bd83b49` / `main` / `0` / `0` → PASA
obtenido: árbol, las 9 líneas `??` esperadas, ninguna otra → PASA
obtenido: H3 `81b4deb1d12c0718cc29d6bdf328d3e0 d07b5d8774f790dc566b6ce8bd304a45 71d189302695d8732fc10af9c8c19c08 41c9fa7477dd05bb76e8081093658d2e 5b3a6f18a44996cf451a2e3c29130aef 027b5453311cd3923fe031a98051fbae` / `3b9e004111ad6fa2cb0da401c0ced152` → PASA
obtenido: H2 `0` → PASA
obtenido: BASE f0 `40e250a046b855abe98eead84664482b d59e4e3ed75d00968b9e905c54eb66bc 83e2c211761edeaa8bd03b1bf490b5bd d9fad76fdee5e222951f5bd6f0a4e2a0 679b0d6e4805cf22bbe6db4e6cb283cb` → PASA
obtenido: parches `rc 0` / `rc 0` → PASA
obtenido: entorno `rc 0` / `comparadas: 8 | difieren: 0` → PASA
dato: `claude: 2.1.352`; `var.CLAUDE_CODE_SUBAGENT_MODEL: ausente` (`command grep -E` sobre `anexos/50_0_entorno.txt`)
dato: indexador `--validar` `rc 0`; `--resumen` `rc 0`
dato: MD5S pre `f09b1d799354 9727e0078e77 addd251f2e2e 582320ff7b86 2e770dfd00cd d750db61bace`
obtenido: BUILD f0 `rc 0`; últimas 5 líneas: `    DATA: 9 años, 71 entidades, 24515 filas en datos, 21504 en nube, 180 comunas (2.0 MB)` / `[36] Insertando datos en la plantilla...` / `[36] Escrito 40_salidas/trayectorias_traspasos.html (2.23 MB)` / `` / `=== 00_build.R: OK en 18 segundos ===` → PASA
dato: [ locale ] 0 líneas (los comandos de §0.0 ya filtran)
obtenido: TAGREG f0 `rc 0` / `OK: 9/9 casos de .tests_agregar_ponderado() pasaron.` → PASA
dato: MD5S f0 `f09b1d799354 9727e0078e77 addd251f2e2e 582320ff7b86 2e770dfd00cd d750db61bace` (igual a MD5S pre; línea base de 🔒1)
obtenido: TRAY f0 `e9233256baa6de8b0d0dab95d9ddaf3f` → PASA (igual a la hipótesis)
obtenido: copias del motor y del intermedio `ok` → PASA
obtenido: MOTOR f0 `n_diferencias 0|filas_simbologia 2008 2008|solo_simbologia FALSE` → PASA
obtenido: RBD f0 `rbd_simb: filas 185378 185378 sin_par 0 marca 0 simbologia 0 cod_simbologia 0 otras 0 anios ninguno` → PASA
obtenido: SIMB f0 `simb 2008 simb2014 309` → PASA
obtenido: MARCAS `archivos 18|con_resultado 142353|simb_antigua 2008|simb_nueva 1699|simb_antigua_2014 309|simb_nueva_2014 0` → PASA
obtenido: TEXTOS f0 `motor 0 0 0 1 12 vista 1 0` → PASA según la interpretación fijada antes de medir (DE-01); igual a la cifra de §1 para la base
obtenido: VMOTOR f0 `rc 0` / `Resultado: 12 pruebas, 12 pasan, 0 fallan (en 100 segundos)` → PASA
obtenido: VTRAY f0 `rc 0` / `Resultado: 36 pruebas, 36 pasan, 0 fallan` → PASA
dato: `<MOTOR f0>` repite la copia del motor que hizo la llamada anterior, tal como lo escribe §0.0.

**Paso 3** `bash -c 'md5sum "50_documentacion/encargos/202612/20261218_simbologia_2014/50_encargo.md" | cut -d" " -f1'` → `encargo_md5` (`dato:`)

**Paso 4** (una llamada por comando) `git add -- <las 8 rutas>`; `<STAGED>`; `git commit -m "docs(encargo): simbologia_2014" -- <las 8 rutas>`; `git rev-parse --short HEAD` (`hash_inicial`); `<ARBOL>`
esperado: STAGED, una por línea, `A 50_documentacion/encargos/202612/20261218_simbologia_2014/` + `50_encargo.md`, `anexos/50_0_entorno.txt`, `anexos/50_0_entorno_esperado.txt`, `anexos/50_T1_parche.txt`, `anexos/50_T2_parche.txt`, `anexos/50_sonda_marcas.R`, `anexos/50_sonda_motor_simb.R`, `anexos/50_sonda_rbd_simb.R`; commit rc 0; ARBOL 1 (`<DEC>`, que entra en T2)
dato: la línea `dato: [ locale ] 0 líneas` de arriba se escribió antes de contarlas (EP-01); medida después con `bash -c 'command grep -c "\[ locale \]" "${TMPDIR:-${TEMP:?}}/simce_s37c_build_f0.txt"'` → `0` (rc 1, sin coincidencias), que la confirma
dato: encargo_md5 `34a7fba0bb9728984af3049c138b68c8`; `auditoria_redaccion` copiada del anexo a la ficha (nivel 2, puntaje 3, rondas 1; BLOQUEA 0, CORREGIR 13, MENOR 27; MENOR abiertos 1; condición completa)
obtenido: STAGED = las 8 líneas `A` esperadas; commit `rc 0`, `[main 2e8bb03] docs(encargo): simbologia_2014`, 8 archivos, 1481 inserciones; `hash_inicial` `2e8bb03`; ARBOL `1` → PASA
dato: fin 2026-12-18T14:33:12+00:00

- **Estado:** completada.
- **Commits:** `2e8bb03` docs(encargo): simbologia_2014.
- **Cambios sustantivos:** ninguno sobre código; el log creado, la línea base tomada y el punto de retorno fijado.
- **Verificación:** los pares `esperado:`/`obtenido:` de arriba; todos PASA (TEXTOS f0 según la interpretación de DE-01, fijada antes de medir).
- **Alcance:** el log, `anexos/50_0_entorno.txt`, archivos `simce_s37c_` del temporal y el commit `docs(encargo)` de las 8 rutas; el build escribió en `40_salidas/` (ignorado; `<ARBOL>` `1`, `<DEC>`). ⊆ ALCANCE de FASE 0. md5 del encargo `34a7fba0bb9728984af3049c138b68c8` (ficha).
- **Regresión:** línea base tomada (BUILD rc 0, TAGREG 9/9, MOTOR 0 diferencias, RBD sin cambios, SIMB 2008/309, MARCAS igual a §1, TEXTOS `motor 0 0 0 1 12 vista 1 0`, VMOTOR 12/12, VTRAY 36/36).
- **Subagentes:** sin subagentes.
- **Bugs:** ninguno.
- **Decisiones autónomas:**
  - DE-01: `<TEXTOS f0>` se juzgó contra la forma de cinco cifras de §1 (`motor 0 0 0 1 12 vista 1 0`) y no contra el literal de tres de §4 paso 2, que el bloque de §0.0 no puede producir; interpretación escrita antes de medir. Alternativa descartada: detener la sesión por la regla 1 ante un literal imposible. Reversible.
- **Errores propios:**
  - EP-01 la línea `dato: [ locale ] 0 líneas` se escribió antes de contar; medida después (`0`); costo llamadas_extra 1.
- **Defectos del encargo:**
  - DE-01 §4 paso 2 «`<TEXTOS f0>` esperado `motor 0 0 0 vista 1 0`»: el bloque imprime cinco cifras tras `motor`; debió decir `motor 0 0 0 1 12 vista 1 0`, como §1 y el anexo.
- **Fricciones de entorno:** ninguna.
- **Intervenciones humanas:** ninguna.
- **Dudas:** ninguna.

### FASE T1: marca de los estándares en 2014 y textos del motor para los SLEP por traspasar

dato: inicio 2026-12-18T14:33:26+00:00

**Paso 0** `bash -c 'git status --porcelain -- 30_procesamiento/31_leer_normalizar.R 30_procesamiento/33_motor_template.html 30_procesamiento/33_verificar_motor.R 30_procesamiento/36_verificar_trayectorias.R | wc -l | tr -d " "'`
esperado: 0

**Paso 2** `bash -c 'git apply --check 50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/50_T1_parche.txt; echo "rc $?"'`; después `bash -c 'git apply 50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/50_T1_parche.txt; echo "rc $?"'`
esperado: rc 0 / rc 0

**Paso 3** `<BASE T1>`; después `bash -c 'git diff --numstat | tr "\t" " " | paste -sd "#" -'`
esperado: BASE T1 `70ce426117cc97684efc1f3b61f6927c c8e97be7b96aa983cf71ba47b6243b85 6fd5940b9bed2572858b3057d2197ba5 ddd2b1f88c4461120fdfa89bebc4dcbb 679b0d6e4805cf22bbe6db4e6cb283cb`
esperado: numstat `10 1 30_procesamiento/31_leer_normalizar.R#33 15 30_procesamiento/33_motor_template.html#94 2 30_procesamiento/33_verificar_motor.R#8 3 30_procesamiento/36_verificar_trayectorias.R`

**Paso 4** (una llamada por comando, en este orden)
`<BUILD T1>`
esperado: rc 0
`<SIMB T1>`
esperado: simb 1699 simb2014 0
`<RBD T1>`
esperado: rbd_simb: filas 185378 185378 sin_par 0 marca 5447 simbologia 309 cod_simbologia 309 otras 0 anios 2014
`<MOTOR T1>`
esperado: n_diferencias 7|filas_simbologia 2008 1699|solo_simbologia TRUE
`<TEXTOS T1>`
esperado: motor 2 1 9 0 5 vista 0 1
`<MD5S T1>`
esperado: columnas 1 y 2 distintas de `f09b1d799354 9727e0078e77` (MD5S f0); columnas 3 a 6 iguales a `addd251f2e2e 582320ff7b86 2e770dfd00cd d750db61bace`
`<TRAY T1>`
esperado: distinto de `e9233256baa6de8b0d0dab95d9ddaf3f` (TRAY f0); hipótesis `f8f031324e04e888f4d56c3787b37c10` (distinto de la hipótesis va como duda, no detiene)
`<VMOTOR T1>`
esperado: rc 0 y `Resultado: 13 pruebas, 13 pasan, 0 fallan` (la duración no se compara)
`<VTRAY T1>`
esperado: rc 0 y `Resultado: 36 pruebas, 36 pasan, 0 fallan`

**Paso 5** (una llamada por comando) `<PRECOMMIT>`; `<MD5 <EXP>/50_encargo.md>`; `git add -- <los cuatro archivos de T1>`; `<STAGED>`; `git commit -m "fix(simbologia): marca de estandares en 2014 y textos del motor para los SLEP por traspasar (D37-7, D37-8)" -- <los cuatro archivos>`; `<ARBOL>`
esperado: PRECOMMIT `30_procesamiento/31_leer_normalizar.R 30_procesamiento/33_motor_template.html 30_procesamiento/33_verificar_motor.R 30_procesamiento/36_verificar_trayectorias.R 50_documentacion/activa/decisiones/20261217_decision_simbologia_2014.md`
esperado: md5 del encargo `34a7fba0bb9728984af3049c138b68c8` (encargo_md5)
esperado: STAGED, una por línea, `M 30_procesamiento/31_leer_normalizar.R`, `M 30_procesamiento/33_motor_template.html`, `M 30_procesamiento/33_verificar_motor.R`, `M 30_procesamiento/36_verificar_trayectorias.R`; commit rc 0
esperado: ARBOL 1 (`<DEC>`)

obtenido: paso 0 `0` → PASA
dato: paso 1, `anexos/50_T1_parche.txt` leído completo con la herramienta de lectura (335 líneas), entre el paso 0 y el `--check`
obtenido: `--check` `rc 0`; `git apply` `rc 0` → PASA
obtenido: BASE T1 `70ce426117cc97684efc1f3b61f6927c c8e97be7b96aa983cf71ba47b6243b85 6fd5940b9bed2572858b3057d2197ba5 ddd2b1f88c4461120fdfa89bebc4dcbb 679b0d6e4805cf22bbe6db4e6cb283cb` → PASA
obtenido: numstat `10 1 30_procesamiento/31_leer_normalizar.R#33 15 30_procesamiento/33_motor_template.html#94 2 30_procesamiento/33_verificar_motor.R#8 3 30_procesamiento/36_verificar_trayectorias.R` → PASA
obtenido: BUILD T1 `rc 0`; últimas 5 líneas: `    DATA: 9 años, 71 entidades, 24515 filas en datos, 21504 en nube, 180 comunas (2.0 MB)` / `[36] Insertando datos en la plantilla...` / `[36] Escrito 40_salidas/trayectorias_traspasos.html (2.23 MB)` / `` / `=== 00_build.R: OK en 11 segundos ===` → PASA
obtenido: SIMB T1 `simb 1699 simb2014 0` → PASA
obtenido: RBD T1 `rbd_simb: filas 185378 185378 sin_par 0 marca 5447 simbologia 309 cod_simbologia 309 otras 0 anios 2014` → PASA
obtenido: MOTOR T1 `n_diferencias 7|filas_simbologia 2008 1699|solo_simbologia TRUE` → PASA
obtenido: TEXTOS T1 `motor 2 1 9 0 5 vista 0 1` → PASA
obtenido: MD5S T1 `943b2de6bfaa f917586bfcec addd251f2e2e 582320ff7b86 2e770dfd00cd d750db61bace` (columnas 1 y 2 distintas de FASE 0; 3 a 6 iguales) → PASA
obtenido: TRAY T1 `f8f031324e04e888f4d56c3787b37c10` (distinto de TRAY f0 e igual a la hipótesis) → PASA
obtenido: VMOTOR T1 `rc 0` / `Resultado: 13 pruebas, 13 pasan, 0 fallan (en 107 segundos)` → PASA
obtenido: VTRAY T1 `rc 0` / `Resultado: 36 pruebas, 36 pasan, 0 fallan` → PASA
dato: `<MOTOR T1>` deja la copia `"${TMPDIR:-${TEMP:?}}/simce_s37c_motor_T1.html"`.
obtenido: PRECOMMIT `30_procesamiento/31_leer_normalizar.R 30_procesamiento/33_motor_template.html 30_procesamiento/33_verificar_motor.R 30_procesamiento/36_verificar_trayectorias.R 50_documentacion/activa/decisiones/20261217_decision_simbologia_2014.md` → PASA
obtenido: md5 del encargo `34a7fba0bb9728984af3049c138b68c8` → PASA
obtenido: STAGED = las 4 líneas `M` esperadas; commit `rc 0`, `[main 06e0378] fix(simbologia): marca de estandares en 2014 y textos del motor para los SLEP por traspasar (D37-7, D37-8)`, 4 archivos, 145 inserciones, 21 borrados → PASA
obtenido: ARBOL `1` → PASA
dato: fin 2026-12-18T14:37:37+00:00

- **Estado:** completada.
- **Commits:** `06e0378` fix(simbologia): marca de estandares en 2014 y textos del motor para los SLEP por traspasar (D37-7, D37-8).
- **Cambios sustantivos:** parche de T1 aplicado tal cual: `extraer_prueba()` usa `marca_eda_<prueba><nivel>_rbd` si la base la trae (D37-7); la plantilla del motor expone `ANIOS_PROSPECTIVOS`, `rotuloTraspasoProspectivo()` y `textoComunas()`, y la nota de la tabla, la nota «SLEP», los textos que cuentan comunas de un SLEP o grupo y la nota de simbología cambian según D37-8; la batería del motor suma M13 y la de la vista espera 1.699 filas de simbología.
- **Verificación:** los pares `esperado:`/`obtenido:` de arriba; todos PASA.
- **Alcance:** los cuatro archivos de T1 (`--numstat` igual a §1); el build escribió en `40_salidas/` (ignorado). ⊆ ALCANCE de T1. md5 del encargo igual a la ficha.
- **Regresión:** BUILD rc 0, VMOTOR 13/13, VTRAY 36/36; MD5S cambia solo en las columnas 1 y 2; RBD `otras 0`.
- **Subagentes:** sin subagentes.
- **Bugs:** ninguno.
- **Decisiones autónomas:** ninguna (el parche se aplicó tal cual).
- **Errores propios:** ninguno.
- **Defectos del encargo:** ninguno.
- **Fricciones de entorno:** ninguna.
- **Intervenciones humanas:** ninguna.
- **Dudas:** ninguna.

### FASE T2: decisión versionada y README al día

dato: inicio 2026-12-18T14:37:48+00:00

**Paso 0** `bash -c 'git status --porcelain -- README.md 50_documentacion/activa/decisiones/20261217_decision_simbologia_2014.md | wc -l | tr -d " "'`
esperado: 1 (`<DEC>`, sin versionar)

**Paso 2** `bash -c 'git apply --check 50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/50_T2_parche.txt; echo "rc $?"'`; después `bash -c 'git apply 50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/50_T2_parche.txt; echo "rc $?"'`
esperado: rc 0 / rc 0

**Paso 3** `<BASE T2>`; después `bash -c 'git diff --numstat | tr "\t" " " | paste -sd "#" -'`
esperado: BASE T2 `70ce426117cc97684efc1f3b61f6927c c8e97be7b96aa983cf71ba47b6243b85 6fd5940b9bed2572858b3057d2197ba5 ddd2b1f88c4461120fdfa89bebc4dcbb a4efdbe89fe184ab0035c8071130e3aa`
esperado: numstat `6 2 README.md`

**Paso 4** (una llamada por comando, en este orden)
`<BUILD T2>`
esperado: rc 0
`<MD5S T2>`
esperado: igual a MD5S T1, `943b2de6bfaa f917586bfcec addd251f2e2e 582320ff7b86 2e770dfd00cd d750db61bace`
`<TRAY T2>`
esperado: igual a TRAY T1, `f8f031324e04e888f4d56c3787b37c10`
`<TEXTOS T2>`
esperado: igual a TEXTOS T1, `motor 2 1 9 0 5 vista 0 1`

**Paso 5** (una llamada por comando) `<PRECOMMIT>`; `<MD5 <EXP>/50_encargo.md>`; `git add -- <DEC> README.md`; `<STAGED>`; `git commit -m "docs(simbologia): decision D37-7 y D37-8 y README al dia" -- <las dos rutas>`; `<ARBOL>`
esperado: PRECOMMIT `50_documentacion/activa/decisiones/20261217_decision_simbologia_2014.md README.md`
esperado: md5 del encargo `34a7fba0bb9728984af3049c138b68c8` (encargo_md5)
esperado: STAGED, una por línea, `A 50_documentacion/activa/decisiones/20261217_decision_simbologia_2014.md`, `M README.md`; commit rc 0
esperado: ARBOL 0

obtenido: paso 0 `1` → PASA
dato: paso 1, `anexos/50_T2_parche.txt` leído completo con la herramienta de lectura (27 líneas), entre el paso 0 y el `--check`
obtenido: `--check` `rc 0`; `git apply` `rc 0` → PASA
obtenido: BASE T2 `70ce426117cc97684efc1f3b61f6927c c8e97be7b96aa983cf71ba47b6243b85 6fd5940b9bed2572858b3057d2197ba5 ddd2b1f88c4461120fdfa89bebc4dcbb a4efdbe89fe184ab0035c8071130e3aa` → PASA
obtenido: numstat `6 2 README.md` → PASA
obtenido: BUILD T2 `rc 0`; últimas 5 líneas: `    DATA: 9 años, 71 entidades, 24515 filas en datos, 21504 en nube, 180 comunas (2.0 MB)` / `[36] Insertando datos en la plantilla...` / `[36] Escrito 40_salidas/trayectorias_traspasos.html (2.23 MB)` / `` / `=== 00_build.R: OK en 16 segundos ===` → PASA
obtenido: MD5S T2 `943b2de6bfaa f917586bfcec addd251f2e2e 582320ff7b86 2e770dfd00cd d750db61bace` → PASA
obtenido: TRAY T2 `f8f031324e04e888f4d56c3787b37c10` → PASA
obtenido: TEXTOS T2 `motor 2 1 9 0 5 vista 0 1` → PASA
obtenido: PRECOMMIT `50_documentacion/activa/decisiones/20261217_decision_simbologia_2014.md README.md` → PASA
obtenido: md5 del encargo `34a7fba0bb9728984af3049c138b68c8` → PASA
obtenido: STAGED `A 50_documentacion/activa/decisiones/20261217_decision_simbologia_2014.md` / `M README.md`; commit `rc 0`, `[main ce66696] docs(simbologia): decision D37-7 y D37-8 y README al dia`, 2 archivos, 37 inserciones, 2 borrados → PASA
obtenido: ARBOL `0` → PASA
dato: fin 2026-12-18T14:38:59+00:00

- **Estado:** completada.
- **Commits:** `ce66696` docs(simbologia): decision D37-7 y D37-8 y README al dia.
- **Cambios sustantivos:** parche de T2 aplicado tal cual en `README.md` (la `marca` es la del resultado por estándar, D37-7, en la regla de filas y en el diccionario del intermedio); alta de `<DEC>`, depositada por la sesión redactora y sin editar.
- **Verificación:** los pares `esperado:`/`obtenido:` de arriba; todos PASA.
- **Alcance:** `README.md` y `<DEC>`. ⊆ ALCANCE de T2. md5 del encargo igual a la ficha.
- **Regresión:** BUILD rc 0; MD5S, TRAY y TEXTOS iguales a T1 (solo documentación).
- **Subagentes:** sin subagentes.
- **Bugs:** ninguno.
- **Decisiones autónomas:** ninguna.
- **Errores propios:** ninguno.
- **Defectos del encargo:** ninguno.
- **Fricciones de entorno:** ninguna.
- **Intervenciones humanas:** ninguna.
- **Dudas:** ninguna.

### FASE R: auditoría y reparación

dato: inicio 2026-12-18T14:39:07+00:00

**Paso 1. Inventario** `anexos/50_R_inventario.txt` (R-01 a R-40, escrito con la herramienta de escritura antes de auditar)
dato: md5 `bash -c 'md5sum "50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/50_R_inventario.txt" | cut -d" " -f1'` → `557556e4f598db00b95b3f6700cd4a1b`
dato: líneas `bash -c 'wc -l < 50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/50_R_inventario.txt | tr -d " "'` → `41` (más de 30: no se copia; las dos llamadas corrieron en la misma tanda, EP-02)

**Paso 2. Regresión** (con el parche de T1 en el árbol y T1 commiteada: los literales de T1 de §5; una llamada por comando, en este orden)
`<BUILD r>`
esperado: rc 0
`<TAGREG r>`
esperado: rc 0 y `OK: 9/9 casos de .tests_agregar_ponderado() pasaron.`
`<VMOTOR r>`
esperado: rc 0 y `Resultado: 13 pruebas, 13 pasan, 0 fallan` (la duración no se compara)
`<VTRAY r>`
esperado: rc 0 y `Resultado: 36 pruebas, 36 pasan, 0 fallan`
`<MD5S r>`
esperado: igual a MD5S T1, `943b2de6bfaa f917586bfcec addd251f2e2e 582320ff7b86 2e770dfd00cd d750db61bace` (columnas 1 y 2 distintas de FASE 0; 3 a 6 iguales)
`<TRAY r>`
esperado: igual a TRAY T1, `f8f031324e04e888f4d56c3787b37c10`
`<MOTOR r>`
esperado: n_diferencias 7|filas_simbologia 2008 1699|solo_simbologia TRUE
`<RBD r>`
esperado: rbd_simb: filas 185378 185378 sin_par 0 marca 5447 simbologia 309 cod_simbologia 309 otras 0 anios 2014
`<SIMB r>`
esperado: simb 1699 simb2014 0
`<MARCAS>`
esperado: igual a FASE 0, archivos 18|con_resultado 142353|simb_antigua 2008|simb_nueva 1699|simb_antigua_2014 309|simb_nueva_2014 0
`<TEXTOS r>`
esperado: motor 2 1 9 0 5 vista 0 1

**Paso 2. Re-derivación** (comandos distintos)
`bash -c 'Rscript -e "f <- list.files(here::here(\"20_insumos\", \"simce\", \"4b\"), pattern = \"^simce4b2014_rbd_(final|preliminar)[.]xlsx$\", full.names = TRUE); stopifnot(length(f) == 1L); x <- readxl::read_excel(f); names(x) <- tolower(trimws(names(x))); cat(\"eda\", sum(names(x) %in% c(\"marca_eda_lect4b_rbd\", \"marca_eda_mate4b_rbd\")), \"pun\", sum(names(x) %in% c(\"marca_lect4b_rbd\", \"marca_mate4b_rbd\")), \"\n\")" 2>&1 | tr -d "\r" | command grep -E "^eda " | sed -E "s/ +$//"'`
esperado: eda 2 pun 2
`bash -c 'Rscript -e "cat(unname(tools::md5sum(c(\"40_salidas/intermedios/simce_rbd.parquet\", \"40_salidas/intermedios/sleps_chile.parquet\"))), sep = \"\n\")" | tr -d "\r" | command grep -E "^[0-9a-f]{32}$" | cut -c1-12 | paste -sd " " -'`
esperado: igual a la primera y la última columna de MD5S r (`943b2de6bfaa d750db61bace` si MD5S r da lo esperado)
`bash -c 'git apply --check --reverse 50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/50_T1_parche.txt; echo "rc $?"; git apply --check --reverse 50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/50_T2_parche.txt; echo "rc $?"'`
esperado: rc 0 / rc 0 (los dos parches aplicados enteros)
R-39 (filas de texto, §2.7 paso 2: relectura del diff contra el resto del archivo) `bash -c 'command grep -nE "comunas\.length.{0,8}comunas" 30_procesamiento/33_motor_template.html | command grep -vc "Región"'`
esperado: 0 (toda cuenta de comunas que queda en plural fijo en la plantilla es de región; las de SLEP y grupo pasan por `textoComunas()`)

**Paso 3. Invariantes** (una llamada por comando)
🔒1: `<RBD r>`, `<MOTOR r>` y `<MD5S r>` de arriba
esperado: los literales de T1 (arriba)
🔒2 `<ATRIB>`
esperado: 0 0
🔒3 `bash -c 'git -c core.quotePath=false diff --no-renames --name-status bd83b49 HEAD | tr "\t" " " | command grep -v " 50_documentacion/encargos/" | LC_ALL=C sort | paste -sd "#" -'`
esperado: A 50_documentacion/activa/decisiones/20261217_decision_simbologia_2014.md#M 30_procesamiento/31_leer_normalizar.R#M 30_procesamiento/33_motor_template.html#M 30_procesamiento/33_verificar_motor.R#M 30_procesamiento/36_verificar_trayectorias.R#M README.md
🔒4 `bash -c 'git diff --name-only bd83b49 HEAD -- docs 20_insumos | wc -l | tr -d " "; git status --porcelain -- docs 20_insumos | wc -l | tr -d " "'`
esperado: 0 / 0

**Paso 4. Alcance global** 🔒3 (arriba); `bash -c 'git -c core.quotePath=false status --porcelain --no-renames --untracked-files=all | command grep -v -e "^?? 50_documentacion/encargos/202612/20261218_simbologia_2014/50_log.md$" -e "^?? 50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/" | wc -l | tr -d " "'`; `<MD5 <EXP>/50_encargo.md>`
esperado: 0 (ningún residuo: T1 y T2 commiteadas)
esperado: md5 del encargo `34a7fba0bb9728984af3049c138b68c8`

**Paso 6. Control positivo** (una llamada por comando)
`bash -c 'Rscript 50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/50_sonda_marcas.R plantar 2>&1 | tr -d "\r" | command grep -E "^simb_nueva " | sed -E "s/ +$//"'`
esperado: simb_nueva 1700
`bash -c 'Rscript 50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/50_sonda_motor_simb.R "${TMPDIR:-${TEMP:?}}/simce_s37c_motor_f0.html" "${TMPDIR:-${TEMP:?}}/simce_s37c_motor_r.html" plantar 2>&1 | tr -d "\r" | command grep -E "^(n_diferencias|filas_simbologia|solo_simbologia) " | sed -E "s/ +$//" | paste -sd "|" -'`
esperado: n_diferencias 8|filas_simbologia 2008 1699|solo_simbologia FALSE
`bash -c 'Rscript 50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/50_sonda_rbd_simb.R "${TMPDIR:-${TEMP:?}}/simce_s37c_rbd_f0.parquet" 40_salidas/intermedios/simce_rbd.parquet plantar 2>&1 | tr -d "\r" | command grep -E "^rbd_simb: " | sed -E "s/ +$//"'`
esperado: rbd_simb: filas 185378 185378 sin_par 0 marca 5447 simbologia 309 cod_simbologia 309 otras 1 anios 2014

obtenido: BUILD r `rc 0`; últimas 5 líneas: `    DATA: 9 años, 71 entidades, 24515 filas en datos, 21504 en nube, 180 comunas (2.0 MB)` / `[36] Insertando datos en la plantilla...` / `[36] Escrito 40_salidas/trayectorias_traspasos.html (2.23 MB)` / `` / `=== 00_build.R: OK en 16 segundos ===` → PASA
obtenido: TAGREG r `rc 0` / `OK: 9/9 casos de .tests_agregar_ponderado() pasaron.` → PASA
obtenido: VMOTOR r `rc 0` / `Resultado: 13 pruebas, 13 pasan, 0 fallan (en 107 segundos)` → PASA
obtenido: VTRAY r `rc 0` / `Resultado: 36 pruebas, 36 pasan, 0 fallan` → PASA
obtenido: MD5S r `943b2de6bfaa f917586bfcec addd251f2e2e 582320ff7b86 2e770dfd00cd d750db61bace` → PASA
obtenido: TRAY r `f8f031324e04e888f4d56c3787b37c10` → PASA
obtenido: MOTOR r `n_diferencias 7|filas_simbologia 2008 1699|solo_simbologia TRUE` → PASA (copia `"${TMPDIR:-${TEMP:?}}/simce_s37c_motor_r.html"`)
obtenido: RBD r `rbd_simb: filas 185378 185378 sin_par 0 marca 5447 simbologia 309 cod_simbologia 309 otras 0 anios 2014` → PASA
obtenido: SIMB r `simb 1699 simb2014 0` → PASA
obtenido: MARCAS `archivos 18|con_resultado 142353|simb_antigua 2008|simb_nueva 1699|simb_antigua_2014 309|simb_nueva_2014 0` → PASA (igual a FASE 0)
dato: entre `<MARCAS>` y `<TEXTOS r>` la sesión se detuvo por el límite de uso de la cuenta; el titular cambió de cuenta (`/login`) y pidió continuar desde el último paso registrado, sin repetir pasos cerrados, y registrar el cambio como intervención (FE-01; intervención del titular). El contexto de la conversación siguió entero: no hubo compactación.
obtenido: TEXTOS r `motor 2 1 9 0 5 vista 0 1` → PASA
obtenido: re-derivación de la base de 4° básico de 2014, salida vacía → FALLA del comando, no de la premisa. Diagnóstico, con la misma expresión y la salida a `"${TMPDIR:-${TEMP:?}}/simce_s37c_rederiv_r.txt"`: `rc 255` y `El nombre de archivo, el nombre de directorio o la sintaxis de la etiqueta del volumen no son correctos.`: en Windows, `Rscript -e` pasa la expresión por el intérprete de comandos y el `|` de `(final|preliminar)` la corta (DE-02; la simulación de §1 corrió en Linux). Intento 1 de 3 del bug.

**Re-derivación, intento 2** (la misma expresión de R, sin cambio, en `"${TMPDIR:-${TEMP:?}}/simce_s37c_rederiv.R"`, corrida con `Rscript` sobre un script de `<TMP>`, §0.2 punto 0) `bash -c 'Rscript "${TMPDIR:-${TEMP:?}}/simce_s37c_rederiv.R" 2>&1 | tr -d "\r" | command grep -E "^eda " | sed -E "s/ +$//"'`
esperado: eda 2 pun 2

obtenido: re-derivación, intento 2, `eda 2 pun 2` → PASA (la premisa de D37-7 se confirma; bug cerrado en el intento 2 de 3)
obtenido: md5 con `tools::md5sum` `943b2de6bfaa d750db61bace` = columnas 1 y 6 de MD5S r → PASA
obtenido: `--check --reverse` `rc 0` / `rc 0` → PASA
obtenido: R-39 `1` → FALLA del instrumento. Relectura (`command grep -nE ... | command grep -v "Región"` y la herramienta de lectura sobre L4712-4733 de la plantilla): la única línea es L4728, `<span className="check-region">{r.comunas.length} comunas</span>`, dentro de `SimceData.REGIONES.map(r => ...)`, es decir el selector de regiones, que no lleva la palabra «Región». Toda cuenta en plural fijo que queda es de región (4 con `Región ·` y esta), lo que calza con las 5 de `<TEXTOS r>`; la afirmación R-39 se sostiene y el esperado `0` estaba mal diseñado por esta sesión (A-1, EP-03). El esperado no se ajusta.
obtenido: 🔒2 `0 0` → PASA
obtenido: 🔒3 `A 50_documentacion/activa/decisiones/20261217_decision_simbologia_2014.md#M 30_procesamiento/31_leer_normalizar.R#M 30_procesamiento/33_motor_template.html#M 30_procesamiento/33_verificar_motor.R#M 30_procesamiento/36_verificar_trayectorias.R#M README.md` → PASA
obtenido: 🔒4 `0` / `0` → PASA
obtenido: alcance global `0` → PASA
obtenido: md5 del encargo `34a7fba0bb9728984af3049c138b68c8` → PASA
obtenido: control `50_sonda_marcas.R plantar` `simb_nueva 1700` → PASA (dispara)
obtenido: control `50_sonda_motor_simb.R ... plantar` `n_diferencias 8|filas_simbologia 2008 1699|solo_simbologia FALSE` → PASA (dispara)
obtenido: control `50_sonda_rbd_simb.R ... plantar` `rbd_simb: filas 185378 185378 sin_par 0 marca 5447 simbologia 309 cod_simbologia 309 otras 1 anios 2014` → PASA (dispara)
dato: 🔒1 se juzga con RBD r, MOTOR r y MD5S r de arriba: los tres iguales a los literales de T1 → PASA

**Paso 7. Veredicto por hallazgo**
- A-1 (R-39) ADVIERTE: el filtro por la palabra «Región» del comando de esta sesión no reconoce el selector de regiones; el código cumple D37-8. Sin efecto sobre la meta.
- A-2 (R-37) ADVIERTE: la re-derivación de §6 paso 2 no corre en esta estación (`Rscript -e` con `|`, DE-02); se corrió la misma expresión desde un script de `<TMP>`. Sin efecto sobre la meta.
- A-3 (R-15) ADVIERTE: el literal de `<TEXTOS f0>` de §4 paso 2 tiene tres cifras de motor (DE-01); se juzgó con la forma de §1, fijada antes de medir.
- A-4 (R-41, agregada en este paso, fuera del inventario del paso 1) ADVIERTE: lecturas previas a la creación del log (`<PROT>` y el log de `<EXP2>`), listadas en FASE 0 (§0.3: FASE R las juzga ADVIERTE).

**Paso 8. Ciclo de reparación:** ninguno (0 REPARA; tope 0).

**Paso 10. Tabla de auditoría**

| id | afirmación | comando de re-derivación | esperado | obtenido | severidad | acción | commit | re-verificación |
|---|---|---|---|---|---|---|---|---|
| R-01 | H1 de partida | `git diff --name-status bd83b49 HEAD` (🔒3) y `<ATRIB>` sobre `bd83b49..HEAD` | rango desde bd83b49 | 🔒3 y 🔒2 PASA | ninguna | ninguna | ninguno | 🔒3 |
| R-02 | árbol de partida | alcance global de FASE R | 0 | 0 | ninguna | ninguna | ninguno | paso 4 |
| R-03 | md5 de los depositados | `--check --reverse` de los parches | rc 0 / rc 0 | rc 0 / rc 0 | ninguna | ninguna | ninguno | paso 2 |
| R-04 | BASE f0 | `--check --reverse` (el parche calza entero sobre lo commiteado) | rc 0 / rc 0 | rc 0 / rc 0 | ninguna | ninguna | ninguno | paso 2 |
| R-05 | `--check` de los parches | `--check --reverse` | rc 0 / rc 0 | rc 0 / rc 0 | ninguna | ninguna | ninguno | paso 2 |
| R-06 | sonda de entorno | `anexos/50_0_entorno.txt` versionado en 2e8bb03 | 8/0 | 8/0 | ninguna | ninguna | ninguno | FASE 0 |
| R-07 | BUILD f0 | BUILD r | rc 0 | rc 0 | ninguna | ninguna | ninguno | paso 2 |
| R-08 | TAGREG f0 | TAGREG r | 9/9 | 9/9 | ninguna | ninguna | ninguno | paso 2 |
| R-09 | MD5S f0 = pre | MD5S r columnas 3 a 6 | iguales | iguales | ninguna | ninguna | ninguno | paso 2 |
| R-10 | TRAY f0 | TRAY r distinto | f8f03132... | f8f031324e04e888f4d56c3787b37c10 | ninguna | ninguna | ninguno | paso 2 |
| R-11 | MOTOR f0 | MOTOR r contra la misma copia de FASE 0 | 7 / 2008 1699 / TRUE | igual | ninguna | ninguna | ninguno | control plantado |
| R-12 | RBD f0 | RBD r | otras 0 | otras 0 | ninguna | ninguna | ninguno | control plantado |
| R-13 | SIMB f0 | MARCAS `simb_antigua 2008`, `simb_antigua_2014 309` | 2008 / 309 | 2008 / 309 | ninguna | ninguna | ninguno | paso 2 |
| R-14 | MARCAS | MARCAS de FASE R y control `plantar` | igual / 1700 | igual / 1700 | ninguna | ninguna | ninguno | control plantado |
| R-15 | TEXTOS f0 | TEXTOS r (5 cifras) | motor 2 1 9 0 5 vista 0 1 | igual | ADVIERTE | A-3, DE-01 | ninguno | paso 2 |
| R-16 | VMOTOR f0 y VTRAY f0 | VMOTOR r y VTRAY r | 13/13 y 36/36 | 13/13 y 36/36 | ninguna | ninguna | ninguno | paso 2 |
| R-17 | docs(encargo) | 🔒3 (el expediente queda fuera por el filtro) y `git log` | 2e8bb03 | 2e8bb03 | ninguna | ninguna | ninguno | FASE L |
| R-18 | BASE T1 | `--check --reverse` de T1 | rc 0 | rc 0 | ninguna | ninguna | ninguno | paso 2 |
| R-19 | numstat T1 | 🔒3 | 4 rutas M | 4 rutas M | ninguna | ninguna | ninguno | paso 3 |
| R-20 | BUILD T1 | BUILD r | rc 0 | rc 0 | ninguna | ninguna | ninguno | paso 2 |
| R-21 | SIMB T1 | MARCAS `simb_nueva 1699`, `simb_nueva_2014 0` | 1699 / 0 | 1699 / 0 | ninguna | ninguna | ninguno | paso 2 |
| R-22 | RBD T1 | RBD r | literal de T1 | igual | ninguna | ninguna | ninguno | control plantado |
| R-23 | MOTOR T1 | MOTOR r | literal de T1 | igual | ninguna | ninguna | ninguno | control plantado |
| R-24 | TEXTOS T1 | TEXTOS r | igual | igual | ninguna | ninguna | ninguno | paso 2 |
| R-25 | MD5S T1 | `tools::md5sum` columnas 1 y 6 | 943b2de6bfaa d750db61bace | igual | ninguna | ninguna | ninguno | paso 2 |
| R-26 | TRAY T1 | TRAY r | f8f03132... | igual | ninguna | ninguna | ninguno | paso 2 |
| R-27 | VMOTOR T1 y VTRAY T1 | VMOTOR r y VTRAY r | 13/13 y 36/36 | igual | ninguna | ninguna | ninguno | paso 2 |
| R-28 | commit 06e0378 | 🔒3 | 4 rutas de T1 | igual | ninguna | ninguna | ninguno | paso 3 |
| R-29 | BASE T2 y numstat | `--check --reverse` de T2 | rc 0 | rc 0 | ninguna | ninguna | ninguno | paso 2 |
| R-30 | BUILD, MD5S, TRAY, TEXTOS T2 | los de FASE R | iguales a T1 | iguales | ninguna | ninguna | ninguno | paso 2 |
| R-31 | commit ce66696 | 🔒3 | `A <DEC>`, `M README.md` | igual | ninguna | ninguna | ninguno | paso 3 |
| R-32 | 🔒1 | RBD r, MOTOR r, MD5S r | literales de T1 | iguales | ninguna | ninguna | ninguno | controles plantados |
| R-33 | 🔒2 | `<ATRIB>` | 0 0 | 0 0 | ninguna | ninguna | ninguno | paso 3 |
| R-34 | 🔒3 | comando de §3 | 6 rutas | 6 rutas | ninguna | ninguna | ninguno | paso 3 |
| R-35 | 🔒4 | comando de §3 | 0 / 0 | 0 / 0 | ninguna | ninguna | ninguno | paso 3 |
| R-36 | alcance global | status filtrado y md5 del encargo | 0 y 34a7fba0... | 0 y igual | ninguna | ninguna | ninguno | paso 4 |
| R-37 | premisa D37-7 | lectura de la base de 4° básico de 2014 sin el paso 31 | eda 2 pun 2 | eda 2 pun 2 (intento 2, script de `<TMP>`) | ADVIERTE | A-2, DE-02 | ninguno | intento 2 |
| R-38 | parches enteros | `--check --reverse` | rc 0 / rc 0 | rc 0 / rc 0 | ninguna | ninguna | ninguno | paso 2 |
| R-39 | textoComunas en SLEP y grupo | `command grep -nE` sobre la plantilla y relectura | 0 | 1 (selector de regiones) | ADVIERTE | A-1, EP-03 | ninguno | relectura L4712-4733 y TEXTOS r |
| R-40 | regresión completa | paso 2 | literales de T1 | iguales | ninguna | ninguna | ninguno | paso 2 |
| R-41 | lecturas previas (§0.3) | lista de FASE 0 | juzgar ADVIERTE | `<PROT>` y log de `<EXP2>` | ADVIERTE | A-4 | ninguno | FASE 0 |

**Veredicto global:** APROBADO CON ADVERTENCIAS (BLOQUEA 0, REPARA 0, ADVIERTE 4; reparados 0; los tres controles positivos dispararon).

dato: fin 2026-12-18T14:48:09+00:00

- **Estado:** completada.
- **Commits:** ninguno.
- **Cambios sustantivos:** ninguno sobre el repo; inventario `anexos/50_R_inventario.txt`.
- **Verificación:** los pares de arriba; R-39 con esperado `0` y obtenido `1` (instrumento de esta sesión; ADVIERTE).
- **Alcance:** el log, `anexos/50_R_inventario.txt`, archivos `simce_s37c_` del temporal y `40_salidas/` (ignorado). ⊆ ALCANCE de FASE R. md5 del encargo igual a la ficha.
- **Regresión:** completa en el paso 2: todo igual a los literales de T1.
- **Subagentes:** sin subagentes.
- **Bugs:**
  - la re-derivación de la base de 2014 dio salida vacía (`Rscript -e` cortado por el `|` en Windows); fix: la misma expresión desde un script de `<TMP>`; verificación `eda 2 pun 2`; intento 2 de 3.
- **Decisiones autónomas:**
  - correr la expresión de la re-derivación desde `"${TMPDIR:-${TEMP:?}}/simce_s37c_rederiv.R"`; alternativa descartada: dejar R-37 sin re-derivar. Reversible.
- **Errores propios:**
  - EP-02 md5 y líneas del inventario en la misma tanda; costo ninguno.
  - EP-03 el esperado `0` de R-39 no consideró el selector de regiones; costo llamadas_extra 2.
- **Defectos del encargo:**
  - DE-02 §6 paso 2 «`bash -c 'Rscript -e "f <- list.files(... (final|preliminar) ...`»: en Windows el `|` dentro de `Rscript -e` corta el comando (`rc 255`); debió ir como script en `<A>` o `<TMP>`.
- **Fricciones de entorno:**
  - FE-01 límite de uso de la cuenta entre `<MARCAS>` y `<TEXTOS r>` → el titular cambió de cuenta y la sesión siguió desde el último paso registrado.
- **Intervenciones humanas:**
  - hora no_medible: cambio de cuenta (`/login`) por el titular y mensaje pidiendo continuar y registrarlo.
- **Dudas:** ninguna.

## Cierre

**Paso 1** `<ARBOL>`
esperado: 0
obtenido: 0 → PASA
dato: `git log 2e8bb03..HEAD --oneline` (una llamada); `hash_final` `git rev-parse --short HEAD` → `ce66696`; `fin` `bash -c 'TZ=America/Santiago date -Iseconds'` → `2026-12-18T14:49:16+00:00` (escrito después: FASE L)
- faltante: obtenido de 🔒1 en FASE R paso 3 (quedó como línea `dato:`, EP-04)
obtenido: no_medible (faltante: 🔒1 de FASE R se escribió como `dato:`; su evidencia son RBD r, MOTOR r y MD5S r, los tres iguales a los literales de T1)

1. **Resumen de la sesión:** entró el encargo `simbologia_2014` (marca de los estándares en 2014, D37-7; textos del motor para los SLEP por traspasar y «1 comuna», D37-8). Cuatro secciones de fase (FASE 0, T1, T2, FASE R) más FASE L. T1 completada (`06e0378`): parche aplicado tal cual; simbología de 2.008 a 1.699 filas, 2014 de 309 a 0; motor 13/13 con M13; vista 36/36 y nota con 490. T2 completada (`ce66696`): `README.md` y `<DEC>`. FASE R: `APROBADO CON ADVERTENCIAS`. La sesión se detuvo una vez por el límite de uso de la cuenta y siguió tras el cambio de cuenta del titular. (escrito después: FASE L)
2. **Inventario de commits** (`git log 2e8bb03..HEAD --oneline`, más el punto de retorno) (escrito después: FASE L):
   - `2e8bb03` docs(encargo): simbologia_2014 (FASE 0, hash_inicial)
   - `06e0378` fix(simbologia): marca de estandares en 2014 y textos del motor para los SLEP por traspasar (D37-7, D37-8) (T1)
   - `ce66696` docs(simbologia): decision D37-7 y D37-8 y README al dia (T2)
   - ningún `fix(auditoria)`; el commit `docs(log)` de este log se anota en el reporte.
3. **Auditoría (FASE R):** tabla en la sección de FASE R (paso 10), referenciada y no copiada; veredicto `APROBADO CON ADVERTENCIAS`; BLOQUEA 0, REPARA 0, ADVIERTE 4 (A-1 a A-4); reparados 0; abiertos 0; los tres controles positivos dispararon.
4. Verificación de invariantes (FASE R):
   - 🔒1 cambian solo las cifras de simbología: PASA (RBD r `otras 0 anios 2014`; MOTOR r `n_diferencias 7|filas_simbologia 2008 1699|solo_simbologia TRUE`; MD5S r `943b2de6bfaa f917586bfcec addd251f2e2e 582320ff7b86 2e770dfd00cd d750db61bace`, columnas 1 y 2 distintas de FASE 0 y 3 a 6 iguales)
   - 🔒2 sin atribución: PASA (`0 0`)
   - 🔒3 solo cambian los archivos de T1 y T2, `<DEC>`, el expediente y el índice: PASA (las 6 rutas completas de §3)
   - 🔒4 `docs/` y `20_insumos/` intactos: PASA (`0` y `0`)
5. **Decisiones del usuario:** D37-7 (marca del resultado por estándar: `marca_eda_*` si la base la trae) y D37-8 (nota de la tabla con los años de traspaso prospectivos y «administran o administrarán»; «1 comuna»; oración de 2014 en la nota de simbología), aplicadas por los parches de T1 y T2. Ningún gate nuevo durante la sesión.
6. **Cifras críticas:** MD5S antes `f09b1d799354 9727e0078e77 addd251f2e2e 582320ff7b86 2e770dfd00cd d750db61bace` (pre y FASE 0), después `943b2de6bfaa f917586bfcec addd251f2e2e 582320ff7b86 2e770dfd00cd d750db61bace` (T1, T2, FASE R). SIMB antes `simb 2008 simb2014 309`, después `simb 1699 simb2014 0`. RBD antes `marca 0 simbologia 0 cod_simbologia 0 otras 0 anios ninguno`, después `marca 5447 simbologia 309 cod_simbologia 309 otras 0 anios 2014` (filas 185378 en los dos). MOTOR antes `n_diferencias 0|filas_simbologia 2008 2008|solo_simbologia FALSE`, después `n_diferencias 7|filas_simbologia 2008 1699|solo_simbologia TRUE`. TEXTOS antes `motor 0 0 0 1 12 vista 1 0`, después `motor 2 1 9 0 5 vista 0 1`. TRAY antes `e9233256baa6de8b0d0dab95d9ddaf3f`, después `f8f031324e04e888f4d56c3787b37c10`. MARCAS igual en FASE 0 y FASE R.
7. **Dudas y pendientes:** ninguna duda abierta; ningún BLOQUEA ni REPARA abierto.
8. **Registro de errores** (escrito después: FASE L; EP-04 se registra solo aquí):

| id | origen | tipo | fase | cita | que_ocurrio | que_debio_decir | costo | escapo_a | patron | gatillo | regla_propuesta |
|---|---|---|---|---|---|---|---|---|---|---|---|
| EP-01 | ejecucion | cifra_sin_medir | FASE 0 | §0 POSICIÓN «como `dato: [ locale ] <n> líneas`» | la línea `dato: [ locale ] 0 líneas` se escribió antes de contar; la cuenta posterior dio `0` | contar con `command grep -c` antes de escribir la cifra | llamadas_extra 1 | no_aplica | otro | cifra de una salida que el comando ya filtra | medir el conteo de `[ locale ]` sobre el archivo de salida antes de anotarlo |
| EP-02 | ejecucion | medicion_en_tanda | FASE R | §6 paso 1 «en dos llamadas» | md5 y líneas del inventario en la misma tanda | una medición por respuesta | ninguno | no_aplica | otro | dos lecturas cortas seguidas | una medición por respuesta de la herramienta |
| EP-03 | ejecucion | otro | FASE R | R-39 «esperado: 0» (comando de esta sesión) | el filtro por la palabra «Región» no reconoció el selector de regiones (`SimceData.REGIONES.map(r => ...)`) y dio `1` | un filtro por el contexto del selector, o el esperado `1` con la línea nombrada | llamadas_extra 2 | no_aplica | otro | re-derivación propia diseñada sin leer el contexto | leer las coincidencias antes de fijar el esperado de un `grep` propio |
| EP-04 | ejecucion | edicion_del_log | FASE R | §7 paso 7 (paridad `esperado:` = `obtenido:`) | el esperado de 🔒1 en FASE R paso 3 quedó con una línea `dato:` en vez de `obtenido:` | `obtenido: 🔒1 PASA (...)` | ninguno | no_aplica | otro | esperado de un 🔒 que se juzga con mediciones anteriores | escribir `obtenido:` también cuando la evidencia ya está medida |
| DE-01 | encargo | ambiguedad_interpretada | FASE 0 | §4 paso 2 «`<TEXTOS f0>` esperado `motor 0 0 0 vista 1 0`» | el bloque de §0.0 imprime cinco cifras tras `motor`; se fijó antes de medir la interpretación `motor 0 0 0 1 12 vista 1 0` (§1 y el anexo) y dio eso | `motor 0 0 0 1 12 vista 1 0` | ninguno | conformidad | otro | literal resumido frente a un comando de cinco campos | comparar el número de campos de cada esperado con el `echo` del bloque |
| DE-02 | encargo | paso_inejecutable | FASE R | §6 paso 2 «`bash -c 'Rscript -e "f <- list.files(... (final\|preliminar) ...`» | en Windows, `Rscript -e` corta la expresión en el `\|` (`rc 255`); se corrió la misma expresión desde `"${TMPDIR:-${TEMP:?}}/simce_s37c_rederiv.R"` | la expresión como sonda depositada en `<A>` o como script de `<TMP>` | llamadas_extra 4 | simulacion | otro | `\|` dentro de `Rscript -e` en la estación Windows | ningún `\|` dentro de `Rscript -e`; simular en Windows o con un script |
| FE-01 | entorno | pausa | FASE R | límite de uso de la cuenta | la sesión se detuvo entre `<MARCAS>` y `<TEXTOS r>`; el titular cambió de cuenta (`/login`) y pidió seguir desde el último paso registrado | ninguno | ninguno | no_aplica | otro | límite de uso | ninguna |

9. **Notas para el revisor:** (a) falta la revisión visual de `40_salidas/motor_comparacion.html` a 1280 px y 375 px (nota de la tabla «Traspasos 2026 y 2027: ... administran o administrarán desde su traspaso», nota «SLEP», Hanga Roa con «1 comuna» en el selector, la ficha y la cabecera del supergrid, 2014 sin «‡», la oración de 2014 en la nota de simbología) y de la nota con 490 en `40_salidas/trayectorias_traspasos.html`: esta sesión midió cadenas, JSON y la batería (M13), no la mirada. (b) Los dos parches se aplicaron tal cual; md5 y `--numstat` iguales a §1. (c) DE-01 se juzgó con una interpretación fijada antes de medir; DE-02 se re-derivó con un script de `<TMP>`. (d) La pausa por límite de uso (FE-01) no compactó el contexto. (escrito después: FASE L)
10. **Estado de cierre:** commiteados en local `2e8bb03`, `06e0378` y `ce66696`, más `docs(log)` (su hash va en el reporte). No se publica: sin push y sin copia a `docs/`. Queda al titular la revisión visual, la copia a `docs/` y el push.
11. **Calidad del encargo:** filas DE-01 y DE-02 del registro.
12. **Fricciones de entorno:** fila FE-01 del registro (el offset `+00:00` de `date` es la fricción conocida del encargo, registrada como `dato:`).
13. **Intervenciones y tiempos:** (escrito después: FASE L)
- intervencion: hora no_medible; el titular cambió de cuenta (`/login`) por el límite de uso y pidió continuar desde el último paso registrado y registrar el cambio (FASE R, entre `<MARCAS>` y `<TEXTOS r>`).
   Inicio `2026-12-18T14:27:10+00:00`, fin `2026-12-18T14:49:16+00:00`, duración 22 min; estimación sin base; `espera_humana_min` `no_medible`. Suma de las secciones: FASE 0 6 min 2 s, T1 4 min 11 s, T2 1 min 11 s, FASE R 9 min 2 s; total 20 min 26 s; duración activa `no_medible` por la fila FE-01 de tipo `pausa`. Compactaciones de contexto: 0. Sondeo del protocolo: la regla de una medición por respuesta y la tanda aparte costaron llamadas sin evitar un riesgo observable en esta corrida, pero sostienen el pre-registro, que sí evitó uno (DE-01 se interpretó antes de medir); ninguna fila `protocolo`.

**Paso 5** `bash -c 'Rscript --no-init-file "${HERRAMIENTAS_DEV_PATH:?}/encargos_autonomos/98_indexar_encargos.R" --repo=. --validar=50_documentacion/encargos/202612/20261218_simbologia_2014/50_log.md; echo "rc $?"'`
esperado: rc 0

**Paso 6** `<PRIVACIDAD>`
esperado: rc 1 / rc 1

obtenido: paso 5 `valida 50_documentacion/encargos/202612/20261218_simbologia_2014` / `rc 0` → PASA (primer intento)
obtenido: paso 6 `rc 1` / `rc 1` → PASA (sin rutas personales, raya larga ni RUT en el log y los anexos)
dato: paso 7, forma del log: `-rw-r--r--`; 533 líneas; `head -1` `---`; salto de línea final `1`; `^### FASE` 4, `^esperado:` 76, `^- faltante: esperado de` 0, `^obtenido:` 76, `^## J` 1 (paridad 76 + 0 = 76)
dato: paso 7, `medir.R --revisar`: `esperado: 76 | medidos: 0 | sin_medir: 76 | escrito_despues: 12 | obtenido: 76`, `rc 1` (el encargo no usa `medir.R` para medir: desviación declarada en §0 PRE-REGISTRO, igual que en `<EXP2>`; ninguna fila nueva)
dato: el conteo de líneas del paso 7 es anterior a estas dos líneas `dato:`
