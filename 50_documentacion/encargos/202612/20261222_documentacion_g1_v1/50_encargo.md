# Encargo: documentación de slep_simce_adecuado, G1 (inventario de fuentes y esquema de los dos documentos)

> Léelo completo, hasta el anexo de auditoría, antes de la primera llamada que escribe (§0.1).

## 0. Encabezado de contrato

- **Fecha de depósito:** 2026-12-22 (fuente: fecha de la sesión redactora, sesión 8 de `sistema_documentacion_proyectos`).
- **Estación:** la **estación Windows** del titular, con Claude Code en `C:\GitHub\slep_simce_adecuado`.
- **Meta:** dejar en el expediente lo que el equipo necesita para aprobar el plan de los dos documentos
  (documentación técnica y guía de uso). **T1** clasifica las fuentes del proyecto por autoridad y vigencia;
  **T2** arma el libro de decisiones, con el estado de cada una y su cobertura; **T3** propone las etapas, los
  hitos y los momentos para el lector, con fechas que salen por comando; **T4** propone el esquema de cada
  documento. Es el primero de los tres encargos de la generación (G1, G2 y G3): **no redacta ninguno de los
  dos documentos**, no modifica ningún registro ni código y no publica.
- **MODO:** autónomo, todo en este turno; ninguna pregunta al titular espera respuesta. **Subagentes: no se
  admiten** (0 en todo el encargo).
- **EJECUCIÓN:** celda C-COD; modelo claude-opus-5-6; esfuerzo high; orquestación secuencial; subagentes 0
- **ESTIMACIÓN:** sin base (n < 5) (fuente: `50_documentacion/activa/50_calibracion_encargos.md` del kit, corte 2026-12-22: sin fila de C-COD con el modelo vigente ni con `claude-fable-5-2`, el que este reemplazó)
- **Por qué esa celda y ese modelo:**
  la forma del trabajo es una cadena que escribe en serie sobre una base común (T4 usa T2 y T3, que usan T1),
  el prototipo del sistema: celda C-COD. No es C-REV, porque las decisiones no son unidades independientes (sus
  enmiendas se cruzan entre archivos) y el resultado se escribe; ni C-DIS, porque el esquema aplica los
  criterios de una pauta y lo decide el equipo. El modelo es el vigente de la celda y pide Claude Code 2.1.354
  o posterior (fuente: `encargos_autonomos/modelos_vigentes.md` del kit, filas del 2026-12-21, leída en la
  sesión redactora; la página del modelo y la de configuración de Claude Code dicen lo mismo, consultadas el
  2026-12-22). Sin subagentes aunque el proyecto pasa de diez registros de decisión: los quince suman 1.078
  líneas (fuente: `wc -l` sobre `decisiones/`, sesión redactora) y caben en una lectura en serie.
- **AUDITORÍA DE REDACCIÓN:** nivel 2 (puntaje 3: C3, porque corre utilidades de otros dos repositorios; C6,
  cuatro tareas en el grafo); anexo al final.
- **EXPEDIENTE:** `50_documentacion/encargos/202612/20261222_documentacion_g1_v1`. **ORIGEN:** ninguno.
  `<EXP>` es esa ruta y `<A>` es `<EXP>/anexos`; en los comandos se escriben siempre expandidas. El log es
  `<EXP>/50_log.md`. `<TMP>` es `${TMPDIR:-/tmp}/ssa_g1_v1`, fuera de todo repositorio. `<SISTEMA>` es
  `/c/GitHub/sistema_documentacion_proyectos`. `<KIT>` es `$HERRAMIENTAS_DEV_PATH` (nunca se transcribe).
  `<BASE>` es el commit que FASE 0 encuentra en `HEAD` antes de commitear nada, escrito en
  `<A>/50_0_base.txt`: todo el inventario se refiere a él.
- **ENTORNO:** Claude Code en la estación Windows, cuya herramienta de shell es Git Bash; lanzado desde
  PowerShell 5.1 en un proceso nuevo, con el directorio en la raíz del repo. Corre **atendido**: por eso no
  hay FASE −1. Un diálogo de permisos lo aprueba el titular con «Yes». **Red:** ninguna; ningún `fetch`,
  `pull` ni `push`. **Concurrencia:** ninguna otra sesión escribe en este repositorio, en `<SISTEMA>` ni en
  el kit mientras corre; el encargo lo mide (🔒6 y 🔒8).
- **INSUMOS:** los archivos versionados de este repositorio; las catorce piezas y la ficha de arranque que la
  sesión redactora dejó en `<A>` (§10, con su md5); de `<SISTEMA>`, solo la habilidad, las dos pautas, las
  plantillas `esquema.md`, `libro_decisiones.md` y `ficha_arranque.md` y la utilidad
  `30_procesamiento/31_verificaciones.R` con lo que ella carga; del kit, `encargos_autonomos/sonda_entorno.R`,
  `encargos_autonomos/98_indexar_encargos.R` y `encargos_autonomos/medir.R` (este solo con `--revisar`), que
  se corren y no se leen. El perfil de encargo y el protocolo del kit no se leen: este encargo transcribe lo
  que hace falta. El log de otro expediente no es insumo.
- **POSICIÓN:** todo comando desde la raíz del repo, sin `cd` (los únicos viven dentro de las piezas). Una
  llamada por medición y una por lectura. Todo comando de más de una orden va en una pieza de §10, en un
  comando de `<MEDIR>` o en una forma exacta de este encargo. Búsquedas solo con `git ls-files`, `git grep`
  (con `MSYS_NO_PATHCONV=1` delante si lleva rutas) o `grep` sobre un archivo nombrado; nunca las
  herramientas de búsqueda propias de Claude Code, que recorrerían lo ignorado, datos incluidos. Toda llamada
  con `<MEDIR>` lleva `timeout` de 600000 ms. El log lo crea `50_crear_log.sh`; después lo anexan `<MEDIR>` o
  la herramienta de edición, con el ancla en su bloque final (se relee el final del log después de cada
  `<MEDIR>`, antes de editar). Los productos de `<A>` se escriben con la herramienta de escritura o de
  edición, y con comandos solo los que dice la tarea.
- **ALCANCE:** en toda fase, además de lo de su tarea, el log, `<TMP>`, `<A>/50_medir_NNN.txt` y lo que las
  piezas escriben. **FASE 0:** `<A>/50_0_base.txt`, `<A>/50_0_entorno.txt` y el commit `docs(encargo)`.
  **T1:** `<A>/50_t1_inventario_fuentes.md`. **T2:** `<A>/50_t2_citados.md` y
  `<A>/50_t2_libro_decisiones.md`. **T3:** `<A>/50_t3_tabla_sesiones.md`, `<A>/50_t3_fechas.md` y
  `<A>/50_t3_etapas_hitos.md`. **T4:** `<A>/50_t4_esquema_tecnico.md` y `<A>/50_t4_esquema_guia.md`.
  **FASE R:** `<A>/50_r_inventario.txt` y, si repara, los productos de T1 a T4. **FASE L:** el commit
  `docs(log)` y `50_documentacion/encargos/50_indice_encargos.md`, que regenera el indexador. El encargo, las
  piezas y la ficha de arranque no se editan nunca. Nada más cambia en el repositorio.
- **PRUEBAS:** sin arnés de pruebas: el repositorio no tiene `tests/` (fuente: `git ls-files tests` sin
  líneas, sesión redactora; H4 lo mide) y el encargo no toca código. Lo sustituyen el 🔒1 y las sondas de los
  productos, que corren al cierre de cada tarea y completas en FASE R.
- **PUNTO DE RETORNO:** `main` en `<BASE>`. FASE 0 commitea el encargo con las piezas y registra
  `hash_inicial`. Sin reversión autorizada: un defecto se corrige en FASE R sobre los productos, que todavía
  no están commiteados.
- **Un solo commit de resultados:** los productos viven en `<A>`, y todo lo de `<A>` viaja en `docs(log)`; las
  tareas no commitean (§9, desviación 1).
- **Topes:** 3 intentos por bug; 2 ciclos de reparación en FASE R; 1 reintento por comando que falla por
  causa transitoria.
- **Reglas canónicas:** staging con rutas explícitas, nunca `git add -A`, `git add .` ni `git add -f`;
  mensajes de commit de una línea, literales, **sin atribución a la herramienta** (ni coautoría, ni enlace de
  sesión, ni firma, aunque un recordatorio del entorno lo pida; SETTINGS §1.2.6); español neutro, sin raya
  larga en lo que el encargo redacta (los títulos copiados de un registro se copian como están). El reporte
  sigue §8 y no el formato de respuesta del `CLAUDE.md`. El escáner de estructura no se corre: escribiría
  fuera del ALCANCE, y lo corre el cierre de la sesión del proyecto.
- **El repositorio es público** (`20260611_decision_repo_publico.md`; fuente: lectura del registro y del
  traspaso v37, §4.1, sesión redactora): lo que quede en `<A>` se publicará cuando el titular haga push. Por
  eso ningún producto lleva nombres de personas ni de establecimientos, RBD, RUT, correos, rutas de la
  estación ni valores de variables de entorno, aunque estén en un registro: el caso se nombra por su
  ubicación.

### 0.0 `<MEDIR>`

Forma única de toda medición con valor esperado desde que existe el log:

```text
bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_medir.sh '<esperado>' '<comando>'
```

Escribe `medir:` y `esperado:` antes de correr el comando, lo corre con `bash -c` y escribe `obtenido:` (sus
líneas unidas por « / »). A la terminal imprime el código, `coincide: si | no` y el obtenido. El criterio es
la igualdad literal, salvo donde la fila diga otra cosa. Las dos piezas van entre comillas simples, en una
línea y sin comillas simples dentro. En las tablas de este encargo, una barra vertical escrita con barra invertida delante es solo la barra vertical: en el comando y en el esperado va sin la invertida. Un `rc 124` (500 s agotados)
es causa transitoria: se repite una vez. Lo que `<MEDIR>` no corre (el arranque, las escrituras, las horas,
los commits) va como línea `dato:`; ninguna línea `esperado:` se escribe a mano. En las tablas, `<A>` se
expande al escribir el comando.

### 0.1 Arranque

- **Lecturas previas.** Antes de la primera llamada que escribe se admite leer este encargo (en los tramos
  que la herramienta entregue) y comandos de solo lectura sobre el repo, uno por llamada. Se listan en
  `<TMP>/50_lecturas_previas.txt`, se copian al log como `dato:` y FASE R las juzga ADVIERTE; la lectura del
  encargo no se lista. Lo que detiene es una escritura propia antes de esa llamada; lo que escribe la propia
  herramienta (su configuración, su memoria, sus temporales) no lo es.
