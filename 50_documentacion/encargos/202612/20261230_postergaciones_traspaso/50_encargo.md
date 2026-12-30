# Encargo autónomo dirigido por meta: comunas que postergaron su traspaso y catálogo de SLEP hasta 2027

> Cinco comunas que la planilla trae con traspaso en 2027 lo postergaron. El motor
> y la vista las sacan de sus Servicios Locales con un archivo común a los tres
> productos hermanos, y el catálogo llega hasta el año en curso, 2027. Son D-C2 y D-C3
> del tablero de los tres productos. Queda listo y sin publicar.

## 0. Contrato

- **Meta:** que el motor y la vista de trayectorias apliquen el archivo común de postergaciones, que el catálogo llegue hasta `ANIO_EN_CURSO` en 2027, las dos cosas con su prueba, que `sleps_chile.parquet` dé `2992 07719a36f9949145de8631d4b5ddd2dd`, que no cambie nada fuera de los cuatro SLEP previstos y que todo quede en commits locales de `main`, sin publicar
- **EXPEDIENTE:** `50_documentacion/encargos/202612/20261230_postergaciones_traspaso`; ORIGEN: ninguno
- **MARCO:** `encargos_autonomos/marco_encargo.md` del kit (`"$HERRAMIENTAS_DEV_PATH/encargos_autonomos/marco_encargo.md"`), md5 `9642af2152bd7b9fe780b842b868a548`
- **ENTORNO:** la consola en la máquina con Windows del titular, con el bash de Git para Windows, en la raíz de `slep_simce_adecuado`; `slep_categoria_desempeno` y `slep_idps` son carpetas hermanas (`..`). Con red solo para `git fetch` y `git pull`. Nadie está mirando
- **EJECUCIÓN:** celda C-INS; modelo `claude-opus-5-6`; esfuerzo `high`; orquestación secuencial; subagentes 0
- **ESTIMACIÓN:** 13 min (rango 11.5 a 18.5; celda C-INS con `claude-opus-5-5`, modelo anterior de la celda, n = 35 encargos)
- **AUDITORÍA DE REDACCIÓN:** nivel 2 (puntaje 3: C1 y C8); anexo al final
- **PUSH:** no: el titular pidió no publicar; los tres productos se publican juntos, con su revisión (D-C4, 2026-12-30)
- **Grafo:** T1 → T2; T3 no depende de ninguna

`<EXP>` es el expediente y `<P>`, `bash 50_documentacion/encargos/202612/20261230_postergaciones_traspaso/anexos/50_pasos.sh`,
que se corre desde la raíz del repositorio. Hace los pasos mecánicos, imprime una
línea final que es la que se compara y deja el detalle en su carpeta de trabajo.
En esta máquina `Rscript` recibe mal las comillas dobles y las redirecciones
(fuente: PK-68, en `50_documentacion/encargos/202612/20261229_pk39_siguientes_bases/50_encargo.md`
del kit): los comandos de `medir.R` son `<P> <paso>`, con `| tail -1` donde se
dice. Los que no son un paso (`git status`, `git diff`) van sin comillas dobles, sin
redirecciones y sin acento circunflejo, y el código propio de la FASE R, en un archivo de la
carpeta de trabajo: `. ${TMPDIR:-/tmp}/postergaciones.env; Rscript $T/<archivo>.R | tail -1`.
Lo mismo vale para el `--texto` de `log_encargo.R`. En las tablas, `\|` es `|`: la barra
invertida no se copia. Las mediciones van una después de otra. `baterias` y `motor_de_antes`
van en segundo plano, con `--timeout=900`; mientras corren solo se lee: no se edita ningún
archivo ni se adelanta otra tarea. `construir` va con `--timeout=580` y el límite de la
herramienta en 600000 milisegundos.

**INSUMOS.** `<EXP>/50_encargo.md`; los once anexos de `<EXP>/anexos/` (`50_md5_anexos.txt` trae
el md5 de los otros diez); el archivo común en las carpetas hermanas, solo para leer su md5; lo que
lee el build, `_canonico` incluido, solo a través del pipeline; y, del kit, solo lectura,
los scripts de `encargos_autonomos/` que nombra el marco.

**ALCANCE.**

