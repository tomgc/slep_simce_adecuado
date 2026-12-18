# Encargo · Pestaña «Avances y alertas» del motor

> Léelo completo, hasta el anexo de auditoría, antes de la llamada de
> `mktemp` (§4 paso 0). La primera llamada es la herramienta de lectura sobre
> este archivo; ninguna llamada a la shell antes de la de `mktemp`.

## 0. Encabezado de contrato

- **Fecha de depósito:** 2026-12-18 (fuente: fecha de la sesión redactora, `TZ=America/Santiago`).
- **Meta:** que el motor tenga la pestaña «Avances y alertas» aprobada por el
  titular (D37-9). Las reglas (percentil dentro del GSE, foco de apoyo,
  alertas, avances y excluidos) y las cifras del resumen se calculan en R, en
  `10_utils/10_alertas.R` nuevo, con su prueba `.tests_alertas()`, y viajan en
  un bloque `alertas` nuevo del JSON del motor; ningún otro bloque cambia. La
  pestaña entra al menú del sitio (`#alertas`), con su franja de territorio y
  nivel, el resumen en párrafos, las tarjetas que filtran la tabla, la columna
  gráfica, la descarga CSV y el panel de uso. El selector de nivel dice
  «Básica» y «Media» en las tres pantallas del motor (la vista de
  trayectorias conserva su selector). La batería del motor suma M14, M15 y
  M16 (16 pruebas; fuente: §1) y M4 mide también `#alertas`. Se corrige el
  comentario «94 %» de la vista. Los cambios vienen como dos parches
  verificados por la sesión redactora (§1). Commits locales; **sin push y sin
  copiar a `docs/`** (§8).
- **MODO:** autónomo, todo en este turno. **Subagentes: no se admiten.**
- **EJECUCIÓN:** celda C-COD; modelo claude-opus-5-5; esfuerzo high; orquestación secuencial; subagentes 0, total 0.
- **ESTIMACIÓN:** sin base (n < 5) (fuente: `50_documentacion/activa/50_calibracion_encargos.md` del kit, celda C-COD con menos de 5 encargos medidos).
- **AUDITORÍA DE REDACCIÓN:** nivel 2 (puntaje 3: C1, porque el motor publica
  cifras nuevas; C8, por tocar `30_procesamiento/` y `10_utils/`); anexo al
  final.
- **EXPEDIENTE:** `50_documentacion/encargos/202612/20261218_avances_y_alertas` · **ORIGEN:** ninguno (no es reemisión).
  `<EXP>` es la ruta del expediente, `<A>` es `<EXP>/anexos` y el log es
  `<EXP>/50_log.md`. `<EXP2>` es
  `50_documentacion/encargos/202612/20261218_simbologia_2014`, el encargo
  anterior, del que este copia la forma (fuente: `git log` y lectura de su
  `50_log.md` por el puente, sesión redactora, commit `74327d6`). `<PROT>` es
  `$HERRAMIENTAS_DEV_PATH/encargos_autonomos/encargo_autonomo_claude_code_v1.md`
  (v1.16), que se lee solo donde este encargo remite y después de la llamada de
  rutas; la ficha del log es su §4.4. `<IDX>` es
  `$HERRAMIENTAS_DEV_PATH/encargos_autonomos/98_indexar_encargos.R`. `<TMP>` es
  `${TMPDIR:-${TEMP:?}}`. `<DEC>` es
  `50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md`.
- **ENTORNO:** Claude Code en la estación Windows del titular
  (`estacion_windows`), Git Bash, lanzado en la raíz de `slep_simce_adecuado`
  (`C:\GitHub\slep_simce_adecuado`). **Presencia del titular:** presente de
  punta a punta; sin FASE −1. **Red:** ninguna; ningún `fetch`, `pull` ni
  `push`. Todo comando de más de una línea va a un archivo
  `<TMP>/simce_s37d_<qué>.sh` escrito con la herramienta de escritura,
  terminado en salto de línea, normalizado con `sed -i "s/\r$//" <archivo>` y
  corrido con `bash <archivo>`. **Una llamada por medición y una por lectura**;
  las excepciones son H1 y H3, cuyos comandos de solo lectura de una línea van
  juntos en `<TMP>/simce_s37d_h1.sh` y `<TMP>/simce_s37d_h3.sh`, con una
  salida por línea. **Nunca un heredoc, tampoco para anexar al log, y nunca
  `sed -i` sobre el log ni sobre archivos del repo:** el log se escribe y edita
  solo con las herramientas de escritura y edición, y los archivos de T1 y T2
  cambian solo con el `git apply` de su parche. Todo `grep` va como
  `command grep`. Toda salida de `Rscript` que se compara pasa por
  `tr -d "\r"`. `<BUILD>`, `<VMOTOR>` y `<VTRAY>` se corren con el tiempo
  máximo de la herramienta Bash (600000 ms). Los comandos de §0.0 se
  transcriben tal cual desde sus bloques y en el log se citan por su nombre.
  El log nombra las rutas de `<TMP>` como
  `"${TMPDIR:-${TEMP:?}}/simce_s37d_<qué>"`. **Fricciones conocidas:**
  `TZ=America/Santiago date -Iseconds` da `+00:00` en Git Bash, y se registra
  tal cual; en esta estación `Rscript` encuentra el bash de WSL antes que el de
  Git, y ningún paso hace que R llame a bash, salvo `sonda_entorno.R` y
  `medir.R --revisar`, que buscan el de Git por su cuenta; y `Rscript -e` corta
  la expresión en un `|`, por eso ningún comando de este encargo lleva `|`,
  `<`, `>` ni `&` dentro de `Rscript -e` (fuente: log de `<EXP2>`, FASE 0,
  FASE R y FASE L).
- **PRE-REGISTRO (desviación declarada de `<PROT>` §2.2 regla 4, igual que en
  `<EXP2>`):** este encargo no usa `medir.R` para medir. Los comandos con
  nombre llevan comillas anidadas y el build y las baterías superan su tope de
  100 s. Toda medición sigue la regla de la tanda aparte: su `esperado:` va en
  una edición del log distinta y anterior a la llamada que corre el comando,
  nunca en la misma tanda, y su `obtenido:` va después, literal. **En la
  práctica:** primero una edición del log con los `esperado:` del paso; en la
  respuesta siguiente, las llamadas que miden, una por respuesta; en la
  siguiente, la edición con los `obtenido:`. Los commits siguen la misma
  regla. Todo `esperado:` lleva su `obtenido:`, también el de un 🔒 que se
  juzga con mediciones anteriores (EP-04 de `<EXP2>`). FASE L corre
  `medir.R --revisar` solo como `dato:`. **Apertura y cierre de sección:** la
  línea es `dato: inicio <marca>` o `dato: fin <marca>`, con la marca sola y
  nada después en la línea (el validador no lee una marca con texto detrás).
  Toda cifra de una línea `dato:` se mide antes de escribirla (EP-01 de
  `<EXP2>`).
- **INSUMOS:** el árbol del repo en `HEAD` `64e3fdb` (§1); lo que la sesión
  redactora deposita en `<A>` con su md5 en H3: los parches `50_T1_parche.txt`
  y `50_T2_parche.txt`, las sondas `50_sonda_alertas.R` y
  `50_sonda_motor_bloques.R` y `50_0_entorno_esperado.txt`; `<DEC>`, que la
  sesión redactora deja sin versionar; los insumos que lee el build;
  `CLAUDE.md` local; `<PROT>`, `<IDX>`, `sonda_entorno.R` y `medir.R` del kit
  (solo lectura y ejecución, donde el encargo remite). Nada más.
- **POSICIÓN:** todo comando desde la raíz del repo. Los scripts del proyecto
  y las sondas corren con `Rscript <ruta>` sin `--vanilla` ni
  `--no-init-file` (el `.Rprofile` activa `renv`; fuente: log de `<EXP2>`,
  que corrió así); los instrumentos del kit,
  con `--no-init-file`. Los mensajes `[ locale ]` de la guarda van al log solo
  como `dato: [ locale ] <n> líneas`, con `<n>` contado antes; los comandos de
  §0.0 ya los filtran.
- **Conteos:** toda comparación de un conteo es numérica (`| tr -d ' '`);
  `grep -c` con 0 coincidencias imprime `0` y sale con `1`, que no es falla.
  `<MD5 ruta>` es `bash -c 'md5sum "<ruta>" | cut -d" " -f1'`. Toda cifra sobre
  datos sale de `Rscript` o de la batería. Una medición sin esperado va como
  línea `dato:`.
- **ALCANCE:** en toda fase, además, `<TMP>` (prefijo `simce_s37d_`), el
  `tempdir()` de cada proceso R, `.git/`, los archivos de `40_salidas/` que el
  build escribe y `.gitignore` ignora y `<A>/50_<fase>_<qué>.txt`.
  **FASE 0:** el log, `<A>/50_0_entorno.txt` y el `git add` y el commit
  `docs(encargo)` del encargo y de los cinco archivos depositados en `<A>` más
  `50_0_entorno.txt`. **T1:** solo lo que cambia
  `git apply <A>/50_T1_parche.txt`: `10_utils/10_alertas.R` (nuevo),
  `10_utils/10_html.R`, `30_procesamiento/33_fragmento_sitio.html`,
  `30_procesamiento/33_generar_html.R`,
  `30_procesamiento/33_motor_template.html`,
  `30_procesamiento/33_verificar_motor.R` y
  `30_procesamiento/36_trayectorias_template.html`. **T2:** solo lo que cambia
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
- **PRUEBAS:** `<BUILD f>`, `<TAGREG f>`, `<TALERT f>`, `<VMOTOR f>`,
  `<VTRAY f>`, `<MD5S f>`, `<TRAY f>`, `<BLOQUES f>`, `<ALERTAS f>` y
  `<TEXTOS f>` (§0.0). Subconjunto por tarea, declarado: FASE 0 corre todas
  salvo `<TALERT>`, `<BLOQUES>` y `<ALERTAS>`, que necesitan el código o el
  motor de T1; T1 corre todas salvo `<TAGREG>`; T2 corre `<BUILD>`, `<MD5S>`,
  `<TRAY>` y `<TEXTOS>` (cambia solo documentación); FASE R corre todas.