- **Versión, antes de escribir nada:** `claude --version`, criterio 2.1.354 o posterior (§0). Con una menor, la
  sesión termina ahí sin escribir ningún archivo, y el reporte pide actualizar con `claude update` y lanzar otra
  vez este mismo encargo.
- **Primera llamada que escribe (la del testigo):**
  `bash -c '[ ! -e "${TMPDIR:-/tmp}/ssa_g1_v1" ]; echo "tmp_nuevo: $?"; mkdir -p "${TMPDIR:-/tmp}/ssa_g1_v1"; basename "$(pwd -P)"; test -f 00_build.R; echo "raiz: $?"'`,
  criterio `tmp_nuevo: 0`, `slep_simce_adecuado` y `raiz: 0`; otra cosa es la detención 1. Después de ver el
  criterio, la llamada de las rutas, a la terminal y nunca al log:
  `bash -c 'cygpath -w "${TMPDIR:-/tmp}/ssa_g1_v1"; cygpath -w "$(pwd -P)"; cygpath -w /c/GitHub/sistema_documentacion_proyectos'`
  (la forma de Windows es la que reciben las herramientas de lectura, escritura y edición).
- **Testigo de permisos:** la primera escritura con la herramienta es `<TMP>/50_testigo.txt` con la línea
  `testigo`, escrito, leído y editado a `testigo editado`. Enseguida, la primera lectura con la herramienta en `<SISTEMA>`
  (`sistema/habilidad/documentar_proyecto/SKILL.md`, en su forma de Windows), para que el permiso de leer fuera de la
  carpeta de trabajo se pida con el titular presente.
- **Orden:** la versión, la llamada del testigo, la de las rutas, el testigo de permisos, las lecturas previas si hubo y
  FASE 0. Lo que corre antes del log va a FASE 0 como `dato:` con `(escrito después: arranque)`.
- **Llamadas:** se nombran por lo que hacen, nunca por su número. **Esperas:** no hay. **Memoria:** la de la
  herramienta no se lee ni se escribe.

### 0.2 Regla de detención

1. **Detención 1 (se detiene la sesión, sin `docs(encargo)`):** la llamada del testigo distinta de su
   criterio; `50_crear_log.sh` que falla; H1 distinta de su esperado (las piezas no son las auditadas); en H2,
   `rama`, `divergencia`, `stash`, `staging`, `arbol_ajeno` o `identidad_git` distintas de su esperado; H5
   distinta; en H6, una diferencia en `claude` (el modelo declarado pide esa versión) o en `sistema`; o el
   commit `docs(encargo)` que falla. Las filas que falten de la tabla de FASE 0 paso 2 se miden igual. FASE
   0 cierra su sección con `Estado: congelada (detención 1)`; T1 a T4 abren la suya con
   `Estado: no ejecutada (detención 1)` y FASE R con `Estado: omitida (detención 1)`, cada una con los catorce rótulos y sus dos horas. FASE L cierra el log y
   lo commitea con el encargo y las piezas, salvo que la causa sea `rama`, `staging`, `identidad_git` o el
   propio commit: ahí no commitea, y el reporte lo dice. La ficha lleva
   `fase_r: {veredicto: "omitida: detención 1", bloquea: 0, repara: 0, advierte: 0, reparados: 0}`,
   `invariantes: {pasa: no_medible, total: no_medible}` y `no_medible` en `hash_inicial` si no hubo
   `docs(encargo)`; `hash_final`, el de `HEAD`. Si la detención es en la llamada del testigo o en `50_crear_log.sh`, no hay log de esta corrida: el
   reporte informa la línea y termina, sin tocar un log que ya exista. Sin `docs(encargo)`, el inventario de commits
   usa `<BASE>..HEAD` y el campo «Commits» del J dice `0 en no_medible..<hash_final>`. Después de una detención 1 con
   log, este expediente no se relanza: la sesión redactora emite otro con `ORIGEN:`.
2. **No detienen, cambian la referencia:** en H2, `base` y `origin_main` distintas de `0aaabd0` pero iguales
   entre sí (alguien publicó después de la redacción), `triaje` distinto de `sin_versionar` y
   `datos_versionados` distinto; en H4 y H8, cualquier valor distinto (una fuente ausente se declara en la
   sección que dependía de ella). Van como `dato:` y duda, y desde ahí **los esperados que dependen de ese
   universo valen lo medido** y no el literal de este encargo: los de H4 y H8, y la primera corrida de
   `citados`, `tabla_sesiones` y `fechas`, donde siguen siendo criterio `coincide: si`, `sin_fecha 0` y
   `sin_commit 0`. Excepción: `maneja_sensibles: true` con `gobernanza_datos.md: ausente` es detención 1.
3. **Insumos distintos (H3 o la medición previa a cada uso):** `utilidad` congela T3; `habilidad`, `pautas` o
   `plantillas` congelan la tarea que los usa (la habilidad, todas; las pautas, todas; las plantillas, T2 y
   T4); `kit` deja sin correr solo el instrumento distinto (con `10_locale.R` distinto, ninguno) y se declara.
   H7 distinta congela T3 y H9 distinta, T4. Si H6 no puede correr por esta regla, la versión de Claude Code se
   mide con `claude --version`, y una menor que la declarada en §0 es detención 1.
4. **H6 distinta en otra clave:** `dato:` y duda; con `var.CLAUDE_CODE_EFFORT_LEVEL` en un valor menor que
   `high`, congela T1 (y con ella, todas).
5. **Una sonda de producto con hallazgos:** se corrige el producto y se vuelve a medir, hasta tres veces por
   sonda (cada intento con su `<MEDIR>`); al tercer fallo, la tarea se congela. Se corrige el producto contra
   el registro, nunca la sonda ni el esperado. Si el hallazgo es de la sonda (el registro dice una cosa y la
   sonda no la admite), el producto queda como dice el registro y el caso va como defecto del encargo y duda.
6. **Un registro que contradice a otro o al código:** no detiene. Se escribe lo que manda la autoridad (§2) y
   la contradicción va a la sección «Hallazgos» del producto y a las dudas.
7. **Atribución o alcance distintos de su esperado:** no se hacen más commits hasta entenderlo; si es de un
   commit ya hecho, el log queda sin commitear y el titular decide.
8. **Un 🔒 en FALLA:** BLOQUEA; FASE R completa sus pasos sin repararlo.
9. **Denegación de un permiso o rechazo de un gancho:** no se reintenta por otra vía; congela la tarea y va
   como fricción de entorno.
10. **Residual:** cualquier estado, conteo o resultado no enumerado en este encargo → congela ESTA tarea,
    regístrala como duda y sigue con la próxima tarea independiente.

Una tarea congelada deja `no ejecutada` a las que dependen de ella (§5) y conserva sus archivos en `<A>`, que
viajan igual en `docs(log)`. Las sondas, las cifras de `50_rederivar.sh`, el `resumen` y el control positivo de un
producto ausente no se corren o no se juzgan: van como `dato: no_medible (T<n> congelada)`, y se comparan solo
las demás líneas.

### 0.3 Autorizaciones (lista cerrada)

1. Leer cualquier archivo versionado de este repositorio, salvo los de `20_insumos/` y `40_salidas/`, que se clasifican
   por su ruta y por `manifiesto_insumos.md`, y los INSUMOS de `<SISTEMA>`; correr las piezas de
   §10, `<MEDIR>` y los comandos de solo lectura de git, `grep`, `wc`, `ls`, `md5sum`, `sed -n`, `awk`,
   `head`, `tail`, `date` y `cygpath`.
2. Escribir en `<TMP>` y, dentro del repositorio, solo lo del ALCANCE.
3. Correr la utilidad de `<SISTEMA>` por `50_utilidad.sh` y los tres instrumentos del kit con las formas
   exactas de este encargo.
4. Tres clases de commit, con rutas explícitas: `docs(encargo)`, `docs(log)` y, si FASE R repara algo ya
   commiteado, `fix(auditoria)` (no se espera: los productos se commitean en `docs(log)`).

Nada más. Cada prohibición, con su razón y sin excepción: ningún `push`, `fetch` ni `pull` (publicar es del titular, y el
encargo corre sobre las referencias locales); ningún `rm` (`<TMP>` queda al titular); ningún `reset`,
`restore`, `checkout --`, `revert`, `stash` que escriba, `--amend`, `--force` ni `--no-verify` (no hay
reversión autorizada); ninguna escritura en los registros, el código, `<SISTEMA>` ni el kit (el sistema
documenta, no corrige); ninguna lectura de `20_insumos/`, `40_salidas/` ni de archivos ignorados o sin
seguimiento (datos y material de otra sesión), salvo el md5 que toman las piezas; ninguna corrida de
`00_build.R` ni de las baterías (no hacen falta y escriben salidas); ninguna instalación de paquetes.

### 0.4 Conducta del modelo

(a) Bloque «Finishing work», literal:

```text
# Finishing work
Please avoid stopping while you still owe work the user asked for. Be persistent and do not stop unless needed.

While status notes are welcome, as is clarifying with the user on open decisions, carry on with work that does not depend on the user's answer without unnecessary stops.

If you notice yourself inviting the user to redirect you or offering to wait, instead proceed on the next part of the task. You may meet ordinary obstacles like errors, timeouts, locked files, empty results or failing tools. Diagnose them first, and when they are not real blockers, work through them with the access you have (wait and retry, fix the request, use another tool or source) rather than stopping unnecessarily.

If someone clearly decided something is a hard blocker, such as a file marked not to be touched, access that was intentionally withheld, or a safety guardrail, leave it alone, say plainly what you found, and look for another safe way to finish the task. Stopping before the task is complete is very rarely merited, as in when the task can't move forward without user input, or where the blocker is deliberate and should not be worked past. This does not override the need for confirmation on risky or destructive actions.
```

(b) **Cautelas con alcance.** Cada prohibición lleva su razón en la misma regla (§0.3). **Pasos que no
requieren aprobación:** los de §0.3. **Seguro de reintentar** una vez: una lectura, una sonda o un recuento.
Nunca se reintenta un commit que falló (puede haber quedado a medias, y lo resuelve la detención). Reglas de contenido, cada una con su alcance:

1. **La justificación de una decisión no se redacta.** Se extrae del registro; si no está, se escribe «no
   registrada» y va a las dudas. Alcance: el libro y los esquemas. Sin excepción, porque los modelos escriben
   justificaciones genéricas que el registro no trae.
2. **Una afirmación, una fuente.** Toda fila de un producto cita de dónde sale; la que combina dos registros
   lleva «(inferencia)». Excepción: los conteos de las sondas, que citan la sonda.
