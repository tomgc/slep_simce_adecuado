# Encargo: documentación de slep_simce_adecuado, G2 (lectura, redacción y verificación de la propuesta base)

> Léelo completo, hasta el anexo de auditoría, antes de la primera llamada que escribe (§0.1).

## 0. Encabezado de contrato

- **Fecha de depósito:** 2026-12-22 (fuente: fecha de la sesión redactora, sesión 8 de `sistema_documentacion_proyectos`).
- **Estación:** la **estación Windows** del titular, con Claude Code en `C:\GitHub\slep_simce_adecuado`.
- **Meta:** entregar la propuesta base de los dos documentos, la documentación técnica y la guía de uso, según los
  esquemas que el titular aprobó el 2026-12-22, con su respaldo, su lista de vacíos, su verificación independiente
  y su manifiesto. Es el segundo de los tres encargos de la generación (G1, G2 y G3). No modifica registros ni
  código, no arregla lo que documenta y no publica.
- **MODO:** autónomo, todo en este turno; ninguna pregunta al titular espera respuesta. **Subagentes:** solo los
  revisores de T5, de lectura (tope 4 simultáneos, 0 que escriben, total 10).
- **EJECUCIÓN:** celda C-COD; modelo claude-opus-5-6; esfuerzo high; orquestación secuencial; subagentes tope 4 simultáneos (0 que escriben), total 10; juicio claude-opus-5-6 high; mecánicos claude-opus-5-6 high
- **ESTIMACIÓN:** sin base (n < 5) (fuente: `50_documentacion/activa/50_calibracion_encargos.md` del kit, corte 2026-12-22: sin fila de C-COD con el modelo vigente ni con `claude-fable-5-2`, el que este reemplazó)
- **Por qué esa celda y ese modelo:** la forma del trabajo es una cadena que escribe en serie sobre una base
  común (la guía usa el documento técnico, que usa las fichas): celda C-COD. La lectura y la redacción las hace una
  sola mente. T5 es distinta: quien verifica no puede haber visto la redacción, y por eso usa revisores
  independientes, como el panel que el protocolo admite para cifras. El modelo es el vigente de la celda y pide
  Claude Code 2.1.354 o posterior (fuente: `encargos_autonomos/modelos_vigentes.md` del kit, filas del 2026-12-21,
  leída en la sesión redactora; la página del modelo y la de configuración de Claude Code dicen lo mismo, consultadas el
  2026-12-22 en la misma sesión; la página general de modelos no abrió).
- **AUDITORÍA DE REDACCIÓN:** nivel 3 (puntaje 5: C1, porque produce documentos con cifras que se entregan; C3,
  porque corre utilidades de otros dos repositorios; C6, siete tareas en el grafo); anexo al final.
- **EXPEDIENTE:** `50_documentacion/encargos/202612/20261222_documentacion_g2_v1`. **ORIGEN:**
  `50_documentacion/encargos/202612/20261222_documentacion_g1_v1`. `<EXP>` es la ruta del expediente, `<A>` es
  `<EXP>/anexos` y `<G1>` es `50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos`; en los comandos
  se escriben siempre expandidas. El log es `<EXP>/50_log.md`. `<TMP>` es `${TMPDIR:-/tmp}/ssa_g2_v1`, fuera de todo
  repositorio. `<SISTEMA>` es `/c/GitHub/sistema_documentacion_proyectos`. `<KIT>` es `$HERRAMIENTAS_DEV_PATH`
  (nunca se transcribe). `<BASE>` es el commit que FASE 0 encuentra en `HEAD` antes de commitear nada, escrito en
  `<A>/50_0_base.txt`: es el estado del proyecto que se documenta. `<TEC>` es
  `50_documentacion/activa/documentacion_tecnica_v1.md` y `<GUIA>`, `50_documentacion/activa/guia_uso_v1.md`.
- **ENTORNO:** Claude Code en la estación Windows, cuya herramienta de shell es Git Bash; lanzado desde PowerShell
  5.1 en un proceso nuevo, con el directorio en la raíz del repo. Corre **atendido**: por eso no hay FASE −1. Un
  diálogo de permisos lo aprueba el titular con la opción que vale para la sesión: en `<TMP>`, en `<SISTEMA>` y en las
  ediciones de este repositorio. **Red:** ninguna; ningún `fetch`, `pull` ni `push`.
  **Concurrencia:** ninguna otra sesión escribe en este repositorio, en `<SISTEMA>` ni en el kit mientras corre; el
  encargo lo mide (🔒6 y 🔒8).
- **INSUMOS:** los archivos de `<A>/50_fuentes.txt`, con el modo de lectura de cada uno; los productos aprobados de
  G1 en `<G1>` (`50_ficha_arranque.md`, `50_t1_inventario_fuentes.md`, `50_t2_libro_decisiones.md`,
  `50_t3_etapas_hitos.md` y los dos esquemas); las quince piezas de `<A>` (§10, con su md5); de `<SISTEMA>`, la
  habilidad, las dos pautas, las plantillas `ficha_lectura.md`, `respaldo.md` y `manifiesto.md`, y la utilidad
  `30_procesamiento/31_verificaciones.R` con lo que ella carga; del kit, `encargos_autonomos/sonda_entorno.R`,
  `encargos_autonomos/98_indexar_encargos.R` y `encargos_autonomos/medir.R` (este solo con `--revisar`), que se
  corren y no se leen. El perfil de encargo y el protocolo no se leen: este encargo transcribe lo que hace falta.
- **POSICIÓN:** todo comando desde la raíz del repo, sin `cd` (los únicos viven dentro de las piezas). Una llamada
  por medición y una por lectura; varias lecturas independientes pueden ir como llamadas paralelas del mismo turno,
  y nunca varias órdenes encadenadas en una. Todo comando de más de una orden va en una pieza de §10, en un comando
  de `<MEDIR>` o en una forma exacta de este encargo. Búsquedas solo con `git ls-files`, `git grep` (con
  `MSYS_NO_PATHCONV=1` delante si lleva rutas) o `grep` sobre un archivo nombrado; nunca las herramientas de
  búsqueda propias de Claude Code, que recorrerían lo ignorado, datos incluidos. Toda llamada con `<MEDIR>` lleva
  `timeout` de 600000 ms. El log lo crea `50_crear_log.sh`; después lo anexan `<MEDIR>` o la herramienta de edición,
  con el ancla en su bloque final (se relee el final del log después de cada `<MEDIR>`, antes de editar). Los
  productos se escriben con la herramienta de escritura o de edición, y con comandos solo los que dice la tarea.
- **Después de una compactación de contexto:** antes de seguir, relee §0, §2, §3, §7.1 y la tarea en curso de este encargo y
  el final del log. Un error propio, un defecto del encargo o una fricción se anota como `dato:` cuando ocurre, no al
  cerrar la sección. Las fichas, los documentos y el log están en el disco: se releen, no se recuerdan.
- **ALCANCE:** en toda fase, además de lo de su tarea, el log, `<TMP>`, `<A>/50_medir_NNN.txt` y lo que las piezas
  escriben. **FASE 0:** `<A>/50_0_base.txt`, `<A>/50_0_entorno.txt` y el commit `docs(encargo)`, que lleva también
  los cuatro archivos del expediente de G1 que la sesión redactora dejó sin commitear: `50_evaluacion.md`,
  `anexos/50_t2_libro_decisiones.md`, `anexos/50_t4_esquema_tecnico.md` y `anexos/50_t4_esquema_guia.md` (la
  evaluación y las tres aprobaciones), que se commitean y no se editan. **T1:** `<A>/50_t1_fichas_codigo.md`,
  `<A>/50_t1_fichas_decisiones.md` y `<A>/50_t1_fichas_registros.md`. **T2:** `<TEC>` y su commit. **T3:** `<GUIA>`,
  `<A>/50_t4_respaldo_guia.md`, dos filas en `50_documentacion/activa/50_excepciones_estructura.md` y su commit.
  **T4:** `<A>/50_t4_respaldo_tecnico.md`, `<A>/50_t4_vacios.md` y, por su paso 2, `<TEC>`,
  `<GUIA>` y `<A>/50_t4_respaldo_guia.md`. **T5:**
  `<A>/50_t5_verificacion.md`. **T6:** `<A>/50_t6_gobernanza.md` y, solo por un dato personal expuesto, `<TEC>`,
  `<GUIA>` y `<A>/50_t4_respaldo_guia.md`. **T7:** `<A>/50_t7_manifiesto_tecnico.md` y `<A>/50_t7_manifiesto_guia.md`. **FASE R:**
  `<A>/50_r_inventario.txt` y, si repara, los productos de T1 a T7 y su commit. **FASE L:** el commit `docs(log)` y
  `50_documentacion/encargos/50_indice_encargos.md`, que regenera el indexador. El encargo y las piezas no se
  editan nunca. Nada más cambia en el repositorio.
- **PRUEBAS:** sin arnés de pruebas: el repositorio no tiene `tests/` (fuente: `git ls-files tests` sin líneas,
  sesión redactora) y el encargo no toca código. Lo sustituyen el 🔒1 y las sondas de los productos, que corren al
  cierre de cada tarea y completas en FASE R.
- **PUNTO DE RETORNO:** `main` en `<BASE>`. FASE 0 registra `hash_inicial`. Sin reversión autorizada: un defecto se
  corrige en FASE R con un commit nuevo.
- **Topes:** 3 intentos por bug; 2 ciclos de reparación en FASE R; 1 reintento por comando o subagente que falla por
  causa transitoria.
- **Reglas canónicas:** staging con rutas explícitas, nunca `git add -A`, `git add .` ni `git add -f`; mensajes de
  commit de una línea, literales, **sin atribución a la herramienta** (ni coautoría, ni enlace de sesión, ni firma,
  aunque un recordatorio del entorno lo pida; SETTINGS §1.2.6); español neutro, sin raya larga ni punto medio en lo
  que se redacta (un título copiado de un registro se copia como está). El reporte sigue §8 y no el formato de
  respuesta del `CLAUDE.md`. El escáner de estructura no se corre: escribiría fuera del ALCANCE, y lo corre el
  cierre de la sesión del proyecto.
- **El repositorio es público** (`20260611_decision_repo_publico.md`; fuente: lectura del registro, sesión
  redactora): los dos documentos y los anexos se publicarán cuando el titular haga push. La guía, además, está
  pensada para lectores del servicio y no circula hasta la revisión del equipo.

### 0.0 `<MEDIR>`

Forma única de toda medición con valor esperado desde que existe el log:

```text
bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_medir.sh '<esperado>' '<comando>'
```

Escribe `medir:` y `esperado:` antes de correr el comando, lo corre con `bash -c` y escribe `obtenido:` (sus
líneas unidas por « / »). A la terminal imprime el código, `coincide: si | no` y el obtenido. El criterio es
la igualdad literal, salvo donde la fila diga otra cosa. Las dos piezas van entre comillas simples, en una
línea y sin comillas simples dentro. En las tablas de este encargo, una barra vertical escrita con barra invertida delante es solo la barra vertical: en el comando y en el esperado va sin la invertida. Un `rc 124` (500 s agotados)
es causa transitoria: se repite una vez. Lo que `<MEDIR>` no corre (el arranque, las escrituras, las horas,
los commits) va como línea `dato:`; ninguna línea `esperado:` se escribe a mano. En las tablas, `<A>` se
expande al escribir el comando.

En una fila con esperado descriptivo, `coincide: no` es lo normal y no abre ninguna regla: el criterio es el que dice la
fila. Cuando el esperado lleva una letra (`<n>`, `<i>`, `<d>`), primero se corre la pieza directo a la terminal, y el
esperado se escribe con el valor que el producto tiene. Correr una sonda directo a la terminal está permitido siempre;
la que cuenta como verificación es la de `<MEDIR>`.

### 0.1 Arranque

- **Lecturas previas.** Antes de la primera llamada que escribe se admite leer este encargo (en los tramos que la
  herramienta entregue) y comandos de solo lectura sobre el repo, uno por llamada. Se listan en
  `<TMP>/50_lecturas_previas.txt`, se copian al log como `dato:` y FASE R las juzga ADVIERTE; la lectura del encargo
  no se lista. Las piezas no hace falta leerlas: H1 comprueba que son las auditadas.
- **Versión, antes de escribir nada:** `claude --version`, criterio 2.1.354 o posterior (§0). Con una menor, la
  sesión termina ahí sin escribir ningún archivo, y el reporte pide actualizar con `claude update` y lanzar otra vez
  este mismo encargo.
