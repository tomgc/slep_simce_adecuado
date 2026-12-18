# Encargo · La simbología de 2014 usa la marca de los estándares y el motor nombra bien a los SLEP por traspasar

> Léelo completo, hasta el anexo de auditoría, antes de la llamada de
> `mktemp` (§4 paso 0). La primera llamada es la herramienta de lectura sobre
> este archivo; ninguna llamada a la shell antes de la de `mktemp`.

## 0. Encabezado de contrato

- **Fecha de depósito:** 2026-12-18 (fuente: fecha de la sesión redactora, `TZ=America/Santiago`).
- **Meta:** que el paso 31 tome, como marca de simbología adicional, la del
  resultado por estándar: `marca_eda_<prueba><nivel>_rbd` si la base la trae
  (solo 2014) y, si no, `marca_<prueba><nivel>_rbd` (D37-7). Con eso, las
  filas con simbología adicional pasan de 2.008 a 1.699, y solo cambia 2014
  (309 filas menos; fuente: §1). Además, que la nota de la tabla del motor
  nombre los años de traspaso de los SLEP posteriores al último dato
  («Traspasos 2026 y 2027») y diga «administran o administrarán desde su
  traspaso», igual que la nota metodológica «SLEP»; que todo texto del motor
  que cuenta las comunas de un SLEP o de un grupo diga «1 comuna»; y que la
  nota metodológica de simbología explique la marca de 2014 (D37-8). La
  batería del motor suma M13 (13 pruebas; fuente: §1) y la de la vista espera
  1.699 filas de simbología en D14. Los cambios de código y de texto vienen como dos parches verificados
  por la sesión redactora (§1). Commits locales; **sin push y sin copiar a
  `docs/`** (§8).
- **MODO:** autónomo, todo en este turno. **Subagentes: no se admiten.**
- **EJECUCIÓN:** celda C-COD; modelo claude-opus-5-5; esfuerzo high; orquestación secuencial; subagentes 0, total 0.
- **ESTIMACIÓN:** sin base (n < 5) (fuente: `50_documentacion/activa/50_calibracion_encargos.md` del kit, celda C-COD con menos de 5 encargos medidos).
- **AUDITORÍA DE REDACCIÓN:** nivel 2 (puntaje 3: C1, porque cambian cifras
  publicadas de simbología; C8, por tocar `30_procesamiento/`); anexo al final.
- **EXPEDIENTE:** `50_documentacion/encargos/202612/20261218_simbologia_2014` · **ORIGEN:** ninguno (no es reemisión; el antecedente es `<EXP2>`).
  `<EXP>` es la ruta del expediente, `<A>` es `<EXP>/anexos` y el log es
  `<EXP>/50_log.md`. `<EXP2>` es
  `50_documentacion/encargos/202612/20261216_olas_directorio`. `<PROT>` es
  `$HERRAMIENTAS_DEV_PATH/encargos_autonomos/encargo_autonomo_claude_code_v1.md`
  (v1.16), que se lee solo donde este encargo remite y después de la llamada de
  rutas; la ficha del log es su §4.4. `<IDX>` es
  `$HERRAMIENTAS_DEV_PATH/encargos_autonomos/98_indexar_encargos.R`. `<TMP>` es
  `${TMPDIR:-${TEMP:?}}`. `<DEC>` es
  `50_documentacion/activa/decisiones/20261217_decision_simbologia_2014.md`.
- **ENTORNO:** Claude Code en la estación Windows del titular
  (`estacion_windows`), Git Bash, lanzado en la raíz de `slep_simce_adecuado`
  (`C:\GitHub\slep_simce_adecuado`). **Presencia del titular:** presente de
  punta a punta; sin FASE −1. **Red:** ninguna; ningún `fetch`, `pull` ni
  `push`. Todo comando de más de una línea va a un archivo
  `<TMP>/simce_s37c_<qué>.sh` escrito con la herramienta de escritura,
  terminado en salto de línea, normalizado con `sed -i "s/\r$//" <archivo>` y
  corrido con `bash <archivo>`. **Una llamada por medición y una por lectura**;
  las excepciones son H1 y H3, cuyos comandos de solo lectura de una línea van
  juntos en `<TMP>/simce_s37c_h1.sh` y `<TMP>/simce_s37c_h3.sh`, con una
  salida por línea. **Nunca un heredoc, tampoco para anexar al log, y nunca
  `sed -i` sobre el log ni sobre archivos del repo:** el log se escribe y edita
  solo con las herramientas de escritura y edición, y los archivos de T1 y T2
  cambian solo con el `git apply` de su parche. Todo `grep` va como
  `command grep`. Toda salida de `Rscript` que se compara pasa por
  `tr -d "\r"`. `<BUILD>`, `<VMOTOR>` y `<VTRAY>` se corren con el tiempo
  máximo de la herramienta Bash (600000 ms). Los comandos de §0.0 se
  transcriben tal cual desde sus bloques y en el log se citan por su nombre.
  El log nombra las rutas de `<TMP>` como
  `"${TMPDIR:-${TEMP:?}}/simce_s37c_<qué>"`. **Fricciones conocidas:**
  `TZ=America/Santiago date -Iseconds` da `+00:00` en Git Bash, y se registra
  tal cual; en esta estación `Rscript` encuentra el bash de WSL antes que el de
  Git, y ningún paso hace que R llame a bash, salvo `sonda_entorno.R` y
  `medir.R --revisar`, que buscan el de Git por su cuenta (fuente: log de
  `<EXP2>`, FASE 0 y FASE L).
- **PRE-REGISTRO (desviación declarada de `<PROT>` §2.2 regla 4, igual que en
  `<EXP2>`):** este encargo no usa `medir.R` para medir. Los comandos con
  nombre llevan comillas anidadas y el build y las baterías superan su tope de
  100 s. Toda medición sigue la regla de la tanda aparte: su `esperado:` va en
  una edición del log distinta y anterior a la llamada que corre el comando,
  nunca en la misma tanda, y su `obtenido:` va después, literal. **En la
  práctica:** primero una edición del log con los `esperado:` del paso; en la
  respuesta siguiente, las llamadas que miden; en la siguiente, la edición con
  los `obtenido:`. Los commits siguen la misma regla. FASE L corre
  `medir.R --revisar` solo como `dato:`. **Apertura y cierre de sección:** la
  línea es `dato: inicio <marca>` o `dato: fin <marca>`, con la marca sola y
  nada después en la línea (el validador no lee una marca con texto detrás;
  EP-03 y EP-06 de `<EXP2>`).
- **INSUMOS:** el árbol del repo en `HEAD` `bd83b49` (§1); lo que la sesión
  redactora deposita en `<A>` con su md5 en H3: los parches `50_T1_parche.txt`
  y `50_T2_parche.txt`, las sondas `50_sonda_marcas.R`,
  `50_sonda_motor_simb.R` y `50_sonda_rbd_simb.R` y
  `50_0_entorno_esperado.txt`; `<DEC>`, que la sesión redactora deja sin
  versionar; las 18 bases de `20_insumos/simce/`, solo desde R; los insumos que
  lee el build; `CLAUDE.md` local; `<PROT>`, `<IDX>`, `sonda_entorno.R` y
  `medir.R` del kit (solo lectura y ejecución, donde el encargo remite). Nada
  más.
- **POSICIÓN:** todo comando desde la raíz del repo. Los scripts del proyecto
  y las sondas corren con `Rscript <ruta>` sin `--vanilla` ni
  `--no-init-file` (el `.Rprofile` activa `renv`); los instrumentos del kit,
  con `--no-init-file`. Los mensajes `[ locale ]` de la guarda van al log solo
  como `dato: [ locale ] <n> líneas`; los comandos de §0.0 ya los filtran.
- **Conteos:** toda comparación de un conteo es numérica (`| tr -d ' '`);
  `grep -c` con 0 coincidencias imprime `0` y sale con `1`, que no es falla.
  `<MD5 ruta>` es `bash -c 'md5sum "<ruta>" | cut -d" " -f1'`. Toda cifra sobre
  datos sale de `Rscript` o de la batería. Una medición sin esperado va como
  línea `dato:`.
- **ALCANCE:** en toda fase, además, `<TMP>` (prefijo `simce_s37c_`), el
  `tempdir()` de cada proceso R, `.git/`, los archivos de `40_salidas/` que el
  build escribe y `.gitignore` ignora y `<A>/50_<fase>_<qué>.txt`.
  **FASE 0:** el log, `<A>/50_0_entorno.txt` y el `git add` y el commit
  `docs(encargo)` del encargo y de los seis archivos depositados en `<A>` más
  `50_0_entorno.txt`. **T1:** solo lo que cambia
  `git apply <A>/50_T1_parche.txt`:
  `30_procesamiento/31_leer_normalizar.R`,
  `30_procesamiento/33_motor_template.html`,
  `30_procesamiento/33_verificar_motor.R` y
  `30_procesamiento/36_verificar_trayectorias.R`. **T2:** solo lo que cambia
  `git apply <A>/50_T2_parche.txt` (`README.md`), más el alta de `<DEC>`, que
  ya está en disco y no se edita. **FASE R:** el log y
  `<A>/50_R_inventario.txt`; no edita archivos de T1 ni de T2 (cambian solo
  por sus parches; un defecto en ellos es del redactor y va como duda).
  **FASE L:** el log, los `<A>/50_*.txt` que el encargo crea y
  `50_documentacion/encargos/50_indice_encargos.md` (tras la detención 1,
  además el encargo y los archivos de `<A>` que existan).
  `<EXP>/50_encargo.md`, los archivos depositados en `<A>` y `<DEC>` no se
  editan nunca. `docs/`, `20_insumos/` y `renv.lock` no se tocan en ninguna
  fase.
- **PRUEBAS:** `<BUILD f>`, `<TAGREG f>`, `<VMOTOR f>`, `<VTRAY f>`,
  `<MD5S f>`, `<TRAY f>`, `<MOTOR f>`, `<RBD f>`, `<SIMB f>`, `<MARCAS>` y
  `<TEXTOS f>` (§0.0). Subconjunto por tarea, declarado: T1 corre todas salvo
  `<TAGREG>` y `<MARCAS>`; T2 corre `<BUILD>`, `<MD5S>`, `<TRAY>` y `<TEXTOS>`
  (cambia solo documentación); FASE R corre todas.
- **PUNTO DE RETORNO:** FASE 0 commitea el encargo y los siete archivos de
  `<A>`, y registra `hash_inicial`. **Desviación declarada de `<PROT>` §2.5
  pasos 2 y 4 y §2.13.5 regla 2:** las sondas y los parches vienen
  depositados con su md5, como en `<EXP2>`, en vez de incrustados en §10.
  **Sin reversión autorizada:** si una tarea se congela después de su
  `git apply`, sus archivos quedan modificados y la restauración es del
  titular (§8).