3. **La IA no ordena ni fecha.** Fechas y orden salen de `50_t3_fechas.md`, de `git log` o de la fecha
   escrita en un registro; tú seleccionas, agrupas y nombras. Sin excepción.
4. **Lectura entera** de los quince registros de decisión, el backlog, `ESTADO.md`, el traspaso vigente,
   `README.md` y `gobernanza_datos.md`, cada uno hasta su última línea, porque las enmiendas se anexan al
   final. Excepción: los demás archivos, que en G1 solo se clasifican (su encabezado y sus títulos bastan), y
   la historia, que se consulta por búsqueda.
5. **Autoridad entre fuentes:** el código manda sobre los registros vigentes, estos sobre las erratas que no
   los corrigen, y todos sobre la historia. Una contradicción se anota, no se resuelve en silencio.

(c) No se pide escribir el razonamiento: la evidencia es el log de comandos, salidas y decisiones con su
alternativa descartada.

(d) **Propiedad del código y de los registros:** son del titular. Un problema del proyecto (un registro
contradictorio, un script roto) va como hallazgo o duda, no como corrección.

(e) **Bloqueos deliberados:** la regla de detención, los 🔒, §0.3, una denegación de permisos, el rechazo de
un gancho, `POLITICA_PROYECTO.md` §6, el arranque de §0.1, los topes, un subagente que la herramienta lance
por su cuenta y un rechazo del clasificador de seguridad. Ante ellos, la otra vía segura es congelar la tarea
y seguir con la próxima independiente; nunca otra herramienta, otra forma del comando ni otra fuente.

## 1. Estado de partida (premisas marcadas)

- El repositorio está en `main`, en `0aaabd0`, igual a `origin/main`, sin stash y sin nada en staging (fuente: `git log -1`, `git status -sb` y `git stash list` sobre la carpeta conectada de la estación, sesión redactora, 2026-12-22). Se mide en H2.
- Hay un archivo sin versionar de la sesión 38 del proyecto, que sigue abierta: `50_documentacion/activa/50_triaje_auditorias.md`. El encargo no lo lee, no lo toca y no lo commitea; al cambiar de estado (versionado o ausente) no detiene (fuente: `git status --porcelain --untracked-files=all` y `ESTADO.md`, `sesion_abierta: true`, sesión redactora). Se mide en H2 y en el 🔒7.
- En `0aaabd0` hay 333 archivos versionados, 28 de ellos de datos, y 15 registros de decisión, que registran 49 identificadores; cuatro no tienen identificador propio. El backlog y los traspasos citan 123 identificadores y 80 no tienen un registro con ese mismo id (fuente: `50_sonda_g1.R universo` y `citados` y `git ls-files` sobre un clon en `0aaabd0`, sesión redactora). Se miden en H2, H8 y T2.
- El orquestador se llama `00_build.R` y no `00_run_all.R`; no hay `tests/`, ni documentos previos `documentacion_tecnica_v*.md` o `guia_uso_v*.md`, ni archivo de reglas del proyecto; sí `README.md`, `ESTADO.md`, un traspaso vigente, el backlog, el escáner y `gobernanza_datos.md` (fuente: `50_sonda_fuentes.sh` sobre el clon, sesión redactora). Se mide en H4.
- El backlog tiene 37 sesiones, una fila sin sesión y 285 cambios que suman lo que declara; no trae columnas de fecha, así que las fechas salen de los traspasos (fuente: utilidad `tabla_sesiones` sobre el clon, sesión redactora). De las 37 sesiones, 9 tienen una fecha de commit distinta de la que declara su traspaso, y ninguna difiere de la del backlog (fuente: `50_sonda_g1.R fechas`, sesión redactora). Se miden en T3.
- `CLAUDE.md` existe en la raíz sin versionar, a propósito (D35-20): es la copia del contrato general de la cartera, no una fuente del proyecto (fuente: `git check-ignore` y lectura del archivo, sesión redactora). Lo carga la herramienta; T1 lo nombra fuera del inventario.
- La ficha de arranque está completa: diez campos, ninguno vacío, valores de selección exactos (fuente: revisión contra el instructivo de `sistema/plantillas/ficha_arranque.md`, sesión redactora). Está en `<A>/50_ficha_arranque.md` sin cambios, con md5 `2e2159330b767d27d0dfeabffb4a4e49` (fuente: `md5sum`, sesión redactora). Se mide en H1 y H9.
- La estación tenía Claude Code 2.1.352 el 2026-12-18 (fuente: `50_0_entorno.txt` del expediente `20261218_avances_y_alertas`, sesión redactora) y el modelo declarado pide 2.1.354. Que se haya actualizado antes del lanzamiento es hipótesis (hipótesis, se mide en FASE 0, H6).
- Las piezas corrieron en el contenedor de la sesión redactora (Linux, R 4.3) sobre un clon en `0aaabd0`, con productos de muestra; en la estación no han corrido (hipótesis, se mide en FASE 0: H7 y H8 corren R, la utilidad y git en Git Bash).
- Kit y `<SISTEMA>` tienen los md5 y blobs que lleva escritos `50_sonda_insumos.sh` (fuente: `md5sum` y `git hash-object` sobre las carpetas conectadas, sesión redactora, con el kit en `b54b96c` y `<SISTEMA>` en `e7c6b3a`). Se miden en H3.

## 2. Contexto y decisiones

`slep_simce_adecuado` publica un sitio con dos páginas (el motor de comparación, con su pestaña «Avances y
alertas», y la vista de trayectorias de los Servicios Locales) a partir de las bases públicas de la Agencia
de Calidad. Es el prototipo del sistema de documentación, que vive en `<SISTEMA>`: la habilidad
`documentar_proyecto` dice cómo se hace cada tarea y las dos pautas, qué lleva cada documento. Si la
habilidad y este encargo difieren, manda el encargo, y la diferencia va al log.

**Ficha de arranque, y qué hace con cada campo:** `tipo: producto analitico` → todas las secciones exigidas
en los dos documentos. `productos: Reporte interactivo` → ver la decisión del redactor (a). `lectores_guia:
territorial, institucional, pedagogico` → los tres niveles, en el esquema de la guía. `pregunta_aporte`
declarada → la sección 9 de la guía está activa. `vigentes: ninguno` → vale la versión máxima de cada
documento de `activa/`. `exclusiones_gobernanza: ninguna`; `terminos: los de la pauta`; `modo: generacion`; `manifiesto_anterior: no aplica`.
El texto completo está en `<A>/50_ficha_arranque.md`.

**Decisiones del redactor:**

- (a) «Reporte interactivo» se lee como el sitio publicado completo, sus dos páginas: ningún registro usa ese
  nombre (fuente: `git grep -i "reporte interactivo"` sin líneas, sesión redactora) y el `README.md` declara
  las dos como productos finales. El histórico `40_salidas/historico_pct_adecuado_costa_central.xlsx`, que
  sale de un paso fuera del orquestador, queda fuera de esta generación. Los dos esquemas lo dicen en su §1
  como supuesto que el equipo confirma al aprobar.
- (b) `<BASE>` se fija una vez: el expediente mismo no entra al inventario.
- (c) Las plantillas del sistema dicen qué lleva cada producto; §5 fija además los títulos y las columnas
  literales, porque las sondas los leen.

**Trazabilidad:**

| Origen | Decisión o instrucción | Dónde se aplica |
|---|---|---|
| Foco de la sesión 8, punto 2 | la ficha va sin cambios a `anexos/50_ficha_arranque.md` | §1; H1 y H9 |
| Foco de la sesión 8, punto 3 | instanciar la §3 del perfil, celda por la forma del trabajo, modelo vigente | §5; §0, EJECUCIÓN |
| Foco de la sesión 8, punto 4 | nada se lanza mientras otra sesión escribe en el kit; lanzamiento, push y cierre son del titular | §0, Concurrencia; §0.3; §8 |
| DS2-8 (sistema) | se trabaja en la rama publicable | §0, PUNTO DE RETORNO |
| DS2-6, DS2-7 (sistema) | sin atribución; publicar es del titular | 🔒5; 🔒6 |
| DS3-5 (sistema) | el material de una generación vive en `anexos/` del expediente | ALCANCE |
| DS3-6, DS4-1 (sistema) | nombres de los documentos y del archivo de reglas | §5, T4 (versión v1, sin crearlos); H4 |
| DS4-2 (sistema) | la ficha es insumo de cada generación | §2; T4 |
| DS5-1, DS6-1 (sistema) | la celda la elige el redactor y el modelo sale de la tabla del kit | §0, EJECUCIÓN |
| Traspaso v07 del sistema, §12 | la utilidad corre desde la raíz de `<SISTEMA>` | `50_utilidad.sh` |
| Traspaso v07 del sistema, §12 | sin `rm`; comandos del titular en PowerShell | §0.3; mensaje de entrega |
| Traspaso v07 del sistema, §12 | piezas medidas en Git Bash antes de entregar | no se cumplió: la sesión redactora no tiene Git Bash; las mide FASE 0 antes del primer commit (anexo, «Límite declarado») |
| Traspaso v37 del proyecto, §12 | sin `\|`, `<`, `>` ni `&` dentro de `Rscript -e` | ningún comando usa `Rscript -e` |
| Traspaso v37 del proyecto, §12 | todas sus 🔒 (reglas de cálculo, textos, `docs/`) | no aplica: el encargo no toca código, textos ni publicación (🔒1) |
| Traspaso v37 del proyecto, §12 | lista cerrada copiada de un comando del mismo turno | §7 paso 8 |
| Traspaso v37 del proyecto, §12 | el mensaje de lanzamiento no nombra la estación ni la carpeta | el mensaje para Claude Code no las nombra; la línea de PowerShell sí, porque el protocolo §2.13.7 pide el `pull` y el lanzamiento con ruta, y manda el protocolo (se informa en la entrega) |
| Traspaso v37 del proyecto, §12 | `git check-ignore` antes de escribir; git de lectura sin candados; sin purga; no borrar la rama remota de la auditoría | sesión redactora (depósito en `<A>`); purga y rama, no aplica: el encargo no toca el remoto |
| Traspaso v07 del sistema, §12 | un encargo propio por piloto; el sistema no recibe datos de otros repositorios; medir el kit otra vez antes de lanzar | expediente en este repositorio; ninguna escritura en `<SISTEMA>` (§0.3); H3 y sesión redactora |
| D-nombres y `gobernanza_datos.md` | el producto puede mostrar nombres de establecimientos; el RUN del directorio crudo nunca | 🔒3, más estricto: los anexos no llevan ninguno |
| POLITICA §6 | datos versionados, RUT, rutas | 🔒2, 🔒3 y 🔒4 |

