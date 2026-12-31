# Encargo autónomo dirigido por meta: puntajes promedio Simce, marcas de 2015 y estándares de 2013

> La ficha de establecimiento necesita el puntaje promedio Simce desde 1998, y los
> estándares de aprendizaje desde 2013. Los dos salen de aquí. El primero es un archivo
> nuevo que no va al sitio; el segundo suma un año al motor y a la vista. Además, el motor
> deja de dar un motivo que la Agencia nunca publicó para las marcas de 2015.

## 0. Contrato

- **Meta:** que el pipeline escriba `simce_puntaje_rbd.parquet` igual a lo que midió la ficha, que el motor diga que el significado de las marcas de 2015 no está publicado, que el motor y la vista sumen 2013 sin mover ninguna cifra desde 2014, y que el código y los documentos queden publicados en `main`, con el sitio (`docs/`) sin tocar
- **EXPEDIENTE:** `50_documentacion/encargos/202612/20261230_puntajes_y_2013`; ORIGEN: ninguno
- **MARCO:** `encargos_autonomos/marco_encargo.md` del kit (`"$HERRAMIENTAS_DEV_PATH/encargos_autonomos/marco_encargo.md"`), md5 `9642af2152bd7b9fe780b842b868a548`
- **ENTORNO:** la consola en la máquina con Windows del titular, con el bash de Git para Windows, en la raíz de `slep_simce_adecuado`. Con red solo para `git fetch`, `git pull` y el push. Nadie está mirando
- **EJECUCIÓN:** celda C-INS; modelo `claude-opus-5-6`; esfuerzo `high`; orquestación secuencial; subagentes 0
- **ESTIMACIÓN:** 13 min (rango 11.5 a 18.5; celda C-INS con `claude-opus-5-5`, modelo anterior de la celda, n = 35 encargos)
- **AUDITORÍA DE REDACCIÓN:** nivel 3 (puntaje 6: C1, C4, C6 y C8); anexo al final
- **PUSH:** autorizado: a `main` de `slep_simce_adecuado`, normal, solo con T1, T2, T3 y T4 completadas, los cuatro candados en PASA y la FASE R en APROBADO o APROBADO CON ADVERTENCIAS
- **Grafo:** T1 y T2 no dependen de ninguna; T3 depende de T1 y T2; T4 depende de T3
- **PEDIDOS:** P-59a de `slep_ficha_establecimiento` y P-76

`<EXP>` es el expediente y `<P>`, `bash 50_documentacion/encargos/202612/20261230_puntajes_y_2013/anexos/50_pasos.sh`,
que se corre desde la raíz del repositorio. Hace los pasos mecánicos, imprime una línea
final que es la que se compara y deja el detalle en su carpeta de trabajo.

En esta máquina `Rscript` recibe mal las comillas dobles y las redirecciones (fuente:
PK-68, en `50_documentacion/encargos/202612/20261229_pk39_siguientes_bases/50_encargo.md`
del kit). Por eso los comandos de `medir.R` son `<P> <paso> | tail -1`, también donde una
tabla escribe solo `<P> <paso>`; los que no son un paso (`git status`, `git diff`) van sin
comillas dobles, sin redirecciones y sin acento circunflejo; y el código propio de la
FASE R va en un archivo de la carpeta de trabajo, que `<P> propio` dice cuál es, y se corre
con `<P> propio <archivo>.R`. Lo mismo vale para el `--texto` de `log_encargo.R`. En las
tablas, `\|` es `|`: la barra invertida no se copia.

Las mediciones que leen `40_salidas/` van después de `construir`, nunca a la vez.
`construir`, `baterias` y `motor_de_antes` van en segundo plano, con `--timeout=900`; mientras
corren solo se lee.

**INSUMOS.** `<EXP>/50_encargo.md`; los diecisiete anexos de `<EXP>/anexos/` (`50_md5_anexos.txt`
trae el md5 de los otros dieciséis); las 19 bases Simce de 1998 a 2013, en
`20_insumos/publico/simce/` de la carpeta de datos de `slep_ficha_establecimiento`, solo
lectura; lo que ya leía el build; y, del kit, solo lectura, los scripts de
`encargos_autonomos/` que nombra el marco.

**ALCANCE.**

