# Fichas de lectura: registros

Commit base `a0403e7`. Una ficha por documento, con la forma de la plantilla del sistema.

## `README.md`

- Nivel de autoridad: 2
- Vigencia: vigente
- Modo: entera (todo)
- Huella: c087a1f51295040f772379ccd96fff69
- Leído: 365 de 365 líneas
- Enmiendas o anexos al final que cambian el cuerpo: sí, «Portabilidad cross-OS» completa «Cómo correr en una máquina nueva»

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | Dos productos HTML autónomos, que el pipeline escribe en `40_salidas/` y se publican en `docs/`: el motor (con «Avances y alertas») y la vista de trayectorias | encabezado | extraído | T0, T1, T10, G0, G1 |
| 2 | GitHub Pages sirve `docs/` en la dirección pública del sitio | encabezado | extraído | T10, G3, G10 |
| 3 | Pila: R con `renv`, `readxl`, `arrow`, `dplyr`, `tidyr`, `purrr`, `here`, `jsonlite`; React y ReactDOM 18.3.1, D3 v7.9.0 y pako 2.1.0; Babel 7.29.0 en `V8`; `chromote` y Chrome para las baterías | Stack | extraído | T5 |
| 4 | Los xlsx Simce vienen del portal público de la Agencia y se versionan; no hace falta configurar rutas | Datos de entrada | extraído | T6, T11, G3 |
| 5 | El directorio oficial no se versiona y se descarga del portal de datos abiertos del Ministerio; sin él fallan los pasos 30 y 31 | Datos de entrada; Cómo correr, 3 | extraído | T6, T11, T13 |
| 6 | Pasos para una máquina nueva: clonar, abrir el proyecto, copiar la línea `LANG`, colocar el directorio, restaurar paquetes, correr `00_build.R`, correr las dos baterías y copiar las salidas a `docs/` | Cómo correr en una máquina nueva | extraído | T11 |
| 7 | Reglas de cálculo: porcentaje ponderado por evaluados, regla de inclusión, segmentación por grupo socioeconómico, y no mezclar pruebas ni niveles en el motor, con las excepciones de D37-9 | Reglas de cálculo | extraído | T1, T9, T14, G5 |
| 8 | El panorama combina los cinco grupos y la vista ofrece «Todos los grupos» y una serie que combina niveles y pruebas | Reglas de cálculo | extraído | T9, G5 |
| 9 | La dependencia es la vigente aplicada a toda la serie; las cifras previas al traspaso no son atribuibles al SLEP | Reglas de cálculo, «Clasificación de dependencia» | extraído | T13, T14, G5, G6 |
| 10 | Esquemas de `simce_rbd.parquet` y `simce_comunal.parquet`, con sus columnas y notas | Esquemas de datos | extraído | T14 |
| 11 | El código va bajo Apache 2.0 y los datos, bajo las condiciones de la Agencia | Licencia | extraído | T4, T6 |
| 12 | `validar_portabilidad()` comprueba el ancla, la locale, `renv.lock` y la raíz, y corre al comienzo del build | Portabilidad, «Validación del entorno» | extraído | T11, T12 |
| 13 | Requisitos del sistema: Git, R 4.5 (el lock registra 4.5.2), Positron recomendado y Chrome para las baterías; el repositorio se clona fuera de una carpeta sincronizada con la nube | Portabilidad, «Matriz» y «Configuración» | extraído | T5, T11 |
| 14 | No hay variable de entorno que declarar para los datos: la raíz es el propio repositorio | Portabilidad, 3 | extraído | T6, T11 |

- Contradicciones: titula con el slug del repositorio, y las dos páginas muestran «Motor de comparación Simce»
- Vacíos: qué nombre queda para los documentos

## `NOTICE`