## 3. Invariantes (🔒)

| 🔒 | Qué y por qué | Comando | Esperado |
|---|---|---|---|
| 1 | Los registros, el código y todo lo que no es el expediente ni el índice quedan intactos: el sistema documenta, no corrige | `50_sonda_invariantes.sh`, líneas `c1_` | `c1_commits: 0`, `c1_arbol: 0`, `c1_expediente: intacto`, `c1_calibracion: 1` |
| 2 | Ningún dato versionado de más | líneas `c2_` | `igual` y calibración `1` |
| 3 | Sin RUT, correo, RBD ni nombres de personas en el log y los anexos (repositorio público) | `50_sonda_privacidad.sh`, líneas `rut`, `correo`, `rbd` y `persona` | `0` en cada una |
| 4 | Sin rutas ni nombres de la estación, ni rutas de la raíz de datos | las líneas `ruta_sistema`, `home`, `kit`, `equipo`, `cuenta` y `alias` | `0` en cada una (`alias`, `0` o `no_medible`) |
| 5 | Sin atribución a la herramienta, un mensaje de una línea por commit | líneas `c5_` y `atribucion` de la privacidad | `0`, `0`, `si` y `0` |
| 6 | Nada se publicó ni llegó de fuera | `c6_origin_main` | `igual` |
| 7 | El archivo de la otra sesión no cambió | `c7_triaje` | `igual` |
| 8 | `<SISTEMA>` y el kit no cambiaron durante la corrida | `50_sonda_insumos.sh` | la línea `obtenido:` de H3 |

Los registros de este proyecto no traen cláusulas «no autoriza» ni reglas de frontera que sumar (fuente:
`git grep -niE "no autoriza|frontera"` sobre `decisiones/` y `gobernanza_datos.md` sin líneas, sesión redactora).

Un número distinto de `0` en `equipo`, `cuenta`, `alias`, `persona`, `rbd`, `rut` o `ruta_sistema` se examina sin transcribir el valor: si es
una palabra o una cifra que coincide por azar (un conteo de establecimientos, dos fechas unidas por un guion), es
`dato:` con el archivo y la línea, y el 🔒 es PASA; mejor aún, se escribe de otra forma. Un nombre de
establecimiento no lo ve la sonda: lo revisa la lectura de FASE R paso 2. En el 🔒8, un cambio de otra sesión
en un archivo que ya se usó es FALLA; en uno que no se usó, ADVIERTE.

## 4. FASE 0: log, punto de retorno e hipótesis

1. Después del arranque, `bash <A>/50_crear_log.sh`, criterio `log: creado` y `repo: slep_simce_adecuado`. El
   log nace de `50_log_plantilla.md` con la ficha, el encabezado, el slot del bloque J y la sección
   `### FASE 0` abierta con su `dato: inicio`. Anexa las líneas `dato:` del arranque.
2. Con `<MEDIR>`, en este orden:

| H | Esperado | Comando |
|---|---|---|
| H1 | `bed252a710bafaf47b395de9934d608c` | `cat 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_0_entorno_esperado.txt 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_crear_log.sh 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_ficha_arranque.md 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_g1.sh 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_log_plantilla.md 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_medir.sh 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_rederivar.sh 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_sonda_fuentes.sh 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_sonda_g1.R 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_sonda_insumos.sh 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_sonda_invariantes.sh 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_sonda_partida.sh 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_sonda_privacidad.sh 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_utilidad.sh 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_verificar_log.sh \| md5sum \| cut -c1-32` |
| H2 | `base: 0aaabd0 / origin_main: 0aaabd0 / rama: main / divergencia: 0 0 / stash: 0 / staging: 0 / arbol_ajeno: 0 / triaje: sin_versionar / identidad_git: definida, con herramienta 0 / datos_versionados: 28` | `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_sonda_partida.sh` |
| H3 | `habilidad: iguales 1 de 1 / pautas: iguales 2 de 2 / plantillas: iguales 3 de 3 / utilidad: iguales 9 de 9 / kit: iguales 4 de 4` | `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_sonda_insumos.sh` |
| H4 | `00_run_all.R: ausente / 00_build.R: si / README.md: si / ESTADO.md: si / traspasos_vigentes: 1 / backlog: si / decisiones: 15 / escaner: si / gobernanza_datos.md: si / maneja_sensibles: false / tests: 0 / documentos_previos: 0 / reglas_del_proyecto: 0` | `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_sonda_fuentes.sh` |
| H5 | `slep_simce_adecuado` | `basename "$(git remote get-url origin)" .git` |
| H6 | `comparadas: 10 \| difieren: 0` | `Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/sonda_entorno.R" --variables=HERRAMIENTAS_DEV_PATH,CLAUDE_CODE_EFFORT_LEVEL,CLAUDE_CODE_SUBAGENT_MODEL --esperado=50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_0_entorno_esperado.txt 2>&1 \| tr -d "\r" > 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_0_entorno.txt; grep -E "^(difiere\|comparadas)" 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_0_entorno.txt` |
| H7 | `codigo: 0 / pautas: 2 \| coherentes: 2` | `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_utilidad.sh autoverificacion` |
| H8 | `universo: versionados 333, registros 15, ids_registrados 49, registros_sin_id 4, ids_citados 123 / carpetas: 10_utils/ 13, 20_insumos/ 39, 30_procesamiento/ 12, 40_salidas/ 2, 50_documentacion/ 252, docs/ 2, renv/ 3, raiz 10` | `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_g1.sh universo` |
| H9 | `10 0` | `awk -F": " "NF >= 2 { n++ } \$2 == \"\" { v++ } END { print n + 0, v + 0 }" 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_ficha_arranque.md` |

   Copia como `dato:` los valores de `claude` y de `var.CLAUDE_CODE_SUBAGENT_MODEL` de `50_0_entorno.txt`.
   Las reglas de cada fila distinta están en §0.2.
3. `md5sum <EXP>/50_encargo.md` → `encargo_md5` en la ficha; copia el anexo de auditoría a
   `auditoria_redaccion` (`completa: "si"` si «Condición de la sesión» dice `completa`; `bloquea`, `corregir`
   y `menor`, la suma de las líneas «Ronda N»).
4. Commit `docs(encargo)`. `git add --` del encargo y de cada archivo de `<A>`, por su nombre;
   `<MEDIR>` con esperado `18` y comando `git diff --cached --name-only | wc -l | tr -d " "`;
   `git commit -m "docs(encargo): documentacion_g1_v1" -- <esas rutas>`; `<MEDIR>` con esperado
   `docs(encargo): documentacion_g1_v1` y comando `git log -1 --format=%s`; `<MEDIR>` con esperado
   `c5_trailers: 0 / c5_identidad: 0 / c5_una_linea: si` y comando
   `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_sonda_invariantes.sh atribucion`; y `git rev-parse --short HEAD` → `hash_inicial`, en la
   ficha y como `dato:`. Los 18 archivos son el encargo, los quince de §10 y los dos que escribe esta
   fase (`50_0_base.txt` y `50_0_entorno.txt`); si `<MEDIR>` dejó un `50_medir_NNN.txt`, no entra aquí.
5. Cierra la sección con los rótulos de §7.1 y `dato: fin <date -Iseconds>`.

## 5. Tareas

**Grafo:** T1 es independiente; T2 requiere T1; T3 requiere T1 y T2; T4 requiere T2 y T3. Orden: T1, T2, T3, T4.
FASE R y FASE L están fuera del grafo y corren aunque una tarea se congele.

**Forma común.** Una fase por tarea, `### FASE T<n>: <título>`, con `Subagentes: 0`. Paso 0: abre la sección
con `dato: inicio <date -Iseconds>` y mide con `<MEDIR>` los insumos de `<SISTEMA>` que la tarea usa, justo
antes de usarlos (regla 3). Después lee, escribe el producto y lo mide con su sonda (regla 5). Cierre:
**verificación** (las filas de la tarea); **regresión**, «no tocó código»; **alcance**, `<MEDIR>` con esperado
`c1_commits: 0 / c1_arbol: 0 / c1_expediente: intacto / c1_calibracion: 1` y comando
`bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_sonda_invariantes.sh alcance` (`c1_expediente` dice que ni el encargo ni las piezas
cambiaron desde `docs(encargo)`); **commit**, ninguno; y la **sección**, con los rótulos de §7.1 y `dato: fin <date -Iseconds>`.

Todo producto abre con un título `#`, una línea con `<BASE>` abreviado y la fecha, y cierra con una sección
`## Hallazgos` (contradicciones entre registros, registros sin una pieza que el sistema espera, y lo que las
pautas, las plantillas o la habilidad no previeron), una viñeta por hallazgo con su fuente, o «ninguno».
Las celdas no quedan vacías. Ninguna celda lleva una barra vertical (una de las piezas corta por ella): se dice en palabras.

### T1: inventario de fuentes

Lee la habilidad entera (`<SISTEMA>/sistema/habilidad/documentar_proyecto/SKILL.md`) y la pauta técnica
(`<SISTEMA>/sistema/pautas/pauta_documentacion_tecnica.md`) hasta el final de su §4. Lista lo versionado con
`git ls-tree -r --name-only <BASE>`.

Paso 0: esperado `habilidad: iguales 1 de 1 / pautas: iguales 2 de 2`, comando
`bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_sonda_insumos.sh habilidad pautas`.

Producto, `<A>/50_t1_inventario_fuentes.md`, con estas secciones de nivel 2:

- `## Árbol medido`: `<BASE>`, la fecha de su commit y las dos líneas de H8, y si el árbol del escáner
  (`50_documentacion/estructura/estructura_actual.md`) es anterior a `<BASE>`.
- `## Inventario`: una tabla `| ruta | archivos | nivel | vigencia | que_es |` que cubre **todo** lo versionado
  en `<BASE>`.
  - `ruta`: un archivo, o una carpeta terminada en `/` cuando todos sus archivos comparten nivel y vigencia.
    Si un archivo calza con varias filas, cuenta en la más larga. Cada archivo de la raíz, de `activa/` y de
    `decisiones/` lleva su propia fila; cada script de `30_procesamiento/` y de `10_utils/`, también; los
    expedientes de `encargos/`, los traspasos archivados y los insumos se agrupan por carpeta.
  - `archivos`: cuántos cuentan en esa fila (el número solo).
  - `nivel`: `1` (estado actual: código, orquestador, dependencias), `2` (vigentes declarados), `3`
    (correctores: erratas, enmiendas y auditorías que corrigen un registro, y registros de pendientes), `4`
    (historia) o `no_fuente` (copias de las normas de la cartera, datos, bibliotecas de terceros, salidas
    generadas, configuración).
  - `vigencia`: empieza con `vigente`, `historia`, `copia de norma`, `dato`, `biblioteca` o `generado`, y lleva entre
    paréntesis su razón breve
    cuando no es evidente (una auditoría cuyos hallazgos ya se corrigieron, una versión anterior).
  - `que_es`: qué trae, en una frase, desde su encabezado; para una carpeta, qué agrupa.
