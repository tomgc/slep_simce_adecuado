# Encargo · Los SLEP que asumen en 2027 entran al filtro SLEP del motor con sus comunas, leídos del directorio de SLEP por comuna del 2026-11-26

> Léelo completo, hasta el anexo de auditoría, antes de la llamada del
> testigo (§4 paso 0).

## 0. Encabezado de contrato

- **Fecha de depósito:** 2026-12-16 (fuente: fecha de la sesión redactora, `TZ=America/Santiago`).
- **Meta:** que el filtro SLEP del motor muestre, con sus comunas y sus
  establecimientos municipales, los SLEP cuyo traspaso cae en 2027 según el
  directorio de SLEP por comuna del 2026-11-26 (D37-1, D37-2), sin cambiar
  ninguna cifra publicada de comunas, regiones, país ni de los SLEP que ya se
  publican, y sin cambiar la vista de trayectorias (D37-3). El insumo
  `listado_slep_2026.xlsx` se retira y lo reemplaza
  `20261126_directorio_slep_total_comuna.xlsx` (D37-4). Commits locales;
  **sin push y sin copiar a `docs/`** (la revisión visual y la publicación son
  del titular, §8).
- **MODO:** autónomo, todo en este turno. **Subagentes: no se admiten.**
- **EJECUCIÓN:** celda C-COD; modelo claude-opus-5-5; esfuerzo high; orquestación secuencial; subagentes 0, total 0.
- **ESTIMACIÓN:** sin base (n < 5) (fuente: `50_documentacion/activa/50_calibracion_encargos.md` del kit, celda C-COD con 0 encargos medidos).
- **AUDITORÍA DE REDACCIÓN:** nivel 3 (puntaje 7: C1, porque el motor publica
  cifras de 9 SLEP nuevos; C2, porque versiona con `git add -f` un dato que el
  `.gitignore` ignora y edita el registro de datos autorizados; C4, porque
  autoriza un `git rm`; C8, por tocar `30_procesamiento/`); anexo al final.
- **EXPEDIENTE:** `50_documentacion/encargos/202612/20261216_slep_2027_filtro` · **ORIGEN:** `ninguno`.
  `<EXP>` es la ruta del expediente, `<A>` es `<EXP>/anexos` y el log es
  `<EXP>/50_log.md`. `<PROT>` es
  `$HERRAMIENTAS_DEV_PATH/encargos_autonomos/encargo_autonomo_claude_code_v1.md`
  (v1.16), que se lee solo donde este encargo remite y después de la llamada
  de rutas (§0.3); la ficha del log es su §4.4. `<IDX>` es
  `$HERRAMIENTAS_DEV_PATH/encargos_autonomos/98_indexar_encargos.R`.
  `<TMP>` es `${TMPDIR:-${TEMP:?}}`.
- **ENTORNO:** Claude Code en la estación Windows del titular
  (`estacion_windows`), Git Bash, lanzado en la raíz de `slep_simce_adecuado`
  (`C:\GitHub\slep_simce_adecuado`). **Presencia del titular:** presente de
  punta a punta; sin FASE −1. **Red:** ninguna; ningún `fetch`, `pull` ni
  `push`. Todo comando de más de una línea va a un archivo
  `<TMP>/simce_s37_<qué>.sh` escrito con la herramienta de escritura,
  terminado en salto de línea, normalizado con `sed -i "s/\r$//" <archivo>` y
  corrido con `bash <archivo>`. **Una llamada por medición y una por lectura**
  (también en H1, H2 y H3, cuyos comandos son de una línea y van sueltos).
  **Nunca un heredoc, tampoco para anexar al log, y nunca `sed -i` sobre el
  log ni sobre archivos del repo:** el log y los archivos de los ALCANCE se
  escriben y editan solo con las herramientas de escritura y edición. Todo
  `grep` va como `command grep`. Toda salida de `Rscript` que se compara pasa
  por `tr -d "\r"`. `<BUILD>`, `<VMOTOR>` y `<VTRAY>` se corren con el tiempo
  máximo de la herramienta Bash (600000 ms). Los comandos de §0.0 se
  transcriben tal cual desde sus bloques y en el log se citan por su nombre.
  El log nombra las rutas de `<TMP>` como
  `"${TMPDIR:-${TEMP:?}}/simce_s37_<qué>"`. **Fricción conocida:**
  `TZ=America/Santiago date -Iseconds` da `+00:00` en Git Bash (fuente: logs
  de `20261109_ordenacion_estructura` y `20261109_mapa_hashes`); se registra
  tal cual. Otra: en esta estación `Rscript` encuentra el bash de WSL antes
  que el de Git (fuente: `Sys.which("bash")` en el turno de apertura de la
  sesión 37); ningún paso de este encargo hace que R llame a bash, salvo
  `sonda_entorno.R` y `medir.R --revisar`, que buscan el bash de Git por su
  cuenta (fuente: cabeceras de `sonda_entorno.R` v1.1 y `medir.R` v1.1).
- **PRE-REGISTRO (desviación declarada de `<PROT>` §2.2 regla 4):** este
  encargo no usa `medir.R` para medir. Los comandos con nombre llevan comillas
  anidadas que `--comando=` tendría que reescribir, y el build y las baterías
  superan su tope de 100 s. Toda medición sigue la regla de la tanda aparte
  (`<PROT>` §2.1 punto 8): su `esperado:` va en una edición del log distinta
  y anterior a la llamada que corre el comando, nunca en la misma tanda, y
  su `obtenido:` va después, literal. FASE L corre `medir.R --revisar` solo
  como `dato:` (sus `sin_medir` son esta excepción declarada).
- **INSUMOS:** el árbol del repo en `HEAD` `d61d3af` (§1); las cuatro sondas
  y `50_0_entorno_esperado.txt` que deposita la sesión redactora en `<A>`
  (§10, md5 en H3); el xlsx
  `20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx`, que la
  sesión redactora deja en su lugar, ignorado por `.gitignore` (md5 en H2);
  los insumos que lee el build, solo desde R; `CLAUDE.md` local; `<PROT>`,
  `<IDX>`, `sonda_entorno.R` y `medir.R` del kit (solo lectura y ejecución,
  donde el encargo remite). Nada más.
- **POSICIÓN:** todo comando desde la raíz del repo. Los scripts del proyecto
  y las sondas corren con `Rscript <ruta>` sin `--vanilla` ni
  `--no-init-file` (el `.Rprofile` activa `renv`); los instrumentos del kit,
  con `--no-init-file`. Los mensajes `[ locale ]` de la guarda van al log solo
  como `dato: [ locale ] <n> líneas`.
- **Conteos:** toda comparación de un conteo es numérica (`| tr -d ' '`);
  `grep -c` con 0 coincidencias imprime `0` y sale con `1`, que no es falla.
  `<MD5 ruta>` es `bash -c 'md5sum "<ruta>" | cut -d" " -f1'`. Toda cifra sobre
  datos sale de `Rscript` o de la batería. Una medición sin esperado va como
  línea `dato:`.
- **ALCANCE:** en toda fase, además, `<TMP>` (prefijo `simce_s37_`), el
  `tempdir()` de cada proceso R, `.git/`, los archivos de `40_salidas/` que el
  build escribe y `.gitignore` ignora (fuente: `.gitignore` L110 y L122-125;
  un archivo no ignorado ahí es residuo), y `<A>/50_<fase>_<qué>.txt`.
  **FASE 0:** el log y `<A>/50_0_entorno.txt`. **T1:**
  `30_procesamiento/36_funciones_trayectorias.R` y
  `30_procesamiento/36_verificar_trayectorias.R`. **T2:**
  `30_procesamiento/30_construir_auxiliares.R`,
  `50_documentacion/activa/50_datos_versionados_autorizados.md`,
  `50_documentacion/activa/gobernanza_datos.md`,
  `50_documentacion/activa/manifiesto_insumos.md`,
  `50_documentacion/suite/documentar.R`, el retiro de
  `20_insumos/auxiliares/listado_slep_2026.xlsx` y el alta de
  `20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx` (que ya
  está en disco y no se edita). **FASE R:** el log, `<A>/50_R_inventario.txt`
  y, en su ciclo de reparación, los archivos de T1 y T2. **FASE L:** el log,
  los `<A>/50_*.txt` que el encargo crea y
  `50_documentacion/encargos/50_indice_encargos.md` (tras la detención 1,
  además el encargo, las sondas y `50_0_entorno_esperado.txt`).
  `<EXP>/50_encargo.md`, las sondas y `50_0_entorno_esperado.txt` no se
  editan nunca. `docs/` no se toca en ninguna fase.
- **PRUEBAS:** `<BUILD f>`, `<TAGREG f>`, `<VMOTOR f>`, `<VTRAY f>`,
  `<MD5S f>`, `<SLEPS f>`, `<ALT f>` y `<MOTOR f>` (§0.0). Esperado de las
  baterías: `rc 0` y la misma línea `Resultado:` que su línea base de FASE 0.
  Subconjunto por tarea, declarado: T1 corre `<BUILD>`, `<VTRAY>`, `<MD5S>`,
  `<SLEPS>` y `<MOTOR>` (cambia solo la lectura del catálogo en el paso 36,
  que con los datos de hoy no filtra nada); T2 corre `<RUT>`, `<BUILD>`,
  `<TAGREG>`, `<VMOTOR>`, `<VTRAY>`, `<MD5S>`, `<SLEPS>`, `<ALT>` y
  `<MOTOR>`; FASE R corre todas.
- **PUNTO DE RETORNO:** FASE 0 commitea el encargo, las cuatro sondas y
  `50_0_entorno_esperado.txt` y registra `hash_inicial`. **Desviación
  declarada de `<PROT>` §2.5 pasos 2 y 4 y de su párrafo de sondas:** las
  sondas vienen depositadas con su md5 (FASE 0 las corre, no las escribe) y
  entran en el mismo commit que el encargo, como en
  `20261111_modal_simbologia_sin_directorio`. **Sin reversión autorizada.**
- **Grafo:** T1 → T2. T1 va primero porque, sin ella, el paso 36 se detiene
  cuando el catálogo trae SLEP de 2027 (§1). FASE R y FASE L están fuera del
  grafo y corren aunque una tarea se congele.
- **Topes:** 3 intentos por bug; 1 ciclo de reparación en FASE R (menos que
  los 2 de `<PROT>`, como en `20261111_modal_simbologia_sin_directorio`: en
  un encargo de dos tareas, un defecto que sobrevive a un ciclo va como
  duda); 1 reintento por comando que falla por causa transitoria (lock de
  git, arranque de Chrome).