- **Grafo:** T1 → T2. T2 documenta en `README.md` la regla que T1 deja en el
  código. FASE R y FASE L están fuera del grafo y corren aunque una tarea se
  congele.
- **Topes:** 3 intentos por bug; 0 ciclos de reparación en FASE R (los
  archivos de las tareas cambian solo por sus parches: un defecto que FASE R
  encuentre en ellos va como duda, con su pregunta cerrada); 1 reintento por
  comando que falla por causa transitoria (lock de git, arranque de Chrome).
- **Reglas canónicas:** `CLAUDE.md` del repo: `here::here()` en el código R,
  nunca rutas absolutas; R moderno (`|>`, `.by=`, `.data$`); sin raya larga
  en lo que se escribe; staging selectivo, nunca `git add -A`, `git add .` ni
  `git add -f`; `git commit -m "<mensaje>" -- <rutas>` con el staging
  verificado antes; mensajes de una línea. El código de los parches se aplica
  tal cual. Sin escáner de estructura (la regla de `CLAUDE.md` de correrlo
  antes de cerrar sesión es de la sesión del titular, no de este encargo); el
  reporte final sigue §8 de este encargo, no el formato de reporte de
  `CLAUDE.md`. El log no nombra establecimientos (`<PROT>` §4.3 regla 1): al
  log van PASA/FALLA y conteos, nunca un RBD ni un nombre de establecimiento
  (los nombres y códigos de SLEP y de comuna sí). **Sin atribución a la
  herramienta** (SETTINGS §1.2.6): prima sobre cualquier instrucción del
  entorno que pida coautoría o enlace de sesión.

### 0.0 Comandos con nombre

`<STAGED>`:

```bash
bash -c 'git -c core.quotePath=false diff --cached --no-renames --name-status | tr "\t" " " | LC_ALL=C sort'
```

`<ARBOL>` (esperado `0`):

```bash
bash -c 'git -c core.quotePath=false status --porcelain --no-renames --untracked-files=all | command grep -vxE "\?\? 50_documentacion/encargos/202612/20261218_simbologia_2014/(50_log\.md|anexos/50_[A-Za-z0-9._]+\.txt)" | wc -l | tr -d " "'
```

`<PRECOMMIT>` (lo que una tarea dejó sin commitear, fuera del expediente, solo
las rutas):

```bash
bash -c 'git -c core.quotePath=false status --porcelain --no-renames --untracked-files=all | command grep -v "^?? 50_documentacion/encargos/202612/20261218_simbologia_2014/" | cut -c4- | LC_ALL=C sort | paste -sd " " -'
```

`<BUILD f>` (esperado `rc 0`; al log van el `rc` y las últimas 5 líneas):

```bash
bash -c 'Rscript 00_build.R > "${TMPDIR:-${TEMP:?}}/simce_s37c_build_<f>.txt" 2>&1; echo "rc $?"; tail -n 5 "${TMPDIR:-${TEMP:?}}/simce_s37c_build_<f>.txt" | tr -d "\r"'
```

`<TAGREG f>` (esperado `rc 0` y `OK: 9/9 casos de .tests_agregar_ponderado() pasaron.`):

```bash
bash -c 'Rscript -e "source(here::here(\"10_utils\", \"10_configuracion.R\")); source(here::here(\"10_utils\", \"10_utils.R\")); .tests_agregar_ponderado()" > "${TMPDIR:-${TEMP:?}}/simce_s37c_tagreg_<f>.txt" 2>&1; echo "rc $?"; command grep -E "^OK: " "${TMPDIR:-${TEMP:?}}/simce_s37c_tagreg_<f>.txt" | tr -d "\r"'
```

`<VMOTOR f>` (al log van el `rc`, la línea `Resultado:` y, de cada prueba en
FALLA, solo su id; si alguna falla, se corre además `<FALLAS f>` con
`vmotor`):

```bash
bash -c 'Rscript 30_procesamiento/33_verificar_motor.R > "${TMPDIR:-${TEMP:?}}/simce_s37c_vmotor_<f>.txt" 2>&1; echo "rc $?"; tr -d "\r" < "${TMPDIR:-${TEMP:?}}/simce_s37c_vmotor_<f>.txt" | command grep -E "^Resultado:|^[A-Z][A-Za-z0-9]* +FALLA( |$)" | sed -E "s/^([A-Z][A-Za-z0-9]* +FALLA).*/\1/"'
```

`<VTRAY f>` (lo mismo, para la vista; si alguna falla, `<FALLAS f>` con
`vtray`):

```bash
bash -c 'Rscript 30_procesamiento/36_verificar_trayectorias.R > "${TMPDIR:-${TEMP:?}}/simce_s37c_vtray_<f>.txt" 2>&1; echo "rc $?"; tr -d "\r" < "${TMPDIR:-${TEMP:?}}/simce_s37c_vtray_<f>.txt" | command grep -E "^Resultado:|^[A-Z][A-Za-z0-9]* +FALLA( |$)" | sed -E "s/^([A-Z][A-Za-z0-9]* +FALLA).*/\1/"'
```

`<FALLAS f b>` (solo si `<VMOTOR f>` o `<VTRAY f>` trae alguna FALLA; `<b>` es
`vmotor` o `vtray`: escribe en `<A>/50_<f>_<b>_fallas.txt` la línea completa de
cada prueba en FALLA, con toda secuencia de 4 a 9 dígitos cambiada por `<n>`
para que no lleve un RBD, e imprime cuántas líneas escribió):

```bash
bash -c 'tr -d "\r" < "${TMPDIR:-${TEMP:?}}/simce_s37c_<b>_<f>.txt" | command grep -E "^[A-Z][A-Za-z0-9]* +FALLA( |$)" | sed -E "s/[0-9]{4,9}/<n>/g" > 50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/50_<f>_<b>_fallas.txt; wc -l < 50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/50_<f>_<b>_fallas.txt | tr -d " "'
```

`<MD5S f>` (md5 de los seis intermedios, en una línea; T1 cambia los dos
primeros):

```bash
bash -c 'cd 40_salidas/intermedios && md5sum simce_rbd.parquet simce_comunal.parquet comunas_chile.parquet establecimientos_chile.parquet slep_cc_establecimientos.parquet sleps_chile.parquet | cut -c1-12 | paste -sd " " -'
```

`<TRAY f>` (md5 de la vista escrita):

```bash
bash -c 'md5sum 40_salidas/trayectorias_traspasos.html | cut -d" " -f1'
```

`<MOTOR f>` (copia el motor a `<TMP>` y compara su JSON, sin la fecha de
generación, con la copia de FASE 0; tres líneas unidas con `|`):

```bash
bash -c 'cp 40_salidas/motor_comparacion.html "${TMPDIR:-${TEMP:?}}/simce_s37c_motor_<f>.html" && Rscript 50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/50_sonda_motor_simb.R "${TMPDIR:-${TEMP:?}}/simce_s37c_motor_f0.html" "${TMPDIR:-${TEMP:?}}/simce_s37c_motor_<f>.html" 2>&1 | tr -d "\r" | command grep -E "^(n_diferencias|filas_simbologia|solo_simbologia) " | sed -E "s/ +$//" | paste -sd "|" -'
```

`<RBD f>` (compara `simce_rbd.parquet` con la copia de FASE 0, fila por fila):

```bash
bash -c 'Rscript 50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/50_sonda_rbd_simb.R "${TMPDIR:-${TEMP:?}}/simce_s37c_rbd_f0.parquet" 40_salidas/intermedios/simce_rbd.parquet 2>&1 | tr -d "\r" | command grep -E "^rbd_simb: " | sed -E "s/ +$//"'
```

`<SIMB f>` (filas con simbología adicional en el intermedio, en total y en
2014; lee con `arrow` si está y si no con `nanoparquet`, como las sondas):

```bash
bash -c 'Rscript -e "p <- here::here(\"40_salidas\", \"intermedios\", \"simce_rbd.parquet\"); r <- if (requireNamespace(\"arrow\", quietly = TRUE)) arrow::read_parquet(p) else nanoparquet::read_parquet(p); cat(\"simb\", sum(r\$simbologia, na.rm = TRUE), \"simb2014\", sum(r\$simbologia & r\$anio == 2014, na.rm = TRUE), \"\n\")" 2>&1 | tr -d "\r" | command grep -E "^simb " | sed -E "s/ +$//"'
```

`<MARCAS>` (recuento independiente desde las 18 bases, sin pasar por el
paso 31; no depende del código, así que es igual en toda fase):

```bash
bash -c 'Rscript 50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/50_sonda_marcas.R 2>&1 | tr -d "\r" | command grep -E "^(archivos|con_resultado|simb_antigua|simb_nueva|simb_antigua_2014|simb_nueva_2014) " | sed -E "s/ +$//" | paste -sd "|" -'
```

`<TEXTOS f>` (A36-1: los textos de la interfaz, buscados en los HTML escritos
como cadena de JavaScript, con las tildes escapadas como las deja el
transpilado; cuenta apariciones, no líneas. En el motor, en orden: «administran
o administrarán desde su traspaso» (la nota de la tabla y la nota «SLEP»), la
oración de 2014 de la nota de simbología, las llamadas a `textoComunas()`, el
texto anterior de la nota «SLEP» («que administrarán,») y los conteos de
comunas que siguen en plural fijo (los de región). En la vista, las dos cifras
de su nota. Estas cinco líneas en `<TMP>/simce_s37c_textos.sh`, corrido con
`bash`):

```bash
m=40_salidas/motor_comparacion.html
v=40_salidas/trayectorias_traspasos.html
n() { command grep -oF "$1" "$2" | wc -l | tr -d " "; }
echo "motor $(n 'administran o administrar\xE1n desde su traspaso' "$m") $(n 'el motor usa la de los est\xE1ndares' "$m") $(n 'SimceData.textoComunas(' "$m") $(n 'que administrar\xE1n,' "$m") $(n '.comunas.length, " comunas")' "$m") vista $(n '610 resultados con simbolog' "$v") $(n '490 resultados con simbolog' "$v")"
true
```

`<BASE f>` (md5 de los cinco archivos que cambian los parches, en una línea,
en el orden de §1):

```bash
bash -c 'md5sum 30_procesamiento/31_leer_normalizar.R 30_procesamiento/33_motor_template.html 30_procesamiento/33_verificar_motor.R 30_procesamiento/36_verificar_trayectorias.R README.md | cut -c1-32 | paste -sd " " -'
```