- `## Fuentes de primer nivel`: una tabla `| fuente esperada | estado | cuál la cumple |` con las de H4; las
  ausentes dicen qué sección de los documentos queda afectada (pauta técnica, §4).
- `## Fuera de lo versionado`: `CLAUDE.md` (§1) y, si sigue sin versionar, el archivo de la otra sesión, solo
  por su nombre.
- `## Hallazgos`.

| Medición | Esperado | Comando |
|---|---|---|
| Cobertura del inventario | `inventario: versionados 333, cubiertos 333, sin_fila 0, ruta_repetida 0, fila_sin_archivo 0, conteo_distinto 0, nivel_invalido 0, sin_fila_propia 0, vigencia_invalida 0, nivel_contra_pauta 0, celda_vacia 0, secciones_faltantes 0` | `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_g1.sh inventario` |

### T2: libro de decisiones

Lee los quince registros enteros, en orden de fecha, y la plantilla
`<SISTEMA>/sistema/plantillas/libro_decisiones.md`; relee en la pauta técnica la §5, «Sección 9» (qué
decisión se selecciona).

Paso 0: esperado `habilidad: iguales 1 de 1 / pautas: iguales 2 de 2 / plantillas: iguales 3 de 3`, comando
`bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_sonda_insumos.sh habilidad pautas plantillas`. Después, `<MEDIR>` con esperado
`citados: ids 123, con_ese_id 43, sin_ese_id 80` y comando `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_g1.sh citados`, que escribe
`<A>/50_t2_citados.md`: los identificadores citados, los registros sin identificador propio y los
registrados que nadie cita.

Producto, `<A>/50_t2_libro_decisiones.md`:

- `## Libro`: una fila por identificador registrado, con las once columnas de la plantilla en su orden y estos
  nombres: `| id | archivo | fecha | sesion | tipo | estado | reemplaza | reemplazada_por | vigente_en | toca | seleccionada |`.
  - `id`: tal como lo escribe el registro. Un registro sin identificador propio lleva el id con que lo cita el
    backlog, un traspaso u otro registro (búscalo con `git grep`); si nadie le da uno, `sin_id:<tema>`, con el
    nombre del archivo sin la fecha ni `_decision_`. Un hallazgo de auditoría («B3») no es un id. Un registro sin id lleva una sola fila si
    un mismo id cubre todo lo que decide; si no, una por decisión, y las que nadie nombra llevan
    `sin_id:<tema>_<n>`. Los cuatro de hoy son `D-nombres`, `D16-1` (licencia), `D21-1` (Ley 21.719, traspaso v21) y
    `sin_id:repo_publico` (fuente: `git grep` en el backlog y los traspasos, sesión redactora; lo confirma tu
    lectura).
  - `archivo`: el nombre del archivo, sin la carpeta. `fecha`: la de esa decisión, `AAAA-MM-DD` (una enmienda
    lleva la suya, no la del archivo). `sesion`: el número solo, la
    sesión en que se tomó, o `no registrada`. Las filas van por fecha y, con la misma fecha, por archivo.
  - `tipo`: uno solo de `metodologica`, `gobernanza`, `arquitectura`, `interfaz` u `operacion`; el dominante,
    por lo que la decisión cambia. Es `metodologica` si cambia la definición, el universo, el denominador, el
    umbral, la clasificación o la presentación de una cifra, o la población que el producto trata.
  - `estado`: `vigente`; `enmendada` (sigue rigiendo, pero otra la amplía, la precisa o la corrige);
    `superada en parte` (una parte de su regla ya no rige); o `superada` (ya no rige).
  - `reemplaza`: los ids que esta decisión deroga, reemplaza, amplía, precisa, corrige o levanta, cada uno con la
    relación entre paréntesis; más lo que no tiene id, en palabras (por ejemplo, «A2 opción a
    (referencia_glosas_simce.md)»); o `ninguno`. En esta columna y en la siguiente no se nombra un id que no
    tenga una de esas seis relaciones. Un id citado que no tiene fila en el libro se nombra igual, sin recíproca.
  - `reemplazada_por`: lo recíproco, con los mismos ids, o en palabras si lo que la cambió no tiene id («enmienda del
    2026-09-25»); `ninguno` si y solo si el estado es `vigente`.
  - `vigente_en`: dónde está la regla que hoy rige (apartado del cuerpo, o la enmienda). `toca`: qué script,
    función, constante, producto o documento cambia. Si el registro no lo dice, `no registrado`.
  - `seleccionada`: `sí` si es `metodologica`, no está `superada` y un lector del sitio la necesita para
    entender una cifra; si no, `no`.
- `## Cobertura`, con estas cinco líneas literales, completadas:

  ```text
  - Identificadores citados en el backlog y en los traspasos: <N>
  - Con registro: <N>. Citados sin registro: <ids separados por comas, o ninguno>
  - Identificadores con formato distinto del habitual: <lista, o ninguno>
  - Equivalencias: <id citado> = <id del libro> (<archivo y apartado que lo dice>); ... | ninguna
  - Metodológicas no seleccionadas: <id> (<razón>); ... | ninguna
  ```

  Una equivalencia existe solo si un registro de `decisiones/`, el backlog o un traspaso la dice (por ejemplo, un
  registro que nombra el id de traspaso con que nació), y se cita dónde; hoy hay al menos dos, D15-1 con
  `D-color-nivel` y D20-1 con `D-celda-unico-establecimiento` (traspaso v20); con ella, el id citado cuenta como «con registro». Una decisión citada sin registro no
  lleva fila: su único lugar es esa lista.
- `## Decisiones citadas sin registro que cambian una cifra`: de la lista anterior, las que por lo que dice el
  backlog o el traspaso parecen metodológicas, con su cita; son candidatas a que el equipo pida un registro.
  Se buscan por id con `git grep`, no se lee cada traspaso archivado.
- `## Confirmación del equipo`: `- Estado: pendiente` y `- Fecha: pendiente`.
- `## Hallazgos`.

Antes de medir, el barrido de relaciones: `<MEDIR>` con esperado `lista leída, cada línea en el libro o descartada`
(descriptivo: el criterio es haber leído la lista, que por su largo queda en `<A>/50_medir_NNN.txt`; una salida vacía es un error del
comando) y comando
`MSYS_NO_PATHCONV=1 git grep -n -A1 -E "Derog|[Rr]eemplaz|[Ee]nmiend|[Aa]mpl[ií]|[Pp]recisa |[Cc]orregid|[Ss]uperse|SUPERSE|DESMENTID|SUSPENDID|sustituid|levanta|[Cc]orrig|[Ss]uperad|[Rr]evisi[oó]n del|sin efecto" HEAD -- 50_documentacion/activa/decisiones | cut -c41-`.

| Medición | Esperado | Comando |
|---|---|---|
| Forma, cobertura y relaciones | `libro: filas <n>, ids_repetidos 0, ids_sin_fila 0, registros_sin_fila 0, filas_sin_registro 0, fuera_de_lista 0, fecha_sin_registro 0, celda_vacia 0, estado_sin_reemplazo 0, sin_reciproca 0, seleccion_invalida 0, fuera_sin_razon 0, cobertura igual, confirmacion pendiente, secciones_faltantes 0`, con `<n>` igual a 53 (49 ids y cuatro registros sin id) salvo que un registro sin id lleve más de una fila | `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_g1.sh libro` |

En el `esperado:` se escribe el `<n>` que el libro tiene al medir.

### T3: etapas, hitos y momentos

Lee enteros el backlog, `ESTADO.md` y el traspaso vigente; de la pauta técnica, la §5, «Sección 2»; de la
pauta de guía (`<SISTEMA>/sistema/pautas/pauta_guia_uso.md`), la §5, «Sección 3».

Paso 0, tres mediciones: esperado `habilidad: iguales 1 de 1 / pautas: iguales 2 de 2 / utilidad: iguales 9 de 9`,
comando `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_sonda_insumos.sh habilidad pautas utilidad`; esperado
`codigo: 0 / sesiones: 37 | sin_sesion: 1 | cambios_sumados: 285 | total_declarado: 285 | coincide: si`,
comando `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_utilidad.sh tabla_sesiones` (escribe `<A>/50_t3_tabla_sesiones.md`; un código `1` es
una contradicción del backlog: hallazgo, y se sigue; un `2` congela la tarea); y esperado
`fechas: sesiones 37, sin_fecha 0, sin_commit 0, difieren 9, difiere_backlog 0`, comando
`bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_g1.sh fechas` (escribe `<A>/50_t3_fechas.md`).

Producto, `<A>/50_t3_etapas_hitos.md`:

- `## Etapas`: entre tres y ocho, que cubren todas las sesiones sin huecos ni traslapes. Columnas:
  `| # | Etapa propuesta | Sesiones | Fechas | Criterio de corte | Hitos candidatos y su fuente |`.
  - `Sesiones`: `N a M`, o `N` si es una sola. `Fechas`: `AAAA-MM-DD a AAAA-MM-DD`, la `fecha_traspaso` de la
    primera y de la última sesión en `50_t3_fechas.md` (si es una sesión, una fecha).
  - `Criterio de corte`: qué cambió ahí (el foco de la tabla de sesiones, la primera publicación de un
    producto o una decisión que cambia una cifra), con su cita. La fila sin sesión del backlog se nombra en
    la etapa donde cae.
- `## Hitos`: `| fecha | hito | registro | sesion |`. Al menos el inicio (la fecha escrita en el traspaso v01), la primera publicación de cada página
  del sitio y las decisiones seleccionadas en T2 que cambian una cifra ya publicada. `registro` es donde está
  la fecha: `commit <hash>` (el archivo publicado y su primera aparición salen de
  `git log --diff-filter=A --format="%h %ad %s" --date=short -- docs/<página>`) o la ruta de un archivo
  versionado que la trae escrita. Si un hito tiene dos fechas, va la de su propio registro y la otra se anota
  en «Hallazgos». `sesion`: el número o `ninguna`.
