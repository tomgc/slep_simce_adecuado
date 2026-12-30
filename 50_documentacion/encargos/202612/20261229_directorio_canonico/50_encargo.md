# Encargo autónomo dirigido por meta: el directorio oficial se lee del espacio común de datos

> Los pasos 30 y 31 dejan de leer `directorio_oficial_ee.csv`, que trae un dato
> personal, y leen el parquet de `_canonico`, que no lo trae. Ninguna cifra cambia.

## 0. Contrato

- **Meta:** que el pipeline lea el directorio oficial 2025 de `_canonico` y no del csv local, que las ocho salidas del build queden iguales a las de antes, que la documentación lo diga y que el cambio quede publicado en `main`
- **EXPEDIENTE:** `50_documentacion/encargos/202612/20261229_directorio_canonico`; ORIGEN: ninguno
- **MARCO:** `encargos_autonomos/marco_encargo.md` del kit (`"$HERRAMIENTAS_DEV_PATH/encargos_autonomos/marco_encargo.md"`), md5 `9642af2152bd7b9fe780b842b868a548`
- **ENTORNO:** la consola en la máquina con Windows del titular, con el bash de Git para Windows, en la raíz de `slep_simce_adecuado`. Con red solo para `git fetch`, `pull` y `push`. Nadie está mirando
- **EJECUCIÓN:** celda C-INS; modelo `claude-opus-5-6`; esfuerzo `high`; orquestación secuencial; subagentes 0
- **ESTIMACIÓN:** 13 min (rango 11.5 a 18.5; celda C-INS con `claude-opus-5-5`, modelo anterior de la celda, n = 35 encargos)
- **AUDITORÍA DE REDACCIÓN:** nivel 3 (puntaje 5: C2, C4 y C8); anexo al final
- **PUSH:** autorizado: a `main` de `slep_simce_adecuado`, normal, con la FASE R en APROBADO o APROBADO CON ADVERTENCIAS
- **Grafo:** T1 → T2

`<EXP>` es el expediente y `<P>`, `bash 50_documentacion/encargos/202612/20261229_directorio_canonico/anexos/50_pasos.sh`,
que se corre desde la raíz del repositorio. Hace los pasos mecánicos, imprime una
línea final que es la que se compara y deja el detalle en su carpeta de trabajo.
En esta máquina `Rscript` recibe mal las comillas dobles y las redirecciones
(fuente: PK-68, en `50_documentacion/encargos/202612/20261229_pk39_siguientes_bases/50_encargo.md`
del kit): los comandos de `medir.R` son siempre `<P> <paso>`, con `| tail -1` donde se
dice, y nada más. En las tablas, `\|` es `|`: la barra invertida no se copia. Las mediciones
van una después de otra, no a la vez. `baterias` va en segundo plano, con `--timeout=900`;
`construir`, en primer plano, con `--timeout=580` y el límite de la herramienta en 600000
milisegundos.

**INSUMOS.** `<EXP>/50_encargo.md`; los nueve anexos de `<EXP>/anexos/`, con su md5
en `50_md5_anexos.txt`; el csv local; `_canonico`, solo lectura y solo a través de
las sondas y del pipeline; y, del kit, solo lectura, `compartido/datos/10_leer_canonico.R`
y los scripts de `encargos_autonomos/` que nombra el marco.

**ALCANCE.**

- FASE 0 y FASE L: `<EXP>/` y `50_documentacion/encargos/50_indice_encargos.md`.
- T1: las cuatro rutas de `<EXP>/anexos/50_T1_blobs.txt` (`10_utils/10_configuracion.R`, `10_utils/10_leer_canonico.R`, a crear, y los pasos 30 y 31), y lo que el build escribe en `40_salidas/`, que Git ignora.
- T2: las nueve rutas de `<EXP>/anexos/50_T2_blobs.txt` (la decisión D39-1, a crear, y ocho documentos).
- Nada fuera del repositorio, salvo la carpeta temporal de `<P>`.

**PRUEBAS.** `<P> construir`, esperado `BUILD: rc 0`; `<P> comparar | tail -1`,
esperado `SALIDAS: 8 DE 8 IGUALES`; y `<P> baterias | tail -1`, esperado
`BATERIAS: motor 16 DE 16, vista 36 DE 36`.

**Condiciones de detención.** Solo estas congelan algo:

1. `<P> directorio` da celdas distintas, filas de menos o de más, o columnas reservadas → se congelan T1 y T2. Razón: el parquet no sería el mismo directorio, y se publicarían cifras de otra fuente. Con 0 distintas y un md5 que no calza no se congela nada: es una duda, porque el espacio común pudo rehacer el parquet, y el md5 del manifiesto queda por corregir.
2. `_canonico` no se puede leer en esta máquina (`DIRECTORIO: sin resultado`) → se congelan T1 y T2. Razón: el código nuevo dejaría al pipeline sin correr aquí. Queda como duda con el mensaje, sin rutas personales.
3. `<P> comparar` da menos de 8 iguales y sigue así después de tres intentos → se congela T1 antes de su commit, y T2. Razón: cambiaría una cifra publicada. Se vuelve atrás con `<P> deshacer T1`, esperado `DESHECHO: T1`, y se publica solo el log.

Cualquier estado, conteo o resultado no enumerado aquí se resuelve con la escala de
decisión del marco, se anota y se sigue.

**Autorizaciones,** que el titular da al lanzar este encargo: el push de la línea
`PUSH:`; y, solo con la detención 3 ya medida, `<P> deshacer T1`, que retira el parche de
T1 y nada más (se niega si hay otra cosa en staging). Nada más de esta clase. En particular, no: borrar ni mover
`directorio_oficial_ee.csv` (lo borra el titular después); copiar nada a `docs/`;
escribir en `_canonico` ni en el kit; instalar paquetes ni cambiar `renv.lock`.

## 1. Estado de partida

- `main` está en `61e0573`, con el árbol limpio salvo este expediente (fuente: `git status` y `git rev-parse` por el puente, 2026-12-29); si avanzó, las trece rutas de las tareas no cambiaron (hipótesis, se mide en FASE 0: H1).
- El csv local tiene md5 `80be2b37bf1879dd47875422641bd297`, 16.768 filas y ninguna comilla (fuente: `md5sum` y conteo por el puente, 2026-12-29). El catálogo del kit declara ese mismo md5 para el original del directorio 2025, y `085b4915f3aa4de461ff8c430d81a6f2` para su parquet, sin `mrun` ni `rut_sostenedor` (fuente: `compartido/datos/catalogo_canonico.csv`).
- El parquet dice lo mismo que el csv en las 11 columnas que usa el proyecto (hipótesis, se mide en FASE 0: H3).
- Esta máquina declara `WORKSPACE_DATA_ROOT` o `CANONICO_DATA_ROOT`, y `arrow` abre una ruta con tildes (hipótesis, se mide en FASE 0: H3, que lee igual que el código nuevo).
- Solo los pasos 30 y 31 leen el csv (fuente: `git grep` sobre `00_build.R`, `10_utils/` y `30_procesamiento/`, 2026-12-29).
- El cambio completo corrió en Linux, en una copia del repositorio en `61e0573` sin el csv, con un directorio inventado de 11.745 filas: las ocho salidas quedaron iguales byte a byte a las del código actual (fuente: `md5sum` de las dos corridas en la sesión redactora, 2026-12-29).
- Un nombre de establecimiento trae un espacio al comienzo, y hoy sale así en el motor; el código nuevo lo deja igual, a propósito (fuente: `docs/index.html` y la simulación).
- El motor pasó 16 de 16 y la vista 36 de 36 en la última corrida (fuente: `50_documentacion/encargos/202612/20261218_avances_y_alertas/50_log.md`).

## 2. Decisiones del titular e instrucciones que rigen

| decisión o instrucción | dónde se aplica |
|---|---|
| Leer el directorio de `_canonico`, en un encargo propio antes de la ordenación (2026-12-29, opción a) | la meta; D39-1 |
| El titular borra el csv después (2026-12-29) | autorizaciones; 🔒 4; pendiente de T1 |
| D21-1: el directorio crudo no se versiona, porque trae el MRUN; D39-1 la completa | 🔒 3 y 4; la decisión D39-1 |
| Q-90 y Q-95: `.Renviron.example` sin raíz de datos. D39-1 las modifica, porque ahora hay una carpeta externa que declarar, y se le informa al titular en la entrega | T2, `.Renviron.example` |
| Q-98: el paso 30 valida las columnas del directorio, también `COD_DEPE` | T1: `all_of()` detiene la lectura si falta una |
| D36-2: el proyecto sigue con el directorio 2025 hasta el Simce 2026 | `ANIO_DIRECTORIO` en el parche de T1 |
| D37-1 y D37-5: el año de traspaso sale del directorio de SLEP, que no cambia | fuera de los parches; 🔒 1 |
| D38-4: los textos de la suite los toma el encargo G3 de documentación | la suite queda fuera |
| El proyecto no corrige el kit: la fila de `manifiesto.md` del kit va aparte | pendiente de T1 |
| R siempre con rutas relativas; ningún texto con «peor situación»; todo porcentaje con su signo | los parches, ya revisados |
| Ningún dato personal en el log, en los anexos ni en la pantalla | las sondas, que solo cuentan; 🔒 3 |