En los bloques, `<f>` se reemplaza por la fase: `f0` en FASE 0, `T1` o `T2` en
las tareas y `r` en FASE R; `<b>`, por `vmotor` o `vtray`. Ninguna otra letra
de los bloques se toca (`motor_f0`, `rbd_f0` y `-f1` son literales). En el
log, los comandos se citan por su nombre con la fase (`<BUILD T1>`). Los
bloques de `<MD5S>`, `<TRAY>`, `<RBD>`, `<SIMB>`, `<TEXTOS>` y `<BASE>` no
llevan `<f>`: ahí la fase solo distingue la medición en el log, y `pre` es la
de `<MD5S pre>`, medida en FASE 0 antes de `<BUILD f0>`.

`<ATRIB>` (esperado `0 0`):

```bash
bash -c '{ git log --format=%B bd83b49..HEAD | awk -v p="^[[:space:]]*(co-authored-by:.*(claude|anthropic)|claude-session:|(🤖[[:space:]]*)?generated with .?claude)" "tolower(\$0) ~ p" | wc -l | tr -d " "; git log --format="%ae%n%ce%n%an%n%cn" bd83b49..HEAD | command grep -ciE "anthropic|claude"; } | paste -sd " " -'
```

`<PRIVACIDAD>` (FASE L; esperado `rc 1` dos veces):

```bash
bash -c 'F="50_documentacion/encargos/202612/20261218_simbologia_2014/50_log.md $(ls 50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/50_*.txt 2>/dev/null)"; command grep -nE "/[U]sers/|/[h]ome/|[A-Za-z]:[\\/][U]sers|/c/[U]sers|[~]/|$(printf "\342\200\224")" $F; echo "rc $?"; command grep -nE "[0-9]{1,2}\.?[0-9]{3}\.?[0-9]{3}-[0-9kK]" $F; echo "rc $?"'
```

### 0.1 Regla de detención

0. **Dudas:** toda `- duda:` va solo en `## Cierre`; en la sección de una
   fase, la misma duda va como viñeta sin prefijo bajo **Dudas:** (`<PROT>`
   §4.1).
1. **FASE 0:** `mktemp`, el testigo, H1, el árbol, H3, `<BASE f0>`, los
   `git apply --check`, `<BUILD f0>`, `<TAGREG f0>`, `<VTRAY f0>`, `<SIMB f0>`,
   `<MARCAS>`, `<TEXTOS f0>`, `<MOTOR f0>` o `<RBD f0>` distintos de lo
   esperado → detén la sesión sin `docs(encargo)`. Sin log (falló `mktemp`, el
   testigo o la creación del log), la sesión termina con el reporte. Con log, T1, T2 y
   FASE R escriben su sección con `Estado: no ejecutada (detención 1)` u
   `omitida (detención 1)`; FASE L mide 🔒2 a 🔒4 en `## Cierre` (🔒2 sobre
   el rango `bd83b49..HEAD`, sin commits, esperado `0 0`; 🔒3 con esperado
   vacío) y 🔒1 va `no_medible`, que no cuenta como pasa (con los otros tres
   en PASA, `invariantes: {pasa: 3, total: 4}`); el `<ARBOL>` de FASE L
   paso 1 espera `5` (el encargo, las tres sondas y `<DEC>`, sin versionar;
   los `.txt` de `<A>`, parches incluidos, quedan fuera por el filtro de
   `<ARBOL>`), o `9` si la detención ocurrió después del `git add` de FASE 0
   paso 4 (las ocho rutas en el índice más `<DEC>`); FASE L cierra con
   `hash_inicial: no_medible` y `hash_final` `bd83b49`, mide `encargo_md5` y copia el anexo a `auditoria_redaccion` si la
   detención fue antes del paso 3, y su `docs(log)` versiona además el
   encargo, los seis archivos depositados en `<A>` y cada `<A>/50_0_*.txt` que
   exista (por su nombre). `<VMOTOR f0>` distinto de lo esperado no detiene:
   queda como línea base. La sonda de entorno distinta de lo esperado tampoco
   detiene: va como `- duda:` con la clave que difiere. `<TRAY f0>` distinto
   de su hipótesis tampoco detiene: va como `- duda:`.
2. **T1:** el `git apply --check`, el `git apply`, `<BASE T1>`, el
   `--numstat`, `<BUILD T1>`, `<SIMB T1>`, `<RBD T1>`, `<MOTOR T1>`,
   `<TEXTOS T1>`, `<VMOTOR T1>`, `<VTRAY T1>` o `<MD5S T1>` distintos de lo
   esperado → T1 se congela sin commit y T2 queda `no ejecutada`. Sus archivos
   quedan como están, van como `- duda:` en `## Cierre` y FASE L no los toma.
   `<TRAY T1>` distinto de su hipótesis no detiene si es distinto de
   `<TRAY f0>`: va como `- duda:`; igual a `<TRAY f0>` (la vista no cambió)
   congela T1. Si falla una batería, sus pruebas en FALLA van por id al log y
   su detalle, con `<FALLAS T1 b>`, a `<A>/50_T1_<b>_fallas.txt`.
3. **T2:** el `git apply --check`, el `git apply`, `<BASE T2>`, el
   `--numstat`, `<BUILD T2>`, `<MD5S T2>`, `<TRAY T2>` o `<TEXTOS T2>`
   distintos de lo esperado → T2 se congela sin commit; sus archivos quedan en
   el árbol, van como `- duda:` en `## Cierre` y FASE L no los toma.
4. **Un 🔒 en FALLA:** BLOQUEA; FASE R completa sus pasos sin reparar ese 🔒.
5. **Denegación** de un comando autorizado → fila `entorno` (`FE-NN`) del
   registro con la cita literal, sin reintentar por otra vía; congela la
   tarea en curso.
6. `<MD5 <EXP>/50_encargo.md>` distinto de `encargo_md5` al cerrar una tarea
   → congela esa tarea y sus descendientes.
7. **Residual:** cualquier estado, conteo o resultado no enumerado → congela
   la tarea en curso y sus descendientes, se registra como duda y se sigue con
   FASE R y FASE L. Fuera de una tarea: antes de `docs(encargo)`, regla 1; en
   FASE 0 después de `docs(encargo)`, se registra como duda, T1 y T2 quedan
   `no ejecutada` y se sigue con FASE R y FASE L; en FASE R o FASE L, se
   registra como duda y la fase sigue.

### 0.2 Autorizaciones (lista cerrada)

0. Toda fase: comandos de solo lectura (`git status`, `git diff`, `git log`,
   `git show`, `git rev-parse`, `git symbolic-ref`, `git remote get-url`,
   `git ls-files`, `git grep`, `git stash list`, `git check-ignore`,
   `git apply --check` y `git apply --check --reverse`, `command grep`,
   `diff`, `sort`, `uniq`, `cut`, `awk`, `tr`, `paste`, `sed -n`, `sed -E` sin
   `-i`, `wc`, `ls`, `test`, `head`, `tail`, `date`, `md5sum`, `basename`,
   `echo`, `printf`, `pwd`, `bash <archivo>.sh` sobre los `.sh` de `<TMP>`,
   `bash -n`, `command -v`, `cygpath`), `mktemp` con el prefijo
   `"${TMPDIR:-${TEMP:?}}/simce_s37c_"` y los de §0.0; escribir en `<TMP>`
   archivos `simce_s37c_*`, `sed -i` sobre ellos y `cp` hacia `<TMP>`; correr
   `Rscript` sobre scripts del repo, de `<A>` y de `<TMP>`. A `<A>` va solo lo
   que el encargo nombra y una salida de más de 30 líneas como
   `<A>/50_<fase>_<qué>.txt`, sin nombres de establecimientos ni RBD.
1. FASE 0: crear el log con la herramienta de escritura; la sonda de entorno
   del kit con su salida a `<A>/50_0_entorno.txt`; `<IDX> --validar=` y
   `<IDX> --resumen=` sobre el log de `<EXP2>` (solo `dato:`, para ejercer el
   permiso); las pruebas de su paso 2; el `git add` y el commit
   `docs(encargo): simbologia_2014` de su paso 4.
2. T1 y T2: `git apply <A>/50_T<n>_parche.txt` (una vez, después de su
   `--check`); sus pruebas; el `git add` y el commit de §5.
3. FASE R: las pruebas y comandos de §6, sin commit. FASE L: `<IDX>` con
   `--validar` (más un reintento), una vez con `--escribir` y una vez con
   `--resumen`; `medir.R --revisar` sobre el log; el commit
   `docs(log): simbologia_2014`.

Nada más. En particular, y con su razón: ningún `fetch`, `pull` ni `push`
(la publicación es del titular); ninguna escritura en `docs/` (la copia la
hace el titular después de su revisión visual), en `20_insumos/` (los insumos
no cambian en este encargo) ni en `herramientas_dev` (el kit tiene su propia
sesión); ningún `rm` ni `git rm` (no hay nada que retirar); ningún
`git add -f` (todo lo que se versiona está fuera de las reglas de
`.gitignore`); ningún `--force`, `--no-verify`, `revert`, `reset`,
`restore`, `checkout --`, `stash` (salvo `git stash list`) ni
`commit --amend` (no hay reversión autorizada); ningún `git apply` sin su
`--check` antes ni con `--reject`, `--3way`, `--index` o `--unsafe-paths`
(el parche aplica entero sobre el árbol o no aplica); ningún heredoc ni
`sed -i` sobre el log o sobre archivos del repo (rompen el pre-registro y la
trazabilidad de los cambios); ningún `git config` que escriba (la
configuración es de la estación); ni la memoria de la herramienta (el
encargo corre en contexto limpio).

### 0.3 Contrato de arranque (`<PROT>` §2.1 punto 8)

- **Lecturas previas:** antes de la primera llamada que escribe se admite
  leer este encargo con la herramienta de lectura (no se lista), `CLAUDE.md`,
  los archivos de los ALCANCE, los archivos de `<A>` y comandos de solo
  lectura sobre el repo, **una llamada por lectura** y sin agrupar `ls` con la
  lectura del encargo (EP-01 de `<EXP2>` y de su antecedente). `<PROT>` se lee
  después de la llamada de rutas. Las lecturas se listan después del testigo
  en `<TMP>/simce_s37c_lecturas.txt` y van como `dato:` a FASE 0, donde FASE R
  las juzga ADVIERTE.
- **Llamadas:** se nombran por lo que hacen. **Directorio:** la llamada del
  testigo comprueba la raíz; la siguiente, en otra respuesta, imprime a la
  terminal, nunca al log, `cygpath -w` de la raíz, de `<TMP>` y de
  `$HERRAMIENTAS_DEV_PATH`.
- **Pre-registro antes del log:** `mktemp`, testigo y rutas van como `dato:` con
  `(escrito después: paso 0)`. **Con el log abierto:** la regla de la tanda
  aparte de §0 PRE-REGISTRO, también para los commits.