- `## Momentos para el lector`: `| # | Momento | Qué cambia para el lector | Fuente |`, unos cinco. Entra lo
  que cambia qué se ve, cómo se lee una cifra o de dónde vienen los datos; dicho sin sesiones, encargos ni
  nombres de archivos en las dos primeras columnas de texto. `Fuente`: `[backlog N]` o el id de una decisión.
- `## Estado actual y proyección`: las fuentes que usará la sección 2 del documento técnico para sus bloques
  2.3 y 2.4 (del traspaso vigente y `ESTADO.md`), como lista con su cita, sin fechas que nadie comprometió.
- `## Hallazgos`, con las sesiones cuya fecha de commit difiere de la del traspaso.

| Medición | Esperado | Comando |
|---|---|---|
| Continuidad, fechas y fuentes | `etapas: etapas en_rango, sesiones continuas, fechas_distintas 0, celda_vacia 0, hitos_sin_registro 0, momentos_sin_fuente 0, secciones_faltantes 0` | `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_g1.sh etapas` |

### T4: esquema de los dos documentos

Lee la plantilla `<SISTEMA>/sistema/plantillas/esquema.md`, las §3 y §4 de las dos pautas y, para medir cada
predicado, el contenido mínimo de esa sección en su §5; la ficha de arranque; y enteros `README.md` y
`gobernanza_datos.md`, que sostienen varios predicados.

Paso 0: esperado `habilidad: iguales 1 de 1 / pautas: iguales 2 de 2 / plantillas: iguales 3 de 3`, comando
`bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_sonda_insumos.sh habilidad pautas plantillas`.

Productos, `<A>/50_t4_esquema_tecnico.md` y `<A>/50_t4_esquema_guia.md`, con las cinco secciones de la
plantilla y estos títulos:

- `## 1. Identificación`: lo que pide la plantilla (versión que se generará: `v1`; la línea de versión de la
  pauta, transcrita), los lectores de la ficha y el supuesto (a) de §2 sobre qué cubre «Reporte interactivo»,
  como pregunta cerrada para el equipo.
- `## 2. Secciones activas`:
  `| # | Sección | Exigida por el tipo | Predicado | Medición | Activa |`, una fila por sección de la §4 de su
  pauta, con el número, el nombre y el texto de «Aplica» copiados literales. `Exigida por el tipo`: `sí`
  (todas, por el tipo). `Medición`: el comando o el registro que muestra si el predicado se cumple, con su
  resultado; en una sección «Siempre», la fuente de primer nivel que tiene y, si le falta una, cuál.
  `Activa`: `sí` o `no aplica`.
- `## 3. Decisiones metodológicas seleccionadas`:
  `| Orden | Identificador | Archivo | Qué cambia de la cifra | Entra a la guía |`. En el técnico, exactamente
  las `seleccionada: sí` del libro; en la guía, exactamente las que en el técnico dicen `sí` en la última
  columna, con el orden propuesto para el lector (primero lo que cambia qué resultados entran en una cifra).
  Debajo de la tabla del técnico, la línea `- Quedan fuera: <id> (<razón>); ... | ninguna`, copiada de
  «Metodológicas no seleccionadas» del libro. «Qué cambia de la cifra» nombra una de las siete cosas de la plantilla y dice cuál es el cambio, desde el
  registro.
- `## 4. Etapas e hitos candidatos`: en el técnico, la tabla `## Etapas` de T3, copiada igual; en la guía, la
  tabla de momentos de T3, copiada igual.
- `## 5. Aprobación del equipo`: `- Estado: pendiente` y `- Fecha y cambios pedidos: ninguno`.
- `## Hallazgos`, con las secciones que saldrán débiles por falta de fuente y las preguntas que el equipo tiene
  que responder al aprobar, cada una cerrada.

| Medición | Esperado | Comando |
|---|---|---|
| Esquema técnico | `esquema_tecnico: secciones 16, distintas_de_la_pauta 0, sin_medicion 0, activa_invalida 0, no_exigida 0, decisiones iguales, entra_invalida 0, linea_de_tiempo igual_a_t3, aprobacion pendiente, secciones_faltantes 0` | `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_g1.sh esquema_tecnico` |
| Esquema de la guía | `esquema_guia: secciones 11, distintas_de_la_pauta 0, sin_medicion 0, activa_invalida 0, no_exigida 0, decisiones iguales, entra_invalida 0, linea_de_tiempo igual_a_t3, aprobacion pendiente, secciones_faltantes 0` | `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_g1.sh esquema_guia` |

## 6. FASE R: auditoría propia y reparación (obligatoria)

Corre siempre después de T4, congeladas incluidas. La reparación cambia el trabajo, nunca el criterio, la
tolerancia, el valor esperado ni la meta. La sección es `### FASE R: auditoría y reparación`, con sus dos
horas y los rótulos de §7.1 después del veredicto.

1. **Inventario de afirmaciones auditables**, derivado del log y no de la memoria: cada línea
   `Verificación:`, cada cifra de las secciones, cada 🔒 y el alcance global, numeradas `R-01`, `R-02`, ...,
   en `<A>/50_r_inventario.txt`, que el log cita con su número de filas y su md5, **antes** de auditar nada. Lleva además una fila por cada decisión con estado
   distinto de `vigente`, una por cada decisión seleccionada y una por cada hito.
2. **Re-derivación independiente**, cada afirmación con un comando distinto del que la produjo.
   - Cifras: `<MEDIR>` con comando `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_rederivar.sh` y esperado
     `versionados: 333 / suma_inventario: 333 / ids_registrados: 49 / filas_del_libro: <n> / archivos_del_libro: 15 / cambios_del_backlog: 285 / entradas_del_backlog: 285 / sesiones_por_traspaso: 37 / seleccionadas_libro_y_tecnico: <k> <k>`,
     con `<n>` y `<k>` los del libro.
   - Decisiones: por cada fila del inventario, se abre otra vez el registro por su apartado y se comparan
     fecha, estado, relación y qué cambia de la cifra con lo escrito en el libro y en el esquema (de las demás filas, la
     sonda comprueba que la fecha esté escrita en su registro); en las filas `sin_id:`,
     además, la reciprocidad, que la sonda no ve. Hitos: la
     fecha, con `git show -s --format=%as <hash>` o con `git grep` en su archivo.
   - Texto: se relee cada producto completo contra las reglas de §0.4 (b) y §3: ningún nombre de persona ni de
     establecimiento, ni su código escrito de otra forma, ninguna justificación redactada, ninguna fila sin fuente.
3. **Invariantes:** `<MEDIR>` con comando `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_sonda_invariantes.sh` y esperado
   `c1_commits: 0 / c1_arbol: 0 / c1_expediente: intacto / c1_calibracion: 1 / c2_datos: igual / c2_calibracion: 1 / c5_trailers: 0 / c5_identidad: 0 / c5_una_linea: si / c6_origin_main: igual / c7_triaje: igual`;
   `<MEDIR>` con comando `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_sonda_privacidad.sh 50_documentacion/encargos/202612/20261222_documentacion_g1_v1` y esperado
   `calibraciones: 6 de 6 / ruta_sistema: 0 / rut: 0 / correo: 0 / rbd: 0 / persona: 0 / home: 0 / kit: 0 / equipo: 0 / cuenta: 0 / alias: 0 / atribucion: 0`;
   y `<MEDIR>` con comando `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_sonda_insumos.sh` y esperado el `obtenido:` de H3. PASA o FALLA por
   cada 🔒 de §3, con su salida.
4. **Alcance global:** las líneas `c1_` del paso 3, y
   `md5sum 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/50_encargo.md` igual a `encargo_md5` (distinto, BLOQUEA).
5. **Regresión completa:** las cinco sondas de producto otra vez, cada una con el esperado de su tarea
   (`inventario`, `libro`, `etapas`, `esquema_tecnico`, `esquema_guia`), y `<MEDIR>` de
   `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_g1.sh resumen` con esperado `tres líneas de conteos` (descriptivo), que van a «Cifras».
6. **Control positivo:** `<MEDIR>` con comando `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_g1.sh plantar` y esperado
   `plantados: 37, disparan 37`: cada caso es una copia de un producto en el temporal con un defecto, y su
   gemelo sin defecto tiene que dar la línea original. Un caso `sin_cambio` (el producto no trae qué plantar)
   es `dato:`; un `no_dispara` es ADVIERTE y defecto de la sonda, con su caso. Una auditoría que solo confirmó no auditó. Con una tarea congelada, el control no corre y se
   declara.
7. **Veredicto por hallazgo, con severidad:**
   - **BLOQUEA:** gobernanza de datos, 🔒 en FALLA, datos alterados, alcance violado, historia divergente. No
     se repara: se congela la tarea de origen, se registra como duda con pregunta cerrada y, si compromete el repositorio, se pasa a FASE L.
   - **REPARA:** defecto del propio trabajo, dentro del ALCANCE, que no toca un 🔒 y tiene verificación
     disponible (una fila del libro, una fecha, una cita).
   - **ADVIERTE:** discrepancia sin efecto sobre la meta ni los invariantes, o riesgo que esta sesión no puede
     medir.

   Sin hallazgos, «0 hallazgos» se declara junto con el control positivo, o no se declara.
8. **Ciclo de reparación (máximo 2 ciclos).** Por cada REPARA: causa raíz; corrección en el producto; la misma
   comprobación que lo detectó y otra distinta; las cinco sondas del paso 5; los pasos 2 a 4 sobre lo tocado; y su
   fila en la tabla. Sin commit
   propio: el producto corregido viaja en `docs(log)` (la columna `commit` dice `docs(log)`, y `reparados` en
   la ficha es `0`, porque cuenta commits `fix(auditoria)`; el número real va en el bloque J, en «Auditoría»,
   después de `reparados 0`, entre paréntesis). Lo que sobrevive al segundo ciclo queda como pendiente.
9. **Prohibiciones:** ajustar un criterio, una sonda, una tolerancia o un esperado para que pase; ampliar un
   ALCANCE; tocar un 🔒; borrar o editar evidencia ya escrita en el log; reparar un BLOQUEA; lanzar
   subagentes.
10. **Salida:** la tabla
    `| id | afirmación | comando de re-derivación | esperado | obtenido | severidad | acción | commit | re-verificación |`
    (sin hallazgo, `ninguna`; las filas del inventario sin hallazgo se pueden agrupar por rango de ids si
    comparten comando) y el **veredicto global**: `APROBADO`, `APROBADO CON ADVERTENCIAS`, `OBSERVADO` (REPARA
    abiertos tras dos ciclos) o `BLOQUEADO`.

## 7. FASE L: cierre del log (última, obligatoria)

Corre siempre. No lleva sección `###`: su contenido es `## Cierre`.