- FASE 0 y FASE L: `<EXP>/`, `50_documentacion/encargos/50_indice_encargos.md` y lo que el build escribe en `40_salidas/`, que Git ignora.
- T1: las cinco rutas de `<EXP>/anexos/50_T1_blobs.txt`.
- T2: las seis rutas de `<EXP>/anexos/50_T2_blobs.txt`.
- T3: las siete rutas de `<EXP>/anexos/50_T3_blobs.txt`.
- T4: las doce rutas de `<EXP>/anexos/50_T4_blobs.txt`.
- Nada fuera del repositorio, salvo la carpeta temporal de `<P>`. El repositorio y la carpeta de datos de la ficha no se tocan.

**PRUEBAS.** `<P> construir`, esperado `BUILD: rc 0`; `<P> casos`, esperado
`CASOS: 14, rc 0`; `<P> puntajes`, esperado
`PUNTAJES: 387496 filas, 0 llaves repetidas, 74 grupos | esperado igual | registro calza`;
y `<P> baterias`, con el esperado de cada tarea.

**Condiciones de detención.** Solo estas congelan algo. Cada una vale después de tres
intentos, y siempre antes del commit de su tarea:

1. En T1, `<P> puntajes` no da `esperado igual`, o `<P> cambios partida` muestra algún cambio → se congela T1, y con ella T3 y T4. T2 se hace igual. Razón: la ficha publicaría puntajes que no son los de la Agencia. Se vuelve atrás con `<P> deshacer T1`, que además aparta los dos archivos del producto, para que la ficha no los copie.
2. En T2, `<P> cambios partida` muestra algo distinto de lo previsto → se congela T2, y con ella T3 y T4. Razón: cambiaría una cifra publicada por un cambio que es solo de texto. Se vuelve atrás con `<P> deshacer T2`.
3. En T3, `<P> cambios T2` no dice `desde 2014 igual`, `<P> sonda_2013` no dice `parquet igual`, o la batería de la vista falla en R1, en D15 o en D16 → se congela T3, y con ella T4. Razón: movería cifras publicadas o el grupo de referencia. Se vuelve atrás con `<P> deshacer T3`. T1 y T2 quedan como están.

Después de deshacer se corre `<P> construir`, para que `40_salidas/` sea lo del código que
quedó. Con cualquiera de las tres no se publica nada: los commits hechos quedan en la
máquina, y la decisión es del titular.

Cualquier estado, conteo o resultado no enumerado aquí se resuelve con la escala de
decisión del marco, se anota y se sigue.

**Autorizaciones,** que el titular da al lanzar este encargo: el push de `PUSH`, con sus
condiciones; y, solo con su detención ya medida, `<P> deshacer` de esa tarea, que vuelve a
`HEAD` sus rutas, guarda antes el intento en la carpeta de trabajo, se niega si hay
cambios en otra ruta y, con T1, mueve también ahí los dos archivos del producto de puntajes. Nada más de esta clase. En particular, no: copiar nada a `docs/` ni
publicar el sitio; escribir en el repositorio ni en la carpeta de datos de la ficha, en
`_canonico` ni en el kit; copiar una base Simce al repositorio; bajar nada de un sitio de
la Agencia o del Ministerio; instalar paquetes ni cambiar `renv.lock`.

## 1. Estado de partida

- `main` está en `bf61d5b`, publicado y con el árbol limpio salvo este expediente (fuente: `git log` y `git status` por el puente, 2026-12-30); si avanzó, las rutas de las tareas no cambiaron (hipótesis, se mide en FASE 0: H1).
- Las 19 bases de 1998 a 2013 están una sola vez en la carpeta de datos de la ficha, con el md5 de `50_bases_esperadas.txt` (fuente: `md5sum` de copias traídas de esa carpeta, 2026-12-30; se repite en FASE 0: H2).
- El código de partida, corrido en Linux con esas bases y con las de este repositorio, da los seis intermedios de esta máquina, iguales en contenido, y la misma vista, md5 `f64b958fc18dcdf0c59e7d62aad1b85e` (fuente: comparación de la sesión redactora, 2026-12-30; se repite en FASE 0: H5).
- `50_esperado_puntajes.txt` es el que midió la ficha con dos lectores distintos, sin cambios (fuente: `50_documentacion/encargos/202612/20261203_p59_promedio_simce/anexos/50_esperado_puntajes.txt` de ese repositorio, md5 `b5c4b893c73d5f4ea12025d02a1dfa18`).
- Los cuatro parches corrieron en Linux con las bases reales, uno sobre otro, y dieron todos los esperados de la sección 5 (fuente: simulación de la sesión redactora, 2026-12-30).
- El build tarda más que antes, porque lee 19 bases más: en Linux pasó de 22 a 36 segundos (fuente: última línea de `00_build.R` en la simulación, 2026-12-30). El build avisa que `ANIO_EN_CURSO` es 2027 y el sistema dice 2026: es lo previsto (D39-3).
- Los `.parquet` que se escriben aquí no tienen el md5 de los de Linux, porque cambia la versión de los paquetes: por eso el producto se compara por contenido, y la vista, que es texto, por md5 (fuente: comparación de la sesión redactora, 2026-12-30).