- **Testigo:** la primera llamada a la shell es la de `mktemp` que pide el
  mensaje de lanzamiento (§4 paso 0), que crea un archivo vacío en `<TMP>`;
  la segunda, en otra respuesta, escribe `<TMP>/simce_s37c_testigo.txt`;
  luego lectura, edición y escritura con las herramientas sobre el testigo y
  `<TMP>/simce_s37c_lecturas.txt`.
- **Memoria y búsquedas:** sin leer ni escribir la memoria; búsquedas con
  `git grep` o `command grep` sobre rutas versionadas.
- **Aprobaciones:** los diálogos aprobados no son observables
  (`intervenciones_humanas` registra solo denegaciones y mensajes del
  titular; sin ninguno, `intervenciones_humanas: 0`).

### 0.4 Conducta del modelo (`<PROT>` §2.14)

(a)

```text
# Finishing work
Please avoid stopping while you still owe work the user asked for. Be persistent and do not stop unless needed.

While status notes are welcome, as is clarifying with the user on open decisions, carry on with work that does not depend on the user's answer without unnecessary stops.

If you notice yourself inviting the user to redirect you or offering to wait, instead proceed on the next part of the task. You may meet ordinary obstacles like errors, timeouts, locked files, empty results or failing tools. Diagnose them first, and when they are not real blockers, work through them with the access you have (wait and retry, fix the request, use another tool or source) rather than stopping unnecessarily.

If someone clearly decided something is a hard blocker, such as a file marked not to be touched, access that was intentionally withheld, or a safety guardrail, leave it alone, say plainly what you found, and look for another safe way to finish the task. Stopping before the task is complete is very rarely merited, as in when the task can't move forward without user input, or where the blocker is deliberate and should not be worked past. This does not override the need for confirmation on risky or destructive actions.
```

(b) **Pasos que no requieren aprobación:** los de §0.2 puntos 0 a 3. Se
pueden reintentar una vez, por causa transitoria: un lock de git, el arranque
de Chrome de una batería, un `Rscript` cortado por tiempo. Un `git apply`
rechazado no es causa transitoria: congela su tarea. Cada prohibición de §0.2
lleva su razón en la misma regla.

(c) El log registra comandos, salidas y decisiones con su alternativa
descartada; no se pide escribir el razonamiento.

(d) **Propiedad del código:** el código es del titular y los cambios son
los de los parches, sin agregados. Lo que se encuentre fuera del ALCANCE va
como duda, no como reescritura.

(e) **Bloqueos deliberados:** la regla de detención, los 🔒, la lista cerrada
de §0.2, una denegación de permisos, el rechazo de un gancho,
`POLITICA_PROYECTO.md` §6, el contrato de arranque, los topes de §0 y un
rechazo del clasificador de seguridad. Ante ellos, la otra vía segura es
congelar la tarea y seguir con la siguiente independiente (FASE R y FASE L);
nunca otra herramienta, otra forma del comando ni otra fuente.

## 1. Estado de partida (premisas marcadas)

- `HEAD` y `origin/main` en `bd83b49`, rama `main`; árbol limpio (fuente: `git log --oneline -1` y `git status --short` con `GIT_OPTIONAL_LOCKS=0`, por el puente de solo lectura, sesión redactora, 2026-12-18). Se mide en H1 y en el árbol.
- Los cinco archivos que cambian los parches están en la estación con estos md5, en el orden de `<BASE>`: `40e250a046b855abe98eead84664482b d59e4e3ed75d00968b9e905c54eb66bc 83e2c211761edeaa8bd03b1bf490b5bd d9fad76fdee5e222951f5bd6f0a4e2a0 679b0d6e4805cf22bbe6db4e6cb283cb`, los mismos de las copias sobre las que se hicieron los parches (fuente: `md5sum` por el puente y sobre las copias, sesión redactora). Se mide en `<BASE f0>`.
- **Los parches:** la sesión redactora hizo las ediciones sobre esas copias, en un repositorio de prueba, y sacó los parches con `git diff`; `git apply --check` de los dos sobre otra copia de la base pasa (fuente: sesión redactora). Después del `git apply`, los md5 en el orden de `<BASE>` son `70ce426117cc97684efc1f3b61f6927c c8e97be7b96aa983cf71ba47b6243b85 6fd5940b9bed2572858b3057d2197ba5 ddd2b1f88c4461120fdfa89bebc4dcbb` y, tras T2, `a4efdbe89fe184ab0035c8071130e3aa` para `README.md`; el `git diff --numstat` es `10 1 31_leer_normalizar`, `33 15 33_motor_template`, `94 2 33_verificar_motor`, `8 3 36_verificar_trayectorias` (T1) y `6 2 README` (T2); `git apply --check --reverse` de los dos pasa después de aplicarlos (fuente: `md5sum` y `git diff --numstat` en el repositorio de prueba, sesión redactora). Las líneas nuevas de los parches no traen rutas absolutas, `setwd(`, NBSP ni raya larga, y los tres `.R` editados pasan `parse()` (fuente: `grep` y `Rscript` sobre los archivos editados, sesión redactora).
- **Qué cambia T1** (parche `50_T1_parche.txt`, que se lee completo antes de aplicarlo): en `31_leer_normalizar.R`, `extraer_prueba()` usa `marca_eda_<prueba><nivel>_rbd` si la base la trae (D37-7), con su comentario y el de la cabecera. En `33_motor_template.html`, `SimceData` expone `ANIOS_PROSPECTIVOS`, `rotuloTraspasoProspectivo()` y `textoComunas()`; la nota de la tabla usa el rótulo y «administran o administrarán desde su traspaso», y no se dibuja si el catálogo no trae SLEP por traspasar; la nota metodológica «SLEP» dice «que administran o administrarán desde su traspaso»; los textos que cuentan las comunas de un SLEP o de un grupo usan `textoComunas()` (la ficha del territorio, el selector de SLEP, la cabecera del supergrid, `metaTerritorio()`, que usan el chip del panorama y el SVG exportado, y la cabecera de la exportación del supergrid); la nota metodológica «Resultados con simbología adicional» suma una oración sobre 2014 (D37-8). En `33_verificar_motor.R`, la prueba M13 lee la nota a 1280 px, las etiquetas del selector de SLEP en el modal y, tras agregar el primer SLEP de una comuna, su cabecera en el supergrid, con su control plantado (un año de más en el rótulo y «1 comunas» en una etiqueta y en la cabecera). En `36_verificar_trayectorias.R`, `ESPERADO_FILAS_SIMB` pasa de 2.008 a 1.699 y se ajustan dos comentarios (fuente: lectura del parche, sesión redactora).
- **Simulación completa** (fuente: sesión redactora, en un contenedor con `V8`, `chromote` y Chrome 158, con `nanoparquet` en lugar de `arrow` y un mapa de comunas construido desde `simce_rbd.parquet` de la estación en lugar de `directorio_oficial_ee.csv`, que no sale de la estación): con la base, el build reproduce la vista de la estación byte a byte (`e9233256baa6de8b0d0dab95d9ddaf3f`) y las dos baterías pasan, 12 de 12 y 36 de 36. Con T1: `simce_rbd` mantiene sus 185.378 filas y cambia solo `marca` (5.447 filas), `simbologia` (309) y `cod_simbologia` (309), todas de 2014 (`50_sonda_rbd_simb.R`); las filas con simbología pasan de 2.008 a 1.699, y en 2014 de 309 a 0; en el motor cambian solo los siete bloques de simbología (`n_diferencias 7`, `filas_simbologia 2008 1699`, `solo_simbologia TRUE`, `50_sonda_motor_simb.R`); la vista tiene md5 `f8f031324e04e888f4d56c3787b37c10` y su nota cuenta 490 resultados con simbología adicional en vez de 610; `<TEXTOS>` da `motor 2 1 9 0 5 vista 0 1` (`motor 0 0 0 1 12 vista 1 0` con la base); `<TAGREG>` da `rc 0` y `OK: 9/9 casos de .tests_agregar_ponderado() pasaron.`; la batería del motor da 13 de 13, y M13 nombra como SLEP de una comuna a Hanga Roa y Santiago Centro y lee «SLEP · 1 comuna» en la cabecera del supergrid; la de la vista da 36 de 36; los controles plantados de las sondas dan los literales de §6 paso 6. Del motor no hay md5 de referencia: el mapa de comunas de la simulación difiere del directorio en 28 filas de 2015 y 2017, así que su `datos` difiere del de la estación en 2 filas; por eso `<MOTOR>` compara contra la copia de FASE 0 y no contra un md5.
- `<MD5S>`: con T1 cambian `simce_rbd.parquet` y `simce_comunal.parquet`; los otros cuatro quedan iguales (fuente: la misma simulación). La re-derivación de FASE R da `eda 2 pun 2` sobre la base de 4° básico de 2014, y su `tools::md5sum` coincide con las columnas 1 y 6 de `<MD5S>` (fuente: los comandos de §6 paso 2 en la simulación).
- Recuento independiente con `50_sonda_marcas.R` sobre las 18 bases (fuente: la sonda corrida por la sesión redactora sobre copias de las bases): `archivos 18`, `filas 185378`, `con_resultado 142353`, `simb_antigua 2008`, `simb_nueva 1699`, `simb_antigua_2014 309`, `simb_nueva_2014 0`. Con `plantar`, `simb_nueva 1700`.
- La vista publicada y la escrita tienen md5 `e9233256baa6de8b0d0dab95d9ddaf3f` (fuente: evaluación de `<EXP2>` y `sha256` del sitio publicado, sesión redactora). Se mide en `<TRAY f0>`.
- Ni el expediente ni `<DEC>` calzan una regla de `.gitignore` (fuente: `git check-ignore -v` por el puente, sesión redactora, antes de depositar).

## 2. Decisiones

| Id | Decisión | Fuente |
|---|---|---|
| D37-7 | La marca de simbología adicional es la del resultado por estándar: `marca_eda_<prueba><nivel>_rbd` si la base la trae (solo 2014), si no `marca_<prueba><nivel>_rbd` | titular, 2026-12-17, opción (c) |
| D37-8 | La nota de la tabla nombra los años de traspaso de los SLEP posteriores al último dato y dice «administran o administrarán»; «1 comuna» en singular; la nota metodológica explica la marca de 2014 | titular, 2026-12-17 (ruta A aprobada, E1) |

**Trazabilidad** (decisiones de la sesión redactora, instrucciones vigentes
del traspaso v36 §12 y 🔒 aplicables):

