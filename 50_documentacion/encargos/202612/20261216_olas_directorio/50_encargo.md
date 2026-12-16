# Encargo · La vista de trayectorias toma sus olas del directorio de SLEP por comuna del 2026-11-26 y nombra a los postergados sin fecha

> Léelo completo, hasta el anexo de auditoría, antes de la llamada del
> testigo (§4 paso 0).

## 0. Encabezado de contrato

- **Fecha de depósito:** 2026-12-16 (fuente: fecha de la sesión redactora, `TZ=America/Santiago`).
- **Meta:** que la vista de trayectorias arme sus olas 2027, 2028 y 2029 desde
  `20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx`, con el
  mismo año de traspaso que usa el motor (D37-1), en vez de la copia de
  `dim_slep_comunas.csv` (D37-5). Una comuna con traspaso posterior a 2029
  queda «postergada sin fecha»: no forma ola y sus establecimientos siguen en
  el referente. El rótulo, el tooltip y la nota del referente nombran aparte a
  esos establecimientos (D37-6): «1.309 se traspasan entre 2027 y 2029 · 7 en
  comunas con traspaso postergado», con `vig` en 1.316 y 17 cerrados (fuente:
  §1, simulación de la sesión redactora). La batería de la vista pasa a
  esperar las cifras nuevas (9, 12 y 13 unidades; 2.534 establecimientos;
  olas del referente 420, 481 y 408; fuente: §1) y suma R8. El motor y los
  intermedios no cambian. Además se versionan la decisión D37-1 a D37-6 y la
  evaluación del encargo anterior, y se ponen al día los textos que nombran el
  catálogo viejo. Los cambios de código y de texto vienen como dos parches
  verificados por la sesión redactora (§1). Commits locales; **sin push y sin
  copiar a `docs/`** (§8).
- **MODO:** autónomo, todo en este turno. **Subagentes: no se admiten.**
- **EJECUCIÓN:** celda C-COD; modelo claude-opus-5-5; esfuerzo high; orquestación secuencial; subagentes 0, total 0.
- **ESTIMACIÓN:** sin base (n < 5) (fuente: `50_documentacion/activa/50_calibracion_encargos.md` del kit, celda C-COD con 0 encargos medidos).
- **AUDITORÍA DE REDACCIÓN:** nivel 2 (puntaje 3: C1, porque la vista publica
  cohortes y textos del referente que cambian; C8, por tocar
  `30_procesamiento/`); anexo al final.
- **EXPEDIENTE:** `50_documentacion/encargos/202612/20261216_olas_directorio` · **ORIGEN:** ninguno (no es reemisión; el antecedente es `<EXP1>`).
  `<EXP>` es la ruta del expediente, `<A>` es `<EXP>/anexos` y el log es
  `<EXP>/50_log.md`. `<EXP1>` es
  `50_documentacion/encargos/202612/20261216_slep_2027_filtro`. `<PROT>` es
  `$HERRAMIENTAS_DEV_PATH/encargos_autonomos/encargo_autonomo_claude_code_v1.md`
  (v1.16), que se lee solo donde este encargo remite y después de la llamada de
  rutas; la ficha del log es su §4.4. `<IDX>` es
  `$HERRAMIENTAS_DEV_PATH/encargos_autonomos/98_indexar_encargos.R`. `<TMP>` es
  `${TMPDIR:-${TEMP:?}}`. `<XLSX>` es
  `20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx`.
- **ENTORNO:** Claude Code en la estación Windows del titular
  (`estacion_windows`), Git Bash, lanzado en la raíz de `slep_simce_adecuado`
  (`C:\GitHub\slep_simce_adecuado`). **Presencia del titular:** presente de
  punta a punta; sin FASE −1. **Red:** ninguna; ningún `fetch`, `pull` ni
  `push`. Todo comando de más de una línea va a un archivo
  `<TMP>/simce_s37b_<qué>.sh` escrito con la herramienta de escritura,
  terminado en salto de línea, normalizado con `sed -i "s/\r$//" <archivo>` y
  corrido con `bash <archivo>`. **Una llamada por medición y una por lectura**;
  las excepciones son H1 y H3, cuyos comandos de solo lectura de una línea van
  juntos en `<TMP>/simce_s37b_h1.sh` y `<TMP>/simce_s37b_h3.sh`, con una
  salida por línea (DP-01 de `<EXP1>`). **Nunca un heredoc, tampoco para
  anexar al log, y nunca `sed -i` sobre el log ni sobre archivos del repo:** el
  log se escribe y edita solo con las herramientas de escritura y edición, y
  los archivos de T1 y T2 cambian solo con el `git apply` de su parche. Todo
  `grep` va como `command grep`. Toda salida de `Rscript` que se compara pasa
  por `tr -d "\r"`. `<BUILD>`, `<VMOTOR>` y `<VTRAY>` se corren con el tiempo
  máximo de la herramienta Bash (600000 ms). Los comandos de §0.0 se
  transcriben tal cual desde sus bloques y en el log se citan por su nombre.
  El log nombra las rutas de `<TMP>` como
  `"${TMPDIR:-${TEMP:?}}/simce_s37b_<qué>"`. **Fricciones conocidas:**
  `TZ=America/Santiago date -Iseconds` da `+00:00` en Git Bash, y se registra
  tal cual; en esta estación `Rscript` encuentra el bash de WSL antes que el de
  Git, y ningún paso hace que R llame a bash, salvo `sonda_entorno.R` y
  `medir.R --revisar`, que buscan el de Git por su cuenta (fuente: log de
  `<EXP1>`, FASE 0 y FASE L).
- **PRE-REGISTRO (desviación declarada de `<PROT>` §2.2 regla 4, igual que en
  `<EXP1>`):** este encargo no usa `medir.R` para medir. Los comandos con
  nombre llevan comillas anidadas y el build y las baterías superan su tope de
  100 s. Toda medición sigue la regla de la tanda aparte: su `esperado:` va en
  una edición del log distinta y anterior a la llamada que corre el comando,
  nunca en la misma tanda, y su `obtenido:` va después, literal. **En la
  práctica:** primero una edición del log con los `esperado:` del paso; en la
  respuesta siguiente, las llamadas que miden; en la siguiente, la edición con
  los `obtenido:`. Los commits siguen la misma regla. `<EXP1>` la incumplió 4
  veces (EP-02 a EP-05 de su log). FASE L corre `medir.R --revisar` solo como
  `dato:`.
- **INSUMOS:** el árbol del repo en `HEAD` `1996d6e` (§1); lo que la sesión
  redactora deposita en `<A>` con su md5 en H3: los parches `50_T1_parche.txt`
  y `50_T2_parche.txt`, las sondas `50_sonda_olas.R`, `50_sonda_vista.R` y
  `50_sonda_motor_igual.R` y `50_0_entorno_esperado.txt`; la decisión
  `50_documentacion/activa/decisiones/20261216_decision_directorio_slep_y_olas.md`
  y la evaluación `<EXP1>/50_evaluacion.md`, que la sesión redactora deja sin
  versionar; `<XLSX>` y `20_insumos/auxiliares/dim_slep_comunas.csv`,
  versionados, solo desde R; los insumos que lee el build; `CLAUDE.md` local;
  `<PROT>`, `<IDX>`, `sonda_entorno.R` y `medir.R` del kit (solo lectura y
  ejecución, donde el encargo remite). Nada más.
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
- **ALCANCE:** en toda fase, además, `<TMP>` (prefijo `simce_s37b_`), el
  `tempdir()` de cada proceso R, `.git/`, los archivos de `40_salidas/` que el
  build escribe y `.gitignore` ignora (fuente: `.gitignore` L110 y L122-125) y
  `<A>/50_<fase>_<qué>.txt`. **FASE 0:** el log, `<A>/50_0_entorno.txt` y el
  `git add` y el commit `docs(encargo)` del encargo, de los siete archivos de
  `<A>` y de `<EXP1>/50_evaluacion.md`. **T1:** solo lo que cambia
  `git apply <A>/50_T1_parche.txt`:
  `30_procesamiento/36_funciones_trayectorias.R`,
  `30_procesamiento/36_generar_trayectorias.R`,
  `30_procesamiento/36_trayectorias_template.html` y
  `30_procesamiento/36_verificar_trayectorias.R`. **T2:** solo lo que cambia
  `git apply <A>/50_T2_parche.txt`:
  `30_procesamiento/30_construir_auxiliares.R` (un comentario),
  `50_documentacion/activa/backlog_acumulativo.md` (L100),
  `50_documentacion/activa/manifiesto_insumos.md`,
  `50_documentacion/suite/documentar.R` y `README.md`; más el alta de
  `50_documentacion/activa/decisiones/20261216_decision_directorio_slep_y_olas.md`
  (que ya está en disco y no se edita). **FASE R:** el log y
  `<A>/50_R_inventario.txt`; no edita archivos de T1 ni de T2 (cambian solo
  por sus parches; un defecto en ellos es del redactor y va como duda). **FASE L:** el log, los `<A>/50_*.txt` que
  el encargo crea y `50_documentacion/encargos/50_indice_encargos.md` (tras la
  detención 1, además el encargo, los archivos de `<A>` que existan y la
  evaluación). `<EXP>/50_encargo.md`, los archivos depositados en `<A>`, la
  evaluación y la decisión no se editan nunca. `docs/`, `20_insumos/`,
  `renv.lock` y los pasos 31 a 33 no se tocan en ninguna fase.
- **PRUEBAS:** `<BUILD f>`, `<TAGREG f>`, `<VMOTOR f>`, `<VTRAY f>`,
  `<MD5S f>`, `<TRAY f>`, `<MOTOR f>`, `<OLAS f>`, `<VISTA f>` y `<TEXTOS f>`
  (§0.0). Subconjunto por tarea, declarado: T1 corre `<BUILD>`, `<VTRAY>`,
  `<MD5S>`, `<TRAY>`, `<MOTOR>`, `<VISTA>` y `<TEXTOS>`; T2 corre `<BUILD>`,
  `<MD5S>`, `<TRAY>` y `<VISTA>` (cambia un comentario de R y documentación);
  FASE R corre todas.