1. **Árbol:** escribe primero el encabezado `## Cierre` y, debajo, `<MEDIR>` del alcance, como en §5. Otra cosa se anota y no se limpia.
2. **`## Cierre`**, con trece puntos numerados y estos rótulos: 1. `Resumen de la sesión`; 2.
   `Inventario de commits` (de `git log <hash_inicial>..HEAD --oneline`); 3. `Tabla de auditoría` (referencia a
   FASE R); 4. `Verificación de invariantes` (ocho viñetas `- 🔒<n> <qué>: PASA (<evidencia>)` o `FALLA`); 5.
   `Decisiones del usuario registradas`; 6. `Estado de cifras/datos críticos` (las tres líneas de `resumen`,
   la de `citados` y la de `fechas`); 7. `Dudas y pendientes consolidados` (una línea `- duda: ` por duda, con
   su pregunta cerrada, en la columna 0); 8. `Registro de errores`; 9. `Notas para el revisor`, con los
   **hallazgos sobre el sistema** (lo que las pautas, las plantillas, la habilidad o las utilidades no
   previeron para este proyecto), que son lo que la etapa siguiente del sistema consume; 10.
   `Estado de cierre`; 11. `Calidad del encargo`; 12. `Fricciones de entorno`; 13. `Intervenciones y tiempos`
   (una línea `- intervencion: ` por evento, en la columna 0; inicio, fin, duración, estimación, la suma de
   las duraciones de las seis secciones y las compactaciones de contexto con su fase).
   El punto 8 es una sola tabla:

   ```markdown
   | id | origen | tipo | fase | cita | que_ocurrio | que_debio_decir | costo | escapo_a | patron | gatillo | regla_propuesta |
   |---|---|---|---|---|---|---|---|---|---|---|---|
   ```

   una fila por error propio (`EP-NN`, `ejecucion`, tipo de: `lectura_agrupada`, `medicion_en_tanda`,
   `medicion_sin_preregistro`, `cifra_sin_medir`, `comando_fuera_de_forma`, `ruta_absoluta`,
   `edicion_del_log`, `orden_de_pasos`, `esperado_mal_transcrito`, `ficha_invalida`, `invariante_mal_citado`,
   `lectura_fuera_de_insumos`, `guion_propio`, `otro`), defecto del encargo (`DE-NN`, `encargo`:
   `premisa_refutada`, `residual_disparada`, `alcance_insuficiente`, `ambiguedad_interpretada`,
   `insumo_faltante`, `paso_inejecutable`, `texto_instalado_impreciso`, `costo_desproporcionado`), regla que
   costó sin proteger (`DP-NN`, `protocolo`: `regla_inviable`, `regla_contradictoria`, `regla_ambigua`,
   `costo_desproporcionado`) o fricción (`FE-NN`, `entorno`, una palabra en snake_case; `pausa` para una
   detención ajena al titular). `costo`: `ninguno`, `rehecho`, `tarea_congelada`, `llamadas_extra <n>` o
   `minutos <n>`. `escapo_a`: en `encargo`, `capa1`, `conformidad`, `tecnico`, `simulacion`, `segunda_ronda`,
   `no_detectable` o `ninguna_capa_lo_cubre`; en los demás, `no_aplica`. `patron`: `PAT-NN`,
   `PAT-NUEVO-<slug>` u `otro`. Sin eventos, una fila cuya primera celda es `ninguno`. **Sondeo del
   protocolo:** por cada regla que costó más de una llamada, «¿evitó un riesgo real en esta corrida?»; un
   «no» es una fila `protocolo` con su costo.
3. **Bloque J:** `git rev-parse --short HEAD` → `hash_final`. Reemplaza la línea `(lo rellena FASE L)` por
   estas quince, copiadas del detalle:

   ```markdown
   - Meta y resultado: <qué se pidió> → <cumplida | parcial | no cumplida>, en una línea.
   - Estado por tarea: T1 <completada | congelada | no ejecutada> (<condición o docs(log)>); T2 <...> (<...>); T3 <...> (<...>); T4 <...> (<...>).
   - Commits: <N> en <hash_inicial>..<hash_final> (`git log --oneline --first-parent`; sin contar `docs(encargo)`, que es hash_inicial, ni `docs(log)`), de los cuales <k> fix(auditoria).
   - Auditoría (FASE R): <veredicto | omitida: <causa>>; hallazgos B/R/A = <b>/<r>/<a>; reparados <n>; abiertos <m> (<ids>).
   - Auditoría de redacción: nivel <n> (puntaje <p>); rondas <r>; BLOQUEA/CORREGIR/MENOR = <b>/<c>/<m>; MENOR abiertos <k>.
   - Invariantes: <n>/8 PASA; FALLA: <nombres o ninguno>.
   - Cifras críticas: <las tres líneas de resumen, en una>.
   - Decisiones autónomas de mayor riesgo: hasta 3, cada una con la alternativa descartada.
   - Desviaciones respecto del encargo: <dónde lo ejecutado difiere de lo escrito | ninguna>.
   - Calidad del encargo: <N> defectos (<tipos>); escapo_a: <capa o revisor por defecto> | ninguno.
   - Dudas abiertas: <N>; las 3 más bloqueantes con su pregunta cerrada.
   - Errores propios: <N> registrados (4.1); los que costaron más de un turno.
   - Qué debe verificar el revisor por sí mismo: <lo que esta sesión no pudo medir con independencia>.
   - No publicado / queda al usuario: <push de los commits; aprobar los esquemas y el libro; <TMP>>.
   - Ejecución: celda C-COD; modelo claude-opus-5-6; esfuerzo high; orquestación secuencial; subagentes 0, por contrato; estimado sin base; duración <hh:mm> (ficha; activa <min | no_medible>); compactaciones de contexto <n>.
   ```

   Criterio de la meta: `cumplida` si las cuatro tareas están completadas y FASE R no es `BLOQUEADO`;
   `no cumplida` si T4 no produjo los dos esquemas; si no, `parcial`.
4. **Ficha:** ninguna clave `null` (lo que no se mide, `no_medible`). `fin` con `date -Iseconds`;
   `hash_final`; `resultado_meta` (`cumplida`, `parcial` o `no_cumplida`); `tareas`, `fase_r`, `invariantes`
   (`total: 8`) y `errores_por_origen` desde su detalle; `dudas_abiertas` e `intervenciones_humanas`, el
   número de líneas con su prefijo; `compactaciones_contexto: {n: <n>, fases: [<fases>]}`;
   `subagentes: {opus: 0, intermedios: 0}`;
   `ejecucion: {celda: C-COD, modelo: claude-opus-5-6, esfuerzo: high, orquestacion: secuencial}`;
   `tiempos: {estimacion_min: sin_base, duracion_min: <fin menos inicio>, espera_humana_min: no_medible, duracion_activa_min: <suma de las seis secciones, o no_medible si hubo una fila pausa o falta una hora>, desvio_estimacion: no_medible}`;
   `push: "no"`. Van entre comillas `encargo_md5`, los hashes, `completa`, `fase_r.veredicto` y `push`.
5. **Validación:** `<MEDIR>` con esperado
   `valida 50_documentacion/encargos/202612/20261222_documentacion_g1_v1 / rc 0` y comando
   `Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/98_indexar_encargos.R" --repo=. --validar=50_documentacion/encargos/202612/20261222_documentacion_g1_v1/50_log.md 2>/dev/null | tr -d "\r"; echo "rc ${PIPESTATUS[0]}"`.
   Con `rc 1`, se corrige desde el detalle y se valida otra vez (un reintento); si persiste o es `2`,
   `ficha: no validada (<causa>)` en `## Cierre`, y se sigue.
6. **Privacidad:** `<MEDIR>` de `50_sonda_privacidad.sh` sobre `<EXP>`, con el esperado de FASE R paso 3. Un hit
   se reemplaza por un conteo o por su ubicación antes del commit, y se declara.
7. **Verificación del archivo**, corrida directo y escrita como `dato:`: `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_verificar_log.sh`,
   criterio `primera_linea: si`, `salto_final: si`, `retorno_de_carro: 0`, `fases: 6`, `paridad: si`,
   `juicio: 1`, `fichas_null: 0` y `anexos_con_retorno_de_carro: 0`; y
   `Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/medir.R" --revisar=50_documentacion/encargos/202612/20261222_documentacion_g1_v1/50_log.md`,
   criterio `sin_medir: 0`. Lo que falte va dentro de `## Cierre` como `- faltante: <qué>`. Desde aquí el log no
   se edita.
8. **Índice y commit.** `git add --` del log y de cada archivo de `<A>` que `git status --porcelain
   --untracked-files=all -- 50_documentacion/encargos/202612/20261222_documentacion_g1_v1` liste en ese momento, por su nombre;
   `Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/98_indexar_encargos.R" --repo=. --escribir`
   y `git add --` del índice si cambió; `git diff --cached --name-only`, igual a esa lista;
   `git commit -m "docs(log): documentacion_g1_v1" -- <lista>`. Después, a la terminal,
   `bash 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_sonda_invariantes.sh`, con el esperado de FASE R paso 3, y `git status --porcelain`, que solo
   puede listar el archivo de la otra sesión.
9. **Estado de cierre:** qué quedó commiteado, que nada se publicó y el hash de `docs(log)`
   (`git log -1 --format=%h`), que va solo al reporte.

### 7.1 Rótulos de cierre de una sección

Toda sección cierra con estos catorce rótulos, en este orden y al comienzo de su línea, y su última línea es
la hora. En una sección, errores, defectos, fricciones, intervenciones y dudas van como viñetas con su id, sin
los prefijos `- duda: ` ni `- intervencion: `, que son solo de `## Cierre`. Dentro de una sección no se abre
otro encabezado.

```text
Estado: <completada | congelada (<condición>) | no ejecutada (<dependencia>)>
Commits: <hash y asunto de cada uno, o ninguno>
Cambios sustantivos: <qué cambió y por qué>
Verificación: <los tripletes de arriba, el criterio principal y los controles>
Alcance: <el control de alcance y el md5 del encargo>
Regresión: <qué corrió y contra qué, o «no tocó código»>
Subagentes: <rol, modelo y esfuerzo de cada uno, o 0 (sin subagentes)>
Bugs: <cuáles, con su intento, o ninguno>
Decisiones autónomas: <cuáles, con su alternativa y su reversibilidad, o ninguna>
Errores propios: <ids, o ninguno>
Defectos del encargo: <ids, o ninguno>
Fricciones de entorno: <ids, o ninguna>
Intervenciones humanas: <cuáles, o ninguna>
Dudas: <cuáles, o ninguna>
dato: fin <date -Iseconds>
```