**Queda fuera, con su razón.** Borrar el csv (lo hace el titular). La regla del csv en
`.gitignore` y el resto del bloque 6 (los toma E2, la ordenación). La suite HTML y
`documentar.R` (G3). La fila del lector en el manifiesto del kit (otro repositorio).
El paso al directorio 2026 (D36-2). El estado del
hallazgo A20261119_154943-03 en el buzón, que lleva el hash de T1 (la sesión redactora, al evaluar). El espacio inicial de un nombre (cambiaría la salida).

## 3. Candados

| 🔒 | qué protege y por qué | comando | esperado | control |
|---|---|---|---|---|
| 1 | Lo publicado, los insumos, las salidas versionadas, `renv.lock` y `.gitignore` no cambian: este encargo no publica cifras ni ordena | `<P> candado 1` | `CANDADO 1: 0 rutas cambiadas` | el mismo `git diff` sobre `10_utils` da rutas después de T1 |
| 2 | Las ocho salidas son las de antes: ninguna cifra cambia | `<P> candado 2` | `CANDADO 2: 8 DE 8 IGUALES` | `<P> comparar --plantar \| tail -1` da `SALIDAS: 7 DE 8 IGUALES` |
| 3 | El código no lee el identificador ni el RUT del sostenedor (Ley 21.719) | `<P> candado 3` | `CANDADO 3: 0 lecturas del dato personal, control si` | el control va en la misma línea |
| 4 | El csv local sigue intacto y sin versionar: lo borra el titular | `<P> candado 4` | `CANDADO 4: csv intacto, 0 versionados` | el mismo candado compara con un md5 fijo: en la simulación, con otro csv, dio `csv distinto` |

Si otra sesión cambió una ruta del 🔒 1, es PASA con el commit ajeno como evidencia.

## 4. FASE 0: premisas

Según el marco. Antes de crear el log, `<P> iniciar` (imprime `CREADA` o `RETOMADA`).
Después del commit `docs(encargo): directorio_canonico`, que lleva `50_encargo.md` y
los nueve anexos:

| id | medición | esperado | si no se cumple |
|---|---|---|---|
| H1 | `<P> premisas \| tail -1` | `PREMISAS: 5 DE 5` | Vale solo aquí: después de T1 ya no calza, y la FASE R no la repite. `<P> premisas` dice cuál falló. Si el kit cambió el lector, se anota como duda y se sigue con el del parche. Si otra sesión tocó una ruta de las tareas y el parche ya no calza, `git apply --3way` y se compara con cuidado el resultado |
| H2 | `<P> entorno \| tail -1` | `comparadas: 8 \| difieren: 0` | duda, y se sigue. La versión mínima de la consola para el modelo es 2.1.354 |
| H3 | `<P> directorio` | `DIRECTORIO: 16768 filas \| 11 columnas \| 0 distintas \| 0 reservadas \| md5 2 de 2` | detención 1 o 2 |
| H4 | `<P> directorio --plantar` | `DIRECTORIO: 16768 filas \| 11 columnas \| 1 distintas \| 0 reservadas \| md5 2 de 2` | la sonda no sirve: se corrige en una copia temporal y se anota |
| H5 | `<P> construir` | `BUILD: rc 0` | si el código actual no corre, se diagnostica antes de tocar nada |
| H6 | `<P> guardar` | `GUARDADAS: 8` | se repite después de `construir` |
| H7 | `<P> baterias \| tail -1` | `BATERIAS: motor 16 DE 16, vista 36 DE 36` | la falla es anterior al cambio: se anota como duda, y en T1 se espera el mismo resultado que aquí |

Las salidas de antes se generan aquí, el mismo día y en la misma máquina: así el
contraste mide solo el cambio.

## 5. Tareas

### T1. El código lee `_canonico`

Subagentes: 0.

1. Con H7 terminada, `<P> aplicar T1`, esperado `APLICADO: T1, 4 archivos`; `<P> blobs T1`, esperado `BLOBS: 4 DE 4`.
2. Lee el diff completo. Lo nuevo: `leer_directorio()` y `ANIO_DIRECTORIO` en `10_configuracion.R`; `10_leer_canonico.R`, copia idéntica de la del kit; y los pasos 30 y 31, con las columnas en minúsculas y como texto. El paso 30 se detiene si el año no calza.
3. PRUEBAS, las tres. Después, `<P> comparar --plantar | tail -1`, esperado `SALIDAS: 7 DE 8 IGUALES`.
4. `<P> referencias`, esperado `REFERENCIAS: 0`, y `<P> referencias --plantar`, esperado `REFERENCIAS: 3`.
5. Commit, con las cuatro rutas de `50_T1_blobs.txt`: `feat(directorio): lee el directorio oficial del espacio comun de datos (D39-1)`.
6. Anota dos pendientes, sin comillas dobles: que el titular borre el csv local, en PowerShell, con `Remove-Item -LiteralPath C:\GitHub\slep_simce_adecuado\20_insumos\auxiliares\directorio_oficial_ee.csv`; y que una sesión del kit agregue este proyecto a la tabla de `compartido/datos/manifiesto.md`, con destino `10_utils/10_leer_canonico.R`.

