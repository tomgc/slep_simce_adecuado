# Libro de decisiones de slep_simce_adecuado

Commit base `0aaabd0`; libro del 2026-12-22. Una fila por identificador; sale de la lectura completa de los 15 registros de `50_documentacion/activa/decisiones/`. «(inferencia)» marca una relación que combina dos registros y que ninguno declara.

## Libro

| id | archivo | fecha | sesion | tipo | estado | reemplaza | reemplazada_por | vigente_en | toca | seleccionada |
|---|---|---|---|---|---|---|---|---|---|---|
| D-color-nivel | 20260611_decision_color_por_nivel.md | 2026-06-11 | 15 | interfaz | vigente | esquema «color = entidad» de v14 (reemplaza) | ninguno | «Decisión» e «Implicancia» | `33_motor_template.html`: `COLOR_ADEC`, `COLOR_ELEM`, `COLOR_INSUF` | no |
| D16-1 | 20260611_decision_licencia_apache.md | 2026-06-11 | 16 | gobernanza | vigente | ninguno | ninguno | «Decisión» | `LICENSE`, `NOTICE` y encabezado de los scripts principales | no |
| D-nombres | 20260611_decision_nombres_establecimientos.md | 2026-06-11 | 13 | gobernanza | vigente | ninguno | ninguno | encabezado, «Decisión» | popups del motor (`nom_rbd`) | no |
| sin_id:repo_publico | 20260611_decision_repo_publico.md | 2026-06-11 | 13 | gobernanza | vigente | ninguno | ninguno | encabezado, «Decisión», y «Estándar derivado» | visibilidad del repositorio completo | no |
| D-celda-unico-establecimiento | 20260620_decision_celda_unico_establecimiento.md | 2026-06-20 | 19 | gobernanza | vigente | ninguno | ninguno | «Decisión» e «Implicancia» | motor; el registro dice que no modificó código | no |
| D21-1 | 20260622_decision_cumplimiento_ley_21719.md | 2026-06-22 | 21 | gobernanza | vigente | ninguno | ninguno | §3 y §6 | `.gitignore`, `20_insumos/auxiliares/directorio_oficial_ee.csv` (fuera de git), `gobernanza_datos.md` | no |
| D31-1 | 20260923_decision_transpilacion_en_build.md | 2026-09-23 | 31 | arquitectura | vigente | carga de React y Babel por red (reemplaza) | ninguno | «Alternativas», opción C, y «Consecuencias» | `33_generar_html.R`, `33_motor_template.html`, bibliotecas de `10_utils/` | no |
| D32-2 | 20260924_decision_datos_vista_trayectorias.md | 2026-09-24 | 32 | metodologica | enmendada | diagnóstico B31-4 del traspaso v31 (corrige) | D35-1 (amplía: rótulo y marca de ola) | D32-2, «Decisión», y su nota de ampliación | `36_funciones_trayectorias.R`; D9 de `36_verificar_trayectorias.R` | sí |
| D32-3 | 20260924_decision_datos_vista_trayectorias.md | 2026-09-24 | 32 | metodologica | vigente | redondeo en coma flotante (reemplaza) | ninguno | D32-3, «Decisión» | `36_funciones_trayectorias.R`; D13 de `36_verificar_trayectorias.R` | sí |
| D35-1 | 20260924_decision_referente_traspasos.md | 2026-09-24 | 35 | metodologica | enmendada | D32-2 (amplía); D34-4 (levanta, para el rótulo y las marcas de ola) | D35-4 (corrige los conteos por ola y el rótulo) | D35-1, «Decisión», con la enmienda D35-4 | vista: leyenda del referente, notas y marcas de ola (`meta$REF`, `DATA`) | sí |
| D35-2 | 20260924_decision_referente_traspasos.md | 2026-09-24 | 35 | metodologica | superada en parte | ninguno | D37-5 (reemplaza la fuente del catálogo de olas) | D35-2, «Metodología», salvo la fuente del catálogo y los conteos, que rigen en D37-5 | `36_funciones_trayectorias.R`, `manifiesto_insumos.md`, `50_datos_versionados_autorizados.md` | sí |
| D33-1 | 20260924_decision_regla_filas_y_publicacion_trayectorias.md | 2026-09-24 | 33 | metodologica | superada en parte | inclusión previa de filas marcadas en la vista (reemplaza) | D36-1 (deroga, en la regla de filas) | D36-1, puntos 1 y 7; de D33-1 queda que la vista y el motor comparten la regla | `36_funciones_trayectorias.R`; D14 de `36_verificar_trayectorias.R` | no |
| D33-2 | 20260924_decision_regla_filas_y_publicacion_trayectorias.md | 2026-09-24 | 33 | interfaz | superada en parte | ninguno | D34-5 (corrige el nombre de la salida local; inferencia) | D33-2, «Decisión», salvo el nombre de la salida local, que rige en el traspaso v34, §8 | `docs/trayectorias.html`, menú de vistas del motor | no |
| D33-3 | 20260924_decision_regla_filas_y_publicacion_trayectorias.md | 2026-09-24 | 33 | interfaz | superada en parte | ninguno | D33-4 (reemplaza la fuente del sistema por gobCL; inferencia) | D33-3, salvo «Tipografía», que rige en D33-4 | `36_trayectorias_template.html` | no |
| D33-4 | 20260924_decision_regla_filas_y_publicacion_trayectorias.md | 2026-09-24 | 33 | interfaz | vigente | D33-3 (reemplaza la fuente del sistema por gobCL; inferencia) | ninguno | D33-4 | motor y vista, tipografía | no |
| D33-5 | 20260924_decision_regla_filas_y_publicacion_trayectorias.md | 2026-09-24 | 33 | operacion | vigente | ninguno | ninguno | D33-5, «Decisión» | lista de revisión en `50_documentacion/activa/` | no |
| D33-6 | 20260924_decision_regla_filas_y_publicacion_trayectorias.md | 2026-09-24 | 33 | arquitectura | vigente | cifras literales de las notas, copiadas del mockup (reemplaza) | ninguno | D33-6, «Decisión del asistente» | `cifras_notas()` y marcadores `__NOTA_*__` | no |
| D35-3 | 20260924_decision_referente_traspasos.md | 2026-09-25 | 35 | operacion | vigente | veredicto de FASE R del encargo `encargo_pendientes_s35.md` (corrige) | ninguno | «Enmiendas», D35-3 | criterio I-7; `32_agregar_comunal.R` | no |
| D35-4 | 20260924_decision_referente_traspasos.md | 2026-09-25 | 35 | metodologica | enmendada | D35-1 (corrige los conteos por ola y el rótulo); regla previa de `olas_referente()` (reemplaza) | D37-6 (precisa cómo se nombra a los presentes) | «Enmiendas», D35-4, con D37-6 | `meta$REF$olas`, `olas_referente()`, rótulo del referente | sí |
| D35-5 | 20260924_decision_referente_traspasos.md | 2026-09-25 | 35 | interfaz | vigente | criterio I-8 (amplía) | ninguno | «Enmiendas», D35-5 | `TINTA_SOBRE_ELEM` | no |
| D35-6 | 20260924_decision_referente_traspasos.md | 2026-09-25 | 35 | metodologica | vigente | signo «*» para un solo establecimiento (reemplaza) | ninguno | «Enmiendas», D35-6 | `ASTERISCO_UNICO` y leyenda del motor | sí |
| D35-7 | 20260925_decision_cierre_pendientes_v34.md | 2026-09-25 | 35 | gobernanza | vigente | ninguno | ninguno | D35-7 | `NOTICE` y fuentes gobCL | no |
| D35-8 | 20260925_decision_cierre_pendientes_v34.md | 2026-09-25 | 35 | interfaz | vigente | regla de choque de M2 y R-51 (reemplaza) | ninguno | D35-8 | cifras de la sparkline del motor | no |
| D35-9 | 20260925_decision_cierre_pendientes_v34.md | 2026-09-25 | 35 | interfaz | vigente | peso declarado de la cara Heavy (corrige) | ninguno | D35-9 | familia incrustada `gobCL-sitio` | no |
| D35-10 | 20260925_decision_cierre_pendientes_v34.md | 2026-09-25 | 35 | operacion | vigente | criterio A3 de los encargos de la sesión 35 (reemplaza) | ninguno | D35-10 | capturas de referencia de la vista | no |
| D35-11 | 20260925_decision_cierre_pendientes_v34.md | 2026-09-25 | 35 | interfaz | vigente | ninguno | ninguno | D35-11 | tooltip, botones y centrado; sin cambios de código | no |
| D35-12 | 20260925_decision_cierre_pendientes_v34.md | 2026-09-25 | 35 | interfaz | vigente | ninguno | ninguno | D35-12 | sparkline y marco de ejes de la vista; sin cambios de código | no |
| D35-13 | 20260925_decision_cierre_pendientes_v34.md | 2026-09-25 | 35 | operacion | vigente | ninguno | ninguno | D35-13 | PNG exportado, centrado óptico y `validar_portabilidad()` | no |
| D35-14 | 20260925_decision_cierre_pendientes_v34.md | 2026-09-26 | 35 | interfaz | vigente | ninguno | ninguno | D35-14 | `MAX_ENTIDADES`, `ANCHO_PLANO_MIN` | no |
| D35-15 | 20260925_decision_cierre_pendientes_v34.md | 2026-09-26 | 35 | interfaz | enmendada | ninguno | D35-16 (corrige la estimación del corte del supergrid) | D35-15, con el corte de D35-16 | `rebuild()`, `--supergrid-col-min` | no |
| D35-16 | 20260925_decision_cierre_pendientes_v34.md | 2026-09-26 | 35 | interfaz | vigente | D35-15 (corrige la estimación del corte del supergrid) | ninguno | D35-16 | corte del supergrid y `--supergrid-col-min` | no |
| D35-17 | 20260925_decision_cierre_pendientes_v34.md | 2026-09-26 | 35 | operacion | vigente | ninguno | ninguno | D35-17 | ramas del repositorio | no |
| D35-18 | 20260925_decision_cierre_pendientes_v34.md | 2026-09-26 | 35 | arquitectura | vigente | ninguno | ninguno | D35-18 | `renv.lock` | no |
| D35-19 | 20260925_decision_cierre_pendientes_v34.md | 2026-09-26 | 35 | operacion | vigente | ninguno | ninguno | D35-19 | años derivados de los archivos; `manifiesto_insumos.md` | no |
| D35-20 | 20260925_decision_cierre_pendientes_v34.md | 2026-09-26 | 35 | operacion | vigente | D32-5 (reemplaza; inferencia) | ninguno | D35-20 | `CLAUDE.md` local sin versionar | no |
| D35-21 | 20260925_decision_cierre_pendientes_v34.md | 2026-09-26 | 35 | operacion | vigente | ninguno | ninguno | D35-21 | `renv.lock`, `ANIOS_SIN_SIMCE`, `documentar.R` y las dos baterías | no |
| D35-22 | 20260925_decision_cierre_pendientes_v34.md | 2026-09-26 | 35 | operacion | enmendada | ninguno | D35-24 (amplía la autorización sobre «Últimos cambios»; inferencia) | D35-22, con Q-88 de D35-24 | banda de años de la vista, corte de líneas del motor y `CLAUDE.md` | no |
| D35-23 | 20260925_decision_cierre_pendientes_v34.md | 2026-09-26 | 35 | operacion | vigente | ninguno | ninguno | D35-23 | ninguno: registra una revisión aprobada | no |
| D35-24 | 20260925_decision_cierre_pendientes_v34.md | 2026-09-26 | 35 | operacion | vigente | D35-22 (amplía la autorización sobre «Últimos cambios»; inferencia) | ninguno | D35-24 | suite, `README.md`, comentarios de los pasos 31 y 32 y `CLAUDE.md` | no |
| D35-25 | 20260925_decision_cierre_pendientes_v34.md | 2026-09-26 | 35 | operacion | vigente | ninguno | ninguno | D35-25 | `.Renviron.example`, `README.md`, `publicacion_github_pages.md` y comentarios de scripts | no |
| D35-26 | 20260925_decision_cierre_pendientes_v34.md | 2026-09-26 | 35 | operacion | vigente | ninguno | ninguno | D35-26 | `README.md`, `.Renviron.example` y la validación de `COD_DEPE` en el paso 30 | no |
| D35-27 | 20260925_decision_cierre_pendientes_v34.md | 2026-09-26 | 35 | operacion | vigente | ninguno | ninguno | D35-27 | protocolo de portabilidad de la cartera y `50_locale_utf8.md` | no |
| D36-1 | 20261109_decision_inclusion_resultados_simbologia.md | 2026-11-09 | 36 | metodologica | enmendada | D33-1 (deroga, en la regla de filas); A2 opción a, `referencia_glosas_simce.md` (deroga); invariante 5 de `33_generar_html.R` (deroga, en la marca y el umbral) | D37-7 (precisa qué marca define la simbología adicional) | D36-1, puntos 1 a 7, con D37-7 para el punto 2 | `SUMA_NIVELES_MIN`, `SUMA_NIVELES_MAX`, `UMBRAL_EVALUADOS`, `MOTIVOS_SIMBOLOGIA`; pasos 31, 32, 33 y 36 | sí |
| D36-2 | 20261109_decision_inclusion_resultados_simbologia.md | 2026-11-09 | 36 | operacion | vigente | ninguno | ninguno | párrafo «Directorio 2026 (D36-2)» | corte del directorio oficial; `ANIO_DATOS_VIGENTE` | no |
| D37-1 | 20261216_decision_directorio_slep_y_olas.md | 2026-12-16 | 37 | metodologica | vigente | ninguno | ninguno | «Decisiones», D37-1 | `30_construir_auxiliares.R`; directorio de SLEP por comuna del 2026-11-26 | sí |
| D37-2 | 20261216_decision_directorio_slep_y_olas.md | 2026-12-16 | 37 | metodologica | vigente | regla prospectiva previa del filtro SLEP, que tomaba solo el año siguiente al del directorio oficial (reemplaza) | ninguno | «Decisiones», D37-2 | `ANIO_EN_CURSO` y `ANIO_DATOS_VIGENTE` en `30_construir_auxiliares.R` | sí |
| D37-3 | 20261216_decision_directorio_slep_y_olas.md | 2026-12-16 | 37 | arquitectura | vigente | ninguno | ninguno | «Decisiones», D37-3 | paso 36 y su batería; `sleps_chile.parquet` | no |
| D37-4 | 20261216_decision_directorio_slep_y_olas.md | 2026-12-16 | 37 | operacion | vigente | `listado_slep_2026.xlsx` como insumo (reemplaza) | ninguno | «Decisiones», D37-4 | insumos auxiliares, `50_datos_versionados_autorizados.md` y `manifiesto_insumos.md` | no |
| D37-5 | 20261216_decision_directorio_slep_y_olas.md | 2026-12-16 | 37 | metodologica | vigente | D35-2 (reemplaza la fuente del catálogo de olas) | ninguno | «Decisiones», D37-5 | `ARCHIVO_OLAS` y `leer_olas_directorio()` en `36_funciones_trayectorias.R` | sí |
| D37-6 | 20261216_decision_directorio_slep_y_olas.md | 2026-12-16 | 37 | metodologica | vigente | D35-4 (precisa cómo se nombra a los presentes) | ninguno | «Decisiones», D37-6 | rótulo, tooltip y nota del referente en la vista | sí |
| D37-7 | 20261217_decision_simbologia_2014.md | 2026-12-17 | 37 | metodologica | vigente | D36-1 (precisa qué marca define la simbología adicional) | ninguno | «Decisiones», D37-7 | `31_leer_normalizar.R`, columna `marca` | sí |
| D37-8 | 20261217_decision_simbologia_2014.md | 2026-12-17 | 37 | interfaz | vigente | textos del motor sobre los SLEP por traspasar (corrige) | ninguno | «Decisiones», D37-8 | notas, selector y supergrid del motor | no |
| D37-9 | 20261218_decision_avances_y_alertas.md | 2026-12-18 | 37 | metodologica | vigente | ninguno | ninguno | «Decisión D37-9» | `10_utils/10_alertas.R` y pestaña `#alertas` del motor | sí |