## 2. Decisiones del titular e instrucciones que rigen

| decisión o instrucción | dónde se aplica |
|---|---|
| D40-1 (2026-12-30): las 19 bases de 1998 a 2013 se leen de la carpeta de datos de la ficha, sin copiarlas; es provisorio, y después todas las bases se leen de `_canonico` | T1, `carpeta_bases_historicas()`; 🔒 4; su decisión, en T4 |
| D40-2 (2026-12-30): 2013 entra al motor y a la vista en este mismo encargo, después de lo demás y en su propio commit; si falla, lo anterior queda en pie | T3; detención 3 |
| D40-2: el grupo de referencia sigue anclado en 2014 | T3, `ANIO_ANCLA_REFERENTE`; pruebas R1 y D15 |
| D40-3 (P-76): las marcas de 2015 dicen que su significado no está publicado; es la regla que ya rige en la ficha | T2; prueba M18 |
| El producto de puntajes no calcula nada: todo sale como lo publica la Agencia | T1; `<P> puntajes` |
| El repositorio de la ficha es de solo lectura | ALCANCE y autorizaciones |
| D-C2 y D-C3: el catálogo de SLEP da `2992 07719a36f9949145de8631d4b5ddd2dd` | 🔒 2; prueba M17 |
| La planilla de la Dirección de Educación Pública no se corrige | 🔒 2 |
| El sitio se publica después de la revisión visual del titular y con su autorización | 🔒 1; el push no toca `docs/` |
| D36-1 y D37-7: qué filas cuentan como resultado y qué marca es la de los estándares | T3 las aplica a 2013 sin cambiarlas |
| El permiso de los actos externos va en el mensaje de lanzamiento; la corrida no pide aprobaciones | el mensaje autoriza el push y `deshacer`; nada más lo necesita |
| D36-12: no se pide a GitHub que borre commits antiguos; la rama remota `claude/nice-shannon-kmkdc7` no se borra | sin cambios |
| Ningún archivo versionado nombra a la herramienta de IA (D-C6) | los parches, el log y los anexos; los ganchos lo revisan |
| Las rutas en R son relativas; los porcentajes llevan su signo sin espacio; sin raya larga ni punto medio en textos nuevos, salvo donde el archivo ya usa esa forma en sus títulos; palabras completas; nunca «peor situación» | los parches, ya revisados |

**Queda fuera, con su razón.** Publicar el sitio: antes lo revisa el titular. Llevar las
bases a `_canonico`: es del kit, y ahí se cambia `carpeta_bases_historicas()`. La copia del
producto en la ficha (P-59b): es de su repositorio. La ordenación del repositorio (E2): el
titular la dejó para después. `50_triaje_auditorias.md` y `50_revision_safari_trayectorias.md`,
que dicen «nueve años»: son la foto de una fecha.

## 3. Candados

| 🔒 | qué protege y por qué | comando | esperado | control |
|---|---|---|---|---|
| 1 | El sitio no cambia sin la revisión del titular | `<P> candado 1` | `CANDADO 1: 0 rutas cambiadas` | en la simulación, un archivo nuevo en `docs/` da `1 rutas cambiadas` |
| 2 | El catálogo de SLEP, la planilla y el archivo de postergaciones son los comunes a los tres productos | `<P> candado 2` | `CANDADO 2: catalogo 2992 07719a36f9949145de8631d4b5ddd2dd, planilla intacta, postergaciones intacto` | en la simulación, un byte de más en el archivo de postergaciones da `distinto` |
| 3 | Ninguna cifra publicada desde 2014 cambia | `<P> candado 3` | `CANDADO 3: desde 2014 igual, motivos 136 de 2015` | `<P> cambios partida --plantar` da `desde 2014 distinto` |
| 4 | Ninguna base entra al repositorio y las de la ficha quedan como estaban: el repositorio es público | `<P> candado 4` | `CANDADO 4: 0 archivos de datos nuevos o cambiados, BASES: 19 DE 19` | en la simulación, dan `1 archivos de datos` un `.csv` agregado con `git add -f` y la copia de una base, aunque Git la ignore |