- **PUNTO DE RETORNO:** FASE 0 commitea el encargo y los seis archivos de
  `<A>`, y registra `hash_inicial`. **Desviación declarada de `<PROT>` §2.5
  pasos 2 y 4 y §2.13.5 regla 2:** las sondas y los parches vienen
  depositados con su md5, como en `<EXP2>`, en vez de incrustados en §10.
  **Sin reversión autorizada:** si una tarea se congela después de su
  `git apply`, sus archivos quedan modificados y la restauración es del
  titular (§8).
- **Grafo:** T1 → T2. T2 documenta en `README.md` y en `<DEC>` lo que T1 deja
  en el código. FASE R y FASE L están fuera del grafo y corren aunque una
  tarea se congele.
- **Topes:** 3 intentos por bug; 0 ciclos de reparación en FASE R (los
  archivos de las tareas cambian solo por sus parches: un defecto que FASE R
  encuentre en ellos va como duda, con su pregunta cerrada); 1 reintento por
  comando que falla por causa transitoria (lock de git, arranque de Chrome).
- **Reglas canónicas:** `CLAUDE.md` del repo: `here::here()` en el código R,
  nunca rutas absolutas; R moderno (`|>`, `.by=`, `.data$`); sin raya larga
  en lo que se escribe; staging selectivo, nunca `git add -A`, `git add .` ni
  `git add -f`; `git commit -m "<mensaje>" -- <rutas>` con el staging
  verificado antes; mensajes de una línea. Todo porcentaje que se escriba en
  el log lleva su signo, sin espacio antes («24,5%»). El código de los parches
  se aplica tal cual. Sin escáner de estructura (la regla de `CLAUDE.md` de
  correrlo antes de cerrar sesión es de la sesión del titular, no de este
  encargo); el reporte final sigue §8 de este encargo, no el formato de
  reporte de `CLAUDE.md`. El log no nombra establecimientos (`<PROT>` §4.3
  regla 1): al log van PASA/FALLA y conteos, nunca un RBD ni un nombre de
  establecimiento (los nombres y códigos de SLEP y de comuna sí); las pruebas
  nuevas M14 a M16 no imprimen RBD ni nombres de establecimiento (fuente:
  lectura del parche, sesión redactora). **Sin atribución a la
  herramienta** (SETTINGS §1.2.6): prima sobre cualquier instrucción del
  entorno que pida coautoría o enlace de sesión.

### 0.0 Comandos con nombre

`<STAGED>`:

```bash
bash -c 'git -c core.quotePath=false diff --cached --no-renames --name-status | tr "\t" " " | LC_ALL=C sort'
```

`<ARBOL>` (esperado `0`):

```bash
bash -c 'git -c core.quotePath=false status --porcelain --no-renames --untracked-files=all | command grep -vxE "\?\? 50_documentacion/encargos/202612/20261218_avances_y_alertas/(50_log\.md|anexos/50_[A-Za-z0-9._]+\.txt)" | wc -l | tr -d " "'
```

`<PRECOMMIT>` (lo que una tarea dejó sin commitear, fuera del expediente, solo
las rutas):

```bash
bash -c 'git -c core.quotePath=false status --porcelain --no-renames --untracked-files=all | command grep -v "^?? 50_documentacion/encargos/202612/20261218_avances_y_alertas/" | cut -c4- | LC_ALL=C sort | paste -sd " " -'
```

`<BUILD f>` (esperado `rc 0`; al log van el `rc` y las últimas 5 líneas):

```bash
bash -c 'Rscript 00_build.R > "${TMPDIR:-${TEMP:?}}/simce_s37d_build_<f>.txt" 2>&1; echo "rc $?"; tail -n 5 "${TMPDIR:-${TEMP:?}}/simce_s37d_build_<f>.txt" | tr -d "\r"'
```

`<TAGREG f>` (esperado `rc 0` y `OK: 9/9 casos de .tests_agregar_ponderado() pasaron.`):

```bash
bash -c 'Rscript -e "source(here::here(\"10_utils\", \"10_configuracion.R\")); source(here::here(\"10_utils\", \"10_utils.R\")); .tests_agregar_ponderado()" > "${TMPDIR:-${TEMP:?}}/simce_s37d_tagreg_<f>.txt" 2>&1; echo "rc $?"; command grep -E "^OK: " "${TMPDIR:-${TEMP:?}}/simce_s37d_tagreg_<f>.txt" | tr -d "\r"'
```

`<TALERT f>` (la prueba de las reglas; esperado `rc 0` y
`OK: 16 casos de .tests_alertas() pasaron.`):

```bash
bash -c 'Rscript -e "source(here::here(\"10_utils\", \"10_configuracion.R\")); source(here::here(\"10_utils\", \"10_utils.R\")); source(here::here(\"10_utils\", \"10_alertas.R\")); .tests_alertas()" > "${TMPDIR:-${TEMP:?}}/simce_s37d_talert_<f>.txt" 2>&1; echo "rc $?"; command grep -E "^OK: " "${TMPDIR:-${TEMP:?}}/simce_s37d_talert_<f>.txt" | tr -d "\r"'
```

`<VMOTOR f>` (al log van el `rc`, la línea `Resultado:` y, de cada prueba en
FALLA, solo su id; si alguna falla, se corre además `<FALLAS f b>` con
`vmotor`):

```bash
bash -c 'Rscript 30_procesamiento/33_verificar_motor.R > "${TMPDIR:-${TEMP:?}}/simce_s37d_vmotor_<f>.txt" 2>&1; echo "rc $?"; tr -d "\r" < "${TMPDIR:-${TEMP:?}}/simce_s37d_vmotor_<f>.txt" | command grep -E "^Resultado:|^[A-Z][A-Za-z0-9]* +FALLA( |$)" | sed -E "s/^([A-Z][A-Za-z0-9]* +FALLA).*/\1/"'
```

`<VTRAY f>` (lo mismo, para la vista; si alguna falla, `<FALLAS f b>` con
`vtray`):

```bash
bash -c 'Rscript 30_procesamiento/36_verificar_trayectorias.R > "${TMPDIR:-${TEMP:?}}/simce_s37d_vtray_<f>.txt" 2>&1; echo "rc $?"; tr -d "\r" < "${TMPDIR:-${TEMP:?}}/simce_s37d_vtray_<f>.txt" | command grep -E "^Resultado:|^[A-Z][A-Za-z0-9]* +FALLA( |$)" | sed -E "s/^([A-Z][A-Za-z0-9]* +FALLA).*/\1/"'
```

`<FALLAS f b>` (solo si `<VMOTOR f>` o `<VTRAY f>` trae alguna FALLA; `<b>` es
`vmotor` o `vtray`: escribe en `<A>/50_<f>_<b>_fallas.txt` la línea completa
de cada prueba en FALLA, con toda secuencia de 4 a 9 dígitos y todo número
tras «RBD » o «rbd=» cambiados por `<n>` para que no lleve un RBD, e imprime
cuántas líneas escribió):

```bash
bash -c 'tr -d "\r" < "${TMPDIR:-${TEMP:?}}/simce_s37d_<b>_<f>.txt" | command grep -E "^[A-Z][A-Za-z0-9]* +FALLA( |$)" | sed -E "s/(RBD |rbd=)[0-9]+/\1<n>/g; s/[0-9]{4,9}/<n>/g" > 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_<f>_<b>_fallas.txt; wc -l < 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_<f>_<b>_fallas.txt | tr -d " "'
```

`<MD5S f>` (md5 de los seis intermedios, en una línea; ninguna tarea los
cambia):

```bash
bash -c 'cd 40_salidas/intermedios && md5sum simce_rbd.parquet simce_comunal.parquet comunas_chile.parquet establecimientos_chile.parquet slep_cc_establecimientos.parquet sleps_chile.parquet | cut -c1-12 | paste -sd " " -'
```

`<TRAY f>` (md5 de la vista escrita):

```bash
bash -c 'md5sum 40_salidas/trayectorias_traspasos.html | cut -d" " -f1'
```

`<BLOQUES f>` (copia el motor a `<TMP>` y compara su JSON, sin la fecha de
generación, con la copia de FASE 0, bloque por bloque; tres líneas unidas con
`|`):

```bash
bash -c 'cp 40_salidas/motor_comparacion.html "${TMPDIR:-${TEMP:?}}/simce_s37d_motor_<f>.html" && Rscript 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_sonda_motor_bloques.R "${TMPDIR:-${TEMP:?}}/simce_s37d_motor_f0.html" "${TMPDIR:-${TEMP:?}}/simce_s37d_motor_<f>.html" 2>&1 | tr -d "\r" | command grep -E "^bloques_(nuevos|quitados|cambiados) " | sed -E "s/ +$//" | paste -sd "|" -'
```

`<ALERTAS f>` (recuento independiente, en R base y sin `10_alertas.R`, de las
cifras del SLEP Costa Central y del país, frente a las del bloque `alertas`
del motor escrito; cinco líneas unidas con `|`):

```bash
bash -c 'Rscript 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_sonda_alertas.R 40_salidas/motor_comparacion.html 2>&1 | tr -d "\r" | command grep -E "^(indep_cc|motor_cc|indep_pais|motor_pais|coinciden) " | sed -E "s/ +$//" | paste -sd "|" -'
```