| Origen | Dónde se aplica |
|---|---|
| D37-7 | T1 (`31_leer_normalizar.R`; `ESPERADO_FILAS_SIMB` en la vista); T2 (`README.md`, `<DEC>`); 🔒1 (`<RBD>`, `<MOTOR>`) |
| D37-8 | T1 (plantilla del motor y M13); T2 (`<DEC>`); `<TEXTOS>`; §8 (revisión visual de la nota de la tabla, la nota «SLEP», la ficha del territorio, el selector y la cabecera del supergrid) |
| v36 §12 🔒 D36-1 (toda fila con niveles válidos entra al cálculo) | se mantiene: `<RBD>` exige `otras 0` (ningún porcentaje, conteo ni llave cambia) y `con_resultado` de `<MARCAS>` sigue en 142.353 |
| v36 §12 🔒 D36-13 (modal de simbología) | el modal lista las filas con la marca nueva; `<VMOTOR>` (sus pruebas del modal) y `<MOTOR>` |
| v36 §12 🔒 mapa de hashes (D36-11) | no aplica: el encargo no reescribe registros |
| v36 §12 ✅ A36-1 (texto de la interfaz como cadena de JavaScript) | `<TEXTOS>` busca los textos nuevos en los HTML escritos como cadena de JavaScript; M13 los lee armados en Chrome |
| v36 §12 ✅ A36-3 (`git check-ignore` antes de escribir desde el puente) | sesión redactora: corrido sobre el expediente y `<DEC>` antes de depositarlos |
| Instrucción del titular del 2026-12-16 (el lanzamiento no nombra estación ni carpeta; reemplaza A36-5) | mensaje de lanzamiento; la estación y la carpeta siguen en §0 ENTORNO |
| v36 §12 ⚠️ PowerShell para el titular; sin git que escriba desde el puente; `GIT_OPTIONAL_LOCKS=0`; sin purga (D36-12) | sesión redactora (el puente solo leyó); el encargo no da comandos al titular (§8 no los lleva) |
| v35 §12 🔒 años sin rangos a mano (D35-19) | el rótulo toma los años de `SLEPS` y `ANIO_DATOS_MAX`; el parche no escribe años en la plantilla |
| v35 §12 🔒 familia `gobCL-sitio`; `suitedoc` fuera de `renv.lock` | no aplica: el encargo no toca la tipografía ni `renv.lock` |
| EP-01 a EP-06 de `<EXP2>` | §0 PRE-REGISTRO (apertura de sección), §0.3 (lecturas y testigo) |
| Regla canónica del titular (2026-12-18): todo porcentaje con su signo y sin espacio antes («24,5%») | los textos nuevos de T1 no llevan porcentajes; el comentario «94 %» de la vista queda en §9 |

## 3. Invariantes (🔒)

| 🔒 | Qué y por qué | Comando | Esperado |
|---|---|---|---|
| 1 | Cambian solo las cifras de simbología: ninguna fila, porcentaje ni llave del intermedio, y en el motor solo los bloques de simbología | `<RBD r>`; `<MOTOR r>`; `<MD5S r>` | con el parche de T1 en el árbol (T1 commiteada, o congelada después de su `git apply`): `<RBD r>` igual al literal de `<RBD T1>` de §5, `<MOTOR r>` igual al de `<MOTOR T1>`, las columnas 1 y 2 de `<MD5S r>` distintas de las de `<MD5S f0>` y las 3 a 6 iguales; sin el parche (T1 congelada antes del `git apply` o con el `git apply` rechazado): los tres iguales a FASE 0 |
| 2 | Sin atribución: regla del titular (SETTINGS §1.2.6) | `<ATRIB>` | `0 0` |
| 3 | Solo cambian los archivos de T1 y T2, `<DEC>`, el expediente y el índice | `bash -c 'git -c core.quotePath=false diff --no-renames --name-status bd83b49 HEAD \| tr "\t" " " \| command grep -v " 50_documentacion/encargos/" \| LC_ALL=C sort \| paste -sd "#" -'` | completo: `A 50_documentacion/activa/decisiones/20261217_decision_simbologia_2014.md#M 30_procesamiento/31_leer_normalizar.R#M 30_procesamiento/33_motor_template.html#M 30_procesamiento/33_verificar_motor.R#M 30_procesamiento/36_verificar_trayectorias.R#M README.md`; con T2 sin commit, las 4 rutas `M` de T1; con T1 sin commit o tras la detención 1, vacío |
| 4 | Nada de publicación ni de datos: `docs/` y `20_insumos/` intactos | `bash -c 'git diff --name-only bd83b49 HEAD -- docs 20_insumos \| wc -l \| tr -d " "; git status --porcelain -- docs 20_insumos \| wc -l \| tr -d " "'` | `0` y `0` |

**Nota:** los comandos de esta tabla llevan `\|` por la tabla; al
transcribirlos, `\|` es `|`. Las copias `simce_s37c_motor_f0.html` y
`simce_s37c_rbd_f0.parquet` las deja FASE 0 paso 2, antes de `<MOTOR f0>` y
`<RBD f0>`.

## 4. FASE 0

0. **`mktemp`** (la primera llamada a la shell):
   `bash -c 'mktemp "${TMPDIR:-${TEMP:?}}/simce_s37c_inicio_XXXXXX" > /dev/null && echo mktemp_ok'`
   → `dato:` (esperado `mktemp_ok`: `<TMP>` existe y se puede escribir; si no,
   la sesión termina con el reporte, sin log). **Testigo** (en la respuesta
   siguiente):
   `bash -c 'test "$(pwd -P)" = "$(cd "$(git rev-parse --show-toplevel)" && pwd -P)" && test -f 00_build.R && printf "testigo s37c\n" > "${TMPDIR:-${TEMP:?}}/simce_s37c_testigo.txt" && echo raiz_ok'`
   → `dato:` (esperado `raiz_ok`). **Rutas** (a la terminal, en la respuesta
   siguiente):
   `bash -c 'cygpath -w "$(pwd)"; cygpath -w "${TMPDIR:-${TEMP:?}}"; cygpath -w "${HERRAMIENTAS_DEV_PATH:-sin_kit}"'`.
   Lectura, edición (`testigo s37c` → `testigo s37c editado`) y escritura
   (`<TMP>/simce_s37c_lecturas.txt`).
1. Crea `<EXP>/50_log.md` con la herramienta de escritura: la ficha de
   `<PROT>` §4.4, el título `# Log · simbologia_2014`, el encabezado de
   `<PROT>` §4 (con la línea `- **Grafo:** T1 → T2.`), el slot `## J. Juicio`
   con `(lo rellena FASE L)`, `## Registro por fase` y
   `### FASE 0: log, punto de retorno y línea base`, cuya primera línea es
   `dato: inicio <marca>` (la salida de
   `bash -c 'TZ=America/Santiago date -Iseconds'`, sola). La ficha nace con
   `expediente: 50_documentacion/encargos/202612/20261218_simbologia_2014`,
   `repo: slep_simce_adecuado`, `protocolo: "v1.16"`, `origen: ninguno`,
   `inicio: <la misma marca>` y lo demás `null` hasta que se mide; `push: "no"`
   lo escribe FASE L.
2. Mide, **en este orden**, cada comando con su `esperado:` escrito antes, en
   otra tanda:
   - **H1** (los seis comandos en `<TMP>/simce_s37c_h1.sh`, una salida por
     línea): `basename "$(git remote get-url origin)" .git`;
     `git rev-parse --short HEAD`; `git rev-parse --short origin/main`;
     `git symbolic-ref --short HEAD`; `git stash list | wc -l | tr -d " "`;
     `git diff --cached --name-only | wc -l | tr -d " "`; esperado, en ese
     orden, `slep_simce_adecuado`, `bd83b49`, `bd83b49`, `main`, `0` y `0`.
   - **Árbol** (antes de la sonda de entorno, que crea `50_0_entorno.txt`):
     `bash -c 'git -c core.quotePath=false status --porcelain --untracked-files=all | LC_ALL=C sort'`,
     esperado exactamente:
     ```text
     ?? 50_documentacion/activa/decisiones/20261217_decision_simbologia_2014.md
     ?? 50_documentacion/encargos/202612/20261218_simbologia_2014/50_encargo.md
     ?? 50_documentacion/encargos/202612/20261218_simbologia_2014/50_log.md
     ?? 50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/50_0_entorno_esperado.txt
     ?? 50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/50_T1_parche.txt
     ?? 50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/50_T2_parche.txt
     ?? 50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/50_sonda_marcas.R
     ?? 50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/50_sonda_motor_simb.R
     ?? 50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/50_sonda_rbd_simb.R
     ```
   - **H3** (las dos líneas en `<TMP>/simce_s37c_h3.sh`; la primera, entre
     paréntesis, para que el `cd` no pase a la segunda):
     `(cd 50_documentacion/encargos/202612/20261218_simbologia_2014/anexos && md5sum 50_0_entorno_esperado.txt 50_T1_parche.txt 50_T2_parche.txt 50_sonda_marcas.R 50_sonda_motor_simb.R 50_sonda_rbd_simb.R | cut -c1-32 | paste -sd " " -)`
     y `md5sum 50_documentacion/activa/decisiones/20261217_decision_simbologia_2014.md | cut -c1-32`;
     esperado, las dos líneas de §10.
   - **H2:**
     `bash -c 'command -v Rscript >/dev/null && test -n "${HERRAMIENTAS_DEV_PATH:-}" && test -f "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/98_indexar_encargos.R"; echo $?'`
     esperado `0` (distinto va como `- duda:`, no detiene).
   - **`<BASE f0>`:** esperado la línea de md5 de la segunda premisa de §1.
   - **Parches:**
     `bash -c 'git apply --check 50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/50_T1_parche.txt; echo "rc $?"; git apply --check 50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/50_T2_parche.txt; echo "rc $?"'`
     esperado `rc 0` y `rc 0`.
   - **Entorno:**
     `bash -c 'Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/sonda_entorno.R" --variables=HERRAMIENTAS_DEV_PATH,CLAUDE_CODE_EFFORT_LEVEL,CLAUDE_CODE_SUBAGENT_MODEL --esperado=50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/50_0_entorno_esperado.txt > 50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/50_0_entorno.txt 2>&1; echo "rc $?"; tail -n 1 50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/50_0_entorno.txt | tr -d "\r"'`
     esperado `rc 0` y `comparadas: 8 | difieren: 0`; los valores medidos de
     `claude` y de `var.CLAUDE_CODE_SUBAGENT_MODEL` en ese archivo van como
     `dato:`.
   - **Indexador:**
     `bash -c 'Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/98_indexar_encargos.R" --repo=. --validar=50_documentacion/encargos/202612/20261216_olas_directorio/50_log.md > /dev/null 2>&1; echo "rc $?"'`
     y
     `bash -c 'Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/98_indexar_encargos.R" --repo=. --resumen=50_documentacion/encargos/202612/20261216_olas_directorio/50_log.md > /dev/null 2>&1; echo "rc $?"'`
     como `dato:` (solo ejercen el permiso).
   - **Línea base:** `<MD5S pre>` como `dato:`; `<BUILD f0>` esperado `rc 0`;
     `<TAGREG f0>` esperado `rc 0` y
     `OK: 9/9 casos de .tests_agregar_ponderado() pasaron.`; `<MD5S f0>` como
     `dato:` (es la línea base de 🔒1; distinto de `<MD5S pre>` va además como
     `- duda:`); `<TRAY f0>` hipótesis `e9233256baa6de8b0d0dab95d9ddaf3f`
     (distinto va como `- duda:`, no detiene); primero
     `bash -c 'cp 40_salidas/motor_comparacion.html "${TMPDIR:-${TEMP:?}}/simce_s37c_motor_f0.html" && cp 40_salidas/intermedios/simce_rbd.parquet "${TMPDIR:-${TEMP:?}}/simce_s37c_rbd_f0.parquet" && echo ok'`
     esperado `ok`, y después `<MOTOR f0>` esperado
     `n_diferencias 0|filas_simbologia 2008 2008|solo_simbologia FALSE` y
     `<RBD f0>` esperado
     `rbd_simb: filas 185378 185378 sin_par 0 marca 0 simbologia 0 cod_simbologia 0 otras 0 anios ninguno`;
     `<SIMB f0>` esperado `simb 2008 simb2014 309`; `<MARCAS>` esperado
     `archivos 18|con_resultado 142353|simb_antigua 2008|simb_nueva 1699|simb_antigua_2014 309|simb_nueva_2014 0`;
     `<TEXTOS f0>` esperado `motor 0 0 0 vista 1 0`; `<VMOTOR f0>` esperado
     `rc 0` y `Resultado: 12 pruebas, 12 pasan, 0 fallan` (seguido de la
     duración, que no se compara); `<VTRAY f0>` esperado `rc 0` y
     `Resultado: 36 pruebas, 36 pasan, 0 fallan`.
