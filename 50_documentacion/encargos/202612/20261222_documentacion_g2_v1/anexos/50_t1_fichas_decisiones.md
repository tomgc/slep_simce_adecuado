# Fichas de lectura: decisiones

Commit base `a0403e7`. Una ficha por documento, con la forma de la plantilla del sistema.

## `50_documentacion/activa/decisiones/20260611_decision_color_por_nivel.md`

- Nivel de autoridad: 2
- Vigencia: vigente
- Modo: entera (todo)
- Huella: e2d23e3071b857c6df3f20d2111f0bd7
- Leído: 70 de 70 líneas
- Enmiendas o anexos al final que cambian el cuerpo: no

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | Color fijo por nivel de logro, igual en todos los territorios: azul para Adecuado, azul claro para Elemental y vino para Insuficiente | Decisión | extraído | T4, G4 |
| 2 | El color del territorio queda solo como identidad (tarjeta, encabezado, exportación y borde) | Decisión; Implicancia | extraído | T4, G4 |
| 3 | Alternativa descartada: mantener el color por territorio, porque el mismo nivel se vería distinto en cada uno | Alternativas consideradas | extraído | T4 |
| 4 | Fecha 2026-06-11, sesión 15; componente `30_procesamiento/33_motor_template.html` | encabezado | extraído | T4 |

- Contradicciones: ninguna
- Vacíos: ninguno

## `50_documentacion/activa/decisiones/20260611_decision_licencia_apache.md`

- Nivel de autoridad: 2
- Vigencia: vigente
- Modo: entera (todo)
- Huella: 10a4b481295aae0b6540cb5fcbe7e74e
- Leído: 65 de 65 líneas
- Enmiendas o anexos al final que cambian el cuerpo: no

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | El código va bajo Apache License 2.0, una desviación declarada de la política, que sugiere MIT | Decisión | extraído | T4, T5 |
| 2 | La licencia cubre solo el código; los datos Simce siguen bajo las condiciones de la Agencia, y `NOTICE` lo declara | Implicancia | extraído | T4, T6 |
| 3 | Descartadas: MIT, porque no concede patentes de forma expresa, y GPL v3, porque obliga a abrir los derivados | Alternativas consideradas | extraído | T4 |
| 4 | Fecha 2026-06-11, sesión 16 | encabezado | extraído | T4 |

- Contradicciones: ninguna
- Vacíos: ninguno

## `50_documentacion/activa/decisiones/20260611_decision_nombres_establecimientos.md`

- Nivel de autoridad: 2
- Vigencia: vigente
- Modo: entera (todo)
- Huella: 767d249d0ed29f19bc056075ac143590
- Leído: 41 de 41 líneas
- Enmiendas o anexos al final que cambian el cuerpo: no

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | El motor mantiene el nombre del establecimiento junto a sus resultados | Decisión | extraído | T4, G9 |
| 2 | Las bases por establecimiento, comuna y región son de descarga pública, y la Agencia publica resultados con nombre en su buscador; la restricción es de las bases por estudiante, que el proyecto no usa | Verificación de la premisa | extraído | T4, T6, G9 |
| 3 | Descartadas: mostrar solo el código, porque identifica igual y quita utilidad, y eliminar el listado, por su costo en utilidad sin fundamento normativo verificado | Alternativas consideradas | extraído | T4 |
| 4 | Si el proyecto incorpora bases por estudiante, la decisión se revisa | Implicancias | extraído | T4, T13 |
| 5 | Fecha 2026-06-11, sesión 13 | encabezado | extraído | T4 |

- Contradicciones: ninguna
- Vacíos: ninguno

## `50_documentacion/activa/decisiones/20260611_decision_repo_publico.md`

- Nivel de autoridad: 2
- Vigencia: vigente
- Modo: entera (todo)
- Huella: 49a0e65391182b03ceaa4fc513aed1a7
- Leído: 35 de 35 líneas
- Enmiendas o anexos al final que cambian el cuerpo: no

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | El repositorio es público, una excepción declarada a la regla de visibilidad privada: GitHub Pages en su plan gratuito exige repositorio público | Decisión; Justificación | extraído | T4, T6, T11, G9 |
| 2 | Todo lo versionado es visible para cualquiera, no solo la carpeta publicada: nada se versiona si no es publicable | Estándar derivado; Pendiente derivado | extraído | T4, T6 |
| 3 | El titular confirmó el 2026-06-11 que los insumos de creación interna no traían datos privados | Estándar derivado | extraído | T6 |
| 4 | Fecha 2026-06-11, sesión 13 | encabezado | extraído | T4 |