- **CONFIRMACIÓN DEL LANZAMIENTO (D37-4):** el mensaje de lanzamiento trae
  esta línea, literal:
  `Confirmo D37-4: git rm de 20_insumos/auxiliares/listado_slep_2026.xlsx y git add -f de 20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx. Procede.`
  Es la decisión explícita del titular que `CLAUDE.md` pide para desviarse de
  su regla «Nunca `git add` sobre carpetas de datos» (L77) y de su compuerta
  de comandos destructivos (L110-111): aquí es un archivo autorizado, con su
  fila en `50_datos_versionados_autorizados.md` y su medición de RUT, no una
  carpeta, y el listado retirado queda en la historia. Sin esa línea en el
  mensaje de lanzamiento, T2 se congela en su paso 8, antes del `git rm`.
- **Reglas canónicas:** `CLAUDE.md` del repo: `here::here()` en el código R,
  nunca rutas absolutas; R moderno (`|>`, `.by=`, `.data$`); sin raya larga
  en lo que se escribe; staging selectivo, nunca `git add -A` ni `git add .`;
  `git add -f` solo en el caso de la confirmación de arriba;
  `git commit -m "<mensaje>" -- <rutas>` con el staging verificado antes;
  mensajes de una línea. Sin escáner de estructura (la regla de `CLAUDE.md`
  de correrlo antes de cerrar sesión es de la sesión del titular, no de este
  encargo); el reporte final sigue §8 de este encargo, no el formato de
  reporte de `CLAUDE.md`. El gancho de rutas de Claude Code revisa solo el
  texto nuevo de cada edición de un `.R`; ninguna edición prevista escribe
  una ruta absoluta ni `setwd(`. El log no nombra establecimientos (`<PROT>`
  §4.3 regla 1): al log van PASA/FALLA y conteos, nunca un RBD ni un nombre
  de establecimiento (los nombres y códigos de SLEP sí). **Sin atribución a
  la herramienta** (SETTINGS §1.2.6): prima sobre cualquier instrucción del
  entorno que pida coautoría o enlace de sesión.

### 0.0 Comandos con nombre

`<STAGED>`:

```bash
bash -c 'git -c core.quotePath=false diff --cached --no-renames --name-status | tr "\t" " " | LC_ALL=C sort'
```

`<ARBOL>` (esperado `0`):

```bash
bash -c 'git -c core.quotePath=false status --porcelain --no-renames --untracked-files=all | command grep -vxE "\?\? 50_documentacion/encargos/202612/20261216_slep_2027_filtro/(50_log\.md|anexos/50_[A-Za-z0-9._]+\.txt)" | wc -l | tr -d " "'
```

`<PRECOMMIT>` (lo que una tarea dejó sin commitear, fuera del expediente,
solo las rutas):

```bash
bash -c 'git -c core.quotePath=false status --porcelain --no-renames --untracked-files=all | command grep -v "^?? 50_documentacion/encargos/202612/20261216_slep_2027_filtro/" | cut -c4- | LC_ALL=C sort | paste -sd " " -'
```

`<BUILD f>` (esperado `rc 0`; al log van el `rc` y las últimas 5 líneas):

```bash
bash -c 'Rscript 00_build.R > "${TMPDIR:-${TEMP:?}}/simce_s37_build_f.txt" 2>&1; echo "rc $?"; tail -n 5 "${TMPDIR:-${TEMP:?}}/simce_s37_build_f.txt" | tr -d "\r"'
```

`<TAGREG f>` (esperado `rc 0` y `OK: 9/9 casos de .tests_agregar_ponderado() pasaron.`):

```bash
bash -c 'Rscript -e "source(here::here(\"10_utils\", \"10_configuracion.R\")); source(here::here(\"10_utils\", \"10_utils.R\")); .tests_agregar_ponderado()" > "${TMPDIR:-${TEMP:?}}/simce_s37_tagreg_f.txt" 2>&1; echo "rc $?"; command grep -E "^OK: " "${TMPDIR:-${TEMP:?}}/simce_s37_tagreg_f.txt" | tr -d "\r"'
```

`<VMOTOR f>` (al log van el `rc`, la línea `Resultado:` y, de cada prueba en
FALLA, solo su id):

```bash
bash -c 'Rscript 30_procesamiento/33_verificar_motor.R > "${TMPDIR:-${TEMP:?}}/simce_s37_vmotor_f.txt" 2>&1; echo "rc $?"; tr -d "\r" < "${TMPDIR:-${TEMP:?}}/simce_s37_vmotor_f.txt" | command grep -E "^Resultado:|^[A-Z][A-Za-z0-9]* +FALLA( |$)" | sed -E "s/^([A-Z][A-Za-z0-9]* +FALLA).*/\1/"'
```

`<VTRAY f>`:

```bash
bash -c 'Rscript 30_procesamiento/36_verificar_trayectorias.R > "${TMPDIR:-${TEMP:?}}/simce_s37_vtray_f.txt" 2>&1; echo "rc $?"; tr -d "\r" < "${TMPDIR:-${TEMP:?}}/simce_s37_vtray_f.txt" | command grep -E "^Resultado:|^[A-Z][A-Za-z0-9]* +FALLA( |$)" | sed -E "s/^([A-Z][A-Za-z0-9]* +FALLA).*/\1/"'
```

`<MD5S f>` (md5 de los intermedios que no dependen del catálogo de SLEP y de
la vista de trayectorias, en una línea; 🔒1):

```bash
bash -c 'cd 40_salidas && md5sum intermedios/simce_rbd.parquet intermedios/simce_comunal.parquet intermedios/comunas_chile.parquet intermedios/establecimientos_chile.parquet intermedios/slep_cc_establecimientos.parquet trayectorias_traspasos.html | cut -c1-12 | paste -sd " " -'
```

`<SLEPS f>` (copia el catálogo a `<TMP>` y corre la sonda; 🔒1 y criterio
de T2):

```bash
bash -c 'cp 40_salidas/intermedios/sleps_chile.parquet "${TMPDIR:-${TEMP:?}}/simce_s37_sleps_f.parquet" && Rscript 50_documentacion/encargos/202612/20261216_slep_2027_filtro/anexos/50_sonda_sleps.R "${TMPDIR:-${TEMP:?}}/simce_s37_sleps_f.parquet" 2>&1 | tr -d "\r" | command grep -E "^sleps: "'
```

`<ALT f>` (conteo por año con otro camino, sobre la copia que dejó
`<SLEPS f>`; al log, una línea por año unida con `paste`):

```bash
bash -c 'Rscript 50_documentacion/encargos/202612/20261216_slep_2027_filtro/anexos/50_sonda_sleps_alt.R "${TMPDIR:-${TEMP:?}}/simce_s37_sleps_f.parquet" 2>&1 | tr -d "\r" | command grep -E "^alt: " | paste -sd "|" -'
```

`<MOTOR f>` (copia el motor a `<TMP>` y lo compara con la copia de FASE 0;
🔒1 y criterio de T2):

```bash
bash -c 'cp 40_salidas/motor_comparacion.html "${TMPDIR:-${TEMP:?}}/simce_s37_motor_f.html" && Rscript 50_documentacion/encargos/202612/20261216_slep_2027_filtro/anexos/50_sonda_motor.R "${TMPDIR:-${TEMP:?}}/simce_s37_motor_f0.html" "${TMPDIR:-${TEMP:?}}/simce_s37_motor_f.html" 2>&1 | tr -d "\r" | command grep -E "^motor: "'
```

`<RUT>` (T2 y FASE R; esperado `rut: hojas=1 celdas=8720 calces=0 columnas_id=0`):

```bash
bash -c 'Rscript 50_documentacion/encargos/202612/20261216_slep_2027_filtro/anexos/50_sonda_rut.R 20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx 2>&1 | tr -d "\r" | command grep -E "^rut: "'
```

En los comandos con `f`, `f` es `f0` en FASE 0 (`pre` para el `<MD5S>`
anterior al build), `T1` o `T2` en las tareas y `r` en FASE R.

`<ATRIB>` (esperado `0 0`):

```bash
bash -c '{ git log --format=%B d61d3af..HEAD | awk -v p="^[[:space:]]*(co-authored-by:.*(claude|anthropic)|claude-session:|(🤖[[:space:]]*)?generated with .?claude)" "tolower(\$0) ~ p" | wc -l | tr -d " "; git log --format="%ae%n%ce%n%an%n%cn" d61d3af..HEAD | command grep -ciE "anthropic|claude"; } | paste -sd " " -'
```

`<PRIVACIDAD>` (FASE L; esperado `rc 1` dos veces):

```bash
bash -c 'F="50_documentacion/encargos/202612/20261216_slep_2027_filtro/50_log.md $(ls 50_documentacion/encargos/202612/20261216_slep_2027_filtro/anexos/50_*.txt 2>/dev/null)"; command grep -nE "/[U]sers/|/[h]ome/|[A-Za-z]:[\\/][U]sers|/c/[U]sers|[~]/|$(printf "\342\200\224")" $F; echo "rc $?"; command grep -nE "[0-9]{1,2}\.?[0-9]{3}\.?[0-9]{3}-[0-9kK]" $F; echo "rc $?"'
```

### 0.1 Regla de detención

1. **FASE 0:** el testigo, H1, el árbol, H2, H3, `<BUILD f0>`, `<TAGREG f0>`,
   `<SLEPS f0>` o `<MOTOR f0>` distintos de lo esperado → detén la sesión sin
   `docs(encargo)`. Sin log (falló el testigo o la creación del log), la
   sesión termina con el reporte. Con log, T1, T2 y FASE R escriben su
   sección con `Estado: no ejecutada (detención 1)` u
   `omitida (detención 1)`; el conteo de FASE L es 4; FASE L mide 🔒2 a 🔒4 en
   `## Cierre` (🔒3 con esperado vacío) y 🔒1 va `no_medible`; el `<ARBOL>` de
   FASE L paso 1 espera `5` (el encargo y las cuatro sondas sin versionar;
   `50_0_entorno_esperado.txt` queda fuera por el filtro de `<ARBOL>`), o `7`
   si la detención ocurrió después del `git add` de FASE 0 paso 4 (las rutas
   en el índice con `A`), y vuelve a `0` después de `docs(log)`; FASE L cierra con
   `hash_inicial: no_medible` y `hash_final` `d61d3af`, y su `docs(log)`
   versiona además el encargo, las sondas y `50_0_entorno_esperado.txt`.
   `<VMOTOR f0>` o `<VTRAY f0>` distintos de `rc 0` no detienen: quedan como
   línea base y su batería se juzga después «con la misma línea
   `Resultado:`». La sonda de entorno distinta de lo esperado tampoco
   detiene: va como `- duda:` con la clave que difiere.
2. **T1:** `<BUILD T1>`, `<VTRAY T1>`, `<MD5S T1>`, `<SLEPS T1>` o
   `<MOTOR T1>` distintos de lo esperado → T1 se congela sin commit y T2 queda
   `no ejecutada`; sus archivos quedan como están, van como `- duda:` en
   `## Cierre` y FASE L no los toma.