- **Primera llamada que escribe (la del testigo):**
  `bash -c '[ ! -e "${TMPDIR:-/tmp}/ssa_g2_v1" ]; echo "tmp_nuevo: $?"; mkdir -p "${TMPDIR:-/tmp}/ssa_g2_v1"; basename "$(pwd -P)"; test -f 00_build.R; echo "raiz: $?"'`,
  criterio `tmp_nuevo: 0`, `slep_simce_adecuado` y `raiz: 0`; otra cosa es la detención 1. Después de ver el criterio,
  la llamada de las rutas, a la terminal y nunca al log:
  `bash -c 'cygpath -w "${TMPDIR:-/tmp}/ssa_g2_v1"; cygpath -w "$(pwd -P)"; cygpath -w /c/GitHub/sistema_documentacion_proyectos'`
  (la forma de Windows es la que reciben las herramientas de lectura, escritura y edición, y los revisores de T5).
- **Testigo de permisos:** la primera escritura con la herramienta es `<TMP>/50_testigo.txt` con la línea `testigo`,
  escrito, leído y editado a `testigo editado`. Enseguida, la primera lectura con la herramienta en `<SISTEMA>`
  (`sistema/habilidad/documentar_proyecto/SKILL.md`, en su forma de Windows, entera), para que el permiso de leer
  fuera de la carpeta de trabajo se pida con el titular presente.
- **Orden:** la versión, la llamada del testigo, la de las rutas, el testigo de permisos, las lecturas previas si
  hubo y FASE 0. Lo que corre antes del log va a FASE 0 como `dato:` con `(escrito después: arranque)`.
- **Llamadas:** se nombran por lo que hacen, nunca por su número. **Esperas:** solo la de los revisores de T5, que se
  esperan con la propia herramienta. **Memoria:** la de la herramienta no se lee ni se escribe.

### 0.2 Regla de detención

1. **Detención 1 (se detiene la sesión, sin `docs(encargo)`):** la llamada del testigo distinta de su criterio;
   `50_crear_log.sh` que falla; H1 distinta (las piezas no son las auditadas); en H2, `g1_en_la_historia`,
   `detras_de_origin`, `rama`, `stash`, `staging`, `arbol_ajeno`, `identidad_git` o `documentos_previos` distintas; en
   H3, la línea `g1` distinta (lo aprobado cambió); H4 distinta; en H5, una diferencia en `claude` o en `sistema`; en
   H7, `scripts`, `fuentes_sin_archivo`, `libro`, `sin_registro`, `seleccionadas`, `en_la_guia` o `aprobacion` distintas; un
   dato real en la privacidad de FASE 0 paso 4; o el commit `docs(encargo)` que falla. Las filas que falten de la tabla de FASE 0
   paso 2 se miden igual. FASE 0 cierra su sección con `Estado: congelada (detención 1)`; T1 a T7 abren la suya con
   `Estado: no ejecutada (detención 1)` y FASE R con `Estado: omitida (detención 1)`, cada una con los catorce rótulos
   y sus dos horas. FASE L cierra el log y lo commitea con el encargo y las piezas, salvo que la causa sea `rama`,
   `staging`, `identidad_git`, el propio commit o un dato real en la privacidad de FASE 0 paso 4: ahí no commitea, y el reporte lo dice. La ficha lleva
   `fase_r: {veredicto: "omitida: detención 1", bloquea: 0, repara: 0, advierte: 0, reparados: 0}`,
   `invariantes: {pasa: no_medible, total: no_medible}` y `no_medible` en `hash_inicial` si no hubo `docs(encargo)`;
   `hash_final`, el de `HEAD`. Si la detención es en la llamada del testigo o en `50_crear_log.sh`, no hay log de esta
   corrida: el reporte informa la línea y termina, sin tocar un log que ya exista. Sin `docs(encargo)`, el inventario
   de commits usa `<BASE>..HEAD` y el campo «Commits» del J dice `0 en no_medible..<hash_final>`. Después de una
   detención 1 con log, este expediente no se relanza: la sesión redactora emite otro con `ORIGEN:`.
2. **No detienen, cambian la referencia:** en H2, `cambios_desde_g1` mayor que `0`, `triaje` distinto de
   `sin_versionar` y `datos_versionados` distinto. Van como `dato:` y duda. Con `cambios_desde_g1` mayor que `0` se
   listan los archivos con `git diff --name-only a0403e7..HEAD`: si alguno es de `50_documentacion/activa/decisiones/`,
   es detención 1 (el libro aprobado ya no cubre las decisiones); si no, se documenta `<BASE>` tal como está, y `cambios` y `sesiones` de H7 valen lo medido.
3. **Insumos distintos (H3 o la medición previa a cada uso):** `habilidad` o `pautas` congelan la tarea que los usa;
   `plantillas`, T1, T4 y T7; `utilidad` deja sin correr sus filas, que van como `dato: no_medible`, y congela T7;
   `kit` deja sin correr solo el instrumento distinto (con `10_locale.R` distinto, ninguno) y se declara. H6 distinta
   se trata como `utilidad`.
4. **H5 distinta en otra clave:** `dato:` y duda; con `var.CLAUDE_CODE_EFFORT_LEVEL` en un valor menor que `high`,
   congela T1 (y con ella, todas); con `var.CLAUDE_CODE_SUBAGENT_MODEL` definida, congela T5.
5. **Una sonda de producto con hallazgos:** se corrige el producto y se vuelve a medir, hasta tres veces por sonda
   (cada intento con su `<MEDIR>`); al tercer fallo, la tarea se congela. Se corrige el
   producto contra la fuente, nunca la sonda ni el esperado. Si el hallazgo es de la sonda (la fuente dice una cosa y
   la sonda no la admite), el producto queda como dice la fuente y el caso va como defecto del encargo y duda.
6. **Un registro que contradice a otro o al código:** no detiene. Se escribe lo que manda la autoridad (§0.4, regla 5)
   y la contradicción va a la ficha de lectura, a `<A>/50_t4_vacios.md` si la tiene que resolver el titular y a las
   dudas.
7. **Atribución o alcance distintos de su esperado:** no se hacen más commits hasta entenderlo; si es de un commit ya
   hecho, el log queda sin commitear y el titular decide.
8. **Un 🔒 en FALLA:** BLOQUEA; FASE R completa sus pasos sin repararlo. Excepción: un calce de 🔒3 o 🔒4 en un producto
   todavía sin commitear se corrige antes del commit, que es para lo que se mide; y el dato personal que
   encuentra T6 se corrige como dice T6.
9. **Denegación de un permiso o rechazo de un gancho:** no se reintenta por otra vía; congela la tarea y va como
   fricción de entorno.
10. **Un revisor de T5 que falla o devuelve menos filas de las que trae su lote:** un reintento con un revisor nuevo;
    al segundo fallo, o si ya se lanzaron los 10, el orquestador revisa esas filas en serie, lo declara (esa parte no es
    independiente) y T5 sigue sin congelarse. La segunda ola parte cuando terminaron las cuatro de la primera; un revisor
    que queda en segundo plano se espera; uno que termina sin su tabla es un fallo.
11. **Residual:** cualquier estado, conteo o resultado no enumerado en este encargo → congela ESTA tarea, regístrala
    como duda y sigue con la próxima tarea independiente.

Una tarea congelada deja `no ejecutada` a las que dependen de ella (§5) y conserva sus archivos. Las sondas, las
cifras de `50_rederivar.sh`, el `resumen` y el control positivo de un producto ausente no se corren o no se juzgan:
van como `dato: no_medible (T<n> congelada)`, y se comparan solo las demás líneas. Con T3 congelada o no ejecutada, el
esperado de `c1_excepciones` es `sin_cambio` en toda fase, y el 🔒1 se juzga con ese. Si `<TEC>` o `<GUIA>` quedan a
medias, se commitean igual en `docs(log)` solo si pasan la sonda de privacidad (se suman a la lista de FASE L paso 8), y
el reporte lo dice en su segunda línea.

### 0.3 Autorizaciones (lista cerrada)

1. Leer cualquier archivo versionado de este repositorio, salvo los de `20_insumos/` y `40_salidas/`, que se describen
   por su ruta, por `manifiesto_insumos.md` y por el código que los lee, y los INSUMOS de `<SISTEMA>`; correr las piezas
   de §10, `<MEDIR>` y los comandos de solo lectura de git, `grep`, `wc`, `ls`, `md5sum`, `sed -n`, `awk`, `head`,
   `tail`, `date` y `cygpath`.
2. Escribir en `<TMP>` y, dentro del repositorio, solo lo del ALCANCE.
3. Correr la utilidad de `<SISTEMA>` por `50_utilidad.sh` y los tres instrumentos del kit con las formas exactas de
   este encargo.
4. Lanzar en T5 hasta 10 subagentes de lectura, 4 a la vez, con el texto de `50_contrato_verificador.md`.
5. Cinco clases de commit, con rutas explícitas: `docs(encargo)`, los dos `docs(documentacion)` de T2 y T3,
   `fix(auditoria)` y `docs(log)`.

Nada más. Cada prohibición, con su razón y sin excepción: ningún `push`, `fetch` ni `pull` (publicar es del titular, y
el encargo corre sobre las referencias locales); ningún `rm` (`<TMP>` queda al titular); ningún `reset`, `restore`,
`checkout --`, `revert`, `stash` que escriba, `--amend`, `--force` ni `--no-verify` (no hay reversión autorizada);
ninguna escritura en los registros, el código, `<SISTEMA>` ni el kit (el sistema documenta, no corrige); ninguna
lectura de `20_insumos/`, `40_salidas/` ni de archivos ignorados o sin seguimiento (datos y material de otra sesión),
salvo el md5 que toman las piezas; ninguna corrida de `00_build.R` ni de las baterías (no hacen falta y escriben
salidas: el documento dice cuándo corrieron por última vez según los registros); ninguna instalación de paquetes;
ningún guion propio: si una pieza no alcanza, se declara no medible.

### 0.4 Conducta del modelo

(a) Bloque «Finishing work», literal:

```text
# Finishing work
Please avoid stopping while you still owe work the user asked for. Be persistent and do not stop unless needed.

While status notes are welcome, as is clarifying with the user on open decisions, carry on with work that does not depend on the user's answer without unnecessary stops.

If you notice yourself inviting the user to redirect you or offering to wait, instead proceed on the next part of the task. You may meet ordinary obstacles like errors, timeouts, locked files, empty results or failing tools. Diagnose them first, and when they are not real blockers, work through them with the access you have (wait and retry, fix the request, use another tool or source) rather than stopping unnecessarily.

If someone clearly decided something is a hard blocker, such as a file marked not to be touched, access that was intentionally withheld, or a safety guardrail, leave it alone, say plainly what you found, and look for another safe way to finish the task. Stopping before the task is complete is very rarely merited, as in when the task can't move forward without user input, or where the blocker is deliberate and should not be worked past. This does not override the need for confirmation on risky or destructive actions.
```

(b) **Cautelas con alcance.** Cada prohibición lleva su razón en la misma regla (§0.3). **Pasos que no requieren
aprobación:** los de §0.3. **Seguro de reintentar** una vez: una lectura, una sonda, un recuento o un revisor. Nunca se
reintenta un commit que falló (puede haber quedado a medias, y lo resuelve la detención). Reglas de contenido, cada una
con su alcance:

1. **La justificación de una decisión no se redacta.** Se extrae del registro; si no está, se escribe
   «**No registrado.**» y la pregunta va a la lista de vacíos. Alcance: las fichas de decisión del documento técnico y
   la sección 6 de la guía. Sin excepción, porque los modelos escriben justificaciones genéricas que el registro no
   trae.
2. **Una afirmación, una fuente.** En el documento técnico, cada párrafo, viñeta o fila cita de dónde sale; en la guía,
   cada uno lleva una marca que lo une a su fila del respaldo. La que une hechos de dos registros se marca
   «(inferencia)». Excepción: las secciones 0, que citan la sección de donde salen.
3. **La IA no ordena ni fecha.** Fechas y orden salen del libro, de `<G1>/50_t3_etapas_hitos.md` o de un registro; tú
   seleccionas, agrupas y nombras. Sin excepción.
4. **Lectura entera** de cada fuente con modo `entera` en `50_fuentes.txt`, hasta su última línea, porque las enmiendas
   se anexan al final. Las de modo `parte` se leen en lo que dice su cuarta columna: o son copias del kit, o son muy
   largas y solo una parte entra a los documentos. La historia (encargos, logs, traspasos archivados, detalle del
   backlog) se consulta por búsqueda.
5. **Autoridad entre fuentes:** el código manda sobre los registros vigentes, estos sobre las erratas que no los
   corrigen, y todos sobre la historia. Entre decisiones, manda el estado del libro. Una contradicción se anota, no se
   resuelve en silencio.
6. **El límite de una búsqueda se dice.** Un conteo de 0 vale para donde se buscó: «ningún registro lo dice» exige haber
   buscado en todo `50_documentacion/activa/` y en el código.