`<TEXTOS f>` (A36-1: los textos de la interfaz, buscados en los HTML escritos
como cadena de JavaScript; cuenta apariciones, no líneas. En el motor, en
orden: la entrada «Avances y alertas» del menú, la frase de apoyo de la
pestaña (texto JSX, con la tilde escapada como la deja el transpilado), el
nombre de las etiquetas cortas del selector de nivel y la expresión «peor
situación», que no debe aparecer. En la vista: la entrada del menú y el
comentario «94 %». Estas cinco líneas en `<TMP>/simce_s37d_textos.sh`,
corrido con `bash`):

```bash
m=40_salidas/motor_comparacion.html
v=40_salidas/trayectorias_traspasos.html
n() { command grep -oF "$1" "$2" | wc -l | tr -d " "; }
echo "motor $(n 'data-vista="alertas" href="#alertas"' "$m") $(n 'reconocer lo que mejor\xF3' "$m") $(n 'ETIQUETA_NIVEL_CORTA' "$m") $(n 'peor situaci' "$m") vista $(n 'href="index.html#alertas"' "$v") $(n '94 %' "$v")"
true
```

`<BASE f>` (md5 de los siete archivos existentes que cambian los parches, en
una línea, en el orden de §1):

```bash
bash -c 'md5sum 10_utils/10_html.R 30_procesamiento/33_fragmento_sitio.html 30_procesamiento/33_generar_html.R 30_procesamiento/33_motor_template.html 30_procesamiento/33_verificar_motor.R 30_procesamiento/36_trayectorias_template.html README.md | cut -c1-32 | paste -sd " " -'
```

En los bloques, `<f>` se reemplaza por la fase: `f0` en FASE 0, `T1` o `T2` en
las tareas y `r` en FASE R; `<b>`, por `vmotor` o `vtray`. Ninguna otra letra
de los bloques se toca (`motor_f0`, `-f1` y el `<n>` de `<FALLAS>` son
literales). En el log, los comandos se citan por su nombre con la fase
(`<BUILD T1>`). Los bloques de `<MD5S>`, `<TRAY>`, `<ALERTAS>`, `<TEXTOS>` y
`<BASE>` no llevan `<f>`: ahí la fase solo distingue la medición en el log, y
`pre` es la de `<MD5S pre>`, medida en FASE 0 antes de `<BUILD f0>`.

`<ATRIB>` (esperado `0 0`):

```bash
bash -c '{ git log --format=%B 64e3fdb..HEAD | awk -v p="^[[:space:]]*(co-authored-by:.*(claude|anthropic)|claude-session:|(🤖[[:space:]]*)?generated with .?claude)" "tolower(\$0) ~ p" | wc -l | tr -d " "; git log --format="%ae%n%ce%n%an%n%cn" 64e3fdb..HEAD | command grep -ciE "anthropic|claude"; } | paste -sd " " -'
```

`<PRIVACIDAD>` (FASE L; esperado `rc 1` dos veces; revisa el log y los
`.txt` que crea el encargo, no los anexos depositados, porque el parche de T1
trae las rayas largas de §1):

```bash
bash -c 'A=50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos; F="50_documentacion/encargos/202612/20261218_avances_y_alertas/50_log.md $(ls $A/50_0_entorno.txt $A/50_R_inventario.txt $A/50_*_fallas.txt 2>/dev/null)"; command grep -nE "/[U]sers/|/[h]ome/|[A-Za-z]:[\\/][U]sers|/c/[U]sers|[~]/|$(printf "\342\200\224")" $F; echo "rc $?"; command grep -nE "[0-9]{1,2}\.?[0-9]{3}\.?[0-9]{3}-[0-9kK]" $F; echo "rc $?"'
```

### 0.1 Regla de detención

0. **Dudas:** toda `- duda:` va solo en `## Cierre`; en la sección de una
   fase, la misma duda va como viñeta sin prefijo bajo **Dudas:** (`<PROT>`
   §4.1).
1. **FASE 0:** `mktemp`, el testigo, H1, el árbol, H3, `<BASE f0>`, los
   `git apply --check`, los `git apply --numstat`, `<BUILD f0>`,
   `<TAGREG f0>`, `<VTRAY f0>`, `<TEXTOS f0>` o `<TRAY f0>` distintos de lo
   esperado → detén la sesión sin `docs(encargo)`. Sin log (falló `mktemp`, el
   testigo o la creación del log), la sesión termina con el reporte. Con log,
   T1, T2 y FASE R escriben su sección con
   `Estado: no ejecutada (detención 1)` u `omitida (detención 1)`; FASE L mide
   🔒2 a 🔒4 en `## Cierre` (🔒2 sobre el rango `64e3fdb..HEAD`, sin commits,
   esperado `0 0`; 🔒3 con esperado vacío) y 🔒1 va `no_medible`, que no
   cuenta como pasa (con los otros tres en PASA,
   `invariantes: {pasa: 3, total: 4}`); el `<ARBOL>` de FASE L paso 1 espera
   `4` (el encargo, las dos sondas y `<DEC>`, sin versionar; los `.txt` de
   `<A>`, parches incluidos, quedan fuera por el filtro de `<ARBOL>`), u `8` si
   la detención ocurrió después del `git add` de FASE 0 paso 4 (las siete
   rutas en el índice más `<DEC>`); FASE L cierra con
   `hash_inicial: no_medible` y `hash_final` `64e3fdb`, mide `encargo_md5` y
   copia el anexo a `auditoria_redaccion` si la detención fue antes del
   paso 3, y su `docs(log)` versiona además el encargo, los cinco archivos
   depositados en `<A>` y cada `<A>/50_0_*.txt` y `<A>/50_f0_*.txt` que
   exista (por su nombre).
   `<VMOTOR f0>` distinto de lo esperado no detiene: queda como línea base;
   su duración va como `dato:`, y si pasa de 400 s, una `- duda:` antes de T1
   (con T1 la batería tarda unos 40 s más; fuente: simulación de §1). La
   sonda de entorno distinta de lo esperado tampoco detiene: va como
   `- duda:` con la clave que difiere. `<MD5S f0>` distinto de `<MD5S pre>`
   tampoco detiene: va como `- duda:`.
2. **T1:** el `git apply --check`, el `git apply`, `<BASE T1>`, el md5 de
   `10_utils/10_alertas.R`, `<BUILD T1>`, `<TALERT T1>`, `<MD5S T1>`,
   `<BLOQUES T1>`, `<ALERTAS T1>`, `<TEXTOS T1>`, `<VMOTOR T1>` o
   `<VTRAY T1>` distintos de lo esperado → T1 se congela sin commit y T2 queda
   `no ejecutada`. Sus archivos quedan como están, van como `- duda:` en
   `## Cierre` y FASE L no los toma. `<TRAY T1>` distinto de su hipótesis no
   detiene si es distinto de `<TRAY f0>`: va como `- duda:`; igual a
   `<TRAY f0>` (la vista no cambió) congela T1. Si falla una batería, sus
   pruebas en FALLA van por id al log y su detalle, con `<FALLAS T1 b>`, a
   `<A>/50_T1_<b>_fallas.txt`.
3. **T2:** el `git apply --check`, el `git apply`, `<BASE T2>`, `<BUILD T2>`,
   `<MD5S T2>`, `<TRAY T2>` o `<TEXTOS T2>` distintos de lo esperado → T2 se
   congela sin commit; sus archivos quedan en el árbol, van como `- duda:` en
   `## Cierre` y FASE L no los toma.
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
   `git apply --check`, `git apply --check --reverse` y `git apply --numstat`,
   que no aplican nada, `command grep`, `diff`, `sort`, `uniq`, `cut`, `awk`,
   `tr`, `paste`, `sed -n`, `sed -E` sin `-i`, `wc`, `ls`, `test`, `head`,
   `tail`, `date`, `md5sum`, `basename`, `echo`, `printf`, `pwd`,
   `bash <archivo>.sh` sobre los `.sh` de `<TMP>`, `bash -n`, `command -v`,
   `cygpath`, `cd` dentro de `bash -c` o de un subshell, y `for` y funciones
   dentro de los `.sh` de `<TMP>` y de los bloques de §0.0), `mktemp` con el prefijo `"${TMPDIR:-${TEMP:?}}/simce_s37d_"` y
   los de §0.0; escribir en `<TMP>` archivos `simce_s37d_*`, `sed -i` sobre
   ellos y `cp` hacia `<TMP>`; correr `Rscript` sobre scripts del repo, de
   `<A>` y de `<TMP>`. A `<A>` va solo lo que el encargo nombra y una salida
   de más de 30 líneas como `<A>/50_<fase>_<qué>.txt`, sin nombres de
   establecimientos ni RBD.
1. FASE 0: crear el log con la herramienta de escritura; la sonda de entorno
   del kit con su salida a `<A>/50_0_entorno.txt`; `<IDX> --validar=` y
   `<IDX> --resumen=` sobre el log de `<EXP2>` (solo `dato:`, para ejercer el
   permiso); las pruebas de su paso 2; el `git add` y el commit
   `docs(encargo): avances_y_alertas` de su paso 4.
2. T1 y T2: `git apply <A>/50_T<n>_parche.txt` (una vez, después de su
   `--check`); sus pruebas; el `git add` y el commit de §5.
3. FASE R: las pruebas y comandos de §6, sin commit. FASE L: `<IDX>` con
   `--validar` (más un reintento), una vez con `--escribir` y una vez con
   `--resumen`; `medir.R --revisar` sobre el log; el commit
   `docs(log): avances_y_alertas`.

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
trazabilidad de los cambios); ningún `|`, `<`, `>` ni `&` dentro de
`Rscript -e` (Windows corta la expresión; una expresión con ellos va como
script en `<TMP>`); ningún `git config` que escriba (la configuración es de
la estación); ni la memoria de la herramienta (el encargo corre en contexto
limpio).

### 0.3 Contrato de arranque (`<PROT>` §2.1 punto 8)