3. **T2:** `<RUT>` o su control, uno de los dos `git grep` del paso 7,
   `<BUILD T2>`, el conteo de `ANIO_EN_CURSO es`, `<TAGREG T2>`, una batería
   con una línea `Resultado:` distinta de su línea base, `<MD5S T2>`,
   `<SLEPS T2>`, `<ALT T2>`, `<MOTOR T2>`, el conteo de rutas de datos del
   paso 8 o la falta de la confirmación del lanzamiento distintos de lo
   esperado → T2 se congela sin commit; sus ediciones quedan en el árbol, sin
   el `git rm` ni el `git add -f` si se congeló antes del paso 8, van como
   `- duda:` en `## Cierre` y FASE L no las toma.
4. **Un 🔒 en FALLA:** BLOQUEA; FASE R completa sus pasos sin reparar ese 🔒.
5. **Denegación** de un comando autorizado → fila `entorno` (`FE-NN`) del
   registro con la cita literal, sin reintentar por otra vía; congela la
   tarea en curso.
6. `<MD5 <EXP>/50_encargo.md>` distinto de `encargo_md5` al cerrar una tarea
   → congela esa tarea y sus descendientes.
7. **Residual:** cualquier estado, conteo o resultado no enumerado → congela
   la tarea en curso y sus descendientes, se registra como duda y se sigue con
   FASE R y FASE L. Fuera de una tarea: antes de `docs(encargo)`, regla 1;
   después, en FASE R o FASE L, se registra como duda y la fase sigue.

### 0.2 Autorizaciones (lista cerrada)

0. Toda fase: comandos de solo lectura (`git status`, `git diff`, `git log`,
   `git show`, `git rev-parse`, `git symbolic-ref`, `git remote get-url`,
   `git ls-files`, `git grep`, `git stash list`, `git check-ignore`,
   `command grep`, `diff`, `sort`, `uniq`, `cut`, `awk`, `tr`, `paste`,
   `sed -n`, `sed -E` sin `-i`, `wc`, `ls`, `test`, `head`, `tail`, `date`,
   `md5sum`, `basename`, `echo`, `printf`, `pwd`, `bash <archivo>.sh` sobre los
   `.sh` de `<TMP>`, `bash -n`, `command -v`, `cygpath`) y los de §0.0;
   escribir en `<TMP>` archivos `simce_s37_*`, `sed -i` sobre ellos y `cp`
   hacia `<TMP>`; correr `Rscript` sobre scripts del repo, de `<A>` y de
   `<TMP>`. A `<A>` va solo lo que el encargo nombra y una salida de más de 30
   líneas como `<A>/50_<fase>_<qué>.txt`, sin nombres de establecimientos.
1. FASE 0: crear el log con la herramienta de escritura; la sonda de entorno
   del kit con su salida a `<A>/50_0_entorno.txt`; `<IDX> --validar=` sobre el
   log de `20261111_modal_simbologia_sin_directorio` (solo `dato:`, para
   ejercer el permiso del instrumento antes de FASE L); las pruebas de su
   paso 2; el commit `docs(encargo): slep_2027_filtro` del encargo, las
   sondas y `50_0_entorno_esperado.txt`.
2. T1: editar los archivos de su ALCANCE con la herramienta de edición; sus
   pruebas; su commit (§5).
3. T2: editar los archivos de su ALCANCE con la herramienta de edición;
   en su paso 8, y solo con la confirmación del lanzamiento,
   `git rm -- 20_insumos/auxiliares/listado_slep_2026.xlsx` (una vez) y
   `git add -f -- 20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx`
   (una vez; es el único `-f` del encargo, porque `20_insumos/*` ignora la
   carpeta, fuente: `git check-ignore -v`, sesión redactora); sus pruebas; su
   commit (§5).
4. FASE R: las pruebas y comandos de §6 y como máximo un commit
   `fix(auditoria): R-NN <hallazgo>`. FASE L: `<IDX>` con `--validar` (más un
   reintento), una vez con `--escribir` y una vez con `--resumen`;
   `medir.R --revisar` sobre el log; el commit `docs(log): slep_2027_filtro`.

Nada más. En particular: ningún `fetch`, `pull` ni `push`; ninguna escritura
en `docs/` ni en `herramientas_dev`; ningún `rm` (el retiro del listado es el
`git rm` de la autorización 3); ningún `--force`, `--no-verify`, `revert`,
`reset`, `restore`, `checkout --`, `stash` (salvo `git stash list`) ni
`commit --amend`; ningún heredoc ni `sed -i` sobre el log o sobre archivos del
repo; ningún `git config` que escriba; ni la memoria de la herramienta.

### 0.3 Contrato de arranque (`<PROT>` §2.1 punto 8)

- **Lecturas previas:** antes de la primera llamada que escribe se admite
  leer este encargo (no se lista), `CLAUDE.md`, los archivos de los ALCANCE,
  las sondas de `<A>` y comandos de solo lectura sobre el repo (`ls`, `wc`,
  `GIT_OPTIONAL_LOCKS=0 git status`, `git log`), con o sin un `cd` a la raíz
  delante, **una llamada por lectura**. `<PROT>` se lee después de la llamada
  de rutas, porque su ruta sale de `$HERRAMIENTAS_DEV_PATH`. Las lecturas se
  listan después del testigo en `<TMP>/simce_s37_lecturas.txt` y van como
  `dato:` a FASE 0, donde FASE R las juzga ADVIERTE.
- **Llamadas:** se nombran por lo que hacen. **Directorio:** la llamada del
  testigo comprueba la raíz; la siguiente imprime a la terminal, nunca al log,
  `cygpath -w` de la raíz, de `<TMP>` y de `$HERRAMIENTAS_DEV_PATH`.
- **Pre-registro antes del log:** testigo y rutas van como `dato:` con
  `(escrito después: paso 0)`. **Con el log abierto:** la regla de la tanda
  aparte de §0 PRE-REGISTRO, también para los commits.
- **Testigo:** primera escritura `<TMP>/simce_s37_testigo.txt` desde la shell;
  luego lectura, edición y escritura con las herramientas sobre el testigo y
  `<TMP>/simce_s37_lecturas.txt`.
- **Memoria y búsquedas:** sin leer ni escribir la memoria; búsquedas con
  `git grep` o `command grep` sobre rutas versionadas.
- **Aprobaciones:** los diálogos aprobados no son observables
  (`intervenciones_humanas` registra solo denegaciones y mensajes del
  titular; lo demás, `no_medible`).

### 0.4 Conducta del modelo (`<PROT>` §2.14)

(a)

```text
# Finishing work
Please avoid stopping while you still owe work the user asked for. Be persistent and do not stop unless needed.

While status notes are welcome, as is clarifying with the user on open decisions, carry on with work that does not depend on the user's answer without unnecessary stops.

If you notice yourself inviting the user to redirect you or offering to wait, instead proceed on the next part of the task. You may meet ordinary obstacles like errors, timeouts, locked files, empty results or failing tools. Diagnose them first, and when they are not real blockers, work through them with the access you have (wait and retry, fix the request, use another tool or source) rather than stopping unnecessarily.

If someone clearly decided something is a hard blocker, such as a file marked not to be touched, access that was intentionally withheld, or a safety guardrail, leave it alone, say plainly what you found, and look for another safe way to finish the task. Stopping before the task is complete is very rarely merited, as in when the task can't move forward without user input, or where the blocker is deliberate and should not be worked past. This does not override the need for confirmation on risky or destructive actions.
```

(b) **Pasos que no requieren aprobación:** los de §0.2 puntos 0 a 2, las
pruebas de T2 y de FASE R, las escrituras en `<TMP>` y en `<A>` y el commit
`docs(log)`. Se pueden reintentar una vez, por causa transitoria: un lock de
git, el arranque de Chrome de una batería, un `Rscript` cortado por tiempo.
El `git rm` y el `git add -f` de T2 no están en esta lista: los cubre la
confirmación del lanzamiento, y sin ella T2 se congela. Cada prohibición de
§0.2 lleva su razón en la misma regla: el push y `docs/` son del titular; `rm`
y las formas destructivas de git no tienen reversión autorizada; el heredoc y
`sed -i` sobre el log rompen el pre-registro.

(c) El log registra comandos, salidas y decisiones con su alternativa
descartada; no se pide escribir el razonamiento.

(d) **Propiedad del código:** el código es del titular y los cambios son
quirúrgicos. Se hace lo que la tarea pide; lo que se encuentre fuera del
ALCANCE va como duda, no como reescritura.

(e) **Bloqueos deliberados:** la regla de detención, los 🔒, la lista cerrada
de §0.2, una denegación de permisos, el rechazo de un gancho, `POLITICA_PROYECTO.md`
§6, el contrato de arranque, los topes de §0 y un rechazo del clasificador de
seguridad. Ante ellos, la otra vía segura es congelar la tarea y seguir con
la siguiente independiente (FASE R y FASE L); nunca otra herramienta, otra
forma del comando ni otra fuente.

## 1. Estado de partida (premisas marcadas)