(c) No se pide escribir el razonamiento: la evidencia es el log de comandos, salidas y decisiones con su alternativa
descartada.

(d) **Propiedad del código y de los registros:** son del titular. Un problema del proyecto (un registro contradictorio,
un script roto) va como hallazgo o duda, no como corrección.

(e) **Bloqueos deliberados:** la regla de detención, los 🔒, §0.3, una denegación de permisos, el rechazo de un gancho,
`POLITICA_PROYECTO.md` §6, el arranque de §0.1, los topes, un subagente que la herramienta lance por su cuenta y un
rechazo del clasificador de seguridad. Ante ellos, la otra vía segura es congelar la tarea y seguir con la próxima
independiente; nunca otra herramienta, otra forma del comando ni otra fuente.

## 1. Estado de partida (premisas marcadas)

- El repositorio está en `main`, en `a0403e7`, dos commits delante de `origin/main` (`0aaabd0`), sin stash y sin nada en staging (fuente: `git log -1`, `git status -sb` y `git rev-parse` sobre la carpeta conectada de la estación, sesión redactora, 2026-12-22). El titular puede publicar esos dos commits antes de lanzar: no cambia nada. Se mide en H2.
- Hay cinco archivos sin commitear: los cuatro de G1 que commitea FASE 0 y `50_documentacion/activa/50_triaje_auditorias.md`, de la sesión 38 del proyecto, que sigue abierta. Este último no se lee, no se toca y no se commitea (fuente: `git status --porcelain --untracked-files=all`, sesión redactora). Se mide en H2 y en el 🔒7.
- Los dos esquemas y el libro están aprobados por el titular, con respuestas a las trece preguntas que G1 dejó al equipo (fuente: apartados «Aprobación del equipo» y «Confirmación del equipo» de los tres archivos, sesión redactora). Se miden en H3, por md5, y en H7.
- No existen `documentacion_tecnica_v1.md` ni `guia_uso_v1.md`: nada se sobrescribe (fuente: `ls` sobre `50_documentacion/activa/`, sesión redactora). Se mide en H2.
- El proyecto tiene 18 scripts de R que documentar, 56 fuentes de lectura, 53 decisiones en el libro y 74 citadas sin registro, 13 seleccionadas y 11 de ellas en la guía (fuente: `50_sonda_g2.R universo` sobre un clon en `0aaabd0` con el expediente de G1, sesión redactora). Se mide en H7.
- Las piezas corrieron en el contenedor de la sesión redactora (Linux, R 4.3) con documentos de muestra; en la estación no han corrido (hipótesis, se mide en FASE 0: H6 y H7 corren R, la utilidad y git en Git Bash). El control positivo tardó allí 16 segundos en un solo proceso (fuente: `time`, sesión redactora); en la estación puede tardar más, y FASE R paso 6 dice qué hacer si agota el tiempo.
- Kit y `<SISTEMA>` tienen los md5 y blobs que lleva escritos `50_sonda_insumos.sh` (fuente: `md5sum` y `git hash-object` sobre las carpetas conectadas, sesión redactora, con el kit en `dba9c9f` y `<SISTEMA>` en `e7c6b3a`). Se miden en H3.

## 2. Contexto y decisiones

`slep_simce_adecuado` publica un sitio con dos páginas (el motor de comparación, con el panorama territorial y la
pestaña «Avances y alertas», y la vista de trayectorias de los Servicios Locales) a partir de las bases públicas de la
Agencia de Calidad. Es el prototipo del sistema de documentación, que vive en `<SISTEMA>`: la habilidad
`documentar_proyecto` dice cómo se hace cada tarea y las dos pautas, qué lleva cada documento. Si la habilidad o una
pauta y este encargo difieren, manda el encargo, y la diferencia va al log.

**Lo que el titular aprobó el 2026-12-22** (texto completo en los tres archivos de `<G1>`): el producto «Reporte
interactivo» son las dos páginas y deja fuera el histórico de Costa Central; las 13 decisiones de la sección 9 del
técnico y las 11 de la guía, en su orden; D37-1, D37-2 y D37-5 en una sola ficha del lector, en el lugar de D37-1;
`D-celda-unico-establecimiento` queda como gobernanza; las seis etapas y los seis momentos, sin sumar el desglose en
tres niveles; las decisiones citadas sin registro, solo en el índice y citadas desde su traspaso; sin fuente sobre la
precisión del Simce, así que la sección 5 de la guía dice que no está registrada; sin fuente sobre qué decide cada
nivel, así que la sección 7 usa lo que ofrece la pauta; «crítica» se cita entre comillas; D33-1, superada en parte; y
D19-1 es `D-celda-unico-establecimiento` (fuente: apartados de aprobación y confirmación de los tres archivos, sesión redactora).

**Decisiones del redactor:**

- (a) **Las citas del documento técnico son su respaldo.** Cada unidad cita su fuente entre corchetes y la sonda deriva
  de ahí el informe de respaldo, con la clase de cada fila. Así el respaldo no puede decir algo distinto del texto.
- (b) **Las marcas de la guía.** La guía no muestra citas; cada unidad termina en un comentario invisible para el
  lector, `<!-- G-001 -->`, que la une a su fila del respaldo.
- (c) **Una ficha por documento, en tres archivos** (código, decisiones y registros), y no un archivo por documento.
- (d) **Las discrepancias que son un hecho comprobable se corrigen en FASE R;** las que piden criterio van al equipo.
  El informe de verificación conserva las dos, con lo que decía el documento antes.
- (e) **Los documentos no nombran el modelo ni la herramienta.** La pauta pide el modelo en la sección 15; las reglas de
  la cartera prohíben la atribución en documentos. La sección 15 remite al manifiesto, que sí lo registra.
- (f) **El directorio con datos personales.** Los documentos dicen, si hace falta, que se dejó de versionar y por qué
  (D21-1). Ni ellos ni los anexos, el log o el reporte dicen en qué commit está o cómo recuperarlo, aunque dos registros lo
  digan; la línea `recuperacion` de la sonda de privacidad lo busca.
- (g) **Las dos auditorías externas** se nombran en la sección 12 con su fecha, su alcance y el commit que revisaron, y
  se dice que su triaje no está registrado. Ningún hallazgo se transcribe: otra sesión los está revisando.
- (h) **El nombre visible** de los dos documentos es `Motor de comparación Simce`, el que el sitio muestra en sus dos páginas
  (fuente: `33_fragmento_sitio.html` y los `<title>` de las dos plantillas, sesión redactora). `README.md` titula con el slug
  y `ESTADO.md` trae una descripción larga: la sección 0 del técnico los nombra a los tres, y los vacíos preguntan cuál queda.

**Trazabilidad:**

| Origen | Decisión o instrucción | Dónde se aplica |
|---|---|---|
| Sesión 8, 2026-12-22: aprobación de las recomendaciones 1 a 13 | los esquemas y el libro, con sus respuestas | §2; H3 y H7; §5, T2 y T3 |
| Sesión 8, 2026-12-22: «actúa de manera autónoma y solo pregúntame lo esencial» | el encargo no pregunta; lo que decide el titular queda en vacíos y dudas | §0, MODO; §5, T4; §8 |
| Foco de la sesión 8, punto 4 | nada se lanza mientras otra sesión escribe en el kit; lanzamiento, push y cierre son del titular | §0, Concurrencia; §0.3; §8 |
| DS2-6, DS2-7, DS2-8 (sistema) | sin atribución; publicar es del titular; se trabaja en la rama publicable | 🔒5; 🔒6; §0, PUNTO DE RETORNO |
| DS3-5, DS3-6 (sistema) | material en `anexos/`; nombres y lugar de los documentos; la guía sin prefijo es un desvío que el proyecto declara | ALCANCE; §5, T3 |
| DS4-2 (sistema) | la ficha de arranque es insumo de cada generación | §0, INSUMOS; §5, T3 |
| DS5-1, DS6-1 (sistema) | la celda la elige el redactor y el modelo sale de la tabla del kit | §0, EJECUCIÓN |
| Traspaso v07 del sistema, §12 | la utilidad corre desde la raíz de `<SISTEMA>`; sin `rm`; un encargo propio por piloto | `50_utilidad.sh`; §0.3; expediente en este repositorio |
| Traspaso v37 del proyecto, §12 | sin `\|`, `<`, `>` ni `&` dentro de `Rscript -e` | ningún comando usa `Rscript -e` |
| Traspaso v37 del proyecto, §12 | todo porcentaje con su signo pegado; nada de «peor situación» | §5, reglas de los dos documentos; la sonda de la guía lo busca |
| Traspaso v36 del proyecto, §12, vigente por el v37 (D36-11) | los hashes de los registros anteriores a las reescrituras no se reescriben: se resuelven con el mapa | §5, T2, «Citas»: no se copia un hash del backlog |
| Traspasos v07 del sistema y v37 del proyecto, §12 | piezas medidas en Git Bash antes de entregar | no se cumplió: la sesión redactora no tiene Git Bash; las mide FASE 0 antes del primer commit (anexo, «Límite declarado») |
| Traspaso v07 del sistema, §12 | medir el kit otra vez antes de lanzar; comandos del titular en PowerShell | H3 y sesión redactora; mensaje de entrega |
| Traspaso v37 del proyecto, §12 | lista cerrada copiada de un comando del mismo turno; `git check-ignore` antes de escribir; git de lectura sin candados | §7 paso 8; sesión redactora (depósito en `<A>`) |
| Traspaso v37 del proyecto, §12 | el mensaje de lanzamiento no nombra la estación ni la carpeta | el mensaje para Claude Code no las nombra; la línea de PowerShell sí, porque el protocolo §2.13.7 pide el `pull` y el lanzamiento con ruta, y manda el protocolo |
| Traspaso v37 del proyecto, §12 | las demás 🔒 (reglas de cálculo, textos de los productos, `docs/`) | no aplica: el encargo no toca código, productos ni publicación (🔒1) |
| Traspaso v37 del proyecto, §12 | sin purga; no borrar la rama remota de la auditoría | no aplica: el encargo no toca el remoto |
| D-nombres, D-celda-unico-establecimiento y `gobernanza_datos.md` | el producto puede mostrar nombres de establecimientos; el RUN del directorio, nunca | 🔒3, más estricto: ni los documentos ni los anexos llevan ninguno |
| D21-1 y `50_datos_versionados_autorizados.md`, «Lo que esta lista NO autoriza» | el directorio crudo no se versiona; la lista no exime de revisar | §2 (f); 🔒2 y 🔒3; §5, T2 sección 3 y T6 |
| POLITICA §6 | datos versionados, RUT, rutas, régimen de la Agencia | 🔒2, 🔒3 y 🔒4; §5, T6 |
| Evaluación de G1 (EP-02, EP-06, DE-01, DP-01) | lecturas en llamadas paralelas; el alcance de una búsqueda se dice; control positivo en un proceso; se repite solo la sonda de lo tocado | §0, POSICIÓN; §0.4, regla 6; §6, pasos 6 y 8 |

## 3. Invariantes (🔒)

| 🔒 | Qué y por qué | Comando | Esperado |
|---|---|---|---|
| 1 | Los registros, el código y todo lo que no está en el ALCANCE quedan intactos, y en el archivo de excepciones solo se agregan las dos filas de T3: el sistema documenta, no corrige | `50_sonda_invariantes.sh`, líneas `c1_` | `c1_commits: 0`, `c1_arbol: 0`, `c1_expediente: intacto`, `c1_excepciones: filas_agregadas` (antes de T3, `sin_cambio`), `c1_calibracion: 1` |
| 2 | Ningún dato versionado de más | líneas `c2_` | `igual` y calibración `1` |
| 3 | Sin RUT, correo, RBD, nombres de personas ni la forma de recuperar el directorio con datos personales, en los documentos, el log y los anexos (repositorio público) | `50_sonda_privacidad.sh`, líneas `rut`, `correo`, `rbd`, `persona` y `recuperacion` | `0` en cada una |
| 4 | Sin rutas ni nombres de la estación, ni rutas de la raíz de datos | las líneas `ruta_sistema`, `home`, `kit`, `equipo`, `cuenta` y `alias` | `0` en cada una (`alias`, `0` o `no_medible`) |
| 5 | Sin atribución a la herramienta, un mensaje de una línea por commit | líneas `c5_` y `atribucion` de la privacidad | `0`, `0`, `si` y `0` |
| 6 | Nada se publicó ni llegó de fuera | `c6_origin_main` | `igual` |
| 7 | El archivo de la otra sesión no cambió | `c7_triaje` | `igual` |
| 8 | `<SISTEMA>`, el kit y lo aprobado de G1 no cambiaron durante la corrida | `50_sonda_insumos.sh` | la línea `obtenido:` de H3 |