- **Lecturas previas:** antes de la primera llamada que escribe se admite
  leer este encargo con la herramienta de lectura (no se lista), `CLAUDE.md`,
  los archivos de los ALCANCE, los archivos de `<A>` y comandos de solo
  lectura sobre el repo, **una llamada por lectura** y sin agrupar `ls` con la
  lectura del encargo. `<PROT>` y el log de `<EXP2>` se leen después de la
  llamada de rutas. Las lecturas se listan después del testigo en
  `<TMP>/simce_s37d_lecturas.txt` y van como `dato:` a FASE 0, donde FASE R
  las juzga ADVIERTE.
- **Llamadas:** se nombran por lo que hacen. **Directorio:** la llamada del
  testigo comprueba la raíz; la siguiente, en otra respuesta, imprime a la
  terminal, nunca al log, `cygpath -w` de la raíz, de `<TMP>` y de
  `$HERRAMIENTAS_DEV_PATH`.
- **Pre-registro antes del log:** `mktemp`, testigo y rutas van como `dato:`
  con `(escrito después: paso 0)`. **Con el log abierto:** la regla de la
  tanda aparte de §0 PRE-REGISTRO, también para los commits.
- **Testigo:** la primera llamada a la shell es la de `mktemp` que pide el
  mensaje de lanzamiento (§4 paso 0), que crea un archivo vacío en `<TMP>`;
  la segunda, en otra respuesta, escribe `<TMP>/simce_s37d_testigo.txt`;
  luego lectura, edición y escritura con las herramientas sobre el testigo y
  `<TMP>/simce_s37d_lecturas.txt`.
- **Memoria y búsquedas:** sin leer ni escribir la memoria; búsquedas con
  `git grep` o `command grep` sobre rutas versionadas.
- **Aprobaciones:** los diálogos aprobados no son observables
  (`intervenciones_humanas` registra solo denegaciones y mensajes del
  titular; sin ninguno, `intervenciones_humanas: 0`). Una pausa por límite de
  uso se registra como fila `entorno` de tipo `pausa` (FE-01 de `<EXP2>`).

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

- `HEAD` y `origin/main` en `64e3fdb`, rama `main`; árbol limpio (fuente: `git log --oneline -1` y `git status --porcelain` con `GIT_OPTIONAL_LOCKS=0`, por el puente de solo lectura, sesión redactora, 2026-12-18). Se mide en H1 y en el árbol.
- Los siete archivos existentes que cambian los parches están en la estación con estos md5, en el orden de `<BASE>`: `be92384a5228f9ae07c02075f808d4d3 819300f8dac6f3c8b32a3672e88bba65 16fb9ddf424998113c58345864f327dc c8e97be7b96aa983cf71ba47b6243b85 6fd5940b9bed2572858b3057d2197ba5 ffce0079cb9ff6cc0b4ac519b539b44a a4efdbe89fe184ab0035c8071130e3aa`, los mismos de las copias sobre las que se hicieron los parches; `10_utils/10_alertas.R` no existe (fuente: `md5sum` sobre las copias que el puente trajo de la estación, sesión redactora). Se mide en `<BASE f0>`.
- **Los parches:** la sesión redactora hizo las ediciones sobre esas copias, en un repositorio de prueba, y sacó los parches con `git diff` (`git add -N` para el archivo nuevo); `git apply --check` de los dos pasa sobre un clon de la base, y `git apply --numstat` da `408 0 10_utils/10_alertas.R#2 2 10_utils/10_html.R#4 2 30_procesamiento/33_fragmento_sitio.html#13 1 30_procesamiento/33_generar_html.R#705 17 30_procesamiento/33_motor_template.html#225 8 30_procesamiento/33_verificar_motor.R#1 1 30_procesamiento/36_trayectorias_template.html` (T1) y `25 3 README.md` (T2). Después de aplicarlos, los md5 en el orden de `<BASE>` son `a8528a435bca2eae1aaa92e779e5c970 8cf07c5f167df6d8e90119bb0408beb1 8d7b3c98580fc397a91e767ea4329d49 af642b068ae647374b3b33efa80116ea b62d64fef73c746d5fac0a0c22bad53d 893107e8f2b7b84587221344e6a33e63 a4efdbe89fe184ab0035c8071130e3aa` tras T1 y `README.md` pasa a `c087a1f51295040f772379ccd96fff69` tras T2; `10_utils/10_alertas.R` queda con `028cda8aafda02596fdb9b1465c54036`; `git apply --check --reverse` de los dos pasa después de aplicarlos (fuente: `md5sum`, `git apply --numstat` y `git apply --check` en el clon, sesión redactora). Las líneas nuevas no traen rutas absolutas, `setwd(`, NBSP, CR ni espacios al final; las únicas rayas largas son la del encabezado de copyright, igual al de los demás scripts, y el «—» que el motor muestra para un dato faltante, como `fmtPct`. Los tres `.R` editados pasan `parse()` (fuente: `grep` y `Rscript` sobre los archivos editados, sesión redactora).
- **Qué cambia T1** (parche `50_T1_parche.txt`, que se lee completo antes de aplicarlo): `10_utils/10_alertas.R` nuevo, con `percentil_alertas()`, `clasificar_alertas()`, `resumir_alertas()`, `armar_alertas()` y `.tests_alertas()` (D37-9). `33_generar_html.R` lo carga y agrega al JSON el bloque `alertas`, sin tocar los demás. `33_motor_template.html` suma los estilos `.aa-*`, la pestaña (`AlertasSection` y sus funciones), la ruta `#alertas`, la ruta `#comparacion?rbd=…&nivel=…` desde el nombre de una fila, que se consume una vez, el territorio propio de la pestaña con el modal sin las pestañas Establecimiento y Grupo personalizado ni el filtro de dependencia (`soloTerritorios`), y las etiquetas cortas «Básica» y «Media» del selector de nivel. `33_fragmento_sitio.html` y `10_html.R` suman la entrada del menú y sus enlaces. `33_verificar_motor.R` suma M14, M15 y M16 y mide `#alertas` en M4. `36_trayectorias_template.html` cambia el comentario «94 %» por «94%» (fuente: lectura del parche, sesión redactora).
- **Simulación completa** (fuente: sesión redactora, en un contenedor con `V8`, `chromote` y Chrome, con `nanoparquet` en lugar de `arrow`, los pasos 31 a 36 sobre los auxiliares copiados de la estación y un mapa de comunas construido desde `simce_rbd.parquet` en lugar de `directorio_oficial_ee.csv`, que no sale de la estación): con la base, el build reproduce la vista de la estación byte a byte (`f8f031324e04e888f4d56c3787b37c10`). Con T1: `<TALERT>` da `OK: 16 casos de .tests_alertas() pasaron.`; los seis intermedios no cambian; `<BLOQUES>` da `bloques_nuevos alertas|bloques_quitados ninguno|bloques_cambiados ninguno`; `<ALERTAS>` da `indep_cc 60 15 13 3 7 8 1 2 3 13 19|motor_cc 60 15 13 3 7 8 1 2 3 13 19|indep_pais 3886 10.4 10.6|motor_pais 3886 10.4 10.6|coinciden TRUE`; `<TEXTOS>` da `motor 1 1 2 0 vista 1 0` (`motor 0 0 0 0 vista 0 1` con la base); la vista tiene md5 `da46d8aed288b76ccea9a9a89f48dbfd`; la batería del motor da 16 de 16 y la de la vista, 36 de 36. Los controles plantados de las sondas dan los literales de §6 paso 6. Del motor no hay md5 de referencia, porque el mapa de comunas de la simulación difiere del directorio; por eso `<BLOQUES>` compara contra la copia de FASE 0.
- **Cifras de la pestaña en la simulación** (fuente: la misma simulación, y la sonda `50_sonda_alertas.R`, que las recuenta en R base): SLEP Costa Central, los dos niveles: 15 de 60 establecimientos en foco de apoyo, 13 en 4° básico y 3 en 2° medio, 7 fuera del cálculo; tarjetas 8, 1, 2, 3, 13 y 19; en el país, 3.886 filas con avance o alerta y 10,4% y 10,6% en foco de apoyo. Son las cifras que el titular aprobó en el lienzo; con el corte estricto («bajo el percentil 20», menor que 0,20) no cambian, porque en 2024 y 2025 ningún percentil vale exactamente 0,20 (fuente: revisión técnica de la capa 2, medido sobre `simce_rbd.parquet`). En otros territorios cambian algunas, porque el lienzo ubicaba cada establecimiento con el directorio y la pestaña usa la comuna de su fila Simce más reciente (D37-9): difieren 61 combinaciones de territorio y nivel en los excluidos y 15 en el denominador o el cambio frente a 2024, en 8 regiones y 20 comunas, ninguna de Costa Central (fuente: comparación de las 1.221 combinaciones con las del arnés del lienzo, sesión redactora). M14 recorre las 1.221 combinaciones de territorio y nivel y M15 sus textos.
- La vista escrita tiene md5 `f8f031324e04e888f4d56c3787b37c10`, y en la estación `<TAGREG>` da `OK: 9/9 casos de .tests_agregar_ponderado() pasaron.`, la batería del motor 13 de 13 (en 107 segundos) y la de la vista 36 de 36 (fuente: `<TRAY r>`, `<TAGREG r>`, `<VMOTOR r>` y `<VTRAY r>` del log de `<EXP2>`, 536 líneas, leído completo por la sesión redactora). Se miden en FASE 0.
- Ni el expediente ni `<DEC>` calzan una regla de `.gitignore` (fuente: `git check-ignore -v` por el puente, sesión redactora, antes de depositar).

## 2. Decisiones

| Id | Decisión | Fuente |
|---|---|---|
| D37-9 | Pestaña «Avances y alertas»: criterios, territorios, excepciones a la regla de niveles y pruebas, cálculo en R y diseño, según `<DEC>` | titular, 2026-12-18 (propuesta y lienzo aprobados) |

