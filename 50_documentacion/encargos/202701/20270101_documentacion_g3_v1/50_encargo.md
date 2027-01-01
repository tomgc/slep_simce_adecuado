# Encargo autónomo dirigido por meta: documentación de slep_simce_adecuado, versión aprobada (G3)

> El equipo revisó la propuesta de la guía de uso y de la documentación técnica y
> aprobó los dos documentos. Todo lo que se instala ya está escrito y probado en copias: tu
> trabajo es instalarlo, comprobarlo y dejarlo registrado, sin redactar nada. No
> se publica: el push es del titular.

## 0. Contrato

- **Meta:** que `main` tenga la versión aprobada de la guía de uso y de la documentación técnica, con su respaldo, su registro de correcciones, sus reglas y sus manifiestos, y que la suite de documentación anterior quede retirada en `_archivo/`.
- **EXPEDIENTE:** `50_documentacion/encargos/202701/20270101_documentacion_g3_v1`; ORIGEN: `50_documentacion/encargos/202612/20261222_documentacion_g2_v1`
- **MARCO:** `"$HERRAMIENTAS_DEV_PATH/encargos_autonomos/marco_encargo.md"`, md5 `9642af2152bd7b9fe780b842b868a548`
- **ENTORNO:** la consola en la máquina con macOS del titular, en la raíz de `slep_simce_adecuado`, con red. El kit y `sistema_documentacion_proyectos` son carpetas hermanas. Nadie está mirando
- **EJECUCIÓN:** celda C-INS; modelo `claude-opus-5-6`; esfuerzo `high`; orquestación secuencial; subagentes 0
- **ESTIMACIÓN:** 13 min (rango 11.5 a 18.5; celda C-INS con `claude-opus-5-5`, modelo anterior de la celda, n = 35 encargos)
- **AUDITORÍA DE REDACCIÓN:** nivel 3 (puntaje 4: C1 y C3); anexo al final
- **PUSH:** no: el repositorio es público, y publicar un documento lo decide y lo hace el titular
- **Grafo:** T1 → T2 → T3

En lo que sigue, `<EXP>` es el expediente, `<A>` es `<EXP>/anexos` y `<G>` es
`bash <A>/50_g3.sh`. Ese guion lleva las rutas del temporal y de la estación, para
que no entren al log: cada comprobación se corre con él.

**INSUMOS.** Este archivo y `<A>`:

| archivo | qué es |
|---|---|
| `50_t1_suite.patch`, `50_t2_documentos.patch` | lo que se instala, en dos parches. No se commitean nunca: su contenido queda en los commits de T1 y T2. Si T2 no corre, salen igual del expediente, con `<G> parches`, antes de `docs(log)`; si no se pueden mover, quedan sin versionar y se anotan como `residuo:` |
| `50_t2_md5_instalado.txt` | el md5 de los 14 archivos, ya instalados (fuente: `wc -l` del archivo, 2027-01-01) |
| `50_t2_respaldo_guia.md`, `50_t2_respaldo_tecnico.md` | de dónde sale cada afirmación de la versión aprobada |
| `50_t3_registro_correcciones.md` | qué corrigió el equipo y qué regla sale de ahí |
| `50_t3_tasa_edicion_guia.md`, `50_t3_tasa_edicion_tecnico.md` | cuánto cambió cada sección |
| `50_t3_manifiesto_guia.md`, `50_t3_manifiesto_tecnico.md` | fuentes, secciones aprobadas y cobertura de cada documento |
| `50_g3.sh`, `50_sonda_g3.R` | las comprobaciones |
| `50_0_entorno_esperado.txt` | lo que mide la sonda de entorno |

El sistema de documentación se lee de un clon en el temporal, parado en su commit
`8c8887c`, que hace `<G> sistema`. Lo que otra sesión escriba allá no cambia nada.

**ALCANCE.**

| tarea | rutas |
|---|---|
| todas | `<A>/` y el log; `50_documentacion/encargos/50_indice_encargos.md`, en el cierre |
| T1 | `50_documentacion/suite/`, que pasa a `_archivo/20270101/50_documentacion/suite/`; `README.md`; `50_documentacion/activa/decisiones/20261231_decision_documentacion_aprobada.md` (a crear) |
| T2 | `50_documentacion/activa/guia_uso_v1.md`, `50_documentacion/activa/documentacion_tecnica_v1.md`, `50_documentacion/activa/50_documentacion_reglas.md` (a crear); y `50_aprobacion_guia.md`, `50_guia_corregida.md` y `50_revision_equipo.md` del expediente de ORIGEN |
| T3 | ninguna |