- Contradicciones: declara versionado el directorio oficial; D21-1 lo dejó de versionar después
- Vacíos: ninguno

## `50_documentacion/activa/decisiones/20260620_decision_celda_unico_establecimiento.md`

- Nivel de autoridad: 2
- Vigencia: vigente
- Modo: entera (todo)
- Huella: 772ae141616e597456c2655d6757da14
- Leído: 84 de 84 líneas
- Enmiendas o anexos al final que cambian el cuerpo: no

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | Las celdas con un solo establecimiento no se suprimen: mostrar resultados por establecimiento es deliberado | Decisión | extraído | T4, T6, G9 |
| 2 | Descartadas: quitar el eje de dependencia, porque es un filtro real, y suprimir celdas pequeñas, porque contradice la decisión de nombres y sesgaría los agregados | Alternativas consideradas | extraído | T4 |
| 3 | Es corolario de la decisión de nombres de establecimientos | Decisión vinculada | extraído | T4 |
| 4 | Fecha 2026-06-20, sesión 19; no cambió código | encabezado; Implicancia | extraído | T4 |

- Contradicciones: ninguna
- Vacíos: ninguno

## `50_documentacion/activa/decisiones/20260622_decision_cumplimiento_ley_21719.md`

- Nivel de autoridad: 2
- Vigencia: vigente
- Modo: entera (todo)
- Huella: 177651dd8da7e1a022d5e143ea8c0985
- Leído: 103 de 103 líneas
- Enmiendas o anexos al final que cambian el cuerpo: no

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | El directorio oficial crudo se dejó de versionar, porque traía un dato personal que el proyecto no usa (Ley 21.719, minimización) | Decisión adoptada; Justificación | extraído | T4, T6, T13, G9 |
| 2 | El archivo se conserva en disco y el pipeline lo lee; un clon nuevo tiene que descargarlo antes de correr | Decisión adoptada | extraído | T6, T11, T13 |
| 3 | El producto publicado lleva por establecimiento solo código, nombre, comuna y dependencia, según una auditoría por dos caminos | Hallazgo de auditoría | extraído | T4, T12, G9 |
| 4 | Descartadas: versionar una versión filtrada, por simplicidad, y mantener el archivo, porque publicaba un dato no usado | Alternativas consideradas | extraído | T4 |
| 5 | Fecha 2026-06-22, sesión 21 | encabezado | extraído | T4 |

- Contradicciones: `00_escanear_proyecto.R` afirma que todos los datos se versionan
- Vacíos: ninguno; el apartado 6 del registro no se documenta (regla del encargo)

## `50_documentacion/activa/decisiones/20260923_decision_transpilacion_en_build.md`

- Nivel de autoridad: 2
- Vigencia: vigente
- Modo: entera (todo)
- Huella: 0b9850e5b46851c27a8a0b1e4ead4538
- Leído: 34 de 34 líneas
- Enmiendas o anexos al final que cambian el cuerpo: no

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | La aplicación del motor se transpila en el build con Babel dentro del paquete `V8`; React, ReactDOM y Babel viven en `10_utils/` y se verifican por sha384 | Alternativas, opción C | extraído | T4, T5 |
| 2 | Antes el motor cargaba esas bibliotecas por red y sin red la pantalla quedaba en blanco | Contexto | extraído | T4 |
| 3 | Descartadas: transpilar a mano con Node, porque agrega un paso que puede fallar en silencio, e incrustar Babel, porque el archivo crece y el navegador transpila en cada apertura | Alternativas, opciones A y B | extraído | T4 |
| 4 | El HTML publicado no carga nada por red y abre como archivo local | Consecuencias | extraído | T4, T10 |
| 5 | Fecha 2026-09-23, sesión 31 | encabezado | extraído | T4 |

- Contradicciones: dice que `V8` y `openssl` aún no están en `renv.lock`; se comprueba contra `renv.lock`, que es lo que vale
- Vacíos: ninguno

## `50_documentacion/activa/decisiones/20260924_decision_datos_vista_trayectorias.md`