**Trazabilidad** (decisiones de la sesión redactora, instrucciones vigentes
del traspaso v36 §12 y 🔒 aplicables):

| Origen | Dónde se aplica |
|---|---|
| D37-9 | T1 (`10_alertas.R`, generador, plantilla, menú y M14 a M16); T2 (`README.md` y `<DEC>`); `<TALERT>`, `<ALERTAS>`, `<BLOQUES>` y `<TEXTOS>`; §8 (revisión visual) |
| v36 §12 🔒 D36-1 (toda fila con niveles válidos entra al cálculo) | se mantiene: el percentil usa `fila_con_resultado()`, y 🔒1 exige que ningún intermedio ni bloque existente del motor cambie |
| v36 §12 🔒 D36-13 (modal de simbología) | sin cambio: 🔒1 (`<BLOQUES>`) y las pruebas M10 y M12 |
| v36 §12 🔒 mapa de hashes (D36-11) | no aplica: el encargo no reescribe registros |
| v36 §12 ✅ A36-1 (texto de la interfaz como cadena de JavaScript) | `<TEXTOS>` busca los textos en los HTML escritos; M14 a M16 los leen armados en Chrome |
| v36 §12 ✅ A36-3 (`git check-ignore` antes de escribir desde el puente) | sesión redactora: corrido sobre el expediente y `<DEC>` antes de depositarlos |
| Instrucción del titular del 2026-12-16 (el lanzamiento no nombra estación ni carpeta) | mensaje de lanzamiento; la estación y la carpeta siguen en §0 ENTORNO |
| v36 §12 ⚠️ PowerShell para el titular; sin git que escriba desde el puente; `GIT_OPTIONAL_LOCKS=0`; sin purga (D36-12) | sesión redactora (el puente solo leyó); el encargo no da comandos al titular |
| v35 §12 🔒 años sin rangos a mano (D35-19) | los años de la pestaña salen de los datos (`ALERTAS.anio`, `ALERTAS.anterior`, `anios_serie`); el parche no escribe años en la plantilla |
| v35 §12 🔒 familia `gobCL-sitio`; `suitedoc` fuera de `renv.lock` | sin cambio: la pestaña usa las variables de fuente del motor y no toca `renv.lock` |
| Reglas del titular de la sesión 37: nunca «peor situación»; todo porcentaje con su signo y sin espacio; el marcador cubre la frase con sentido; sin mayúsculas sostenidas ni « · » | textos de la pestaña; `<TEXTOS>` («peor situación» 0, «94 %» 0) y M15 |
| ERR-37-07 y ERR-37-08 de la sesión redactora (DE-01 y DE-02 de `<EXP2>`) | cada esperado de `<TEXTOS>` tiene seis cifras en todas sus apariciones; ningún `Rscript -e` lleva `|`, `<`, `>` ni `&` |

## 3. Invariantes (🔒)

| 🔒 | Qué y por qué | Comando | Esperado |
|---|---|---|---|
| 1 | La pestaña no cambia ninguna cifra existente: ningún intermedio y ningún bloque del JSON del motor salvo el nuevo `alertas` | `<MD5S r>`; `<BLOQUES r>` | `<MD5S r>` igual a `<MD5S f0>` en las seis columnas; con el parche de T1 en el árbol (T1 commiteada, o congelada después de su `git apply`), `<BLOQUES r>` igual a `bloques_nuevos alertas\|bloques_quitados ninguno\|bloques_cambiados ninguno`; sin el parche, `bloques_nuevos ninguno\|bloques_quitados ninguno\|bloques_cambiados ninguno` |
| 2 | Sin atribución: regla del titular (SETTINGS §1.2.6) | `<ATRIB>` | `0 0` |
| 3 | Solo cambian los archivos de T1 y T2, `<DEC>`, el expediente y el índice | `bash -c 'git -c core.quotePath=false diff --no-renames --name-status 64e3fdb HEAD \| tr "\t" " " \| command grep -v -e " 50_documentacion/encargos/202612/20261218_avances_y_alertas/" -e " 50_documentacion/encargos/50_indice_encargos.md$" \| LC_ALL=C sort \| paste -sd "#" -'` | completo: `A 10_utils/10_alertas.R#A 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md#M 10_utils/10_html.R#M 30_procesamiento/33_fragmento_sitio.html#M 30_procesamiento/33_generar_html.R#M 30_procesamiento/33_motor_template.html#M 30_procesamiento/33_verificar_motor.R#M 30_procesamiento/36_trayectorias_template.html#M README.md`; con T2 sin commit, las siete rutas de T1 (`A 10_utils/10_alertas.R` y las seis `M`, en ese orden); con T1 sin commit o tras la detención 1, vacío |
| 4 | Nada de publicación ni de datos: `docs/` y `20_insumos/` intactos | `bash -c 'git diff --name-only 64e3fdb HEAD -- docs 20_insumos \| wc -l \| tr -d " "; git status --porcelain -- docs 20_insumos \| wc -l \| tr -d " "'` | `0` y `0` |

**Nota:** los comandos y literales de esta tabla llevan `\|` por la tabla; al
transcribirlos, `\|` es `|`. La copia `simce_s37d_motor_f0.html` la deja
FASE 0 paso 2, antes de `<BLOQUES>`.

## 4. FASE 0

0. **`mktemp`** (la primera llamada a la shell):
   `bash -c 'mktemp "${TMPDIR:-${TEMP:?}}/simce_s37d_inicio_XXXXXX" > /dev/null && echo mktemp_ok'`
   → `dato:` (esperado `mktemp_ok`: `<TMP>` existe y se puede escribir; si no,
   la sesión termina con el reporte, sin log). **Testigo** (en la respuesta
   siguiente):
   `bash -c 'test "$(pwd -P)" = "$(cd "$(git rev-parse --show-toplevel)" && pwd -P)" && test -f 00_build.R && printf "testigo s37d\n" > "${TMPDIR:-${TEMP:?}}/simce_s37d_testigo.txt" && echo raiz_ok'`
   → `dato:` (esperado `raiz_ok`). **Rutas** (a la terminal, en la respuesta
   siguiente):
   `bash -c 'cygpath -w "$(pwd)"; cygpath -w "${TMPDIR:-${TEMP:?}}"; cygpath -w "${HERRAMIENTAS_DEV_PATH:-sin_kit}"'`.
   Lectura, edición (`testigo s37d` → `testigo s37d editado`) y escritura
   (`<TMP>/simce_s37d_lecturas.txt`).
1. Crea `<EXP>/50_log.md` con la herramienta de escritura: la ficha de
   `<PROT>` §4.4, el título `# Log · avances_y_alertas`, el encabezado de
   `<PROT>` §4 (con la línea `- **Grafo:** T1 → T2.`), el slot `## J. Juicio`
   con `(lo rellena FASE L)`, `## Registro por fase` y
   `### FASE 0: log, punto de retorno y línea base`, cuya primera línea es
   `dato: inicio <marca>` (la salida de
   `bash -c 'TZ=America/Santiago date -Iseconds'`, sola). La ficha nace con
   `expediente: 50_documentacion/encargos/202612/20261218_avances_y_alertas`,
   `repo: slep_simce_adecuado`, `protocolo: "v1.16"`, `origen: ninguno`,
   `inicio: <la misma marca>` y lo demás `null` hasta que se mide; `push: "no"`
   lo escribe FASE L.
2. Mide, **en este orden**, cada comando con su `esperado:` escrito antes, en
   otra tanda:
   - **H1** (los seis comandos en `<TMP>/simce_s37d_h1.sh`, una salida por
     línea): `basename "$(git remote get-url origin)" .git`;
     `git rev-parse --short HEAD`; `git rev-parse --short origin/main`;
     `git symbolic-ref --short HEAD`; `git stash list | wc -l | tr -d " "`;
     `git diff --cached --name-only | wc -l | tr -d " "`; esperado, en ese
     orden, `slep_simce_adecuado`, `64e3fdb`, `64e3fdb`, `main`, `0` y `0`.
   - **Árbol** (antes de la sonda de entorno, que crea `50_0_entorno.txt`):
     `bash -c 'git -c core.quotePath=false status --porcelain --untracked-files=all | LC_ALL=C sort'`,
     esperado exactamente:
     ```text
     ?? 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md
     ?? 50_documentacion/encargos/202612/20261218_avances_y_alertas/50_encargo.md
     ?? 50_documentacion/encargos/202612/20261218_avances_y_alertas/50_log.md
     ?? 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_0_entorno_esperado.txt
     ?? 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_T1_parche.txt
     ?? 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_T2_parche.txt
     ?? 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_sonda_alertas.R
     ?? 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_sonda_motor_bloques.R
     ```
   - **H3** (las dos líneas en `<TMP>/simce_s37d_h3.sh`; la primera, entre
     paréntesis, para que el `cd` no pase a la segunda):
     `(cd 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos && md5sum 50_0_entorno_esperado.txt 50_T1_parche.txt 50_T2_parche.txt 50_sonda_alertas.R 50_sonda_motor_bloques.R | cut -c1-32 | paste -sd " " -)`
     y `md5sum 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md | cut -c1-32`;
     esperado, las dos líneas de §10.
   - **H2:**
     `bash -c 'command -v Rscript >/dev/null && test -n "${HERRAMIENTAS_DEV_PATH:-}" && test -f "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/98_indexar_encargos.R"; echo $?'`
     esperado `0` (distinto va como `- duda:`, no detiene).
   - **`<BASE f0>`:** esperado la línea de md5 de la segunda premisa de §1; y
     `bash -c 'test -e 10_utils/10_alertas.R; echo $?'` esperado `1`.
   - **Parches:**
     `bash -c 'git apply --check 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_T1_parche.txt; echo "rc $?"; git apply --check 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_T2_parche.txt; echo "rc $?"'`
     esperado `rc 0` y `rc 0`; después
     `bash -c 'git apply --numstat 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_T1_parche.txt | tr "\t" " " | paste -sd "#" -; git apply --numstat 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_T2_parche.txt | tr "\t" " "'`
     esperado, en dos líneas, los dos numstat de la tercera premisa de §1.
   - **Entorno:**
     `bash -c 'Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/sonda_entorno.R" --variables=HERRAMIENTAS_DEV_PATH,CLAUDE_CODE_EFFORT_LEVEL,CLAUDE_CODE_SUBAGENT_MODEL --esperado=50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_0_entorno_esperado.txt > 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_0_entorno.txt 2>&1; echo "rc $?"; tail -n 1 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_0_entorno.txt | tr -d "\r"'`
     esperado `rc 0` y `comparadas: 8 | difieren: 0`; los valores medidos de
     `claude` y de `var.CLAUDE_CODE_SUBAGENT_MODEL` en ese archivo van como
     `dato:`.
   - **Indexador:**
     `bash -c 'Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/98_indexar_encargos.R" --repo=. --validar=50_documentacion/encargos/202612/20261218_simbologia_2014/50_log.md > /dev/null 2>&1; echo "rc $?"'`
     y
     `bash -c 'Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/98_indexar_encargos.R" --repo=. --resumen=50_documentacion/encargos/202612/20261218_simbologia_2014/50_log.md > /dev/null 2>&1; echo "rc $?"'`
     como `dato:` (solo ejercen el permiso).
   - **Línea base:** `<MD5S pre>` como `dato:`; `<BUILD f0>` esperado `rc 0`;
     `<TAGREG f0>` esperado `rc 0` y
     `OK: 9/9 casos de .tests_agregar_ponderado() pasaron.`; `<MD5S f0>` como
     `dato:` (es la línea base de 🔒1; distinto de `<MD5S pre>` va además como
     `- duda:`); `<TRAY f0>` esperado `f8f031324e04e888f4d56c3787b37c10`;
     después
     `bash -c 'cp 40_salidas/motor_comparacion.html "${TMPDIR:-${TEMP:?}}/simce_s37d_motor_f0.html" && echo ok'`
     esperado `ok`; `<TEXTOS f0>` esperado `motor 0 0 0 0 vista 0 1`;
     `<VMOTOR f0>` esperado `rc 0` y
     `Resultado: 13 pruebas, 13 pasan, 0 fallan` (seguido de la duración, que
     no se compara); `<VTRAY f0>` esperado `rc 0` y
     `Resultado: 36 pruebas, 36 pasan, 0 fallan`.