**PRUEBAS.** El repositorio no tiene arnés para sus documentos. Lo sustituyen las
comprobaciones de T3 y el 🔒 1, que prueba que ni el código ni los datos ni las
páginas cambiaron: por eso no se corren el pipeline ni las dos baterías.

**Condiciones de detención.** Solo estas congelan algo:

1. El ensayo de FASE 0 (H4) no termina en `hallazgos: 0` → se congelan T1, T2 y T3. Razón: un parche que calza a medias mezclaría el texto aprobado con otro, y eso se publicaría como aprobado.
2. `<G> privacidad` encuentra algo en un archivo que se instala → ese archivo no se commitea. Si ya estaba en un commit de este encargo, va como duda, y el pendiente dice que no se publique. Razón: el repositorio es público, y un dato publicado no se despublica.

Cualquier estado, conteo o resultado no enumerado aquí se resuelve con la escala
de decisión del marco, se anota y se sigue.

**Autorizaciones:** ninguna. Este encargo no borra, no revierte y no publica. Mover
los dos parches al temporal, con `<G> parches`, no es un borrado. Nada más de esta clase.

## 1. Estado de partida

- `main` y `origin/main` están en `73557d7` (hipótesis, se mide en FASE 0: H1). Los parches y las huellas se hicieron sobre ese commit.
- El único archivo sin versionar que no es de este encargo está en `50_documentacion/auditorias_externas/202610/`, que no se toca (hipótesis, se mide en FASE 0: H2).
- El clon local de `sistema_documentacion_proyectos` tiene el commit `8c8887c` (hipótesis, se mide en FASE 0: H3).
- Los dos parches calzan y dejan los 14 archivos con el md5 de la lista (hipótesis, se mide en FASE 0: H4).
- `_archivo/` está en el `.gitignore`. Lo que llega ahí con `git mv` sigue versionado (hipótesis, se mide en T1).
- En la carpeta de la suite hay además dos carpetas locales, `assets/` y `fonts/`, que git ignora: `git mv` las mueve con ella (hipótesis, se mide en T1).
- Los dos documentos traen hoy el aviso de propuesta en revisión (fuente: `grep -c "Propuesta en revisión" 50_documentacion/activa/guia_uso_v1.md` = `1`). Los parches lo quitan.

## 2. Decisiones del titular que rigen

| decisión | dónde se aplica |
|---|---|
| La guía completa y la documentación técnica en su revisión 1.1, aprobadas el 2026-12-31, y tres frases de la guía, el 2027-01-01 | T2 |
| El nombre completo del producto (DS9-2) | T1, en la decisión; T2 |
| Tono institucional en todo texto que circule (DS9-1) | T2 y `<G> privacidad` |
| Sin cifras relativas ni que cambian solas en la guía (DS9-4) | T2 |
| La presentación del sitio se cuenta en general (2026-12-31) | T2, también en tres archivos del expediente de ORIGEN |
| La suite de documentación se retira. Reemplaza a D38-4 (2026-12-31) | T1 |
| Un encargo de documentación corrige los defectos de su propio trabajo en FASE R (DS8-2) | §6 |
| Trato respetuoso, lo que falta se dice sin restar mérito, y la guía no trae frases sobre los registros (DS8-5, DS8-6 y DS8-7) | T2 |
| Ningún documento circula ni se publica sin la aprobación del equipo (DS8-6) | `PUSH` |
| Publicar es del titular. Sin borrar nada | `PUSH` y Autorizaciones |
| Ningún commit, documento ni log lleva atribución a la herramienta | 🔒 5, y los ganchos `commit-msg` y `pre-push` de la cartera |
| Ningún RBD va en documentos ni en registros (traspaso v40 §12) | 🔒 3 |
| El expediente de un encargo vive en el proyecto documentado (DS3-5), y aquí es público | 🔒 3: la lista de cambios, con su antes y su después, no se deposita |

## 3. Invariantes (🔒)

`<H>` es el commit con que cierra la FASE 0.