- Nivel de autoridad: 2
- Vigencia: vigente (con decisiones ampliadas después)
- Modo: entera (todo)
- Huella: d76951a793fdcb7225d943f8604b0f64
- Leído: 44 de 44 líneas
- Enmiendas o anexos al final que cambian el cuerpo: sí, una nota al inicio de D32-2 (ampliada por D35-1; el universo se mantiene)

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | D32-2, 2026-09-24, sesión 32: el referente y la nube conservan el ancla de 2014 (municipales fuera del catálogo de Servicios Locales con resultado ese año) | D32-2, Decisión y Contexto | extraído | T9, G6 |
| 2 | D32-2, alternativa descartada: quitar el ancla llevaba el referente a 1.612 establecimientos y la nube a 181 comunas, y el referente cambiaba de composición cada año, que es lo que la vista promete controlar | D32-2, Alternativa descartada | extraído | T9, G6 |
| 3 | D32-2, evidencia: el mockup nunca filtró el grupo alto; el diagnóstico B31-4 se cerró como errado | D32-2, Contexto y Decisión | extraído | T9 |
| 4 | D32-2, verificación: prueba D9 de `36_verificar_trayectorias.R`, con control positivo | D32-2, Verificación | extraído | T9, T12 |
| 5 | D32-3, 2026-09-24, sesión 32: los porcentajes de la vista se redondean en aritmética entera, con los empates hacia arriba, como REDONDEAR de Excel | D32-3, Decisión | extraído | T9 |
| 6 | D32-3, contexto y evidencia: de 68.840 cifras, 655 eran empates exactos que la coma flotante resolvía distinto en cada plataforma; con la regla, el HTML salió idéntico en las dos medidas | D32-3, Contexto y Consecuencias | extraído | T9 |
| 7 | D32-3, a cambio: 316 cifras quedan un décimo arriba del mockup, todas empates exactos | D32-3, Consecuencias | extraído | T9 |
| 8 | D32-3, alternativa descartada: conservar la coma flotante, porque el resultado cambia con la máquina, contra la política de reproducibilidad | D32-3, Alternativa descartada | extraído | T9 |
| 9 | D32-3, verificación: la prueba D13 comprueba que el orden de las filas no cambia el resultado | D32-3, Consecuencias | extraído | T9, T12 |

- Contradicciones: ninguna
- Vacíos: D32-2: qué se acepta a cambio, cómo se ajusta, qué no autoriza y pendiente derivado; D32-3: cómo se ajusta, qué no autoriza, presentación asociada y pendiente derivado

## `50_documentacion/activa/decisiones/20260924_decision_referente_traspasos.md`