3. `<MD5 <EXP>/50_encargo.md>` → `encargo_md5`; el anexo de auditoría a la
   clave `auditoria_redaccion`.
4. Con su `esperado:` antes: `git add --` del encargo y de los seis archivos
   de `<A>` (`50_0_entorno.txt`, `50_0_entorno_esperado.txt`,
   `50_T1_parche.txt`, `50_T2_parche.txt`, `50_sonda_alertas.R` y
   `50_sonda_motor_bloques.R`); `<STAGED>` esperado, una por línea:
   ```text
   A 50_documentacion/encargos/202612/20261218_avances_y_alertas/50_encargo.md
   A 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_0_entorno.txt
   A 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_0_entorno_esperado.txt
   A 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_T1_parche.txt
   A 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_T2_parche.txt
   A 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_sonda_alertas.R
   A 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_sonda_motor_bloques.R
   ```
   `git commit -m "docs(encargo): avances_y_alertas" -- <las 7 rutas>`;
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
`<BASE>` y sus pruebas, mide `<PRECOMMIT>` (esperado el literal de la tarea),
comprueba `<MD5 <EXP>/50_encargo.md>` igual a `encargo_md5`, hace el staging
de sus rutas, `<STAGED>` igual al literal de la tarea, el commit con rutas
explícitas y `<ARBOL>` con el esperado de la tarea. Cierra con la plantilla de
sección de `<PROT>` §4.1.

### T1 · Pestaña «Avances y alertas» con sus reglas en R (D37-9)

1. Lee `<A>/50_T1_parche.txt` completo.
2. `bash -c 'git apply --check 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_T1_parche.txt; echo "rc $?"'`
   esperado `rc 0`; después
   `bash -c 'git apply 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_T1_parche.txt; echo "rc $?"'`
   esperado `rc 0`.
3. `<BASE T1>` esperado
   `a8528a435bca2eae1aaa92e779e5c970 8cf07c5f167df6d8e90119bb0408beb1 8d7b3c98580fc397a91e767ea4329d49 af642b068ae647374b3b33efa80116ea b62d64fef73c746d5fac0a0c22bad53d 893107e8f2b7b84587221344e6a33e63 a4efdbe89fe184ab0035c8071130e3aa`;
   después `<MD5 10_utils/10_alertas.R>` esperado
   `028cda8aafda02596fdb9b1465c54036`.
4. Pruebas, con su `esperado:` antes, en este orden:
   - `<BUILD T1>` `rc 0`.
   - `<TALERT T1>` esperado `rc 0` y
     `OK: 16 casos de .tests_alertas() pasaron.`
   - `<MD5S T1>` igual a `<MD5S f0>` en las seis columnas.
   - `<BLOQUES T1>` esperado
     `bloques_nuevos alertas|bloques_quitados ninguno|bloques_cambiados ninguno`.
   - `<ALERTAS T1>` esperado
     `indep_cc 60 15 13 3 7 8 1 2 3 13 19|motor_cc 60 15 13 3 7 8 1 2 3 13 19|indep_pais 3886 10.4 10.6|motor_pais 3886 10.4 10.6|coinciden TRUE`.
   - `<TEXTOS T1>` esperado `motor 1 1 2 0 vista 1 0`.
   - `<TRAY T1>` distinto de `<TRAY f0>`, con hipótesis
     `da46d8aed288b76ccea9a9a89f48dbfd` (§1; distinta de la hipótesis va como
     `- duda:`, no detiene).
   - `<VMOTOR T1>` esperado `rc 0` y
     `Resultado: 16 pruebas, 16 pasan, 0 fallan` (seguido de la duración,
     que no se compara).
   - `<VTRAY T1>` esperado `rc 0` y
     `Resultado: 36 pruebas, 36 pasan, 0 fallan`.
5. Staging y commit: `<PRECOMMIT>` esperado
   `10_utils/10_alertas.R 10_utils/10_html.R 30_procesamiento/33_fragmento_sitio.html 30_procesamiento/33_generar_html.R 30_procesamiento/33_motor_template.html 30_procesamiento/33_verificar_motor.R 30_procesamiento/36_trayectorias_template.html 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md`;
   `<MD5 <EXP>/50_encargo.md>` igual a `encargo_md5`;
   `git add --` de los siete archivos de T1; `<STAGED>` esperado, una por
   línea: `A 10_utils/10_alertas.R`, `M 10_utils/10_html.R`,
   `M 30_procesamiento/33_fragmento_sitio.html`,
   `M 30_procesamiento/33_generar_html.R`,
   `M 30_procesamiento/33_motor_template.html`,
   `M 30_procesamiento/33_verificar_motor.R` y
   `M 30_procesamiento/36_trayectorias_template.html`;
   `git commit -m "feat(alertas): pestana avances y alertas con reglas en R (D37-9)" -- <los siete archivos>`;
   `<ARBOL>` esperado `1` (`<DEC>`).

### T2 · Decisión versionada y README al día (D37-9)

1. Lee `<A>/50_T2_parche.txt` completo.
2. `bash -c 'git apply --check 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_T2_parche.txt; echo "rc $?"'`
   esperado `rc 0`; después
   `bash -c 'git apply 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_T2_parche.txt; echo "rc $?"'`
   esperado `rc 0`.
3. `<BASE T2>` esperado
   `a8528a435bca2eae1aaa92e779e5c970 8cf07c5f167df6d8e90119bb0408beb1 8d7b3c98580fc397a91e767ea4329d49 af642b068ae647374b3b33efa80116ea b62d64fef73c746d5fac0a0c22bad53d 893107e8f2b7b84587221344e6a33e63 c087a1f51295040f772379ccd96fff69`.
4. Pruebas, con su `esperado:` antes: `<BUILD T2>` `rc 0`; `<MD5S T2>` igual
   a `<MD5S T1>`; `<TRAY T2>` igual a `<TRAY T1>`; `<TEXTOS T2>` igual a
   `<TEXTOS T1>`.
5. Staging y commit: `<PRECOMMIT>` esperado
   `50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md README.md`;
   `<MD5 <EXP>/50_encargo.md>` igual a `encargo_md5`; `git add --` de esas
   dos rutas; `<STAGED>` esperado, una por línea:
   `A 50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md`
   y `M README.md`;
   `git commit -m "docs(alertas): decision D37-9 y README al dia" -- <las dos rutas>`;
   `<ARBOL>` esperado `0`.

## 6. FASE R

La sección se titula `### FASE R: auditoría y reparación`, abre con
`dato: inicio <marca>` y cierra con `dato: fin <marca>`. Los diez pasos de
`<PROT>` §2.7:

1. **Inventario** de afirmaciones auditables desde el log (cada verificación,
   cada cifra, cada 🔒, el alcance global), numerado `R-01`..., en
   `<A>/50_R_inventario.txt`, que se crea siempre; el log cita su ruta, su md5
   (`<MD5 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_R_inventario.txt>`)
   y sus líneas
   (`bash -c 'wc -l < 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_R_inventario.txt | tr -d " "'`),
   en dos llamadas, en respuestas distintas, y si no pasa de 30 líneas,
   además lo copia.