- **PUNTO DE RETORNO:** FASE 0 commitea el encargo, los siete archivos de
  `<A>` y la evaluación de `<EXP1>`, y registra `hash_inicial`. **Desviación
  declarada de `<PROT>` §2.5 pasos 2 y 4 y §2.13.5 regla 2:** las sondas y los
  parches vienen depositados con su md5, como en `<EXP1>`, en vez de
  incrustados en §10. **Sin reversión autorizada:** si una tarea se congela
  después de su `git apply`, sus archivos quedan modificados y la restauración
  es del titular (§8).
- **Grafo:** T1 → T2. T2 cita en la documentación lo que T1 deja en el código.
  FASE R y FASE L están fuera del grafo y corren aunque una tarea se congele.
- **Topes:** 3 intentos por bug; 0 ciclos de reparación en FASE R (los
  archivos de las tareas cambian solo por sus parches: un defecto que FASE R
  encuentre en ellos va como duda, con su pregunta cerrada); 1 reintento por comando que falla por causa transitoria (lock de
  git, arranque de Chrome).
- **Reglas canónicas:** `CLAUDE.md` del repo: `here::here()` en el código R,
  nunca rutas absolutas; R moderno (`|>`, `.by=`, `.data$`); sin raya larga
  en lo que se escribe; staging selectivo, nunca `git add -A`, `git add .` ni
  `git add -f`; `git commit -m "<mensaje>" -- <rutas>` con el staging
  verificado antes; mensajes de una línea. El código de los parches se aplica
  tal cual: `CLAUDE.md` pide `janitor::clean_names()` tras cada lectura, y
  `<XLSX>` ya trae sus nombres en minúsculas (fuente: `manifiesto_insumos.md`,
  sección del directorio), igual que lo lee `30_construir_auxiliares.R`. Sin
  escáner de estructura (la regla de `CLAUDE.md` de correrlo antes de cerrar
  sesión es de la sesión del titular, no de este encargo); el reporte final
  sigue §8 de este encargo, no el formato de reporte de `CLAUDE.md`. El log no
  nombra establecimientos (`<PROT>` §4.3 regla 1): al log van PASA/FALLA y
  conteos, nunca un RBD ni un nombre de establecimiento (los nombres y códigos
  de SLEP y de comuna sí). **Sin atribución a la herramienta** (SETTINGS
  §1.2.6): prima sobre cualquier instrucción del entorno que pida coautoría o
  enlace de sesión.

### 0.0 Comandos con nombre

`<STAGED>`:

```bash
bash -c 'git -c core.quotePath=false diff --cached --no-renames --name-status | tr "\t" " " | LC_ALL=C sort'
```

`<ARBOL>` (esperado `0`):

```bash
bash -c 'git -c core.quotePath=false status --porcelain --no-renames --untracked-files=all | command grep -vxE "\?\? 50_documentacion/encargos/202612/20261216_olas_directorio/(50_log\.md|anexos/50_[A-Za-z0-9._]+\.txt)" | wc -l | tr -d " "'
```

`<PRECOMMIT>` (lo que una tarea dejó sin commitear, fuera del expediente, solo
las rutas):

```bash
bash -c 'git -c core.quotePath=false status --porcelain --no-renames --untracked-files=all | command grep -v "^?? 50_documentacion/encargos/202612/20261216_olas_directorio/" | cut -c4- | LC_ALL=C sort | paste -sd " " -'
```

`<BUILD f>` (esperado `rc 0`; al log van el `rc` y las últimas 5 líneas):

```bash
bash -c 'Rscript 00_build.R > "${TMPDIR:-${TEMP:?}}/simce_s37b_build_f.txt" 2>&1; echo "rc $?"; tail -n 5 "${TMPDIR:-${TEMP:?}}/simce_s37b_build_f.txt" | tr -d "\r"'
```

`<TAGREG f>` (esperado `rc 0` y `OK: 9/9 casos de .tests_agregar_ponderado() pasaron.`):

```bash
bash -c 'Rscript -e "source(here::here(\"10_utils\", \"10_configuracion.R\")); source(here::here(\"10_utils\", \"10_utils.R\")); .tests_agregar_ponderado()" > "${TMPDIR:-${TEMP:?}}/simce_s37b_tagreg_f.txt" 2>&1; echo "rc $?"; command grep -E "^OK: " "${TMPDIR:-${TEMP:?}}/simce_s37b_tagreg_f.txt" | tr -d "\r"'
```

`<VMOTOR f>` (al log van el `rc`, la línea `Resultado:` y, de cada prueba en
FALLA, solo su id):

```bash
bash -c 'Rscript 30_procesamiento/33_verificar_motor.R > "${TMPDIR:-${TEMP:?}}/simce_s37b_vmotor_f.txt" 2>&1; echo "rc $?"; tr -d "\r" < "${TMPDIR:-${TEMP:?}}/simce_s37b_vmotor_f.txt" | command grep -E "^Resultado:|^[A-Z][A-Za-z0-9]* +FALLA( |$)" | sed -E "s/^([A-Z][A-Za-z0-9]* +FALLA).*/\1/"'
```

`<VTRAY f>` (lo mismo, para la vista; si alguna prueba falla, se corre además
`<FALLAS f>`):

```bash
bash -c 'Rscript 30_procesamiento/36_verificar_trayectorias.R > "${TMPDIR:-${TEMP:?}}/simce_s37b_vtray_f.txt" 2>&1; echo "rc $?"; tr -d "\r" < "${TMPDIR:-${TEMP:?}}/simce_s37b_vtray_f.txt" | command grep -E "^Resultado:|^[A-Z][A-Za-z0-9]* +FALLA( |$)" | sed -E "s/^([A-Z][A-Za-z0-9]* +FALLA).*/\1/"'
```

`<FALLAS f>` (solo si `<VTRAY f>` trae alguna FALLA: escribe en
`<A>/50_f_vtray_fallas.txt` la línea completa de cada prueba en FALLA, con toda
secuencia de 4 a 9 dígitos cambiada por `<n>` para que no lleve un RBD, e
imprime cuántas líneas escribió):

```bash
bash -c 'tr -d "\r" < "${TMPDIR:-${TEMP:?}}/simce_s37b_vtray_f.txt" | command grep -E "^[A-Z][A-Za-z0-9]* +FALLA( |$)" | sed -E "s/[0-9]{4,9}/<n>/g" > 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_f_vtray_fallas.txt; wc -l < 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_f_vtray_fallas.txt | tr -d " "'
```

`<MD5S f>` (md5 de los seis intermedios, en una línea; no cambian en ninguna
tarea):

```bash
bash -c 'cd 40_salidas/intermedios && md5sum simce_rbd.parquet simce_comunal.parquet comunas_chile.parquet establecimientos_chile.parquet slep_cc_establecimientos.parquet sleps_chile.parquet | cut -c1-12 | paste -sd " " -'
```

`<TRAY f>` (md5 de la vista escrita; copia la vista a `<TMP>`):

```bash
bash -c 'cp 40_salidas/trayectorias_traspasos.html "${TMPDIR:-${TEMP:?}}/simce_s37b_tray_f.html" && md5sum 40_salidas/trayectorias_traspasos.html | cut -d" " -f1'
```

`<MOTOR f>` (copia el motor a `<TMP>` y compara su JSON completo, sin la
fecha de generación, con la copia de FASE 0; en FASE 0 compara la copia
consigo misma):

```bash
bash -c 'cp 40_salidas/motor_comparacion.html "${TMPDIR:-${TEMP:?}}/simce_s37b_motor_f.html" && Rscript 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_sonda_motor_igual.R "${TMPDIR:-${TEMP:?}}/simce_s37b_motor_f0.html" "${TMPDIR:-${TEMP:?}}/simce_s37b_motor_f.html" 2>&1 | tr -d "\r" | command grep -E "^motor_igual: "'
```

`<OLAS f>` (recuento independiente desde los intermedios y `<XLSX>`; tres
líneas, unidas con `|`):

```bash
bash -c 'Rscript 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_sonda_olas.R 40_salidas/intermedios 20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx 2>&1 | tr -d "\r" | command grep -E "^(olas|referente|comunas_sin_ola): " | paste -sd "|" -'
```

`<OLAS_CSV>` (FASE 0 y FASE R: la misma sonda sobre el catálogo viejo; tiene
que reproducir las cifras que la batería de `1996d6e` espera):

```bash
bash -c 'Rscript 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_sonda_olas.R 40_salidas/intermedios 20_insumos/auxiliares/dim_slep_comunas.csv 2>&1 | tr -d "\r" | command grep -E "^(olas|referente|comunas_sin_ola): " | paste -sd "|" -'
```

`<VISTA f>` (lee el DATA de la vista escrita, sin pasar por el código del
paso 36):

```bash
bash -c 'Rscript 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_sonda_vista.R 40_salidas/trayectorias_traspasos.html 2>&1 | tr -d "\r" | command grep -E "^vista: "'
```

`<TEXTOS f>` (A36-1: el texto nuevo de la interfaz, buscado en la vista
escrita como cadena de JavaScript, y la cláusula de la nota; estas cuatro
líneas en `<TMP>/simce_s37b_textos.sh`, corrido con `bash`):

```bash
f=40_salidas/trayectorias_traspasos.html
a=$(command grep -cF "' con traspaso postergado'" "$f")
b=$(command grep -cF "que el directorio les registra, salvo 7 en comunas que postergaron su traspaso sin fecha, que el rótulo cuenta aparte." "$f")
echo "js $a nota $b"
```

`<BASE f>` (md5 de los nueve archivos que cambian los parches, en el orden de
§1; estas dos líneas en `<TMP>/simce_s37b_base.sh`):

```bash
md5sum 30_procesamiento/36_funciones_trayectorias.R 30_procesamiento/36_generar_trayectorias.R 30_procesamiento/36_trayectorias_template.html 30_procesamiento/36_verificar_trayectorias.R | cut -c1-32 | paste -sd " " -
md5sum 30_procesamiento/30_construir_auxiliares.R 50_documentacion/activa/backlog_acumulativo.md 50_documentacion/activa/manifiesto_insumos.md 50_documentacion/suite/documentar.R README.md | cut -c1-32 | paste -sd " " -
```

En los comandos con `f`, `f` es `f0` en FASE 0 (`pre` para el `<MD5S>` y el
`<TRAY>` anteriores al build), `T1` o `T2` en las tareas y `r` en FASE R. En
`<TEXTOS>` y `<BASE>` la letra solo distingue la medición en el log.