- Nivel de autoridad: 2
- Vigencia: vigente (con enmiendas)
- Modo: entera (todo)
- Huella: f5658adf2a9b83c497e0f94daba70d20
- Leído: 160 de 160 líneas
- Enmiendas o anexos al final que cambian el cuerpo: sí, el apartado «Enmiendas tras el encargo» (D35-3 a D35-6) corrige las cifras y el conteo por ola de D35-1

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | D35-1, 2026-09-24, sesión 35: el referente sigue anclado en 2014, con un rótulo que dice el tamaño del grupo y cuántos tienen resultado, y una marca de ola en el año en que la serie alcanza una ola | D35-1, Decisión | extraído | T9, G6 |
| 2 | D35-1, razón de la marca: la composición del grupo cambia con cada ola, y sin la marca ese salto se leería como un cambio en el aprendizaje | D35-1, Decisión, «Marca de ola» | extraído | T9, G6 |
| 3 | D35-1, evidencia: ningún establecimiento del referente se traspasó entre 2014 y 2025; el número con resultado cambia porque la Agencia publica resultados distintos cada año | D35-1, Contexto, punto 1 | extraído | T9, G6 |
| 4 | D35-1, evidencia: con los mismos años, el grupo que queda tras la ola 2027 difiere hasta 1,1 puntos del completo, y el que queda solo con la ola 2029, 3,2 a 4,5 puntos en 4° básico Lectura | D35-1, Decisión, «Marca de ola» | extraído | T9 |
| 5 | D35-1, alternativa descartada: el referente dinámico, porque cambia de composición cada año, mueve el nivel entre 1,2 y 1,8 puntos y no aporta frente a lo que se esperaba, ya que el grupo baja solo con cada ola | D35-1, Alternativa descartada | extraído | T9, G6 |
| 6 | D35-1, no cambia el universo, la regla de filas, el redondeo ni las cifras publicadas; con datos hasta 2025 no aparece ninguna marca | D35-1, Qué no cambia | extraído | T9, G6 |
| 7 | D35-2, 2026-09-24, sesión 35: los Servicios Locales de las olas 2027 a 2029 entran como cohortes, con su itinerario siempre previo al traspaso, porque sus establecimientos existen y tienen resultados aunque el servicio no funcione | D35-2, Decisión del titular | extraído | T9, G6 |
| 8 | D35-2, reglas: una unidad por Servicio Local y año de traspaso; establecimientos municipales del directorio en sus comunas; las 36 vigentes conservan su número | D35-2, Metodología | extraído | T9 |
| 9 | D35-2, alternativa descartada: agregar las unidades al catálogo que alimenta el motor, porque el motor habría ganado territorios que nadie pidió | D35-2, Alternativa descartada | extraído | T9, G6 |
| 10 | D35-2, límite: la lista de cada unidad depende de la vigencia del directorio y se actualiza una vez al año | D35-2, «Vigencia del directorio»; Pendientes derivados, 2 | extraído | T9, T13, G6 |
| 11 | Batería: R1 a R4 para D35-1 y C1 a C5 para D35-2, cada prueba con control positivo | Batería | extraído | T9, T12 |
| 12 | D35-4, 2026-09-25, sesión 35: el referente se cuenta por ola con los establecimientos presentes en el directorio, según la comuna que les registra, y el rótulo dice cuántos se traspasan; se cuenta la presencia y no la dependencia, para que la actualización del directorio no los saque por la razón equivocada | Enmiendas, D35-4 | extraído | T9 |
| 13 | D35-4 reemplaza la regla que usaba la comuna de la última fila Simce, corrige un error propio y no cambia ninguna cifra de aprendizaje | Enmiendas, D35-4 | extraído | T9 |
| 14 | D35-6, 2026-09-25, sesión 35: «Un solo establecimiento» se marca con «†», porque el asterisco ya marca el dato preliminar | Enmiendas, D35-6 | extraído | T9, G6 |
| 15 | D35-6: la cifra de la línea con un solo establecimiento va sin atenuar y con «†», y la leyenda declara el signo | Enmiendas, D35-6 | extraído | T9, G6 |
| 16 | D35-5: la cifra dentro de la franja Elemental usa tinta oscura por contraste | Enmiendas, D35-5 | extraído | T14 |
| 17 | Pendiente derivado de D35-1: qué muestra la vista cuando el referente se acabe; se decide cuando la Agencia publique el Simce 2028 | Pendientes derivados, 1 | extraído | T9, T13 |

- Contradicciones: las cifras del cuerpo (1.299, 1.282, 475, 406 y 401; 37 unidades y 2.564 establecimientos) son de su fecha; `36_verificar_trayectorias.R` espera hoy 1.333, 1.316, 420, 481 y 408, y 34 unidades con 2.534, después de D36-1 y D37-5. El catálogo de olas que nombra D35-2 lo reemplazó D37-5. El primer pendiente habla de 5 municipales al final y D35-4, de 0
- Vacíos: D35-1: cómo se ajusta y qué no autoriza; D35-2: evidencia de la decisión del titular y qué no autoriza; D35-4: alternativas descartadas aparte de la regla anterior, qué se acepta a cambio, cómo se ajusta, qué no autoriza y pendiente derivado; D35-6: alternativas descartadas, evidencia, qué se acepta a cambio, cómo se ajusta, cómo se verifica, qué no autoriza y pendiente derivado

## `50_documentacion/activa/decisiones/20260924_decision_regla_filas_y_publicacion_trayectorias.md`