2. **Regresión y re-derivación.** Primero la regresión completa: `<BUILD r>`,
   `<TAGREG r>`, `<TALERT r>`, `<VMOTOR r>`, `<VTRAY r>`, `<MD5S r>`,
   `<TRAY r>`, `<BLOQUES r>`, `<ALERTAS r>` y `<TEXTOS r>`. Sus esperados
   siguen el árbol, no el commit: con el parche de T1 en el árbol (T1
   commiteada, o congelada después de su `git apply`), los literales de T1 de
   §5, `<TRAY r>` igual a `<TRAY T1>` y, en el segundo caso, además, una
   `- duda:` por la tarea congelada; con T1 congelada antes del `git apply` o
   con el `git apply` rechazado, los de FASE 0, y `<TALERT r>` y
   `<ALERTAS r>` como `dato:` (sin el código de T1 no corren). `<TAGREG r>`
   lleva en todos los casos el esperado de FASE 0. `<VMOTOR r>` lleva la duración después del `Resultado:`, que no se
   compara. En todos los casos, `<MD5S r>` igual a `<MD5S f0>`. Después, la
   re-derivación con comandos distintos, cada uno con su esperado: los md5 de
   `simce_rbd.parquet` y `sleps_chile.parquet` con
   `bash -c 'Rscript -e "writeLines(unname(tools::md5sum(c(\"40_salidas/intermedios/simce_rbd.parquet\", \"40_salidas/intermedios/sleps_chile.parquet\"))))" | tr -d "\r" | command grep -E "^[0-9a-f]{32}$" | cut -c1-12 | paste -sd " " -'`,
   esperado igual a la primera y la última columna de `<MD5S r>`; el estado de
   los parches con
   `bash -c 'git apply --check --reverse 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_T1_parche.txt; echo "rc $?"; git apply --check --reverse 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_T2_parche.txt; echo "rc $?"'`,
   esperado `rc 0` para cada parche aplicado (el árbol tiene el parche
   entero) y `rc 1` para cada parche no aplicado; y la entrada del menú en la
   fuente única del sitio con
   `bash -c 'git grep -c "data-vista=\"alertas\"" HEAD -- 30_procesamiento/33_fragmento_sitio.html | cut -d: -f3'`,
   esperado `1` con T1 commiteada (sin T1 commiteada, salida vacía).
3. **Invariantes:** el comando de cada 🔒 (§3), PASA/FALLA con salida literal,
   cada uno con su par `esperado:`/`obtenido:`.
4. **Alcance global:** 🔒3;
   `bash -c 'git -c core.quotePath=false status --porcelain --no-renames --untracked-files=all | command grep -v -e "^?? 50_documentacion/encargos/202612/20261218_avances_y_alertas/50_log.md$" -e "^?? 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/" | wc -l | tr -d " "'`
   esperado `0` salvo el residuo declarado (T1 congelada después del
   `git apply`: sus siete archivos y `<DEC>`, `8`; T1 congelada antes,
   `<DEC>`, `1`; T2 congelada después del `git apply`: `README.md` y `<DEC>`,
   `2`; T2 congelada antes, `1`); md5 del encargo igual a `encargo_md5`, o
   BLOQUEA.