Una salida de más de 30 líneas no va al log: va a un anexo o a `<TMP>`, y el log la cita con su md5.

## 8. Reporte final

- **Primera línea:** la salida literal de
  `bash -c 'ls -ln 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/50_log.md; wc -l 50_documentacion/encargos/202612/20261222_documentacion_g1_v1/50_log.md'` y el hash de `docs(log)`.
- **Segundo bloque:** el bloque J, copiado tal cual.
- **Qué aprueba el equipo**, para el titular: las rutas de los dos esquemas y del libro; las preguntas
  cerradas que quedaron en sus «Hallazgos», juntas y numeradas; y cómo se responde (en el apartado de
  aprobación de cada archivo o en el chat de la sesión redactora). G2 no se redacta sin esa aprobación.
- Después: los hashes, las verificaciones con su línea, los pendientes y lo que falló o sorprendió («nada» si
  nada). Si el remoto avanzó mientras el encargo corría, el titular integra con un commit de merge y nada se
  rehace, salvo que el commit ajeno toque el expediente.
- **Bloque 80/20:** la salida estándar, literal, de
  `Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/98_indexar_encargos.R" --repo=. --resumen=50_documentacion/encargos/202612/20261222_documentacion_g1_v1/50_log.md`,
  corrida después de `docs(log)`; si falla, `bloque 80/20: no derivado (<causa>)`.
- Publicar es del titular. El reporte no da el comando de push: la sesión redactora lo entrega después de
  evaluar el log.
- **Última línea, literal:**

  ```text
  → Sesión redactora: lee completo `50_documentacion/encargos/202612/20261222_documentacion_g1_v1/50_log.md` (commit docs(log) <hash>, <N> líneas) antes de evaluar y escribe su evaluación en `50_documentacion/encargos/202612/20261222_documentacion_g1_v1/50_evaluacion.md`. Este reporte es un resumen y no reemplaza al log.
  ```

## 9. Exclusiones y desviaciones

**Excluido, con su razón:** G2 y G3 (exigen que el equipo apruebe el esquema: compuerta del titular); los
pendientes propios del proyecto (la ordenación y la suite, el triaje de auditorías, el popup de
establecimientos), que son de sus sesiones; y los arreglos del sistema o del kit que aparezcan, que van como
hallazgo.

**Desviaciones declaradas:**

1. El perfil de encargo del sistema pide un commit por tarea; el protocolo de encargos dice que `anexos/` viaja
   en `docs(log)`. Manda el protocolo: las tareas no commitean.
2. Las piezas vienen depositadas en `<A>` con su md5, y no incrustadas en el encargo; por eso entran en
   `docs(encargo)`, con los dos archivos que escribe FASE 0 (`50_0_base.txt` y `50_0_entorno.txt`). Es la forma que ya usan los encargos de este repositorio.
3. `<MEDIR>` es la réplica en bash de `medir.R`, que en Windows recibe cortado un argumento con `|`; escribe las
   mismas líneas y `medir.R --revisar` las reconoce.
4. La plantilla del esquema pide etapas y momentos en los dos documentos: aquí las etapas van en el técnico y los
   momentos en la guía, que es donde se usan.
5. FASE R deja su inventario en un anexo y no hace commits `fix(auditoria)`, porque los productos se commitean
   recién en `docs(log)`.
6. La versión de Claude Code se mide en el arranque, y las hipótesis de entorno antes de `docs(encargo)`: una
   versión anterior a la que pide el modelo no gasta el expediente.

## 10. Piezas

Están en `<A>`. H1 compara el md5 de todas juntas, en el orden de la tabla; si difiere, el md5 de cada una dice
cuál.

| Archivo | Qué hace | md5 |
|---|---|---|
| `50_0_entorno_esperado.txt` | claves esperadas de la sonda de entorno (H6) | `3b13e1031bba1ed857b14384840541ec` |
| `50_crear_log.sh` | crea el log desde su plantilla | `28ccdd2181cfd3b7e1c7cad928179784` |
| `50_ficha_arranque.md` | la ficha de arranque del equipo, sin cambios | `2e2159330b767d27d0dfeabffb4a4e49` |
| `50_g1.sh` | corre `50_sonda_g1.R` con sus rutas | `d67223201b5ec765def2411308b30b74` |
| `50_log_plantilla.md` | plantilla del log, con la ficha | `e20157b91f054e3b75bf9eac43f28378` |
| `50_medir.sh` | `<MEDIR>` | `f1ff804faaed79e7ed04d446ea2909b9` |
| `50_rederivar.sh` | cifras por otra vía (FASE R) | `a5c0ffb47e19a00bd3797f82af44dbda` |
| `50_sonda_fuentes.sh` | fuentes de primer nivel (H4) | `df288d88b20cec206e8541bce62f8cca` |
| `50_sonda_g1.R` | universo, tablas derivadas, sondas de los productos y control positivo; solo R base | `e863785edee6336e4d987e4af5689355` |
| `50_sonda_insumos.sh` | md5 de `<SISTEMA>` y blobs del kit (H3, 🔒8) | `51ece9f0263115ff142baf0123fc25fb` |
| `50_sonda_invariantes.sh` | 🔒1, 2, 5, 6 y 7 | `94205fda2ff4385753bae0ad37d1bc1d` |
| `50_sonda_partida.sh` | estado de partida y `<BASE>` (H2) | `764fd99d405411e9eeac3f37a48c4181` |
| `50_sonda_privacidad.sh` | 🔒3 y 4 | `f75a9539d53844a42f0c46403d5436f8` |
| `50_utilidad.sh` | corre la utilidad desde la raíz de `<SISTEMA>` | `2fc14a6b0befb7006c85a5b0bab75551` |
| `50_verificar_log.sh` | forma del log (FASE L) | `72b0fe8fdc5f528433348c7fa5b63270` |

## Anexo de auditoría de redacción
- Nivel: 2 (puntaje 3: C3, C6; según puntaje)
- Rondas: 1 de 3 (ronda 1: conformidad y criterios, técnico, simulación; ronda 2: no corrió: sin BLOQUEA en la ronda 1)
- Capa 1: auditar_borrador premisas 0, cifras 0, bloques 0, bash 0, secretos 0, modelo 0, no_reejecutables 0; --anexo código 0; corrió sobre la versión que se entrega
- Decisiones de la sesión entregadas a los revisores: foco de la sesión 8, puntos 1 a 4
- Ronda 1: BLOQUEA 0, CORREGIR 24, MENOR 25
- Abiertos: BLOQUEA 0, CORREGIR 0, MENOR 0
- MENOR abiertos: ninguno
- Puntos de elección resueltos (niveles 2 y 3): 14
- Límite declarado: ninguna pieza corrió en Git Bash ni en R para Windows (la shell de la sesión redactora es Linux); se miden en FASE 0 antes del primer commit (H1 a H9). Seis son adaptaciones de piezas que ya corrieron en esa estación en los encargos de `sistema_documentacion_proyectos` (`50_medir.sh`, `50_crear_log.sh`, `50_sonda_partida.sh`, `50_sonda_invariantes.sh`, `50_sonda_privacidad.sh` y `50_verificar_log.sh`); `50_sonda_g1.R`, `50_g1.sh`, `50_utilidad.sh`, `50_sonda_insumos.sh`, `50_sonda_fuentes.sh` y `50_rederivar.sh` son nuevas. Tampoco se midieron la versión de Claude Code instalada hoy ni los diálogos de permisos. La página de resumen de modelos de Anthropic no abrió; se leyó la del modelo declarado y la de configuración de Claude Code
- Condición de la sesión: completa

Conteo de la ronda 1, suma de los tres revisores con hallazgos repetidos entre ellos: conformidad 0/12/8, técnico
0/6/9 y simulación 0/6/8 (BLOQUEA/CORREGIR/MENOR). Después de corregir, la sesión redactora repitió sobre un clon en
`0aaabd0` la corrida completa (FASE 0 a FASE L, con productos de muestra) y los controles de la tabla. El revisor
técnico armó además un libro de decisiones con los quince registros reales, con la sonda de la primera versión.

**Hallazgos sobre el perfil de encargo 0.8** (para la etapa 4 del sistema): su §2.2 dice que G1 es nivel 1 si no suma
otro criterio, y suma C3, porque corre utilidades de otro repositorio; su §1 pide un commit por tarea y el protocolo no
lo admite para `anexos/`; su §2.4, premisa 1, nombra `00_run_all.R` y este proyecto tiene `00_build.R`; su §3 no dice
qué lleva cada documento de lo que la plantilla del esquema pide en los dos.

| criterio | caso plantado | dispara | no dispara en falso |
|---|---|---|---|
| Inventario | fila quitada, repetida, inexistente; conteo, nivel, nivel contra la pauta y vigencia cambiados; sección quitada (`plantar`) | si | si |
| Libro | fila quitada y repetida; tipo, estado, fecha, relación sin recíproca, celda vacía, selección, razón, cobertura y confirmación (`plantar`) | si | si |
| Etapas, hitos y momentos | etapa quitada, fecha de etapa y de hito cambiadas, fuente quitada (`plantar`) | si | si |
| Esquemas | sección quitada, predicado, medición, activa, exigida, decisión, etapa o momento y aprobación cambiados (`plantar`) | si | si |
| Control positivo (`plantados: 37, disparan 37`) | una pauta con dos encabezados «## 5.» dejaba un caso sin disparar en la primera versión | si | si |
| H2, partida | otra rama, un commit de más, staging, stash y un archivo ajeno en un clon | si | si |
| H3 y 🔒8, insumos | una plantilla del sistema con una línea de más | si | si |
| H4, fuentes | orquestador y README fuera del índice | si | si |
| H6, versión de Claude Code | 2.1.352 y 2.1.353 contra 2.1.354 y posteriores | si | si |
| 🔒1 | un archivo nuevo en `activa/`; una pieza editada, y después commiteada | si | si |
| 🔒2 | un csv en `anexos/` (revisor de conformidad) | si | si |
| 🔒3 | un RBD con su número y el nombre del autor de git; gemelo, un nombre de columna y un conteo de establecimientos | si | si |
| 🔒4 | las calibraciones de la propia pieza (`6 de 6`) | si | si |
| 🔒5 | un commit con una línea de coautoría de la herramienta | si | si |
| 🔒6 | `origin/main` en otro commit (revisor de conformidad) | si | si |
| 🔒7 | una línea de más en el archivo de la otra sesión | si | si |
| Forma del log | un `esperado:` sin su `obtenido:`, una ficha con `null` y un anexo con retorno de carro | si | si |