- Nivel de autoridad: 2
- Vigencia: vigente (con decisiones reemplazadas después)
- Modo: entera (todo)
- Huella: 03444e5317dd2382885c58226525c901
- Leído: 87 de 87 líneas
- Enmiendas o anexos al final que cambian el cuerpo: no (el libro marca D33-1 como superada en parte por D36-1)

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | D33-1, 2026-09-24, sesión 33: la vista aplicó la regla de filas del motor de entonces (sin marca y con al menos 10 evaluados), para que el mismo Servicio Local no mostrara cifras distintas en las dos páginas | D33-1 | extraído | T9 |
| 2 | D33-1, evidencia: excluir las filas marcadas movía 178 de 1.665 puntos del total de grupos en 1 punto o más, y 37 de los 73 cambios de 5 puntos o más caían en 2014 | D33-1, Contexto | extraído | T9 |
| 3 | D33-1: el histórico de Costa Central (paso 34) incluye las filas marcadas por una decisión del titular de la sesión 26, que esta decisión no toca | D33-1, «Precedente distinto, vigente» | extraído | T8 |
| 4 | D33-2: la vista se publica como página propia, enlazada desde el menú del motor; descartadas, la página sin enlace, porque no se encuentra, y no publicar | D33-2 | extraído | T4, T10 |
| 5 | D33-3 y D33-4: la vista adopta la identidad visual del motor, y las dos páginas pasan a la fuente institucional gobCL | D33-3; D33-4 | extraído | T4 |
| 6 | D33-6: las cifras de las notas metodológicas se calculan desde los datos, porque las escritas a mano quedaban obsoletas con cada cambio | D33-6 | extraído | T4, T8 |

- Contradicciones: D33-2 nombra la salida local `40_salidas/trayectorias.html` y el código escribe `40_salidas/trayectorias_traspasos.html`; D33-2 describe la vista como tercera entrada, y hoy el menú tiene cuatro
- Vacíos: ninguno (ninguna es ficha de la sección 9)

## `50_documentacion/activa/decisiones/20260925_decision_cierre_pendientes_v34.md`

- Nivel de autoridad: 2
- Vigencia: vigente (con enmiendas)
- Modo: entera (todo)
- Huella: 333b0fe170ceb410becb8de1f8d18671
- Leído: 174 de 174 líneas
- Enmiendas o anexos al final que cambian el cuerpo: sí, cada bloque posterior ajusta anteriores (D35-15 lo corrige D35-16)

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | D35-7: la fuente gobCL se publica incrustada y versionada aunque no hay licencia escrita que permita redistribuirla; `NOTICE` declara que no la cubre Apache 2.0 | D35-7 | extraído | T4, T13 |
| 2 | D35-8: las cifras de la línea conservan el orden de sus valores; la que no cabe se oculta y su valor sigue en el recuadro | D35-8 | extraído | T14, G4 |
| 3 | D35-9: se incrustan dos caras de gobCL con la familia propia `gobCL-sitio`, para que una instalada en el equipo no la sustituya | D35-9 | extraído | T4 |
| 4 | D35-14: el tope de 5 territorios no cambia | D35-14 | extraído | T14, G4 |
| 5 | D35-18: `suitedoc` queda fuera de `renv.lock`, porque su origen es privado y este repositorio es público | D35-18 | extraído | T5, T13 |
| 6 | D35-19: la actualización con el Simce 2026 espera la publicación de la base; mientras, los años se derivan de los archivos | D35-19 | extraído | T11, T13 |
| 7 | D35-21 (Q-82): las baterías del motor y de la vista siguen manuales y se corren antes de cada copia a `docs/` | D35-21 | extraído | T11, T12 |
| 8 | D35-22 (Q-84): 2018 y 2022, vecinos de los años sin Simce, quedan fijos en la banda de la vista, el corte de líneas del motor y el ejemplo de la nota | D35-22 | extraído | T13 |
| 9 | D35-24: generar la suite de documentación requiere npm y red | D35-24 | extraído | T5, T13 |
| 10 | D35-26 (Q-98): el paso 30 valida también la columna de dependencia del directorio | D35-26 | extraído | T12 |
| 11 | Fechas 2026-09-25 y 2026-09-26, sesión 35 | encabezado | extraído | T14 |

- Contradicciones: D35-15 estima el corte del supergrid cerca de 690 px y D35-16 lo fija en 670
- Vacíos: ninguno (ninguna es ficha de la sección 9)

## `50_documentacion/activa/decisiones/20261109_decision_inclusion_resultados_simbologia.md`