3. `<MD5 <EXP>/50_encargo.md>` → `encargo_md5`; el anexo de auditoría a la
   clave `auditoria_redaccion`.
4. Con su `esperado:` antes: `git add --` del encargo y de los siete archivos
   de `<A>` (`50_0_entorno.txt`, `50_0_entorno_esperado.txt`,
   `50_T1_parche.txt`, `50_T2_parche.txt`, `50_sonda_marcas.R`,
   `50_sonda_motor_simb.R` y `50_sonda_rbd_simb.R`); `<STAGED>` esperado, una
   por línea:
   ```text
   A 50_documentacion/encargos/202612/20261218_simbologia_2014/50_encargo.md
   A 50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/50_0_entorno.txt
   A 50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/50_0_entorno_esperado.txt
   A 50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/50_T1_parche.txt
   A 50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/50_T2_parche.txt
   A 50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/50_sonda_marcas.R
   A 50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/50_sonda_motor_simb.R
   A 50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/50_sonda_rbd_simb.R
   ```
   `git commit -m "docs(encargo): simbologia_2014" -- <las 8 rutas>`;
   `hash_inicial`; `<ARBOL>` esperado `1` (`<DEC>`, que entra en T2).
5. Cierra la sección con `dato: fin <marca>`.

## 5. Tareas

### Forma común

Cada tarea escribe en el log su sección `### FASE Tn: <título>` (también una
tarea no ejecutada, con su `Estado:`), que abre con `dato: inicio <marca>` y
cierra con `dato: fin <marca>` (la salida de
`bash -c 'TZ=America/Santiago date -Iseconds'`, sola, sin texto después), con
sus `esperado:` antes de correr cada comando (los del commit incluidos). Su
paso 0 es
`bash -c 'git status --porcelain -- <archivos de su ALCANCE> | wc -l | tr -d " "'`
esperado `0` (en T2, con `<DEC>` incluida, `1`). Lee su parche completo con la
herramienta de lectura, corre `git apply --check` y `git apply`, mide
`<BASE>`, el `--numstat` y sus pruebas, mide `<PRECOMMIT>` (esperado el
literal de la tarea), comprueba `<MD5 <EXP>/50_encargo.md>` igual a
`encargo_md5`, hace el staging de sus rutas, `<STAGED>` igual al literal de la
tarea, el commit con rutas explícitas y `<ARBOL>` con el esperado de la tarea.
Cierra con la plantilla de sección de `<PROT>` §4.1.

### T1 · Marca de los estándares en 2014 y textos del motor para los SLEP por traspasar (D37-7, D37-8)

1. Lee `<A>/50_T1_parche.txt` completo.
2. `bash -c 'git apply --check 50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/50_T1_parche.txt; echo "rc $?"'`
   esperado `rc 0`; después
   `bash -c 'git apply 50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/50_T1_parche.txt; echo "rc $?"'`
   esperado `rc 0`.
3. `<BASE T1>` esperado
   `70ce426117cc97684efc1f3b61f6927c c8e97be7b96aa983cf71ba47b6243b85 6fd5940b9bed2572858b3057d2197ba5 ddd2b1f88c4461120fdfa89bebc4dcbb 679b0d6e4805cf22bbe6db4e6cb283cb`.
   Después `bash -c 'git diff --numstat | tr "\t" " " | paste -sd "#" -'`
   esperado
   `10 1 30_procesamiento/31_leer_normalizar.R#33 15 30_procesamiento/33_motor_template.html#94 2 30_procesamiento/33_verificar_motor.R#8 3 30_procesamiento/36_verificar_trayectorias.R`.
4. Pruebas, con su `esperado:` antes, en este orden:
   - `<BUILD T1>` `rc 0`.
   - `<SIMB T1>` esperado `simb 1699 simb2014 0`.
   - `<RBD T1>` esperado
     `rbd_simb: filas 185378 185378 sin_par 0 marca 5447 simbologia 309 cod_simbologia 309 otras 0 anios 2014`.
   - `<MOTOR T1>` esperado
     `n_diferencias 7|filas_simbologia 2008 1699|solo_simbologia TRUE`.
   - `<TEXTOS T1>` esperado `motor 2 1 9 0 5 vista 0 1`.
   - `<MD5S T1>`: las dos primeras columnas distintas de las de `<MD5S f0>` y
     las cuatro restantes iguales; `<TRAY T1>` distinto de `<TRAY f0>`, con
     hipótesis `f8f031324e04e888f4d56c3787b37c10` (§1; distinta de la
     hipótesis va como `- duda:`, no detiene).
   - `<VMOTOR T1>` esperado `rc 0` y
     `Resultado: 13 pruebas, 13 pasan, 0 fallan` (seguido de la duración,
     que no se compara).
   - `<VTRAY T1>` esperado `rc 0` y
     `Resultado: 36 pruebas, 36 pasan, 0 fallan`.
5. Staging y commit: `<PRECOMMIT>` esperado
   `30_procesamiento/31_leer_normalizar.R 30_procesamiento/33_motor_template.html 30_procesamiento/33_verificar_motor.R 30_procesamiento/36_verificar_trayectorias.R 50_documentacion/activa/decisiones/20261217_decision_simbologia_2014.md`;
   `git add --` de los cuatro archivos de T1; `<STAGED>` esperado, una por
   línea: `M 30_procesamiento/31_leer_normalizar.R`,
   `M 30_procesamiento/33_motor_template.html`,
   `M 30_procesamiento/33_verificar_motor.R` y
   `M 30_procesamiento/36_verificar_trayectorias.R`;
   `git commit -m "fix(simbologia): marca de estandares en 2014 y textos del motor para los SLEP por traspasar (D37-7, D37-8)" -- <los cuatro archivos>`;
   `<ARBOL>` esperado `1` (`<DEC>`).

### T2 · Decisión versionada y README al día (D37-7)

1. Lee `<A>/50_T2_parche.txt` completo.
2. `bash -c 'git apply --check 50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/50_T2_parche.txt; echo "rc $?"'`
   esperado `rc 0`; después
   `bash -c 'git apply 50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/50_T2_parche.txt; echo "rc $?"'`
   esperado `rc 0`.
3. `<BASE T2>` esperado
   `70ce426117cc97684efc1f3b61f6927c c8e97be7b96aa983cf71ba47b6243b85 6fd5940b9bed2572858b3057d2197ba5 ddd2b1f88c4461120fdfa89bebc4dcbb a4efdbe89fe184ab0035c8071130e3aa`.
   Después `bash -c 'git diff --numstat | tr "\t" " " | paste -sd "#" -'`
   esperado `6 2 README.md`.
4. Pruebas, con su `esperado:` antes: `<BUILD T2>` `rc 0`; `<MD5S T2>` igual
   a `<MD5S T1>`; `<TRAY T2>` igual a `<TRAY T1>`; `<TEXTOS T2>` igual a
   `<TEXTOS T1>`.
5. Staging y commit: `<PRECOMMIT>` esperado
   `50_documentacion/activa/decisiones/20261217_decision_simbologia_2014.md README.md`;
   `git add --` de esas dos rutas; `<STAGED>` esperado, una por línea:
   `A 50_documentacion/activa/decisiones/20261217_decision_simbologia_2014.md`
   y `M README.md`;
   `git commit -m "docs(simbologia): decision D37-7 y D37-8 y README al dia" -- <las dos rutas>`;
   `<ARBOL>` esperado `0`.

## 6. FASE R

La sección abre con `dato: inicio <marca>` y cierra con `dato: fin <marca>`.
Los diez pasos de `<PROT>` §2.7:

1. **Inventario** de afirmaciones auditables desde el log (cada verificación,
   cada cifra, cada 🔒, el alcance global), numerado `R-01`..., en
   `<A>/50_R_inventario.txt`, que se crea siempre; el log cita su ruta, su md5
   (`<MD5 50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/50_R_inventario.txt>`)
   y sus líneas
   (`bash -c 'wc -l < 50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/50_R_inventario.txt | tr -d " "'`),
   en dos llamadas, y si no pasa de 30 líneas, además lo copia.