Si otra sesión publicó en `docs/` un cambio suyo, el 🔒 1 es PASA con ese commit como
evidencia; y el 🔒 4, si lo ajeno es un archivo de datos o si otra sesión movió las bases. Si
T2 quedó congelada, el 🔒 3 espera `motivos 0 de ninguno`. Si H2 no se cumplió, el 🔒 4
espera el conteo de bases que dio H2.

## 4. FASE 0: premisas

Según el marco. Antes de crear el log, `<P> iniciar` (imprime `CREADA` o `RETOMADA`).
Después del commit `docs(encargo): puntajes_y_2013`, que lleva `50_encargo.md` y los
diecisiete anexos:

| id | medición | esperado | si no se cumple |
|---|---|---|---|
| H0 | `git status --porcelain --untracked-files=all \| grep -v 50_log.md` | vacío | lo ajeno no se toca; si es una ruta de las tareas, se anota y se trata como en H1 |
| H1 | `<P> premisas` | `PREMISAS: 4 DE 4` | vale solo aquí. Dice cuál falló. Si otra sesión tocó una ruta de las tareas y el parche no calza, se aplica con `git apply --3way` en vez de `aplicar`, se lee el resultado con cuidado y `blobs` queda como duda |
| H2 | `<P> bases` | `BASES: 19 DE 19` | una que falta puede estar sin bajar de la nube: se repite una vez. Si sigue, se congela T1 y las que dependen de ella, y T2 se hace igual |
| H3 | `<P> entorno` | `comparadas: 7 \| difieren: 0` | duda, y se sigue. La versión mínima de la consola para el modelo es 2.1.354 |
| H4 | `<P> construir` | `BUILD: rc 0` | si el código actual no corre, se diagnostica antes de tocar nada |
| H5 | `<P> vista` | `VISTA: f64b958fc18dcdf0c59e7d62aad1b85e` | duda, y en T3 la vista se comprueba solo con su batería |
| H6 | `<P> guardar partida` | `GUARDADAS: 8` | dice qué salida falta: se repite `construir` y después este paso |
| H7 | `<P> candado 2` | el esperado de la sección 3 | duda: el punto de partida no es el que se midió |

Las baterías no se corren aquí: el encargo anterior las dejó en 17 de 17 y 36 de 36 sobre
este mismo código (fuente: `50_documentacion/encargos/202612/20261230_postergaciones_traspaso/50_log.md`, FASE T1).

## 5. Tareas

### T1. El producto de puntajes promedio

Subagentes: 0.

1. `<P> aplicar T1`, esperado `APLICADO: T1, 5 archivos`; `<P> blobs T1`, esperado `BLOBS: 5 DE 5`.
2. Lee el diff completo. Lo nuevo: `10_utils/10_bases_simce.R`, que encuentra las bases y las comprueba con su md5; `10_utils/10_puntajes.R`, que arma el producto; el paso 35, que lo escribe con su registro; su llamada al final de `00_build.R`; y la variable de entorno en `.Renviron.example`.
3. PRUEBAS: `construir`, `casos` y `puntajes`. Las baterías no: el paso siguiente prueba que las dos páginas no cambiaron.
4. `<P> cambios partida`, esperado `CAMBIOS: intermedios ninguno | motor ninguno | resto 0 lineas | desde 2014 igual | motivos 0 de ninguno`; y `<P> vista`, esperado lo de H5.
5. Commit, con las cinco rutas de `50_T1_blobs.txt`: `feat(puntajes): el paso 35 escribe los puntajes promedio Simce desde 1998 para la ficha (D40-1)`.

Término: los esperados de los pasos 3 y 4 y el commit con cinco rutas.

### T2. Las marcas de 2015

Subagentes: 0.