- Nivel de autoridad: 2
- Vigencia: vigente
- Modo: entera (todo)
- Huella: 2b89f14e2fd4498e379cb5941699f3d7
- Leído: 70 de 70 líneas
- Enmiendas o anexos al final que cambian el cuerpo: no

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | D36-1, 2026-11-09, sesión 36: entra al cálculo toda fila cuyos tres porcentajes existen y suman entre 99 y 101, con o sin marca de la Agencia | D36-1 §1 | extraído | T9, G6 |
| 2 | El umbral de 10 evaluados deja de ser filtro y pasa a ser una aserción que detiene el build | D36-1 §1 | extraído | T9, T12 |
| 3 | Una fila válida con marca es un resultado con simbología adicional; su motivo sale de `MOTIVOS_SIMBOLOGIA`, y un código sin motivo detiene el build | D36-1 §2 | extraído | T9, G6 |
| 4 | El motor señala con «‡» toda cifra que incorpora uno o más de esos resultados y dice cuántos establecimientos son | D36-1 §3 | extraído | T9, G4, G6 |
| 5 | Casilla de exclusión desmarcada por defecto; al marcarla se recalcula, el signo desaparece y se abre la lista con el motivo de cada uno | D36-1 §4 | extraído | T9, G4, G6 |
| 6 | Los dos CSV suman el número de establecimientos con simbología y el estado de la casilla | D36-1 §5 | extraído | T9, T10 |
| 7 | La vista aplica la regla y la nota; su casilla queda para una segunda fase | D36-1 §7 | extraído | T9, T13 |
| 8 | Contexto: el motor mostraba 54 establecimientos y 1.184 evaluados donde la página de la Agencia publica 55 y 1.194 (Costa Central, 4° básico, Lectura 2025), porque excluía toda fila con marca | D36-1, contexto | extraído | T9, G6 |
| 9 | Evidencia: 142.353 filas con resultado por estándar en las 18 bases, 2.008 de ellas con marca; las 8.216 con los tres porcentajes en 0 no son resultados y siguen fuera | D36-1, contexto | extraído | T9 |
| 10 | Descartadas: B, quitar solo el filtro de marca y mantener el umbral como filtro, porque no excluye ningún resultado válido; C, mantener la regla y explicar la diferencia, porque el motor no replicaría las cifras de la Agencia; N1 y N2, solo una nota o nota más columna, porque el titular eligió el signo con la casilla | D36-1, alternativas descartadas | extraído | T9, G6 |
| 11 | Deroga A2 opción a, el invariante 5 de `33_generar_html.R` en lo que toca a marca y umbral, y D33-1 en la regla de filas | D36-1, «Deroga» | extraído | T9 |
| 12 | Verificación: las cuatro cifras de Costa Central con y sin la casilla, y el total del país contra un recuento independiente | D36-1, «Verificación» | extraído | T9, T12 |
| 13 | D36-2: el corte 2026 del directorio quedó para un encargo propio, porque dejaba fuera de los catálogos a los Servicios Locales traspasados en 2026 | D36-1, «Directorio 2026 (D36-2)» | extraído | T9, T13 |

- Contradicciones: cuenta 2.008 filas con marca, y `36_verificar_trayectorias.R` espera 1.699 después de D37-7. Dice que el histórico queda alineado, y `34_historico_pct_adecuado_costa_central.R` no aplica la suma entre 99 y 101
- Vacíos: qué se acepta a cambio, cómo se ajusta y qué no autoriza; la justificación no va en un apartado propio: está en el contexto y en las alternativas descartadas

## `50_documentacion/activa/decisiones/20261216_decision_directorio_slep_y_olas.md`