- Nivel de autoridad: 2
- Vigencia: vigente
- Modo: entera (todo)
- Huella: 3a4e21ed8269b92255f38694615975cc
- Leído: 65 de 65 líneas
- Enmiendas o anexos al final que cambian el cuerpo: sí, la sección «Tipografía» precisa el alcance de la licencia

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | La licencia Apache 2.0 cubre solo el código; los datos se rigen por las condiciones de la Agencia | Alcance de la licencia | extraído | T4, T5, T6 |
| 2 | Componentes de terceros con su licencia: D3.js, pako y React | Componentes de terceros | extraído | T5 |
| 3 | La tipografía gobCL no la cubre la licencia del proyecto; quien reutilice el código debe obtenerla de su fuente oficial o reemplazarla | Tipografía | extraído | T4, T5, T13 |

- Contradicciones: dice que las condiciones de la Agencia prohíben identificar establecimientos por nombre, y la decisión de nombres acota esa regla a las bases por estudiante, que el proyecto no usa
- Vacíos: Babel va vendorizado en `10_utils/` y `NOTICE` no lo lista entre los componentes de terceros

## `.Renviron.example`

- Nivel de autoridad: 1
- Vigencia: vigente
- Modo: entera (todo)
- Huella: 9706173a59cae092a24ce95fa3af4a23
- Leído: 17 de 17 líneas
- Enmiendas o anexos al final que cambian el cuerpo: no

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | Trae solo la línea `LANG`, para que R arranque con locale UTF-8; se copia al archivo de configuración del usuario, que nunca se versiona | todo el archivo | extraído | T5, T11 |
| 2 | No hay raíz de datos que declarar: los insumos viven en el repositorio | comentario inicial | extraído | T6, T11 |

- Contradicciones: ninguna
- Vacíos: ninguno

## `renv.lock`

- Nivel de autoridad: 1
- Vigencia: vigente
- Modo: parte (por comando: versión de R y lista de paquetes con su versión)
- Huella: e6323bf2d0fb341589c4ce8a19b74636
- Leído: 71 de 2208 líneas
- Enmiendas o anexos al final que cambian el cuerpo: no

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | R 4.5.2 y repositorio CRAN | bloque `R` | medido | T5 |
| 2 | 57 paquetes con versión fija; entre ellos arrow 24.0.0, chromote 0.5.1, dplyr 1.2.0, fs 2.1.0, here 1.0.1, jsonlite 2.0.0, openssl 2.4.2, openxlsx 4.2.8.1, purrr 1.0.4, readr 2.1.5, readxl 1.4.5, renv 1.1.4, stringr 1.5.1, tidyr 1.3.1 y V8 8.2.0 | bloque `Packages` | medido | T5 |
| 3 | `suitedoc` no figura (D35-18) | bloque `Packages` | medido | T5 |

- Contradicciones: D31-1 dice que `V8` y `openssl` aún no están en el lock; hoy están
- Vacíos: ninguno

## `50_documentacion/activa/ESTADO.md`

- Nivel de autoridad: 2
- Vigencia: vigente
- Modo: entera (todo)
- Huella: 0e44cface592788556928bfe51c65968
- Leído: 25 de 25 líneas
- Enmiendas o anexos al final que cambian el cuerpo: no

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | Proyecto activo, en la sesión 37, con última actividad el 2026-12-18 | encabezado | extraído | T0, G0 |
| 2 | Declara que no maneja datos sensibles | encabezado, `maneja_sensibles` | extraído | T0, T6 |
| 3 | Insumos verificados el 2026-12-18 | encabezado, `insumos_verificados` | extraído | T6 |
| 4 | Todo lo de la sesión 37 está publicado y verificado por hash | En que vamos | extraído | T10 |
| 5 | Próximo paso: ordenar el repositorio, regenerar la suite, retirar `dim_slep_comunas.csv` y poner al día los textos de la marca de la Agencia | Próximo paso | extraído | T13 |
| 6 | El Simce 2026 y el directorio 2026 esperan su publicación | Bloqueantes | extraído | T13, G9 |

- Contradicciones: su nombre es una descripción larga, distinta del nombre visible del sitio
- Vacíos: no trae la fase del proyecto

## `50_documentacion/traspasos/traspaso_cierre_v37.md`