`<ATRIB>` (esperado `0 0`):

```bash
bash -c '{ git log --format=%B 1996d6e..HEAD | awk -v p="^[[:space:]]*(co-authored-by:.*(claude|anthropic)|claude-session:|(🤖[[:space:]]*)?generated with .?claude)" "tolower(\$0) ~ p" | wc -l | tr -d " "; git log --format="%ae%n%ce%n%an%n%cn" 1996d6e..HEAD | command grep -ciE "anthropic|claude"; } | paste -sd " " -'
```

`<PRIVACIDAD>` (FASE L; esperado `rc 1` dos veces):

```bash
bash -c 'F="50_documentacion/encargos/202612/20261216_olas_directorio/50_log.md $(ls 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_*.txt 2>/dev/null)"; command grep -nE "/[U]sers/|/[h]ome/|[A-Za-z]:[\\/][U]sers|/c/[U]sers|[~]/|$(printf "\342\200\224")" $F; echo "rc $?"; command grep -nE "[0-9]{1,2}\.?[0-9]{3}\.?[0-9]{3}-[0-9kK]" $F; echo "rc $?"'
```

### 0.1 Regla de detención

0. **Dudas:** toda `- duda:` va solo en `## Cierre`; en la sección de una
   fase, la misma duda va como viñeta sin prefijo bajo **Dudas:** (`<PROT>`
   §4.1).
1. **FASE 0:** el testigo, H1, el árbol, H3, H2 (md5 de `<XLSX>`),
   `<BASE f0>`, los `git apply --check`, `<BUILD f0>`, `<TAGREG f0>`, `<VTRAY f0>`,
   `<OLAS_CSV>`, `<OLAS f0>`, `<VISTA f0>`, `<TEXTOS f0>` o `<MOTOR f0>`
   distintos de lo esperado → detén la sesión sin `docs(encargo)`. Sin log
   (falló el testigo o la creación del log), la sesión termina con el
   reporte. Con log, T1, T2 y FASE R escriben su sección con
   `Estado: no ejecutada (detención 1)` u `omitida (detención 1)`; FASE L
   mide 🔒2 a 🔒4 en `## Cierre` (🔒3 con esperado vacío) y 🔒1 va
   `no_medible`; el `<ARBOL>` de FASE L paso 1 espera `6` (el encargo, las
   tres sondas, la evaluación y la decisión, sin versionar; los `.txt` de
   `<A>` quedan fuera por el filtro de `<ARBOL>`), o `10` si la detención
   ocurrió después del `git add` de FASE 0 paso 4 (las nueve rutas en el
   índice más la decisión), y espera `1` (la decisión) después de
   `docs(log)`; FASE L cierra con `hash_inicial: no_medible` y `hash_final`
   `1996d6e`, mide `encargo_md5` y copia el anexo a `auditoria_redaccion` si
   la detención fue antes del paso 3, y su `docs(log)` versiona además el
   encargo, los seis archivos depositados en `<A>`, cada `<A>/50_0_*.txt` que
   exista (por su nombre) y la evaluación. `<VMOTOR f0>` distinto de `rc 0` no detiene: queda
   como línea base. La sonda de entorno distinta de lo esperado tampoco
   detiene: va como `- duda:` con la clave que difiere. `<TRAY pre>` distinto
   de su esperado tampoco detiene: va como `- duda:`.
2. **T1:** el `git apply --check`, el `git apply`, `<BASE T1>`, el
   `--numstat`, `<BUILD T1>`, el conteo del mensaje del directorio,
   `<VTRAY T1>`, `<MD5S T1>`, `<MOTOR T1>`, `<VISTA T1>` o `<TEXTOS T1>`
   distintos de lo esperado, o `<TRAY T1>` igual a `<TRAY f0>` (la vista no
   cambió) → T1 se congela sin commit y T2 queda `no ejecutada`. Sus archivos quedan como están, van como
   `- duda:` en `## Cierre` y FASE L no los toma. `<TRAY T1>` distinto de su
   hipótesis no detiene: va como `- duda:`. Si falla `<VTRAY T1>`, sus pruebas
   en FALLA van por id al log y su detalle, con `<FALLAS T1>`, a
   `<A>/50_T1_vtray_fallas.txt`.
3. **T2:** el `git apply --check`, el `git apply`, `<BASE T2>`, el
   `--numstat`, `<BUILD T2>`, `<MD5S T2>`, `<TRAY T2>` o `<VISTA T2>`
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
   `bash -n`, `command -v`, `cygpath`) y los de §0.0; escribir en `<TMP>`
   archivos `simce_s37b_*`, `sed -i` sobre ellos y `cp` hacia `<TMP>`; correr
   `Rscript` sobre scripts del repo, de `<A>` y de `<TMP>`. A `<A>` va solo lo
   que el encargo nombra y una salida de más de 30 líneas como
   `<A>/50_<fase>_<qué>.txt`, sin nombres de establecimientos ni RBD.
1. FASE 0: crear el log con la herramienta de escritura; la sonda de entorno
   del kit con su salida a `<A>/50_0_entorno.txt`; `<IDX> --validar=` y
   `<IDX> --resumen=` sobre el log de `<EXP1>` (solo `dato:`, para ejercer el
   permiso); las pruebas de su paso 2; el `git add` y el commit
   `docs(encargo): olas_directorio` de su paso 4.
2. T1 y T2: `git apply <A>/50_T<n>_parche.txt` (una vez, después de su
   `--check`); sus pruebas; el `git add` y el commit de §5.
3. FASE R: las pruebas y comandos de §6, sin commit. FASE L: `<IDX>` con `--validar` (más un
   reintento), una vez con `--escribir` y una vez con `--resumen`;
   `medir.R --revisar` sobre el log; el commit `docs(log): olas_directorio`.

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
  lectura del encargo (EP-01 de `<EXP1>`). `<PROT>` se lee después de la
  llamada de rutas. Las lecturas se listan después del testigo en
  `<TMP>/simce_s37b_lecturas.txt` y van como `dato:` a FASE 0, donde FASE R
  las juzga ADVIERTE.
- **Llamadas:** se nombran por lo que hacen. **Directorio:** la llamada del
  testigo comprueba la raíz; la siguiente, en otra respuesta, imprime a la
  terminal, nunca al log, `cygpath -w` de la raíz, de `<TMP>` y de
  `$HERRAMIENTAS_DEV_PATH`.
- **Pre-registro antes del log:** testigo y rutas van como `dato:` con
  `(escrito después: paso 0)`. **Con el log abierto:** la regla de la tanda
  aparte de §0 PRE-REGISTRO, también para los commits.
- **Testigo:** primera escritura `<TMP>/simce_s37b_testigo.txt` desde la
  shell; luego lectura, edición y escritura con las herramientas sobre el
  testigo y `<TMP>/simce_s37b_lecturas.txt`.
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