2. **Regresión y re-derivación.** Primero la regresión completa: `<BUILD r>`,
   `<TAGREG r>`, `<VMOTOR r>`, `<VTRAY r>`, `<MD5S r>`, `<TRAY r>`,
   `<MOTOR r>`, `<RBD r>`, `<SIMB r>`, `<MARCAS>` y `<TEXTOS r>`. Sus
   esperados siguen el árbol, no el commit: con el parche de T1 en el árbol
   (T1 commiteada, o congelada después de su `git apply`), los literales de
   T1 de §5, y en el segundo caso, además, una `- duda:` por la tarea
   congelada; con T1 congelada antes del `git apply` o con el `git apply`
   rechazado, los de FASE 0. `<VMOTOR r>` lleva la duración después del
   `Resultado:`, que no se compara. En todos los casos, `<MARCAS>` igual al
   de FASE 0. Después, la re-derivación con comandos distintos, cada uno con su
   esperado: las columnas de marca de una base de 2014, leídas sin el código del paso 31,
   `bash -c 'Rscript -e "f <- list.files(here::here(\"20_insumos\", \"simce\", \"4b\"), pattern = \"^simce4b2014_rbd_(final|preliminar)[.]xlsx$\", full.names = TRUE); stopifnot(length(f) == 1L); x <- readxl::read_excel(f); names(x) <- tolower(trimws(names(x))); cat(\"eda\", sum(names(x) %in% c(\"marca_eda_lect4b_rbd\", \"marca_eda_mate4b_rbd\")), \"pun\", sum(names(x) %in% c(\"marca_lect4b_rbd\", \"marca_mate4b_rbd\")), \"\n\")" 2>&1 | tr -d "\r" | command grep -E "^eda " | sed -E "s/ +$//"'`,
   esperado `eda 2 pun 2` (la base de 4° básico de 2014, que el comando busca
   por su nombre, trae las dos marcas por prueba; es la premisa de D37-7); los md5 de `simce_rbd.parquet` y `sleps_chile.parquet`
   con
   `bash -c 'Rscript -e "cat(unname(tools::md5sum(c(\"40_salidas/intermedios/simce_rbd.parquet\", \"40_salidas/intermedios/sleps_chile.parquet\"))), sep = \"\n\")" | tr -d "\r" | command grep -E "^[0-9a-f]{32}$" | cut -c1-12 | paste -sd " " -'`,
   esperado igual a la primera y la última columna de `<MD5S r>`; el estado de
   los parches con
   `bash -c 'git apply --check --reverse 50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/50_T1_parche.txt; echo "rc $?"; git apply --check --reverse 50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/50_T2_parche.txt; echo "rc $?"'`,
   esperado `rc 0` para cada parche aplicado (el árbol tiene el parche
   entero) y `rc 1` para cada parche no aplicado.
3. **Invariantes:** el comando de cada 🔒 (§3), PASA/FALLA con salida literal.
4. **Alcance global:** 🔒3;
   `bash -c 'git -c core.quotePath=false status --porcelain --no-renames --untracked-files=all | command grep -v -e "^?? 50_documentacion/encargos/202612/20261218_simbologia_2014/50_log.md$" -e "^?? 50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/" | wc -l | tr -d " "'`
   esperado `0` salvo el residuo declarado (T1 congelada después del
   `git apply`: sus cuatro archivos y `<DEC>`, `5`; T1 congelada antes,
   `<DEC>`, `1`; T2 congelada después del `git apply`: `README.md` y `<DEC>`,
   `2`; T2 congelada antes, `1`); md5 del encargo igual a `encargo_md5`, o
   BLOQUEA.
5. **Regresión completa:** la del paso 2 (no se repite).
6. **Control positivo**, cada uno con su esperado escrito antes:
   - `bash -c 'Rscript 50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/50_sonda_marcas.R plantar 2>&1 | tr -d "\r" | command grep -E "^simb_nueva " | sed -E "s/ +$//"'`
     esperado `simb_nueva 1700`.
   - `bash -c 'Rscript 50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/50_sonda_motor_simb.R "${TMPDIR:-${TEMP:?}}/simce_s37c_motor_f0.html" "${TMPDIR:-${TEMP:?}}/simce_s37c_motor_r.html" plantar 2>&1 | tr -d "\r" | command grep -E "^(n_diferencias|filas_simbologia|solo_simbologia) " | sed -E "s/ +$//" | paste -sd "|" -'`
     esperado, con el parche de T1 en el árbol,
     `n_diferencias 8|filas_simbologia 2008 1699|solo_simbologia FALSE`, y
     sin él, `n_diferencias 1|filas_simbologia 2008 2008|solo_simbologia FALSE`.
   - `bash -c 'Rscript 50_documentacion/encargos/202612/20261218_simbologia_2014/anexos/50_sonda_rbd_simb.R "${TMPDIR:-${TEMP:?}}/simce_s37c_rbd_f0.parquet" 40_salidas/intermedios/simce_rbd.parquet plantar 2>&1 | tr -d "\r" | command grep -E "^rbd_simb: " | sed -E "s/ +$//"'`
     esperado, con el parche de T1 en el árbol,
     `rbd_simb: filas 185378 185378 sin_par 0 marca 5447 simbologia 309 cod_simbologia 309 otras 1 anios 2014`,
     y sin él,
     `rbd_simb: filas 185378 185378 sin_par 0 marca 0 simbologia 0 cod_simbologia 0 otras 1 anios 2014`
     (la fila plantada es la primera con `nalu`, que es de 2014).
   Una auditoría que solo confirmó no auditó.
7. **Veredicto por hallazgo:** BLOQUEA (gobernanza, 🔒 en FALLA, alcance
   violado, datos alterados, historia divergente: no se repara, se registra
   con pregunta cerrada), REPARA (defecto propio dentro del ALCANCE),
   ADVIERTE (sin efecto sobre la meta). Sin hallazgos: «0 hallazgos» junto
   con el control positivo del paso 6.
8. **Ciclo de reparación:** ninguno (§0 Topes): todo REPARA queda como duda,
   con su pregunta cerrada para la sesión redactora.
9. **Prohibiciones** (`<PROT>` §2.7 paso 9): ajustar un criterio, una
   tolerancia o un valor esperado para que pase; ampliar un ALCANCE; tocar un
   🔒; borrar o editar evidencia ya escrita en el log; reparar un BLOQUEA;
   lanzar la reparación en un subagente (aquí no hay subagentes ni ciclo de
   reparación).
10. **Salida:** la tabla
    `id | afirmación | comando de re-derivación | esperado | obtenido | severidad | acción | commit | re-verificación`
    y el veredicto global (`APROBADO`, `APROBADO CON ADVERTENCIAS`,
    `OBSERVADO` o `BLOQUEADO`), que va al bloque J.

## 7. FASE L

FASE L no lleva sección `###`: su contenido es `## Cierre`. Pasos de
`<PROT>` §2.8, en orden:

1. `<ARBOL>`, esperado `0` salvo el residuo declarado (los casos de FASE R
   paso 4; detención 1, el de §0.1 regla 1). `## Cierre` se abre con este par
   `esperado:`/`obtenido:`, y el punto (13) se completa después de medir
   `fin` en el paso 3, con `(escrito después: FASE L)`.
2. `## Cierre`, con estos trece puntos de `<PROT>` §4.2, en este orden y con
   su número: (1) resumen de la sesión; (2) inventario de commits derivado de
   `git log <hash_inicial>..HEAD --oneline`, rotulado por fase; (3) tabla de
   auditoría de FASE R; (4) verificación de invariantes, con la forma de
   abajo; (5) decisiones del titular (D37-7 y D37-8); (6) estado de cifras
   críticas (`<MD5S>`, `<SIMB>`, `<RBD>`, `<MOTOR>` y `<TEXTOS>` antes y
   después); (7) una línea `- duda: ` por cada duda, con su pregunta cerrada,
   más los BLOQUEA y REPARA abiertos; (8) el registro único de errores, con el
   encabezado fijo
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
   estimación, la suma de las duraciones de las secciones y las
   compactaciones de contexto. Lo escrito después de medir lleva
   `(escrito después: FASE L)`. Las mediciones de los pasos 1, 5 y 6 van a
   `## Cierre` como pares `esperado:`/`obtenido:`; las del paso 7, como
   `dato:`; las del paso 8, solo al reporte. El punto 4 va con esta forma:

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
4. Ficha sin `null` (lo no medible, `no_medible`), `origen: ninguno`,
   `push: "no"`.
5. `bash -c 'Rscript --no-init-file "${HERRAMIENTAS_DEV_PATH:?}/encargos_autonomos/98_indexar_encargos.R" --repo=. --validar=50_documentacion/encargos/202612/20261218_simbologia_2014/50_log.md; echo "rc $?"'`
   esperado `rc 0` (un reintento). Si sigue en `rc 1`, da `rc 2`, falta el
   script o la variable: `ficha: no validada (<causa>)` en `## Cierre`, y se
   sigue.
6. `<PRIVACIDAD>`.
7. Forma del log, exento de pre-registro:
   `bash -c 'L=50_documentacion/encargos/202612/20261218_simbologia_2014/50_log.md; ls -l "$L" | cut -c1-10; wc -l < "$L"; head -1 "$L"; tail -c 1 "$L" | wc -l | tr -d " "; for p in "^### FASE" "^esperado:" "^- faltante: esperado de" "^obtenido:" "^## J"; do command grep -c "$p" "$L"; done | paste -sd " " -'`:
   `head -1` igual a `---`, salto de línea final `1`, `^### FASE` igual a 4
   (FASE 0, T1, T2, FASE R), `^## J` igual a 1 y paridad
   `esperado:` + faltantes = `obtenido:`. Después,
   `bash -c 'Rscript --no-init-file "${HERRAMIENTAS_DEV_PATH:?}/encargos_autonomos/medir.R" --revisar=50_documentacion/encargos/202612/20261218_simbologia_2014/50_log.md; echo "rc $?"'`
   como `dato:`.
8. `git add --` del log y de cada `<A>/50_*.txt` creado por el encargo que no
   esté versionado (`50_0_entorno.txt` ya entró en `docs(encargo)`, salvo tras
   la detención 1), por su nombre, nunca la carpeta ni un glob; `<IDX>
   --repo=. --escribir` y `git add --` del índice si cambió; `<STAGED>` igual a
   esa lista con `A` o `M`, más las rutas que una tarea congelada después de
   su `git add` dejó en el índice (el commit con rutas explícitas no las
   toma, y van como `- duda:`);
   `git commit -m "docs(log): simbologia_2014" -- <lista>`. `docs(log)` no
   toca `40_salidas/`.
9. Estado de cierre.

## 8. Reporte final

- Primera línea: `ls -l` y `wc -l <` del log y el hash de `docs(log)`.
  Segundo bloque: el bloque J. Después: los commits, las líneas `<SIMB r>`,
  `<RBD r>`, `<MOTOR r>` y `<TEXTOS r>`, 🔒2, 🔒3 y 🔒4 medidos otra vez
  después de `docs(log)` (🔒1 se cita de FASE R: `docs(log)` no toca
  `40_salidas/`), `<ARBOL>` medido después de `docs(log)` (esperado `0`, o
  el residuo declarado de FASE R paso 4; tras la detención 1, `1`: `<DEC>`) y
  lo que falló o sorprendió (si nada, decirlo).