Término: las tres PRUEBAS, `REFERENCIAS: 0` y el commit con cuatro rutas.

### T2. La documentación lo dice

Subagentes: 0.

1. `<P> aplicar T2`, esperado `APLICADO: T2, 9 archivos`; `<P> blobs T2`, esperado `BLOBS: 9 DE 9`.
2. Lee el diff y contrástalo con el código de T1: nombres de funciones, de constantes y de variables de entorno, y el año.
3. Commit, con las nueve rutas de `50_T2_blobs.txt`: `docs(directorio): decision D39-1 y documentos al dia`.

Término: `BLOBS: 9 DE 9` y el commit con nueve rutas. No cambia código: no repite el build.

## 6. FASE R y FASE L

Según el marco, con la revisión completa. En el paso 2, vuelve a obtener por otro
camino al menos estas dos afirmaciones: que las cifras no cambian (con código propio
en R, lee los seis intermedios guardados y los nuevos y compáralos por contenido y no
por md5), y que nada lee el csv (con código propio, busca en `10_utils/` y
`30_procesamiento/` las llamadas que leen de `20_insumos/auxiliares/` y lista los
nombres de archivo). El caso malo del paso 8 es `<P> comparar --plantar`. El ensayo
del push del paso 9 se mide con `<P> ensayo_push | tail -1`, esperado `PUSH: rc 0`, en vez del
comando del marco, que lleva redirecciones. El código
propio va en la carpeta temporal y se corre con `Rscript <archivo>`, sin
`--no-init-file`, porque los paquetes están en `renv`.

## Anexo de auditoría de redacción

- Nivel: 3 (puntaje 5: C2, C4, C8)
- Rondas: 1 de 3 (un revisor independiente, con los papeles de conformidad, técnico y simulación)
- Capa 1: resumen | premisas 0 | cifras 0 | bloques 0 | bash 0 | secretos 0 | modelo 0 | no_reejecutables 0; --simular código 0; --anexo código 0; corrió sobre la versión que se entrega
- Decisiones de la sesión entregadas a los revisores: las de la sección 2; el revisor sumó D21-1, Q-90, Q-95 y Q-98
- Ronda 1: BLOQUEA 0, CORREGIR 9, MENOR 12
- Abiertos: BLOQUEA 0, CORREGIR 0, MENOR 0
- MENOR abiertos: ninguno
- Puntos de elección resueltos (niveles 2 y 3): 10
- Límite declarado: la simulación corrió en Linux con R 4.3 y un directorio inventado de 11.745 filas, con el que fallan una prueba del motor y cuatro de la vista también con el código actual. Windows, `_canonico` real, las rutas con tildes y las baterías con los datos reales se miden en FASE 0 (H2, H3 y H7)
- Condición de la sesión: completa

| criterio | caso plantado | dispara | no dispara en falso |
|---|---|---|---|
| `directorio` | una celda cambiada en memoria | `1 distintas` | `0 distintas` |
| `comparar` | un byte más en un intermedio | `7 DE 8 IGUALES` | `8 DE 8 IGUALES` |
| `comparar`, sin una salida | se retiró un intermedio | `SALIDAS: sin resultado` | igual |
| `directorio`, sin la variable de entorno | se quitó `WORKSPACE_DATA_ROOT` | `DIRECTORIO: sin resultado` | igual |
| `referencias` | se busca una función que sí está | `REFERENCIAS: 3` | `REFERENCIAS: 0` |
| `blobs` | un archivo de T1 editado después de aplicar | `BLOBS: 3 DE 4` | `BLOBS: 4 DE 4` |
| `deshacer T1` | el mismo archivo editado | `DESHECHO: no` | `DESHECHO: T1`, con el árbol limpio |
| candado 1 | un archivo nuevo en `docs/` | `1 rutas cambiadas` | `0 rutas cambiadas` |
| año del directorio | `ANIO_DATOS_VIGENTE` en 2026 | el paso 30 se detiene | el build termina con código 0 |