- `HEAD` en `1996d6e` y `origin/main` en `d61d3af`, rama `main`; árbol limpio salvo `<EXP1>/50_evaluacion.md`, sin versionar; `core.autocrlf` sin valor (fuente: `git log --oneline -3`, `git status --porcelain` y `git config --get core.autocrlf` con `GIT_OPTIONAL_LOCKS=0`, por el puente de solo lectura, sesión redactora). Se mide en H1 y en el árbol.
- Los nueve archivos que cambian los parches están en la estación igual que en `HEAD` (`git hash-object` igual a `git rev-parse HEAD:<ruta>` en los nueve), con fin de línea LF, y sus md5 son, en el orden de `<BASE>`, `d263549ba32f34c86234619e0d220812 1f4acf3bdc93b9235f383447ba6d8980 b66c59e82856245c151d2a78693319f0 2b423fbb4f9d2c08aa86afe7b260a929` y `295ba2f8ad94b4816a2ce6b5488be0c5 b8d11e35c7b356c3ed014c21ad3e6302 f88dc64ce5d424d224a5def5b0a38c6b e50abf8183acb847d43eeb813bef4467 c7143b1b8739ebe7a311dd1ff5836b96` (fuente: puente de solo lectura y `md5sum` sobre las copias, sesión redactora). Se mide en `<BASE f0>`.
- **Los parches:** la sesión redactora hizo las ediciones sobre esas copias, en un repositorio de prueba en `1996d6e`, y sacó los parches con `git diff`; `git apply --check` y `git apply` de los dos sobre otra copia de `1996d6e` dejan los nueve archivos idénticos (`cmp`) a los editados (fuente: sesión redactora). Después del `git apply`, los md5 en el orden de `<BASE>` son `4aa44630e25bbe6f4df367e877a77987 e8257d1f713899ec00dc0ac0e1539860 ffce0079cb9ff6cc0b4ac519b539b44a d9fad76fdee5e222951f5bd6f0a4e2a0` y `2fd5ef8de28bf00151a107c08caf443e 65596e7843d6fc54dda0706426d1fb86 67fb6e6fe6d9fcec44bd258210d371dc 76965f2500d96ac62aaf087f223210e3 679b0d6e4805cf22bbe6db4e6cb283cb`, y el `git diff --numstat` es `77 39 36_funciones`, `5 5 36_generar`, `38 20 36_trayectorias_template`, `122 49 36_verificar` (T1) y `4 4 30_construir`, `1 1 backlog`, `10 6 manifiesto`, `3 3 documentar`, `4 2 README` (T2) (fuente: `md5sum` y `git diff --numstat` en el repositorio de prueba, sesión redactora). Las líneas nuevas de los parches no traen rutas absolutas, `setwd(`, NBSP, raya larga ni patrones de RUT, y los cinco `.R` editados pasan `parse()` (fuente: `grep` y `Rscript` sobre los archivos editados, sesión redactora). Las líneas que cambian en `30_construir_auxiliares.R` son todas comentarios (fuente: `git diff` filtrado por `^[-+]#`, sesión redactora).
- **Qué cambia T1** (parche `50_T1_parche.txt`, que se lee completo antes de aplicarlo): en `36_funciones_trayectorias.R`, `leer_olas_directorio()` reemplaza a `leer_auxiliar_csv()` (que nadie más usa; fuente: `git grep -n leer_auxiliar_csv`, sesión redactora) y lee `<XLSX>` con el año de `agno_mes_traspaso_educ`, deja fuera las comunas con año posterior a 2029 e imprime `<XLSX>: <n> comunas; <m> postergadas sin fecha (traspaso posterior a 2029: <años>), sin ola (D37-5).`; `vig` sigue siendo `nrow(presentes)`; `cifras_notas()` agrega el marcador `REF_SIN_OLA`, la cláusula de la nota; y se ponen al día los comentarios que citaban el catálogo viejo. En la plantilla, la nota de las cohortes y la línea «Fuente» nombran el directorio de Servicios Locales por comuna; el rótulo y el tooltip toman la cifra de «se traspasan» de la suma de `META.REF.olas` y nombran a `vig` menos esa suma como «<n> en comunas con traspaso postergado» (`sumaOlas()` y `textoSinOla()`), y la nota lleva `__NOTA_REF_SIN_OLA__`. En la batería: `dir_ind` lee `<XLSX>` entero y `olas_ind` sale de él, los esperados pasan a 9/12/13, 2.534 y 420/481/408 (`ESPERADO_REF_VIG` sigue en 1.316 y se agrega `ESPERADO_REF_SIN_OLA <- 7L`), R5, R6 y R7 esperan los postergados y se agrega R8, que cuenta los postergados por dos caminos (presentes sin ola y presentes en comunas con año posterior a 2029) y acepta la cláusula vacía cuando no hay ninguno. `36_generar_trayectorias.R` cambia su cabecera y su mensaje de lectura (`catálogo de olas: <n> comunas, sin las postergadas`).
- **Simulación del paso 36 completo** (fuente: sesión redactora, en un contenedor sin `arrow`, `V8`, `fs` ni `chromote`, con `nanoparquet::read_parquet` en lugar de `arrow::read_parquet` y `basename()` en lugar de `fs::path_rel()` en el mensaje final): con los archivos de `1996d6e`, `36_generar_trayectorias.R` escribe una vista con md5 `e0681b9e486428a6ab3cc38e2c531cfc`, el mismo de `40_salidas/` y de `docs/` en la estación, así que la simulación reproduce el build real del paso 36. Con los archivos de T1: el build sale con código 0 e imprime `20261126_directorio_slep_total_comuna.xlsx: 346 comunas; 3 postergadas sin fecha (traspaso posterior a 2029: 2035), sin ola (D37-5).`; `cifras_notas()` no se detiene (1.316 presentes + 17 cerrados = 1.333); la vista escrita tiene md5 `e9233256baa6de8b0d0dab95d9ddaf3f`; `50_sonda_vista.R` da `vista: futuras 9/12/13 ref cat 1333 vig 1316 olas 420/481/408`; `<TEXTOS>` da `js 1 nota 1` (`js 0 nota 0` con la vista de `1996d6e`).
- **La batería con T1, en la misma simulación** (sin D10 ni D10c, que necesitan el mockup y `V8`, y con D12 comparando el DATA con `jsonlite`): pasan D1 a D9f, D11 a D14c, C1 a C6, R1, R3, R5 y R8; R2, R4, R6, R7, FC1 y FC2 fallan solo por falta de `chromote`. La batería de `1996d6e` en la misma simulación da 27 de 33 con las mismas seis fallas, y en la estación da `Resultado: 35 pruebas, 35 pasan, 0 fallan` (fuente: log de `<EXP1>`, FASE R); con R8, la batería tiene 36 pruebas (fuente: simulación, sesión redactora).
- **Los textos del navegador, simulados con `node` sobre las funciones de la plantilla y el DATA de la vista simulada** (fuente: sesión redactora): el rótulo dice `Referente: 1.333 municipales en 2014 · 1.309 se traspasan entre 2027 y 2029 · 7 en comunas con traspaso postergado · con resultado en <año>: <e>`; con una marca de la ola 2027 alcanzada agrega `· 896 de 1.316 aún municipales`; el tooltip dice `1.333 municipales en 2014 que no figuran en el catálogo de Servicios Locales: 1.309 se traspasan entre 2027 y 2029, 7 en comunas con traspaso postergado y 17 cerraron antes de su traspaso. Conjunto fijo; la marca no usa la escala de tamaño`. Las funciones nuevas con el DATA de `1996d6e` dan los textos de `1996d6e` sin cambio. Las funciones de R6 y R7 de la batería nueva, corridas en R sobre esos textos, dan PASA y detectan su control plantado.
- Recuento independiente con `50_sonda_olas.R` sobre los intermedios de `1996d6e` (fuente: la sonda corrida por la sesión redactora con `nanoparquet`):
  - con `dim_slep_comunas.csv`: `olas: unidades 13/11/13 est_futuras 2564|referente: cat 1333 presentes 1316 con_ola 1316 olas 491/417/408 sin_ola 0|comunas_sin_ola: 0 (ninguna)`, las cifras que espera la batería de `1996d6e` (fuente: la misma corrida);
  - con `<XLSX>`: `olas: unidades 9/12/13 est_futuras 2534|referente: cat 1333 presentes 1316 con_ola 1309 olas 420/481/408 sin_ola 7|comunas_sin_ola: 3 (16104,5405,5606)` (fuente: la misma corrida).
- `<XLSX>` tiene 346 comunas sin repetir; sus años de `agno_mes_traspaso_educ` son 2018, 2020, 2021, 2024, 2025, 2026, 2027, 2028, 2029 y 2035 (3 comunas); ninguna unidad futura tiene el código de un Servicio Local vigente (fuente: lectura con `readxl`, sesión redactora).
- El motor de `40_salidas/` trae 3.057 filas en su catálogo y 9 SLEP de 2027, y `50_sonda_motor_igual.R` lo da igual a sí mismo (`motor_igual: TRUE sleps=3057 slep_2027=9`) y distinto con `plantar` (fuente: la sonda sobre una copia del motor de la estación, sesión redactora).
- La vista escrita y la publicada tienen md5 `e0681b9e486428a6ab3cc38e2c531cfc` (fuente: `md5sum` sobre las copias de `40_salidas/` y `docs/`, sesión redactora). Se mide en `<TRAY pre>`.
- Ni el expediente, ni la decisión, ni la evaluación calzan una regla de `.gitignore` (fuente: `git check-ignore -v` por el puente, sesión redactora).

## 2. Decisiones

| Id | Decisión | Fuente |
|---|---|---|
| D37-1 | El año de traspaso de cada comuna es el año de `agno_mes_traspaso_educ` de `<XLSX>`: una comuna que postergó su traspaso sigue municipal hasta nuevo aviso | titular, 2026-12-16; aplicada en `<EXP1>` |
| D37-5 | La vista toma sus olas de `<XLSX>` con el año de D37-1. Una comuna con traspaso posterior a la última ola es postergada sin fecha: no forma ola y sigue en el referente. Chacabuco y Los Viñedos en 2028 esperan confirmación normativa: si cambia el directorio, cambian juntos el motor y la vista. `dim_slep_comunas.csv` queda versionado y sin uso, no se borra | titular, 2026-12-16, opción 1 con tres precisiones |
| D37-6 | `vig` sigue contando los presentes en el directorio (1.316); el rótulo, el tooltip y la nota nombran aparte a los presentes sin ola («7 en comunas con traspaso postergado»), y «se traspasan» toma la suma de las olas (1.309) | titular, 2026-12-16, opción (a) |
| R-28 de `<EXP1>` | Se reescribe el comentario del inciso (b) de 4.2 de `30_construir_auxiliares.R` | evaluación de la sesión redactora (`<EXP1>/50_evaluacion.md`) |
| Foco 3 de la apertura | La fila de la sesión 36 del resumen temático del backlog empieza con mayúscula, como las anteriores | titular, mensaje de apertura de la sesión 37 |

**Trazabilidad** (decisiones de la sesión redactora, instrucciones vigentes
del traspaso v36 §12 y 🔒 aplicables):

| Origen | Dónde se aplica |
|---|---|
| D37-1 | T1 (`leer_olas_directorio()` y `olas_ind` de la batería toman el año de `agno_mes_traspaso_educ`) |
| D37-5 | T1 (olas desde `<XLSX>`, postergadas fuera de las olas); T2 (decisión, `README.md`, manifiesto, `documentar.R`); §9 (`dim_slep_comunas.csv` sin retirar; Santo Domingo); Chacabuco y Los Viñedos quedan en la ola 2028 del directorio, sin acción del encargo: si el directorio cambia, cambian juntos el motor y la vista; 🔒1 (motor e intermedios intactos) |
| D37-6 | T1 (plantilla, `cifras_notas()`, R5 a R8); `<TEXTOS>`; §8 (revisión visual) |
| R-28 | T2 (`30_construir_auxiliares.R`) |
| Foco 3 de la apertura | T2 (`backlog_acumulativo.md` L100) |
| v36 §12 🔒 D36-1 (toda fila con niveles válidos entra al cálculo) | no aplica: el encargo no toca `31` ni `32`; 🔒1 lo cubre (`simce_rbd` y `simce_comunal` iguales) |
| v36 §12 🔒 D36-13 (modal de simbología) | no aplica: la plantilla del motor no cambia; 🔒1 (`<MOTOR>`) y `<VMOTOR>` |
| v36 §12 🔒 mapa de hashes (D36-11) | no aplica: el encargo no reescribe registros |
| v36 §12 ✅ A36-1 (texto de la interfaz como cadena de JavaScript) | `<TEXTOS>` y R8 buscan el texto nuevo en la vista escrita como cadena de JavaScript; R6 y R7 lo leen armado en Chrome |
| v36 §12 ✅ A36-3 (`git check-ignore` antes de escribir desde el puente) | sesión redactora: corrido sobre el expediente, la decisión y la evaluación (sin calce) antes de depositarlos |
| v36 §12 ✅ A36-5 (estación y carpeta en el lanzamiento) | mensaje de lanzamiento y §0 ENTORNO |
| v36 §12 ⚠️ PowerShell para el titular; sin git que escriba desde el puente; `GIT_OPTIONAL_LOCKS=0`; sin purga (D36-12) | sesión redactora (el puente solo leyó); el encargo no da comandos al titular (§8 no los lleva) |
| v35 §12 🔒 unidades futuras `<cod_slep>_<año>` (D35-2) | T1 conserva el identificador; C2 de la batería lo verifica |
| v35 §12 🔒 años sin rangos a mano (D35-19) | el rótulo toma el rango de `META.REF.olas`; los parches no escriben años en la plantilla |
| v35 §12 🔒 familia `gobCL-sitio`; `suitedoc` fuera de `renv.lock` | no aplica: el encargo no toca la tipografía ni `renv.lock`, y no regenera la suite (solo edita el texto de `documentar.R`) |
| EP-01 a EP-07 y DP-01 de `<EXP1>` | §0 ENTORNO (H1 y H3 en un `.sh`), §0 PRE-REGISTRO («En la práctica») y §0.3 |