- FASE 0 y FASE L: `<EXP>/`, `50_documentacion/encargos/50_indice_encargos.md` y lo que el build escribe en `40_salidas/`, que Git ignora.
- T1: las nueve rutas de `<EXP>/anexos/50_T1_blobs.txt` y las mismas de `40_salidas/`.
- T2: las siete rutas de `<EXP>/anexos/50_T2_blobs.txt`.
- T3: las dos rutas de `<EXP>/anexos/50_T3_blobs.txt`.
- Nada fuera del repositorio, salvo la carpeta temporal de `<P>`. Los repositorios hermanos no se tocan.

**PRUEBAS.** `<P> construir`, esperado `BUILD: rc 0`; `<P> casos`, esperado
`CASOS: 9, rc 0`; `<P> huella`, esperado
`HUELLA: 2992 07719a36f9949145de8631d4b5ddd2dd | 45 SLEP, 211 comunas | 2027: 9 SLEP, 43 comunas, 655 establecimientos`;
y `<P> baterias | tail -1`, esperado `BATERIAS: motor 17 DE 17, vista 36 DE 36`.

**Condiciones de detención.** Solo estas congelan algo:

1. Después de T1, `<P> huella` no da lo esperado, o `<P> cambios` muestra un cambio fuera de lo previsto, y sigue así después de tres intentos → se congela T1 antes de su commit, y T2. Razón: quedaría en la historia un catálogo que no es el común, y otra sesión lo publicaría. Se vuelve atrás con `<P> deshacer T1`, esperado `DESHECHO: T1`, y después `<P> construir`, para que `40_salidas/` vuelva a ser lo de antes, y `<P> huella`, que debe dar lo de H4. Con T1 deshecha, T3 se hace igual.

Cualquier estado, conteo o resultado no enumerado aquí se resuelve con la escala de
decisión del marco, se anota y se sigue.

**Autorizaciones,** que el titular da al lanzar este encargo: solo con la detención 1 ya
medida, `<P> deshacer T1`, que vuelve a `HEAD` las nueve rutas de T1, también con lo que se
les haya editado encima, guarda antes ese intento en la carpeta de trabajo y se niega si
hay cambios en otra ruta. Nada más de esta clase. En particular, no: publicar, ni con `git push` ni
copiando nada a `docs/`; modificar la planilla ni el archivo común; escribir en los
repositorios hermanos, en `_canonico` ni en el kit; borrar `directorio_oficial_ee.csv`;
instalar paquetes ni cambiar `renv.lock`.

## 1. Estado de partida

- `main` está en `3263107`, publicado y con el árbol limpio salvo este expediente (fuente: `git log`, `git status` y `git rev-list` por el puente, 2026-12-30); si avanzó, las dieciocho rutas de las tareas no cambiaron (hipótesis, se mide en FASE 0: H1).
- El archivo común tiene md5 `51d5af3c958762831a74cd84c10af6bc` y es el mismo en `slep_categoria_desempeno` y en `slep_idps` (fuente: `md5sum` en las dos carpetas por el puente, 2026-12-30; se repite en FASE 0: H1).
- Hoy `sleps_chile.parquet` da `3057 d7aeb820bbdb5eec0f8218e8d99e09eb`, con 48 comunas y 720 establecimientos de 2027 (fuente: el código del titular sobre una copia del archivo de esta máquina, 2026-12-30; se repite en FASE 0: H4).
- La planilla se lee en tres lugares: el paso 30, `36_funciones_trayectorias.R` y `36_verificar_trayectorias.R` (fuente: `git grep` del nombre del archivo en `30_procesamiento/`, 2026-12-30).
- El cambio completo corrió en Linux con los intermedios reales de esta máquina: la huella dio lo esperado, el motor pasó 17 de 17 y la vista 36 de 36 (fuente: simulación de la sesión redactora, 2026-12-30).
- D-C3 no cambia ningún resultado una vez aplicada D-C2: cambiar solo la constante, o solo el límite, da otra huella y M17 falla (fuente: las tres combinaciones corridas en la simulación, 2026-12-30). El paso 30 avisa, el 30 y el 31 de diciembre de 2026, que el año del sistema es otro: es lo previsto.
- La vista no lleva fecha, y la que se genera en Linux es idéntica a la de esta máquina: antes del cambio, md5 `da46d8aed288b76ccea9a9a89f48dbfd`, el publicado; después, `f64b958fc18dcdf0c59e7d62aad1b85e` (fuente: `md5sum` en los dos lados, 2026-12-30).
- Solo cambian Antofagasta (201), Valle Cachapoal (602), La Quebrada (1308) y Talagante (1316): 65 filas menos en el catálogo, los bloques `alertas` y `sleps` del motor, y ningún resultado de un establecimiento (fuente: comparación del JSON de los dos motores en la simulación).