- Nivel de autoridad: 2
- Vigencia: vigente
- Modo: entera (todo)
- Huella: 9dfacf124286be43f0717f0db3626e1c
- Leído: 327 de 327 líneas
- Enmiendas o anexos al final que cambian el cuerpo: no

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | Cierre de la sesión 37, 2026-12-18; `main` publicado en `e38dcde` | §1 | extraído | T0, T10, T12 |
| 2 | Última corrida registrada: `00_build.R` con código 0; batería del motor 16 de 16; de la vista 36 de 36; `.tests_agregar_ponderado()` 9 de 9; `.tests_alertas()` 16 de 16 | §3, «Qué funciona» | extraído | T12 |
| 3 | El sitio publicado sirve los dos archivos iguales a `docs/`, comprobado por huella | §3, «Qué funciona» | extraído | T10 |
| 4 | Límites de la interfaz: a 375 px el menú fijo ocupa unos 170 px, y el recuadro del gráfico de «Avances y alertas» no se probó con toque en iOS | §3, «Qué no funciona o queda a medias» | extraído | T13 |
| 5 | El CSV de «Avances y alertas» escribe los porcentajes sin signo, igual que el del motor; falta que el titular confirme esa excepción | §3; §11, duda 2 | extraído | T13 |
| 6 | El motor suma 9 SLEP con traspaso 2027 y la pestaña «Avances y alertas»; las olas pasan a 9, 12 y 13 unidades | §3, «Delta respecto de v36» | extraído | T2 |
| 7 | Pages exige el repositorio público: si pasa a privado, el sitio se apaga sin aviso | §7, A37-4 | extraído | T11, T13 |
| 8 | Descartado en D37-9: calcular en el navegador y usar «peor situación» | §8, D37-9 | extraído | T9 |
| 9 | Constantes de «Avances y alertas»: `ALERTAS_P_FOCO` 0,20, `ALERTAS_P_SOBRE` 0,80 y `ALERTAS_SALTO` 0,25; `ANIO_EN_CURSO` 2026 | §9 | extraído | T8, T9 |
| 10 | Pendiente: ordenar el repositorio y la suite (`dim_slep_comunas.csv` sin uso, textos de la suite desactualizados) | §11, 1 | extraído | T13 |
| 11 | Pendiente D36-14: la lista «ver establecimientos» usa el directorio vigente y no muestra un establecimiento cerrado que sí cuenta en las cifras | §11, 2; Deuda técnica | extraído | T13, G8 |
| 12 | Pendiente: Simce 2026 con el directorio 2026, a la espera de la publicación | §11, 5 | extraído | T13, G9 |
| 13 | Pendiente: una comuna con datos incoherentes en el directorio de SLEP, por confirmar con quien lo mantiene | §11, 6 | extraído | T13 |
| 14 | Las baterías siguen siendo manuales antes de publicar, y la del motor tarda 126 segundos | §11, Deuda técnica | extraído | T12, T13 |
| 15 | Siguen pendientes el fin del referente y la actualización anual del directorio | §11, 9 | extraído | T13 |
| 16 | Una auditoría de una rama remota (2026-10-02) no está en `main` y su contraste es una duda abierta del titular | §3; §11, duda 4 | extraído | T12, T13 |

- Contradicciones: ninguna
- Vacíos: ninguno

## `50_documentacion/activa/backlog_acumulativo.md`

- Nivel de autoridad: 2
- Vigencia: vigente
- Modo: parte (objetivo, nota metodológica, clasificación y tabla de sesiones; el detalle, por búsqueda de cada entrada que se cita)
- Huella: 8f5d413760c27b3ebd21e86763701e45
- Leído: 173 de 569 líneas
- Enmiendas o anexos al final que cambian el cuerpo: no

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | Objetivo: motor interactivo de los resultados Simce por estándares de aprendizaje, en un HTML autónomo publicado, que contrasta hasta cinco territorios en series por grupo socioeconómico | Objetivo del proyecto | extraído | T1, G1 |
| 2 | Lo usa el Área de Monitoreo y Seguimiento del SLEP Costa Central, y su publicación es abierta; en desarrollo desde mayo de 2026 | Objetivo del proyecto | extraído | T0, T1, T2, G1 |
| 3 | Un cambio es una solicitud distinguible del titular, no las acciones técnicas que la implementan | Nota metodológica | extraído | T2 |
| 4 | 285 cambios en 37 sesiones: 104 de interfaz, 67 de documentación, 43 de gobernanza y despliegue, 27 de pipeline, 16 de deuda técnica, 15 de infraestructura y 13 de datos | Clasificación temática | extraído | T2 |
| 5 | Foco de cada sesión y número de cambios | Resumen estadístico por sesión | extraído | T2 |
| 6 | El detalle numerado es la fuente canónica de los conteos | Nota metodológica | extraído | T2, T15 |