## 3. Invariantes (🔒)

| 🔒 | Qué y por qué | Comando | Esperado |
|---|---|---|---|
| 1 | El motor y los intermedios no cambian: el encargo solo toca la vista | `<MD5S r>`; `<MOTOR r>` | `<MD5S r>` igual a `<MD5S f0>`; `<MOTOR r>` igual a `motor_igual: TRUE sleps=3057 slep_2027=9` |
| 2 | Sin atribución: regla del titular (SETTINGS §1.2.6) | `<ATRIB>` | `0 0` |
| 3 | Solo cambian los archivos de T1 y T2, el expediente, la evaluación de `<EXP1>` y el índice | `bash -c 'git -c core.quotePath=false diff --no-renames --name-status 1996d6e HEAD \| tr "\t" " " \| command grep -v " 50_documentacion/encargos/" \| LC_ALL=C sort \| paste -sd "#" -'` | completo: `A 50_documentacion/activa/decisiones/20261216_decision_directorio_slep_y_olas.md#M 30_procesamiento/30_construir_auxiliares.R#M 30_procesamiento/36_funciones_trayectorias.R#M 30_procesamiento/36_generar_trayectorias.R#M 30_procesamiento/36_trayectorias_template.html#M 30_procesamiento/36_verificar_trayectorias.R#M 50_documentacion/activa/backlog_acumulativo.md#M 50_documentacion/activa/manifiesto_insumos.md#M 50_documentacion/suite/documentar.R#M README.md`; con T2 sin commit, las 4 rutas `M` de T1; con T1 sin commit o tras la detención 1, vacío |
| 4 | Nada de publicación ni de datos: `docs/` y `20_insumos/` intactos | `bash -c 'git diff --name-only 1996d6e HEAD -- docs 20_insumos \| wc -l \| tr -d " "; git status --porcelain -- docs 20_insumos \| wc -l \| tr -d " "'` | `0` y `0` |

**Nota:** los comandos de esta tabla llevan `\|` por la tabla; al
transcribirlos, `\|` es `|`. La copia `simce_s37b_motor_f0.html` la deja FASE 0
paso 2, antes de `<MOTOR f0>`.

## 4. FASE 0

0. **Testigo:**
   `bash -c 'test "$(pwd -P)" = "$(cd "$(git rev-parse --show-toplevel)" && pwd -P)" && test -f 00_build.R && printf "testigo s37b\n" > "${TMPDIR:-${TEMP:?}}/simce_s37b_testigo.txt" && echo raiz_ok'`
   → `dato:` (esperado `raiz_ok`). **Rutas** (a la terminal, en la respuesta
   siguiente):
   `bash -c 'cygpath -w "$(pwd)"; cygpath -w "${TMPDIR:-${TEMP:?}}"; cygpath -w "${HERRAMIENTAS_DEV_PATH:-sin_kit}"'`.
   Lectura, edición (`testigo s37b` → `testigo s37b editado`) y escritura
   (`<TMP>/simce_s37b_lecturas.txt`).
1. Crea `<EXP>/50_log.md` con la herramienta de escritura: la ficha de
   `<PROT>` §4.4, el título `# Log · olas_directorio`, el encabezado de
   `<PROT>` §4 (con la línea `- **Grafo:** T1 → T2.`), el slot `## J. Juicio`
   con `(lo rellena FASE L)`, `## Registro por fase` y
   `### FASE 0: log, punto de retorno y línea base`, cuya primera línea es
   `dato: inicio <marca>` (la salida de
   `bash -c 'TZ=America/Santiago date -Iseconds'`, sola). La ficha nace con
   `expediente: 50_documentacion/encargos/202612/20261216_olas_directorio`,
   `repo: slep_simce_adecuado`, `protocolo: "v1.16"`, `origen: ninguno`,
   `inicio: <la misma marca>` y lo demás `null` hasta que se mide; `push: "no"`
   lo escribe FASE L.
2. Mide, **en este orden**, cada comando con su `esperado:` escrito antes, en
   otra tanda:
   - **H1** (los seis comandos en `<TMP>/simce_s37b_h1.sh`, una salida por
     línea): `basename "$(git remote get-url origin)" .git`;
     `git rev-parse --short HEAD`; `git rev-parse --short origin/main`;
     `git symbolic-ref --short HEAD`; `git stash list | wc -l | tr -d " "`;
     `git diff --cached --name-only | wc -l | tr -d " "`; esperado, en ese
     orden, `slep_simce_adecuado`, `1996d6e`, `d61d3af`, `main`, `0` y `0`.
   - **Árbol** (antes de la sonda de entorno, que crea `50_0_entorno.txt`):
     `bash -c 'git -c core.quotePath=false status --porcelain --untracked-files=all | LC_ALL=C sort'`,
     esperado exactamente:
     ```text
     ?? 50_documentacion/activa/decisiones/20261216_decision_directorio_slep_y_olas.md
     ?? 50_documentacion/encargos/202612/20261216_olas_directorio/50_encargo.md
     ?? 50_documentacion/encargos/202612/20261216_olas_directorio/50_log.md
     ?? 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_0_entorno_esperado.txt
     ?? 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_T1_parche.txt
     ?? 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_T2_parche.txt
     ?? 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_sonda_motor_igual.R
     ?? 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_sonda_olas.R
     ?? 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_sonda_vista.R
     ?? 50_documentacion/encargos/202612/20261216_slep_2027_filtro/50_evaluacion.md
     ```
   - **H3** (las dos líneas en `<TMP>/simce_s37b_h3.sh`; la primera, entre
     paréntesis, para que el `cd` no pase a la segunda):
     `(cd 50_documentacion/encargos/202612/20261216_olas_directorio/anexos && md5sum 50_0_entorno_esperado.txt 50_T1_parche.txt 50_T2_parche.txt 50_sonda_motor_igual.R 50_sonda_olas.R 50_sonda_vista.R | cut -c1-32 | paste -sd " " -)`
     y
     `md5sum 50_documentacion/activa/decisiones/20261216_decision_directorio_slep_y_olas.md 50_documentacion/encargos/202612/20261216_slep_2027_filtro/50_evaluacion.md | cut -c1-32 | paste -sd " " -`;
     esperado, las dos líneas de §10.
   - **H2:** `<MD5 20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx>`
     esperado `52602cd9bc9b5acddeffe8c02589e6f7`;
     `bash -c 'command -v Rscript >/dev/null && test -n "${HERRAMIENTAS_DEV_PATH:-}" && test -f "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/98_indexar_encargos.R"; echo $?'`
     esperado `0` (distinto va como `- duda:`, no detiene).
   - **`<BASE f0>`:** esperado las dos líneas de md5 de la segunda premisa de
     §1, en ese orden.
   - **Parches:**
     `bash -c 'git apply --check 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_T1_parche.txt; echo "rc $?"; git apply --check 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_T2_parche.txt; echo "rc $?"'`
     esperado `rc 0` y `rc 0`.
   - **Entorno:**
     `bash -c 'Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/sonda_entorno.R" --variables=HERRAMIENTAS_DEV_PATH,CLAUDE_CODE_EFFORT_LEVEL,CLAUDE_CODE_SUBAGENT_MODEL --esperado=50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_0_entorno_esperado.txt > 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_0_entorno.txt 2>&1; echo "rc $?"; tail -n 1 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_0_entorno.txt | tr -d "\r"'`
     esperado `rc 0` y `comparadas: 8 | difieren: 0`; los valores medidos de
     `claude` y de `var.CLAUDE_CODE_SUBAGENT_MODEL` en ese archivo van como
     `dato:`.
   - **Indexador:**
     `bash -c 'Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/98_indexar_encargos.R" --repo=. --validar=50_documentacion/encargos/202612/20261216_slep_2027_filtro/50_log.md > /dev/null 2>&1; echo "rc $?"'`
     y
     `bash -c 'Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/98_indexar_encargos.R" --repo=. --resumen=50_documentacion/encargos/202612/20261216_slep_2027_filtro/50_log.md > /dev/null 2>&1; echo "rc $?"'`
     como `dato:` (solo ejercen el permiso).
   - **Línea base:** `<MD5S pre>` como `dato:`; `<TRAY pre>` esperado
     `e0681b9e486428a6ab3cc38e2c531cfc` (distinto va como `- duda:`, no
     detiene); `<BUILD f0>` esperado `rc 0`; `<TAGREG f0>` esperado `rc 0` y
     `OK: 9/9 casos de .tests_agregar_ponderado() pasaron.`; `<MD5S f0>` como
     `dato:` (es la línea base de 🔒1; distinto de `<MD5S pre>` va además como
     `- duda:`); `<TRAY f0>` como `dato:` (es la línea base de T1); primero
     `bash -c 'cp 40_salidas/motor_comparacion.html "${TMPDIR:-${TEMP:?}}/simce_s37b_motor_f0.html" && echo ok'`
     esperado `ok`, y después `<MOTOR f0>` esperado
     `motor_igual: TRUE sleps=3057 slep_2027=9`; `<OLAS_CSV>` esperado
     `olas: unidades 13/11/13 est_futuras 2564|referente: cat 1333 presentes 1316 con_ola 1316 olas 491/417/408 sin_ola 0|comunas_sin_ola: 0 (ninguna)`;
     `<OLAS f0>` esperado
     `olas: unidades 9/12/13 est_futuras 2534|referente: cat 1333 presentes 1316 con_ola 1309 olas 420/481/408 sin_ola 7|comunas_sin_ola: 3 (16104,5405,5606)`;
     `<VISTA f0>` esperado
     `vista: futuras 13/11/13 ref cat 1333 vig 1316 olas 491/417/408`;
     `<TEXTOS f0>` esperado `js 0 nota 0`; `<VMOTOR f0>` esperado `rc 0` y
     `Resultado: 12 pruebas, 12 pasan, 0 fallan` (seguido de la duración, que
     no se compara); `<VTRAY f0>` esperado `rc 0` y
     `Resultado: 35 pruebas, 35 pasan, 0 fallan`.