1. `<P> aplicar T2`, esperado `APLICADO: T2, 6 archivos`; `<P> blobs T2`, esperado `BLOBS: 6 DE 6`.
2. Lee el diff. Cambian tres motivos nuevos en `10_configuracion.R`, la función que elige el motivo por código y año, la validación del paso 31, la clave que lleva el motor, una frase de su nota metodológica y la prueba M18. `cod_simbologia` sigue trayendo el código de la fuente: lo usa la ficha.
3. `<P> construir`, esperado `BUILD: rc 0`. Después, `<P> cambios partida`, esperado `CAMBIOS: intermedios ninguno | motor meta,simbologia | resto 1 lineas | desde 2014 igual | motivos 136 de 2015`, y `<P> vista`, esperado lo de H5.
4. `<P> guardar T2`, esperado `GUARDADAS: 8`.
5. `<P> baterias`, esperado `BATERIAS: motor 18 DE 18, vista 36 DE 36`; y, después, `<P> motor_de_antes partida`, esperado `MOTOR DE ANTES: fallan M18`: la prueba nueva ve lo que esta tarea corrige.
6. Commit, con las seis rutas de `50_T2_blobs.txt`: `fix(simbologia): las marcas de 2015 dicen que su significado no esta publicado (D40-3)`.

Término: los esperados de los pasos 3 y 5 y el commit con seis rutas.

### T3. Los estándares de 2013

Subagentes: 0.

1. `<P> aplicar T3`, esperado `APLICADO: T3, 7 archivos`; `<P> blobs T3`, esperado `BLOBS: 7 DE 7`.
2. Lee el diff. Cambian `ANIO_INICIO` y `ANIOS_HISTORICOS`; el paso 31, que suma las dos bases de 2013 y corrige sus nombres de columna; el ancla del referente, que queda fija en 2014 (`ANIO_ANCLA_REFERENTE`); los textos de la vista que decían el primer año de la serie; el numerador de `base_valida()`, que en 2013 evita redondear dos veces; una frase en la nota de las dos páginas, sobre el único resultado que queda fuera; y las dos baterías: M3, D10 y D14 con la serie nueva, un control más en R1 y las pruebas nuevas D15 y D16.
3. PRUEBAS: `construir`, `casos` y `puntajes`. Después, `<P> sonda_2013`, esperado `SONDA 2013: 15567 con resultado, 132 con simbologia, 1 fuera por su suma | por grupo 2m lect 2748, 2m mate 2741, 4b lect 5039, 4b mate 5039 | parquet igual`.
4. `<P> cambios T2`, esperado `CAMBIOS: intermedios simce_comunal,simce_rbd | motor datos,meta,rbd_gse,rbds_por_nivel,simbologia,simce_rbd | resto 6 lineas | desde 2014 igual | motivos 0 de ninguno`. Y `<P> cambios T2 --plantar`, esperado lo mismo con `desde 2014 distinto`.
5. `<P> vista`, esperado `VISTA: 6aa4590c6768187921087c415ab69e2b`.
6. `<P> baterias`, esperado `BATERIAS: motor 18 DE 18, vista 38 DE 38`; y, después, `<P> motor_de_antes T2`, esperado `MOTOR DE ANTES: fallan M3`: el motor sin 2013 no pasa.
7. Commit, con las siete rutas de `50_T3_blobs.txt`: `feat(serie): el motor y la vista suman los estandares de 2013, con el referente fijo en 2014 (D40-2)`.

Término: los esperados de los pasos 3 a 6 y el commit con siete rutas.

### T4. La documentación lo dice

Subagentes: 0.

1. `<P> aplicar T4`, esperado `APLICADO: T4, 12 archivos`; `<P> blobs T4`, esperado `BLOBS: 12 DE 12`.
2. Lee el diff y contrástalo con el código de T1 a T3 y con lo que midieron `puntajes`, `sonda_2013` y `cambios`. Son tres decisiones nuevas, una nota en tres decisiones anteriores y seis documentos vigentes.
3. Commit, con las doce rutas de `50_T4_blobs.txt`: `docs(simce): decisiones D40-1, D40-2 y D40-3 y documentos al dia`.

Término: `BLOBS: 12 DE 12` y el commit con doce rutas. No cambia código: no repite el build.

## 6. FASE R y FASE L

Según el marco, con la revisión completa. En el paso 2, vuelve a obtener por otro camino, con
código propio en R y sin usar las sondas ni las funciones de `10_utils/`, salvo la guarda de
`10_locale.R`, al menos esto:

- de dos bases, la de 1999 o la de 2003 y una posterior a 2005 (las de 1998, 2001 y 2002 no sirven sin quitar antes los establecimientos con más de una fila), el número de filas con promedio y la suma de los promedios, contra `simce_puntaje_rbd.parquet`;
- los resultados por estándar de 2014 de un nivel, de su xlsx a `simce_rbd.parquet`;
- el tamaño del grupo de referencia, 1.333, contando desde `simce_rbd.parquet` y `sleps_chile.parquet`.

El ensayo del paso 9 es `<P> ensayo_push`, esperado `ENSAYO: rc 0`, que reemplaza al comando
del marco: ese lleva redirecciones. El caso malo del paso 8 es `<P> motor_de_antes`, ya medido en T2 y T3. En el paso 7, si T4 fue lo
último y no hubo reparaciones, las PRUEBAS de T3 valen: T4 no toca código. El log no lleva
RBD, nombres de establecimientos ni la ruta de la carpeta de datos.

En la FASE L anota como pendiente del titular revisar las dos páginas de `40_salidas/` y
autorizar la publicación del sitio. El aviso a la ficha (P-59b) lo da la sesión redactora.

## Anexo de auditoría de redacción

- Nivel: 3 (puntaje 6: C1, C4, C6 y C8)
- Rondas: 1 de 3 (un revisor independiente, con los papeles de conformidad, técnico y simulación)
- Capa 1: resumen | premisas 0 | cifras 0 | bloques 0 | bash 0 | secretos 0 | modelo 0 | no_reejecutables 0; --simular código 0; --anexo código 0; corrió sobre la versión que se entrega
- Decisiones de la sesión entregadas a los revisores: D40-1, D40-2, D40-3 y las demás de la sección 2
- Ronda 1: BLOQUEA 0, CORREGIR 9, MENOR 11
- Abiertos: BLOQUEA 0, CORREGIR 0, MENOR 0
- MENOR abiertos: ninguno
- Puntos de elección resueltos (niveles 2 y 3): 7
- Límite declarado: la simulación corrió en Linux con R 4.3 y copias de las bases reales. Windows, R 4.5 y la lectura desde la carpeta de datos del titular se miden en FASE 0 (H2 a H5) y en T1. El push se ensaya en la FASE R
- Condición de la sesión: completa

El hallazgo de fondo de la ronda fue de código: la vista redondeaba dos veces los porcentajes
de 2013, y cerca de 8 de cada 100 cifras de ese año salían corridas un décimo (fuente:
recuento del revisor, 2026-12-30). Se corrigió en T3, con su prueba, D16. Después de las
correcciones, la simulación completa se repitió sobre la versión que se entrega.

| criterio | caso plantado | dispara | no dispara en falso |
|---|---|---|---|
| `puntajes` | un promedio con un punto de más | `esperado distinto`, `registro no calza` | `esperado igual`, `registro calza` |
| `bases` | una base con una línea de más | `BASES: 18 DE 19` y la nombra | `BASES: 19 DE 19` |
| `sonda_2013` | un porcentaje de 2013 movido una milésima | `parquet distinto` | `parquet igual` |
| `cambios` | un resultado de 2025 cambiado en memoria | `desde 2014 distinto` | `desde 2014 igual` |
| M18 | el motor de la partida | falla | pasa |
| M3 | el motor de T2, sin 2013 | falla | pasa |
| R1 | el ancla puesta en 2013 | 1.356 en vez de 1.333 | 1.333 |
| D15 | una cifra de 2014 movida un décimo | la detecta | idénticas |
| D16 | los porcentajes de 2013 redondeados antes de sumar | 155 cifras distintas | 0 |
| `blobs` | un archivo de T4 editado | `BLOBS: 11 DE 12` | `BLOBS: 12 DE 12` |
| `deshacer` | un cambio en `README.md` al deshacer T3 | se niega y nombra la ruta | `DESHECHO: T3` |
| candado 1 | un archivo nuevo en `docs/` | `1 rutas cambiadas` | `0 rutas cambiadas` |
| candado 2 | un byte de más en el archivo de postergaciones | `distinto` | `intacto` |
| candado 4 | un `.csv` con `git add -f`, y la copia de una base | `1 archivos de datos` | `0 archivos de datos` |