Un número distinto de `0` en `equipo`, `cuenta`, `alias`, `persona`, `rbd`, `rut`, `correo`, `recuperacion` o `ruta_sistema` se examina
sin transcribir el valor: si es una palabra o una cifra que coincide por azar, o la dirección pública del sitio (que
trae el nombre de la cuenta de GitHub), es `dato:` con el archivo y la línea, y el 🔒 es PASA a la primera, sin gastar
intentos; mejor aún, se escribe de otra forma si no es la dirección. `alias: no_medible` equivale a `0`. Un nombre de establecimiento no lo ve la sonda: lo revisa T6. En el 🔒8, un cambio de
otra sesión en un archivo que ya se usó es FALLA; en uno que no se usó, ADVIERTE.

## 4. FASE 0: log, punto de retorno e hipótesis

1. Después del arranque, `bash <A>/50_crear_log.sh`, criterio `log: creado` y `repo: slep_simce_adecuado`. El log nace de
   `50_log_plantilla.md` con la ficha, el encabezado, el slot del bloque J y la sección `### FASE 0` abierta con su
   `dato: inicio`. Anexa las líneas `dato:` del arranque.
2. Con `<MEDIR>`, en este orden:

| H | Esperado | Comando |
|---|---|---|
| H1 | `390c559d0232ee03f74d2b49128b7d27` | `cat 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_0_entorno_esperado.txt 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_contrato_verificador.md 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_crear_log.sh 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_fuentes.txt 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_g2.sh 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_log_plantilla.md 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_medir.sh 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_rederivar.sh 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_sonda_g2.R 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_sonda_insumos.sh 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_sonda_invariantes.sh 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_sonda_partida.sh 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_sonda_privacidad.sh 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_utilidad.sh 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_verificar_log.sh \| md5sum \| cut -c1-32` |
| H2 | `g1_en_la_historia: si / cambios_desde_g1: 0 / detras_de_origin: 0 / rama: main / stash: 0 / staging: 0 / arbol_ajeno: 0 / triaje: sin_versionar / identidad_git: definida, con herramienta 0 / documentos_previos: 0 / datos_versionados: 28` | `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_sonda_partida.sh` |
| H3 | `habilidad: iguales 1 de 1 / pautas: iguales 2 de 2 / plantillas: iguales 3 de 3 / utilidad: iguales 9 de 9 / kit: iguales 4 de 4 / g1: iguales 7 de 7` | `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_sonda_insumos.sh` |
| H4 | `slep_simce_adecuado` | `basename "$(git remote get-url origin)" .git` |
| H5 | `comparadas: 10 \| difieren: 0` | `Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/sonda_entorno.R" --variables=HERRAMIENTAS_DEV_PATH,CLAUDE_CODE_EFFORT_LEVEL,CLAUDE_CODE_SUBAGENT_MODEL --esperado=50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_0_entorno_esperado.txt 2>&1 \| tr -d "\r" > 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_0_entorno.txt; grep -E "^(difiere\|comparadas)" 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_0_entorno.txt` |
| H6 | `codigo: 0 / pautas: 2 \| coherentes: 2` | `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_utilidad.sh autoverificacion` |
| H7 | `universo: scripts 18, fuentes 56, fuentes_sin_archivo 0, libro 53, sin_registro 74, seleccionadas 13, en_la_guia 11, cambios 285, sesiones 37 / aprobacion: libro confirmado con cambios; técnico aprobado por el titular; guía aprobado por el titular` | `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_g2.sh universo` |

   Copia como `dato:` los valores de `claude` y de `var.CLAUDE_CODE_SUBAGENT_MODEL` de `50_0_entorno.txt`. Las reglas de cada fila distinta están en §0.2.
3. `md5sum <EXP>/50_encargo.md` → `encargo_md5` en la ficha; copia el anexo de auditoría a `auditoria_redaccion`
   (`completa: "si"` si «Condición de la sesión» dice `completa`; `bloquea`, `corregir` y `menor`, la suma de las líneas
   «Ronda N»).
4. Privacidad antes del primer commit: `<MEDIR>` con esperado
   `calibraciones: 6 de 6 / ruta_sistema: 0 / rut: 0 / correo: 0 / rbd: 0 / persona: 0 / recuperacion: 0 / home: 0 / kit: 0 / equipo: 0 / cuenta: 0 / alias: 0 / atribucion: 0`
   y comando `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_sonda_privacidad.sh 50_documentacion/encargos/202612/20261222_documentacion_g2_v1 50_documentacion/encargos/202612/20261222_documentacion_g1_v1`. Otro valor se examina según §3; un dato real es
   detención 1, sin commit (tampoco en FASE L), porque nada de lo que se commitea aquí se puede editar.
5. Commit `docs(encargo)`. `git add --` del encargo, de cada archivo de `<A>` y de los cuatro de G1 (ALCANCE), por su
   nombre; `<MEDIR>` con esperado `22` y comando `git diff --cached --name-only | wc -l | tr -d " "`;
   `git commit -m "docs(encargo): documentacion_g2_v1" -- <esas rutas>`; `<MEDIR>` con esperado
   `docs(encargo): documentacion_g2_v1` y comando `git log -1 --format=%s`; `<MEDIR>` con esperado
   `c5_trailers: 0 / c5_identidad: 0 / c5_una_linea: si` y comando
   `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_sonda_invariantes.sh atribucion`; y `git rev-parse --short HEAD` → `hash_inicial`, en la ficha y como
   `dato:`. Los 22 archivos son el encargo, los quince de §10, los dos que escribe esta fase (`50_0_base.txt` y
   `50_0_entorno.txt`) y los cuatro de G1; si `<MEDIR>` dejó un `50_medir_NNN.txt`, no entra aquí. Con un número menor se
   agrega lo que falta, por su nombre, y se mide otra vez; si persiste, o con uno mayor, detención 1.
6. Cierra la sección con los rótulos de §7.1 y `dato: fin <date -Iseconds>`.

## 5. Tareas

**Grafo:** T1 es independiente; T2 requiere T1; T3 requiere T2; T4 requiere T2 y T3; T5 requiere T4; T6 requiere T3; T7
requiere T5 y T6. Orden: T1 a T7. FASE R y FASE L están fuera del grafo y corren aunque una tarea se congele. Una sola
ola de escritura (el orquestador, en serie); los revisores de T5 van en dos olas de cuatro.

**Forma común.** Una fase por tarea, `### FASE T<n>: <título>`. `Subagentes: 0` en todas, salvo T5 (`Subagentes: 8
(lectura, claude-opus-5-6), hasta 10 con reintentos`). Paso 0: abre la sección con `dato: inicio <date -Iseconds>` y mide
con `<MEDIR>` los insumos que la tarea usa, justo antes de usarlos (regla 3). Después lee, escribe el producto y lo mide
con su sonda (regla 5). Cierre: **verificación** (las filas de la tarea); **regresión**, «no tocó código»; **alcance**,
`<MEDIR>` con esperado
`c1_commits: 0 / c1_arbol: 0 / c1_expediente: intacto / c1_excepciones: filas_agregadas / c1_calibracion: 1` (en T1 y T2,
`c1_excepciones: sin_cambio`) y comando `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_sonda_invariantes.sh alcance`; **commit**, solo en T2 y T3, con
`<MEDIR>` de `git diff --cached --name-only` antes (esperado, las rutas del commit en orden alfabético, unidas por « / ») y de
`git log -1 --format=%s` después (esperado, el asunto literal); y la **sección**, con los rótulos de §7.1 y
`dato: fin <date -Iseconds>`.

Ninguna celda de una tabla queda vacía ni lleva una barra vertical dentro (las piezas cortan por ella): se dice en
palabras.

### T1: lectura, una ficha por fuente

Lee la habilidad (vale la lectura del arranque si H3 dio igual) y, de la pauta técnica (`<SISTEMA>/sistema/pautas/pauta_documentacion_tecnica.md`), todo; la
plantilla `ficha_lectura.md`; y los productos aprobados de G1, enteros, con sus «Hallazgos», que ya resuelven varias
contradicciones.

Paso 0: esperado `habilidad: iguales 1 de 1 / pautas: iguales 2 de 2 / plantillas: iguales 3 de 3 / g1: iguales 7 de 7`,
comando `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_sonda_insumos.sh habilidad pautas plantillas g1`. Después, `<MEDIR>` con esperado
`esqueleto: archivos_creados 3, fichas 56` y comando `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_g2.sh esqueleto`, que crea los tres archivos de
fichas con el encabezado de cada fuente (nivel, vigencia, modo, huella y líneas).

Recorre `50_fuentes.txt` en su orden (código, decisiones, registros). Por cada fuente: léela según su modo y **llena su
ficha enseguida, antes de abrir la siguiente**, para que lo leído quede en el disco. Cada ficha se llena con una sola
edición, cuya ancla va de su línea `- Huella:` a su `- Vacíos: pendiente` (la huella la hace única). La huella no se toca:

- `- Leído: <n> de <N> líneas`: en modo `entera`, `<n>` es igual a `<N>` y se escribe recién cuando se leyó la última
  línea; en modo `parte`, las líneas que devolvieron las búsquedas y los tramos leídos.
- `- Enmiendas o anexos al final que cambian el cuerpo:` `sí, <dónde>` o `no`.
- La tabla de hechos: lo que una sección va a usar, una fila por hecho. Una fuente que no aporta a ninguna sección lleva
  un solo hecho, qué es el documento, con destino `T4` o `T12`, y «sin uso en los documentos» en «Vacíos». `Ubicación`: el apartado, punto, función o
  constante, nunca un número de línea. `Clase`: `medido` o `extraído`. `Sección destino`: `T<n>` (técnico) o `G<n>`
  (guía), separadas por coma: `T9, G6`.
- `- Contradicciones:` y `- Vacíos:` en la misma línea, o `ninguna` y `ninguno`.

En las decisiones seleccionadas, la ficha recorre los trece campos de la ficha de decisión (pauta técnica, §5, sección
9) y anota en «Vacíos» los que el registro no trae. En el código, además de qué hace cada script, busca dónde vive cada
decisión seleccionada (función o constante). En `10_alertas.R`, `10_utils.R` y `36_funciones_trayectorias.R`, qué
prueba o batería comprueba cada regla.

| Medición | Esperado | Comando |
|---|---|---|
| Fichas completas | `fichas: fichas 56, sin_ficha 0, repetidas 0, huella_distinta 0, lectura_incompleta 0, pendientes 0, sin_hechos 0, hecho_invalido 0` | `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_g2.sh fichas` |

### T2: documentación técnica

Paso 0: esperado `habilidad: iguales 1 de 1 / pautas: iguales 2 de 2 / utilidad: iguales 9 de 9 / g1: iguales 7 de 7`,
comando `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_sonda_insumos.sh habilidad pautas utilidad g1`. Relee la §1 de la pauta técnica una vez y, antes de
escribir cada sección, solo su apartado de la §5; el contenido mínimo es el de la pauta, y aquí van solo las precisiones y la forma que leen las sondas.

**Cómo se escribe.** Primero el esqueleto (`# Documentación técnica de Motor de comparación Simce (v1)`, §2 (h), y los 16 encabezados del
Anexo A de la pauta, literales); después, sección por sección, desde las fichas, con la herramienta de edición; la 0 al
final, con una sola pasada que le quite lo que sobra. El lector es un profesional técnico que no estuvo en el proyecto: frases completas, cada sigla dicha entera la primera
vez, sin nombres internos de encargos ni de sesiones salvo en la línea de tiempo.

**Citas.** Cada párrafo, viñeta y fila de tabla lleva al menos una, entre corchetes y sin acento grave dentro; varias
van en corchetes separados o en uno con punto y coma. Formas que la sonda reconoce:

| Forma | Qué cita |
|---|---|
| `[backlog 57]`, `[backlog 1 a 3]`, `[backlog, objetivo]`, `[sesión 9]` | el backlog |
| `[D36-1 §1]`, `[D36-1, contexto]`, `[D-nombres]`, `[sin_id:repo_publico]` | una decisión, con registro o citada sin él |
| `[traspaso v37 §11]`, `[encargo 20261218_avances_y_alertas]` | traspasos y encargos |
| `[10_utils/10_utils.R, agregar_ponderado()]`, `[README.md, Reglas de cálculo]`, `[ESTADO.md]` | un archivo versionado y, tras la coma, la función, la constante o el apartado |
| `[commit e38dcde]` | la publicación de un producto, con los hashes de `<G1>/50_t3_etapas_hitos.md` |
| `[medido: git ls-files]` | una cifra que mediste en esta corrida, con su comando |
| `[ficha de arranque]`, `[libro de decisiones]`, `[inventario de fuentes]`, `[manifiesto]` | los productos de la generación |
| `[§9]`, `[§14.5]` | otra sección de este documento (solo en la 0 y en remisiones) |