3. `<MD5 <EXP>/50_encargo.md>` → `encargo_md5`; el anexo de auditoría a la
   clave `auditoria_redaccion`.
4. Con su `esperado:` antes: `git add --` del encargo, los siete archivos de
   `<A>` (`50_0_entorno.txt`, `50_0_entorno_esperado.txt`,
   `50_T1_parche.txt`, `50_T2_parche.txt`, `50_sonda_motor_igual.R`,
   `50_sonda_olas.R` y `50_sonda_vista.R`) y `<EXP1>/50_evaluacion.md`;
   `<STAGED>` esperado, una por línea:
   ```text
   A 50_documentacion/encargos/202612/20261216_olas_directorio/50_encargo.md
   A 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_0_entorno.txt
   A 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_0_entorno_esperado.txt
   A 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_T1_parche.txt
   A 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_T2_parche.txt
   A 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_sonda_motor_igual.R
   A 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_sonda_olas.R
   A 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_sonda_vista.R
   A 50_documentacion/encargos/202612/20261216_slep_2027_filtro/50_evaluacion.md
   ```
   `git commit -m "docs(encargo): olas_directorio" -- <las 9 rutas>`;
   `hash_inicial`; `<ARBOL>` esperado `1` (la decisión, que entra en T2).
5. Cierra la sección con `dato: fin <marca>`.

## 5. Tareas

### Forma común

Cada tarea escribe en el log su sección `### FASE Tn: <título>` (también una
tarea no ejecutada, con su `Estado:`), que abre con `dato: inicio <marca>` y
cierra con `dato: fin <marca>` (la salida de
`bash -c 'TZ=America/Santiago date -Iseconds'`, sola), con sus `esperado:`
antes de correr cada comando (los del commit incluidos). Su paso 0 es
`bash -c 'git status --porcelain -- <archivos de su ALCANCE> | wc -l | tr -d " "'`
esperado `0` (en T2, con la decisión incluida, `1`). Lee su parche completo
con la herramienta de lectura, corre `git apply --check` y `git apply`, mide
`<BASE>`, el `--numstat` y sus pruebas, mide `<PRECOMMIT>` (esperado el
literal de la tarea), comprueba `<MD5 <EXP>/50_encargo.md>` igual a
`encargo_md5`, hace el staging de sus rutas, `<STAGED>` igual al literal de la
tarea, el commit con rutas explícitas y `<ARBOL>` con el esperado de la tarea.
Cierra con la plantilla de sección de `<PROT>` §4.1.

### T1 · La vista lee sus olas del directorio y nombra a los postergados sin fecha (D37-5, D37-6)

1. Lee `<A>/50_T1_parche.txt` completo.
2. `bash -c 'git apply --check 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_T1_parche.txt; echo "rc $?"'`
   esperado `rc 0`; después
   `bash -c 'git apply 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_T1_parche.txt; echo "rc $?"'`
   esperado `rc 0`.
3. `<BASE T1>`: la primera línea esperada
   `4aa44630e25bbe6f4df367e877a77987 e8257d1f713899ec00dc0ac0e1539860 ffce0079cb9ff6cc0b4ac519b539b44a d9fad76fdee5e222951f5bd6f0a4e2a0`;
   la segunda, la misma de `<BASE f0>`. Después
   `bash -c 'git diff --numstat | tr "\t" " " | paste -sd "#" -'` esperado
   `77 39 30_procesamiento/36_funciones_trayectorias.R#5 5 30_procesamiento/36_generar_trayectorias.R#38 20 30_procesamiento/36_trayectorias_template.html#122 49 30_procesamiento/36_verificar_trayectorias.R`.
4. Pruebas, con su `esperado:` antes:
   - `<BUILD T1>` `rc 0`; y
     `bash -c 'command grep -c "20261126_directorio_slep_total_comuna.xlsx: 346 comunas; 3 postergadas sin fecha (traspaso posterior a 2029: 2035), sin ola (D37-5)." "${TMPDIR:-${TEMP:?}}/simce_s37b_build_T1.txt" | tr -d " "'`
     esperado `1`.
   - `<VISTA T1>` esperado
     `vista: futuras 9/12/13 ref cat 1333 vig 1316 olas 420/481/408`.
   - `<TEXTOS T1>` esperado `js 1 nota 1`.
   - `<VTRAY T1>` esperado `rc 0` y `Resultado: 36 pruebas, 36 pasan, 0 fallan`.
   - `<MD5S T1>` igual a `<MD5S f0>`; `<TRAY T1>` distinto de `<TRAY f0>`,
     con hipótesis `e9233256baa6de8b0d0dab95d9ddaf3f` (§1; distinta de la
     hipótesis va como `- duda:`, no detiene); `<MOTOR T1>` esperado
     `motor_igual: TRUE sleps=3057 slep_2027=9`.
5. Staging y commit: `<PRECOMMIT>` esperado
   `30_procesamiento/36_funciones_trayectorias.R 30_procesamiento/36_generar_trayectorias.R 30_procesamiento/36_trayectorias_template.html 30_procesamiento/36_verificar_trayectorias.R 50_documentacion/activa/decisiones/20261216_decision_directorio_slep_y_olas.md`;
   `git add --` de los cuatro archivos de T1; `<STAGED>` esperado, una por
   línea: `M 30_procesamiento/36_funciones_trayectorias.R`,
   `M 30_procesamiento/36_generar_trayectorias.R`,
   `M 30_procesamiento/36_trayectorias_template.html` y
   `M 30_procesamiento/36_verificar_trayectorias.R`;
   `git commit -m "feat(trayectorias): las olas salen del directorio de SLEP y la vista nombra a los postergados (D37-5, D37-6)" -- <los cuatro archivos>`;
   `<ARBOL>` esperado `1` (la decisión).

### T2 · Decisión versionada, comentario del inciso (b) y documentación al día (D37-5, R-28)

1. Lee `<A>/50_T2_parche.txt` completo.
2. `bash -c 'git apply --check 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_T2_parche.txt; echo "rc $?"'`
   esperado `rc 0`; después
   `bash -c 'git apply 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_T2_parche.txt; echo "rc $?"'`
   esperado `rc 0`.
3. `<BASE T2>`: la primera línea, la de `<BASE T1>`; la segunda esperada
   `2fd5ef8de28bf00151a107c08caf443e 65596e7843d6fc54dda0706426d1fb86 67fb6e6fe6d9fcec44bd258210d371dc 76965f2500d96ac62aaf087f223210e3 679b0d6e4805cf22bbe6db4e6cb283cb`.
   Después `bash -c 'git diff --numstat | tr "\t" " " | paste -sd "#" -'`
   esperado
   `4 4 30_procesamiento/30_construir_auxiliares.R#1 1 50_documentacion/activa/backlog_acumulativo.md#10 6 50_documentacion/activa/manifiesto_insumos.md#3 3 50_documentacion/suite/documentar.R#4 2 README.md`.
4. Pruebas, con su `esperado:` antes: `<BUILD T2>` `rc 0`; `<MD5S T2>` igual
   a `<MD5S f0>`; `<TRAY T2>` igual a `<TRAY T1>`; `<VISTA T2>` igual a
   `<VISTA T1>`.
5. Staging y commit: `<PRECOMMIT>` esperado
   `30_procesamiento/30_construir_auxiliares.R 50_documentacion/activa/backlog_acumulativo.md 50_documentacion/activa/decisiones/20261216_decision_directorio_slep_y_olas.md 50_documentacion/activa/manifiesto_insumos.md 50_documentacion/suite/documentar.R README.md`;
   `git add --` de esas seis rutas; `<STAGED>` esperado, una por línea:
   `A 50_documentacion/activa/decisiones/20261216_decision_directorio_slep_y_olas.md`,
   `M 30_procesamiento/30_construir_auxiliares.R`,
   `M 50_documentacion/activa/backlog_acumulativo.md`,
   `M 50_documentacion/activa/manifiesto_insumos.md`,
   `M 50_documentacion/suite/documentar.R` y `M README.md`;
   `git commit -m "docs(olas): decision D37 y textos al dia con el directorio de SLEP (D37-5)" -- <las seis rutas>`;
   `<ARBOL>` esperado `0`.

## 6. FASE R

La sección abre con `dato: inicio <marca>` y cierra con `dato: fin <marca>`.
Los diez pasos de `<PROT>` §2.7:

1. **Inventario** de afirmaciones auditables desde el log (cada verificación,
   cada cifra, cada 🔒, el alcance global), numerado `R-01`..., en
   `<A>/50_R_inventario.txt`, que se crea siempre; el log cita su ruta, su md5
   (`<MD5 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_R_inventario.txt>`)
   y sus líneas
   (`bash -c 'wc -l < 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_R_inventario.txt | tr -d " "'`),
   en dos llamadas, y si no pasa de 30 líneas, además lo copia.
2. **Regresión y re-derivación.** Primero la regresión completa: `<BUILD r>`,
   `<TAGREG r>`, `<VMOTOR r>`, `<VTRAY r>`, `<MD5S r>`, `<TRAY r>`,
   `<MOTOR r>`, `<OLAS r>`, `<VISTA r>` y `<TEXTOS r>`. Sus esperados siguen
   el árbol, no el commit: con T1 commiteada, los de T1 (`<VTRAY r>` 36/36,
   `<VISTA r>`, `<TEXTOS r>` y `<TRAY r>` iguales a los de T1); con T1
   congelada antes del `git apply` o con el `git apply` rechazado, los de
   FASE 0; con T1 congelada después del `git apply`, los valores que midió T1,
   como `dato:`, y una `- duda:`. En todos los casos, `<OLAS r>` igual a
   `<OLAS f0>`, `<VMOTOR r>` igual a `<VMOTOR f0>` y 🔒1 sin cambio. Después, la
   re-derivación con comandos distintos, cada uno con su esperado: `<OLAS_CSV>`
   otra vez, igual al de FASE 0 (las cifras viejas siguen saliendo del
   catálogo viejo: el cambio está en la fuente, no en los intermedios); los
   md5 de `simce_rbd.parquet` y `sleps_chile.parquet` con
   `bash -c 'Rscript -e "cat(unname(tools::md5sum(c(\"40_salidas/intermedios/simce_rbd.parquet\", \"40_salidas/intermedios/sleps_chile.parquet\"))), sep = \"\n\")" | tr -d "\r" | cut -c1-12 | paste -sd " " -'`,
   esperado igual a la primera y la última columna de
   `<MD5S f0>`; el estado de los parches con
   `bash -c 'git apply --check --reverse 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_T1_parche.txt; echo "rc $?"; git apply --check --reverse 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_T2_parche.txt; echo "rc $?"'`,
   esperado `rc 0` para cada parche aplicado (el árbol tiene el parche
   entero) y `rc 1` para cada parche no aplicado.