- Contradicciones: el objetivo describe un solo HTML, y desde la sesión 34 el producto son dos páginas
- Vacíos: la mayoría de las sesiones no registra con qué modelo se trabajó (no se documenta)

## `50_documentacion/activa/gobernanza_datos.md`

- Nivel de autoridad: 2
- Vigencia: vigente
- Modo: entera (todo)
- Huella: e84e49ac4e2cbaf736a88edc252fa9ec
- Leído: 129 de 129 líneas
- Enmiendas o anexos al final que cambian el cuerpo: sí, el apartado 8 fija el estado de cumplimiento al 2026-06-22

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | El proyecto trata resultados por establecimiento, comuna, SLEP, región y país; no trata datos por estudiante | §1 | extraído | T1, T6, G1, G3, G9 |
| 2 | Insumos con su origen y clasificación: los xlsx Simce (Agencia, públicos), la caracterización de establecimientos (interna), el directorio de SLEP por comuna y el directorio oficial (Ministerio, públicos) | §1.1 | extraído | T6 |
| 3 | El directorio oficial trae un dato personal que el proyecto no usa ni publica | §1.1; §2 | extraído | T6 |
| 4 | El producto publicado lleva por establecimiento solo código, nombre, comuna y dependencia; ningún dato personal cruza al producto | §1.2 | extraído | T6, T10, G9 |
| 5 | El nombre del establecimiento no es dato personal: es el nombre oficial de la institución | §2 | extraído | T6, G9 |
| 6 | Base de licitud: datos públicos de fuente oficial y agregación estadística institucional de interés público | §3 | extraído | T6 |
| 7 | No se versionan el directorio oficial, los intermedios ni el HTML de `40_salidas/` | §4 | extraído | T6, T10 |
| 8 | Los datos se conservan mientras el proyecto esté activo; el directorio local se reemplaza en cada actualización anual | §6 | extraído | T6, T13 |
| 9 | Ante un incidente: despublicar o dejar de versionar, evaluar, remediar y registrar | §7 | extraído | T6 |

- Contradicciones: nombra solo `docs/index.html` como producto publicado, y hoy también se publica `docs/trayectorias.html`
- Vacíos: ninguno; el apartado 8.1 no se documenta (regla del encargo)

## `50_documentacion/activa/manifiesto_insumos.md`

- Nivel de autoridad: 2
- Vigencia: vigente
- Modo: entera (todo)
- Huella: 67fb6e6fe6d9fcec44bd258210d371dc
- Leído: 119 de 119 líneas
- Enmiendas o anexos al final que cambian el cuerpo: sí, «Política de versionado» fija la regla para un año nuevo

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | Nombre de los xlsx Simce: nivel, año y estado (final o preliminar), sin tildes ni variantes | Convención canónica | extraído | T6, T11 |
| 2 | 18 archivos, nueve años por nivel (2014 a 2018 y 2022 a 2025), todos finales | Archivos esperados | extraído | T6, G2, G3 |
| 3 | 2019, 2020 y 2021 sin Simce, por el estallido social y la pandemia | Años ausentes | extraído | T6, T14, G5 |
| 4 | Cuando llega la base final de un año, el preliminar sale de los insumos y el asterisco desaparece solo; la base final de 2025 no cambió ningún dato respecto de la preliminar | Convención canónica | extraído | T6, T11 |
| 5 | Las glosas oficiales de la Agencia van en `20_insumos/auxiliares/glosas_simce_consolidado_simce.xlsx` | Glosas oficiales | extraído | T6 |
| 6 | El directorio de SLEP por comuna tiene 346 filas; el año de traspaso sale de la columna que registra las postergaciones; lo leen los pasos 30 y 36 | Directorio de SLEP por comuna | extraído | T6, T9, G3 |
| 7 | `dim_slep_comunas.csv` sigue versionado y sin uso desde D37-5 | Catálogo de olas de traspaso | extraído | T6, T13 |
| 8 | Un año nuevo entra con sus dos xlsx, sin editar código, porque el paso 31 deriva los años de los nombres | Política de versionado | extraído | T11, T13 |