## 2. Decisiones del titular e instrucciones que rigen

| decisión o instrucción | dónde se aplica |
|---|---|
| Las cinco comunas llevan `2035-1`, y los tres productos usan el mismo archivo, sin cambiarlo (2026-12-29) | T1; 🔒 2 |
| La planilla de la Dirección de Educación Pública no se toca | 🔒 2 |
| D-C3 (D39-3 en este repositorio): `ANIO_EN_CURSO` en 2027 y catálogo hasta el año en curso, no hasta el siguiente; los dos cambios en el mismo commit (2026-12-30) | T1, un solo commit; prueba M17 |
| Si la planilla deja de traer el valor anotado, el paso se detiene y nombra la comuna | `aplicar_postergaciones()`; casos P2 y P3 |
| La corrección va en los tres lugares que leen la planilla | T1: el paso 30 y `leer_olas_directorio()` usan la función; la batería de la vista corrige por cuenta propia, para no heredar un error |
| Ninguno de los tres se publica hasta que los tres den `2992 07719a36f9949145de8631d4b5ddd2dd` | `PUSH: no`; 🔒 1; prueba M17 |
| «Prepara en un solo encargo lo que falta en este producto: D-C2 y D-C3. No publiques» (2026-12-30) | la meta |
| D37-2: el catálogo llegaba al año siguiente al año en curso | la reemplaza D39-3 |
| D37-1, D37-5 y D37-6: el año sale de `agno_mes_traspaso_educ`; las postergadas sin fecha no forman ola y la vista las nombra aparte | sin cambios de regla; cambian sus cifras |
| D38-5: la corrección iba al espacio común de datos | D39-2 la resuelve con una copia por producto mientras no exista ahí |
| D38-4: los textos de la suite los toma el encargo G3 de documentación | la suite queda fuera |
| Acortar los comandos lentos (2026-12-30) | `<P> baterias` corre las dos a la vez |
| D39-1: el directorio de establecimientos sale de `_canonico`, año 2025, y el csv local lo borra el titular | sin cambios; el encargo no lo borra ni depende de que esté |
| Ningún archivo versionado nombra a la herramienta de IA | los parches; los ganchos lo revisan en cada commit |
| R siempre con rutas relativas; todo porcentaje con su signo; sin raya larga | los parches, ya revisados |

**Queda fuera, con su razón.** Publicar (lo decide el titular con los tres productos). Los
SLEP de julio de 2027 con el directorio 2027 (pendiente 8 del traspaso v38: no afecta con el
directorio 2025). La guía de uso, que nombra las cifras 720, 1.309 y 7 y el límite «hasta el año siguiente» (la reescribe G3). La
suite HTML (G3). `50_triaje_auditorias.md`, que dice «16 pruebas»: es la foto de una fecha.

## 3. Candados

| 🔒 | qué protege y por qué | comando | esperado | control |
|---|---|---|---|---|
| 1 | Nada se publica: ni `docs/`, ni las salidas versionadas, ni un commit en el remoto | `<P> candado 1` | `CANDADO 1: 0 rutas cambiadas, commits publicados 0` | en la simulación, un archivo nuevo en `docs/` da `1 rutas cambiadas` |
| 2 | La planilla y el archivo común quedan byte a byte como llegaron | `<P> candado 2` | `CANDADO 2: planilla intacta, archivo comun intacto` | en la simulación, un byte de más en el archivo común da `distinto` |
| 3 | Solo cambia el catálogo de SLEP y lo que sale de él; ningún resultado de un establecimiento | `<P> candado 3` | `CANDADO 3: sleps_chile; alertas,sleps; resto igual si` | `<P> cambios --plantar` suma el bloque `datos` |

Si otra sesión publicó un commit suyo en este repositorio, el 🔒 1 es PASA con ese commit
como evidencia, siempre que ninguno sea de este encargo.