Reglas de la cita: una fuente por corchete, o varias separadas por punto y coma, nunca por «y»; una coma o un espacio
entre la fuente y lo que sigue, sin paréntesis; el nombre de la función o de la constante, tal como está en el archivo (la
sonda comprueba que exista). Los corchetes no se usan para otra cosa: un intervalo se dice «entre 99 y 101». Los hashes
que trae el backlog no se copian: son anteriores a una reescritura del historial (D36-11). La salida de cada comando que
se cite como `medido:` se agrega, con el comando delante, a `<TMP>/medidas.txt`, que leen los revisores de T5, y al log
como `dato:`.

**Forma.** Las rutas van entre acentos graves y completas desde la raíz (`50_documentacion/activa/decisiones/`, no
`decisiones/`). Las únicas líneas que empiezan con `>` son las de aprobación de la guía. Un rótulo del producto se cita
entre comillas angulares y tal como está, con su puntuación. Un archivo retirado se nombra con
su ruta y la palabra «retirado». Sin `<br>` en una celda. Un diagrama dice lo mismo que el texto
y sigue sus mismas reglas.

Un encabezado de nivel 3 puede llevar la cita de todo su apartado (`### 14.5 Paquetes [renv.lock]`): las unidades sin
cita la toman de ahí. En la sección 8, la fuente por defecto es el script de la ficha, y en la 9, el registro de la
decisión: solo se cita lo que venga de otra parte. Una unidad que une hechos de dos registros y que ninguno dice lleva
«(inferencia)» al final y sus dos citas. Un párrafo de hasta quince palabras que termina en dos puntos solo introduce y no se cita.

**Precisiones por sección:**

- **0.** Tabla `| Campo | Contenido |` con los campos de la pauta; en el nombre, los tres que usa el proyecto (§2 (h)). `ESTADO.md` no trae `fase`: se dice «No registrado».
- **1.** Nadie registró a pedido de quién nació el proyecto (hallazgo del esquema): se declara.
- **2.** Cuatro apartados: `### 2.1 Hito de inicio`, `### 2.2 Etapas`, `### 2.3 Estado actual` y `### 2.4 Proyección`.
  En 2.2, la tabla `| # | Etapa | Sesiones | Fechas | Qué quedó construido | Decisiones que la marcan |`, con las cuatro
  primeras columnas copiadas de la tabla de etapas de `<G1>/50_t3_etapas_hitos.md`. 2.3 y 2.4 salen de su apartado
  «Estado actual y proyección», contrastado con el traspaso vigente; los productos no tienen número de versión y se dice.
- **3.** Un bloque `mermaid` con el contexto (quién entrega datos, qué produce el proyecto, quién lo usa). Los límites
  escritos: los de `gobernanza_datos.md` y los de `50_datos_versionados_autorizados.md`, que tratan del versionado y no
  del uso. Del directorio con datos personales, solo lo que admite §2 (f). `gobernanza_datos.md` describe solo una de las dos páginas: se dice.
- **4.** El árbol, resumido a las carpetas con contenido propio, en un bloque cercado; los desvíos declarados; y las ideas
  del diseño, desde las decisiones de arquitectura.
- **5.** Versión de R y herramientas externas con su motivo; la lista completa de paquetes, en el anexo 14.5.
- **6.** Una fila por insumo. De la carpeta de datos solo se dice lo que dicen el manifiesto y el código.
- **7.** Los pasos de `00_build.R` en su orden, con lo que entra y sale, y un bloque `mermaid` con el flujo. El paso 34
  no lo corre el orquestador: se dice.
- **8.** Un apartado por cada uno de los 18 scripts, con el título `### ` seguido de la ruta entre acentos graves, en el
  orden de ejecución, y una tabla `| Campo | Contenido |` con estos seis campos, en este orden: `Propósito`, `Insumos`,
  `Salidas`, `Funciones que define`, `Constantes que usa` y `Paso que lo corre` («Ninguno» si no hay). Las tres plantillas
  HTML (`33_fragmento_sitio.html`, `33_motor_template.html` y `36_trayectorias_template.html`) van igual, con su ruta. Bajo el script que las define, un
  apartado de nivel 4 por función compartida o metodológica: qué recibe, qué devuelve, qué regla implementa y quién la
  usa.
- **9.** Una ficha por decisión seleccionada, en el orden del esquema, con el título `### D36-1. <título corto>` y una
  tabla `| Campo | Contenido |` con los trece campos de la pauta, en su orden y con su nombre literal: `Identificador,
  fecha, sesión y estado`, `Qué se decidió`, `Alternativas descartadas`, `Justificación`, `Evidencia`, `Qué se acepta a
  cambio`, `Dónde vive`, `Cómo se ajusta`, `Cómo se verifica`, `Qué no autoriza`, `Antecedentes de la regla`,
  `Presentación asociada` y `Pendiente derivado`. «Dónde vive» se contrasta con el código. Un campo que el registro no
  trae empieza con `**No registrado.**`; después puede ir lo que sí consta, con su cita. Las cifras de establecimientos de
  D35-1, D35-2 y D35-4 son anteriores a D36-1 y a D37-5: si se citan, se dice de cuándo son y cuál rige. Al final,
  `### Lista de vacíos para el titular`, con una viñeta por cada campo no registrado, de esta forma exacta:
  `- D36-1, «Qué se acepta a cambio»: ¿<pregunta>?`.
- **10.** Por producto (el motor, con sus tres pantallas, y la vista): qué es, formato, dónde se escribe y dónde se
  publica, desde cuándo, qué exporta. La salida local de la vista es la del código, no la de D33-2.
- **11.** Pasos numerados para una máquina limpia, desde `README.md` y `.Renviron.example`. Sin rutas de una estación, y
  «fuera de una carpeta sincronizada con la nube», sin nombrar el servicio que nombra el `README.md`.
- **12.** Las dos baterías, las tres pruebas incorporadas (`.tests_agregar_ponderado()`, `.tests_alertas()` y
  `validar_portabilidad_autotest()`), cuándo corrieron por última vez con éxito según el traspaso, lo
  que no se prueba y las dos auditorías externas (§2 (g)).
- **13.** Desde el traspaso vigente: limitaciones, deuda y mantenimiento periódico, sin fechas que nadie comprometió.
- **14.** `### 14.1 Glosario`; `### 14.2 Índice de decisiones`, con la oración «49 de los 123 identificadores que citan el
  backlog y los traspasos tienen registro. El índice trae además los registrados que nadie cita: son 127 filas, 53 con
  registro y 74 sin él», con su cita al libro, y, sola en su línea, la marca `<!-- indice -->`, que la pieza reemplaza por la
  tabla, con el traspaso que cita cada decisión sin registro; `### 14.3 Diccionario de datos` (las columnas de los CSV exportables y de los dos archivos
  intermedios con esquema en `README.md`, y el nombre y contenido de los otros cuatro que escriben los pasos 30 a 32);
  `### 14.4 Catálogo de indicadores`; y `### 14.5 Paquetes [renv.lock]`, con nombre y versión.
- **15.** Tabla `| Campo | Contenido |`: versión y revisión del documento, fecha, commit documentado (`<BASE>`), versión de
  la pauta y de la habilidad, vía, y la cobertura (secciones, scripts, decisiones e identificadores: 49 de 123). El modelo y el
  esfuerzo están en el manifiesto de la generación: se remite a él sin nombrarlos.

Cuando el texto esté completo, `<MEDIR>` con esperado `indice: filas 127, con_registro 53, sin_registro 74` y comando
`bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_g2.sh indice`, que pone la tabla del índice en el lugar de la marca.

| Medición | Esperado | Comando |
|---|---|---|
| Forma, citas y coherencia | `tecnico: secciones 0 a 15, vacias 0, anexos 5, etapas iguales, bloques_linea_de_tiempo 4, diagramas uno en 3 y uno en 7, scripts_sin_ficha 0, fichas_sin_tabla 0, fichas_de_mas 0, decisiones iguales, ficha_incompleta 0, vacios iguales, indice igual, sin_cita 0, cita_invalida 0, prohibidos 0` | `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_g2.sh tecnico` |
| Secciones, por la utilidad | `codigo: 0 / exigidas: 16 \| presentes: 16 \| faltantes: ninguna \| sobrantes: ninguna \| repetidas: ninguna \| en_orden: si` | `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_utilidad.sh secciones_tecnico` |
| Rutas citadas | `rutas: citadas <n>, faltan_sin_explicar 0` | `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_g2.sh rutas` |
| Privacidad | la línea de FASE 0 paso 4 | `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_sonda_privacidad.sh 50_documentacion/activa/documentacion_tecnica_v1.md` |


**Commit:** `git add -- 50_documentacion/activa/documentacion_tecnica_v1.md` y
`git commit -m "docs(documentacion): propuesta base de la documentacion tecnica v1" -- 50_documentacion/activa/documentacion_tecnica_v1.md`.

### T3: guía de uso

Paso 0: esperado `habilidad: iguales 1 de 1 / pautas: iguales 2 de 2 / utilidad: iguales 9 de 9 / g1: iguales 7 de 7`,
comando `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_sonda_insumos.sh habilidad pautas utilidad g1`. Lee entera la pauta de guía
(`<SISTEMA>/sistema/pautas/pauta_guia_uso.md`), el esquema aprobado de la guía y la ficha de arranque.

**Cómo se escribe.** Sobre el documento técnico ya escrito, no sobre los registros: la guía no trae razones, cifras ni
hechos que el técnico no tenga. El lector trabaja en el servicio, en un equipo directivo o en el aula; no conoce R, el
repositorio ni la historia. Frases cortas, sin jerga, sin primera persona, con los términos del Modelo de uso de datos
tal como están en la pauta. El título es `# Guía de uso de Motor de comparación Simce (v1)` y los encabezados, los once del Anexo A
de la pauta, literales, con la línea `> Aprobación del equipo: pendiente` bajo el 1, el 6, el 7 y el 9. La sección 0 se
escribe al final.

**Marcas y respaldo, a la vez.** Cada párrafo, viñeta, punto numerado y fila de tabla termina en su marca,
`<!-- G-001 -->`, con número propio (en una fila, dentro de la última celda). Un párrafo de hasta quince palabras que termina
en dos puntos solo introduce y no la lleva. En el mismo momento, y cada vez que esa unidad cambie después, se escribe su fila en `<A>/50_t4_respaldo_guia.md`, tabla
`| # | Sección | Afirmación | Clase | Fuente | Estado |`: el id, el número de sección, la afirmación en una frase, la
clase (`medido`, `extraído`, `redactado` o `inferencia`), la fuente sin corchetes (las formas de T2 y además
`técnico §9`, `técnico §14.4`, `guía §6`, `pauta de guía §5, sección 7`, `ficha de arranque` o `ejemplo ficticio`; varias, con punto y coma)
y el estado (`respaldada` o `hipótesis`). Una inferencia lleva dos fuentes o más.

**Precisiones por sección:**

- **1.** Ningún registro dice qué necesidad del servicio atiende: se escribe lo que el proyecto hace y la pregunta de
  aporte de la ficha de arranque, sin inventar la necesidad.
- **2.** Un bloque `mermaid` con el mismo contexto del técnico, en palabras del lector; qué conjunto de datos trae
  (aprendizaje) y cuáles le faltan; y lo que ya viene hecho.
- **3.** Tres partes: el origen, en una o dos oraciones; los seis momentos aprobados, como lista numerada del 1 al 6; y
  dónde está hoy y lo que viene, en prosa o viñetas, sin otra lista numerada.
- **4.** Por pantalla (comparación, panorama, «Avances y alertas» y trayectorias): qué muestra, qué preguntas permite
  mirar y qué se puede descargar. La dirección del sitio, una vez y solo la raíz: a la vista se llega desde su menú. La frecuencia de actualización no está registrada: se
  dice, con lo que sí consta (los resultados llegan hasta 2025 y los de 2026 esperan a la Agencia).
- **5.** Dos fichas, `### Porcentaje de estudiantes en cada nivel de logro` y `### Percentil dentro del grupo
  socioeconómico`, cada una con una tabla `| Apartado | Contenido |` y los ocho apartados de la pauta, en su orden y con
  su nombre literal. «Con qué precisión y estabilidad» dice que el proyecto no la registra y qué cautela sí trae el
  producto.