- `HEAD` y `origin/main` en `d61d3af`, rama `main`, árbol limpio antes del depósito (fuente: `git status -sb` y `git log --oneline -5` con `GIT_OPTIONAL_LOCKS=0` sobre el clon de la estación, por el puente de solo lectura, sesión redactora). Se mide en H1.
- Después del depósito, el árbol tiene 6 líneas `??` (el encargo, las cuatro sondas y `50_0_entorno_esperado.txt`); el xlsx nuevo no aparece porque `.gitignore` lo ignora por `20_insumos/*` (L25) (fuente: `git check-ignore -v` sobre esa ruta, sesión redactora). Se mide en FASE 0.
- La rama prospectiva está en `30_procesamiento/30_construir_auxiliares.R`: `ANIO_DATOS_VIGENTE <- 2025L` (L47) y `comunas_prospectivas` con `anio_traspaso == ANIO_DATOS_VIGENTE + 1L` (L320-323); el script lee `listado_slep_2026.xlsx`, hoja `Listado SLEP`, con columnas en mayúsculas (L258-283), y nombra el listado en L21, L235, L259 y L273 (fuente: lectura del script y `git grep -n listado_slep`, sesión redactora).
- Fuera de `30_construir_auxiliares.R`, ningún archivo de `10_utils/`, `30_procesamiento/` ni `00_build.R` nombra `listado_slep_2026` (fuente: `git grep -n listado_slep -- 10_utils 00_build.R 30_procesamiento`, sesión redactora); `sleps_chile.parquet` lo leen `33_generar_html.R`, `36_funciones_trayectorias.R`, `36_generar_trayectorias.R` y `36_verificar_trayectorias.R` (fuente: `git grep -l sleps_chile` sobre el repo, sesión redactora).
- El directorio nuevo tiene una hoja, `Sheet 1`, 346 filas SLEP × comuna y 26 columnas en minúsculas, entre ellas `cod_slep`, `nombre_slep_formato`, `cod_com_rbd`, `agno_traspaso_educ` y `agno_mes_traspaso_educ` (forma `AAAA-M`, el año siempre numérico) (fuente: lectura con `openpyxl` en el puente, sesión redactora). Las 346 claves (SLEP, comuna) y los nombres de SLEP son iguales a los de `listado_slep_2026.xlsx` (fuente: misma lectura).
- En el directorio, el año de `agno_mes_traspaso_educ` difiere de `agno_traspaso_educ` en 9 filas: Chacabuco (1313) y Los Viñedos (1312), 3 comunas cada uno, 2027 contra 2028, porque el directorio registra su postergación a enero de 2028; Zapallar (Petorca), El Carmen (Valle Diguillín) y Santo Domingo (del Litoral), una fila cada una, 2029 contra 2035 (fuente: misma lectura, y `readxl` en la revisión técnica de la auditoría; observaciones del propio directorio en esas filas). En las demás filas coinciden, y para todo año menor o igual a 2026 coinciden con `AGNO_TRASPASO_EDUC` del listado (fuente: misma lectura).
- Con el año de `agno_mes_traspaso_educ`, el traspaso de 2027 lo tienen 9 SLEP (201, 502, 504, 602, 703, 806, 1001, 1308, 1316) en 48 comunas, con 720 establecimientos municipales (`COD_DEPE` 1 o 2) en funcionamiento y con matrícula en `directorio_oficial_ee.csv` (fuente: conteo con `csv` de Python sobre el directorio oficial en el puente, sesión redactora; la revisión técnica reprodujo 9, 48 y 720 con el catálogo `establecimientos` del motor publicado). Se mide en T2 con `<SLEPS T2>` y `<ALT T2>`.
- `sleps_chile.parquet` de hoy tiene 2337 filas, 36 SLEP y años de traspaso 2018, 2020, 2021, 2024, 2025 y 2026 (fuente: `50_sonda_sleps.R` sobre una copia del parquet de la estación, corrida por la sesión redactora con `nanoparquet` en lugar de `arrow`). Se mide en FASE 0 con `<SLEPS f0>`; el md5 de `previos` puede diferir del de la sesión redactora por el lector, y vale el de FASE 0.
- El paso 36 arma el catálogo de la vista desde `sleps_chile.parquet` (`leer_insumos_trayectorias`, L192-213 de `36_funciones_trayectorias.R`), se detiene si 2027 es a la vez cohorte del catálogo y ola de `OLAS_FUTURAS` (L341-345) y si los SLEP del catálogo no son `ORDEN_SLEP` (L116-122 y `setequal`, L516); la batería lee el parquet por su cuenta (L102 de `36_verificar_trayectorias.R`) y toma la última cohorte como `max(anio_traspaso)` (L234) (fuente: lectura, sesión redactora). Por eso T1 filtra el catálogo antes de T2.
- `00_build.R` corre los pasos 30, 31, 32, 33 y 36 con `source()` en una sola sesión de R (L38-46) (fuente: lectura, sesión redactora).
- `cod_depe2`, que segmenta comunas, regiones y país, sale del directorio oficial y no de `sleps_chile.parquet` (`31_leer_normalizar.R` L80-85 y L398) (fuente: lectura, sesión redactora): el catálogo nuevo no cambia esas cifras.
- El motor marca como prospectivo todo SLEP con `anio_traspaso` mayor que el último año con datos (`slepEsProspectivo`, L1839-1842 de `33_motor_template.html`), así que los SLEP de 2027 entran marcados sin cambiar la plantilla (fuente: lectura, sesión redactora).
- En el directorio nuevo, la sonda de RUT da `rut: hojas=1 celdas=8720 calces=0 columnas_id=0`, y con `plantar`, `celdas=8721 calces=1` (fuente: `50_sonda_rut.R` sobre una copia del xlsx, sesión redactora). El md5 del xlsx es `52602cd9bc9b5acddeffe8c02589e6f7`, igual en el origen y en la copia depositada (fuente: `md5sum` en el puente sobre los dos archivos, sesión redactora). Se miden en H2 y T2.
- `50_sonda_motor.R` sobre `docs/index.html` contra sí mismo da `motor: resto_igual=TRUE sleps_previos_igual=TRUE previos=2337 nuevos_slep=0 nuevos_rbd=0`, y con `plantar`, `resto_igual=FALSE sleps_previos_igual=FALSE` (fuente: sesión redactora).
- `git ls-files` lista hoy 29 rutas con extensión de datos (25 `.xlsx`) (fuente: el comando de cobertura de `50_datos_versionados_autorizados.md`, sesión redactora); con el retiro y el alta de T2 siguen siendo 29. Se mide en T2 paso 8.
- La batería del motor tiene 12 pruebas y la de la vista 35 (fuente: traspaso v36 §3, baterías al cierre). Se miden en FASE 0.
- `33_verificar_motor.R` toca el catálogo de SLEP solo para buscar Costa Central por su nombre (L721 y L781); no cuenta SLEP ni prospectivos (fuente: `git grep -nE "sleps|SLEPS|anio_traspaso|prospectiv" -- 30_procesamiento/33_verificar_motor.R`, sesión redactora): por eso `<VMOTOR T2>` se espera con la misma línea `Resultado:` que su línea base.
- El xlsx nuevo entró a `slep_categoria_desempeno` en el commit `5c03e19`, el último que lo modifica (fuente: `git log --format=%h -- 20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx` en ese repo, sesión redactora).

## 2. Decisiones

| Id | Decisión | Fuente |
|---|---|---|
| D37-1 | Fuente canónica de SLEP × comuna: `20261126_directorio_slep_total_comuna.xlsx`, hoja `Sheet 1`. El año de traspaso de cada fila es el año de `agno_mes_traspaso_educ`, porque registra las postergaciones: una comuna que postergó su traspaso sigue con administración municipal y no se asocia a un SLEP hasta nuevo aviso | titular, 2026-12-16 (regla); la columna la eligió la sesión redactora aplicando esa regla |
| D37-2 | Constante `ANIO_EN_CURSO <- 2026L`. Entran con `COD_DEPE` 6 los SLEP con `anio_traspaso <= ANIO_DATOS_VIGENTE`, y con `COD_DEPE` 1 o 2 los SLEP con `ANIO_DATOS_VIGENTE < anio_traspaso <= ANIO_EN_CURSO + 1`. Un `warning()` si el año del sistema es distinto de `ANIO_EN_CURSO`; la fecha del sistema no se usa para filtrar | titular, regla aprobada en slep_categoria_desempeno, sesión 36 (2026-12-16) |
| D37-3 | La vista de trayectorias no cambia: el paso 36 y su batería excluyen del catálogo de Servicios Locales los años de las olas por traspasar (2027 a 2029), que la vista sigue tratando como olas | titular, opción (a), 2026-12-16 |
| D37-4 | `listado_slep_2026.xlsx` se retira con `git rm` (queda en la historia) y el directorio nuevo entra con `git add -f`, con su fila en `50_datos_versionados_autorizados.md` y en `manifiesto_insumos.md` | titular, mensaje de apertura de la sesión 37; confirmación literal en el lanzamiento (§0) |

**Trazabilidad** (decisiones de la sesión redactora, instrucciones vigentes
del traspaso v36 §12 y 🔒 aplicables):

| Origen | Dónde se aplica |
|---|---|
| D37-1 | §5 T2 paso 2 (4.1 y comentario de fuente) y paso 4 (manifiesto); §9 (olas de la vista) |
| D37-2 | §5 T2 paso 2 (constantes, 4.2 y mensaje); criterio `<SLEPS T2>` |
| D37-3 | §5 T1; 🔒1 (`<MD5S>` incluye la vista y `<VTRAY>` con la misma línea `Resultado:`) |
| D37-4 | §0 CONFIRMACIÓN DEL LANZAMIENTO; §0.2 autorización 3; §5 T2 pasos 3, 4 y 8; desviación declarada de `CLAUDE.md` L77 y L110-111 |
| v36 §12 🔒 D36-1 (toda fila con niveles válidos entra al cálculo) | no aplica: el encargo no toca `31` ni `32`; 🔒1 lo cubre (`simce_rbd` y `simce_comunal` iguales) |
| v36 §12 🔒 D36-13 (modal de simbología) | no aplica: la plantilla del motor no cambia; `<VMOTOR>` con la misma línea `Resultado:` |
| v36 §12 🔒 mapa de hashes (D36-11) | no aplica: el encargo no reescribe registros |
| v36 §12 ✅ A36-1 (texto de la interfaz como cadena de JavaScript) | no aplica: ningún texto de la interfaz cambia |
| v36 §12 ✅ A36-3 (`git check-ignore` antes de escribir desde el puente) | sesión redactora: corrido sobre el expediente (sin calce) y sobre el xlsx (ignorado por L25) antes de depositarlos |
| v36 §12 ✅ A36-5 (estación y carpeta en el lanzamiento) | mensaje de lanzamiento y §0 ENTORNO |
| v36 §12 ⚠️ PowerShell para el titular; sin git que escriba desde el puente; sin purga (D36-12) | sesión redactora; el encargo no da comandos al titular salvo §8 |
| v35 §12 🔒 (unidades futuras `<cod_slep>_<año>`, D35-2; años sin rangos a mano, D35-19) | D37-3 deja las unidades futuras como están; 🔒1 (vista idéntica) |
| v35 §12 🔒 (familia `gobCL-sitio`; `suitedoc` fuera de `renv.lock`) | no aplica: el encargo no toca la tipografía ni `renv.lock` |

## 3. Invariantes (🔒)

| 🔒 | Qué y por qué | Comando | Esperado |
|---|---|---|---|
| 1 | Las cifras que ya se publican no cambian: comunas, regiones, país, los SLEP previos y la vista | `<MD5S r>`; `<SLEPS r>`; `<MOTOR r>`; la línea `Resultado:` de `<VTRAY r>` | `<MD5S r>` igual a `<MD5S f0>`; `previos_md5` de `<SLEPS r>` igual al de `<SLEPS f0>`; `resto_igual=TRUE sleps_previos_igual=TRUE` en `<MOTOR r>`; `Resultado:` igual a la de `<VTRAY f0>` |
| 2 | Sin atribución: regla del titular (SETTINGS §1.2.6) | `<ATRIB>` | `0 0` |
| 3 | Solo cambian los archivos de T1 y T2, el expediente y el índice | `bash -c 'git -c core.quotePath=false diff --no-renames --name-status d61d3af HEAD \| tr "\t" " " \| command grep -v "50_documentacion/encargos/" \| LC_ALL=C sort \| paste -sd " " -'` | completo: `A 20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx D 20_insumos/auxiliares/listado_slep_2026.xlsx M 30_procesamiento/30_construir_auxiliares.R M 30_procesamiento/36_funciones_trayectorias.R M 30_procesamiento/36_verificar_trayectorias.R M 50_documentacion/activa/50_datos_versionados_autorizados.md M 50_documentacion/activa/gobernanza_datos.md M 50_documentacion/activa/manifiesto_insumos.md M 50_documentacion/suite/documentar.R`; con T2 sin commit, las 2 rutas `M` de T1; con T1 sin commit o tras la detención 1, vacío |
| 4 | Nada de publicación: `docs/` intacto | `bash -c 'git diff --name-only d61d3af HEAD -- docs \| wc -l \| tr -d " "; git status --porcelain -- docs \| wc -l \| tr -d " "'` | `0` y `0` |