## Cobertura

- Identificadores citados en el backlog y en los traspasos: 123
- Con registro: 49. Citados sin registro: D-s24-1, D-s24-2, D-s24-3, D-s25-1, D-s25-2, D-s25-3, D-s25-4, D-s26-1, D-s26-2, D-s26-3, D-s26-4, D-s26-5, D-s27-1, D-s27-2, D-s28-1, D-s28-2, D-s28-3, D-s28-4, D-s28-5, D-s28-6, D-s30-1, D-s30-2, D-s30-3, D-s30-4, D-s30-5, D-s30-6, D15-2, D15-3, D16-2, D16-3, D17-1, D17-2, D17-3, D17-4, D18-1, D19-2, D19-3, D19-4, D20-2, D20-3, D22-1, D23-1, D29-1, D29-2, D29-3, D29-4, D29-5, D29-6, D31-2, D31-3, D31-4, D31-5, D32-1, D32-4, D32-5, D33-7, D34-1, D34-2, D34-3, D34-4, D34-5, D36-10, D36-11, D36-12, D36-13, D36-14, D36-15, D36-16, D36-3, D36-4, D36-5, D36-6, D36-7, D36-8
- Identificadores con formato distinto del habitual: D-color-nivel, D-nombres, D-celda-unico-establecimiento, los de forma D-sNN-N (sesiones 24 a 30) y sin_id:repo_publico (puesto por este libro)
- Equivalencias: D15-1 = D-color-nivel (20260611_decision_color_por_nivel.md, «Referencia»; backlog 95); D20-1 = D-celda-unico-establecimiento (traspaso v20, §8; backlog 106); D19-1 = D-celda-unico-establecimiento (traspaso v19, §8; confirmada por el titular el 2026-12-22)
- Metodológicas no seleccionadas: D33-1 (su regla de filas la derogó D36-1, que la reemplaza en la vista)