- **6.** Nueve fichas, en el orden del esquema: D36-1; D37-7; D37-1, D37-2 y D37-5 juntas; D32-2; D35-1; D35-2; D37-6;
  D35-6; y D37-9. El título es una pregunta del lector (`### ¿...?`), sin identificadores. Cada una, con los siete
  apartados de la pauta, en su orden, un párrafo por apartado que empieza así: `*La pregunta.* `, `*Lo que se eligió.* `,
  `*Otras formas correctas que se descartaron.* `, `*Qué significa al leer una cifra.* `,
  `*Qué cambia con la otra opción.* `, `*Lo que no está resuelto.* ` y `*Detalle técnico.* `. El último es
  `*Detalle técnico.* Documentación técnica, sección 9, decisión D36-1.` (o las tres), y es el único lugar de la guía con
  un identificador. Si el registro no trae alternativas o razones, se dice en lenguaje llano y va a los vacíos.
- **7.** Siete apartados, `### 7.1 ` a `### 7.7 `, uno por punto de la pauta y en su orden, distinguiendo por pantalla
  donde la respuesta cambia. 7.4 usa lo que la pauta da por nivel, sin agregar atribuciones. 7.7 es el ejemplo resuelto,
  con la palabra «ficticio» en cada párrafo que traiga un dato y sin parecerse a un territorio real.
- **8.** Lo que las cautelas del producto y el técnico (secciones 3 y 13) dicen, con las comparaciones que no son válidas.
- **9.** Una tabla `| Eslabón | Supuesto | Factores externos | Evidencia de hoy | Grado |`, de tres a cinco filas, desde el
  producto hasta los aprendizajes. `Grado` es exactamente `lo entrega`, `lo permite analizar`, `podría informar` o
  `no evaluado`. Sin evidencia registrada, el grado es `no evaluado`.
- **10.** `### 10.1 Preguntas frecuentes`, `### 10.2 Qué cambió en esta versión` («Primera versión») y
  `### 10.3 Referencias` (la Agencia y el Modelo de uso de datos, sin enlaces a documentos internos).

**La guía no lleva:** nombres de archivos, sesiones, encargos ni palabras del repositorio; nombres de establecimientos,
personas ni datos individuales; «colegio» ni la sigla de establecimiento; rótulos de juicio («crítico», «deficiente»,
«peor»), tampoco para decir que el producto no los usa, salvo «crítica» entre comillas angulares como nombre de una prioridad del producto; afirmaciones de aporte sin
su grado; ni instrucciones de qué decidir. Los porcentajes llevan su signo pegado. Una cifra de un caso real va solo
agregada por territorio y solo si está en el técnico.

**Las filas de excepción.** Cuando las cuatro mediciones de abajo coinciden, y no antes, se agregan al final de la tabla de
`50_documentacion/activa/50_excepciones_estructura.md` estas dos líneas y nada más (el control de alcance las compara
enteras):

```text
| `50_documentacion/activa/documentacion_tecnica_v1.md` | prefijo_50 | nombre que fija POLITICA §2 y §10; la lista del perfil `proyecto` del censo todavía no lo trae (encargo `20261222_documentacion_g2_v1`) |
| `50_documentacion/activa/guia_uso_v1.md` | prefijo_50 | nombre que fija el sistema de documentación del Área para la guía de uso de cada proyecto; se retira cuando la norma admita el nombre (encargo `20261222_documentacion_g2_v1`) |
```

| Medición | Esperado | Comando |
|---|---|---|
| Forma y texto | `guia: secciones 0 a 10, vacias 0, aprobaciones 1, 6, 7 y 9, diagramas uno en 2, momentos 6, fichas_del_dato 2, dato_incompleto 0, fichas_de_decision 9, decision_incompleta 0, decisiones iguales, apartados_de_uso 7, ejemplo rotulado, eslabones con grado, apartados_finales 3, sin_marca 0, marca_repetida 0, prohibidos 0` | `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_g2.sh guia` |
| Secciones, por la utilidad | `codigo: 0 / exigidas: 11 \| presentes: 11 \| faltantes: ninguna \| sobrantes: ninguna \| repetidas: ninguna \| en_orden: si` | `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_utilidad.sh secciones_guia` |
| Respaldo de la guía | `respaldo_guia: filas <n>, marcas_sin_fila 0, filas_sin_marca 0, repetidas 0, seccion_distinta 0, fuera_de_lista 0, inferencia_con_una_fuente 0, fuente_invalida 0, inferencias <i>, sin_fuente 0`, con los `<n>` e `<i>` que la tabla tiene al medir | `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_g2.sh respaldo_guia` |
| Privacidad | la línea de FASE 0 paso 4 | `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_sonda_privacidad.sh 50_documentacion/activa/guia_uso_v1.md 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_t4_respaldo_guia.md` |

**Commit:** `git add --` de la guía y del archivo de excepciones, por su nombre, y
`git commit -m "docs(documentacion): propuesta base de la guia de uso v1" -- 50_documentacion/activa/guia_uso_v1.md 50_documentacion/activa/50_excepciones_estructura.md`.

### T4: respaldo del documento técnico y vacíos

Paso 0: esperado `plantillas: iguales 3 de 3`, comando `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_sonda_insumos.sh plantillas`.

1. `<MEDIR>` de `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_g2.sh respaldo`, que deriva `<A>/50_t4_respaldo_tecnico.md`; el criterio es `sin_fuente 0`
   (el esperado se escribe `respaldo: filas <n>, inferencias <i>, hipotesis <h>, sin_fuente 0` con los valores que la pieza dio
   a la terminal en una corrida previa).
2. Lee sus filas con clase `inferencia` y una muestra de las demás: si una unidad une dos registros sin decirlo, se corrige
   en el documento técnico (con «(inferencia)») y se deriva otra vez. Esa corrección entra al inventario de FASE R como
   REPARA ya corregido y se commitea ahí; si la guía repite el dato, se corrige también allá.
3. Escribe `<A>/50_t4_vacios.md`: `# Vacíos para el titular`; `## Documento técnico`, con la remisión a la lista de la
   sección 9 y su número de preguntas, y una tabla `| # | sección | qué falta | pregunta |` con los de las demás secciones;
   `## Guía de uso`, con la misma tabla; y `## Contradicciones entre fuentes`, tabla
   `| # | fuentes | contradicción | pregunta |`, con las que tiene que resolver el titular, desde las fichas de T1. Una pregunta
   por fila, cerrada, contestable sin leer el documento y terminada en su signo. Un apartado sin filas dice `Ninguno.` o
   `Ninguna.`. No se repite una pregunta que el titular ya respondió al aprobar.

| Medición | Esperado | Comando |
|---|---|---|
| Vacíos | `vacios: apartados 3, preguntas <n>, celda_vacia 0, sin_pregunta 0` | `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_g2.sh vacios` |

### T5: verificación independiente

Paso 0: `<MEDIR>` de `md5sum <A>/50_t4_respaldo_tecnico.md | cut -c1-32` con esperado `huella del respaldo que se verifica`
(descriptivo): los ids `T-NNNN` valen para esa versión.

1. **Lotes.** `<MEDIR>` de `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_g2.sh lotes`, con esperado `ocho lotes, sus filas y sus plantados` (descriptivo).
   Escribe en `<TMP>/lotes/` ocho archivos, `lote_1.md` a `lote_8.md`, con la afirmación y la fuente de cada fila (de la guía,
   su texto; de las fichas de decisión, también cada campo «No registrado», con id `V-NNN`), y
   `<TMP>/control/plantados.txt`: en los lotes donde hay una cifra apta, una afirmación va con la cifra alterada a propósito,
   para saber si el revisor mira. Van en `<TMP>` porque traen una afirmación falsa: nunca se copian al repositorio.
2. **Revisores.** Ocho, uno por lote, en dos olas de cuatro llamadas paralelas. De uso general (nunca el tipo de
   exploración rápida, que puede correr en otro modelo), sin declarar otro modelo: heredan el del orquestador. Cada uno
   recibe el texto del bloque de `50_contrato_verificador.md`, con `<LOTE>`, `<MEDIDAS>` (`<TMP>/medidas.txt`) y `<REPO>` en su
   forma de Windows, y nada más: ni el log, ni las fichas, ni que hay plantados.
3. **Cada respuesta se guarda al llegar,** literal, en `<TMP>/respuestas/respuesta_<n>.md`, antes de revisarla o de lanzar otra:
   una compactación de contexto no la puede perder.
4. **Su respuesta es hipótesis.** Por cada discrepancia, abre la fuente tú mismo y decide: `confirmada` o `descartada`. Las
   plantadas no son discrepancias del documento: se comparan con `plantados.txt` y se anotan en la tabla de lotes.
5. Producto, `<A>/50_t5_verificacion.md`, con el título, la línea del commit base y tres secciones: `## Lotes`,
   `| lote | filas | revisadas | discrepancias | plantado |` (`discrepancias`, sin contar la plantada; `plantado` es
   `visto`, `no_visto` o `sin_plantar`); `## Discrepancias`,
   `| id | lote | sección | qué dice el documento | qué dice la fuente | veredicto | destino |`, con `destino` igual a `FASE R` si es un
   hecho que la fuente resuelve, `equipo` si pide criterio, o `ninguno` si se descartó
   (sin discrepancias, la tabla lleva solo su encabezado y su separador); y `## Hallazgos` (qué clase de error
   se repitió y en qué secciones), que es lo que la etapa siguiente del sistema consume. Los documentos no se corrigen en
   esta tarea.

| Medición | Esperado | Comando |
|---|---|---|
| Verificación completa | `verificacion: lotes 8, sin_revisar 0, plantado_no_visto 0, discrepancias <d>, fuera_de_lista 0, confirmadas <c>` | `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_g2.sh verificacion` |

Un `plantado_no_visto` mayor que `0` significa que ese lote no se revisó de verdad: se relanza con un revisor nuevo
(cuenta en el total de 10, §0.2 regla 10); si vuelve a pasar o ya no quedan, la sonda queda con su hallazgo, ADVIERTE.

### T6: control de gobernanza

Paso 0: sin insumos externos. Lee `gobernanza_datos.md` y `POLITICA_PROYECTO.md` §6 (en `50_documentacion/activa/`), y relee los dos documentos
completos con esa mirada. Producto, `<A>/50_t6_gobernanza.md`, con el título, la línea del commit base, `## Control` y
`## Hallazgos`. La tabla `| regla | fuente | cómo se comprobó | resultado |` lleva una fila por regla, al menos estas doce:
(1) sin nombres de personas; (2) sin RUT, RUN ni sus valores; (3) sin valores de variables de entorno ni rutas de una
estación; (4) sin decir cómo recuperar el directorio con datos personales (§2 (f)); (5) datos de la Agencia: solo lo que
publica, sin resultados de un establecimiento; (6) la guía, sin nombres de establecimientos; (7) ejemplos rotulados como
ficticios; (8) sin rótulos de juicio; (9) los límites de `50_datos_versionados_autorizados.md` y los «No autoriza» de cada
decisión, respetados; (10) «establecimiento educacional» como término, completo en la primera mención de cada párrafo; (11)
sin atribución a la herramienta; (12) exclusiones de la ficha de arranque. `resultado`: `cumple` o `hallazgo: <qué y dónde>`,
por ubicación y nunca por su valor. Un hallazgo se corrige en FASE R; uno que expone un dato personal se corrige de
inmediato en el documento y viaja en el `fix(auditoria)` de FASE R; T6 se completa y T7 corre. El hallazgo queda igual como
BLOQUEA, porque el dato sigue en un commit local: nada se ha publicado, y el titular decide cómo sale de esa historia.

| Medición | Esperado | Comando |
|---|---|---|
| Control completo | `gobernanza: reglas 12 o más, celda_vacia 0, fuera_de_lista 0, hallazgos <h>` | `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_g2.sh gobernanza` |

### T7: manifiestos de la propuesta base

Paso 0: esperado `habilidad: iguales 1 de 1 / pautas: iguales 2 de 2 / plantillas: iguales 3 de 3 / utilidad: iguales 9 de 9`,
comando `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_sonda_insumos.sh habilidad pautas plantillas utilidad`. El manifiesto lleva la huella de cada fuente
en este momento; la del archivo de excepciones es la posterior a T3.

| Medición | Esperado | Comando |
|---|---|---|
| Se escriben los dos | `manifiesto: tecnico 60 fuentes, guia 4 fuentes` | `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_g2.sh manifiesto` |
| Huellas del técnico | `codigo: 0 / fuentes: 60 \| iguales: 60 \| distintas: 0 \| ausentes: 0 / secciones: 0 \| iguales: 0 \| distintas: 0 \| ausentes: 0` | `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_utilidad.sh huellas_tecnico` |
| Huellas de la guía | `codigo: 0 / fuentes: 4 \| iguales: 4 \| distintas: 0 \| ausentes: 0 / secciones: 0 \| iguales: 0 \| distintas: 0 \| ausentes: 0` | `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_utilidad.sh huellas_guia` |