**Nota:** los comandos de esta tabla llevan `\|` por la tabla; al
transcribirlos, `\|` es `|`. La copia `simce_s37_motor_f0.html` la deja `<MOTOR f0>`.

## 4. FASE 0

0. **Testigo:**
   `bash -c 'test "$(pwd -P)" = "$(cd "$(git rev-parse --show-toplevel)" && pwd -P)" && test -f 00_build.R && printf "testigo s37\n" > "${TMPDIR:-${TEMP:?}}/simce_s37_testigo.txt" && echo raiz_ok'`
   → `dato:` (esperado `raiz_ok`). **Rutas** (a la terminal):
   `bash -c 'cygpath -w "$(pwd)"; cygpath -w "${TMPDIR:-${TEMP:?}}"; cygpath -w "${HERRAMIENTAS_DEV_PATH:-sin_kit}"'`.
   Lectura, edición (`testigo s37` → `testigo s37 editado`) y escritura
   (`<TMP>/simce_s37_lecturas.txt`).
1. Crea `<EXP>/50_log.md` con la herramienta de escritura: la ficha de
   `<PROT>` §4.4, el título `# Log · slep_2027_filtro`, el encabezado de
   `<PROT>` §4 (con la línea `- **Grafo:** T1 → T2.`), el slot `## J. Juicio`
   con `(lo rellena FASE L)`, `## Registro por fase` y
   `### FASE 0: log, punto de retorno y línea base`, cuya primera línea es
   `dato: inicio <marca>` (la salida de
   `bash -c 'TZ=America/Santiago date -Iseconds'`, sola). La ficha nace con
   `expediente: 50_documentacion/encargos/202612/20261216_slep_2027_filtro`,
   `repo: slep_simce_adecuado`, `protocolo: "v1.16"`, `origen: ninguno`,
   `inicio: <la misma marca>` y lo demás `null` hasta que se mide; `push: "no"`
   lo escribe FASE L. Los valores que se conocen después se escriben con la
   herramienta de edición.
2. Mide, una llamada por comando, cada uno con su `esperado:` antes:
   - **H1:** `bash -c 'basename "$(git remote get-url origin)" .git'`
     esperado `slep_simce_adecuado`; `git rev-parse --short HEAD` y
     `git rev-parse --short origin/main` esperados `d61d3af`;
     `git symbolic-ref --short HEAD` esperado `main`;
     `bash -c 'git stash list | wc -l | tr -d " "'` y
     `bash -c 'git diff --cached --name-only | wc -l | tr -d " "'` esperados `0`.
   - **Árbol:**
     `bash -c 'git -c core.quotePath=false status --porcelain --untracked-files=all | LC_ALL=C sort'`,
     esperado exactamente:
     ```text
     ?? 50_documentacion/encargos/202612/20261216_slep_2027_filtro/50_encargo.md
     ?? 50_documentacion/encargos/202612/20261216_slep_2027_filtro/50_log.md
     ?? 50_documentacion/encargos/202612/20261216_slep_2027_filtro/anexos/50_0_entorno_esperado.txt
     ?? 50_documentacion/encargos/202612/20261216_slep_2027_filtro/anexos/50_sonda_motor.R
     ?? 50_documentacion/encargos/202612/20261216_slep_2027_filtro/anexos/50_sonda_rut.R
     ?? 50_documentacion/encargos/202612/20261216_slep_2027_filtro/anexos/50_sonda_sleps.R
     ?? 50_documentacion/encargos/202612/20261216_slep_2027_filtro/anexos/50_sonda_sleps_alt.R
     ```
   - **H3:** `bash -c 'cd 50_documentacion/encargos/202612/20261216_slep_2027_filtro/anexos && md5sum 50_0_entorno_esperado.txt 50_sonda_motor.R 50_sonda_rut.R 50_sonda_sleps.R 50_sonda_sleps_alt.R | cut -c1-32 | paste -sd " " -'`,
     esperado la línea de §10.
   - **H2:** `<MD5 20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx>`
     esperado `52602cd9bc9b5acddeffe8c02589e6f7`;
     `bash -c 'git check-ignore -q 20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx; echo $?'`
     esperado `0`; `bash -c 'git ls-files -- 20_insumos/auxiliares/listado_slep_2026.xlsx | wc -l | tr -d " "'`
     esperado `1`;
     `bash -c 'command -v Rscript >/dev/null && test -n "${HERRAMIENTAS_DEV_PATH:-}" && test -f "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/98_indexar_encargos.R"; echo $?'`
     esperado `0` (distinto va como `- duda:`, no detiene).
   - **Entorno:**
     `bash -c 'Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/sonda_entorno.R" --variables=HERRAMIENTAS_DEV_PATH,CLAUDE_CODE_EFFORT_LEVEL,CLAUDE_CODE_SUBAGENT_MODEL --esperado=50_documentacion/encargos/202612/20261216_slep_2027_filtro/anexos/50_0_entorno_esperado.txt > 50_documentacion/encargos/202612/20261216_slep_2027_filtro/anexos/50_0_entorno.txt 2>&1; echo "rc $?"; tail -n 1 50_documentacion/encargos/202612/20261216_slep_2027_filtro/anexos/50_0_entorno.txt | tr -d "\r"'`
     esperado `rc 0` y `comparadas: 8 | difieren: 0`; el valor medido de
     `var.CLAUDE_CODE_SUBAGENT_MODEL` va como `dato:`.
   - **Indexador:**
     `bash -c 'Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/98_indexar_encargos.R" --repo=. --validar=50_documentacion/encargos/202611/20261111_modal_simbologia_sin_directorio/50_log.md > /dev/null 2>&1; echo "rc $?"'`
     como `dato:` (solo ejerce el permiso).
   - **Línea base:** `<MD5S pre>` (sobre los archivos que ya están en
     `40_salidas/`) como `dato:`; `<BUILD f0>` esperado `rc 0`;
     `<TAGREG f0>` esperado `rc 0` y
     `OK: 9/9 casos de .tests_agregar_ponderado() pasaron.`; `<MD5S f0>` como
     `dato:` (es la línea base de 🔒1; si es distinto de `<MD5S pre>`, va
     además una `- duda:` y 🔒1 se juzga igual contra `<MD5S f0>`);
     `<SLEPS f0>` esperado
     `sleps: filas=2337 slep=36 previos_md5=<m0> nuevos_slep=0 nuevos_com=0 nuevos_rbd=0 nuevos_cod=ninguno anios=2018,2020,2021,2024,2025,2026`,
     con `<m0>` como `dato:` (la línea base de 🔒1); `<ALT f0>` como `dato:`
     (la línea base de las líneas de 2018 a 2026); `<MOTOR f0>` (su `cp` deja
     la copia `simce_s37_motor_f0.html`, que compara consigo misma) esperado
     `motor: resto_igual=TRUE sleps_previos_igual=TRUE previos=2337 nuevos_slep=0 nuevos_rbd=0`;
     `<VMOTOR f0>` esperado `rc 0` y
     `Resultado: 12 pruebas, 12 pasan, 0 fallan` (seguido de la duración, que
     no se compara); `<VTRAY f0>` esperado `rc 0` (su línea `Resultado:`
     completa va como `dato:` y es la línea base de 🔒1).
3. `<MD5 <EXP>/50_encargo.md>` → `encargo_md5`; el anexo de auditoría a la
   clave `auditoria_redaccion`.
4. Con su `esperado:` antes: `git add --` del encargo, las cuatro sondas,
   `50_0_entorno_esperado.txt` y `50_0_entorno.txt`; `<STAGED>` esperado, una
   por línea, con el prefijo
   `A 50_documentacion/encargos/202612/20261216_slep_2027_filtro/`:
   `50_encargo.md`, `anexos/50_0_entorno.txt`,
   `anexos/50_0_entorno_esperado.txt`, `anexos/50_sonda_motor.R`,
   `anexos/50_sonda_rut.R`, `anexos/50_sonda_sleps.R` y
   `anexos/50_sonda_sleps_alt.R`;
   `git commit -m "docs(encargo): slep_2027_filtro" -- <las 7 rutas>`;
   `hash_inicial`; `<ARBOL>` esperado `0`.
5. Cierra la sección con `dato: fin <marca>`.

## 5. Tareas

### Forma común

Cada tarea escribe en el log su sección `### FASE Tn: <título>` (también una
tarea no ejecutada, con su `Estado:`), que abre con `dato: inicio <marca>` y
cierra con `dato: fin <marca>` (la salida de
`bash -c 'TZ=America/Santiago date -Iseconds'`, sola), con sus `esperado:`
antes de correr cada comando (los del commit incluidos); su paso 0 es
`bash -c 'git status --porcelain -- <archivos de su ALCANCE> | wc -l | tr -d " "'`
esperado `0`; edita con la herramienta de edición, corre sus pruebas, mide
`<PRECOMMIT>` (esperado el literal de la tarea), comprueba
`<MD5 <EXP>/50_encargo.md>` igual a `encargo_md5`, hace el staging de sus
rutas, `<STAGED>` igual al literal de la tarea, el commit con rutas
explícitas y `<ARBOL>` esperado `0`. Cierra con la plantilla de sección de
`<PROT>` §4.1. Las líneas de código citadas en §5 son de `d61d3af` (fuente:
lectura de los archivos, sesión redactora).

### T1 · La vista de trayectorias excluye del catálogo las olas por traspasar (D37-3)

1. `30_procesamiento/36_funciones_trayectorias.R`, en
   `leer_insumos_trayectorias()` (L192-213): el elemento `sleps` pasa a ser
   `leer_intermedio(...)` (sin cambios) seguido de
   `|> dplyr::filter(!as.integer(.data$anio_traspaso) %in% OLAS_FUTURAS)`,
   con un comentario de dos líneas: el catálogo del motor trae los SLEP de la
   rama prospectiva (D37-2), y la vista sigue tratando los años de
   `OLAS_FUTURAS` como olas por traspasar, no como cohortes (D37-3).
2. `30_procesamiento/36_verificar_trayectorias.R`: antes de L102 se declara
   una constante propia de la batería, que no depende del código que prueba:
   `OLAS_POR_TRASPASAR_IND <- c(2027L, 2028L, 2029L)`, con un comentario de
   una línea que cita D37-3; L102 lee `sleps` igual y lo filtra con
   `|> filter(!as.integer(anio_traspaso) %in% OLAS_POR_TRASPASAR_IND)`.
3. Pruebas, con su `esperado:` antes: `<BUILD T1>` `rc 0`; `<VTRAY T1>` con
   la misma línea `Resultado:` que `<VTRAY f0>`; `<MD5S T1>` igual a
   `<MD5S f0>`; `<SLEPS T1>` igual a `<SLEPS f0>`; `<MOTOR T1>` esperado
   `motor: resto_igual=TRUE sleps_previos_igual=TRUE previos=2337 nuevos_slep=0 nuevos_rbd=0`.