- Si una tarea quedó congelada después de su `git apply`, el reporte lista
  sus archivos modificados sin commit y dice que restaurarlos es decisión del
  titular; el encargo no los restaura.
- Bloque 80/20, antes de la última línea: la salida estándar, literal, de
  `Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/98_indexar_encargos.R" --repo=. --resumen=50_documentacion/encargos/202612/20261218_simbologia_2014/50_log.md`,
  corrida después de `docs(log)`; si falla, `bloque 80/20: no derivado (<causa>)`.
- Para el titular, sin comandos: la revisión visual de
  `40_salidas/motor_comparacion.html`, a 1280 px y a 375 px: la nota de la
  tabla («Traspasos 2026 y 2027: … administran o administrarán desde su
  traspaso») y la nota metodológica «SLEP», que dice lo mismo; Hanga Roa con
  «1 comuna» en el selector de SLEP, en su ficha y en la cabecera del
  supergrid; 2014 sin ningún «‡» (el modal de simbología no tiene filas de
  2014; si ofrece ese año, dice «Ningún resultado con simbología
  adicional…»); la nota metodológica «Resultados con simbología adicional»,
  con su oración sobre 2014. Y de `40_salidas/trayectorias_traspasos.html`:
  la nota que cuenta 490 resultados con simbología adicional. Después, la copia de los dos a
  `docs/` y el push, que este encargo no hace.
- Última línea, literal:

  ```text
  → Sesión redactora: lee completo `50_documentacion/encargos/202612/20261218_simbologia_2014/50_log.md` (commit docs(log) <hash>, <N> líneas) antes de evaluar y escribe su evaluación en `50_documentacion/encargos/202612/20261218_simbologia_2014/50_evaluacion.md`. Este reporte es un resumen y no reemplaza al log.
  ```

## 9. Exclusiones

- La sección «Avances y alertas» del motor: es el encargo siguiente, sobre el
  estado que deja este.
- La ordenación del repositorio (retiro de `dim_slep_comunas.csv` y su fila en
  `50_datos_versionados_autorizados.md`) y la regeneración de la suite
  (Q-89; `documentar.R` L142, L158 y L176, que describen la marca con la regla
  anterior; fuente: lectura de `50_documentacion/suite/documentar.R` en la
  copia de la estación, sesión redactora): encargo E2 de la ruta aprobada.
- D36-14: encargo E3, después del contrato del frente A.
- El comentario de CSS «94 %» de `36_trayectorias_template.html` L297: lo
  corrige el encargo de «Avances y alertas» (fuente: `grep` por el puente,
  sesión redactora, 2026-12-18).
- Las demás bases con dos marcas: hoy solo 2014 las trae (fuente:
  `<MARCAS>` y §1); una base futura con `marca_eda` la usa sin cambio de
  código.
- El catálogo sin SLEP por traspasar: la nota de la tabla no se dibuja y M13
  da FALLA («el catálogo no trae SLEP prospectivos»), a propósito, para que
  la nota y la prueba se revisen. Hoy no ocurre (fuente: M13 en la
  simulación, §1).

## 10. Sondas y parches

Los archivos van depositados en `<A>`; el encargo los lee, los corre o los
aplica, no los escribe. Las sondas abren con la guarda de locale
(`source(here::here("10_utils", "10_locale.R"))`) y rechazan un argumento que
no sea `plantar` (`stopifnot`). Además, `50_sonda_marcas.R` se detiene si
falta `here` o `readxl`; `50_sonda_motor_simb.R`, si no encuentra exactamente
un bloque de datos en cada motor (el patrón de la batería); y
`50_sonda_rbd_simb.R`, si los dos archivos no tienen las mismas columnas o les
falta la llave. Líneas esperadas de H3:

```text
81b4deb1d12c0718cc29d6bdf328d3e0 d07b5d8774f790dc566b6ce8bd304a45 71d189302695d8732fc10af9c8c19c08 41c9fa7477dd05bb76e8081093658d2e 5b3a6f18a44996cf451a2e3c29130aef 027b5453311cd3923fe031a98051fbae
3b9e004111ad6fa2cb0da401c0ced152
```

| Archivo | Uso | md5 |
|---|---|---|
| `50_0_entorno_esperado.txt` | claves esperadas de la sonda de entorno (FASE 0) | `81b4deb1d12c0718cc29d6bdf328d3e0` |
| `50_T1_parche.txt` | T1: `git apply` | `d07b5d8774f790dc566b6ce8bd304a45` |
| `50_T2_parche.txt` | T2: `git apply` | `71d189302695d8732fc10af9c8c19c08` |
| `50_sonda_marcas.R` | `<MARCAS>`; con `plantar`, control de FASE R | `41c9fa7477dd05bb76e8081093658d2e` |
| `50_sonda_motor_simb.R` | `<MOTOR f>`; con `plantar`, control de FASE R | `5b3a6f18a44996cf451a2e3c29130aef` |
| `50_sonda_rbd_simb.R` | `<RBD f>`; con `plantar`, control de FASE R | `027b5453311cd3923fe031a98051fbae` |

Medición de la sesión redactora: las de §1, con `nanoparquet::read_parquet`,
porque el contenedor no tiene `arrow`. Las sondas y `<SIMB>` usan `arrow` si
está y si no `nanoparquet`; las comparaciones de `<RBD>` y `<SIMB>` son sobre
valores, no sobre bytes, así que no dependen del lector.

## Anexo de auditoría de redacción
- Nivel: 2 (puntaje 3: C1, C8; según puntaje)
- Rondas: 1 de 3 (ronda 1: conformidad y criterios, técnico, simulación; ronda 2: no corrió: sin BLOQUEA en la ronda 1)
- Capa 1: auditar_borrador premisas 0, cifras 0, bloques 0, bash 0, secretos 0, no_reejecutables 0; --anexo código 0; corrió sobre la versión que se entrega
- Decisiones de la sesión entregadas a los revisores: D37-7, D37-8
- Ronda 1: BLOQUEA 0, CORREGIR 13, MENOR 27 (suma de los tres revisores, con hallazgos repetidos entre ellos: conformidad 0/7/9, técnico 0/3/12, simulación 0/3/6)
- Abiertos: BLOQUEA 0, CORREGIR 0, MENOR 1
- MENOR abiertos: línea opcional `bases_con_eda` en `50_sonda_marcas.R` (conformidad): no se agrega, porque `<MARCAS>` ya fija `simb_nueva_2014 0` y la re-derivación de FASE R cuenta las columnas `marca_eda` de 2014
- Puntos de elección resueltos (niveles 2 y 3): 4: (1) el expediente toma la fecha del depósito (`20261218_simbologia_2014`) y `<DEC>` conserva la de la decisión (2026-12-17); (2) sin SLEP por traspasar, la nota de la tabla no se dibuja y M13 da FALLA a propósito (§9); (3) `<TEXTOS>` cuenta apariciones con `grep -o`, porque el motor transpilado junta varios textos en una línea; (4) los marcadores `<f>` y `<b>` dentro de los bloques, que sin sustituir fallan a la vista en bash
- Límite declarado: la simulación usó `nanoparquet` en lugar de `arrow`; un mapa de comunas construido desde `simce_rbd.parquet` de la estación en lugar de `directorio_oficial_ee.csv` (28 filas de 2015 y 2017 distintas, 2 en el `datos` del motor), por eso el motor no tiene md5 de referencia; los pasos 31 a 36 sobre los auxiliares copiados de la estación, sin el paso 30, que lee el directorio; Chrome 158 del contenedor en lugar del de la estación. Se mide en la estación con `<BUILD>`, `<MOTOR>` contra la copia de FASE 0 y las dos baterías
- Condición de la sesión: completa

| criterio | caso plantado | dispara | no dispara en falso |
|---|---|---|---|
| Marcas en las bases (`<MARCAS>`) | `50_sonda_marcas.R plantar`: `simb_nueva` + 1 | sí (`simb_nueva 1700`, sesión redactora) | sí (sin plantar, `1699`, igual a la simulación del paso 31) |
| 🔒1 motor (`<MOTOR>`) | `50_sonda_motor_simb.R ... plantar`: un año de traspaso + 1 | sí (`n_diferencias 8` con T1 y `1` sin T1, ambos `solo_simbologia FALSE`, sesión redactora); también contra un motor con otras diferencias (`n_diferencias 19`, `FALSE`) | sí (`n_diferencias 0` del motor consigo mismo; `TRUE` con el motor de T1) |
| 🔒1 intermedio (`<RBD>`) | `50_sonda_rbd_simb.R ... plantar`: el primer `nalu` no vacío + 1 | sí (`otras 1`, con y sin T1, sesión redactora); también contra una copia con 28 comunas distintas (`otras 28`) | sí (`otras 0` consigo mismo y con T1) |
| 🔒1 otros intermedios (`<MD5S>` columnas 3 a 6) | sin caso plantado: el md5 cambia con cualquier byte | sí | sí (iguales con T1 en la simulación) |
| 🔒2 `<ATRIB>` | un commit con `Co-Authored-By: Claude` en un repositorio de prueba | sí (`1 0`, en `<EXP2>`) | sí (`0 0` sobre los commits de `<EXP2>`) |
| 🔒3 alcance | un archivo agregado y uno modificado en un repositorio de prueba | sí (en `<EXP2>`) | sí |
| 🔒4 `docs/` y `20_insumos/` | un cambio sin commit en `docs/` | sí (en `<EXP2>`) | sí |
| Parches (`git apply --check`, `<BASE>`, `--numstat`) | el parche sobre una copia con un byte cambiado | sí (`--check` rechaza) | sí (aplica sobre la copia de la base y deja los md5 de §1) |
| Textos de la interfaz (`<TEXTOS>`, A36-1) | los HTML de la base, sin los textos nuevos | sí (`motor 0 0 0 1 12 vista 1 0`) | sí (`motor 2 1 9 0 5 vista 0 1` con T1, simulación) |
| `<SIMB>` | el intermedio de la base | sí (`simb 2008 simb2014 309`) | sí (`simb 1699 simb2014 0` con T1) |
| M13 de la batería | un año de más en el rótulo y «1 comunas» en una etiqueta del selector y en la cabecera del supergrid | sí (control interno de M13, simulación) | sí (PASA con T1, simulación: 13 de 13) |
| Argumentos de las sondas | un tercer argumento distinto de `plantar` | sí (`stopifnot` detiene las tres, sesión redactora) | sí (sin argumento y con `plantar` corren) |
| `<TRAY>` | la vista de T1 contra la de la base | sí (`f8f03132…` contra `e9233256…`, simulación) | sí (la simulación de la base repite `e9233256…`, el md5 de la estación) |