## 6. FASE R: auditoría propia y reparación (obligatoria)

Corre siempre después de T7, congeladas incluidas. La reparación cambia el trabajo, nunca el criterio, la tolerancia, el
valor esperado ni la meta. La sección es `### FASE R: auditoría y reparación`, con sus dos horas y los rótulos de §7.1
después del veredicto.

1. **Inventario de afirmaciones auditables**, derivado del log y no de la memoria: cada línea `Verificación:`, cada cifra de
   las secciones, cada 🔒 y el alcance global, numeradas `R-01`, `R-02`, ..., en `<A>/50_r_inventario.txt`, que el log cita con su
   número de filas y su md5, **antes** de auditar nada. Lleva además una fila por cada discrepancia confirmada de T5, una por
   cada hallazgo de T6, una por la corrección de T4 paso 2 si la hubo y una por cada decisión seleccionada.
2. **Re-derivación independiente**, cada afirmación con un comando distinto del que la produjo.
   - Cifras: `<MEDIR>` con comando `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_rederivar.sh` y esperado
     `fichas_y_fuentes: 56 56 / scripts_y_fichas: 18 18 / decisiones_y_fichas: 13 13 / campos_no_registrados_y_preguntas: <v> <v> / indice: 127 / marcas_y_filas: <n> <n> / decisiones_en_la_guia: 11 / aprobaciones: 4`,
     con `<v>` y `<n>` los del documento y del respaldo.
   - Decisiones: por cada una de las 13, se abre su registro y se comparan «Qué se decidió» y «Justificación» con lo escrito en
     los dos documentos, y «Dónde vive» con `git grep` de la constante o la función en el código.
   - Diagramas: los pasos del de la sección 7 son los de `00_build.R`, y los de contexto dicen lo que dice la sección 3.
   - Coherencia entre los dos: las cifras, las fechas y los nombres de pantallas que la guía repite son los del técnico.
   - Lectura final: se lee la guía entera, de corrido, como el lector de la ficha de arranque; lo que ese lector no
     entendería es REPARA, con su fila.
3. **Invariantes:** `<MEDIR>` con comando `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_sonda_invariantes.sh` y esperado
   `c1_commits: 0 / c1_arbol: 0 / c1_expediente: intacto / c1_excepciones: filas_agregadas / c1_calibracion: 1 / c2_datos: igual / c2_calibracion: 1 / c5_trailers: 0 / c5_identidad: 0 / c5_una_linea: si / c6_origin_main: igual / c7_triaje: igual`;
   `<MEDIR>` con comando
   `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_sonda_privacidad.sh 50_documentacion/encargos/202612/20261222_documentacion_g2_v1 50_documentacion/activa/documentacion_tecnica_v1.md 50_documentacion/activa/guia_uso_v1.md`
   y esperado la línea de FASE 0 paso 4; y `<MEDIR>` con comando `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_sonda_insumos.sh` y esperado el `obtenido:` de H3.
   PASA o FALLA por cada 🔒 de §3, con su salida.
4. **Alcance global:** las líneas `c1_` del paso 3, y `md5sum 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/50_encargo.md` igual a `encargo_md5` (distinto, BLOQUEA).
5. **Regresión completa:** las sondas `fichas`, `tecnico`, `rutas`, `guia`, `respaldo_guia`, `vacios`, `verificacion` y `gobernanza` otra vez,
   cada una con el esperado de su tarea (la huella de `fichas` no cuenta las dos filas de T3), y `<MEDIR>` de `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_g2.sh resumen` con esperado `dos líneas de conteos`
   (descriptivo), que van a «Cifras».
6. **Control positivo:** `<MEDIR>` con comando `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_g2.sh plantar` y esperado `plantados: 40, disparan 40`: cada caso es una
   copia de un producto en el temporal con un defecto, y su gemelo sin defecto tiene que dar la línea original. Un caso
   `sin_cambio` (el producto no trae qué plantar) es `dato:`; un `no_dispara` es ADVIERTE y defecto de la sonda, con su caso.
   Las afirmaciones plantadas de T5 son el control positivo de los revisores. Si agota el tiempo, se declara no medible. Con
   una tarea congelada, el control no corre y se declara.
7. **Veredicto por hallazgo, con severidad:**
   - **BLOQUEA:** gobernanza de datos, 🔒 en FALLA, datos alterados, alcance violado, historia divergente. No se repara (salvo la corrección que ordena
     T6): se
     congela la tarea de origen, se registra como duda con pregunta cerrada y, si compromete el repositorio, se pasa a FASE L.
   - **REPARA:** defecto del propio trabajo, dentro del ALCANCE, que no toca un 🔒 y tiene verificación disponible. Aquí entran
     las discrepancias de T5 con destino `FASE R` y los hallazgos de T6.
   - **ADVIERTE:** discrepancia sin efecto sobre la meta ni los invariantes, o riesgo que esta sesión no puede medir.

   Sin hallazgos, «0 hallazgos» se declara junto con el control positivo, o no se declara.
8. **Ciclo de reparación (máximo 2 ciclos).** Por cada REPARA: causa raíz; corrección en el documento contra la fuente (y en el
   otro documento, si repite el dato); la misma comprobación que lo detectó y otra distinta; y su fila en la tabla. Después,
   una vez por ciclo: las sondas de los productos tocados; `rutas` y `respaldo`, si cambió el técnico; la
   fila del respaldo de la guía, si cambió la guía; los tres comandos de T7, `50_rederivar.sh` y `resumen`, si cambió cualquiera
   de los dos; y los pasos 3 y 4. Un solo commit por ciclo, también si lo único cambiado fue lo de T4 o T6 (si
   `git status --porcelain` lista un documento al terminar FASE R, falta ese commit), con las mediciones de la forma común:
   `git commit -m "fix(auditoria): correcciones de la verificacion en los dos documentos" -- <documentos tocados>`; lo de
   `<A>` viaja en `docs(log)`. `50_t5_verificacion.md` no se reescribe: conserva lo que decía el documento, y sus ids `T-NNNN` son los
   del respaldo de T5, que la derivación nueva puede renumerar. Lo que sobrevive al
   segundo ciclo queda como pendiente.
9. **Prohibiciones:** ajustar un criterio, una sonda, una tolerancia o un esperado para que pase; ampliar un ALCANCE; tocar un
   🔒; borrar o editar evidencia ya escrita en el log; reparar un BLOQUEA; lanzar subagentes.
10. **Salida:** la tabla
    `| id | afirmación | comando de re-derivación | esperado | obtenido | severidad | acción | commit | re-verificación |`
    (sin hallazgo, `ninguna`; las filas del inventario sin hallazgo se pueden agrupar por rango de ids si comparten comando) y el
    **veredicto global**: `APROBADO`, `APROBADO CON ADVERTENCIAS`, `OBSERVADO` (REPARA abiertos tras dos ciclos) o `BLOQUEADO`.

## 7. FASE L: cierre del log (última, obligatoria)

Corre siempre. No lleva sección `###`: su contenido es `## Cierre`.

1. **Árbol:** escribe primero el encabezado `## Cierre` y, debajo, `<MEDIR>` del alcance, como en §5. Otra cosa se anota y no se
   limpia.
2. **`## Cierre`**, con trece puntos numerados y estos rótulos: 1. `Resumen de la sesión`; 2. `Inventario de commits` (de
   `git log <hash_inicial>..HEAD --oneline`); 3. `Tabla de auditoría` (referencia a FASE R); 4. `Verificación de invariantes` (ocho
   viñetas `- 🔒<n> <qué>: PASA (<evidencia>)` o `FALLA`); 5. `Decisiones del usuario registradas`; 6.
   `Estado de cifras/datos críticos` (las dos líneas del último `resumen` y las de `lotes` y `verificacion`); 7.
   `Dudas y pendientes consolidados` (una línea `- duda: ` por duda, con su pregunta cerrada, en la columna 0; las preguntas de
   `50_t4_vacios.md` y de la lista de la sección 9 no se repiten: una sola línea las cuenta y remite); 8. `Registro de errores`; 9.
   `Notas para el revisor`, con los **hallazgos sobre el sistema** (lo que las pautas, las plantillas, la habilidad o las
   utilidades no previeron, y cuánto tardó y rindió cada fase de lectura, redacción y verificación), que son lo que la etapa
   siguiente del sistema consume; 10. `Estado de cierre`; 11. `Calidad del encargo`; 12. `Fricciones de entorno`; 13.
   `Intervenciones y tiempos` (una línea `- intervencion: ` por evento, en la columna 0; inicio, fin, duración, estimación, la suma
   de las duraciones de las nueve secciones y las compactaciones de contexto con su fase).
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
3. **Bloque J:** `git rev-parse --short HEAD` → `hash_final`. Reemplaza la línea `(lo rellena FASE L)` por estas quince, copiadas
   del detalle, y en el encabezado completa «Orquestación real» con el número de subagentes usados:

   ```markdown
   - Meta y resultado: <qué se pidió> → <cumplida | parcial | no cumplida>, en una línea.
   - Estado por tarea: T1 <completada | congelada | no ejecutada> (<condición o commit>); T2 <...> (<...>); ... ; T7 <...> (<...>).
   - Commits: <N> en <hash_inicial>..<hash_final> (`git log --oneline --first-parent`; sin contar `docs(encargo)`, que es hash_inicial, ni `docs(log)`), de los cuales <k> fix(auditoria).
   - Auditoría (FASE R): <veredicto | omitida: <causa>>; hallazgos B/R/A = <b>/<r>/<a>; reparados <n>; abiertos <m> (<ids>).
   - Auditoría de redacción: nivel <n> (puntaje <p>); rondas <r>; BLOQUEA/CORREGIR/MENOR = <b>/<c>/<m>; MENOR abiertos <k>.
   - Invariantes: <n>/8 PASA; FALLA: <nombres o ninguno>.
   - Cifras críticas: <las dos líneas de resumen y la de verificación, en una>.
   - Decisiones autónomas de mayor riesgo: hasta 3, cada una con la alternativa descartada.
   - Desviaciones respecto del encargo: <dónde lo ejecutado difiere de lo escrito | ninguna>.
   - Calidad del encargo: <N> defectos (<tipos>); escapo_a: <capa o revisor por defecto> | ninguno.
   - Dudas abiertas: <N>; las 3 más bloqueantes con su pregunta cerrada.
   - Errores propios: <N> registrados (4.1); los que costaron más de un turno.
   - Qué debe verificar el revisor por sí mismo: <lo que esta sesión no pudo medir con independencia>.
   - No publicado / queda al usuario: <push de los commits; revisar los dos documentos; <TMP>>.
   - Ejecución: celda C-COD; modelo claude-opus-5-6; esfuerzo high; orquestación secuencial; subagentes Opus <n>, intermedios 0 (de 10, de lectura); estimado sin base; duración <hh:mm> (ficha; activa <min | no_medible>); compactaciones de contexto <n>.
   ```

   Criterio de la meta: `cumplida` si las siete tareas están completadas y FASE R no es `BLOQUEADO`; `no cumplida` si no quedaron
   commiteados los dos documentos; si no, `parcial`.
4. **Ficha:** ninguna clave `null` (lo que no se mide, `no_medible`). `fin` con `date -Iseconds`; `hash_final`; `resultado_meta`
   (`cumplida`, `parcial` o `no_cumplida`); `tareas`, `fase_r` (`reparados`, el número de commits `fix(auditoria)`; el de hallazgos
   reparados va en el J, en «Auditoría», entre paréntesis después de `reparados`), `invariantes` (`total: 8`) y `errores_por_origen`
   desde su detalle; `dudas_abiertas` e `intervenciones_humanas`, el número de líneas con su prefijo;
   `compactaciones_contexto: {n: <n>, fases: [<fases>]}`; `subagentes: {opus: <los lanzados en T5>, intermedios: 0}`;
   `ejecucion: {celda: C-COD, modelo: claude-opus-5-6, esfuerzo: high, orquestacion: secuencial}`;
   `tiempos: {estimacion_min: sin_base, duracion_min: <fin menos inicio>, espera_humana_min: no_medible, duracion_activa_min: <suma de las nueve secciones, o no_medible si hubo una fila pausa o falta una hora>, desvio_estimacion: no_medible}`;
   `push: "no"`. Van entre comillas `encargo_md5`, los hashes, `completa`, `fase_r.veredicto` y `push`.