## 4. FASE 0: premisas

Según el marco. Antes de crear el log, `<P> iniciar` (imprime `CREADA` o `RETOMADA`).
Después del commit `docs(encargo): postergaciones_traspaso`, que lleva `50_encargo.md` y los
once anexos:

| id | medición | esperado | si no se cumple |
|---|---|---|---|
| H0 | `git status --porcelain --untracked-files=all \| grep -v 50_log.md` | vacío | lo ajeno no se toca; si es una ruta de las tareas, se anota y se trata como en H1 |
| H1 | `<P> premisas \| tail -1` | `PREMISAS: 5 DE 5` | Vale solo aquí. `<P> premisas` dice cuál falló. Si falta el archivo común en un hermano, se anota como duda y se sigue: el parche trae el suyo. Si otra sesión tocó una ruta de las tareas y el parche no calza, `git apply --3way` y se lee el resultado con cuidado |
| H2 | `<P> entorno \| tail -1` | `comparadas: 8 \| difieren: 0` | duda, y se sigue. La versión mínima de la consola para el modelo es 2.1.354 |
| H3 | `<P> construir` | `BUILD: rc 0` | si el código actual no corre, se diagnostica antes de tocar nada |
| H4 | `<P> huella` | `HUELLA: 3057 d7aeb820bbdb5eec0f8218e8d99e09eb \| 45 SLEP, 216 comunas \| 2027: 9 SLEP, 48 comunas, 720 establecimientos` | duda: el punto de partida no es el que se midió |
| H5 | `<P> vista` | `VISTA: da46d8aed288b76ccea9a9a89f48dbfd` | duda, y en T1 se compara solo con las baterías |
| H6 | `<P> guardar` | `GUARDADAS: 8` | dice qué salida falta: se repite `construir` y después este paso |

Las baterías no se corren aquí: el encargo anterior las dejó en 16 de 16 y 36 de 36 sobre
este mismo código (fuente: `50_documentacion/encargos/202612/20261229_directorio_canonico/50_log.md`, FASE T1).

## 5. Tareas

### T1. El motor y la vista aplican el archivo común

Subagentes: 0.

1. `<P> aplicar T1`, esperado `APLICADO: T1, 9 archivos`; `<P> blobs T1`, esperado `BLOBS: 9 DE 9`.
2. Lee el diff completo. Lo nuevo: `10_utils/10_postergaciones.R`; una llamada en el paso 30 y otra en `leer_olas_directorio()`; en el mismo paso 30, `ANIO_EN_CURSO` en 2027 y el límite del catálogo en ese año; la corrección propia de la batería de la vista, con sus valores esperados; la prueba M17 de la batería del motor; un comentario en el generador de la vista; y el archivo común, con su línea en `.gitignore` y su fila en los datos autorizados.
3. PRUEBAS, las cuatro. Después, `<P> vista`, esperado `VISTA: f64b958fc18dcdf0c59e7d62aad1b85e`.
4. `<P> cambios | tail -1`, esperado `CAMBIOS: intermedios sleps_chile | motor alertas,sleps | resto igual si | SLEP 1308,1316,201,602 | comunas 13120,13605,2102,2103,6115 | filas -65 +0`. Y `<P> cambios --plantar | tail -1`, esperado lo mismo con `motor alertas,datos,sleps`.
5. `<P> motor_de_antes`, esperado `MOTOR DE ANTES: fallan M17`: la prueba nueva ve el error que este encargo corrige.
6. Commit, con las nueve rutas de `50_T1_blobs.txt`: `feat(slep): cinco comunas que postergaron su traspaso salen de sus SLEP y el catalogo llega hasta 2027 (D39-2 y D39-3)`.

Término: las cuatro PRUEBAS, los cambios previstos y el commit con nueve rutas.

### T2. La documentación lo dice

Subagentes: 0.

1. `<P> aplicar T2`, esperado `APLICADO: T2, 7 archivos`; `<P> blobs T2`, esperado `BLOBS: 7 DE 7`.
2. Lee el diff y contrástalo con el código de T1 y con lo que midieron `huella` y `cambios`.
3. Commit, con las siete rutas de `50_T2_blobs.txt`: `docs(slep): decisiones D39-2 y D39-3 y documentos al dia`.