- Nivel de autoridad: 2
- Vigencia: vigente
- Modo: entera (todo)
- Huella: 840499bfdf63cdddc2ee5adc05302729
- Leído: 41 de 41 líneas
- Enmiendas o anexos al final que cambian el cuerpo: no

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | Fecha 2026-12-16, sesión 37; decide el titular; vigente | encabezado | extraído | T9 |
| 2 | Contexto: el filtro de SLEP del motor no mostraba a los que asumen en 2027, y el calendario de traspasos cambió durante 2026 | Contexto | extraído | T9, G6 |
| 3 | D37-1: la fuente de SLEP por comuna es el directorio del 2026-11-26, y el año de traspaso es el de la columna `agno_mes_traspaso_educ`, porque registra las postergaciones; una comuna que postergó sigue con administración municipal y no se asocia a un SLEP hasta nuevo aviso | Decisiones, D37-1 | extraído | T6, T9, G6 |
| 4 | D37-2: entran al motor los SLEP traspasados hasta el año del directorio y los que se traspasan hasta el año siguiente al año en curso, que se fija a mano; la fecha del sistema solo avisa | Decisiones, D37-2 | extraído | T9, T13, G6 |
| 5 | D37-3: la vista excluye del catálogo los años de las olas por traspasar, porque las arma desde el directorio | Decisiones, D37-3 | extraído | T14 |
| 6 | D37-5: la vista toma sus olas del mismo directorio; una comuna con traspaso posterior a la última ola queda «postergada sin fecha», no forma ola y sus establecimientos siguen en el referente | Decisiones, D37-5 | extraído | T9, G6 |
| 7 | D37-5, razón de no usar la copia anterior: el otro proyecto no había actualizado su catálogo y tomaba el año de otra columna, que no refleja las postergaciones; leer el directorio aquí deja al motor y a la vista con una sola fuente | «Por qué no la copia» | extraído | T9, G6 |
| 8 | D37-6: el conteo de presentes sigue incluyendo a los postergados, y la vista los nombra aparte en el rótulo, el recuadro y la nota | Decisiones, D37-6 | extraído | T9, G6 |
| 9 | D37-6, descartadas: cambiar el conteo con un campo nuevo, porque da el mismo texto con más código, y dejar que el rótulo diga que se traspasan todos, porque sobran los postergados | Decisiones, D37-6 | extraído | T9, G6 |
| 10 | Efectos en el motor: entran 9 SLEP con traspaso 2027, en 48 comunas y con 720 establecimientos municipales; las cifras publicadas no cambian | Efectos medidos | extraído | T9 |
| 11 | Efectos en la vista: 9, 12 y 13 unidades por ola, 2.534 establecimientos por traspasar; referente de 1.333, con 1.316 presentes, 1.309 que se traspasan, 7 postergados y 17 cerrados | Efectos medidos | extraído | T9, G6 |
| 12 | Riesgos: el directorio es de una fecha, y los traspasos podían postergarse hasta un mes antes; hay una comuna con datos incoherentes que hay que confirmar con quien lo mantiene; todo año posterior a 2029 queda como postergación sin fecha | Riesgos y cómo se actualiza | extraído | T9, T13, G6 |
| 13 | Cómo se actualiza: se copia el directorio con su nombre fechado y se cambia ese nombre en tres lugares; las pruebas que fijan las olas recalculan sus esperados; `ANIO_EN_CURSO` se actualiza a mano cada año | Riesgos y cómo se actualiza | extraído | T9, T11, T13 |

- Contradicciones: ninguna dentro del registro; reemplaza la fuente del catálogo de olas de D35-2
- Vacíos: D37-1: alternativas descartadas y qué no autoriza; D37-2: alternativas descartadas, justificación de la regla del año en curso y qué no autoriza; D37-5: qué no autoriza; D37-6: qué se acepta a cambio, cómo se ajusta, qué no autoriza y pendiente derivado

## `50_documentacion/activa/decisiones/20261217_decision_simbologia_2014.md`

- Nivel de autoridad: 2
- Vigencia: vigente
- Modo: entera (todo)
- Huella: 3b9e004111ad6fa2cb0da401c0ced152
- Leído: 31 de 31 líneas
- Enmiendas o anexos al final que cambian el cuerpo: no

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | D37-7, 2026-12-17, sesión 37: la marca de simbología adicional es la de los estándares de aprendizaje si la base la trae (solo 2014) y, si no, la única que publica la Agencia | Decisiones, D37-7 | extraído | T9, G6 |
| 2 | Contexto: en 2014 la Agencia publicó dos marcas por prueba, y el motor leía la del puntaje promedio, así que marcaba resultados por estándar que la Agencia no marca | Contexto | extraído | T9, G6 |
| 3 | Descartadas: dejar la marca del puntaje, porque mantiene un signo que la Agencia no pone en los estándares, y quitar toda marca en 2014, porque no resiste una base futura con las dos | Decisiones, D37-7 | extraído | T9, G6 |
| 4 | Evidencia: en 2014 había 309 filas con la marca del puntaje y ninguna con la de estándares; el total de filas con simbología pasa de 2.008 a 1.699 y solo cambia 2014 | Contexto; Efectos medidos | extraído | T9 |
| 5 | Las cifras por defecto no cambian, porque esas filas ya entraban al cálculo; cambian el signo y lo que excluye la casilla en 2014 | Efectos medidos | extraído | T9, G6 |
| 6 | En la nota de la vista, los resultados con simbología pasan de 610 a 490, un 1,6% de los evaluados | Efectos medidos | extraído | T9 |
| 7 | Baterías después del cambio: motor 13 de 13 y vista 36 de 36, con la prueba D14 en 1.699 | Efectos medidos | extraído | T9, T12 |
| 8 | Riesgos: una base futura con las dos marcas usa la de estándares sin cambio de código; las cifras de simbología de 2014 publicadas antes quedan reemplazadas | Riesgos | extraído | T9 |
| 9 | D37-8: la nota de la tabla nombra los años de traspaso posteriores al último dato, y los textos dicen «1 comuna» en singular | Decisiones, D37-8 | extraído | T14, G4 |