5. **Regresión completa:** la del paso 2 (no se repite).
6. **Control positivo**, cada uno con su esperado escrito antes:
   - `bash -c 'Rscript 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_sonda_alertas.R 40_salidas/motor_comparacion.html plantar 2>&1 | tr -d "\r" | command grep -E "^(indep_cc|coinciden) " | sed -E "s/ +$//" | paste -sd "|" -'`
     esperado, con el parche de T1 en el árbol,
     `indep_cc 60 15 13 3 7 7 1 2 3 13 22|coinciden FALSE` (el corte en el
     percentil 21 cambia las cifras independientes); sin él, la sonda se
     detiene porque el motor no trae el bloque (`dato:`).
   - `bash -c 'Rscript 50_documentacion/encargos/202612/20261218_avances_y_alertas/anexos/50_sonda_motor_bloques.R "${TMPDIR:-${TEMP:?}}/simce_s37d_motor_f0.html" "${TMPDIR:-${TEMP:?}}/simce_s37d_motor_r.html" plantar 2>&1 | tr -d "\r" | command grep -E "^bloques_(nuevos|quitados|cambiados) " | sed -E "s/ +$//" | paste -sd "|" -'`
     esperado, con el parche de T1 en el árbol,
     `bloques_nuevos alertas|bloques_quitados ninguno|bloques_cambiados datos`,
     y sin él,
     `bloques_nuevos ninguno|bloques_quitados ninguno|bloques_cambiados datos`.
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
   abajo; (5) decisiones del titular (D37-9); (6) estado de cifras críticas
   (`<MD5S>`, `<BLOQUES>`, `<ALERTAS>`, `<TEXTOS>` y `<TRAY>` antes y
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
5. `bash -c 'Rscript --no-init-file "${HERRAMIENTAS_DEV_PATH:?}/encargos_autonomos/98_indexar_encargos.R" --repo=. --validar=50_documentacion/encargos/202612/20261218_avances_y_alertas/50_log.md; echo "rc $?"'`
   esperado `rc 0` (un reintento). Si sigue en `rc 1`, da `rc 2`, falta el
   script o la variable: `ficha: no validada (<causa>)` en `## Cierre`, y se
   sigue.
6. `<PRIVACIDAD>`.
7. Forma del log, exento de pre-registro:
   `bash -c 'L=50_documentacion/encargos/202612/20261218_avances_y_alertas/50_log.md; ls -l "$L" | cut -c1-10; wc -l < "$L"; head -1 "$L"; tail -c 1 "$L" | wc -l | tr -d " "; for p in "^### FASE" "^esperado:" "^- faltante: esperado de" "^obtenido:" "^## J"; do command grep -c "$p" "$L"; done | paste -sd " " -'`:
   `head -1` igual a `---`, salto de línea final `1`, `^### FASE` igual a 4
   (FASE 0, T1, T2, FASE R), `^## J` igual a 1 y paridad
   `esperado:` + faltantes = `obtenido:`. Después,
   `bash -c 'Rscript --no-init-file "${HERRAMIENTAS_DEV_PATH:?}/encargos_autonomos/medir.R" --revisar=50_documentacion/encargos/202612/20261218_avances_y_alertas/50_log.md; echo "rc $?"'`
   como `dato:`.
8. `git add --` del log y de cada `<A>/50_*.txt` creado por el encargo que no
   esté versionado (`50_0_entorno.txt` ya entró en `docs(encargo)`, salvo tras
   la detención 1), por su nombre, nunca la carpeta ni un glob; `<IDX>
   --repo=. --escribir` y `git add --` del índice si cambió; `<STAGED>` igual a
   esa lista con `A` o `M`, más las rutas que una tarea congelada después de
   su `git add` dejó en el índice (el commit con rutas explícitas no las
   toma, y van como `- duda:`);
   `git commit -m "docs(log): avances_y_alertas" -- <lista>`. `docs(log)` no
   toca `40_salidas/`.
9. Estado de cierre.

## 8. Reporte final

- Primera línea: `ls -l` y `wc -l <` del log y el hash de `docs(log)`.
  Segundo bloque: el bloque J. Después: los commits, las líneas `<BLOQUES r>`,
  `<ALERTAS r>` y `<TEXTOS r>`, 🔒2, 🔒3 y 🔒4 medidos otra vez después de
  `docs(log)` (🔒1 se cita de FASE R: `docs(log)` no toca `40_salidas/`),
  `<ARBOL>` medido después de `docs(log)` (esperado `0`, o el residuo
  declarado de FASE R paso 4; tras la detención 1, `1`: `<DEC>`) y lo que
  falló o sorprendió (si nada, decirlo).
- Si una tarea quedó congelada después de su `git apply`, el reporte lista
  sus archivos modificados sin commit y dice que restaurarlos es decisión del
  titular; el encargo no los restaura.
- Bloque 80/20, antes de la última línea: la salida estándar, literal, de
  `Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/98_indexar_encargos.R" --repo=. --resumen=50_documentacion/encargos/202612/20261218_avances_y_alertas/50_log.md`,
  corrida después de `docs(log)`; si falla, `bloque 80/20: no derivado (<causa>)`.
- Para el titular, sin comandos: la revisión visual de
  `40_salidas/motor_comparacion.html#alertas`, a 1280 px y a 375 px: la
  franja de territorio y nivel; la frase de apoyo completa; el resumen del
  SLEP Costa Central con «15 tienen las dos pruebas bajo el percentil 20» y
  «11 establecimientos tienen un avance» marcados (fuente: la pestaña
  renderizada en la simulación de §1), y los 7 que quedan fuera del cálculo
  con su motivo; las tarjetas (8, 1, 2, 3, 13 y 19) y el filtro de una
  tarjeta; el bloque fijo bajo la barra de pantallas al bajar por la tabla (a
  1280 px; a 375 px queda en su lugar); el recuadro de la columna gráfica; la
  descarga CSV; el panel «Cómo usar esta lista»; el nombre de una fila, que
  abre la comparación con ese establecimiento; el selector de nivel
  «Básica | Media» de las otras pantallas del motor; y el menú con
  «Avances y alertas» en el motor y en `40_salidas/trayectorias_traspasos.html`.
  Después, la copia de los dos a `docs/` y el push, que este encargo no hace.
- Última línea, literal:

  ```text
  → Sesión redactora: lee completo `50_documentacion/encargos/202612/20261218_avances_y_alertas/50_log.md` (commit docs(log) <hash>, <N> líneas) antes de evaluar y escribe su evaluación en `50_documentacion/encargos/202612/20261218_avances_y_alertas/50_evaluacion.md`. Este reporte es un resumen y no reemplaza al log.
  ```

## 9. Exclusiones

- La ordenación del repositorio (retiro de `dim_slep_comunas.csv` y su fila en
  `50_datos_versionados_autorizados.md`; fuente: ruta de pendientes aprobada
  el 2026-12-17, `claude/notas_traspaso_s37.md` del Project) y la regeneración de la suite
  (Q-89; `documentar.R` L142, L158 y L176; fuente: lectura de
  `50_documentacion/suite/documentar.R` en la copia de la estación, sesión
  redactora, 2026-12-18): encargo E2 de la ruta aprobada.
  La suite tampoco describe todavía la pestaña: lo hará E2.
- D36-14: encargo E3, después del contrato del frente A.
- La cautela de los Estándares de 4° básico actualizados en 2019 (DS
  129/2019): queda como riesgo en `<DEC>` hasta verificar el primer año
  aplicado (fuente: `claude/propuesta_alertas_simce_adecuado.md` del Project,
  leído por la sesión redactora).
- El catálogo de formación (cápsula I01c): propuesta al titular, fuera de
  este repositorio.

## 10. Sondas y parches

Los archivos van depositados en `<A>`; el encargo los lee, los corre o los
aplica, no los escribe. Las dos sondas abren con la guarda de locale
(`source(here::here("10_utils", "10_locale.R"))`) y rechazan un argumento que
no sea `plantar` (`stopifnot`). Además, `50_sonda_alertas.R` se detiene si
falta `here` o `jsonlite`, si no encuentra exactamente un bloque de datos en
el motor o si el motor no trae el bloque `alertas`; `50_sonda_motor_bloques.R`
se detiene si no encuentra exactamente un bloque de datos en cada motor (el
patrón de la batería). `50_sonda_alertas.R` recuenta el SLEP Costa Central
en «Todos» y el país; las 1.221 combinaciones de territorio y nivel las
recorre M14. Líneas esperadas de H3:

```text
81b4deb1d12c0718cc29d6bdf328d3e0 078c9578ab65fec87b9f4d7b2f74603e 7f8b757db3da00116f78459e0509c574 3524252ee2435781ae34736267e2e185 149549ca0268d1e3cb52eb37f61f761c
b5742822a0d98eefdf28421e1ca7c6a4
```

| Archivo | Uso | md5 |
|---|---|---|
| `50_0_entorno_esperado.txt` | claves esperadas de la sonda de entorno (FASE 0) | `81b4deb1d12c0718cc29d6bdf328d3e0` |
| `50_T1_parche.txt` | T1: `git apply` | `078c9578ab65fec87b9f4d7b2f74603e` |
| `50_T2_parche.txt` | T2: `git apply` | `7f8b757db3da00116f78459e0509c574` |
| `50_sonda_alertas.R` | `<ALERTAS f>`; con `plantar`, control de FASE R | `3524252ee2435781ae34736267e2e185` |
| `50_sonda_motor_bloques.R` | `<BLOQUES f>`; con `plantar`, control de FASE R | `149549ca0268d1e3cb52eb37f61f761c` |

Medición de la sesión redactora: las de §1, con `nanoparquet::read_parquet`,
porque el contenedor no tiene `arrow`. `50_sonda_alertas.R` usa `arrow` si
está y si no `nanoparquet`; sus comparaciones son sobre valores, no sobre
bytes, así que no dependen del lector.

## Anexo de auditoría de redacción
- Nivel: 2 (puntaje 3: C1, C8; según puntaje)
- Rondas: 1 de 3 (ronda 1: conformidad y criterios, técnico, simulación; ronda 2: no corrió: sin BLOQUEA abierto tras la ronda 1)
- Capa 1: auditar_borrador premisas 0, cifras 0, bloques 0, bash 0, secretos 0, no_reejecutables 0; --anexo código 0; corrió sobre la versión que se entrega
- Decisiones de la sesión entregadas a los revisores: D37-9
- Ronda 1: BLOQUEA 1, CORREGIR 17, MENOR 25 (suma de los tres revisores, con hallazgos repetidos entre ellos: conformidad 1/7/8, técnico 0/5/10, simulación 0/5/7; el BLOQUEA, la revisión de privacidad sobre los parches, lo vieron también la simulación y, como CORREGIR, el técnico no)
- Abiertos: BLOQUEA 0, CORREGIR 0, MENOR 4
- MENOR abiertos: nombre del anexo de fallas de FASE R con `r` minúscula frente a `50_R_inventario.txt` (no cambia ninguna medición); una tabla dentro del botón del recuadro emergente (el recuadro ya tiene `aria-describedby` y cierre con Escape); el toque en iOS para abrir el recuadro (no verificable en el contenedor); el orden de las filas del JSON depende del nombre, que ahora va con `method = "radix"`, pero la sonda no lo mide
- Puntos de elección resueltos (niveles 2 y 3): 4: (1) «bajo el percentil 20» es estricto y el percentil se muestra truncado, para que el número visible y la regla digan lo mismo (no cambia ninguna cifra aprobada: ningún percentil de 2024 ni de 2025 vale 0,20); (2) la ruta del nombre se consume una vez y deja `#comparacion`; (3) el modal reabre en la pestaña Comuna al editar una comuna, también en la comparación, donde antes abría Establecimiento; (4) bajo 1180 px el encabezado de la tabla y el bloque fijo quedan en su lugar, porque el contenedor con desplazamiento horizontal los recorta
- Límite declarado: la simulación usó `nanoparquet` en lugar de `arrow`; un mapa de comunas construido desde `simce_rbd.parquet` de la estación en lugar de `directorio_oficial_ee.csv`, por eso el motor no tiene md5 de referencia y `<BLOQUES>` compara contra la copia de FASE 0; los pasos 31 a 36 sobre los auxiliares copiados de la estación, sin el paso 30; Chrome del contenedor en lugar del de la estación. Se mide en la estación con `<BUILD>`, `<BLOQUES>`, `<ALERTAS>` y las dos baterías
- Condición de la sesión: completa

| criterio | caso plantado | dispara | no dispara en falso |
|---|---|---|---|
| 🔒1 intermedios (`<MD5S>`) | sin caso plantado: el md5 cambia con cualquier byte | sí | sí (iguales con T1 en la simulación) |
| 🔒1 motor (`<BLOQUES>`) | `50_sonda_motor_bloques.R ... plantar`: un `pct` de `datos` + 1 | sí (`bloques_cambiados datos`, con y sin T1, sesión redactora) | sí (`ninguno` del motor consigo mismo; con T1, solo `bloques_nuevos alertas`) |
| Cifras de la pestaña (`<ALERTAS>`) | `50_sonda_alertas.R ... plantar`: el corte del recuento independiente en el percentil 21 | sí (`coinciden FALSE`, sesión redactora) | sí (`coinciden TRUE` con T1) |
| Reglas (`<TALERT>`) | `ALERTAS_P_FOCO` en 0,21 en una copia de `10_alertas.R`; además, las 20 mutaciones de la revisión técnica (orden de los avances, «subió» con una prueba, percentil sin GSE o sin año, excluidos en «Todos», `dos`, `nAv`, referencia por nivel, entre otras) | sí (`T2: bajo el percentil 20 es estricto`, y las 20 mutaciones mueren, sesión redactora) | sí (16 de 16 con T1) |
| M14 (cuadre de la tabla con R) | una fila movida de comuna en memoria | sí (4 combinaciones descuadradas, simulación) | sí (0 de 1.221) |
| M15 (textos del resumen, títulos y página) | «1 establecimientos», «24,5 %» y un título en mayúsculas plantados | sí (las tres pruebas disparan, simulación) | sí (0 fallas en 1.221 resúmenes, 407 títulos y la página; además 200.000 combinaciones sintéticas sin fallas) |
| M16 (ruta y CSV) | el CSV con una línea quitada, cotejado contra `S.filas` de R | sí (simulación) | sí (PASA con T1; el navegador no guarda el archivo) |
| `<PRIVACIDAD>` | una raya larga plantada en un log de prueba | sí (`rc 0`, sesión redactora) | sí (`rc 1` y `rc 1` con el parche de T1 en `<A>`, que el comando no revisa) |
| `<TAGREG>` y `<VTRAY>` | sin caso plantado: son baterías del repositorio con su propio control por prueba | sí (cada prueba de `<VTRAY>` lleva su control) | sí (9 de 9 y 36 de 36 en `<EXP2>`) |
| `<ARBOL>`, `<PRECOMMIT>` y `<STAGED>` | el árbol antes y después del `git add` en un repositorio de prueba | sí (`4` y `8` en la detención 1, revisión de simulación) | sí (`1` y `0` con los literales de §5, revisión de simulación) |
| `<FALLAS>` | líneas FALLA plantadas con `rbd=1722` | sí (enmascara el RBD y cuenta las líneas, revisión de simulación) | sí |
| M4 en `#alertas` | un bloque de 3.000 px (el control de M4) | sí | sí (375, 768 y 1280 px sin desborde) |
| 🔒2 `<ATRIB>` | un commit con `Co-Authored-By: Claude` en un repositorio de prueba | sí (`1 0`, en `20261216_olas_directorio`, según el anexo de `<EXP2>`) | sí (`0 0` en `<EXP2>` y en la revisión de simulación) |
| 🔒3 alcance | el estado con T2 sin commit y sin commits | sí (las siete rutas de T1 y vacío, revisión de simulación) | sí (el literal completo con todo commiteado) |
| 🔒4 `docs/` y `20_insumos/` | un cambio sin commit en `docs/` | sí (en `20261216_olas_directorio`, según el anexo de `<EXP2>`) | sí (`0` y `0`, revisión de simulación) |
| Parches (`git apply --check`, `--numstat`, `<BASE>`) | el parche sobre una copia con un byte cambiado | sí (`--check` rechaza) | sí (aplica sobre la copia de la base y deja los md5 de §1) |
| Textos de la interfaz (`<TEXTOS>`, A36-1) | los HTML de la base, sin los textos nuevos | sí (`motor 0 0 0 0 vista 0 1`) | sí (`motor 1 1 2 0 vista 1 0` con T1, simulación) |
| `<TRAY>` | la vista de T1 contra la de la base | sí (`da46d8ae…` contra `f8f03132…`, simulación) | sí (la simulación de la base repite `f8f03132…`) |