5. **Validación:** `<MEDIR>` con esperado `valida 50_documentacion/encargos/202612/20261222_documentacion_g2_v1 / rc 0` y comando
   `Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/98_indexar_encargos.R" --repo=. --validar=50_documentacion/encargos/202612/20261222_documentacion_g2_v1/50_log.md 2>/dev/null | tr -d "\r"; echo "rc ${PIPESTATUS[0]}"`.
   Con `rc 1`, se corrige desde el detalle y se valida otra vez (un reintento); si persiste o es `2`,
   `ficha: no validada (<causa>)` en `## Cierre`, y se sigue.
6. **Privacidad:** `<MEDIR>` de `50_sonda_privacidad.sh` sobre `<EXP>`, con el esperado de FASE 0 paso 4. Un hit se reemplaza por
   un conteo o por su ubicación antes del commit, y se declara.
7. **Verificación del archivo**, corrida directo y escrita como `dato:`: `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_verificar_log.sh`, criterio
   `primera_linea: si`, `salto_final: si`, `retorno_de_carro: 0`, `fases: 9`, `paridad: si`, `juicio: 1`, `fichas_null: 0` y
   `anexos_con_retorno_de_carro: 0`; y
   `Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/medir.R" --revisar=50_documentacion/encargos/202612/20261222_documentacion_g2_v1/50_log.md`, criterio
   `sin_medir: 0` (termina con código `1` si el arranque dejó líneas escritas después, y es normal). Lo que falte va dentro de
   `## Cierre` como `- faltante: <qué>`. Desde aquí el log no se edita.
8. **Índice y commit.** `git add --` del log y de cada archivo de `<A>` que
   `git status --porcelain --untracked-files=all -- 50_documentacion/encargos/202612/20261222_documentacion_g2_v1` liste en ese momento, por su nombre (y los documentos a
   medias de §0.2, si los hay);
   `Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/98_indexar_encargos.R" --repo=. --escribir` y `git add --` del
   índice si cambió; `git diff --cached --name-only`, igual a esa lista; `git commit -m "docs(log): documentacion_g2_v1" -- <lista>`.
   Después, a la terminal, `bash 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/anexos/50_sonda_invariantes.sh`, con el esperado de FASE R paso 3, y `git status --porcelain`, que
   solo puede listar el archivo de la otra sesión.
9. **Estado de cierre:** qué quedó commiteado, que nada se publicó y el hash de `docs(log)` (`git log -1 --format=%h`), que va solo
   al reporte.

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
  `bash -c 'ls -ln 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/50_log.md; wc -l 50_documentacion/encargos/202612/20261222_documentacion_g2_v1/50_log.md'` y el hash de `docs(log)`.
- **Segundo bloque:** el bloque J, copiado tal cual.
- **Qué revisa el titular**, en este orden y sin repetir su contenido: las rutas de los dos documentos; las secciones 1, 6, 7 y 9
  de la guía, que necesitan su aprobación antes de circular; las discrepancias que T5 dejó para el equipo, numeradas; las tres
  preguntas de vacíos que más cambian lo que dicen los documentos, y dónde están las demás; y cómo se responde: en el chat de la
  sesión redactora o editando el Markdown.
- Después: los hashes, las verificaciones con su línea, los pendientes y lo que falló o sorprendió («nada» si nada). Si el remoto
  avanzó mientras el encargo corría, el titular integra con un commit de merge y nada se rehace, salvo que el commit ajeno toque una
  ruta del ALCANCE.
- **Bloque 80/20:** la salida estándar, literal, de
  `Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/98_indexar_encargos.R" --repo=. --resumen=50_documentacion/encargos/202612/20261222_documentacion_g2_v1/50_log.md`,
  corrida después de `docs(log)`; si falla, `bloque 80/20: no derivado (<causa>)`.
- Publicar es del titular. El reporte no da el comando de push: la sesión redactora lo entrega después de evaluar el log.
- **Última línea, literal:**

  ```text
  → Sesión redactora: lee completo `50_documentacion/encargos/202612/20261222_documentacion_g2_v1/50_log.md` (commit docs(log) <hash>, <N> líneas) antes de evaluar y escribe su evaluación en `50_documentacion/encargos/202612/20261222_documentacion_g2_v1/50_evaluacion.md`. Este reporte es un resumen y no reemplaza al log.
  ```

## 9. Exclusiones y desviaciones

**Excluido, con su razón:** G3 (exige la revisión del equipo: compuerta del titular); la composición en HTML o PDF y la marca (etapa
posterior del sistema); el histórico de Costa Central como producto (fuera por aprobación; su script sí lleva ficha); los pendientes
propios del proyecto, que son de sus sesiones; la decisión sobre el archivo con datos personales en la historia del repositorio, que
es del titular; y los arreglos del sistema o del kit que aparezcan, que van como hallazgo.

**Desviaciones declaradas:**

1. El perfil de encargo pide no corregir en G2 las discrepancias de la verificación; aquí las que son un hecho comprobable se corrigen
   en FASE R, que es lo que manda el protocolo para un defecto del propio trabajo. El informe conserva lo que decía el documento, y la
   propuesta base es el commit que deja FASE R.
2. El perfil prevé subagentes de lectura para las fichas; aquí las hace el orquestador, porque la celda C-COD es de una sola mente y
   quien redacta necesita haber leído. El log mide cuánto tardó, que es el dato que el perfil pide.
3. La celda C-COD va sin subagentes en la matriz del protocolo; los de T5 son el panel de solo lectura que el protocolo admite para
   cifras, dentro de su tope.
4. Las piezas vienen depositadas en `<A>` con su md5, y no incrustadas en el encargo. Es la forma que ya usan los encargos de este
   repositorio.
5. `<MEDIR>` es la réplica en bash de `medir.R`, que en Windows recibe cortado un argumento con `|`; escribe las mismas líneas y
   `medir.R --revisar` las reconoce.
6. El protocolo prevé un commit por reparación; aquí va uno por ciclo, porque las correcciones caen en los mismos dos archivos y
   la tabla de FASE R las separa.
7. La pauta técnica pide el modelo y el esfuerzo en la sección 15, y la plantilla del manifiesto es una por documento: el modelo va
   solo en los manifiestos, que son dos.

## 10. Piezas

Están en `<A>`. H1 compara el md5 de todas juntas, en el orden de la tabla; si difiere, el md5 de cada una dice cuál.

| Archivo | Qué hace | md5 |
|---|---|---|
| `50_0_entorno_esperado.txt` | claves esperadas de la sonda de entorno (H5) | `a1fba0f446fb73d023194469397c590f` |
| `50_contrato_verificador.md` | texto que recibe cada revisor de T5 | `e0107e3e65aefffe7756297ade7ca9d2` |
| `50_crear_log.sh` | crea el log desde su plantilla | `8078986c28f182b73991ac485c261e6b` |
| `50_fuentes.txt` | fuentes de lectura, con su grupo, modo y parte (T1) | `d0f0ac47f8b757040ed343817a567805` |
| `50_g2.sh` | corre `50_sonda_g2.R` con sus rutas | `dad1ac62235cf779e8f9883ea4745d80` |
| `50_log_plantilla.md` | plantilla del log, con la ficha | `5cc9ea342a59b2e878bc7fe69d357c32` |
| `50_medir.sh` | `<MEDIR>` | `fe265e62c86d372602754d7ffa4b07a6` |
| `50_rederivar.sh` | cifras por otra vía (FASE R) | `110af54dd81527123eaff39f84d4576d` |
| `50_sonda_g2.R` | universo, fichas, sondas de los documentos y respaldos, lotes, manifiestos y control positivo; solo R base | `810e58cd9d049ed7fbf4da580d3a6688` |
| `50_sonda_insumos.sh` | md5 de `<SISTEMA>` y de lo aprobado de G1, y blobs del kit (H3, 🔒8) | `db5b02fabcc8c519d5c68c0f0ef1a0af` |
| `50_sonda_invariantes.sh` | 🔒1, 2, 5, 6 y 7 | `41986b67f6d7a68135e04e3f06067462` |
| `50_sonda_partida.sh` | estado de partida y `<BASE>` (H2) | `19272c6af9d4209cc6eb602c93c64e7f` |
| `50_sonda_privacidad.sh` | 🔒3 y 4 | `e76152d4e15fe9664d57c086dfeca211` |
| `50_utilidad.sh` | corre la utilidad desde la raíz de `<SISTEMA>` | `5491f78a117459e03ce2f5ac749d4567` |
| `50_verificar_log.sh` | forma del log (FASE L) | `69e43804899be2b97369b70a9b058bfe` |

## Anexo de auditoría de redacción
- Nivel: 3 (puntaje 5: C1, C3, C6; según puntaje)
- Rondas: 2 de 3 (ronda 1: conformidad y criterios, técnico, simulación; ronda 2: revisor nuevo)
- Capa 1: auditar_borrador premisas 0, cifras 0, bloques 0, bash 0, secretos 0, modelo 0, no_reejecutables 0; --anexo código 0; corrió sobre la versión que se entrega
- Decisiones de la sesión entregadas a los revisores: aprobación de las recomendaciones 1 a 13; autonomía, solo lo esencial se pregunta; lanzamiento, push y cierre del titular
- Ronda 1: BLOQUEA 2, CORREGIR 33, MENOR 14
- Ronda 2: BLOQUEA 0, CORREGIR 8, MENOR 4
- Abiertos: BLOQUEA 0, CORREGIR 0, MENOR 0
- MENOR abiertos: ninguno
- Puntos de elección resueltos (niveles 2 y 3): 15
- Límite declarado: ninguna pieza corrió en Git Bash ni en R para Windows (la shell de la sesión redactora es Linux); las miden FASE 0 y la primera corrida de cada sonda. Son nuevas `50_sonda_g2.R`, `50_g2.sh` y `50_contrato_verificador.md`; las demás son adaptaciones de las que ya corrieron en esa estación en el encargo G1. No se midió cuánto tarda el control positivo en la estación, ni los diálogos de permisos de los revisores. La página general de modelos de Anthropic no abrió; se leyeron la del modelo declarado y la de configuración de Claude Code
- Condición de la sesión: completa

Un hallazgo visto por dos o tres revisores cuenta una vez, con la severidad más alta. Los dos BLOQUEA de la ronda 1 fueron una
sonda que fallaba siempre en FASE R (T3 cambia un archivo que es fuente con huella) y la medición de rutas citadas, que corría
cuando el documento ya no se podía corregir. Después de cada ronda, la sesión redactora corrigió todo y repitió la corrida
completa (FASE 0 a FASE L, con documentos de muestra) sobre un clon con el expediente de G1.

**Hallazgos sobre el sistema** (para la etapa 4): el perfil 0.8 manda no corregir en G2 lo que la verificación encuentra, y el
protocolo manda corregirlo en FASE R; la pauta técnica pide el modelo en la sección 15, y las reglas de la cartera prohíben la
atribución en documentos; la pauta manda leer enteras las fuentes de nivel 1 a 3, y en este proyecto cinco de ellas pasan de mil
líneas; y el perfil no dice cómo se une cada frase de la guía con su respaldo. **Sobre el kit:** el censo da por desvío a
`documentacion_tecnica_v1.md`, un nombre que la norma admite.

| criterio | caso plantado | dispara | no dispara en falso |
|---|---|---|---|
| Fichas de lectura | huella, lectura a medias, campo pendiente y destino cambiados (`plantar`) | si | si |
| Documento técnico | sección quitada y vacía; etapa, diagrama, script, campos de una ficha, decisión, campo no registrado, índice, unidad sin cita, cita falsa a una entrada, a un archivo y a una función, raya, atribución, línea de cita, introducción larga y número de línea (`plantar`) | si | si |
| Guía | sección quitada y vacía; aprobación, momento, ficha del dato, apartado, decisión, marca quitada y repetida, archivo, juicio, término, diagrama y grado (`plantar`) | si | si |
| Respaldo de la guía | fila quitada, clase y fuente cambiadas (`plantar`) | si | si |
| Control positivo (`plantados: 40, disparan 40`) | una lista numerada en otra sección dejaba un caso sin disparar (revisor de la ronda 2) | si | si |
| Rutas citadas | una ruta inexistente agregada al técnico (revisor de la ronda 2); gemelo, salidas que git no guarda | si | si |
| Revisores de T5 | una cifra alterada en los lotes que tienen una apta (se mide en la corrida) | no medido | no medido |
| H2, partida | un archivo ajeno, un documento previo, staging y otra rama (forma de G1) | si | si |
| H3 y 🔒8, insumos | plantillas del sistema distintas en el clon | si | si |
| 🔒1 | el archivo de excepciones con una fila de otro texto; gemelo, las dos filas exactas | si | si |
| 🔒3 | el nombre completo del titular de los derechos y el hash del directorio con datos personales; gemelo, el expediente | si | si |
| 🔒4 | las calibraciones de la propia pieza (`6 de 6`) | si | si |
| Ficha del log | ficha sin los datos del anexo | si | si |