- Contradicciones: ninguna; precisa el punto 2 de D36-1
- Vacíos: D37-7: cómo se ajusta, qué no autoriza y pendiente derivado

## `50_documentacion/activa/decisiones/20261218_decision_avances_y_alertas.md`

- Nivel de autoridad: 2
- Vigencia: vigente
- Modo: entera (todo)
- Huella: b5742822a0d98eefdf28421e1ca7c6a4
- Leído: 39 de 39 líneas
- Enmiendas o anexos al final que cambian el cuerpo: no

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | D37-9, 2026-12-18, sesión 37: una pestaña que orienta el apoyo y reconoce lo que mejoró | encabezado; Contexto | extraído | T9, G6, G7 |
| 2 | Percentil: posición del porcentaje en Adecuado entre los establecimientos del país del mismo grupo socioeconómico, año, nivel y prueba, con la fórmula (rango − 0,5) / n y empates promediados; se compara sin redondear y se muestra truncado | D37-9, Percentil | extraído | T9, T14, G5, G6 |
| 3 | Foco de apoyo: Lectura y Matemática bajo el percentil 20 de su grupo | D37-9, Foco de apoyo | extraído | T9, T14, G6 |
| 4 | Alertas: crítica (foco el último año y el anterior), alta (foco solo el último) y seguimiento (una sola prueba bajo el percentil 20) | D37-9, Alertas | extraído | T9, G6, G7 |
| 5 | Avances, solo en filas sin alerta y en este orden: salió del foco, subió 25 percentiles o más en las dos pruebas, y percentil 80 o más en las dos | D37-9, Avances | extraído | T9, G6 |
| 6 | Quedan fuera, con su motivo: menos de 10 evaluados el último año, sin resultado por estándar, resultado en una sola prueba, o resultado solo el año anterior | D37-9, Fuera del cálculo | extraído | T9, G6 |
| 7 | Territorios: el país, una región, un SLEP o una comuna; los tres primeros por todas las dependencias, salvo el SLEP, que usa su lista | D37-9, Territorios | extraído | T9, G4 |
| 8 | Dos excepciones a la regla de no mezclar niveles ni pruebas: «Todos» junta niveles solo en conteos, y el criterio usa las dos pruebas como condición, sin promediarlas | D37-9, Excepciones | extraído | T9, G6 |
| 9 | Las reglas viven en `10_utils/10_alertas.R`, con su prueba `.tests_alertas()`; el motor solo las muestra | D37-9, Cálculo | extraído | T8, T9, T12 |
| 10 | Frase de apoyo: el porcentaje es un punto de partida para la conversación con el equipo, no un juicio sobre el establecimiento | D37-9, Lenguaje | extraído | T9, G6, G7, G8 |
| 11 | Evidencia, Costa Central 2025: 15 de 60 establecimientos con resultado en las dos pruebas están en foco; por nivel, 24,5% y 25,0%, frente a 10,4% y 10,6% en el país; 7 quedan fuera del cálculo | Efectos medidos | extraído | T9 |
| 12 | Evidencia de las pruebas: 16 casos escritos a mano que detectan las 20 mutaciones probadas; M14 cuadra las 1.221 combinaciones de territorio y nivel | Efectos medidos | extraído | T9, T12 |
| 13 | Límites: compara posiciones, no diferencias estadísticamente significativas; falta verificar el primer año en que se aplicaron los estándares actualizados de 4° básico | Riesgos | extraído | T9, T13, G6, G8 |

- Contradicciones: ninguna
- Vacíos: alternativas descartadas de los umbrales (20, 25 y 80), con su razón, cómo se ajusta y qué se acepta a cambio más allá de los riesgos; la justificación de los umbrales no consta en este registro