| 🔒 | por qué | comando y valor | control |
|---|---|---|---|
| 1. Código, datos y páginas no cambian | Este encargo documenta. Si T1 no corrió, los controles de esta fila y de la siguiente dan `0` | `git diff --name-only <H>..HEAD -- 00_build.R 00_escanear_proyecto.R 10_utils 20_insumos 30_procesamiento 40_salidas docs renv.lock \| wc -l \| tr -d ' '`, `0` | el mismo comando con `-- README.md` da `1` |
| 2. Los registros del proyecto no se modifican | Corregir un registro es otro encargo | `git diff --diff-filter=MDR --name-only <H>..HEAD -- 50_documentacion/activa/decisiones 50_documentacion/traspasos 50_documentacion/activa/backlog_acumulativo.md 50_documentacion/activa/ESTADO.md \| wc -l \| tr -d ' '`, `0` | el mismo comando con `--diff-filter=A` da `1`, la decisión nueva |
| 3. Sin datos de personas, rutas de una estación ni textos vetados | El repositorio es público | `<G> privacidad`, `hallazgos: 0` al final de la línea | `<G> plantar`, `plantados: 11 \| vistos: 11 \| falsos: 0`. Si T2 no corrió, los archivos son menos y los 3 hallazgos del expediente de ORIGEN ya estaban publicados: no son de este encargo |
| 4. Ningún archivo de datos nuevo versionado | POLITICA §6 | `git diff --name-only <H>..HEAD \| grep -cE '[.](csv\|xlsx\|parquet\|rds\|sqlite\|db\|feather)$'`, `0` | `printf 'x.csv\n'` con el mismo filtro da `1` |
| 5. Sin atribución a la herramienta | Regla de la cartera | `git log --format='%an%n%cn%n%B' <H>..HEAD \| grep -ciE 'co-authored-by\|generated with'`, `0` | `printf 'Co-Authored-By: x\n'` con el mismo filtro da `1` |
| 6. Nada se publica | `PUSH: no` | `git rev-parse origin/main`, igual al `dato:` de FASE 0 | el mismo comando con `HEAD` da otro valor |

`\|` es la barra vertical escapada: en la terminal va sin la barra inversa. Si otra
sesión publica mientras corre, el 🔒 6 es PASA con esa evidencia.

## 4. FASE 0

Según el marco. Lo propio:

1. En el commit `docs(encargo)` no entran los dos parches: `git add -- <EXP>/50_encargo.md <A>/*.md <A>/*.txt <A>/*.sh <A>/*.R`.
2. Hipótesis, cada una con `medir.R`. Cuando un comando imprime varias líneas, `medir.R` las une con ` / `, y así están escritos los esperados de todo el encargo:
   - **H1:** `git branch --show-current; git rev-list --count HEAD..origin/main; git diff --name-only 73557d7..HEAD | grep -vc '^50_documentacion/encargos/202701/20270101_documentacion_g3_v1/'`, esperado `main / 0 / 0`. Si otra sesión agregó commits, no detiene: decide H4.
   - **H2:** `git status --porcelain --untracked-files=all | grep -v '20270101_documentacion_g3_v1/' | grep -vc 'auditorias_externas/202610/'`, esperado `0`. Otra cosa es un `residuo:`.
   - **H3:** `<G> sistema`, esperado `sistema: 8c8887c`; y `<G> autoverificacion`, esperado `codigo: 0 / pautas: 2 | coherentes: 2`. Si el commit no está, `git -C ../sistema_documentacion_proyectos fetch -q origin` y otra vez: el guion trae al clon lo nuevo. Si tampoco, las comprobaciones de T3 que usan la utilidad no se corren y quedan como duda, y T1 y T2 siguen.
   - **H4:** `<G> ensayo`, esperado `codigo: 0 / archivos: 14 | hallazgos: 0`. Hace T1 y T2 en un clon del temporal.
   - **H5:** `Rscript --no-init-file "$HERRAMIENTAS_DEV_PATH/encargos_autonomos/sonda_entorno.R" --variables=HERRAMIENTAS_DEV_PATH,CLAUDE_CODE_EFFORT_LEVEL,CLAUDE_CODE_SUBAGENT_MODEL --esperado=<A>/50_0_entorno_esperado.txt | tail -1`, esperado `comparadas: 8 | difieren: 0`. Una diferencia es una duda. La consola mínima para este modelo es la 2.1.354.
3. `git rev-parse origin/main`, como `dato:`, para el 🔒 6.

## 5. Tareas

### T1: la suite anterior se retira