3. **Invariantes:** el comando de cada 🔒 (§3), PASA/FALLA con salida literal.
4. **Alcance global:** 🔒3;
   `bash -c 'git -c core.quotePath=false status --porcelain --no-renames --untracked-files=all | command grep -v -e "^?? 50_documentacion/encargos/202612/20261216_olas_directorio/50_log.md$" -e "^?? 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/" | wc -l | tr -d " "'`
   esperado `0` salvo el residuo declarado (T1 congelada después del
   `git apply`: sus cuatro archivos y la decisión, `5`; T1 congelada antes,
   la decisión, `1`; T2 congelada después del `git apply`: sus cinco archivos
   y la decisión, `6`; T2 congelada antes, `1`); md5 del encargo igual a
   `encargo_md5`, o BLOQUEA.
5. **Regresión completa:** la del paso 2 (no se repite).
6. **Control positivo**, cada uno con su esperado escrito antes:
   - `bash -c 'Rscript 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_sonda_olas.R 40_salidas/intermedios 20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx plantar 2>&1 | tr -d "\r" | command grep -E "^(olas|referente): " | paste -sd "|" -'`
     esperado
     `olas: unidades 9/13/13 est_futuras 2534|referente: cat 1333 presentes 1316 con_ola 1309 olas 378/523/408 sin_ola 7`.
   - `bash -c 'Rscript 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_sonda_vista.R 40_salidas/trayectorias_traspasos.html plantar 2>&1 | tr -d "\r" | command grep -E "^vista: "'`
     esperado `<VISTA r>` con `vig` uno más (con T1 commiteada,
     `vista: futuras 9/12/13 ref cat 1333 vig 1317 olas 420/481/408`; con la
     vista de FASE 0, `vista: futuras 13/11/13 ref cat 1333 vig 1317 olas 491/417/408`).
   - `bash -c 'Rscript 50_documentacion/encargos/202612/20261216_olas_directorio/anexos/50_sonda_motor_igual.R "${TMPDIR:-${TEMP:?}}/simce_s37b_motor_f0.html" "${TMPDIR:-${TEMP:?}}/simce_s37b_motor_r.html" plantar 2>&1 | tr -d "\r" | command grep -E "^motor_igual: "'`
     esperado `motor_igual: FALSE sleps=3057 slep_2027=9`.
   Una auditoría que solo confirmó no auditó.
7. **Veredicto por hallazgo:** BLOQUEA (gobernanza, 🔒 en FALLA, alcance
   violado, datos alterados, historia divergente: no se repara, se registra
   con pregunta cerrada), REPARA (defecto propio dentro del ALCANCE),
   ADVIERTE (sin efecto sobre la meta). Sin hallazgos: «0 hallazgos» junto
   con el control positivo del paso 6.
8. **Ciclo de reparación:** ninguno (§0 Topes): todo REPARA queda como duda,
   con su pregunta cerrada para la sesión redactora.
9. **Prohibiciones:** ajustar un criterio, una tolerancia o un esperado para
   que pase; ampliar un ALCANCE; tocar un 🔒; editar evidencia ya escrita.
10. **Salida:** la tabla
    `id | afirmación | comando de re-derivación | esperado | obtenido | severidad | acción | commit | re-verificación`
    y el veredicto global (`APROBADO`, `APROBADO CON ADVERTENCIAS`,
    `OBSERVADO` o `BLOQUEADO`), que va al bloque J.

## 7. FASE L

FASE L no lleva sección `###`: su contenido es `## Cierre`. Pasos de
`<PROT>` §2.8, en orden:

1. `<ARBOL>`, esperado `0` salvo el residuo declarado (los casos de FASE R
   paso 4; detención 1, el de §0.1 regla 1). `## Cierre` se abre con este par
   `esperado:`/`obtenido:`, como en `<EXP1>`, y el punto (13) se completa
   después de medir `fin` en el paso 3, con `(escrito después: FASE L)`.
2. `## Cierre`, con estos trece puntos de `<PROT>` §4.2, en este orden y con
   su número: (1) resumen de la sesión; (2) inventario de commits derivado de
   `git log <hash_inicial>..HEAD --oneline`, rotulado por fase; (3) tabla de
   auditoría de FASE R; (4) verificación de invariantes, con la forma de
   abajo; (5) decisiones del titular (D37-1, D37-5, D37-6, R-28 y el foco 3);
   (6) estado de cifras críticas (`<MD5S>`, `<MOTOR>`, `<OLAS>`, `<VISTA>` y
   `<TEXTOS>` antes y después); (7) una línea `- duda: ` por cada duda, con su
   pregunta cerrada, más los BLOQUEA y REPARA abiertos; (8) el registro único
   de errores, con el encabezado fijo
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
5. `bash -c 'Rscript --no-init-file "${HERRAMIENTAS_DEV_PATH:?}/encargos_autonomos/98_indexar_encargos.R" --repo=. --validar=50_documentacion/encargos/202612/20261216_olas_directorio/50_log.md; echo "rc $?"'`
   esperado `rc 0` (un reintento). Si sigue en `rc 1`, da `rc 2`, falta el
   script o la variable: `ficha: no validada (<causa>)` en `## Cierre`, y se
   sigue.
6. `<PRIVACIDAD>`.
7. Forma del log, exento de pre-registro:
   `bash -c 'L=50_documentacion/encargos/202612/20261216_olas_directorio/50_log.md; ls -l "$L" | cut -c1-10; wc -l < "$L"; head -1 "$L"; tail -c 1 "$L" | wc -l | tr -d " "; for p in "^### FASE" "^esperado:" "^- faltante: esperado de" "^obtenido:" "^## J"; do command grep -c "$p" "$L"; done | paste -sd " " -'`:
   `head -1` igual a `---`, salto de línea final `1`, `^### FASE` igual a 4
   (FASE 0, T1, T2, FASE R), `^## J` igual a 1 y paridad
   `esperado:` + faltantes = `obtenido:`. Después,
   `bash -c 'Rscript --no-init-file "${HERRAMIENTAS_DEV_PATH:?}/encargos_autonomos/medir.R" --revisar=50_documentacion/encargos/202612/20261216_olas_directorio/50_log.md; echo "rc $?"'`
   como `dato:`.
8. `git add --` del log y de cada `<A>/50_*.txt` creado por el encargo que no
   esté versionado (`50_0_entorno.txt` ya entró en `docs(encargo)`, salvo tras
   la detención 1), por su nombre,
   nunca la carpeta ni un glob; `<IDX> --repo=. --escribir` y `git add --` del
   índice si cambió; `<STAGED>` igual a esa lista con `A` o `M`;
   `git commit -m "docs(log): olas_directorio" -- <lista>`. `docs(log)` no
   toca `40_salidas/`.
9. Estado de cierre.

## 8. Reporte final

- Primera línea: `ls -l` y `wc -l <` del log y el hash de `docs(log)`.
  Segundo bloque: el bloque J. Después: los commits, las líneas `<OLAS r>`,
  `<VISTA r>`, `<TEXTOS r>` y `<MOTOR r>`, 🔒2, 🔒3 y 🔒4 medidos otra vez
  después de `docs(log)` (🔒1 se cita de FASE R: `docs(log)` no toca
  `40_salidas/`) y lo que falló o sorprendió (si nada, decirlo).
- Si una tarea quedó congelada después de su `git apply`, el reporte lista
  sus archivos modificados sin commit y dice que restaurarlos es decisión del
  titular; el encargo no los restaura.
- Bloque 80/20, antes de la última línea: la salida estándar, literal, de
  `Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/98_indexar_encargos.R" --repo=. --resumen=50_documentacion/encargos/202612/20261216_olas_directorio/50_log.md`,
  corrida después de `docs(log)`; si falla, `bloque 80/20: no derivado (<causa>)`.
- Para el titular, sin comandos: la revisión visual de
  `40_salidas/trayectorias_traspasos.html` (el rótulo del referente con
  «1.309 se traspasan entre 2027 y 2029 · 7 en comunas con traspaso
  postergado», que es más largo, en la leyenda a 1280 px y a 375 px; el
  tooltip del referente; la nota metodológica del referente; la cohorte 2027
  con 9 unidades) y de `40_salidas/motor_comparacion.html` (un SLEP de 2027 en
  el filtro); después, la copia de los dos a `docs/` y el push, que este
  encargo no hace.
- Última línea, literal:

  ```text
  → Sesión redactora: lee completo `50_documentacion/encargos/202612/20261216_olas_directorio/50_log.md` (commit docs(log) <hash>, <N> líneas) antes de evaluar y escribe su evaluación en `50_documentacion/encargos/202612/20261216_olas_directorio/50_evaluacion.md`. Este reporte es un resumen y no reemplaza al log.
  ```

## 9. Exclusiones

- El retiro de `dim_slep_comunas.csv` y su fila en
  `50_datos_versionados_autorizados.md`: queda versionado y sin uso; lo retira
  la ordenación (D37-5).
- La plantilla del motor, la tipografía, `renv.lock` y la regeneración de la
  suite: `documentar.R` cambia solo su texto, y la suite se regenera en otra
  sesión (fuente: traspaso v36 §11, pendiente 4, Q-89).