- Contradicciones: ninguna
- Vacíos: ninguno

## `50_documentacion/activa/referencia_glosas_simce.md`

- Nivel de autoridad: 2
- Vigencia: vigente (con una regla reemplazada: la opción a de A2, por D36-1)
- Modo: entera (todo)
- Huella: da3afc343c15fe6d07f88b515766a5e3
- Leído: 229 de 229 líneas
- Enmiendas o anexos al final que cambian el cuerpo: sí, el último párrafo resuelve A2 con D36-1

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | R1: el grupo socioeconómico es el de cada año, nivel y establecimiento; no se imputa ni se promedia | §3, R1 | extraído | T9, T14, G5 |
| 2 | R2: la serie tiene una interrupción entre 2019 y 2021, y los gráficos muestran ese espacio | §3, R2 | extraído | T14, G5 |
| 3 | A1: la base de 4° básico 2018 trae sufijos de 2° medio, que el paso 31 reescribe | §4, A1 | extraído | T6, T8, T12 |
| 4 | A3: tres bases traen el código de comuna en un formato no canónico, y el paso 31 lo recupera del directorio oficial; asume que un establecimiento no cambia de comuna | §4, A3 | extraído | T6, T8, T13 |
| 5 | A4: los códigos de las comunas de Ñuble anteriores a 2018 se llevan al código actual en todos los años, para no cortar las series | §4, A4 | extraído | T6, T8, T13 |
| 6 | A2: la marca específica de los estándares solo existe en 2014; D36-1 derogó su uso como filtro | §4, A2 | extraído | T9 |
| 7 | La glosa se estabiliza en 66 variables por base desde 2022 | §2 | extraído | T6 |

- Contradicciones: R3 dice que 2025 es preliminar, y `manifiesto_insumos.md` y ESTADO registran la base final de 2025; vale el manifiesto. A2 queda además precisada por D37-7, que el documento no menciona
- Vacíos: ninguno

## `50_documentacion/activa/publicacion_github_pages.md`

- Nivel de autoridad: 2
- Vigencia: vigente
- Modo: entera (todo)
- Huella: 2fdb2d0f47ebf2ed6f3e4eb87bdc470a
- Leído: 107 de 107 líneas
- Enmiendas o anexos al final que cambian el cuerpo: no

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | GitHub Pages sirve `docs/` desde `main`: `docs/index.html` es copia de la salida del paso 33 y `docs/trayectorias.html`, de la del paso 36 | Qué se publica | extraído | T3, T10, T11 |
| 2 | El motor enlaza a la vista y la vista vuelve al motor, y ninguna carga nada por red | Qué se publica | extraído | T3, T10 |
| 3 | Antes de cada copia, las dos baterías deben terminar con código 0 | Gobernanza | extraído | T11, T12 |
| 4 | Antes de cada republicación se verifica que cada página lleve solo datos agregados públicos | Gobernanza | extraído | T6, T11 |
| 5 | Procedimiento: build, baterías, copia íntegra, comprobar que no hay cargas por red, revisar qué entra al commit, y publicar | Procedimiento de republicación | extraído | T11 |
| 6 | Validación posterior: seis comprobaciones en el sitio, entre ellas la igualdad por huella con `docs/` | Validación post-publicación | extraído | T11, T12 |
| 7 | Optimización pendiente: separar los datos del HTML para aligerar la carga | Optimización pendiente | extraído | T13 |

- Contradicciones: describe un menú con la pestaña Panorama y no menciona «Avances y alertas», que se sumó después
- Vacíos: ninguno

## `50_documentacion/activa/50_datos_versionados_autorizados.md`