1. `ls _archivo/20270101/50_documentacion 2>/dev/null | wc -l | tr -d ' '`, esperado `0`: el destino no existe.
2. `mkdir -p _archivo/20270101/50_documentacion`, y `git mv 50_documentacion/suite _archivo/20270101/50_documentacion/suite`.
3. `git apply --index <A>/50_t1_suite.patch`: enlaza en `README.md` la guía y la documentación técnica, y crea la decisión. Si no calza, lo movido queda en el índice: `git mv _archivo/20270101/50_documentacion/suite 50_documentacion/suite` lo devuelve, y se congela T1.
4. `git diff --cached --name-status | cut -c1 | sort | uniq -c | tr -s ' ' | sed 's/^ //'`, esperado `1 A / 1 M / 6 R`.
5. El índice ya está listo. No se corre `git add` sobre `_archivo/`, que está ignorada: falla, aunque lo movido siga versionado. `git commit -m 'docs(suite): la suite de documentacion se retira a _archivo'`, sin rutas, porque el paso 4 ya comprobó qué entra.
6. `git ls-files _archivo/20270101 | wc -l | tr -d ' '`, esperado `6`; y `git ls-files 50_documentacion/suite | wc -l | tr -d ' '`, esperado `0`; y `ls 50_documentacion/suite 2>/dev/null | wc -l | tr -d ' '`, esperado `0`: también se movieron `assets/` y `fonts/`.
7. El log pide una nota de regresión, porque entre lo que se mueve hay un script: `--anotar=regresion --texto='no corre ninguna prueba: el script movido es el generador de la suite, que se retira, y ningun paso del pipeline lo llama'`.

Término: el paso 6. Control, a la vista y antes del paso 2: sus dos primeros conteos dan `0` y `6`.

### T2: la versión aprobada se instala

1. `git apply --index <A>/50_t2_documentos.patch`.
2. `<G> instalado`, esperado `archivos: 14 | hallazgos: 0`.
3. `<G> parches`, esperado `parches_en_el_expediente: 0`: ya cumplieron, y pasan al temporal.
4. `<G> privacidad`, esperado `archivos_revisados: 21 | hallazgos: 0`; y `<G> plantar`, esperado `plantados: 11 | vistos: 11 | falsos: 0`.
5. `git diff --cached --name-only | wc -l | tr -d ' '`, esperado `6`, y `git commit -m 'docs(documentacion): version aprobada de la guia y de la documentacion tecnica'`, sin rutas, por lo mismo que en T1. Si la detención 2 retuvo un archivo, el commit lleva al final `-- <las demás rutas>`, y el retenido se anota y sigue en el índice: por eso `docs(log)` lleva siempre sus rutas.
6. `grep -c 'Propuesta en revisión' 50_documentacion/activa/guia_uso_v1.md 50_documentacion/activa/documentacion_tecnica_v1.md`, esperado `50_documentacion/activa/guia_uso_v1.md:0 / 50_documentacion/activa/documentacion_tecnica_v1.md:0`; y `grep -cE '^> Aprobación del equipo: (2026-12-31|2027-01-01)$' 50_documentacion/activa/guia_uso_v1.md`, esperado `4`.

Término: los pasos 2, 4 y 6.

### T3: la versión aprobada se comprueba contra su registro

Cada línea es una medición, sobre el commit de T2:

| comando | esperado |
|---|---|
| `<G> secciones_guia` | `codigo: 0 / exigidas: 11 \| presentes: 11 \| faltantes: ninguna \| sobrantes: ninguna \| repetidas: ninguna \| en_orden: si` |
| `<G> secciones_tecnico` | `codigo: 0 / exigidas: 16 \| presentes: 16 \| faltantes: ninguna \| sobrantes: ninguna \| repetidas: ninguna \| en_orden: si` |
| `<G> rutas` | `codigo: 1 / rutas: 142 \| existen: 121 \| por_nombre: 2 \| faltan: 19 / rutas_que_faltan: 19 \| hallazgos: 0` |
| `<G> huellas_guia` | `codigo: 0 / fuentes: 16 \| iguales: 16 \| distintas: 0 \| ausentes: 0 / secciones: 11 \| iguales: 11 \| distintas: 0 \| ausentes: 0` |
| `<G> huellas_tecnico` | `codigo: 0 / fuentes: 78 \| iguales: 78 \| distintas: 0 \| ausentes: 0 / secciones: 16 \| iguales: 16 \| distintas: 0 \| ausentes: 0` |
| `<G> tasa_guia` | `codigo: 0 / palabras_base: 5618 \| palabras_aprobada: 6148 \| quitadas: 1258 \| agregadas: 1788 \| tasa: 0.259 \| cambios: 103 / filas_de_tasa: 15 \| hallazgos: 0` |
| `<G> tasa_tecnico` | `codigo: 0 / palabras_base: 22310 \| palabras_aprobada: 22593 \| quitadas: 714 \| agregadas: 997 \| tasa: 0.038 \| cambios: 62 / filas_de_tasa: 20 \| hallazgos: 0` |
| `<G> registro` | `secciones_con_cambios: 28 \| hallazgos: 0` |

En `rutas`, el código 1 es el esperado: las 19 que faltan son salidas que git no
guarda, un insumo retirado y dos nombres que el texto dice que no existen.