4. `<PRECOMMIT>` esperado
   `30_procesamiento/36_funciones_trayectorias.R 30_procesamiento/36_verificar_trayectorias.R`;
   `git add -- 30_procesamiento/36_funciones_trayectorias.R 30_procesamiento/36_verificar_trayectorias.R`;
   `<STAGED>` esperado
   `M 30_procesamiento/36_funciones_trayectorias.R` y
   `M 30_procesamiento/36_verificar_trayectorias.R`, una por línea;
   `git commit -m "fix(trayectorias): el catalogo de la vista excluye las olas por traspasar (D37-3)" -- 30_procesamiento/36_funciones_trayectorias.R 30_procesamiento/36_verificar_trayectorias.R`.

### T2 · El directorio de SLEP del 2026-11-26 reemplaza al listado y la rama prospectiva toma los traspasos hasta el año siguiente al en curso (D37-1, D37-2, D37-4)

1. `<RUT>` antes de tocar nada, esperado
   `rut: hojas=1 celdas=8720 calces=0 columnas_id=0`; y su control positivo,
   `bash -c 'Rscript 50_documentacion/encargos/202612/20261216_slep_2027_filtro/anexos/50_sonda_rut.R 20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx plantar 2>&1 | tr -d "\r" | command grep -E "^rut: "'`,
   esperado `rut: hojas=1 celdas=8721 calces=1 columnas_id=0`.
2. `30_procesamiento/30_construir_auxiliares.R`:
   - Cabecera (L21): `Desde listado_slep_2026.xlsx + directorio oficial.` →
     `Desde 20261126_directorio_slep_total_comuna.xlsx + directorio oficial.`
   - Constantes (L39-47): el comentario de `ANIO_DATOS_VIGENTE` deja de decir
     que la rama prospectiva toma `ANIO_DATOS_VIGENTE + 1` y remite a
     `ANIO_EN_CURSO`. Debajo de `ANIO_DATOS_VIGENTE <- 2025L` va, con su
     comentario (año calendario en curso; los SLEP con traspaso hasta el año
     siguiente al en curso ya administran o están por administrar sus
     establecimientos, D37-2; se actualiza a mano cada año; la fecha del
     sistema solo avisa):
     ```r
     ANIO_EN_CURSO <- 2026L
     if (as.integer(format(Sys.Date(), "%Y")) != ANIO_EN_CURSO) {
       warning(sprintf(
         "ANIO_EN_CURSO es %d y el anio del sistema es %s: revisar la constante (D37-2).",
         ANIO_EN_CURSO, format(Sys.Date(), "%Y")
       ), call. = FALSE)
     }
     ```
   - Bloque 4, comentario de fuente (L235-238): fuente
     `20261126_directorio_slep_total_comuna.xlsx` (hoja `Sheet 1`, columnas en
     minúsculas), provisto por el titular, que reemplaza al listado de SLEP
     2026 de la sesión anterior (sin escribir el nombre de ese archivo, que
     la prueba del paso 7 busca); el año de traspaso sale de
     `agno_mes_traspaso_educ` (D37-1). En el esquema (L243), `anio_traspaso`
     es el año en que el SLEP toma la educación de esa comuna. El párrafo de
     L250-253 nombra las dos ramas de D37-2.
   - 4.1 (L257-289): la ruta pasa a
     `here::here("20_insumos", "auxiliares", "20261126_directorio_slep_total_comuna.xlsx")`;
     `sheet = "Sheet 1"`; `cols_slep_req` pasa a
     `c("cod_slep", "nombre_slep_formato", "agno_mes_traspaso_educ", "cod_com_rbd")`;
     el mensaje del `stopifnot` nombra el archivo nuevo; el `transmute` pasa a
     ```r
     cod_slep      = as.character(.data$cod_slep),
     nombre_slep   = .data$nombre_slep_formato,
     anio_traspaso = suppressWarnings(as.integer(sub("-.*$", "", .data$agno_mes_traspaso_educ))),
     cod_com_rbd   = as.character(.data$cod_com_rbd)
     ```
     y, después del `distinct()`, un
     `stopifnot("Anio de traspaso no numerico en el directorio de SLEP (D37-1)" = !anyNA(df_slep_comunas$anio_traspaso))`;
     el `message` dice `Directorio de SLEP leido: ...`.
   - 4.2 (L293-323): el comentario de la rama (b) dice
     `ANIO_DATOS_VIGENTE < anio_traspaso <= ANIO_EN_CURSO + 1` (D37-2) y el
     de L311-312, que los SLEP con traspaso posterior a `ANIO_EN_CURSO + 1`
     no se incluyen. `comunas_prospectivas` filtra
     `.data$anio_traspaso > ANIO_DATOS_VIGENTE, .data$anio_traspaso <= ANIO_EN_CURSO + 1L`.
   - L367-380: `n_prospectivos` cuenta los SLEP con
     `anio_traspaso > ANIO_DATOS_VIGENTE & anio_traspaso <= ANIO_EN_CURSO + 1L`,
     y el mensaje dice
     `Incluye %d SLEP(s) con traspaso prospectivo %d a %d (RBDs municipales).`
     con `ANIO_DATOS_VIGENTE + 1L` y `ANIO_EN_CURSO + 1L`.
   - L314: el comentario `# Comunas según rama, derivadas del listado SLEP.` pasa
     a `# Comunas según rama, derivadas del directorio de SLEP.`.
   - Nada más cambia en el script: las demás constantes, el join, la escritura
     y los otros bloques quedan iguales.