- Nivel de autoridad: 2
- Vigencia: vigente
- Modo: entera (todo)
- Huella: 29b73b093f3e9e9432ec18e9ef755220
- Leído: 121 de 121 líneas
- Enmiendas o anexos al final que cambian el cuerpo: no

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | El proyecto usa raíz unificada: insumos y salidas dentro del repositorio, porque sus insumos son publicaciones oficiales a nivel de establecimiento | Encabezado | extraído | T5, T6 |
| 2 | Nueve entradas autorizadas, que cubren 28 rutas tabulares versionadas (25 xlsx y 3 csv) y `renv/settings.json` | Entradas | extraído | T6 |
| 3 | Cada archivo se inspeccionó antes de autorizarlo: ninguno trae columnas de persona natural | Qué se revisó antes de autorizar | extraído | T6 |
| 4 | El directorio oficial no está autorizado: queda fuera del repositorio porque lo excluye `.gitignore` | Lo que esta lista NO autoriza | extraído | T6 |
| 5 | Para sumar un archivo: inspeccionar su contenido, comprobar que no hay columnas de persona, agregar la línea con su motivo y registrarlo en el traspaso | Cómo se amplía | extraído | T6, T11 |

- Contradicciones: ninguna
- Vacíos: ninguno

## `50_documentacion/activa/50_excepciones_estructura.md`

- Nivel de autoridad: 2
- Vigencia: vigente
- Modo: entera (todo)
- Huella: d956559cd4e80985bab369d48877caba
- Leído: 12 de 12 líneas
- Enmiendas o anexos al final que cambian el cuerpo: no

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | Tres excepciones declaradas a la estructura de la cartera: `00_build.R`, `docs/` y `NOTICE`, las tres en la raíz | tabla | extraído | T4, T5 |

- Contradicciones: ninguna
- Vacíos: ninguno

## `50_documentacion/activa/50_locale_utf8.md`

- Nivel de autoridad: 2
- Vigencia: vigente (constancia; su sección 5 actualiza a las anteriores)
- Modo: entera (todo)
- Huella: 2bb904a5a39f4db1f8bde1a92ac7d3a1
- Leído: 146 de 146 líneas
- Enmiendas o anexos al final que cambian el cuerpo: sí, el apartado 5 registra la instalación de la guarda en la sesión 34

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | La guarda de codificación `asegurar_locale_utf8()` está en `10_utils/10_locale.R` y la llama `10_utils/10_configuracion.R` | §5 | extraído | T8, T12 |
| 2 | Motivo: una regeneración sin codificación UTF-8 escribió mal las tildes en los datos del motor, sin error ni prueba que fallara | §5 | extraído | T12 |
| 3 | `10_validar_portabilidad.R` no tiene quien lo invoque | §5, Fuera de alcance | extraído | T13 |

- Contradicciones: los apartados 1 a 3 dicen que la guarda no existe, y el 5 la instala; vale el 5. El 5 cuenta ocho scripts y enumera siete
- Vacíos: ninguno

## `50_documentacion/activa/50_ordenacion_repositorio.md`

- Nivel de autoridad: 2
- Vigencia: vigente (constancia fechada: describe el 2026-08-27, no la estructura de hoy)
- Modo: entera (todo)
- Huella: 0f3cff55104bdc43bda6fbc01dd2c4c6
- Leído: 122 de 122 líneas
- Enmiendas o anexos al final que cambian el cuerpo: no

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | Constancia de la ordenación del 2026-08-27: qué se movió, qué no y por qué | documento completo | extraído | T4 |

- Contradicciones: ninguna
- Vacíos: sin uso en los documentos

## `50_documentacion/activa/50_revision_safari_trayectorias.md`

- Nivel de autoridad: 2
- Vigencia: vigente (constancia fechada: una versión anterior de la vista)
- Modo: entera (todo)
- Huella: f95c07afc6f8d4fd60d745bb2d1adb99
- Leído: 51 de 51 líneas
- Enmiendas o anexos al final que cambian el cuerpo: sí, «Resultado global» trae la aprobación del titular

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | El titular aprobó la vista de trayectorias en Safari, sin red, el 2026-09-24: 14 puntos de 14 | Resultado global | extraído | T2, T12 |
| 2 | La animación recorre de 2014 a 2025 y avisa que 2019, 2020 y 2021 no tienen medición | Lista de revisión, 12 | extraído | G4 |
| 3 | Los enlaces entre páginas no abren desde la carpeta de salidas: solo funcionan en el sitio publicado | Resultado global | extraído | T10 |