## Decisiones citadas sin registro que cambian una cifra

Candidatas a que el equipo pida un registro. Salen de lo que dicen el backlog y los traspasos, no de un registro de decisión.

| id | Qué dice la cita | Fuente |
|---|---|---|
| D29-1 | El panorama combina los cinco grupos socioeconómicos en una sola distribución; se descartó segmentar por grupo porque responde otra pregunta | traspaso v29, §8; backlog 159 |
| D-s30-1 | La vista no muestra margen de error: el instrumento no correspondía al dato | traspaso v30, D-s30-1; backlog 185 |
| D-s30-2 | La vista no descuenta la tendencia nacional; la comparación con el referente la hace el lector | traspaso v30, D-s30-2; backlog 185 |
| D-s30-3 | El desglose por grupo se declara y no se fuerza a sumar el total, porque la Agencia clasifica por nivel | traspaso v30, D-s30-3 |
| D-s30-4 | Una unidad sin dato se queda en su última posición medida, con contorno punteado; se descartó interpolar | traspaso v30, D-s30-4 |
| D17-1 | El corte de traspaso se dibuja solo para los Servicios Locales ya traspasados | traspaso v17, D17-1; backlog 99 |
| D36-13 | El modal de simbología ubica cada resultado con la comuna, la dependencia y el grupo de su fila Simce | traspaso v36, D36-13; backlog 262 |
| D36-14 | El popup «ver establecimientos» sigue con el directorio vigente, y no la regla de pertenencia de las cifras | traspasos v36, D36-14, y v37, pendiente E3 |
| D-s26-1, D-s26-2 y D-s26-3 | Universo, ponderación por evaluados e inclusión de filas marcadas del histórico del paso 34, producto fuera de esta generación | traspaso v26, D-s26-1 a D-s26-3; backlog 131 |