Una huella distinta en una fuente que otra sesión cambió después de `73557d7` no
es un defecto: se anota, con su commit. Una distinta en una sección, o en un
documento, sí lo es. Ningún anexo se reescribe para que calce.

Término: las ocho filas. Calibración: `<G> plantar`, que altera una lista, una
ruta, una tasa y el registro, y los ve. Las utilidades `secciones` y `huellas`
tienen sus propias pruebas en el repositorio del sistema.

## 6. FASE R y cierre

Según el marco, con la revisión completa. Lo propio:

- **Por otro camino** (paso 2): los 14 md5, con `md5 -q` de tres archivos elegidos al azar contra la lista; las 11 y las 16 secciones, con `grep -cE '^## [0-9]+[.] '`; las aprobaciones, leyendo las líneas; y las 217 unidades de la guía, con `grep -oE '<!-- G-[0-9]{3} -->' 50_documentacion/activa/guia_uso_v1.md | sort -u | wc -l | tr -d ' '`, igual a `grep -cE '^[|] G-[0-9]{3} ' <A>/50_t2_respaldo_guia.md`.
- **Lectura** (paso 4): el diff de `README.md` y la decisión nueva, completos, y de los dos documentos, las secciones 0 y 15 de la documentación técnica y 0 y 1 de la guía. Una frase que te parezca mal escrita, falsa o poco cuidadosa va como duda, con su línea: el texto lo aprobó el titular y no se corrige aquí.
- **Caso malo** (paso 8): basta `<G> plantar`, que planta 11 en copias del temporal.
- **Personas** (paso 6): un nombre lo ves tú. Revisa el log y los anexos que escribas.
- **Pendiente que se anota** para el titular, solo si T1, T2 y T3 quedaron completadas: `git push`, con `origin/main` en el commit de FASE 0. Si no, el pendiente es otro: no publicar hasta completar T2, porque la decisión dice que los dos documentos ya están al día.

## Anexo de auditoría de redacción

- Nivel: 3 (puntaje 4: C1 y C3)
- Rondas: 2 de 3 (un revisor independiente y nuevo en cada una; los dos corrieron el encargo de punta a punta en copias, y la segunda se acotó a lo que cambió)
- Capa 1: `resumen | premisas 0 | cifras 0 | bloques 0 | bash 0 | secretos 0 | modelo 0 | no_reejecutables 0`; `--simular` código 0; `--anexo` código 0
- Decisiones de la sesión entregadas a los revisores: las de la sección 2
- Ronda 1: BLOQUEA 1, CORREGIR 13, MENOR 9
- Ronda 2: BLOQUEA 0, CORREGIR 4, MENOR 8
- Abiertos: BLOQUEA 0, CORREGIR 0, MENOR 2
- MENOR abiertos: F-18: las reglas del `.gitignore` para `assets/` y `fonts/` se pasan a la ruta nueva en la ordenación del repositorio, que es la que retira la línea `_archivo/`; F-22: cuatro archivos del expediente de ORIGEN quedan como están, porque son evidencia congelada
- Puntos de elección resueltos (niveles 2 y 3): 14
- Límite declarado: nada corrió en macOS ni con bash 3.2; todo se ensayó en Linux, con copias del kit, del sistema y del repositorio. Lo que depende de la máquina se mide en FASE 0. Las correcciones de la segunda ronda, entre ellas tres frases de la guía que aprobó el titular el 2027-01-01, no las vio otro revisor: se volvió a correr el ensayo completo sobre la versión final
- Condición de la sesión: completa

| criterio | caso plantado | dispara | no dispara en falso |
|---|---|---|---|
| `<G> instalado` y `<G> ensayo` | un md5 alterado; el `README.md` cambiado por otra sesión | sí; 8 hallazgos | 14 archivos, 0 hallazgos |
| `<G> rutas` | una ruta inventada | sí | 19 previstas, 0 hallazgos |
| `<G> tasa_guia` y `<G> tasa_tecnico` | una cifra alterada en una fila | sí | 15 y 20 filas, 0 hallazgos |
| `<G> registro` | el registro sin dos de sus filas | sí | 28 secciones, 0 hallazgos |
| `<G> privacidad` | un RUT, un correo, una ruta de estación, un RBD, una orden de recuperación, un texto vetado y un nombre, uno por vez | los siete | 21 archivos, 0 hallazgos |
| 🔒 1 | el mismo comando sobre `README.md` | 1 | 0 |
| 🔒 2 | el mismo comando sobre lo agregado | 1 | 0 |