- Los comentarios de CSS de la plantilla de la vista que citan «Valle
  Diguillín (comunas que se traspasan en 2027)» como caso de ancho: explican
  una medida de diseño, no una cifra. La frase de la nota de las cohortes
  sobre un Servicio Local vigente que recibe comunas en una ola posterior
  describe la regla general, aunque con el directorio de 2026-11-26 no hay
  casos (fuente: `36_funciones_trayectorias.R`, comentario de
  `SEP_ID_FUTURO` tras el parche). Y la frase de `documentar.R` sobre la
  regla de filas, anterior a D36-1 (fuente: `documentar.R` L158): queda para
  la próxima regeneración de la suite.
- La distinción entre traspasos de enero y de julio de 2027, y la consulta
  sobre Santo Domingo a quien mantiene el directorio (decisión, «Riesgos»).
- La regla D37-1 en `slep_central_datos` (su encargo E3d) y en el resto de la
  cartera: otras sesiones.
- La simbología de 2014 (H37-1 de las notas de traspaso de esta sesión): otra
  decisión.
- Los demás pendientes del traspaso v36 §11: la mirada del pie del modal
  (pendiente 1, cerrado por la sesión redactora con Pages encendido), el clon
  del Mac (pendiente 2, la sesión es en Windows), Simce 2026 (pendiente 3,
  bloqueado hasta 2027), el glosario de la suite (pendiente 4, Q-89) y los
  pendientes del kit (pendiente 5, sesión del kit) (fuente: traspaso v36 §11).

## 10. Sondas y parches

Los archivos van depositados en `<A>`; el encargo los lee, los corre o los
aplica, no los escribe. Las sondas abren con la guarda de locale; cada una
valida lo que lee (`stopifnot` sobre sus argumentos, sobre las comunas y los
años de la fuente de olas o sobre el bloque de datos que extrae de un HTML).
Líneas esperadas de H3:

```text
81b4deb1d12c0718cc29d6bdf328d3e0 af935ff44f7f8133a61b55024fabf28c 7bfd8e067f10c8e654048bbe1b5c8269 d5a2ab076ee69d21a9f776131a50b6ce a8cd520f8160f57a9b4f4e1309732cc5 5949c4577d29e71e2662ac957292de2a
840499bfdf63cdddc2ee5adc05302729 312e4cb19730f8d11f5dffe83febc248
```

| Archivo | Uso | md5 |
|---|---|---|
| `50_0_entorno_esperado.txt` | claves esperadas de la sonda de entorno (FASE 0) | `81b4deb1d12c0718cc29d6bdf328d3e0` |
| `50_T1_parche.txt` | T1: `git apply` | `af935ff44f7f8133a61b55024fabf28c` |
| `50_T2_parche.txt` | T2: `git apply` | `7bfd8e067f10c8e654048bbe1b5c8269` |
| `50_sonda_motor_igual.R` | `<MOTOR f>`; con `plantar`, control de FASE R | `d5a2ab076ee69d21a9f776131a50b6ce` |
| `50_sonda_olas.R` | `<OLAS f>` y `<OLAS_CSV>`; con `plantar`, control de FASE R | `a8cd520f8160f57a9b4f4e1309732cc5` |
| `50_sonda_vista.R` | `<VISTA f>`; con `plantar`, control de FASE R | `5949c4577d29e71e2662ac957292de2a` |

Medición de la sesión redactora: las de §1, con `nanoparquet::read_parquet`
en lugar de `arrow::read_parquet` (el contenedor no tiene `arrow`).

## Anexo de auditoría de redacción
- Nivel: 2 (puntaje 3: C1, C8; según puntaje)
- Rondas: 2 de 3 (ronda 1: conformidad y criterios, técnico, simulación; ronda 2: los tres revisores nuevos, sobre la versión con parches)
- Capa 1: auditar_borrador premisas 0, cifras 0, bloques 0, bash 0, secretos 0, no_reejecutables 0; --anexo código 0; corrió sobre la versión que se entrega
- Decisiones de la sesión entregadas a los revisores: D37-1, D37-5, D37-6, R-28, foco 3
- Ronda 1: BLOQUEA 8, CORREGIR 18, MENOR 19
- Ronda 2: BLOQUEA 0, CORREGIR 7, MENOR 25
- Abiertos: BLOQUEA 0, CORREGIR 0, MENOR 2
- MENOR abiertos: 2 (con `vig` y sin `olas`, la plantilla escribiría «0 por traspasar · 1.316 en comunas con traspaso postergado», un caso que no ocurre con `incluir_futuras = TRUE`; R6 fija el texto en plural y vale con `ESPERADO_REF_SIN_OLA` mayor que 1)
- Puntos de elección resueltos (niveles 2 y 3): reparación en FASE R (ninguna, §0 Topes); destino de `- duda:` (§0.1 regla 0); H2 del kit (no detiene); `<TRAY T1>` igual a `<TRAY f0>` (§0.1 regla 2); residual de FASE 0 tras `docs(encargo)` (§0.1 regla 7); `50_0_entorno.txt` en la detención 1 (§0.1 regla 1 y §7 paso 8); `tr -d "\r"` en el md5 de FASE R (literal); `intervenciones_humanas` (0); par del paso 1 y punto (13) de FASE L (§7 paso 1); `encargo_md5` tras la detención 1 (medido); archivo de fallas (`<FALLAS f>`); líneas citadas de los archivos (reemplazadas por parches)
- Límite declarado: el contenedor de la sesión redactora no tiene `arrow`, `V8`, `fs` ni `chromote`; la simulación del paso 36 reprodujo byte a byte la vista de `1996d6e`, y R2, R4, R6, R7, FC1, FC2, D10, D10c y el build completo (pasos 30 a 33) se miden en la estación; la copia de los intermedios de la simulación trae un `sleps_chile.parquet` de 2.337 filas, anterior a `<EXP1>` (la estación tiene 3.057), y la simulación equivale a la estación porque `leer_insumos_trayectorias()` deja fuera los años de `OLAS_FUTURAS`, que son la diferencia
- Condición de la sesión: completa

| criterio | caso plantado | dispara | no dispara en falso |
|---|---|---|---|
| Olas y referente desde el directorio (`<OLAS>`) | `50_sonda_olas.R ... plantar`: la primera comuna de 2027 pasa a 2028 | sí (`9/13/13` y `378/523/408`, sesión redactora) | sí (con `dim_slep_comunas.csv` reproduce las cifras de la batería de `1996d6e`) |
| Vista escrita (`<VISTA>`) | `50_sonda_vista.R ... plantar`: `vig` + 1 | sí (`vig 1317` sobre la vista simulada de T1 y sobre la de `1996d6e`, sesión redactora) | sí (sin plantar, `vig 1316` en las dos) |
| 🔒1 motor (`<MOTOR>`) | `50_sonda_motor_igual.R ... plantar`: un `n_estab` + 1 | sí (`motor_igual: FALSE`, sobre una copia del motor de la estación, sesión redactora) | sí (`motor_igual: TRUE` del motor consigo mismo) |
| 🔒1 intermedios (`<MD5S>`) | sin caso plantado: el md5 cambia con cualquier byte; la re-derivación de FASE R los recalcula con `tools::md5sum` | sí | sí (en `<EXP1>`, iguales en cuatro fases) |
| 🔒2 `<ATRIB>` | un commit con `Co-Authored-By: Claude` en un repositorio de prueba | sí (`1 0`, sesión redactora) | sí (`0 0` sobre los commits de `<EXP1>`) |
| 🔒3 alcance (`--name-status` con `tr`) | un archivo agregado y uno modificado en un repositorio de prueba | sí (`A nuevo.txt#M f.txt`, sesión redactora) | sí (sin cambios fuera de la lista, en el mismo repositorio de prueba) |
| 🔒4 `docs/` y `20_insumos/` | un cambio sin commit en `docs/` en un repositorio de prueba | sí (`0` y `1`, sesión redactora) | sí (`0` y `0` sin cambios) |
| Parches (`git apply --check`, `<BASE>`, `--numstat`) | el parche de T1 sobre una copia con un byte cambiado en la línea 30 | sí (`--check` rechaza con `rc 1`, sesión redactora) | sí (aplica sobre la copia de `1996d6e` y deja los md5 de §1) |
| Textos de la interfaz (`<TEXTOS>`, A36-1) | la vista de `1996d6e`, sin los textos nuevos | sí (`js 0 nota 0`) | sí (`js 1 nota 1` sobre la vista simulada de T1) |
| Mensaje del directorio en el build | el build simulado de `1996d6e`, que no lo imprime | sí (0 líneas, sesión redactora) | sí (1 línea en el build simulado de T1) |
| Cifras de la batería (C1, C5, R3, R5, R8) | cada prueba trae su control plantado (R1, R5, R7 y R8 con uno de más) | sí (controles internos, simulación) | sí (PASA en la simulación de T1; con los esperados y datos viejos, 35 de 35 en `<EXP1>`) |
| `<TRAY>` (T1 cambia la vista; T2 no) | la vista de T1 contra la de `1996d6e` | sí (`e9233256…` contra `e0681b9e…`, simulación) | sí (la simulación de `1996d6e` repite `e0681b9e…`, el md5 de la estación) |
| Estado de los parches (`--check --reverse`) | el parche no aplicado | sí (`rc 1`, repositorio de prueba) | sí (`rc 0` con el parche aplicado) |
| `<ARBOL>`, `<PRECOMMIT>` y `<STAGED>` | la detención 1 antes y después del `git add` | sí (`6` y `10`, repositorio de prueba) | sí (`1`, `1` y `0` en FASE 0, T1 y T2; los literales de §4 y §5 salen tal cual en el repositorio de prueba) |
| `<PRIVACIDAD>` | una línea con una ruta de usuario de Windows agregada al log | sí (`rc 0`, repositorio de prueba) | sí (`rc 1` y `rc 1` sin ella, sobre el log y los `.txt` de `<A>`) |
| Líneas `Resultado:` y `FALLA` de `<VTRAY>`/`<VMOTOR>`, y `<FALLAS>` | un archivo de salida con una prueba en FALLA que trae un número de 5 dígitos | sí (el filtro deja `R8     FALLA`; `<FALLAS>` escribe 1 línea con `<n>` en lugar del número, sesión redactora) | sí (con todas en PASA, solo la línea `Resultado:`) |
| R6 y R7 (textos armados en Chrome) | la misma leyenda con uno más de los que siguen municipales; el tooltip con un cerrado de más | sí (funciones de la batería sobre los textos de `node`, sesión redactora) | sí (PASA sobre esos textos) |