## Confirmación del equipo

- Estado: confirmado con cambios, por el titular
- Fecha: 2026-12-22
- D33-1 queda superada en parte: sí.
- D19-1 es la misma decisión que `D-celda-unico-establecimiento`: sí. El registro dice que formaliza el cierre de la sesión 19, y el traspaso v19 (§8, D19-1) lo dejó pendiente de formalizar. El cambio está en «Cobertura».

## Hallazgos

- D33-2 dice que la salida local de la vista pasa a `40_salidas/trayectorias.html`; el código escribe `40_salidas/trayectorias_traspasos.html` (`36_generar_trayectorias.R`, `RUTA_SALIDA_TRAY`), como fijó D34-5 en el traspaso v34. Vale el código; el registro no trae la corrección.
- El encabezado de `20260924_decision_regla_filas_y_publicacion_trayectorias.md` atribuye código a «D33-1 y D33-8», y el archivo no trae ningún apartado D33-8.
- D21-1 acepta el residual del historial y se declara revisable (§6). Dos hechos posteriores no están en el registro: el historial de `main` se reescribió dos veces (backlog 261), y la entrada en vigor de la Ley 21.719 que el propio registro fecha en diciembre de 2026 (§1). El archivo de datos sigue alcanzable desde `main` (`git log` sobre su ruta). La decisión es del titular; no se cambió su estado.
- D31-1 dice que `V8` y `openssl` no están en `renv.lock`; hoy están (`renv.lock`), por lo que decidió D35-18. El registro no lo anota.
- D36-1 deroga D33-1 «en lo que toca a la regla de filas», que es casi todo su contenido: aquí va como superada en parte por el texto literal, y no como superada.
- D36-2 dice que el directorio 2026 va «en un encargo propio»; el traspaso v36 (D36-2) y el v37 (pendiente 5) dicen que entra junto con el Simce 2026. No se contradicen en el fondo, pero solo los traspasos dan la condición.
- Las cifras de establecimientos de D35-1, D35-2 y D35-4 (referente, olas y unidades futuras) son anteriores a D36-1 y a D37-5, que las cambian (`20261216_decision_directorio_slep_y_olas.md`, «Efectos medidos»): G2 debe tomarlas del código o de D37-5 y D37-6, no de D35.
- El encabezado de `20260924_decision_referente_traspasos.md` dice «Reemplaza: D32-2» y, en la misma oración, que su regla de universo «sigue vigente y se amplía aquí»; D32-2 anota que está «ampliada». Vale la ampliación: D32-2 va como enmendada y no como superada.
- `D-celda-unico-establecimiento` lleva fecha 2026-06-20 y dice que el cierre se tomó en la sesión 19, cuyo traspaso (v19) es del 2026-06-19; el traspaso v20 lo registra como D20-1. Se conserva la fecha del registro.
- D19-1 (traspaso v19, §8) describe el mismo cierre que formaliza `D-celda-unico-establecimiento`, pero ninguna fuente los iguala por su identificador: el titular confirmó la equivalencia el 2026-12-22.
- El criterio de tipo deja fuera de «metodologica» lo que cambia el dibujo de una cifra sin cambiar qué cuenta ni qué signo lleva (D-color-nivel, D35-5, D35-8). La plantilla no fija ese límite.
- `gobernanza_datos.md` describe como producto publicado solo `docs/index.html` (§1.2 y §4); la vista `docs/trayectorias.html` se publica desde D33-2.
- La plantilla del libro no prevé una decisión corregida por otra que vive solo en un traspaso (D33-2 con D34-5, D35-1 con D34-4): se nombra sin recíproca.