3. `50_documentacion/activa/50_datos_versionados_autorizados.md`, cuatro
   cambios (cada texto viejo aparece una sola vez; fuente: `grep -c -F`,
   sesión redactora):
   - L23: `consolidado de glosas SIMCE y listado de SLEP 2026;` →
     `consolidado de glosas SIMCE y directorio de SLEP por comuna (20261126);`.
   - Debajo de L23, dentro del mismo bloque, la línea nueva, literal:
     ```text
     20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx   # directorio publico de SLEP por comuna (reemplaza a listado_slep_2026.xlsx, sesion 37); 0 coincidencias del patron de RUT de R3 en 8720 celdas y 0 columnas con nombre MRUN, RUN o RUT, medido en R (readxl, todas las hojas) en el encargo 20261216_slep_2027_filtro, con control positivo
     ```
   - L33: `Al 2026-09-25 (sesión 35) estas ocho entradas cubren 28 rutas versionadas con` →
     `Al 2026-12-16 (sesión 37) estas nueve entradas cubren 28 rutas versionadas con`.
   - Debajo de la fila de `auxiliares/dim_slep_comunas.csv` de la tabla
     «Qué se revisó antes de autorizar» (L59), la fila nueva, literal:
     ```text
     | `auxiliares/20261126_directorio_slep_total_comuna.xlsx` (2026-12-16, sesión 37; copia de `slep_categoria_desempeno`, commit de origen `5c03e19`; cae bajo `20_insumos/auxiliares/*.xlsx`) | Las 26 columnas de su única hoja (`Sheet 1`) y el patrón de RUT de R3 en todas sus celdas | Directorio público de SLEP por comuna: códigos y nombres de SLEP, región, comuna, años y meses de traspaso, decretos, URL y observaciones normativas. Ninguna columna de persona; 0 calces del patrón de RUT en 8720 celdas, con control positivo. Ni RUT, ni MRUN |
     ```
4. `50_documentacion/activa/manifiesto_insumos.md`: antes de la línea
   `## Política de versionado` (L88), esta sección, literal, seguida de una
   línea en blanco:
   ```text
   ## Directorio de SLEP por comuna

   `20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx` es el
   directorio público de Servicios Locales por comuna: una hoja (`Sheet 1`),
   346 filas SLEP × comuna y 26 columnas en minúsculas. El paso 30 lo lee para
   armar `sleps_chile.parquet`; el año de traspaso de cada comuna es el año de
   `agno_mes_traspaso_educ`, que registra las postergaciones (D37-1). Reemplaza
   a `listado_slep_2026.xlsx` (sesión 37).

   - **Origen:** repositorio `slep_categoria_desempeno`, archivo
     `20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx`, en el
     commit `5c03e19` (último que lo modifica).
   - **md5:** `52602cd9bc9b5acddeffe8c02589e6f7` (igual en el origen y en la copia).
   - **Fecha de copia:** 2026-12-16 (sesión 37).
   - **Regla de actualización:** se recopia cuando cambie el directorio de
     origen, y se actualizan aquí el commit, el md5 y la fecha.
   - **Versionado:** se versiona, con su fila en
     `50_datos_versionados_autorizados.md` (D37-4).
   ```
5. `50_documentacion/activa/gobernanza_datos.md`, L21:
   `` `auxiliares/listado_slep_2026.xlsx` `` →
   `` `auxiliares/20261126_directorio_slep_total_comuna.xlsx` ``; el resto de
   la fila queda igual.
6. `50_documentacion/suite/documentar.R`, seis reemplazos (cada texto viejo
   aparece una sola vez; fuente: `grep -c -F`, sesión redactora):
   `t='listado_slep_2026.xlsx'` → `t='20261126_directorio_slep_total_comuna.xlsx'`;
   `d='Listado oficial de SLEP por comuna<br>código · nombre · año de traspaso'` →
   `d='Directorio de SLEP por comuna<br>código · nombre · año y mes de traspaso'`;
   `el listado de SLEP y la caracterización` → `el directorio de SLEP por comuna y la caracterización`;
   `SLEP prospectivo (traspaso el año siguiente)` → `SLEP prospectivo (traspaso hasta el año siguiente al en curso)`;
   `cuyo traspaso es el año siguiente` → `cuyo traspaso cae hasta el año siguiente al en curso`;
   y `los SLEP con traspaso el año siguiente se incluyen` →
   `los SLEP con traspaso hasta el año siguiente al en curso se incluyen`.
7. Pruebas, con su `esperado:` antes:
   - `bash -c 'git grep -c "listado_slep_2026" -- 30_procesamiento 10_utils 00_build.R | wc -l | tr -d " "'`
     esperado `0`;
     `bash -c 'git grep -c "ANIO_EN_CURSO <- 2026L" -- 30_procesamiento/30_construir_auxiliares.R'`
     esperado `30_procesamiento/30_construir_auxiliares.R:1`.
   - `<BUILD T2>` `rc 0`, y
     `bash -c 'command grep -c "ANIO_EN_CURSO es" "${TMPDIR:-${TEMP:?}}/simce_s37_build_T2.txt" | tr -d " "'`
     esperado `0` (el año del sistema es 2026).
   - `<TAGREG T2>` como en FASE 0; `<VMOTOR T2>` y `<VTRAY T2>` con la misma
     línea `Resultado:` que su línea base.
   - `<MD5S T2>` igual a `<MD5S f0>`.
   - `<SLEPS T2>` esperado
     `sleps: filas=3057 slep=45 previos_md5=<m0> nuevos_slep=9 nuevos_com=48 nuevos_rbd=720 nuevos_cod=201,502,504,602,703,806,1001,1308,1316 anios=2018,2020,2021,2024,2025,2026,2027`.
   - `<ALT T2>` esperado `<ALT f0>` seguido de `|alt: 2027 9 48 720`.
   - `<MOTOR T2>` esperado
     `motor: resto_igual=TRUE sleps_previos_igual=TRUE previos=2337 nuevos_slep=9 nuevos_rbd=720`.
8. Staging y commit:
   - `<PRECOMMIT>` esperado
     `30_procesamiento/30_construir_auxiliares.R 50_documentacion/activa/50_datos_versionados_autorizados.md 50_documentacion/activa/gobernanza_datos.md 50_documentacion/activa/manifiesto_insumos.md 50_documentacion/suite/documentar.R`.
   - La confirmación del lanzamiento (§0) está en el mensaje que inició la
     sesión; el log la registra como
     `Procedo bajo la decisión explícita del titular (mensaje de lanzamiento, D37-4).`
     Sin ella, T2 se congela aquí (regla 3).
   - `git rm -- 20_insumos/auxiliares/listado_slep_2026.xlsx`;
     `git add -f -- 20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx`;
     `git add --` de los cinco archivos editados.
   - `bash -c 'git ls-files | command grep -Eic "\.(xlsx|xls|xlsm|xlsb|csv|tsv|parquet|rds|rdata|sav|dta|db|sqlite|sqlite3|json|geojson)$"'`
     esperado `29`.
   - `<STAGED>` esperado, una por línea:
     `A 20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx`,
     `D 20_insumos/auxiliares/listado_slep_2026.xlsx`,
     `M 30_procesamiento/30_construir_auxiliares.R`,
     `M 50_documentacion/activa/50_datos_versionados_autorizados.md`,
     `M 50_documentacion/activa/gobernanza_datos.md`,
     `M 50_documentacion/activa/manifiesto_insumos.md` y
     `M 50_documentacion/suite/documentar.R`.
   - `git commit -m "feat(insumos): directorio de SLEP por comuna y SLEP con traspaso 2027 en el motor (D37-1, D37-2)" -- 20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx 20_insumos/auxiliares/listado_slep_2026.xlsx 30_procesamiento/30_construir_auxiliares.R 50_documentacion/activa/50_datos_versionados_autorizados.md 50_documentacion/activa/gobernanza_datos.md 50_documentacion/activa/manifiesto_insumos.md 50_documentacion/suite/documentar.R`.

## 6. FASE R

La sección abre con `dato: inicio <marca>` y cierra con `dato: fin <marca>`.
Los diez pasos de `<PROT>` §2.7:

1. **Inventario** de afirmaciones auditables desde el log (cada verificación,
   cada cifra, cada 🔒, el alcance global), numerado `R-01`..., en
   `<A>/50_R_inventario.txt`, que se crea siempre; el log cita su ruta y su
   md5 si pasa de 30 líneas, y si no, además lo copia.
2. **Regresión y re-derivación.** Primero la regresión completa: `<BUILD r>`,
   `<TAGREG r>`, `<VMOTOR r>`, `<VTRAY r>`, `<MD5S r>`, `<SLEPS r>`,
   `<ALT r>`, `<MOTOR r>` y `<RUT>`. Sus esperados siguen el árbol, no el
   commit: con T2 commiteada, los de T2; con T1 commiteada y sin cambios de
   T2 en el árbol, los de T1; con cambios de T2 en el árbol sin commit, los
   de T2 para `<SLEPS r>`, `<ALT r>` y `<MOTOR r>` y una `- duda:` que dice
   que `40_salidas/` trae el motor de T2 sin commit que lo respalde y que no
   se publica; con T1 sin commit, los de FASE 0. 🔒1 no cambia en ningún
   caso. Después, la re-derivación con un comando distinto: los md5 de
   `<MD5S>` con
   `Rscript -e "cat(unname(tools::md5sum(\"<ruta>\")))"` sobre uno de los
   intermedios y la vista; los conteos de texto con `git grep -c` en lugar de
   `command grep -c`; las líneas de 2018 a 2026 de `<ALT r>` iguales a las de
   `<ALT f0>`.
3. **Invariantes:** el comando de cada 🔒 (§3), PASA/FALLA con salida literal.
4. **Alcance global:** 🔒3;
   `bash -c 'git -c core.quotePath=false status --porcelain --no-renames --untracked-files=all | command grep -v -e "^?? 50_documentacion/encargos/202612/20261216_slep_2027_filtro/50_log.md$" -e "^?? 50_documentacion/encargos/202612/20261216_slep_2027_filtro/anexos/" | wc -l | tr -d " "'`
   esperado `0` salvo el residuo declarado (los casos de FASE L paso 1);
   md5 del encargo igual a `encargo_md5`, o BLOQUEA.
5. **Regresión completa:** la del paso 2 (no se repite).
6. **Control positivo**, con su esperado escrito antes:
   `50_sonda_sleps.R` sobre `<TMP>/simce_s37_sleps_r.parquet` con `plantar`,
   esperado un `previos_md5` distinto del de `<SLEPS r>`;
   `50_sonda_motor.R` con `<TMP>/simce_s37_motor_f0.html`,
   `<TMP>/simce_s37_motor_r.html` y `plantar`, esperado
   `resto_igual=FALSE sleps_previos_igual=FALSE`; `<RUT>` con `plantar`,
   esperado `calces=1`. Una auditoría que solo confirmó no auditó.
7. **Veredicto por hallazgo:** BLOQUEA (gobernanza, 🔒 en FALLA, alcance
   violado, datos alterados, historia divergente: no se repara, se registra
   con pregunta cerrada), REPARA (defecto propio dentro del ALCANCE),
   ADVIERTE (sin efecto sobre la meta). Sin hallazgos: «0 hallazgos» junto
   con el control positivo del paso 6.
8. **Ciclo de reparación:** como máximo 1, con commit
   `fix(auditoria): R-NN <hallazgo>` y re-verificación; lo que sobreviva queda
   como duda.
9. **Prohibiciones:** ajustar un criterio, una tolerancia o un esperado para
   que pase; ampliar un ALCANCE; tocar un 🔒; editar evidencia ya escrita.
10. **Salida:** la tabla
    `id | afirmación | comando de re-derivación | esperado | obtenido | severidad | acción | commit | re-verificación`
    y el veredicto global (`APROBADO`, `APROBADO CON ADVERTENCIAS`,
    `OBSERVADO` o `BLOQUEADO`), que va al bloque J.

## 7. FASE L

FASE L no lleva sección `###`: su contenido es `## Cierre`. Pasos de
`<PROT>` §2.8, en orden:

1. `<ARBOL>`, esperado `0` salvo el residuo declarado, que según el caso es:
   T1 congelada, 2 (sus dos archivos ` M`); T2 congelada antes de su paso 8,
   el número de archivos que llegó a editar (0 a 5, ` M`); T2 congelada en su
   paso 8 después del `git rm`, 7 (las líneas de índice de su `<STAGED>`);
   detención 1 antes de `git add` de FASE 0 paso 4, 5; detención 1 después
   de ese `git add`, 7 (las rutas de FASE 0 en el índice con `A`).
2. `## Cierre`, con estos trece puntos de `<PROT>` §4.2, en este orden y con
   su número: (1) resumen de la sesión; (2) inventario de commits derivado de
   `git log <hash_inicial>..HEAD --oneline`, rotulado por fase; (3) tabla de
   auditoría de FASE R; (4) verificación de invariantes, con la forma de
   abajo; (5) decisiones del titular (D37-1 a D37-4 y la confirmación del
   lanzamiento); (6) estado de cifras críticas (`<MD5S>`, `previos_md5` y las
   líneas `<MOTOR>` antes y después); (7) una línea `- duda: ` por cada duda,
   con su pregunta cerrada, más los BLOQUEA y REPARA abiertos; (8) el
   registro único de errores, con el encabezado fijo
   `| id | origen | tipo | fase | cita | que_ocurrio | que_debio_decir | costo | escapo_a | patron | gatillo | regla_propuesta |`,
   una fila por evento (orígenes `ejecucion` con ids `EP-NN` y tipo de la
   lista cerrada de `<PROT>` §4.2 punto 8; `encargo`, `DE-NN`, con uno de sus
   ocho tipos; `protocolo`, `DP-NN`; `entorno`, `FE-NN`), y sin eventos, una
   sola fila cuya primera celda es `ninguno`; incluye el **sondeo del
   protocolo**: por cada regla que costó más de una llamada, «¿evitó un
   riesgo real en esta corrida?», y un «no» es una fila `protocolo` con el
   costo medido; (9) notas para el revisor; (10) estado de cierre; (11)
   calidad del encargo (las filas `encargo` del registro); (12) fricciones
   de entorno (las filas `entorno`); (13) intervenciones y tiempos: una línea
   `- intervencion: ` por evento, inicio y fin de la ficha, la duración, la
   estimación, la suma de las duraciones de las secciones (líneas
   `dato: inicio` y `dato: fin`) y las compactaciones de contexto. Lo escrito
   después de medir lleva `(escrito después: FASE L)`. Las mediciones de los
   pasos 1, 5 y 6 van a `## Cierre` como pares `esperado:`/`obtenido:`; las
   del paso 7, como `dato:`; las del paso 8, solo al reporte. El punto 4 va
   con esta forma (log de `20261111_modal_simbologia_sin_directorio`, que el
   validador aceptó):

```text
4. Verificación de invariantes (FASE R):
   - 🔒1 <qué>: PASA (<evidencia>)
   - 🔒2 <qué>: PASA (<evidencia>)
   - 🔒3 <qué>: PASA (<evidencia>)
   - 🔒4 <qué>: PASA (<evidencia>)
```

(con `FALLA` donde corresponda; la ficha lleva
`invariantes: {pasa: N, total: 4}`).
3. `hash_final` (`git rev-parse --short HEAD`) y `fin`
   (`bash -c 'TZ=America/Santiago date -Iseconds'`); bloque J con los quince
   campos de `<PROT>` §4.0, copiados del detalle; su campo «Ejecución» dice,
   con los valores medidos:
   `- Ejecución: celda C-COD; modelo claude-opus-5-5; esfuerzo high; orquestación secuencial; subagentes 0, por contrato; estimado sin base; duración <hh:mm> (ficha; activa <min | no_medible>); compactaciones de contexto <n>.`
4. Ficha sin `null` (lo no medible, `no_medible`), `push: "no"`.
5. `bash -c 'Rscript --no-init-file "${HERRAMIENTAS_DEV_PATH:?}/encargos_autonomos/98_indexar_encargos.R" --repo=. --validar=50_documentacion/encargos/202612/20261216_slep_2027_filtro/50_log.md; echo "rc $?"'`
   esperado `rc 0` (un reintento). Si sigue en `rc 1`, da `rc 2`, falta el
   script o la variable: `ficha: no validada (<causa>)` en `## Cierre`, y se
   sigue.
6. `<PRIVACIDAD>`.
7. Forma del log, exento de pre-registro:
   `bash -c 'L=50_documentacion/encargos/202612/20261216_slep_2027_filtro/50_log.md; ls -l "$L" | cut -c1-10; wc -l < "$L"; head -1 "$L"; tail -c 1 "$L" | wc -l | tr -d " "; for p in "^### FASE" "^esperado:" "^- faltante: esperado de" "^obtenido:" "^## J"; do command grep -c "$p" "$L"; done | paste -sd " " -'`:
   `head -1` igual a `---`, salto de línea final `1`, `^### FASE` igual a 4
   (FASE 0, T1, T2, FASE R), `^## J` igual a 1 y paridad
   `esperado:` + faltantes = `obtenido:`. Después,
   `bash -c 'Rscript --no-init-file "${HERRAMIENTAS_DEV_PATH:?}/encargos_autonomos/medir.R" --revisar=50_documentacion/encargos/202612/20261216_slep_2027_filtro/50_log.md; echo "rc $?"'`
   como `dato:` (el pre-registro por tanda aparte es la excepción declarada
   en §0).
8. `git add --` del log y de cada `<A>/50_*.txt` creado después de FASE 0
   (no `50_0_entorno.txt`, que ya entró en `docs(encargo)`), por su nombre,
   nunca la carpeta ni un glob; `<IDX> --repo=. --escribir` y `git add --` del
   índice si cambió; `<STAGED>` igual a esa lista con `A` o `M`, más el residuo de índice de
   T2 si se congeló en su paso 8 después del `git rm` (las 7 líneas de su
   `<STAGED>`; el commit sigue siendo `-- <lista>` y ese residuo queda en el
   índice, declarado);
   `git commit -m "docs(log): slep_2027_filtro" -- <lista>`.
9. Estado de cierre.

## 8. Reporte final

- Primera línea: `ls -l` y `wc -l <` del log y el hash de `docs(log)`.
  Segundo bloque: el bloque J. Después: los commits, las líneas `<SLEPS r>`,
  `<MOTOR r>` y `<ALT r>`, 🔒2, 🔒3 y 🔒4 medidos otra vez después de
  `docs(log)` (🔒1 se cita de FASE R: `docs(log)` no toca `40_salidas/`) y lo
  que falló o sorprendió (si nada, decirlo).
- Bloque 80/20, antes de la última línea: la salida estándar, literal, de
  `Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/98_indexar_encargos.R" --repo=. --resumen=50_documentacion/encargos/202612/20261216_slep_2027_filtro/50_log.md`,
  corrida después de `docs(log)`; si falla, `bloque 80/20: no derivado (<causa>)`.
- Para el titular: la revisión visual del filtro SLEP en
  `40_salidas/motor_comparacion.html` (un SLEP de 2027, por ejemplo Los
  Cerezos o Valle Cachapoal, con sus comunas y su marca de prospectivo), la
  copia a `docs/` y el push, que este encargo no hace. Antes del push,
  `git diff --stat origin/main..HEAD` muestra el `.xlsx` nuevo: es el dato
  autorizado de D37-4, con su fila en `50_datos_versionados_autorizados.md`.
- Última línea, literal:

  ```text
  → Sesión redactora: lee completo `50_documentacion/encargos/202612/20261216_slep_2027_filtro/50_log.md` (commit docs(log) <hash>, <N> líneas) antes de evaluar y escribe su evaluación en `50_documentacion/encargos/202612/20261216_slep_2027_filtro/50_evaluacion.md`. Este reporte es un resumen y no reemplaza al log.
  ```

## 9. Exclusiones

- El catálogo de olas de la vista (`dim_slep_comunas.csv`), que sigue con los
  años del listado anterior (Zapallar y El Carmen en 2027, Santo Domingo en
  2028): la vista queda igual por D37-3, y su actualización es otra decisión.
- La marca o el texto del motor para los SLEP prospectivos (D37-2 no la
  cambia) y la distinción entre traspasos de enero y de julio de 2027.
- La línea `!` del bloque local de `.gitignore` para el directorio nuevo:
  `20_insumos/*` excluye la carpeta, y git no reabre un archivo dentro de una
  carpeta excluida; el `git add -f` lo versiona, y las reglas contradictorias
  las resuelve el bloque 6 de la ordenación (fuente: inventario de versionado
  de la apertura de la sesión 37, `regla_contradictoria 41`).
- `ANIO_DATOS_VIGENTE`, Simce 2026 y el directorio oficial 2026 (D36-2).
- Los demás pendientes del traspaso v36 §11: la mirada del pie del modal
  (pendiente 1, del titular, con Pages encendido), el clon del Mac
  (pendiente 2, la sesión es en Windows), el glosario de la suite (pendiente
  4, Q-89) y los pendientes del kit (pendiente 5, sesión del kit) (fuente: traspaso v36 §11).

## 10. Sondas

Las cuatro sondas y el archivo de entorno van depositados en `<A>`; el
encargo los corre o los lee, no los escribe. Las sondas abren con la guarda
de locale y validan su lectura. La línea esperada de H3 es:

```text
81b4deb1d12c0718cc29d6bdf328d3e0 27977f4d1f80a142ea93ff0779848767 1055badb15dbf581182335ce6dd0f8e5 662262fe6486678dccc6312bd690ab8c f3568627cbb827570fe67af924b83b09
```

| Archivo | Uso | md5 |
|---|---|---|
| `50_0_entorno_esperado.txt` | claves esperadas de la sonda de entorno (FASE 0) | `81b4deb1d12c0718cc29d6bdf328d3e0` |
| `50_sonda_motor.R` | `<MOTOR f>`; con `plantar`, control de FASE R | `27977f4d1f80a142ea93ff0779848767` |
| `50_sonda_rut.R` | `<RUT>`; con `plantar`, su control | `1055badb15dbf581182335ce6dd0f8e5` |
| `50_sonda_sleps.R` | `<SLEPS f>`; con `plantar`, control de FASE R | `662262fe6486678dccc6312bd690ab8c` |
| `50_sonda_sleps_alt.R` | `<ALT f>` y re-derivación de FASE R | `f3568627cbb827570fe67af924b83b09` |

Medición de la sesión redactora: las de §1 (`50_sonda_sleps.R` y
`50_sonda_sleps_alt.R` con `nanoparquet::read_parquet` en lugar de
`arrow::read_parquet`, porque el contenedor no tiene `arrow`; sobre un
parquet de prueba con tres filas agregadas de 2027 y 2028, la primera contó
solo las de 2027 y dejó igual `previos_md5`).

## Anexo de auditoría de redacción
- Nivel: 3 (puntaje 7: C1, C2, C4, C8; según puntaje)
- Rondas: 2 de 3 (ronda 1: conformidad y criterios, técnico, simulación; ronda 2: revisor nuevo, por los BLOQUEA de la ronda 1)
- Capa 1: auditar_borrador premisas 0, cifras 0, bloques 0, bash 0, secretos 0, no_reejecutables 0 (sin --reejecutar: el borrador no trae fuentes con la forma `comando` = `valor`); --anexo código 0; corrió sobre la versión que se entrega
- Decisiones de la sesión entregadas a los revisores: D37-1, D37-2, D37-3, D37-4
- Ronda 1: BLOQUEA 2, CORREGIR 13, MENOR 24
- Ronda 2: BLOQUEA 0, CORREGIR 4, MENOR 6
- Abiertos: BLOQUEA 0, CORREGIR 0, MENOR 0
- MENOR abiertos: ninguno
- Puntos de elección resueltos (niveles 2 y 3): 23
- Límite declarado: el contenedor de la sesión redactora no tiene `arrow` ni `chromote`; el build, las baterías y la sonda de entorno se miden en la estación
- Condición de la sesión: completa

| criterio | caso plantado | dispara | no dispara en falso |
|---|---|---|---|
| 🔒1 catálogo previo (`previos_md5`) | `50_sonda_sleps.R ... plantar`: una «x» en el nombre de un SLEP previo | si (sesión redactora: `43f95100...` a `a41e0256...`) | si (parquet de prueba con filas de 2027 y 2028 agregadas: `previos_md5` igual) |
| 🔒1 motor (`resto_igual`, `sleps_previos_igual`) | `50_sonda_motor.R ... plantar`: +1 a un `n_estab` y una «x» en un `nom_rbd` previo | si (`FALSE FALSE`, sesión redactora, sobre `docs/index.html`) | si (el motor publicado contra sí mismo: `TRUE TRUE`; en la estación, `<MOTOR T1>` compara dos builds) |
| 🔒1 intermedios y vista (`<MD5S>`) | una copia de un intermedio con un byte cambiado | si (el md5 cambia con cualquier byte) | si (`<MD5S pre>` contra `<MD5S f0>` en FASE 0, y `<MD5S T1>` contra `<MD5S f0>`) |
| 🔒2 sin atribución (`<ATRIB>`) | un commit con el trailer `Co-Authored-By: Claude` en un repo de prueba | si (`1 0`, sesión redactora) | si (el historial `d61d3af..HEAD` sin trailer da `0 0`) |
| 🔒3 alcance (`--name-status` con `tr`) | un repo de prueba con un `git rm`, un `git add -f` y un archivo modificado | si (`A 20_x/n.xlsx D old.xlsx M a`, con espacios, sesión redactora) | si (sin esas rutas, la línea no las trae) |
| RUT del xlsx nuevo | `50_sonda_rut.R ... plantar`: un RUT armado por piezas | si (`calces=1`, sesión redactora) | si (el xlsx sin plantar: `calces=0`) |
| SLEP de 2027 (`nuevos_*`) | parquet de prueba con 2 filas de 2027 y 1 de 2028 | si (`nuevos_slep=1 nuevos_rbd=2`, sin contar la de 2028) | si (parquet de hoy: `nuevos_slep=0`) |
| Nombre del listado fuera del código | el `30_construir_auxiliares.R` de hoy | si (4 calces, L21, L235, L259 y L273, sesión redactora) | si (las cuatro líneas reemplazadas como dice T2 sobre una copia: 0 calces, sesión redactora) |
| 🔒4 `docs/` intacto | un archivo de `docs/` modificado en un repo de prueba | si (el conteo da `1`, sesión redactora) | si (sin tocar `docs/`, `0 0`, sesión redactora) |
| Aviso de `ANIO_EN_CURSO` (conteo `ANIO_EN_CURSO es` = 0) | el bloque del aviso con `ANIO_EN_CURSO <- 2025L`, corrido con `Rscript` en 2026 | si (1 línea, sesión redactora) | si (con `2026L`, 0 líneas, sesión redactora) |
| Conteo de rutas de datos (29) | el comando de cobertura de `50_datos_versionados_autorizados.md` | si (cuenta 29 hoy) | si (retiro y alta se compensan) |