Término: `BLOBS: 7 DE 7` y el commit con siete rutas. No cambia código: no repite el build.

### T3. La evaluación del encargo anterior

Subagentes: 0.

1. `<P> aplicar T3`, esperado `APLICADO: T3, 2 archivos`; `<P> blobs T3`, esperado `BLOBS: 2 DE 2`.
2. Commit, con las dos rutas de `50_T3_blobs.txt`: `docs(evaluacion): directorio_canonico`.

Término: el commit con dos rutas.

## 6. FASE R y FASE L

Según el marco, con la revisión completa. En el paso 2, vuelve a obtener por otro camino al
menos estas dos afirmaciones, con código propio en R: que el catálogo nuevo es el de antes
menos los establecimientos de las cinco comunas (sin usar la sonda), y que en el motor esos
establecimientos siguen con la misma comuna, la misma dependencia y los mismos resultados. El
caso malo del paso 8 es `<P> motor_de_antes`, ya medido en T1. El código propio va en la
carpeta de trabajo, en la forma de la sección 0, sin `--no-init-file`, porque los paquetes
están en `renv`. El paso 9 no se hace: este encargo no publica. En la FASE L anota
como pendiente del titular que decida la publicación de los tres productos.

## Anexo de auditoría de redacción

- Nivel: 2 (puntaje 3: C1 y C8)
- Rondas: 2 de 3 (el mismo revisor independiente en las dos, con los papeles de conformidad, técnico y simulación; la segunda, acotada a D-C3, que entró después de la primera, y a las correcciones)
- Capa 1: resumen | premisas 0 | cifras 0 | bloques 0 | bash 0 | secretos 0 | modelo 0 | no_reejecutables 0; --simular código 0; --anexo código 0; corrió sobre la versión que se entrega
- Decisiones de la sesión entregadas a los revisores: las de la sección 2
- Ronda 1: BLOQUEA 0, CORREGIR 7, MENOR 8
- Ronda 2: BLOQUEA 0, CORREGIR 1, MENOR 2
- Abiertos: BLOQUEA 0, CORREGIR 0, MENOR 0
- MENOR abiertos: ninguno; el del triaje de auditorías quedó excluido, con su razón, en la sección 2
- Puntos de elección resueltos (niveles 2 y 3): 6
- Límite declarado: la simulación corrió en Linux con R 4.3, los intermedios reales y un directorio inventado que da la misma huella. No corrieron los pasos 31 y 32, que los parches no tocan. Windows, `_canonico` real y el build completo se miden en FASE 0 (H2 a H5) y en T1. Después de la ronda 2 cambiaron dos comentarios de código y una celda de la documentación: las baterías no se repitieron, y las repite T1
- Condición de la sesión: completa

| criterio | caso plantado | dispara | no dispara en falso |
|---|---|---|---|
| M17, comunas postergadas | el motor de antes del cambio | falla, 3.057 líneas | pasa, 2.992 |
| M17, D-C3 | solo el límite nuevo, con la constante en 2026 | falla, 2.337 líneas | pasa, 2.992 |
| M17, D-C3 | solo la constante en 2027, con el límite viejo | falla, 3.878 líneas y último año 2028 | pasa, último año 2027 |
| M17, municipales por comuna | el motor sin los establecimientos de Sierra Gorda | falla, 1 comuna sin ninguno | pasa, 0 |
| batería de la vista | la corrección anulada en `aplicar_postergaciones()` | 28 de 36 | 36 de 36 |
| `cambios` | un resultado cambiado en memoria | aparece el bloque `datos` | `alertas,sleps` |
| `guardar` | una salida ausente | `GUARDADAS: 0, falta …` | `GUARDADAS: 8` |
| `blobs` | un archivo de T1 editado | `BLOBS: 8 DE 9` | `BLOBS: 9 DE 9` |
| `deshacer T1` | un cambio en `README.md` | se niega y nombra la ruta | `DESHECHO: T1`, también con un archivo de T1 editado |
| candado 1 | un archivo nuevo en `docs/` | `1 rutas cambiadas` | `0 rutas cambiadas` |
| candado 2 | un byte de más en el archivo común | `distinto` | `intacto` |
| commit de partida | un identificador que no existe | código 2 | código 0 |