- Contradicciones: ninguna; la revisión es de una versión anterior a la publicada hoy
- Vacíos: no informa la versión de Safari

## `50_documentacion/activa/resena_slep_simce_adecuado.md`

- Nivel de autoridad: 2
- Vigencia: vigente (espejo; declara su fuente canónica fuera del repositorio)
- Modo: entera (todo)
- Huella: 826fb8a4dc9b21f986cab1309dc369c0
- Leído: 17 de 17 líneas
- Enmiendas o anexos al final que cambian el cuerpo: no

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | Herramienta que organiza los resultados actuales e históricos de los estándares de aprendizaje, a escala nacional, por establecimiento, comuna, SLEP, región y país | Objetivo | extraído | T1, G1 |
| 2 | Los resultados se ponderan por el número de estudiantes que rindió cada prueba | Síntesis | extraído | T1, G1, G5 |
| 3 | Pone atención en el nivel Adecuado, en cómo evoluciona cada territorio y cómo se compara entre grupos socioeconómicos equivalentes | Síntesis | extraído | T1, G1 |

- Contradicciones: habla de una pantalla única, y hoy el producto tiene dos páginas y varias pantallas
- Vacíos: ninguno

## `50_documentacion/estructura/estructura_actual.md`

- Nivel de autoridad: 1
- Vigencia: generado (foto del 2026-12-18)
- Modo: parte (encabezado y árbol hasta el segundo nivel)
- Huella: 40d15f2466641deead64cf810cdf18bc
- Leído: 102 de 446 líneas
- Enmiendas o anexos al final que cambian el cuerpo: no

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | Mapa de carpetas generado el 2026-12-18: 71 carpetas y 341 archivos | encabezado | extraído | T5 |
| 2 | Carpetas del primer nivel: `10_utils/`, `20_insumos/`, `30_procesamiento/`, `40_salidas/`, `50_documentacion/` y `docs/` | Árbol | extraído | T4, T5 |
| 3 | `50_documentacion/` se divide en activa, andamios, auditorías externas, encargos, estructura, suite y traspasos | Árbol | extraído | T5 |

- Contradicciones: su nota dice que todos los datos se versionan, y el directorio oficial no se versiona (D21-1)
- Vacíos: ninguno; el mapa lista también archivos sin versionar, que los documentos no nombran

## `50_documentacion/auditorias_externas/202611/20261119_154943_auditoria.md`

- Nivel de autoridad: 3
- Vigencia: vigente
- Modo: parte (encabezado: alcance, commit auditado y número de hallazgos; ningún hallazgo se transcribe)
- Huella: 2c4dcf9c8eff4f50093d415b69cc5735
- Leído: 40 de 528 líneas
- Enmiendas o anexos al final que cambian el cuerpo: no

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | Auditoría externa mensual del 2026-11-19 sobre el repositorio en `ba3262c`, sin cambios sin commitear, con 27 hallazgos | encabezado | extraído | T12 |

- Contradicciones: ninguna
- Vacíos: su triaje no está registrado en los documentos vigentes versionados

## `50_documentacion/auditorias_externas/202612/20261201_122326_auditoria.md`

- Nivel de autoridad: 3
- Vigencia: vigente
- Modo: parte (encabezado: alcance, commit auditado y número de hallazgos; ningún hallazgo se transcribe)
- Huella: e47e0009bb2c7f4e83813f3ba9222b2c
- Leído: 20 de 573 líneas
- Enmiendas o anexos al final que cambian el cuerpo: no

| # | Hecho | Ubicación | Clase | Sección destino |
|---|---|---|---|---|
| 1 | Auditoría externa mensual del 2026-12-01 sobre el repositorio en `ba3262c`, el mismo commit que la anterior, con 30 hallazgos | encabezado | extraído | T12 |

- Contradicciones: ninguna
- Vacíos: su triaje no está registrado en los documentos vigentes versionados

