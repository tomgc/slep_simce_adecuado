# Documentación técnica del Motor de comparación de los resultados Simce según los estándares de aprendizaje (v1)

## 0. Ficha del proyecto

| Campo | Contenido |
|---|---|
| Nombre | Motor de comparación de los resultados Simce según los estándares de aprendizaje [20261231_decision_documentacion_aprobada.md, 1]. El sitio muestra su forma corta, «Motor de comparación Simce»; el repositorio se llama `slep_simce_adecuado`; y `ESTADO.md` trae una descripción larga, «Motor de comparación interactivo de los resultados Simce por estándares de aprendizaje (Adecuado/Elemental/Insuficiente)» [§1; 30_procesamiento/33_fragmento_sitio.html; ESTADO.md] |
| Propósito | Comparar territorios según la proporción de estudiantes en cada nivel de los estándares de aprendizaje del Simce, separados por grupo socioeconómico, y seguir a los Servicios Locales de Educación Pública (SLEP) antes y después de su traspaso [§1; §10] |
| Estado | Activo, sin bloqueantes. Fase: No registrado, porque `ESTADO.md` no trae ese campo [§2.3; ESTADO.md] |
| Productos vigentes | El motor de comparación, con el panorama territorial y «Avances y alertas», y la vista de trayectorias de los Servicios Locales [§10] |
| Lectores de este documento | Quien mantiene o reproduce el proyecto [esquema aprobado] |
| Tipo de proyecto | Producto analítico con lectores fuera del equipo que lo hace [esquema aprobado] |
| Régimen de datos | Datos públicos por establecimiento educacional, sin datos por estudiante; el proyecto declara que no maneja datos sensibles [§6; ESTADO.md] |
| Última sesión cerrada | La 40, el 2026-12-31 [§2.3; ESTADO.md] |
| Para seguir | La guía de uso, `50_documentacion/activa/guia_uso_v1.md`, explica cómo leer los resultados; la sección 11 explica cómo instalar y correr el proyecto [§11] |

## 1. Identificación y antecedentes

El proyecto lo usa el Área de Monitoreo y Seguimiento del Servicio Local de Educación Pública (SLEP) Costa Central, que comprende Viña del Mar, Concón, Quintero y Puchuncaví, y su publicación es abierta. Está en desarrollo desde mayo de 2026 [backlog, objetivo].

El propósito declarado es construir un motor interactivo de los resultados del Simce por estándares de aprendizaje (Adecuado, Elemental e Insuficiente), que contraste hasta cinco territorios en series históricas separadas por grupo socioeconómico [backlog, objetivo]. El propio sitio se presenta como una herramienta de análisis interno del SLEP Costa Central [30_procesamiento/33_fragmento_sitio.html].

El objetivo escrito en el backlog habla de un solo archivo HTML [backlog, objetivo]. Desde el 2026-09-24 el producto son dos páginas: el motor de comparación y la vista de trayectorias de los Servicios Locales [commit c5b748b; README.md].

## 2. Trayectoria del proyecto: línea de tiempo

### 2.1 Hito de inicio

El proyecto empezó el 2026-05-27, en su primera sesión de trabajo: se crearon el repositorio, el pipeline de datos y la primera versión del motor de comparación [traspaso v01 §2; backlog 1 a 3].

El primer producto fue una página HTML autónoma con nueve años de resultados (2014 a 2018 y 2022 a 2025), dos niveles y dos pruebas [traspaso v01 §2; backlog 3].

### 2.2 Etapas

Las fechas son las del cierre de la primera y de la última sesión de cada etapa [50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_t3_etapas_hitos.md].

| # | Etapa | Sesiones | Fechas | Qué quedó construido | Decisiones que la marcan |
|---|---|---|---|---|---|
| 1 | Construcción del pipeline y del motor de comparación | 1 a 8 | 2026-05-27 a 2026-06-08 | El pipeline de datos completo y el motor, con comunas, SLEP, regiones y el país como territorios [backlog 2, 3, 6, 14 y 23] | Ninguna tiene registro propio [libro de decisiones] |
| 2 | Publicación y consolidación del motor | 9 a 18 | 2026-06-09 a 2026-06-12 | El motor publicado, con sus cifras corregidas tras una auditoría previa al lanzamiento, el desglose en tres niveles de logro y el corte del año de traspaso en el gráfico [backlog 33, 57, 78, 79 y 99] | El repositorio público, los nombres de establecimientos educacionales, el color fijo por nivel y la licencia Apache 2.0 [sin_id:repo_publico; D-nombres; D-color-nivel; 20260611_decision_licencia_apache.md] |
| 3 | Gobernanza de datos y documentación | 19 a 26 | 2026-06-19 a 2026-07-01 | El directorio oficial fuera del control de versiones y el histórico de Costa Central, que corre aparte del orquestador [backlog 112 y 131] | Las celdas de un solo establecimiento educacional no se suprimen y el directorio crudo deja de versionarse [D-celda-unico-establecimiento; D21-1] |
| 4 | Ampliación del motor: quinto territorio y panorama territorial | 27 a 29 | 2026-08-26 a 2026-08-29 | La comparación de hasta cinco territorios y una segunda pantalla, el panorama territorial [backlog 144, 159 y 163] | Ninguna tiene registro propio [libro de decisiones] |
| 5 | Vista de trayectorias de los Servicios Locales | 30 a 35 | 2026-09-23 a 2026-09-26 | La vista de trayectorias, trasladada al pipeline y publicada; la base Simce 2025 final; las cohortes por traspasar y una batería de verificación por página [backlog 199, 200, 204, 212, 220, 240 y 241] | La transpilación en el build, el universo y el redondeo de la vista, el referente municipal y las olas 2027 a 2029 [D31-1; D32-2; D32-3; D35-1; D35-2] |
| 6 | Regla de inclusión, directorio de SLEP y avances y alertas | 36 a 37 | 2026-11-11 a 2026-12-18 | Todos los resultados por estándar que publica la Agencia, los SLEP que se traspasan en 2027, la simbología de 2014 corregida y la pestaña «Avances y alertas» [backlog 254, 267, 270, 274 y 279] | La regla de inclusión, el directorio de SLEP por comuna como fuente única y las reglas de avances y alertas [D36-1; D37-1; D37-5; D37-7; D37-9] |
| 7 | Cifras, marcas y calendario contrastados con la fuente oficial | 38 a 40 | 2026-12-29 a 2026-12-31 | El directorio oficial, desde el espacio común de datos; las comunas que postergaron su traspaso, aparte; la serie desde 2013; los porcentajes con un decimal, desde el número de estudiantes; las marcas de 2014 y de 2018 como las muestra la Agencia; y los puntajes promedio desde 1998, para otro proyecto [backlog 291 a 315] | El espacio común, las postergaciones y el límite del catálogo; los estándares de 2013, el redondeo y las marcas [D39-1; D39-2; D39-3; D40-1; D40-2; D40-3; D40-5; D40-6; D40-7] |

### 2.3 Estado actual

- Hay dos páginas publicadas: el motor, con sus pantallas de comparación, panorama y «Avances y alertas», y la vista de trayectorias. La última publicación es del 2026-12-31 [commit 12ddc12; traspaso v40 §3].
- Los productos no llevan número de versión: cada uno se identifica por el commit que lo publicó [50_documentacion/encargos/202612/20261222_documentacion_g1_v1/anexos/50_t3_etapas_hitos.md].
- Los datos llegan hasta el Simce 2025, en su base final [backlog 199 y 200].
- El backlog registra 315 cambios en 40 sesiones, con una entrada sin sesión [backlog, resumen estadístico por sesión].
- No hay bloqueantes declarados [50_documentacion/activa/ESTADO.md, Bloqueantes].

### 2.4 Proyección

Ningún registro compromete fechas para lo que sigue [traspaso v40 §11].

| Qué | Condición o momento | Fuente |
|---|---|---|
| Ordenar el repositorio y retirar el paso 34, el histórico de Costa Central (D38-2) | Próximo paso declarado | [traspaso v40 §11; ESTADO.md, Proximo paso] |
| Resolver los hallazgos de las auditorías externas que siguen abiertos | Después de ordenar el repositorio | [traspaso v40 §11; 50_triaje_auditorias.md] |
| Una regla de traspaso que considere el mes | Antes de cargar el directorio oficial 2027 | [traspaso v40 §11] |
| Que la lista «Ver establecimientos» use la misma regla de pertenencia que las cifras (D36-14) | Depende de lo que el traspaso llama «el contrato del frente A», sin explicar qué es | [traspaso v40 §11] |
| Un menú de pantallas más bajo en teléfonos | No registrado | [traspaso v40 §11] |
| El Simce 2026 junto con el directorio oficial 2026 | Cuando la Agencia publique la base | [traspaso v40 §11; ESTADO.md, Bloqueantes; D36-2] |
| Confirmar los datos de Santo Domingo en el directorio de SLEP | Respuesta de quien mantiene el directorio | [traspaso v40 §11; 20261216_decision_directorio_slep_y_olas.md, Riesgos] |
| Definir qué muestra la vista cuando se acabe el referente municipal | Cuando la Agencia publique el Simce 2028 | [20260924_decision_referente_traspasos.md, Pendientes derivados] |
| Actualizar el directorio con que se arman las unidades por traspasar | Una vez al año | [D35-2, Vigencia del directorio; traspaso v40 §11] |
| Una casilla en la vista de trayectorias para excluir los resultados con simbología adicional | Segunda fase de D36-1; el traspaso vigente no la lista | [D36-1 §7] |

## 3. Contexto, alcance y restricciones

El proyecto recibe datos de tres fuentes y entrega dos páginas públicas:

```mermaid
flowchart LR
  A["Agencia de Calidad de la Educación: bases Simce por establecimiento educacional"] --> P["Pipeline en R"]
  B["Ministerio de Educación: directorio oficial y directorio de SLEP por comuna"] --> P
  C["SLEP Costa Central: caracterización de sus establecimientos educacionales"] --> P
  P --> M["Motor de comparación, panorama y avances y alertas"]
  P --> T["Vista de trayectorias de los Servicios Locales"]
  M --> U["Área de Monitoreo y Seguimiento del SLEP Costa Central y público general"]
  T --> U
```

El origen de cada insumo está en `50_documentacion/activa/gobernanza_datos.md`, y quién usa el producto, en el objetivo del backlog [gobernanza_datos.md, §1.1; backlog, objetivo].

Dentro del alcance:

- Resultados del Simce por estándares de aprendizaje, en 4° básico y 2° medio, en Lectura y Matemática, por establecimiento educacional, comuna, SLEP, región y país [README.md, Reglas de cálculo; gobernanza_datos.md, §1].
- La trayectoria de los Servicios Locales antes y después de su traspaso, junto a un referente de establecimientos educacionales municipales [30_procesamiento/36_trayectorias_template.html].

Fuera del alcance:

- Los datos por estudiante. Si el proyecto llegara a incorporarlos, la decisión de mostrar nombres de establecimientos educacionales se revisa [gobernanza_datos.md, §1; D-nombres, Implicancias].
- La medición del efecto del traspaso: la vista declara que describe trayectorias y que atribuir el cambio exigiría un contrafactual que los datos no contienen [30_procesamiento/36_trayectorias_template.html].

Restricciones de normativa y de gobernanza de datos:

- El directorio oficial crudo no se versiona, porque trae un dato personal que el proyecto no usa; el principio aplicado es la minimización de la Ley 21.719 [D21-1, Justificación].
- El nombre del establecimiento educacional se muestra: es el nombre oficial de una institución y no un dato personal [D-nombres; gobernanza_datos.md, §2].
- Una celda con un solo establecimiento educacional no se suprime. La restricción de la Agencia de Calidad de la Educación sobre los nombres rige para sus bases por estudiante, que el proyecto no usa, y el resto del motor ya muestra resultados por establecimiento: suprimir sería incoherente y restaría utilidad sin reducir un riesgo [D-celda-unico-establecimiento].
- Todo lo versionado es visible para cualquiera, porque el repositorio es público; nada se versiona si no es publicable [sin_id:repo_publico].
- La lista de datos autorizados a versionarse no exime de revisar el contenido de un archivo, no autoriza el directorio oficial, no cubre los archivos intermedios y no cubre subcarpetas [50_datos_versionados_autorizados.md, Lo que esta lista NO autoriza].

Restricciones de infraestructura:

- GitHub Pages, en su plan gratuito, exige que el repositorio sea público: si pasara a privado, el sitio se apagaría sin aviso [sin_id:repo_publico; traspaso v37 §7].
- Las dos páginas no cargan nada por red, así que todo lo que necesitan va incrustado en cada archivo [D31-1, Consecuencias; publicacion_github_pages.md, Qué se publica].

Un vacío de los registros importa para leer esta sección: `50_documentacion/activa/gobernanza_datos.md` describe como producto publicado solo una de las dos páginas, `docs/index.html`; la vista también se publica [gobernanza_datos.md, §1.2; publicacion_github_pages.md, Qué se publica].

## 4. Arquitectura y organización

Las carpetas con contenido propio son estas:

```text
slep_simce_adecuado/
  00_build.R                   orquestador del pipeline
  00_escanear_proyecto.R       foto de la estructura del repositorio
  10_utils/                    configuración, funciones compartidas y bibliotecas JavaScript
    fuentes/                   tipografía gobCL
  20_insumos/
    simce/2m/ y simce/4b/      bases Simce, una por año y nivel
    auxiliares/                directorios, caracterización y glosas
  30_procesamiento/            pasos 30 a 36, plantillas HTML y baterías
  40_salidas/                  páginas generadas e histórico de Costa Central
    intermedios/               archivos parquet que se pasan los pasos
  50_documentacion/
    activa/                    registros vigentes y decisiones
    encargos/                  expedientes de trabajo
    traspasos/                 cierres de sesión
    estructura/                fotos del escáner
  docs/                        las dos páginas que publica GitHub Pages
  _archivo/                    lo retirado, por fecha; hoy, la suite de documentación anterior
```

El árbol completo lo mide el escáner; la foto vigente es del 2026-12-31, anterior al retiro de la suite de documentación [50_documentacion/estructura/estructura_actual.md].

El código y los insumos propios comparten una sola raíz, el repositorio, porque son publicaciones oficiales a nivel de establecimiento educacional [10_utils/10_configuracion.R, ruta_insumos(); 50_datos_versionados_autorizados.md]. La excepción es el directorio oficial, que se lee del espacio común de datos, fuera del repositorio [D39-1].

El proyecto declara cinco desvíos de la estructura común de la cartera, tres en la raíz y dos por el nombre de un archivo [50_excepciones_estructura.md]:

- `00_build.R` es el orquestador, con un nombre distinto del habitual, `00_run_all.R` [50_excepciones_estructura.md].
- `docs/` es la carpeta que sirve GitHub Pages [50_excepciones_estructura.md].
- `NOTICE` acompaña a la licencia Apache 2.0 [50_excepciones_estructura.md].
- `50_documentacion/activa/documentacion_tecnica_v1.md` y `50_documentacion/activa/guia_uso_v1.md` no llevan el prefijo de su carpeta, porque sus nombres vienen de una norma común [50_excepciones_estructura.md].

Las ideas que ordenan el diseño son:

- **Páginas autónomas.** Cada producto es un archivo HTML con sus datos, sus bibliotecas y su tipografía dentro: abre sin red y como archivo local [D31-1, Consecuencias].
- **Se transpila en el build.** La interfaz del motor se escribe en JSX, y el paso 33 la convierte a JavaScript con Babel dentro del paquete `V8`; así no hay un paso manual con Node ni trabajo extra en el navegador [D31-1, Alternativas].
- **Una sola regla de filas.** El motor y la vista incluyen los mismos resultados, con las mismas constantes [D36-1 §1; 10_utils/10_configuracion.R, SUMA_NIVELES_MIN].
- **Las reglas se calculan en R.** Las cifras de «Avances y alertas» y las de las notas de la vista salen de funciones de R; el navegador solo las muestra [D37-9; D33-6].
- **Dos páginas, un sitio.** La vista de trayectorias se publica como página propia y se enlaza desde el menú; las dos comparten encabezado, menú y tipografía [D33-2; D33-4; 10_utils/10_html.R, insertar_sitio()].
- **El color identifica el nivel de logro.** Es el mismo para todos los territorios; el color de un territorio solo lo identifica [D-color-nivel, Decisión].
- **El código se abre y los datos no se relicencian.** El código va bajo Apache 2.0; los datos siguen bajo las condiciones de la Agencia de Calidad de la Educación, y la tipografía gobCL queda fuera de la licencia del proyecto [20260611_decision_licencia_apache.md; NOTICE; D35-7].

## 5. Entorno y dependencias

El proyecto corre en R 4.5.2, con 57 paquetes de versión fija; la lista completa está en la sección 14.5 [renv.lock].

Los paquetes que el código llama directamente cumplen estos papeles:

| Paquete | Para qué se usa |
|---|---|
| `renv` | Fijar y restaurar las versiones de los paquetes [README.md, Stack] |
| `here` | Resolver las rutas desde la raíz del repositorio [README.md, Stack] |
| `readxl` | Leer las planillas [README.md, Stack; 30_procesamiento/30_construir_auxiliares.R] |
| `dplyr` y `tidyr` | Transformar y agregar [README.md, Stack] |
| `arrow` | Leer y escribir los archivos intermedios en parquet, y leer el directorio oficial [README.md, Stack; 10_utils/10_configuracion.R, leer_directorio()] |
| `jsonlite` | Escribir los datos que se incrustan en las páginas [README.md, Stack] |
| `V8` y `openssl` | Transpilar la interfaz del motor y comprobar la huella de React, ReactDOM y Babel [30_procesamiento/33_generar_html.R, transpilar_jsx(); 30_procesamiento/33_generar_html.R, verificar_vendor()] |
| `openxlsx` | Escribir el histórico de Costa Central [30_procesamiento/34_historico_pct_adecuado_costa_central.R] |
| `chromote` | Abrir las páginas en Chrome desde las dos baterías [30_procesamiento/33_verificar_motor.R; 30_procesamiento/36_verificar_trayectorias.R] |

Las bibliotecas JavaScript van en `10_utils/`, sin gestor de paquetes:

| Biblioteca | Para qué se usa |
|---|---|
| React y ReactDOM 18.3.1 | La interfaz del motor [README.md, Stack; 30_procesamiento/33_generar_html.R, VENDOR_JS] |
| D3 7.9.0 | Los gráficos del motor [README.md, Stack] |
| pako 2.1.0 | Descomprimir en el navegador los datos del motor [README.md, Stack; 30_procesamiento/33_generar_html.R] |
| Babel 7.29.0 | Transpilar durante el build; no viaja en la página [D31-1, Alternativas; 30_procesamiento/33_generar_html.R, VENDOR_JS] |

Herramientas fuera de R:

| Herramienta | Cuándo hace falta |
|---|---|
| Git | Siempre, para clonar y versionar [README.md, Matriz de dependencias de sistema] |
| Google Chrome | Para correr las dos baterías [README.md, Matriz de dependencias de sistema] |
| Positron | Recomendado como entorno de trabajo [README.md, Matriz de dependencias de sistema] |

Se configuran dos variables de entorno: `LANG`, para que R arranque con codificación UTF-8, y `WORKSPACE_DATA_ROOT`, con la que se encuentran el espacio común de datos y las bases Simce de 1998 a 2013. En su lugar se pueden declarar las dos carpetas por separado, con `CANONICO_DATA_ROOT` y `SLEP_FICHA_ESTABLECIMIENTO_DATA_ROOT` [.Renviron.example; D39-1; D40-1]. Si la codificación no es UTF-8, una guarda intenta corregirla y, si no puede, detiene el proceso [10_utils/10_locale.R, asegurar_locale_utf8()].

## 6. Fuentes de datos e insumos

Los insumos viven en `20_insumos/`, dentro del repositorio, salvo el directorio oficial y las bases Simce de 1998 a 2013 [10_utils/10_configuracion.R, ruta_insumos(); D39-1; D40-1]. Ninguno trae datos por estudiante [gobernanza_datos.md, §1].

| Insumo y ubicación | Qué es y quién lo produce | Cuándo llega | Quién lo lee | Régimen de datos |
|---|---|---|---|---|
| Bases Simce, en `20_insumos/simce/2m/` y `20_insumos/simce/4b/` | Resultados por establecimiento educacional, prueba y grupo socioeconómico, de la Agencia de Calidad de la Educación: 18 archivos, desde 2014, nueve años por nivel [manifiesto_insumos.md, Archivos esperados] | Con cada publicación de la Agencia; un año puede entrar primero como preliminar [manifiesto_insumos.md, Convención canónica] | Paso 31 [30_procesamiento/31_leer_normalizar.R] | Público y versionado [gobernanza_datos.md, §1.1] |
| Bases Simce de 1998 a 2013, en la carpeta de datos de `slep_ficha_establecimiento` | Resultados por establecimiento educacional, de la Agencia de Calidad de la Educación: 19 archivos de texto. Las dos de 2013 son las primeras con estándares de aprendizaje [manifiesto_insumos.md, Bases de 1998 a 2013] | No se actualizan; cada una se comprueba con su md5 [10_utils/10_bases_simce.R, MD5_BASES_HISTORICAS] | Paso 31, las de 2013, y paso 35, todas [30_procesamiento/31_leer_normalizar.R; 30_procesamiento/35_generar_puntajes.R] | Público; no se versiona ni se copia, y es provisorio hasta que esté en `_canonico` [D40-1] |
| Directorio oficial, en el espacio común de datos (`_canonico`), conjunto `directorio_ee` | Directorio nacional de establecimientos educacionales, del Ministerio de Educación; se usa el corte 2025 [D36-2; manifiesto_insumos.md, Directorio oficial de establecimientos] | Una vez al año [manifiesto_insumos.md, Directorio oficial de establecimientos] | Pasos 30 y 31 [30_procesamiento/30_construir_auxiliares.R; 30_procesamiento/31_leer_normalizar.R] | Público en su origen, con un dato personal que el proyecto no usa: se lee una copia que no lo trae, y no se versiona [D21-1; D39-1] |
| `20_insumos/auxiliares/20261126_directorio_slep_total_comuna.xlsx` | Directorio de SLEP por comuna, del Ministerio de Educación: 346 filas, con el año y el mes de traspaso [manifiesto_insumos.md, Directorio de SLEP por comuna; gobernanza_datos.md, §1.1] | Con cada versión nueva, que se copia con su nombre fechado [20261216_decision_directorio_slep_y_olas.md, Riesgos y cómo se actualiza] | Pasos 30 y 36 [30_procesamiento/30_construir_auxiliares.R; 30_procesamiento/36_funciones_trayectorias.R, ARCHIVO_OLAS] | Público y versionado [50_datos_versionados_autorizados.md] |
| `20_insumos/auxiliares/20261229_postergaciones_traspaso_slep.csv` | Comunas que postergaron su traspaso después de la fecha del directorio de SLEP, con el año corregido, la norma y la fuente [manifiesto_insumos.md, Comunas que postergaron su traspaso] | Cuando cambia una postergación, en los tres productos hermanos a la vez [D39-2] | Pasos 30 y 36 [10_utils/10_postergaciones.R] | Público y versionado [50_datos_versionados_autorizados.md] |
| `20_insumos/auxiliares/20261231_marcas_simce_2m_2018.csv` | Signo con que la Agencia de Calidad de la Educación muestra 246 resultados de 2° medio de 2018, que su base no marca; elaboración propia desde lo que ella publica de cada establecimiento educacional [manifiesto_insumos.md, Marcas de 2018 en 2° medio] | No cambia; se retira si la Agencia publica la base con las marcas [D40-7] | Paso 31 [30_procesamiento/31_leer_normalizar.R] | Público y versionado [50_datos_versionados_autorizados.md] |
| `20_insumos/auxiliares/caracterizacion_establecimientos.xlsx` | Comuna, macrozona, emplazamiento e índice de vulnerabilidad de los establecimientos educacionales de Costa Central; es de elaboración interna [gobernanza_datos.md, §1.1] | No registrado [gobernanza_datos.md] | Paso 30 [30_procesamiento/30_construir_auxiliares.R] | Institucional, sin datos personales, y versionado [gobernanza_datos.md, §1.1] |
| `20_insumos/auxiliares/anexo_indicadores_simce.xlsx` | De su hoja `00_RBDs_no_SIMCE` sale la lista de establecimientos educacionales que no rinden el Simce [30_procesamiento/30_construir_auxiliares.R] | La lista se desprende de los resultados que informa la Agencia: un establecimiento educacional que no viene en ellos no lo rinde [20261231_decision_documentacion_aprobada.md, 4] | Paso 30 [30_procesamiento/30_construir_auxiliares.R] | Institucional y versionado [50_datos_versionados_autorizados.md] |
| `20_insumos/auxiliares/glosas_simce_consolidado_simce.xlsx` | Glosas de las bases Simce, de la Agencia [manifiesto_insumos.md, Glosas oficiales] | Cuando la Agencia publica sus glosas [20261231_decision_documentacion_aprobada.md, 4] | Ningún script: es material de consulta [medido: git grep -nE glosas_simce_consolidado -- 10_utils 30_procesamiento] | Público y versionado [50_datos_versionados_autorizados.md] |
| `20_insumos/auxiliares/dim_slep_comunas.csv` | Catálogo de comunas por SLEP que usaba la vista [manifiesto_insumos.md, Catálogo de olas de traspaso] | No se actualiza: quedó sin uso [D37-5] | Ninguno, desde D37-5 [D37-5] | Público y versionado hasta que se retire [D37-5; traspaso v40 §11] |

La serie de las dos páginas cubre de 2013 a 2018 y de 2022 a 2025 [D40-2]. En 2019, 2020 y 2021 no hubo aplicación, por el estallido social y la pandemia [manifiesto_insumos.md, Años ausentes; 10_utils/10_configuracion.R, ANIOS_SIN_SIMCE].

El nombre de cada base declara el nivel, el año y el estado (final o preliminar), y el paso 31 deriva de ahí los años de la serie [manifiesto_insumos.md, Convención canónica; 30_procesamiento/31_leer_normalizar.R]. Un año preliminar se marca con «*» en el motor hasta que entra la base final [30_procesamiento/33_generar_html.R]; hoy no hay ninguno [manifiesto_insumos.md, Archivos esperados].

Las bases traen anomalías que el paso 31 corrige sin tocar los archivos:

- La base de 4° básico 2018 trae los nombres de columna de 2° medio [50_documentacion/activa/referencia_glosas_simce.md, A1].
- Las dos bases de 2013 traen los nombres de columna de los estándares de aprendizaje con el sufijo de 6° básico [50_documentacion/activa/referencia_glosas_simce.md, A5].
- La base de 2° medio 2018 no trae la marca de ningún resultado con porcentaje; se toma del archivo de marcas de ese año [50_documentacion/activa/referencia_glosas_simce.md, A6].
- Tres bases traen el código de comuna en un formato no canónico; se recupera del directorio oficial, bajo la asunción, no validada, de que un establecimiento educacional no cambia de comuna [50_documentacion/activa/referencia_glosas_simce.md, A3].
- Los códigos de las comunas de Ñuble anteriores a la creación de la región se llevan al código actual en todos los años, para no cortar las series [50_documentacion/activa/referencia_glosas_simce.md, A4].

## 7. Flujo de procesamiento

El orquestador es `00_build.R`. Primero carga la configuración, las funciones compartidas y el validador de portabilidad, y se detiene si el validador encuentra una falla crítica; después corre seis pasos en orden [00_build.R].

| Orden | Paso | Entra | Sale |
|---|---|---|---|
| 1 | 30, `30_procesamiento/30_construir_auxiliares.R` | Los directorios, la caracterización y el anexo de indicadores | Cuatro catálogos: `slep_cc_establecimientos.parquet`, `comunas_chile.parquet`, `sleps_chile.parquet` y `establecimientos_chile.parquet` [30_procesamiento/30_construir_auxiliares.R] |
| 2 | 31, `30_procesamiento/31_leer_normalizar.R` | Las bases Simce y el directorio oficial | `simce_rbd.parquet`, una fila por establecimiento educacional, prueba, año y nivel [30_procesamiento/31_leer_normalizar.R] |
| 3 | 32, `30_procesamiento/32_agregar_comunal.R` | `simce_rbd.parquet` y `comunas_chile.parquet` | `simce_comunal.parquet`, los agregados por comuna, grupo socioeconómico y dependencia [30_procesamiento/32_agregar_comunal.R] |
| 4 | 33, `30_procesamiento/33_generar_html.R` | Los intermedios, la plantilla del motor y las bibliotecas JavaScript | `40_salidas/motor_comparacion.html` [30_procesamiento/33_generar_html.R] |
| 5 | 36, `30_procesamiento/36_generar_trayectorias.R` | Cuatro intermedios, el directorio de SLEP por comuna y la plantilla de la vista | `40_salidas/trayectorias_traspasos.html` [30_procesamiento/36_generar_trayectorias.R] |
| 6 | 35, `30_procesamiento/35_generar_puntajes.R` | Todas las bases Simce, desde 1998 | `simce_puntaje_rbd.parquet` y su registro, para `slep_ficha_establecimiento`; no van al sitio [30_procesamiento/35_generar_puntajes.R; D40-1] |

Los archivos intermedios quedan en `40_salidas/intermedios/` y no se versionan, porque se regeneran en cada corrida [gobernanza_datos.md, §4].

El orquestador no corre las dos baterías de verificación ni el paso 34, que calcula el histórico de Costa Central: se ejecutan a mano [00_build.R; 30_procesamiento/34_historico_pct_adecuado_costa_central.R].

El diagrama resume el recorrido, con la publicación como último tramo manual:

```mermaid
flowchart TD
  I1["Directorios, caracterización y anexo"] --> P30["Paso 30: catálogos"]
  I2["Bases Simce"] --> P31["Paso 31: lectura y normalización"]
  I1 --> P31
  P31 --> S["simce_rbd.parquet"]
  I2 --> P35["Paso 35: puntajes promedio, para la ficha de establecimiento"]
  S --> P32["Paso 32: agregación por comuna"]
  P30 --> P32
  P32 --> P33["Paso 33: motor"]
  S --> P33
  P30 --> P33
  S --> P36["Paso 36: vista de trayectorias"]
  P30 --> P36
  I1 --> P36
  P33 --> V["Dos baterías de verificación, a mano"]
  P36 --> V
  V --> D["Copia a la carpeta docs y publicación en GitHub Pages"]
  S --> P34["Paso 34: histórico de Costa Central, fuera del orquestador"]
```

La copia a `docs/` y la publicación siguen el procedimiento de la sección 11 [publicacion_github_pages.md, Procedimiento de republicación].

## 8. Scripts, módulos y funciones

Cada apartado describe un archivo, en orden de ejecución: primero el orquestador y lo que carga, después los pasos con las funciones que usan, las baterías, el paso suelto y las herramientas de mantenimiento, y al final las tres plantillas HTML [00_build.R; esquema aprobado]. Las funciones con apartado propio son las compartidas y las que implementan una decisión de la sección 9 [§9].

### `00_build.R`

| Campo | Contenido |
|---|---|
| Propósito | Correr el pipeline completo, en orden, e informar cuántos segundos tardó |
| Insumos | Ninguno propio: los leen los pasos que llama |
| Salidas | Las de los pasos; los productos finales son `40_salidas/motor_comparacion.html` y `40_salidas/trayectorias_traspasos.html` |
| Funciones que define | Ninguna |
| Constantes que usa | Ninguna |
| Paso que lo corre | Ninguno: es el orquestador, y se ejecuta a mano |

### `10_utils/10_configuracion.R`

| Campo | Contenido |
|---|---|
| Propósito | Punto de arranque de todo proceso de R del pipeline: instala la guarda de codificación, da acceso a los insumos y declara las constantes de la serie y de la regla de inclusión |
| Insumos | `10_utils/10_locale.R` y `10_utils/10_leer_canonico.R`; `leer_directorio()` lee además el directorio oficial |
| Salidas | Ninguna |
| Funciones que define | `ruta_insumos()` y `leer_directorio()` |
| Constantes que usa | `ANIO_DIRECTORIO` (2025), `ANIO_INICIO` (2013), `ANIOS_HISTORICOS` (2013), `ANIO_MARCAS_SIN_GLOSA` (2015), `ANIOS_SIN_SIMCE` (2019, 2020 y 2021), `SUMA_NIVELES_MIN` (99), `SUMA_NIVELES_MAX` (101), `UMBRAL_EVALUADOS` (10), `ESCALA_PCT` (10), `MEDIO_DECIMO_PCT` (0,05), `MOTIVO_SIN_GLOSA`, `MOTIVOS_SIMBOLOGIA`, `CODIGOS_LITERALES_SIMBOLOGIA`, `CODIGOS_LITERALES_2014`, `ARCHIVO_MARCAS_2018`, `CODIGO_MARCADIF_2018` y `CODIGOS_SIGNO_AGENCIA` |
| Paso que lo corre | Lo cargan el orquestador y cada paso [README.md, Responsabilidades por archivo] |

#### `ruta_insumos()`

Recibe los tramos de una ruta y la devuelve completa dentro de `20_insumos/`, en el propio repositorio. Implementa la raíz unificada de código y datos, y la usa el validador de portabilidad para comprobar que la raíz existe [10_utils/10_configuracion.R, ruta_insumos(); 10_utils/10_validar_portabilidad.R].

#### `leer_directorio()`

Recibe los nombres de las columnas, en minúsculas. Devuelve esas columnas del directorio oficial del año `ANIO_DIRECTORIO`, todas como texto y tal como las publica la fuente. Implementa D39-1. La usan los pasos 30 y 31 [10_utils/10_configuracion.R, leer_directorio(); 30_procesamiento/30_construir_auxiliares.R; 30_procesamiento/31_leer_normalizar.R].

### `10_utils/10_leer_canonico.R`

| Campo | Contenido |
|---|---|
| Propósito | Encontrar y leer las bases públicas del espacio común de datos, sin rutas fijas |
| Insumos | El catálogo de `_canonico` y los parquet que nombra |
| Salidas | Ninguna |
| Funciones que define | `ruta_canonico()`, `leer_archivo_catalogo()`, `catalogo_canonico()`, `ruta_parquet_canonico()`, `reparar_codificacion()`, `leer_canonico()` y cuatro internas |
| Constantes que usa | Ninguna; lee las variables de entorno `CANONICO_DATA_ROOT` y `WORKSPACE_DATA_ROOT` |
| Paso que lo corre | Lo carga `10_utils/10_configuracion.R` [10_utils/10_configuracion.R] |

El archivo es copia idéntica de una función común a la cartera de proyectos, y no se edita aquí [10_utils/10_leer_canonico.R]. Este proyecto usa solo `ruta_parquet_canonico()`, que devuelve la ruta de la base y se detiene con un mensaje si la carpeta, el año o el archivo no están [10_utils/10_configuracion.R, leer_directorio(); 10_utils/10_leer_canonico.R, ruta_parquet_canonico()].

### `10_utils/10_bases_simce.R`

| Campo | Contenido |
|---|---|
| Propósito | Encontrar las bases Simce de 1998 a 2013, comprobar que son las que se midieron y leer una base como texto |
| Insumos | Las bases de texto de la carpeta de datos de `slep_ficha_establecimiento` |
| Salidas | Ninguna |
| Funciones que define | `carpeta_bases_historicas()`, `bases_historicas_simce()`, `texto_simce()`, `numero_simce()` y `leer_base_simce()` |
| Constantes que usa | `MD5_BASES_HISTORICAS`, con el nombre y el md5 de las 19 bases, y `PATRON_BASE_HISTORICA`; lee las variables de entorno `SLEP_FICHA_ESTABLECIMIENTO_DATA_ROOT` y `WORKSPACE_DATA_ROOT` |
| Paso que lo corre | Lo cargan los pasos 31 y 35 y la batería del motor |

#### `carpeta_bases_historicas()`

No recibe nada. Devuelve la carpeta donde están las bases, o se detiene y dice qué variable declarar. Implementa D40-1: cuando las bases estén en `_canonico`, es la función que cambia [10_utils/10_bases_simce.R, carpeta_bases_historicas()].

#### `bases_historicas_simce()`

Recibe los años pedidos. Devuelve una fila por base, con su ruta, su nombre, su nivel y su año, y se detiene, nombrando el archivo, si una falta, está dos veces o tiene otro md5. La usan los pasos 31 y 35 [10_utils/10_bases_simce.R, bases_historicas_simce()].

#### `leer_base_simce()`

Recibe la ruta de una base. La devuelve con todas las columnas como texto y los nombres en minúsculas, y se detiene si la lectura de un archivo de texto pierde filas. La usan los pasos 31 y 35 [10_utils/10_bases_simce.R, leer_base_simce()].

### `10_utils/10_puntajes.R`

| Campo | Contenido |
|---|---|
| Propósito | Armar el producto de puntajes promedio Simce, tal como los publica la Agencia |
| Insumos | Ninguno: recibe bases ya leídas |
| Salidas | Ninguna |
| Funciones que define | `codigo_significancia()`, `puntajes_de_base()`, `armar_puntajes()` y `.tests_puntajes()` |
| Constantes que usa | `PRUEBAS_PUNTAJE` |
| Paso que lo corre | Lo carga el paso 35 |

No calcula ningún promedio, diferencia ni significancia. Aparta a los establecimientos educacionales que traen más de una fila en un año y se detiene si una significancia trae un texto desconocido o el signo contrario al de su diferencia [10_utils/10_puntajes.R, armar_puntajes(); 10_utils/10_puntajes.R, codigo_significancia(); D40-1].

### `10_utils/10_postergaciones.R`

| Campo | Contenido |
|---|---|
| Propósito | Corregir el año de traspaso de las comunas que lo postergaron después de la fecha del directorio de SLEP, sin modificar ese directorio |
| Insumos | `20_insumos/auxiliares/20261229_postergaciones_traspaso_slep.csv` |
| Salidas | Ninguna |
| Funciones que define | `leer_postergaciones()`, `aplicar_postergaciones()` y `.tests_postergaciones()` |
| Constantes que usa | `ARCHIVO_POSTERGACIONES` |
| Paso que lo corre | Lo cargan el paso 30 y `30_procesamiento/36_funciones_trayectorias.R` |

`aplicar_postergaciones()` recibe el directorio y lo devuelve con el año corregido en esas comunas. Se detiene y nombra la comuna si el directorio ya no trae el valor anotado, si no la trae una sola vez o si la trae en otro SLEP [10_utils/10_postergaciones.R, aplicar_postergaciones(); D39-2].

### `10_utils/10_locale.R`

| Campo | Contenido |
|---|---|
| Propósito | Garantizar que ningún proceso de R corra con una codificación distinta de UTF-8, ni lance procesos hijos que lo hagan |
| Insumos | Ninguno: usa solo R base |
| Salidas | Ninguna |
| Funciones que define | `asegurar_locale_utf8()` y dos internas, `.exportar_locale_al_entorno()` y `.motivo_sin_exportar()` |
| Constantes que usa | `LOCALES_UTF8_CANDIDATAS`, los nombres de codificación que prueba |
| Paso que lo corre | Lo carga `10_utils/10_configuracion.R` como primera acción [10_utils/10_configuracion.R] |

El archivo es copia idéntica de una plantilla común a la cartera de proyectos, y no se edita aquí [10_utils/10_locale.R].

#### `asegurar_locale_utf8()`

Recibe el nombre del script que la llama, para el mensaje. Devuelve verdadero si el proceso queda en UTF-8, y lo detiene si no pudo corregirlo; además declara la codificación en el entorno para los procesos hijos. La razón es que un proceso sin UTF-8 escribió mal las tildes del motor sin ningún error visible [10_utils/10_locale.R, asegurar_locale_utf8(); 50_documentacion/activa/50_locale_utf8.md].

### `10_utils/10_utils.R`

| Campo | Contenido |
|---|---|
| Propósito | Reunir la regla de filas y la agregación ponderada que comparten los pasos |
| Insumos | Ninguno: recibe tablas ya cargadas |
| Salidas | Ninguna |
| Funciones que define | `fila_con_resultado()`, `marca_presente()`, `clave_motivo_simbologia()`, `afirmar_umbral_evaluados()`, `estudiantes_nivel()`, `numerador_pct()`, `afirmar_estudiantes_enteros()`, `agregar_ponderado()` y `.tests_agregar_ponderado()` |
| Constantes que usa | `SUMA_NIVELES_MIN`, `SUMA_NIVELES_MAX`, `UMBRAL_EVALUADOS`, `ESCALA_PCT`, `MEDIO_DECIMO_PCT` y `ANIO_MARCAS_SIN_GLOSA` |
| Paso que lo corre | Lo cargan el orquestador y los pasos que aplican la regla [00_build.R; 30_procesamiento/31_leer_normalizar.R; 30_procesamiento/33_generar_html.R] |

#### `fila_con_resultado()`

Recibe los porcentajes de Adecuado, Elemental e Insuficiente. Devuelve verdadero en las filas en que los tres existen y suman entre 99 y 101: es la regla de inclusión de D36-1. La usan los pasos 31 y 33, las alertas y `agregar_ponderado()` [10_utils/10_utils.R, fila_con_resultado(); 30_procesamiento/31_leer_normalizar.R; 30_procesamiento/33_generar_html.R; 10_utils/10_alertas.R].

#### `marca_presente()`

Recibe la marca que la Agencia puso a un resultado y devuelve verdadero si no está vacía. Junto con la regla anterior define qué es un resultado con simbología adicional. La usan el paso 31 y `agregar_ponderado()` [10_utils/10_utils.R, marca_presente(); 30_procesamiento/31_leer_normalizar.R].

#### `clave_motivo_simbologia()`

Recibe el código de la marca y el año. Devuelve el nombre de su motivo en `MOTIVOS_SIMBOLOGIA`: el mismo código o, en 2015, uno propio de ese año. Implementa D40-3 y la usan los pasos 31 y 33 [10_utils/10_utils.R, clave_motivo_simbologia(); 30_procesamiento/33_generar_html.R].

#### `afirmar_umbral_evaluados()`

Recibe los evaluados, el vector de filas con resultado y el nombre de quien llama. No devuelve un filtro: detiene el proceso si una fila con resultado trae menos de 10 evaluados o no los trae. La usan `agregar_ponderado()` y el paso 33 [10_utils/10_utils.R, afirmar_umbral_evaluados(); 30_procesamiento/33_generar_html.R].

#### `estudiantes_nivel()`

Recibe los evaluados y un porcentaje. Devuelve el número entero de estudiantes con que la Agencia calculó ese porcentaje. Implementa D40-5 y la usa `numerador_pct()` [10_utils/10_utils.R, estudiantes_nivel()].

#### `numerador_pct()`

Recibe los evaluados y un porcentaje. Devuelve su aporte al numerador como número entero, los estudiantes del nivel por 100 por `ESCALA_PCT`, que es lo que permite redondear una sola vez. Implementa D40-4 y D40-5, y la usan `agregar_ponderado()`, `base_valida()` y el paso 33 [10_utils/10_utils.R, numerador_pct(); 30_procesamiento/33_generar_html.R; 30_procesamiento/36_funciones_trayectorias.R].

#### `afirmar_estudiantes_enteros()`

Recibe los evaluados, los tres porcentajes de las filas con resultado y el nombre de quien llama. Detiene el proceso si un porcentaje no corresponde a un número entero de estudiantes o si los tres niveles no suman los evaluados. Implementa D40-5 y la usan el paso 33 y `base_valida()` [10_utils/10_utils.R, afirmar_estudiantes_enteros(); 30_procesamiento/33_generar_html.R; 30_procesamiento/36_funciones_trayectorias.R].

#### `agregar_ponderado()`

Recibe la tabla de resultados y las columnas por las que se agrupa. Devuelve, por grupo, los establecimientos educacionales, los evaluados y los tres porcentajes ponderados por evaluados, más los subtotales de las filas con simbología adicional. La usa el paso 32, y con esos subtotales el motor puede restar los resultados que la casilla excluye [10_utils/10_utils.R, agregar_ponderado(); 30_procesamiento/32_agregar_comunal.R].

#### `.tests_agregar_ponderado()`

No recibe nada. Corre diez casos escritos a mano y se detiene en el primero que falla. La corre una persona desde la consola [10_utils/10_utils.R, .tests_agregar_ponderado()].

### `10_utils/10_validar_portabilidad.R`

| Campo | Contenido |
|---|---|
| Propósito | Comprobar que el código corre igual en macOS y en Windows |
| Insumos | Los archivos de código y de configuración del repositorio, sin los andamios ni las bibliotecas |
| Salidas | Un informe en la consola |
| Funciones que define | `validar_portabilidad()`, `validar_portabilidad_autotest()` y las internas `.vp_patrones()`, `.vp_raiz()`, `.vp_listar_archivos()`, `.vp_marcador_en_comentario()`, `.vp_escanear_archivo()`, `.vp_check()` y `.vp_validar_entorno()` |
| Constantes que usa | `.vp_extensiones`, `.vp_exclusiones_dir`, `.vp_marcador_excepcion`, `.vp_etiquetas_html`, `.vp_placeholder` y `.vp_familia_rutas` |
| Paso que lo corre | `00_build.R`, antes del primer paso [00_build.R] |

Es también copia idéntica de una plantilla común a la cartera de proyectos [10_utils/10_validar_portabilidad.R].

#### `validar_portabilidad()`

Recibe si debe detenerse ante una falla crítica. Busca rutas de usuario, letras de unidad, cambios de directorio de trabajo y otras construcciones no portables, y revisa el entorno. Devuelve los hallazgos y lista las excepciones declaradas en el código. La usa el orquestador, que se detiene si hay una falla crítica [10_utils/10_validar_portabilidad.R, validar_portabilidad(); 00_build.R].

#### `validar_portabilidad_autotest()`

No recibe nada. Escribe un archivo temporal con una violación, comprueba que el validador la detecta, lo borra y comprueba que el proyecto vuelve a quedar limpio [10_utils/10_validar_portabilidad.R, validar_portabilidad_autotest()].

### `30_procesamiento/30_construir_auxiliares.R`

| Campo | Contenido |
|---|---|
| Propósito | Construir los catálogos de comunas, de SLEP y de establecimientos educacionales que usan los demás pasos |
| Insumos | De `20_insumos/auxiliares/`: `anexo_indicadores_simce.xlsx`, `caracterizacion_establecimientos.xlsx`, `20261126_directorio_slep_total_comuna.xlsx` y `20261229_postergaciones_traspaso_slep.csv`; y el directorio oficial, con `leer_directorio()` |
| Salidas | En `40_salidas/intermedios/`: `slep_cc_establecimientos.parquet`, `comunas_chile.parquet`, `sleps_chile.parquet` y `establecimientos_chile.parquet` |
| Funciones que define | Ninguna |
| Constantes que usa | `ANIO_DATOS_VIGENTE` (2025), el último año con datos, y `ANIO_EN_CURSO` (2027), que se actualiza a mano cada año |
| Paso que lo corre | Paso 30 |

En tres de sus cuatro catálogos toma solo establecimientos educacionales en funcionamiento y con matrícula; el de Costa Central sale de la caracterización, sin ese filtro. El año de traspaso sale de la columna que registra las postergaciones; los SLEP ya traspasados entran con los establecimientos de su dependencia, y los que se traspasan hasta el año en curso, con los municipales de sus comunas [30_procesamiento/30_construir_auxiliares.R, ANIO_EN_CURSO; D37-1; D37-2; D39-3].

El paso se detiene si falta una columna, si el directorio oficial no es del año `ANIO_DATOS_VIGENTE`, si un año de traspaso no es numérico o si la lista de los que no rinden el Simce no es la esperada [30_procesamiento/30_construir_auxiliares.R].

### `30_procesamiento/31_leer_normalizar.R`

| Campo | Contenido |
|---|---|
| Propósito | Leer las bases Simce, corregir sus anomalías y dejarlas en una sola tabla |
| Insumos | Las bases de `20_insumos/simce/2m/` y `20_insumos/simce/4b/`, las dos de 2013, con `bases_historicas_simce()`, las marcas de 2018 en 2° medio, con `marcas_2018()`, y el directorio oficial, con `leer_directorio()` |
| Salidas | `40_salidas/intermedios/simce_rbd.parquet`, con una fila por establecimiento educacional, prueba, año y nivel |
| Funciones que define | `extraer_prueba()`, `codigo_simbologia()`, `marcas_2018()` y `leer_una_base()` |
| Constantes que usa | `ANIO_INICIO`, `ANIOS_HISTORICOS`, `ANIOS_SIN_SIMCE`, `MOTIVOS_SIMBOLOGIA`, `CODIGOS_LITERALES_SIMBOLOGIA`, `CODIGOS_LITERALES_2014`, `ARCHIVO_MARCAS_2018`, `CODIGO_MARCADIF_2018` y `CODIGOS_SIGNO_AGENCIA` |
| Paso que lo corre | Paso 31 |

Los años salen de los nombres de los archivos, y el paso se detiene si hay años repetidos, inesperados, faltantes o distintos entre niveles [30_procesamiento/31_leer_normalizar.R]. La dependencia de cada establecimiento educacional es la del directorio oficial de 2025, aplicada a todos los años; si no está en el directorio, queda vacía [30_procesamiento/31_leer_normalizar.R].

#### `extraer_prueba()`

Recibe una base, el nivel y la prueba. Devuelve las filas de esa prueba con nombres de columna comunes. Implementa D40-6: usa la marca de los estándares de aprendizaje en las filas que la traen y, en las demás, la que acompaña al puntaje. La usa `leer_una_base()` [30_procesamiento/31_leer_normalizar.R, extraer_prueba()].

#### `codigo_simbologia()`

Recibe la marca y devuelve su código, del 1 al 4; los textos literales de las bases antiguas pasan a su código. La usa `leer_una_base()`, que detiene el proceso si aparece un código sin motivo declarado [30_procesamiento/31_leer_normalizar.R, codigo_simbologia()].

#### `marcas_2018()`

Recibe la base de 2° medio de 2018 y su formato largo, y devuelve la marca de cada fila. Implementa D40-7: los resultados que la base señala en `marcadif` llevan el código del signo con que la Agencia los muestra, que está en el archivo de marcas de ese año. Detiene el proceso si el archivo no cubre exactamente esos resultados, si repite uno, si un signo no tiene código, si un porcentaje no es el de la base o si la base trae marcas propias en un resultado. La usa `leer_una_base()` [30_procesamiento/31_leer_normalizar.R, marcas_2018()].

#### `leer_una_base()`

Recibe la ruta de una base, su nivel, su año y su estado. Devuelve las dos pruebas en formato largo, con las anomalías corregidas, el grupo socioeconómico en códigos del 1 al 5, la dependencia y las dos columnas de simbología adicional. Lee los xlsx con `readxl` y las bases de 2013 con `leer_base_simce()`. La usa el propio paso 31, una vez por archivo [30_procesamiento/31_leer_normalizar.R, leer_una_base()].

### `30_procesamiento/32_agregar_comunal.R`

| Campo | Contenido |
|---|---|
| Propósito | Agregar los resultados por comuna, grupo socioeconómico, dependencia, prueba, nivel y año |
| Insumos | `simce_rbd.parquet` y `comunas_chile.parquet`, de `40_salidas/intermedios/` |
| Salidas | `40_salidas/intermedios/simce_comunal.parquet` |
| Funciones que define | Ninguna |
| Constantes que usa | Ninguna propia |
| Paso que lo corre | Paso 32 |

Las filas sin grupo socioeconómico quedan fuera de esta tabla. El paso avisa, sin detenerse, si una comuna no está en el catálogo o si la llave se repite [30_procesamiento/32_agregar_comunal.R].

### `30_procesamiento/33_generar_html.R`

| Campo | Contenido |
|---|---|
| Propósito | Armar la página del motor de comparación, con todo lo que necesita incrustado |
| Insumos | Los parquet `simce_comunal`, `comunas_chile`, `sleps_chile`, `establecimientos_chile` y `simce_rbd`, la plantilla `30_procesamiento/33_motor_template.html`, el fragmento común del sitio y las bibliotecas JavaScript de `10_utils/` |
| Salidas | `40_salidas/motor_comparacion.html` |
| Funciones que define | `leer_texto()`, `verificar_vendor()`, `transpilar_jsx()`, `nom_de()` y `leer_simce_con_resultado()` |
| Constantes que usa | `VENDOR_JS`, con la huella de React, ReactDOM y Babel; `OPCIONES_BABEL`; `ANCLA_JSX_APERTURA` y `ANCLA_JSX_CIERRE`; `ANIOS_SIN_SIMCE`; y `MOTIVOS_SIMBOLOGIA` |
| Paso que lo corre | Paso 33 |

Los datos viajan comprimidos dentro de la página y el navegador los descomprime. Traen los catálogos, los agregados por comuna, los resultados por establecimiento educacional, el detalle de la simbología adicional y el bloque de «Avances y alertas» [30_procesamiento/33_generar_html.R]. El encabezado del script dice que lee dos archivos parquet; el código lee cinco [30_procesamiento/33_generar_html.R].

#### `leer_simce_con_resultado()`

No recibe nada: lee `simce_rbd.parquet`. Devuelve solo las filas con resultado por estándar y comprueba el umbral de evaluados. Aplica una vez la regla de D36-1 para que los catálogos y la tabla por establecimiento educacional usen el mismo universo; la usa el propio paso 33 [30_procesamiento/33_generar_html.R, leer_simce_con_resultado()].

### `10_utils/10_alertas.R`

| Campo | Contenido |
|---|---|
| Propósito | Calcular las reglas y las cifras de la pestaña «Avances y alertas» |
| Insumos | Las tablas `simce_rbd`, `sleps_chile` y `comunas_chile`, que recibe ya cargadas |
| Salidas | Ninguna en disco: entrega el bloque `alertas` de los datos del motor |
| Funciones que define | `percentil_alertas()`, `clasificar_alertas()`, `resumir_alertas()`, `armar_alertas()`, `referencia_nacional()` y `.tests_alertas()` |
| Constantes que usa | `ALERTAS_P_FOCO` (0,20), `ALERTAS_P_SOBRE` (0,80), `ALERTAS_SALTO` (0,25), `ALERTAS_NIVELES`, `ALERTAS_PRUEBAS`, `ALERTAS_N_SERIE` (4), `ALERTAS_CLAVES`, `ALERTAS_MOTIVOS`, `ALERTAS_N_COMUNAS` (5) y `UMBRAL_EVALUADOS` |
| Paso que lo corre | Lo carga el paso 33 [30_procesamiento/33_generar_html.R] |

#### `percentil_alertas()`

Recibe los resultados. Devuelve las filas con resultado, con la posición de su porcentaje en Adecuado entre los establecimientos educacionales del país del mismo grupo socioeconómico, año, nivel y prueba: el rango menos 0,5, dividido por el número de resultados, con los empates promediados. La usa `clasificar_alertas()` [10_utils/10_alertas.R, percentil_alertas(); D37-9].

#### `clasificar_alertas()`

Recibe los resultados, el último año y el anterior. Devuelve la prioridad o el avance de cada establecimiento educacional y nivel, los que quedan fuera del cálculo con su motivo, y el cambio frente al año anterior. Implementa D37-9 y la usa `armar_alertas()` [10_utils/10_alertas.R, clasificar_alertas()].

#### `resumir_alertas()`

Recibe la clasificación, los establecimientos educacionales de un territorio y los niveles. Devuelve las cifras de los párrafos y de las tarjetas, con las cinco comunas que concentran más casos. La usa `armar_alertas()` [10_utils/10_alertas.R, resumir_alertas()].

#### `armar_alertas()`

Recibe los resultados y los catálogos de SLEP y de comunas. Devuelve el bloque completo para el país, cada región, cada SLEP y cada comuna, con la serie de los últimos cuatro años con datos. La usa el paso 33 [10_utils/10_alertas.R, armar_alertas(); 30_procesamiento/33_generar_html.R].

#### `referencia_nacional()`

Recibe la clasificación y devuelve, por nivel y sin sumar niveles, el porcentaje de establecimientos educacionales del país en foco de apoyo. La usa `armar_alertas()` [10_utils/10_alertas.R, referencia_nacional()].

#### `.tests_alertas()`

No recibe nada. Corre 16 casos escritos a mano sobre el percentil, la clasificación y el resumen, y se detiene si uno falla [10_utils/10_alertas.R, .tests_alertas()].

### `10_utils/10_html.R`

| Campo | Contenido |
|---|---|
| Propósito | Reunir lo que comparten los generadores de las dos páginas: marcadores, encabezado, menú y tipografía |
| Insumos | `30_procesamiento/33_fragmento_sitio.html` y las dos fuentes de `10_utils/fuentes/` |
| Salidas | Ninguna en disco: devuelve texto HTML |
| Funciones que define | `reemplazar_literal()`, `enumerar_anios()`, `tramo_anios()`, `sustituir_anios()`, `bloque_fragmento()`, `css_fuentes_gobcl()` e `insertar_sitio()` |
| Constantes que usa | `RUTA_FRAGMENTO_SITIO`, `CARPETA_FUENTES`, `FUENTES_GOBCL`, `FORMATO_FONT_FACE`, `SITIO_PAGINAS`, los marcadores `MARCADOR_SITIO_CSS`, `MARCADOR_SITIO_HTML`, `MARCADOR_FUENTES`, `MARCADOR_ANIO_MIN`, `MARCADOR_ANIO_MAX` y los cuatro de años sin Simce, y los patrones `PATRON_SITIO_RESTO` y `PATRON_ANIO_RESTO` |
| Paso que lo corre | Lo cargan los pasos 33 y 36 [30_procesamiento/33_generar_html.R; 30_procesamiento/36_generar_trayectorias.R] |

#### `reemplazar_literal()`

Recibe un texto, un marcador y su valor. Devuelve el texto con el marcador reemplazado y se detiene si el marcador no aparece exactamente una vez. La usan los dos generadores de páginas [10_utils/10_html.R, reemplazar_literal(); 30_procesamiento/33_generar_html.R; 30_procesamiento/36_generar_trayectorias.R].

#### `enumerar_anios()` y `tramo_anios()`

La primera recibe una lista de años y la devuelve escrita con «y» o con «ni». La segunda devuelve los extremos de la lista y se detiene si los años no son consecutivos. Las usa `sustituir_anios()` [10_utils/10_html.R, enumerar_anios(); 10_utils/10_html.R, tramo_anios()].

#### `sustituir_anios()`

Recibe el texto de una página, los años con datos y los años sin Simce. Devuelve la página con esos años escritos y se detiene si queda un marcador sin reemplazar. Así una base nueva cambia los textos sin editar las plantillas. La usan los pasos 33 y 36 [10_utils/10_html.R, sustituir_anios(); 30_procesamiento/33_generar_html.R; 30_procesamiento/36_generar_trayectorias.R].

#### `bloque_fragmento()`

Recibe el fragmento común del sitio y el nombre de un bloque, y devuelve su contenido. Se detiene si el bloque no aparece una sola vez. La usa `insertar_sitio()` [10_utils/10_html.R, bloque_fragmento()].

#### `css_fuentes_gobcl()`

Recibe la carpeta y la lista de fuentes. Devuelve el estilo con las dos fuentes incrustadas y se detiene si falta un archivo o si su huella no es la declarada. La usa `insertar_sitio()` [10_utils/10_html.R, css_fuentes_gobcl()].

#### `insertar_sitio()`

Recibe una plantilla y el nombre de la página. Devuelve la plantilla con el encabezado, el menú con la entrada activa y la tipografía. La usan los pasos 33 y 36 [10_utils/10_html.R, insertar_sitio(); 30_procesamiento/33_generar_html.R; 30_procesamiento/36_generar_trayectorias.R].

### `30_procesamiento/35_generar_puntajes.R`

| Campo | Contenido |
|---|---|
| Propósito | Escribir los puntajes promedio Simce por establecimiento educacional que copia `slep_ficha_establecimiento` |
| Insumos | Las 19 bases de 1998 a 2013, con `bases_historicas_simce()`, y las de `20_insumos/simce/` |
| Salidas | En `40_salidas/intermedios/`: `simce_puntaje_rbd.parquet` y `simce_puntaje_rbd_registro.csv` |
| Funciones que define | Ninguna |
| Constantes que usa | `PATRON_BASE_PROPIA` |
| Paso que lo corre | Paso 35 |

No lee ni escribe los demás intermedios, y no va al sitio. Se detiene si hay más de una base para el mismo nivel y año [30_procesamiento/35_generar_puntajes.R; D40-1].

### `30_procesamiento/36_generar_trayectorias.R`

| Campo | Contenido |
|---|---|
| Propósito | Armar la página de la vista de trayectorias |
| Insumos | Los que lee `30_procesamiento/36_funciones_trayectorias.R` y la plantilla `30_procesamiento/36_trayectorias_template.html` |
| Salidas | `40_salidas/trayectorias_traspasos.html` |
| Funciones que define | `botones_cohortes()`, que escribe un botón por año de traspaso con su número de unidades |
| Constantes que usa | `RUTA_PLANTILLA_TRAY`, `RUTA_SALIDA_TRAY`, `MARCADOR_DATA_TRAY`, `PREFIJO_NOTA`, `PATRON_NOTA`, `MARCADOR_COHORTES`, `SALTO_GRUPO_COHORTES` y `PATRON_RED` |
| Paso que lo corre | Paso 36 |

El paso se detiene si queda un marcador sin reemplazar o si la página cargaría algo por red, y escribe el archivo de una sola vez: primero uno temporal y después el definitivo [30_procesamiento/36_generar_trayectorias.R, PATRON_RED].

### `30_procesamiento/36_funciones_trayectorias.R`

| Campo | Contenido |
|---|---|
| Propósito | Calcular los datos de la vista: universos, agregados, unidades por traspasar, referente municipal y cifras de las notas |
| Insumos | Los parquet `simce_rbd`, `sleps_chile`, `comunas_chile` y `establecimientos_chile`, y, de `20_insumos/auxiliares/`, `20261126_directorio_slep_total_comuna.xlsx` y `20261229_postergaciones_traspaso_slep.csv` |
| Salidas | Ninguna en disco: devuelve los datos de la página |
| Funciones que define | `leer_intermedio()`, `leer_olas_directorio()`, `leer_insumos_trayectorias()`, `base_valida()`, `redondear_exacto()`, `agregar_trayectorias()`, `con_todo()`, `total_y_grupos()`, `panel_fijo()`, `filas_datos()`, `orden_gse()`, `unidades_futuras()`, `filas_referente()`, `referente_en_directorio()`, `olas_referente()`, `marcas_ola()`, `construir_datos_trayectorias()`, `datos_a_json()`, `fmt_entero()`, `fmt_decimal()`, `cambios_anuales()` y `cifras_notas()` |
| Constantes que usa | `DEPE_MUNICIPAL`, `ANIO_ANCLA_REFERENTE`, `DECIMALES_PCT`, `NP_TODO`, `GSE_TOTAL`, `ID_REFERENTE`, `NOM_REFERENTE`, `ORDEN_SLEP`, `OLAS_FUTURAS`, `ORDEN_REGIONES`, `SEP_ID_FUTURO`, `SUFIJO_FUTURA`, `ARCHIVO_OLAS`, `HOJA_OLAS`, `COLUMNAS_OLAS`, `NP_NOTAS`, `UMBRAL_COMPOSICION`, `ESCALA_PCT` y las tres de la regla de filas |
| Paso que lo corre | Lo cargan el paso 36 y la batería de la vista [30_procesamiento/36_generar_trayectorias.R; 30_procesamiento/36_verificar_trayectorias.R] |

#### `leer_olas_directorio()`

No recibe nada: lee el directorio de SLEP por comuna y le aplica `aplicar_postergaciones()`. Devuelve una fila por comuna con su SLEP y su año de traspaso, sin las comunas cuyo traspaso es posterior a la última ola. Se detiene si falta una columna, si una comuna está vacía o repetida o si el año no es numérico, y cuando se detiene `aplicar_postergaciones()`. Implementa D37-1, D37-5 y D39-2 y la usa `leer_insumos_trayectorias()` [30_procesamiento/36_funciones_trayectorias.R, leer_olas_directorio()].

#### `leer_insumos_trayectorias()`

No recibe nada. Devuelve en una lista los cuatro parquet y las olas, y quita del catálogo de SLEP los que se traspasan en una ola futura, porque la vista los trata aparte. La usan el paso 36 y la batería de la vista [30_procesamiento/36_funciones_trayectorias.R, leer_insumos_trayectorias(); 30_procesamiento/36_generar_trayectorias.R; 30_procesamiento/36_verificar_trayectorias.R].

#### `base_valida()`

Recibe los resultados. Devuelve las filas que cumplen la regla de inclusión de D36-1 y se detiene si una trae menos de 10 evaluados. Deja listo el numerador de cada una como número entero, desde los estudiantes de cada nivel, que es lo que permite un solo redondeo al final (D40-2 y D40-5). La usa `construir_datos_trayectorias()` [30_procesamiento/36_funciones_trayectorias.R, base_valida()].

#### `redondear_exacto()`

Recibe un numerador y un denominador enteros. Devuelve el porcentaje con un decimal, redondeado en aritmética entera y con los empates hacia arriba. Implementa D32-3 y la usa `agregar_trayectorias()` [30_procesamiento/36_funciones_trayectorias.R, redondear_exacto()].

#### `agregar_trayectorias()`

Recibe las filas válidas y las claves. Devuelve, por clave, los porcentajes en Adecuado y en Insuficiente ponderados por evaluados, los evaluados y los establecimientos educacionales distintos. La usa `total_y_grupos()` [30_procesamiento/36_funciones_trayectorias.R, agregar_trayectorias()].

#### `panel_fijo()`

Recibe las filas y el número de años de la serie. Devuelve solo las de los establecimientos educacionales con resultado en todos los años: es la opción «Solo establecimientos con serie completa» de la vista. La usa `filas_datos()` [30_procesamiento/36_funciones_trayectorias.R, panel_fijo(); 30_procesamiento/36_trayectorias_template.html].

#### `unidades_futuras()`

Recibe los insumos y los años de traspaso vigentes. Devuelve una unidad por SLEP y año de traspaso de las olas 2027 a 2029, con los establecimientos educacionales municipales del directorio en sus comunas, y se detiene si el catálogo de olas no cuadra. Implementa D35-2 y la usa `construir_datos_trayectorias()` [30_procesamiento/36_funciones_trayectorias.R, unidades_futuras()].

#### `filas_referente()`

Recibe las filas válidas y el catálogo de SLEP. Devuelve las de los establecimientos educacionales con resultado en 2014 (`ANIO_ANCLA_REFERENTE`), municipales y fuera del catálogo. Implementa D32-2 y D40-2 y la usa `construir_datos_trayectorias()` [30_procesamiento/36_funciones_trayectorias.R, filas_referente()].

#### `referente_en_directorio()` y `olas_referente()`

La primera recibe el referente y el directorio, y devuelve los presentes con su comuna. La segunda recibe esos presentes y las olas, y cuenta cuántos traspasa cada una. Implementan D35-4 y las usa `construir_datos_trayectorias()` [30_procesamiento/36_funciones_trayectorias.R, referente_en_directorio(); 30_procesamiento/36_funciones_trayectorias.R, olas_referente()].

#### `marcas_ola()`

Recibe los años de la serie y el conteo por ola. Devuelve el año en que se dibuja cada marca, que es el primero con datos igual o posterior a la ola; no devuelve ninguna mientras la serie no llegue a una. Implementa D35-1 y la usa `construir_datos_trayectorias()` [30_procesamiento/36_funciones_trayectorias.R, marcas_ola()].

#### `construir_datos_trayectorias()`

Recibe los insumos. Devuelve la lista de datos de la página: años, fichas de las unidades, serie nacional, series por unidad, nube de comunas y nombres de comuna. Se detiene si el catálogo de SLEP no coincide con el orden declarado. La usan el paso 36 y la batería de la vista [30_procesamiento/36_funciones_trayectorias.R, construir_datos_trayectorias(); 30_procesamiento/36_generar_trayectorias.R; 30_procesamiento/36_verificar_trayectorias.R].

#### `cifras_notas()`

Recibe los insumos y los datos ya construidos. Devuelve las cifras que citan las notas metodológicas de la vista, para que no queden escritas a mano. La usa el paso 36 [30_procesamiento/36_funciones_trayectorias.R, cifras_notas(); D33-6; 30_procesamiento/36_generar_trayectorias.R].

### `30_procesamiento/33_verificar_motor.R`

| Campo | Contenido |
|---|---|
| Propósito | Batería de verificación del motor: 23 pruebas, cada una con su control positivo |
| Insumos | `40_salidas/motor_comparacion.html`, o la página cuya ruta se le entregue; las bases de `20_insumos/simce/`, la plantilla del motor, el fragmento del sitio, `20_insumos/auxiliares/20261229_postergaciones_traspaso_slep.csv`, `20_insumos/auxiliares/20261231_marcas_simce_2m_2018.csv` y `10_utils/10_html.R` |
| Salidas | Un informe en la consola; termina con código 1 si una prueba falla y no escribe en el repositorio |
| Funciones que define | Solo funciones internas de la batería |
| Constantes que usa | `ESPERADO_M9_INCL`, `ESPERADO_M9_EXCL`, `ESPERADO_M10_FILAS` y las de anchos, esperas y tolerancias de cada prueba |
| Paso que lo corre | Ninguno: se corre a mano antes de publicar [D35-21] |

### `30_procesamiento/36_verificar_trayectorias.R`

| Campo | Contenido |
|---|---|
| Propósito | Batería de verificación de la vista de trayectorias, en cuatro familias: datos, dibujo, coherencia entre tabla y gráfico, y presentación |
| Insumos | Los parquet `simce_rbd`, `sleps_chile` y `establecimientos_chile`; el directorio de SLEP por comuna y `20_insumos/auxiliares/20261229_postergaciones_traspaso_slep.csv`; `40_salidas/trayectorias_traspasos.html`; y la maqueta `50_documentacion/andamios/mockup_trayectoria_traspasos.html` |
| Salidas | Un informe en la consola; termina con código 1 si una prueba falla y no escribe en el repositorio |
| Funciones que define | Solo funciones internas de la batería |
| Constantes que usa | `TOL`, `ESPERADO_FILAS_VALIDAS`, `ESPERADO_FILAS_SIMB`, `ESPERADO_POR_OLA`, `ESPERADO_EST_FUTURAS`, `ESPERADO_REF_CAT`, `ESPERADO_REF_VIG`, `ESPERADO_REF_OLAS`, `ESPERADO_REF_SIN_OLA` y las del navegador |
| Paso que lo corre | Ninguno: se corre a mano, después del paso 36 y antes de publicar [D35-21] |

### `30_procesamiento/34_historico_pct_adecuado_costa_central.R`

| Campo | Contenido |
|---|---|
| Propósito | Calcular el histórico del porcentaje en Adecuado de las cuatro comunas de Costa Central con dependencia Servicio Local, con los grupos socioeconómicos combinados |
| Insumos | `40_salidas/intermedios/simce_rbd.parquet` |
| Salidas | `40_salidas/historico_pct_adecuado_costa_central.xlsx`, con una hoja por nivel y prueba |
| Funciones que define | `extraer_hoja()` |
| Constantes que usa | `COMUNAS_COSTA_CENTRAL_COD` y `DEPE2_SLEP` |
| Paso que lo corre | Ninguno: el paso 34 no está en el orquestador [00_build.R] |

El script pondera por evaluados e incluye las filas con marca, pero no aplica la condición de que los tres porcentajes sumen entre 99 y 101, aunque D36-1 lo da por alineado con su regla [30_procesamiento/34_historico_pct_adecuado_costa_central.R; D36-1, Deroga] (inferencia). Con la regla cambian 4 de sus 36 cifras de 4° básico y 2° medio, todas de 4° básico en 2023 y 2024, hasta en 2,25 puntos [50_triaje_auditorias.md, grupo C]. El paso se retira al ordenar el repositorio, porque el panorama territorial del motor ya muestra esa serie con la regla vigente [traspaso v38 §8].

### `00_escanear_proyecto.R`

| Campo | Contenido |
|---|---|
| Propósito | Sacar una foto de la estructura del repositorio |
| Insumos | Los nombres de carpetas y archivos del repositorio |
| Salidas | Dos archivos con sello de fecha y sus alias `estructura_actual`, en `50_documentacion/estructura/` |
| Funciones que define | `recolectar_rutas()`, `construir_arbol()`, `contar_extensiones()`, `escribir_atomico()` y `podar_snapshots()` |
| Constantes que usa | `EXCLUIR_ARCHIVO`, `DIRS_EXCLUIR` y `RETENER_SNAPSHOTS` (2) |
| Paso que lo corre | Ninguno: se corre a mano [00_build.R] |

La nota que el escáner escribe dice que todos los datos se versionan; el directorio oficial quedó fuera por D21-1 [00_escanear_proyecto.R; D21-1, Decisión adoptada].

### `30_procesamiento/33_fragmento_sitio.html`

| Campo | Contenido |
|---|---|
| Propósito | Encabezado y menú comunes de las dos páginas; no es una página por sí sola |
| Insumos | Ninguno |
| Salidas | Sus dos bloques, de estilo y de marcado, que `insertar_sitio()` pone en cada página [10_utils/10_html.R, insertar_sitio()] |
| Funciones que define | Ninguna |
| Constantes que usa | Marcadores que reemplazan los generadores [10_utils/10_html.R, sustituir_anios()] |
| Paso que lo corre | Pasos 33 y 36, por medio de `10_utils/10_html.R` [10_utils/10_html.R, RUTA_FRAGMENTO_SITIO] |

### `30_procesamiento/33_motor_template.html`

| Campo | Contenido |
|---|---|
| Propósito | Interfaz del motor, con sus tres pantallas: comparación entre territorios, panorama territorial y «Avances y alertas» |
| Insumos | Los datos que le incrusta el paso 33 |
| Salidas | En el navegador, los gráficos en SVG y PNG y tres archivos CSV |
| Funciones que define | Las de la interfaz; entre ellas `exportarCSV()`, `exportarPanoramaCSV()`, `descargarCsvAlertas()`, `getSeriesForEntity()`, `generateSeriesGseCombinado()`, `makeTooltip()` y `claveTerritorioAlertas()` |
| Constantes que usa | `MAX_ENTIDADES` (5), `ASTERISCO_UNICO` («†»), `ASTERISCO_SIMB` («‡»), `HEAT_THRESHOLDS` y los colores de cada nivel |
| Paso que lo corre | Paso 33 [30_procesamiento/33_generar_html.R] |

#### `getSeriesForEntity()`

Recibe un territorio, un grupo socioeconómico, un nivel y una prueba. Devuelve la serie por año de ese territorio, agregada en el navegador con la misma ponderación por evaluados y restando los resultados con simbología adicional si la casilla está marcada. La usan los gráficos, la tabla y `exportarCSV()` [30_procesamiento/33_motor_template.html, getSeriesForEntity()].

#### `generateSeriesGseCombinado()`

Recibe un territorio, un nivel y una prueba. Devuelve la serie con los cinco grupos socioeconómicos combinados y ponderados por evaluados. La usan el panorama territorial y `exportarPanoramaCSV()` [30_procesamiento/33_motor_template.html, generateSeriesGseCombinado()].

### `30_procesamiento/36_trayectorias_template.html`

| Campo | Contenido |
|---|---|
| Propósito | Interfaz de la vista de trayectorias: un plano animado por año, la tarjeta de la cohorte y las notas metodológicas |
| Insumos | Los datos y las cifras que le incrusta el paso 36 |
| Salidas | Ninguna: la vista no ofrece archivos para exportar |
| Funciones que define | Las de la interfaz; entre ellas `tarjeta()`, `chrome()`, `rotuloReferente()`, `descripcionReferente()` y `marcasOla()` |
| Constantes que usa | Los datos incrustados y sus marcadores |
| Paso que lo corre | Paso 36 [30_procesamiento/36_generar_trayectorias.R] |

#### `rotuloReferente()` y `descripcionReferente()`

Escriben, desde los datos, el rótulo y el recuadro del referente municipal: cuántos establecimientos educacionales lo forman, cuántos se traspasan, cuántos están en comunas con traspaso postergado y cuántos tienen resultado en el año. Implementan la presentación de D35-1, D35-4 y D37-6 [30_procesamiento/36_trayectorias_template.html, rotuloReferente(); 30_procesamiento/36_trayectorias_template.html, descripcionReferente()].

## 9. Decisiones metodológicas y su justificación

Las 14 fichas siguen el orden que aprobó el equipo: primero lo que cambia qué resultados entran en una cifra [esquema aprobado]. El estado de cada una sale del libro de decisiones, y «Dónde vive» se contrastó con el código [libro de decisiones; §8].

Un campo que el registro no trae empieza con «No registrado», y después dice lo que sí consta en otra fuente. Cada uno tiene su pregunta en la lista de vacíos del final [§9].

**Regla de uso de todas las cifras del sitio.** Las cifras describen resultados en una prueba. No califican a una persona, a un equipo ni a un establecimiento educacional, no sirven para ordenarlos en una lista de posiciones, y las anteriores a un traspaso no se leen como resultados del Servicio Local [20261231_decision_documentacion_aprobada.md, 2]. Rige para todas las fichas de esta sección, tengan o no un límite propio.

### D36-1. Entra al cálculo todo resultado por estándar que publica la Agencia

| Campo | Contenido |
|---|---|
| Identificador, fecha, sesión y estado | D36-1, 2026-11-09, sesión 36. Enmendada: D40-6 y D40-7 precisan qué marca define la simbología adicional, y D40-3, qué motivo llevan los códigos de 2015 [libro de decisiones] |
| Qué se decidió | Entra toda fila de establecimiento educacional y prueba cuyos tres porcentajes existen y suman entre 99 y 101, con o sin marca de la Agencia. El mínimo de 10 evaluados deja de filtrar: si una fila con resultado trae menos, el build se detiene [D36-1 §1] |
| Alternativas descartadas | Quitar solo el filtro de la marca y conservar el mínimo como filtro, porque no excluye ningún resultado válido; conservar la regla y explicar la diferencia, porque el motor no replicaría las cifras de la Agencia; y usar solo una nota, o una nota y una columna, porque el titular eligió el signo con una casilla para excluir [D36-1, Alternativas descartadas] |
| Justificación | El motor mostraba menos establecimientos educacionales y evaluados que la página de la Agencia, porque excluía toda fila con marca; con la regla nueva replica sus cifras [D36-1, Contexto; D36-1, Alternativas descartadas] |
| Evidencia | En las 18 bases había 142.353 filas con resultado, y 2.008 de ellas traían marca; las 8.216 con los tres porcentajes en 0 no son resultados. En Costa Central, 4° básico, Lectura 2025, el motor mostraba 54 establecimientos educacionales y 1.184 evaluados donde la Agencia publica 55 y 1.194 [D36-1, Contexto]. Desde D37-7 las filas con simbología adicional son 1.699 [D37-7, Efectos medidos]. Con 2013 son 157.920 filas con resultado [D40-2, Efectos medidos], y con D40-6 y D40-7, 2.260 de ellas con simbología adicional [D40-7, Efectos medidos] |
| Qué se acepta a cambio | **No registrado.** |
| Dónde vive | `SUMA_NIVELES_MIN`, `SUMA_NIVELES_MAX` y `UMBRAL_EVALUADOS`, en `10_utils/10_configuracion.R`; la regla, en `fila_con_resultado()` para el motor y en `base_valida()` para la vista [10_utils/10_utils.R, fila_con_resultado(); 30_procesamiento/36_funciones_trayectorias.R, base_valida()] |
| Cómo se ajusta | **No registrado.** En el código, el rango se cambia en dos constantes, y ese cambio alcanza a las dos páginas [10_utils/10_configuracion.R, SUMA_NIVELES_MIN] |
| Cómo se verifica | Costa Central, 4° básico 2025: Lectura, 55 establecimientos educacionales y 1.194 evaluados, y 54 y 1.184 con la casilla marcada; Matemática, 53 y 1.187, y 52 y 1.175 [D36-1, Verificación]. La batería del motor comprueba las cifras de Lectura, y la de la vista, el total de filas [30_procesamiento/33_verificar_motor.R, ESPERADO_M9_INCL; 30_procesamiento/36_verificar_trayectorias.R, ESPERADO_FILAS_VALIDAS] |
| Qué no autoriza | Sin un límite propio: rige la regla de uso de esta sección [§9] |
| Antecedentes de la regla | Deroga la opción que excluía toda fila con marca, fijada en las glosas, y la regla de filas de D33-1, que la aplicaba en la vista [D36-1, Deroga; 50_documentacion/activa/referencia_glosas_simce.md, A2; D33-1] |
| Presentación asociada | El signo «‡» en toda cifra que incorpora uno o más de esos resultados; la casilla para excluirlos, desmarcada al abrir, con la lista de excluidos y su motivo; dos columnas en los CSV; y una nota metodológica [D36-1 §3; D36-1 §4; D36-1 §5; D36-1 §6] |
| Pendiente derivado | La casilla de exclusión en la vista de trayectorias, en una segunda fase [D36-1 §7]. La actualización del directorio a 2026 quedó para después, porque cambia las olas y el referente [D36-2] |

### D40-6. La simbología adicional de 2014 es la que muestra la Agencia

| Campo | Contenido |
|---|---|
| Identificador, fecha, sesión y estado | D40-6, 2026-12-31, sesión 40. Vigente. Reemplaza a D37-7 [libro de decisiones] |
| Qué se decidió | Un resultado de 2014 lleva la simbología con que la Agencia lo muestra en sus informes. La trae la columna de marca del puntaje; la de los estándares solo dice por qué falta un resultado |
| Alternativas descartadas | Conservar D37-7, porque dejaba sin signo resultados que la Agencia marca |
| Justificación | D37-7 suponía que la Agencia no marcaba los estándares de 2014. Sus informes en PDF muestran lo contrario [D40-6, Evidencia] |
| Evidencia | En los 8 informes revisados, los 13 resultados con marca llevan su signo y los 3 sin marca no llevan ninguno: «*» para las causas ajenas a la Agencia y «**» para «Alumnos insuficientes». Son 309 filas: 265 y 44 [D40-6, Evidencia; D40-6, Efectos medidos] |
| Qué se acepta a cambio | Las cifras de simbología de 2014 publicadas antes del cambio quedan reemplazadas [D40-6, Efectos medidos] |
| Dónde vive | `extraer_prueba()` y `codigo_simbologia()`, y la constante `CODIGOS_LITERALES_2014` [30_procesamiento/31_leer_normalizar.R; 10_utils/10_configuracion.R] |
| Cómo se ajusta | Si una base futura trae las dos columnas, se usa la de los estándares en las filas que la traen y la otra en las demás [30_procesamiento/31_leer_normalizar.R, extraer_prueba()] |
| Cómo se verifica | M22, en la batería del motor, contra las dos bases de 2014, y D14, en la de la vista [30_procesamiento/33_verificar_motor.R; 30_procesamiento/36_verificar_trayectorias.R, ESPERADO_FILAS_SIMB] |
| Qué no autoriza | Sin un límite propio: rige la regla de uso de esta sección [§9]. Consta que las filas que entran al cálculo no cambian, y que las cifras por defecto tampoco [D40-6, Efectos medidos] |
| Antecedentes de la regla | Precisa el punto 2 de D36-1, que definió el resultado con simbología adicional sin distinguir las dos marcas de 2014, y reemplaza la elección de D37-7 [D36-1 §2; D37-7] |
| Presentación asociada | El signo «‡» de 2014 y lo que excluye la casilla en ese año. La nota de la vista pasa de 520 resultados con simbología adicional a 640 [D40-6, Efectos medidos] |
| Pendiente derivado | Ninguno. El que había, corregir los textos de la suite de documentación, se cerró al retirarla [20261231_decision_documentacion_aprobada.md, 3] |

### D40-7. La simbología adicional de 2018 en 2° medio es la que muestra la Agencia

| Campo | Contenido |
|---|---|
| Identificador, fecha, sesión y estado | D40-7, 2026-12-31, sesión 40. Vigente [libro de decisiones] |
| Qué se decidió | Los resultados de 2° medio de 2018 llevan la simbología con que la Agencia los muestra en la ficha o en el informe de cada establecimiento educacional, porque su base no la trae |
| Alternativas descartadas | Deducir las marcas solo con las bases de 2017 y 2022, porque dejaba 34 resultados sin resolver [D40-7, Alternativas descartadas] |
| Justificación | Sin las marcas, 2018 quedaba sin «‡» y la casilla no quitaba nada en ese año y nivel [D40-7, Contexto] |
| Evidencia | De los 246 resultados que la base señala, 120 llevan «*» y 126 no llevan signo. Los 212 que deciden las bases de 2017 y 2022 coinciden con lo leído [D40-7, Evidencia] |
| Qué se acepta a cambio | Un insumo leído en la página de la Agencia, y no en una base [D40-7] |
| Dónde vive | `marcas_2018()`, las constantes `ARCHIVO_MARCAS_2018`, `CODIGO_MARCADIF_2018` y `CODIGOS_SIGNO_AGENCIA`, y `20_insumos/auxiliares/20261231_marcas_simce_2m_2018.csv` [30_procesamiento/31_leer_normalizar.R; 10_utils/10_configuracion.R] |
| Cómo se ajusta | Si la Agencia publica la base con las marcas, el paso 31 se detiene, y se retira el archivo [30_procesamiento/31_leer_normalizar.R, marcas_2018()] |
| Cómo se verifica | M23, en la batería del motor, y D14, en la de la vista: 2.260 filas con simbología [30_procesamiento/33_verificar_motor.R; 30_procesamiento/36_verificar_trayectorias.R, ESPERADO_FILAS_SIMB] |
| Qué no autoriza | Sin un límite propio: rige la regla de uso de esta sección [§9]. Consta que ninguna cifra por defecto cambia [D40-7, Efectos medidos] |
| Antecedentes de la regla | Precisa el punto 2 de D36-1 y corrige a D40-5, que daba estas marcas por irrecuperables [D36-1 §2; D40-5] |
| Presentación asociada | El signo «‡» de 2018 en 2° medio, lo que excluye la casilla ese año y la nota de la vista, que pasa de 640 resultados con simbología adicional a 677 [D40-7, Efectos medidos] |
| Pendiente derivado | Que `slep_ficha_establecimiento` apruebe el archivo nuevo cuando lo tome [D40-7, Efectos medidos] |

### D37-1. El año de traspaso sale del directorio de SLEP por comuna

| Campo | Contenido |
|---|---|
| Identificador, fecha, sesión y estado | D37-1, 2026-12-16, sesión 37. Vigente [libro de decisiones] |
| Qué se decidió | La fuente de qué comuna pertenece a qué SLEP es el directorio del 2026-11-26, y el año de traspaso es el de la columna que registra las postergaciones. Una comuna que postergó su traspaso sigue con administración municipal y no se asocia a un SLEP hasta nuevo aviso |
| Alternativas descartadas | Usar la copia del catálogo de otro proyecto, porque no se había actualizado desde este directorio; y tomar el año de la columna que usa ese catálogo, porque deja a Chacabuco y Los Viñedos en 2027 [D37-1, Por qué no la copia] |
| Justificación | Esa columna registra las postergaciones, y el calendario de traspasos cambió durante 2026 [D37-1, Contexto] |
| Evidencia | Según el directorio, Chacabuco y Los Viñedos pasan a enero de 2028; Del Litoral, Los Cerezos y Los Copihues se traspasan el 1 de julio de 2027; y Zapallar, El Carmen y Santo Domingo siguen con administración municipal, sin fecha [D37-1, Contexto] |
| Qué se acepta a cambio | El directorio es de una fecha, y los municipios podían pedir la postergación hasta un mes antes del traspaso. Santo Domingo trae datos incoherentes y queda fuera del motor y de las olas [D37-1, Riesgos y cómo se actualiza] |
| Dónde vive | `30_procesamiento/30_construir_auxiliares.R`, para el motor, y `leer_olas_directorio()`, para la vista [30_procesamiento/30_construir_auxiliares.R; 30_procesamiento/36_funciones_trayectorias.R, leer_olas_directorio()] |
| Cómo se ajusta | Se copia el directorio nuevo con su nombre fechado y se cambia ese nombre en tres lugares: el paso 30, `ARCHIVO_OLAS` y la batería de la vista [D37-1, Riesgos y cómo se actualiza] |
| Cómo se verifica | El paso 30 se detiene si falta una columna o si un año no es numérico [30_procesamiento/30_construir_auxiliares.R]. La batería de la vista cuenta las olas que salen del directorio [30_procesamiento/36_verificar_trayectorias.R, ESPERADO_POR_OLA] |
| Qué no autoriza | Sin un límite propio: rige la regla de uso de esta sección [§9] |
| Antecedentes de la regla | Los SLEP salían del archivo `20_insumos/auxiliares/listado_slep_2026.xlsx`, retirado [D37-4] |
| Presentación asociada | El motor nombra los años de traspaso posteriores al último dato, y la vista agrupa las unidades por año de traspaso [D37-8; 30_procesamiento/36_generar_trayectorias.R, botones_cohortes()] |
| Correcciones posteriores | Las comunas que postergaron su traspaso después de la fecha del directorio llevan su año corregido en un archivo aparte [D39-2] |
| Pendiente derivado | Confirmar la fila de Santo Domingo con quien mantiene el directorio [D37-1, Riesgos y cómo se actualiza; traspaso v40 §11] |

### D37-2. Entran al motor los SLEP que se traspasan hasta el año en curso

| Campo | Contenido |
|---|---|
| Identificador, fecha, sesión y estado | D37-2, 2026-12-16, sesión 37. Enmendada: D39-3 cambia el límite al año en curso [libro de decisiones] |
| Qué se decidió | Entran los SLEP traspasados hasta el último año con datos, con sus establecimientos educacionales, y los que se traspasan después y hasta el año en curso, con los municipales de sus comunas [D39-3]. En su fecha llegaba al año siguiente al año en curso [D37-2]. El año en curso se escribe a mano; la fecha del sistema solo avisa si no coincide |
| Alternativas descartadas | **No registrado.** |
| Justificación | El filtro no mostraba los SLEP que asumen en 2027 [D37-2, Contexto]. Hasta el año en curso, un SLEP ya administra sus establecimientos educacionales o está por recibirlos, y puede usar esos resultados como diagnóstico; un traspaso posterior todavía puede postergarse por decreto [D39-3, Contexto]. El año se escribe a mano para que una corrida no cambie según la fecha en que se hace [20261231_decision_documentacion_aprobada.md, 4] |
| Evidencia | Entran 9 SLEP con traspaso en 2027, en 48 comunas y con 720 establecimientos educacionales municipales; las cifras ya publicadas no cambian [D37-2, Efectos medidos]. Desde D39-2 son 43 comunas y 655 establecimientos educacionales [D39-2, Condición para publicar] |
| Qué se acepta a cambio | El año en curso hay que actualizarlo a mano cada año [D37-2, Riesgos y cómo se actualiza] |
| Dónde vive | `ANIO_EN_CURSO` y `ANIO_DATOS_VIGENTE` [30_procesamiento/30_construir_auxiliares.R, ANIO_EN_CURSO] |
| Cómo se ajusta | Se cambia `ANIO_EN_CURSO`: al subirlo un año entran los SLEP que se traspasan ese año [30_procesamiento/30_construir_auxiliares.R, ANIO_EN_CURSO; D39-3, Riesgos y cómo se actualiza] |
| Cómo se verifica | El paso 30 informa cuántos SLEP por traspasar entraron y avisa si el año escrito no es el del sistema [30_procesamiento/30_construir_auxiliares.R, ANIO_EN_CURSO]. La batería del motor comprueba que la nota nombre sus años de traspaso y, con M17, que el catálogo llegue hasta `ANIO_EN_CURSO` y no más allá [30_procesamiento/33_verificar_motor.R, TEXTO_NOTA_TRASPASO y M17] |
| Qué no autoriza | Sin un límite propio: rige la regla de uso de esta sección [§9]. Consta en el producto que los resultados de un SLEP por traspasar corresponden a la administración municipal previa, y que las cifras anteriores al traspaso no son atribuibles al SLEP [30_procesamiento/33_motor_template.html] |
| Antecedentes de la regla | La regla anterior tomaba solo el año siguiente al del directorio oficial, que era 2026 [D37-2, Contexto] |
| Presentación asociada | La nota de la tabla nombra los traspasos de 2026 y 2027 y dice que esos SLEP van con los establecimientos educacionales que administran o administrarán desde su traspaso [D37-8] |
| Pendiente derivado | Actualizar `ANIO_EN_CURSO` cada enero [D39-3, Riesgos y cómo se actualiza] |

### D32-2. El referente municipal se ancla en 2014

| Campo | Contenido |
|---|---|
| Identificador, fecha, sesión y estado | D32-2, 2026-09-24, sesión 32. Enmendada: D35-1 mantiene el universo y agrega el rótulo y la marca de ola [libro de decisiones] |
| Qué se decidió | El referente y la nube de comunas de la vista los forman los establecimientos educacionales municipales, fuera del catálogo de Servicios Locales, con resultado en 2014 |
| Alternativas descartadas | Quitar el ancla de 2014, porque el referente cambiaría de composición año a año, que es lo que la vista promete controlar |
| Justificación | Sin el ancla, el referente cambia de composición año a año, que es lo que la vista promete controlar. El diagnóstico que llevó a revisar la regla resultó errado: la maqueta original nunca excluyó el grupo socioeconómico alto |
| Evidencia | Sin el ancla, el referente pasaba a 1.612 establecimientos educacionales y la nube a 181 comunas. El único municipal de grupo alto fuera de los Servicios Locales no tiene resultado en 2014 |
| Qué se acepta a cambio | **No registrado.** |
| Dónde vive | `filas_referente()`, en `30_procesamiento/36_funciones_trayectorias.R` [30_procesamiento/36_funciones_trayectorias.R, filas_referente()] |
| Cómo se ajusta | **No registrado.** En el código, el ancla es `ANIO_ANCLA_REFERENTE`; hasta D40-2 era el primer año de la serie [30_procesamiento/36_funciones_trayectorias.R, ANIO_ANCLA_REFERENTE] |
| Cómo se verifica | La prueba D9 de la batería de la vista compara el total con la suma de todos los grupos dentro del universo anclado, con control positivo |
| Qué no autoriza | Sin un límite propio: rige la regla de uso de esta sección [§9] |
| Antecedentes de la regla | Corrige un diagnóstico del traspaso v31, que atribuía la diferencia a la exclusión de un grupo socioeconómico |
| Presentación asociada | Las notas de la vista declaran la regla, y el rótulo dice el tamaño del grupo [30_procesamiento/36_trayectorias_template.html, rotuloReferente(); D35-1] |
| Pendiente derivado | Decidir un referente nuevo junto con los traspasos futuros [traspaso v33 §11; traspaso v34 §11]. Lo cerró D35-1, que mantuvo el grupo [D35-1] |

### D35-1. El referente se rotula con su tamaño y con una marca por ola

| Campo | Contenido |
|---|---|
| Identificador, fecha, sesión y estado | D35-1, 2026-09-24, sesión 35. Enmendada: D35-4 corrige los conteos por ola y el rótulo [libro de decisiones] |
| Qué se decidió | El referente sigue anclado en 2014. La leyenda dice cuántos establecimientos educacionales lo forman y cuántos tienen resultado en el año y la prueba elegidos, y una marca señala el año en que el grupo pierde una ola de traspaso |
| Alternativas descartadas | Un referente dinámico, con los municipales de cada año: cambia de composición todos los años, mueve el nivel entre 1,2 y 1,8 puntos y no aporta frente a lo que se esperaba, porque el grupo fijo ya baja con cada ola |
| Justificación | La composición del grupo cambia con cada ola; sin la marca, ese salto se leería como un cambio en el aprendizaje |
| Evidencia | Ningún establecimiento educacional del referente se traspasó entre 2014 y 2025. Con los mismos años, el grupo que queda tras la ola 2027 difiere hasta 1,1 puntos del completo, y el que queda solo con la ola 2029, entre 3,2 y 4,5 puntos en 4° básico, Lectura. Son mediciones del 2026-09-24, anteriores a D36-1 |
| Qué se acepta a cambio | El referente se acaba con la ola 2029 [D35-1, Contexto] |
| Dónde vive | `marcas_ola()`, en R, y `rotuloReferente()` y `marcasOla()`, en la plantilla de la vista [30_procesamiento/36_funciones_trayectorias.R, marcas_ola(); 30_procesamiento/36_trayectorias_template.html, rotuloReferente(); 30_procesamiento/36_trayectorias_template.html, marcasOla()] |
| Cómo se ajusta | **No registrado.** En el código, las olas se declaran en `OLAS_FUTURAS` y los años de la marca se calculan desde los datos [30_procesamiento/36_funciones_trayectorias.R, OLAS_FUTURAS] |
| Cómo se verifica | Las pruebas R1 a R4 de la batería de la vista, con control positivo. El tamaño vigente es 1.333; el registro cuenta 1.299, porque es anterior a D36-1 [30_procesamiento/36_verificar_trayectorias.R, ESPERADO_REF_CAT; D35-1, Batería; D36-1 §1] (inferencia) |
| Qué no autoriza | Sin un límite propio: rige la regla de uso de esta sección [§9] |
| Antecedentes de la regla | Amplía D32-2 y levanta, para el rótulo y las marcas, una decisión anterior que solo consta en un traspaso, D34-4 [D35-1; libro de decisiones] |
| Presentación asociada | El rótulo del referente en la leyenda y una línea punteada con el texto «sale la ola». Con datos hasta 2025 no se dibuja ninguna [D35-1, Qué no cambia; 30_procesamiento/36_trayectorias_template.html, marcasOla()] |
| Pendiente derivado | Definir qué muestra la vista cuando el referente se acabe; se decide cuando la Agencia publique el Simce 2028 [D35-1, Pendientes derivados] |

### D35-4. El referente se cuenta por ola con el directorio

| Campo | Contenido |
|---|---|
| Identificador, fecha, sesión y estado | D35-4, 2026-09-25, sesión 35. Enmendada: D37-6 precisa cómo se nombra a los presentes en el directorio [libro de decisiones] |
| Qué se decidió | Cada establecimiento educacional del referente que está presente en el directorio se cuenta en la ola de la comuna que el directorio le registra; los que cerraron se descuentan aparte desde el inicio |
| Alternativas descartadas | Contar a los que el directorio registra como municipales, porque su actualización anual los sacaría por la razón equivocada; y conservar la regla anterior, que usaba la comuna de la última fila Simce, porque dejaba cerrados dentro de las olas |
| Justificación | Se cuenta la presencia y no la dependencia, para que la actualización anual del directorio no saque a un establecimiento educacional por la razón equivocada |
| Evidencia | La regla anterior dejaba 12 cerrados dentro de las olas y 5 fuera. En su fecha, el registro contó 475, 406 y 401 por ola; hoy son 374, 481 y 408, que suman 1.263, más 53 en comunas postergadas [D35-4; D39-2, Efectos medidos] |
| Qué se acepta a cambio | **No registrado.** |
| Dónde vive | `referente_en_directorio()` y `olas_referente()` [30_procesamiento/36_funciones_trayectorias.R, referente_en_directorio(); 30_procesamiento/36_funciones_trayectorias.R, olas_referente()] |
| Cómo se ajusta | **No registrado.** |
| Cómo se verifica | Las pruebas R5 y R6 de la batería de la vista [30_procesamiento/36_verificar_trayectorias.R, ESPERADO_REF_OLAS] |
| Qué no autoriza | Sin un límite propio: rige la regla de uso de esta sección [§9]. Consta que ninguna cifra de aprendizaje cambia [D35-4] |
| Antecedentes de la regla | Antes se usaba la comuna de la última fila Simce de cada establecimiento educacional [D35-4] |
| Presentación asociada | El rótulo dice cuántos municipales había en 2014, cuántos se traspasan y cuántos tienen resultado en el año, con todas las cifras calculadas desde los datos [D35-4] |
| Pendiente derivado | Decidir qué muestra la vista cuando el referente se acabe y actualizar el directorio una vez al año [traspaso v35 §11] |

### D35-2. La vista suma los SLEP de las olas 2027 a 2029

| Campo | Contenido |
|---|---|
| Identificador, fecha, sesión y estado | D35-2, 2026-09-24, sesión 35. Superada en parte: D37-5 reemplaza la fuente del catálogo de olas [libro de decisiones] |
| Qué se decidió | Los SLEP que se traspasan en 2027, 2028 y 2029 entran a la vista como cohortes, y todo su itinerario se muestra como previo al traspaso mientras no se traspasen. Hay una unidad por SLEP y año de traspaso, con los establecimientos educacionales que el directorio registra como municipales en sus comunas |
| Alternativas descartadas | Agregar esas unidades al catálogo que alimenta el motor, porque el motor habría ganado 37 territorios que nadie pidió |
| Justificación | Aunque esos servicios todavía no funcionan, sus establecimientos educacionales existen y tienen resultados |
| Evidencia | En su fecha eran 37 unidades con 2.564 establecimientos educacionales, de los que 1.593 tenían algún resultado válido. Desde D37-5 son 34 unidades, con 9, 12 y 13 por ola, y 2.534 establecimientos educacionales [D35-2; D37-5, Efectos medidos]. Desde D39-2, 2.469 [D39-2, Efectos medidos] |
| Qué se acepta a cambio | La lista de cada unidad depende de la vigencia del directorio, que se actualiza una vez al año [D35-2, Vigencia del directorio] |
| Dónde vive | `unidades_futuras()` y `OLAS_FUTURAS` [30_procesamiento/36_funciones_trayectorias.R, unidades_futuras(); 30_procesamiento/36_funciones_trayectorias.R, OLAS_FUTURAS] |
| Cómo se ajusta | Se cambia `OLAS_FUTURAS`: el código se detiene si el catálogo trae un año que no está ahí ni es una cohorte vigente [30_procesamiento/36_funciones_trayectorias.R, unidades_futuras()] |
| Cómo se verifica | Las pruebas C1 a C5 de la batería de la vista, con control positivo; C3 comprueba que no cambien las filas de las 36 unidades vigentes ni las del referente [D35-2, Batería; 30_procesamiento/36_verificar_trayectorias.R, ESPERADO_EST_FUTURAS] |
| Qué no autoriza | Sin un límite propio: rige la regla de uso de esta sección [§9] |
| Antecedentes de la regla | Hasta entonces la vista mostraba solo los 36 SLEP ya traspasados. La fuente original del catálogo, `20_insumos/auxiliares/dim_slep_comunas.csv`, quedó sin uso con D37-5 [D35-2; D37-5] |
| Presentación asociada | Un botón por año de traspaso, y el itinerario dibujado como «aún no traspasado» [D35-2, Metodología; 30_procesamiento/36_generar_trayectorias.R, botones_cohortes()] |
| Pendiente derivado | Actualizar el directorio una vez al año [D35-2, Pendientes derivados] |

### D37-5. Las olas de la vista salen del directorio de SLEP por comuna

| Campo | Contenido |
|---|---|
| Identificador, fecha, sesión y estado | D37-5, 2026-12-16, sesión 37. Vigente [libro de decisiones] |
| Qué se decidió | La vista toma sus olas del mismo directorio que el motor, con el año de D37-1. Una comuna con traspaso posterior a la última ola queda como «postergada sin fecha»: no forma una ola, y sus establecimientos educacionales siguen en el referente |
| Alternativas descartadas | Seguir con la copia del catálogo de otro proyecto, porque no se había actualizado y tomaba el año de una columna que no refleja las postergaciones [D37-5, Por qué no la copia] |
| Justificación | Leer el directorio en este repositorio deja al motor y a la vista con una sola fuente [D37-5, Por qué no la copia] |
| Evidencia | Las unidades por ola 2027, 2028 y 2029 pasan de 13, 11 y 13 a 9, 12 y 13, y sus establecimientos educacionales, de 2.564 a 2.534. El referente sigue en 1.333, con 1.316 presentes en el directorio y 17 cerrados [D37-5, Efectos medidos]. Desde D39-2 son 2.469 [D39-2, Efectos medidos] |
| Qué se acepta a cambio | Todo año posterior a 2029 cuenta como postergación sin fecha, también una ola real de 2030 si el directorio la trajera; el build lo informa [D37-5, Riesgos y cómo se actualiza] |
| Dónde vive | `ARCHIVO_OLAS` y `leer_olas_directorio()` [30_procesamiento/36_funciones_trayectorias.R, ARCHIVO_OLAS; 30_procesamiento/36_funciones_trayectorias.R, leer_olas_directorio()] |
| Cómo se ajusta | Con un directorio nuevo se cambia el nombre del archivo en los tres lugares que lo fijan, y se recalculan los valores esperados de las pruebas que cuentan las olas [D37-5, Riesgos y cómo se actualiza] |
| Cómo se verifica | Las pruebas C1, C5, R3 a R6 y R8 de la batería de la vista [D37-5, Riesgos y cómo se actualiza; 30_procesamiento/36_verificar_trayectorias.R, ESPERADO_REF_SIN_OLA] |
| Qué no autoriza | Sin un límite propio: rige la regla de uso de esta sección [§9] |
| Antecedentes de la regla | Reemplaza la fuente que fijó D35-2 [D37-5; D35-2] |
| Presentación asociada | Las unidades de cada cohorte y, en el rótulo del referente, los establecimientos educacionales en comunas con traspaso postergado [D37-5; D37-6] |
| Pendiente derivado | Retirar `20_insumos/auxiliares/dim_slep_comunas.csv`, que quedó sin uso, y decidir si se agrega una ola cuando el directorio traiga un año posterior a 2029 distinto del marcador [D37-5; D37-5, Riesgos y cómo se actualiza] |

### D37-6. La vista nombra aparte a los establecimientos educacionales en comunas con traspaso postergado

| Campo | Contenido |
|---|---|
| Identificador, fecha, sesión y estado | D37-6, 2026-12-16, sesión 37. Vigente [libro de decisiones] |
| Qué se decidió | El conteo de presentes en el directorio sigue incluyendo a los postergados, y la vista los nombra aparte en el rótulo, en el recuadro y en la nota. La cifra de los que se traspasan es la suma de las olas |
| Alternativas descartadas | Cambiar el conteo con un campo nuevo para los cerrados, porque da el mismo texto con más código; y dejar que el rótulo diga que se traspasan 1.316, porque sobran 7 |
| Justificación | Decir que se traspasan los 1.316 presentes sobra en 7, que están en comunas sin fecha de traspaso [D37-6; D37-6, Efectos medidos] |
| Evidencia | De los 1.316 presentes, 1.309 se traspasan entre 2027 y 2029, y 7 están en las tres comunas postergadas sin fecha [D37-6, Efectos medidos]. Desde D39-2 son 1.263 y 53, en ocho comunas [D39-2, Efectos medidos] |
| Qué se acepta a cambio | **No registrado.** |
| Dónde vive | `rotuloReferente()` y `descripcionReferente()`, en la plantilla, y `cifras_notas()`, en R [30_procesamiento/36_trayectorias_template.html, rotuloReferente(); 30_procesamiento/36_trayectorias_template.html, descripcionReferente(); 30_procesamiento/36_funciones_trayectorias.R, cifras_notas()] |
| Cómo se ajusta | Con un directorio nuevo, copiado con su nombre fechado y escrito en los tres lugares que lo fijan, la vista toma las fechas sin otro cambio de código; ante un año posterior a 2029 que no sea el marcador, hay que decidir si se suma la ola [D37-6, Riesgos y cómo se actualiza]. Sin postergados, los textos quedan como antes [D37-6] |
| Cómo se verifica | Las pruebas R6 a R8 de la batería de la vista [30_procesamiento/36_verificar_trayectorias.R, ESPERADO_REF_SIN_OLA] |
| Qué no autoriza | Sin un límite propio: rige la regla de uso de esta sección [§9] |
| Antecedentes de la regla | Precisa cómo se nombra a los presentes de D35-4 [D37-6; D35-4] |
| Presentación asociada | El rótulo dice cuántos hay «en comunas con traspaso postergado» (7 en su fecha, 53 desde D39-2), y el recuadro lo repite antes de los que cerraron [D37-6] |
| Pendiente derivado | **No registrado.** |

### D35-6. La cifra de un solo establecimiento educacional se marca con «†»

| Campo | Contenido |
|---|---|
| Identificador, fecha, sesión y estado | D35-6, 2026-09-25, sesión 35. Vigente [libro de decisiones] |
| Qué se decidió | En el motor, una cifra que viene de un solo establecimiento educacional se marca con «†» y se muestra sin atenuar, y la leyenda declara el signo |
| Alternativas descartadas | **No registrado.** |
| Justificación | El asterisco ya marca el dato preliminar en todo el motor, y volverá a usarse con la base preliminar del Simce 2026 |
| Evidencia | La atenuación que el signo reemplaza dejaba esas cifras con un contraste menor que 4,5:1; en la serie pequeña era de 2,14:1 [30_procesamiento/33_motor_template.html, ASTERISCO_UNICO] |
| Qué se acepta a cambio | **No registrado.** |
| Dónde vive | `ASTERISCO_UNICO`, en `30_procesamiento/33_motor_template.html` [30_procesamiento/33_motor_template.html, ASTERISCO_UNICO] |
| Cómo se ajusta | **No registrado.** En el código, el signo es una sola constante [30_procesamiento/33_motor_template.html, ASTERISCO_UNICO] |
| Cómo se verifica | **No registrado.** |
| Qué no autoriza | Sin un límite propio: rige la regla de uso de esta sección [§9] |
| Antecedentes de la regla | La marca de un solo establecimiento educacional usaba el asterisco. Que esas cifras se muestren y no se supriman viene de una decisión anterior, de gobernanza [D35-6; D-celda-unico-establecimiento] |
| Presentación asociada | El signo «†» junto a la cifra, una nota al pie de la tarjeta y la leyenda; el recuadro agrega «Baja representatividad — un solo establecimiento» [30_procesamiento/33_motor_template.html, NOTA_UNICO; 30_procesamiento/33_motor_template.html, makeTooltip()] |
| Pendiente derivado | **No registrado.** |

### D32-3. Los porcentajes de la vista se redondean en aritmética entera

| Campo | Contenido |
|---|---|
| Identificador, fecha, sesión y estado | D32-3, 2026-09-24, sesión 32. Vigente [libro de decisiones] |
| Qué se decidió | Los porcentajes se redondean a un decimal con numerador y denominador enteros, y los empates van hacia arriba, como la función REDONDEAR de Excel |
| Alternativas descartadas | Conservar la coma flotante y aceptar un resultado que cambia con la máquina, contra la política de reproducibilidad |
| Justificación | La coma flotante resolvía los empates exactos de forma distinta según la plataforma y el orden de las filas |
| Evidencia | De 68.840 cifras, 655 eran empates exactos: una plataforma daba 13 cifras distintas de la maqueta, y otra, 3. Con la regla, la página salió idéntica en las dos |
| Qué se acepta a cambio | 316 cifras quedan un décimo arriba de la maqueta, todas empates exactos |
| Dónde vive | `redondear_exacto()`, `ESCALA_PCT` y `DECIMALES_PCT` [30_procesamiento/36_funciones_trayectorias.R, redondear_exacto(); 10_utils/10_configuracion.R, ESCALA_PCT]. Desde D40-4 rige también en el motor, y desde D40-5 el numerador sale del número de estudiantes, en `mkPunto()` [30_procesamiento/33_motor_template.html, mkPunto()] |
| Cómo se ajusta | **No registrado.** |
| Cómo se verifica | La prueba D13 de la batería de la vista comprueba que el orden de las filas no cambia el resultado |
| Qué no autoriza | Sin un límite propio: rige la regla de uso de esta sección [§9] |
| Antecedentes de la regla | La maqueta y la primera versión del generador redondeaban en coma flotante |
| Presentación asociada | **No registrado.** En el código, la vista escribe los porcentajes con un decimal [30_procesamiento/36_funciones_trayectorias.R, DECIMALES_PCT] |
| Pendiente derivado | Ninguno desde D40-4: el motor redondea igual [D40-4] |

### D37-9. Avances y alertas se definen por la posición dentro del grupo socioeconómico

| Campo | Contenido |
|---|---|
| Identificador, fecha, sesión y estado | D37-9, 2026-12-18, sesión 37. Vigente [libro de decisiones] |
| Qué se decidió | Cada resultado recibe un percentil: su posición, según el porcentaje en Adecuado, entre los establecimientos educacionales del país del mismo grupo socioeconómico, año, nivel y prueba. Está en foco de apoyo quien queda bajo el percentil 20 en Lectura y en Matemática. La alerta es «crítica» si también lo estaba el año anterior, «alta» si no lo estaba, y de «seguimiento» si queda bajo ese percentil en una sola prueba. Los avances van solo sin alerta y en este orden: salió del foco de apoyo, subió 25 percentiles o más en las dos pruebas, o está en el percentil 80 o más en las dos |
| Alternativas descartadas | **No registrado.** El registro no las trae; el traspaso nombra dos sin dar la razón: calcular en el navegador y usar la expresión «peor situación» [traspaso v37 §8] |
| Justificación | **No registrado** por qué los umbrales son 20, 25 y 80. Consta que la regla sigue el diseño común de los tres productos del Área que usan resultados del Simce, para orientar el apoyo y reconocer lo que mejoró con una misma línea editorial [D37-9, Contexto] |
| Evidencia | En Costa Central, Simce 2025, 15 de los 60 establecimientos educacionales con resultado en las dos pruebas están en foco de apoyo: 24,5% en 4° básico y 25,0% en 2° medio, frente a 10,4% y 10,6% en el país [D37-9, Efectos medidos] |
| Qué se acepta a cambio | La lista compara posiciones y no mide diferencias estadísticamente significativas; el bloque agrega unos 0,2 MB al motor [D37-9, Riesgos] |
| Dónde vive | `ALERTAS_P_FOCO`, `ALERTAS_P_SOBRE`, `ALERTAS_SALTO`, `percentil_alertas()` y `clasificar_alertas()` [10_utils/10_alertas.R, percentil_alertas(); 10_utils/10_alertas.R, clasificar_alertas()] |
| Cómo se ajusta | **No registrado.** En el código, los tres umbrales son constantes; los textos de la pestaña también nombran el percentil 20 [10_utils/10_alertas.R, ALERTAS_P_FOCO; 30_procesamiento/33_motor_template.html] |
| Cómo se verifica | `.tests_alertas()`, con 16 casos, y tres pruebas de la batería del motor: M14 compara la tabla y las tarjetas con el cálculo en R, M15 revisa los textos y M16, el enlace del nombre y la descarga en CSV [D37-9, Efectos medidos; 10_utils/10_alertas.R, .tests_alertas(); 30_procesamiento/33_verificar_motor.R] |
| Qué no autoriza | Leer la lista como un juicio sobre un establecimiento educacional: es un punto de partida para la conversación con el equipo. Tampoco sumar niveles en un porcentaje ni promediar las dos pruebas [D37-9] |
| Antecedentes de la regla | Usa las filas de D36-1, y hace dos excepciones a la regla de no mezclar niveles ni pruebas [D37-9; README.md, Reglas de cálculo] |
| Presentación asociada | La pestaña «Avances y alertas», con tarjetas que filtran la tabla, el gráfico de posición, el panel «Cómo usar esta lista» y la descarga en CSV [D37-9]. El percentil se muestra sin decimales, truncado, para que el número visible sea menor que 20 solo si el resultado está bajo el percentil 20 [D37-9; 10_utils/10_alertas.R, armar_alertas()] |
| Pendiente derivado | Verificar desde qué año se aplicaron los estándares de 4° básico actualizados en 2019, si una trayectoria cruza ese cambio [D37-9, Riesgos] |

### Lista de vacíos para el titular

El equipo acordó completar estos campos cuando se vuelva a trabajar en cada decisión. No impiden usar ni mantener el proyecto [20261231_decision_documentacion_aprobada.md, 4].

- D36-1, «Qué se acepta a cambio»: ¿qué costo o límite se aceptó al incluir los resultados con simbología adicional?
- D36-1, «Cómo se ajusta»: ¿en qué caso se cambiaría el rango de 99 a 101 o el mínimo de 10 evaluados, y qué cifras habría que volver a comprobar?
- D37-2, «Alternativas descartadas»: ¿se evaluó otro límite para los SLEP por traspasar, y por qué se dejó de lado?
- D32-2, «Qué se acepta a cambio»: ¿qué costo se aceptó al dejar fuera a los municipales sin resultado en 2014?
- D32-2, «Cómo se ajusta»: ¿qué habría que cambiar y volver a comprobar si el ancla fuera otro año?
- D35-1, «Cómo se ajusta»: ¿qué se cambia para modificar el rótulo o la marca de ola?
- D35-4, «Qué se acepta a cambio»: ¿qué costo se aceptó al contar la presencia en el directorio y no la dependencia?
- D35-4, «Cómo se ajusta»: ¿qué se cambia para contar el referente de otra forma?
- D37-6, «Qué se acepta a cambio»: ¿qué costo se aceptó al mantener a los postergados dentro del conteo de presentes?
- D37-6, «Pendiente derivado»: ¿quedó algo por hacer después de esta decisión, o no hay pendientes?
- D35-6, «Alternativas descartadas»: ¿se evaluó otro signo u otra forma de advertir la baja representatividad?
- D35-6, «Qué se acepta a cambio»: ¿qué costo se aceptó al dejar de atenuar esas cifras?
- D35-6, «Cómo se ajusta»: ¿qué más se cambia, además de la constante, si el signo fuera otro?
- D35-6, «Cómo se verifica»: ¿qué prueba comprueba que el signo aparece solo donde corresponde?
- D35-6, «Pendiente derivado»: ¿quedó algo por hacer después de esta decisión, o no hay pendientes?
- D32-3, «Cómo se ajusta»: ¿qué se cambia para publicar otra cantidad de decimales?
- D32-3, «Presentación asociada»: ¿la vista debería decir cómo redondea?
- D37-9, «Alternativas descartadas»: ¿qué otras definiciones de alerta y de avance se evaluaron, y por qué se dejaron de lado?
- D37-9, «Justificación»: ¿por qué los umbrales son el percentil 20, los 25 percentiles de alza y el percentil 80?
- D37-9, «Cómo se ajusta»: ¿qué habría que cambiar y volver a comprobar si un umbral fuera otro?

## 10. Productos y salidas

El producto es un sitio de dos páginas públicas. GitHub Pages lo sirve desde la carpeta `docs/` de la rama `main`; la dirección está en el encabezado de `README.md` [publicacion_github_pages.md, Qué se publica; README.md]. Se actualiza cuando la Agencia publica una base nueva [20261231_decision_documentacion_aprobada.md, 4].

### 10.1 Motor de comparación

| Campo | Contenido |
|---|---|
| Qué es | Una página con tres pantallas: comparación entre territorios, panorama territorial y «Avances y alertas» [30_procesamiento/33_motor_template.html] |
| Formato | Un archivo HTML autónomo, que no carga nada por red [D31-1, Consecuencias] |
| Dónde se escribe | `40_salidas/motor_comparacion.html` [30_procesamiento/33_generar_html.R] |
| Dónde se publica | `docs/index.html`, copia íntegra de la anterior [publicacion_github_pages.md, Qué se publica] |
| Desde cuándo | El motor, desde el 2026-06-08; el panorama, desde el 2026-08-29; «Avances y alertas», desde el 2026-12-18 [commit b0352dd; commit 838e265; commit e38dcde] |
| Quién lo usa | El Área de Monitoreo y Seguimiento del SLEP Costa Central; la publicación es abierta [backlog, objetivo] |
| Qué exporta | Los gráficos en SVG y PNG y la tabla en CSV, desde la comparación; lo mismo desde el panorama; y la lista filtrada en CSV, desde «Avances y alertas» [30_procesamiento/33_motor_template.html, exportarCSV(); 30_procesamiento/33_motor_template.html, exportarPanoramaCSV(); 30_procesamiento/33_motor_template.html, descargarCsvAlertas()] |

La pantalla de comparación admite hasta cinco territorios: un establecimiento educacional, una comuna, un SLEP, una región, el país o un grupo de comunas armado por quien consulta [30_procesamiento/33_motor_template.html, MAX_ENTIDADES]. El panorama muestra un solo territorio, con los tres niveles de logro y los cinco grupos socioeconómicos combinados [30_procesamiento/33_motor_template.html, generateSeriesGseCombinado()].

La pantalla «Avances y alertas» admite el país, una región, un SLEP o una comuna [30_procesamiento/33_motor_template.html, claveTerritorioAlertas()].

### 10.2 Vista de trayectorias de los Servicios Locales

| Campo | Contenido |
|---|---|
| Qué es | Un plano animado por año, con el porcentaje en Adecuado en un eje y en Insuficiente en el otro, para los SLEP agrupados por año de traspaso y un referente municipal [30_procesamiento/36_trayectorias_template.html] |
| Formato | Un archivo HTML autónomo, que no carga nada por red [30_procesamiento/36_generar_trayectorias.R, PATRON_RED] |
| Dónde se escribe | `40_salidas/trayectorias_traspasos.html`; D33-2 la nombra `40_salidas/trayectorias.html`, y vale el código [30_procesamiento/36_generar_trayectorias.R, RUTA_SALIDA_TRAY; D33-2] (inferencia) |
| Dónde se publica | `docs/trayectorias.html`, copia íntegra de la anterior [publicacion_github_pages.md, Qué se publica] |
| Desde cuándo | Desde el 2026-09-24 [commit c5b748b] |
| Quién lo usa | Quien abre el sitio: la enlaza el menú común de las dos páginas [30_procesamiento/33_fragmento_sitio.html] |
| Qué exporta | Nada [medido: git grep -niE exportar -- 30_procesamiento/36_trayectorias_template.html; medido: git grep -niE descargar -- 30_procesamiento/36_trayectorias_template.html] |

### 10.3 Otras salidas

- El histórico de Costa Central, `40_salidas/historico_pct_adecuado_costa_central.xlsx`, se versiona, no lo produce el orquestador y no forma parte del sitio [50_datos_versionados_autorizados.md; 00_build.R; esquema aprobado].
- Los archivos intermedios de `40_salidas/intermedios/` no se versionan; sus columnas están en la sección 14.3 [gobernanza_datos.md, §4].
- `slep_ficha_establecimiento` copia dos intermedios, `simce_rbd.parquet` y `simce_puntaje_rbd.parquet`, y comprueba su md5 al copiarlos: un cambio en sus columnas le llega en la copia siguiente [D40-1; D40-2].
- Ningún producto tiene un contrato de datos escrito con otro sistema en la rama `main` [esquema aprobado].

## 11. Instalación, configuración y ejecución

### 11.1 Preparar una máquina nueva

1. Instala Git, R 4.5 y, si vas a correr las baterías, Google Chrome. Positron es el entorno recomendado [README.md, Matriz de dependencias de sistema].
2. Clona el repositorio fuera de una carpeta sincronizada con la nube y abre `slep_simce_adecuado.Rproj`, que fija la raíz de las rutas [README.md, Cómo correr en una máquina nueva; README.md, Configuración de una máquina nueva].
3. Copia la línea `LANG` de `.Renviron.example` a tu archivo `.Renviron` de usuario [.Renviron.example; README.md, Configuración de una máquina nueva].
4. Declara en el mismo archivo la variable `WORKSPACE_DATA_ROOT`, con la carpeta que contiene `_canonico`, y reinicia R. Sin ella se detiene el paso 30, que lee de ahí el directorio oficial [D39-1; README.md, Datos de entrada; README.md, Cómo correr en una máquina nueva].
5. Restaura los paquetes con `renv::restore()`. No instales paquetes a mano: las versiones salen de `renv.lock` [README.md, Configuración de una máquina nueva].

### 11.2 Correr el pipeline

1. Con R abierto en la raíz del repositorio, corre `source("00_build.R")`. El orquestador valida la portabilidad antes del primer paso y se detiene si hay una falla crítica [README.md, Cómo correr en una máquina nueva; 00_build.R].
2. Comprueba que existan `40_salidas/motor_comparacion.html` y `40_salidas/trayectorias_traspasos.html` [README.md, Cómo correr en una máquina nueva].
3. Corre las dos baterías, `Rscript 30_procesamiento/33_verificar_motor.R` y `Rscript 30_procesamiento/36_verificar_trayectorias.R`. Cada una debe terminar con código 0 [README.md, Cómo correr en una máquina nueva].

### 11.3 Publicar

1. Comprueba que las dos baterías hayan terminado con código 0 [D35-21; publicacion_github_pages.md, Gobernanza].
2. Copia las dos salidas, íntegras, a `docs/index.html` y `docs/trayectorias.html` [publicacion_github_pages.md, Procedimiento de republicación].
3. Verifica que ninguna página cargue algo por red y que solo lleven datos agregados públicos [publicacion_github_pages.md, Procedimiento de republicación; publicacion_github_pages.md, Gobernanza].
4. Revisa que en el commit entren solo los dos archivos de `docs/`, y publica la rama `main` [publicacion_github_pages.md, Procedimiento de republicación].
5. Tras uno o dos minutos, abre el sitio y comprueba que sirve los mismos archivos que `docs/` [publicacion_github_pages.md, Validación post-publicación].

### 11.4 Agregar un año de Simce

1. Guarda las dos bases en `20_insumos/simce/2m/` y `20_insumos/simce/4b/`, con el nombre que fija la convención: nivel, año y estado. El paso 31 toma el año de ahí, sin editar el código [manifiesto_insumos.md, Convención canónica; manifiesto_insumos.md, Política de versionado].
2. Antes de versionarlas, revisa su contenido y registra la autorización, como pide la lista de datos versionados [50_datos_versionados_autorizados.md, Cómo se amplía].
3. Revisa `ANIO_DATOS_VIGENTE`, `ANIO_DIRECTORIO` y `ANIO_EN_CURSO`, que se escriben a mano; los dos primeros cambian juntos [30_procesamiento/30_construir_auxiliares.R, ANIO_DATOS_VIGENTE; D39-1, Riesgos y cómo se actualiza; D37-2, Riesgos y cómo se actualiza].

El Simce 2026 se incorporará junto con el directorio oficial 2026, porque el cambio de directorio mueve las olas y el referente de la vista [D36-2; traspaso v40 §11].

## 12. Validaciones y pruebas

El repositorio no tiene una carpeta `tests/`: las pruebas son dos baterías y cuatro funciones que se corren a mano [medido: git ls-files tests].

| Prueba | Qué comprueba | Cómo se corre | Última corrida con éxito registrada |
|---|---|---|---|
| Batería del motor, M1 a M23 | Que la página no dependa de la red, que quepa en teléfono y escritorio, que las cifras de Costa Central coincidan con las de la Agencia, que la casilla y la lista de simbología cuadren, que los motivos de 2015 digan que su significado no está publicado, que las marcas de 2014 y las de 2018 en 2° medio sean las que muestra la Agencia, que cada porcentaje se redondee una sola vez y desde el número de estudiantes, que cada establecimiento muestre los tres porcentajes de la Agencia, que los rótulos de los gráficos lleven un decimal y quepan, que «Avances y alertas» muestre lo que calcula R, y que el catálogo de SLEP sea el común de los tres productos hermanos [30_procesamiento/33_verificar_motor.R] | `Rscript 30_procesamiento/33_verificar_motor.R` | 23 de 23, el 2026-12-31 [D40-7, Cómo se verifica] |
| Batería de la vista, 38 comprobaciones | Los agregados con un cálculo independiente, la regla de filas, que sumar 2013 no mueva ninguna cifra desde 2014, que las cifras de todos los años salgan del número de estudiantes, las unidades por traspasar, el referente y la coherencia entre la tabla y el gráfico [30_procesamiento/36_verificar_trayectorias.R] | `Rscript 30_procesamiento/36_verificar_trayectorias.R`, después del paso 36 | 38 de 38, el 2026-12-31 [D40-5, Cómo se verifica] |
| `.tests_agregar_ponderado()` | La agregación ponderada y la regla de filas, con diez casos [10_utils/10_utils.R, .tests_agregar_ponderado()] | Desde la consola, después de cargar `10_utils/10_configuracion.R` y `10_utils/10_utils.R` | 10 de 10, el 2026-12-31 [D40-5, Cómo se verifica] |
| `.tests_alertas()` | El percentil, la clasificación y el resumen, con 16 casos [10_utils/10_alertas.R, .tests_alertas()] | Desde la consola, después de cargar además `10_utils/10_alertas.R` | 16 de 16, el 2026-12-18 [traspaso v37 §3] |
| `.tests_postergaciones()` | La corrección de las comunas que postergaron su traspaso, con nueve casos [10_utils/10_postergaciones.R, .tests_postergaciones()] | Desde la consola, después de cargar `10_utils/10_configuracion.R` y `10_utils/10_postergaciones.R` | 9 de 9, el 2026-12-30 [D39-2, Comprobación] |
| `.tests_puntajes()` | La lectura de las bases anteriores a 2014 y el armado de los puntajes, con 14 casos sobre bases inventadas [10_utils/10_puntajes.R, .tests_puntajes()] | Desde la consola, después de cargar `10_utils/10_configuracion.R`, `10_utils/10_bases_simce.R` y `10_utils/10_puntajes.R` | 14 de 14, en el encargo de D40-1 [50_documentacion/encargos/202612/20261230_puntajes_y_2013/50_log.md] |
| `validar_portabilidad_autotest()` | Que el validador de portabilidad detecte una violación plantada [10_utils/10_validar_portabilidad.R, validar_portabilidad_autotest()] | Desde la consola | No registrado en el traspaso vigente [traspaso v40 §3] |

Además, el pipeline se detiene solo ante varios problemas:

- Faltan años, sobran o no coinciden entre niveles [30_procesamiento/31_leer_normalizar.R].
- Una base Simce de 1998 a 2013 falta, está dos veces o no es la que se midió [10_utils/10_bases_simce.R, bases_historicas_simce()].
- Un resultado trae menos de 10 evaluados, un código de simbología sin motivo declarado, o las marcas de 2018 no calzan con su base [10_utils/10_utils.R, afirmar_umbral_evaluados(); 30_procesamiento/31_leer_normalizar.R, leer_una_base()].
- El catálogo de SLEP o el de olas no cuadra con lo declarado [30_procesamiento/36_funciones_trayectorias.R, construir_datos_trayectorias()].
- React, ReactDOM, Babel o una de las fuentes no tiene la huella esperada; la de D3 y la de pako no se comprueban [30_procesamiento/33_generar_html.R, verificar_vendor(); 10_utils/10_html.R, css_fuentes_gobcl()].
- Una página conserva un marcador sin reemplazar [10_utils/10_html.R, sustituir_anios(); 30_procesamiento/36_generar_trayectorias.R, PATRON_NOTA].

La última corrida completa del orquestador que consta terminó con código 0, el 2026-12-31 [traspaso v40 §3].

La vista se aprobó en Safari, sin red, el 2026-09-24, con 14 puntos de 14; es una versión anterior a la publicada hoy [50_revision_safari_trayectorias.md; commit 12ddc12] (inferencia).

Lo que no se prueba:

- Ninguna prueba corre sola: las baterías siguen siendo manuales antes de publicar [D35-21].
- El histórico de Costa Central no tiene batería propia [30_procesamiento/33_verificar_motor.R; 30_procesamiento/36_verificar_trayectorias.R] (inferencia).

Hay dos auditorías externas, y las dos declaran el commit `ba3262c`:

- La del 2026-11-19, que no declara qué partes del repositorio abarcó [50_documentacion/auditorias_externas/202611/20261119_154943_auditoria.md].
- La del 2026-12-01, que tampoco lo declara [50_documentacion/auditorias_externas/202612/20261201_122326_auditoria.md].

El estado de cada hallazgo al 2026-12-18 está en `50_documentacion/activa/50_triaje_auditorias.md`; los que tratan del redondeo se revisan de nuevo, porque D40-4 y D40-5 son posteriores [50_triaje_auditorias.md; traspaso v40 §11].

## 13. Limitaciones, deuda y mantenimiento

Limitaciones de las cifras:

- La dependencia de cada establecimiento educacional es la vigente, aplicada a toda la serie. Las cifras de un SLEP anteriores a su traspaso corresponden a la administración municipal y no se le pueden atribuir [README.md, Reglas de cálculo].
- El conjunto de establecimientos educacionales con resultado cambia entre años; la vista ofrece la serie completa para fijarlo [30_procesamiento/36_trayectorias_template.html].
- La vista describe trayectorias y no mide el efecto del traspaso [30_procesamiento/36_trayectorias_template.html].
- El percentil de «Avances y alertas» no mide diferencias estadísticamente significativas, y en un curso pequeño un solo estudiante mueve el porcentaje varios puntos [D37-9, Riesgos; 30_procesamiento/33_motor_template.html].
- Las filas sin grupo socioeconómico no entran a los agregados por comuna [30_procesamiento/32_agregar_comunal.R].
- Se asume, sin validarlo, que un establecimiento educacional no cambia de comuna entre años [50_documentacion/activa/referencia_glosas_simce.md, A3].

Limitaciones de la interfaz:

- En una pantalla de 375 píxeles, el menú fijo ocupa unos 170 píxeles de alto [traspaso v40 §3].
- La lista «Ver establecimientos» sale del directorio vigente: no muestra un establecimiento educacional que cerró, aunque sus resultados cuenten en las cifras (D36-14) [traspaso v40 §11].
- Los CSV escriben los porcentajes sin signo, con la unidad en el encabezado, por decisión del equipo (D38-3) [traspaso v38 §8].

Deuda técnica:

- `20_insumos/auxiliares/dim_slep_comunas.csv` sigue versionado y sin uso [traspaso v40 §11].
- La tipografía gobCL se publica incrustada sin una licencia escrita que permita redistribuirla [D35-7; NOTICE].
- Los años vecinos de la interrupción, 2018 y 2022, están fijos en algunos textos y cálculos de las páginas [D35-22].
- El histórico de Costa Central no aplica la regla de que los porcentajes sumen entre 99 y 101, y eso cambia 4 de sus 36 cifras [30_procesamiento/34_historico_pct_adecuado_costa_central.R; 50_triaje_auditorias.md, grupo C].
- Si el directorio oficial 2027 trae como municipales las comunas que se traspasan en julio, el paso 30 las perdería sin avisar [traspaso v40 §11].
- Separar los datos de la página aligeraría la primera carga; está anotado como mejora opcional [publicacion_github_pages.md, Optimización pendiente].

Mantenimiento periódico:

| Tarea | Cuándo | Qué se toca |
|---|---|---|
| Agregar un año de Simce | Cuando la Agencia publique la base [traspaso v40 §11; D35-19] | Las bases de `20_insumos/simce/`, `ANIO_DATOS_VIGENTE` y `ANIO_DIRECTORIO` [30_procesamiento/30_construir_auxiliares.R, ANIO_DATOS_VIGENTE; D39-1, Riesgos y cómo se actualiza] |
| Pasar al directorio oficial de otro año | Junto con la base Simce de ese año [D36-2] | `ANIO_DIRECTORIO` y `ANIO_DATOS_VIGENTE`; el archivo lo mantiene el espacio común de datos [D39-1, Riesgos y cómo se actualiza] |
| Actualizar el año en curso | Cada año, a mano [D37-2, Riesgos y cómo se actualiza] | `ANIO_EN_CURSO` [30_procesamiento/30_construir_auxiliares.R, ANIO_EN_CURSO] |
| Reemplazar el directorio de SLEP por comuna | Cuando haya una versión nueva [D37-1, Riesgos y cómo se actualiza] | El archivo, su nombre en tres lugares y los valores esperados de la batería de la vista [D37-1, Riesgos y cómo se actualiza] |
| Pasar una ola futura a vigente | Cuando la serie llegue a ese año; el build se detiene si el orden declarado no coincide con el catálogo [30_procesamiento/36_funciones_trayectorias.R, construir_datos_trayectorias()] | `OLAS_FUTURAS` y `ORDEN_SLEP` [30_procesamiento/36_funciones_trayectorias.R, ORDEN_SLEP] |

## 14. Anexos

### 14.1 Glosario

| Término | Definición |
|---|---|
| Adecuado, Elemental e Insuficiente | Los tres niveles de los estándares de aprendizaje. En Adecuado, el estudiante logró de manera satisfactoria lo exigido en el currículum; en Elemental, de manera parcial; en Insuficiente, no logra demostrar de forma consistente las habilidades y conocimientos más elementales [30_procesamiento/33_motor_template.html] |
| Agencia | Agencia de Calidad de la Educación, que publica las bases de resultados del Simce [README.md, Licencia; gobernanza_datos.md, §1.1] |
| Año de traspaso | Año en que un SLEP recibe los establecimientos educacionales de una comuna; sale de la columna que registra las postergaciones [D37-1] |
| Cohorte | En la vista de trayectorias, los SLEP que comparten año de traspaso [30_procesamiento/36_trayectorias_template.html] |
| Dependencia | Quién administra un establecimiento educacional: municipal, particular subvencionado, particular pagado, corporación de administración delegada o Servicio Local [30_procesamiento/33_generar_html.R] |
| Estándares de aprendizaje | Referentes del Ministerio de Educación que describen lo que los estudiantes deben saber y poder hacer para demostrar cada nivel de logro [30_procesamiento/33_motor_template.html] |
| Evaluados | Estudiantes con resultado en una prueba; son el peso de cada establecimiento educacional en un promedio [README.md, Reglas de cálculo] |
| Foco de apoyo | Situación de un establecimiento educacional con Lectura y Matemática bajo el percentil 20 de su grupo socioeconómico [D37-9] |
| Grupo socioeconómico (GSE) | Clasificación que asigna la Agencia a cada establecimiento educacional, en cada año y nivel: Bajo, Medio bajo, Medio, Medio alto y Alto; no se copia de un año a otro [50_documentacion/activa/referencia_glosas_simce.md, R1; README.md, Reglas de cálculo] |
| Ola | Conjunto de comunas que se traspasan en un mismo año y que la vista muestra antes de su traspaso [D35-2; D37-5] |
| Percentil | Posición de un resultado, según su porcentaje en Adecuado, entre los del país del mismo grupo socioeconómico, año, nivel y prueba [D37-9] |
| Postergada sin fecha | Comuna cuyo traspaso quedó para después de la última ola, sin una fecha firme [D37-5] |
| Referente municipal | Grupo fijo de establecimientos educacionales municipales con resultado en 2014 y fuera del catálogo de SLEP, que sirve de comparación en la vista [D32-2; D35-1] |
| Resultado con simbología adicional | Resultado por estándar que la Agencia publica con una marca y un motivo; entra al cálculo y se señala con «‡» [D36-1 §2; D36-1 §3] |
| Serie completa | Opción de la vista que deja solo los establecimientos educacionales con resultado en todos los años [30_procesamiento/36_funciones_trayectorias.R, panel_fijo()] |
| Servicio Local de Educación Pública (SLEP) | Organismo público que recibe la administración de los establecimientos educacionales municipales, en el marco de la Ley 21.040 [30_procesamiento/33_motor_template.html] |
| Simce | Evaluación nacional que mide el logro de los estándares de aprendizaje [30_procesamiento/33_motor_template.html] |
| «*» | Dato preliminar [30_procesamiento/33_motor_template.html; D36-1 §3] |
| «†» | Cifra de un solo establecimiento educacional [D35-6] |
| «‡» | Cifra que incorpora resultados con simbología adicional [D36-1 §3] |

### 14.2 Índice de decisiones

59 de los 138 identificadores que citan el backlog y los traspasos tienen registro. El índice trae además los registrados que nadie cita: son 143 filas, 64 con registro y 79 sin él [medido: recuento de los identificadores de `50_documentacion/traspasos/` y del backlog contra este índice].

| Identificador | Fecha | Tipo | Estado | Archivo |
|---|---|---|---|---|
| D-color-nivel | 2026-06-11 | interfaz | vigente | 20260611_decision_color_por_nivel.md |
| D16-1 | 2026-06-11 | gobernanza | vigente | 20260611_decision_licencia_apache.md |
| D-nombres | 2026-06-11 | gobernanza | vigente | 20260611_decision_nombres_establecimientos.md |
| sin_id:repo_publico | 2026-06-11 | gobernanza | vigente | 20260611_decision_repo_publico.md |
| D-celda-unico-establecimiento | 2026-06-20 | gobernanza | vigente | 20260620_decision_celda_unico_establecimiento.md |
| D21-1 | 2026-06-22 | gobernanza | vigente | 20260622_decision_cumplimiento_ley_21719.md |
| D31-1 | 2026-09-23 | arquitectura | vigente | 20260923_decision_transpilacion_en_build.md |
| D32-2 | 2026-09-24 | metodológica | enmendada | 20260924_decision_datos_vista_trayectorias.md |
| D32-3 | 2026-09-24 | metodológica | vigente | 20260924_decision_datos_vista_trayectorias.md |
| D35-1 | 2026-09-24 | metodológica | enmendada | 20260924_decision_referente_traspasos.md |
| D35-2 | 2026-09-24 | metodológica | superada en parte | 20260924_decision_referente_traspasos.md |
| D33-1 | 2026-09-24 | metodológica | superada en parte | 20260924_decision_regla_filas_y_publicacion_trayectorias.md |
| D33-2 | 2026-09-24 | interfaz | superada en parte | 20260924_decision_regla_filas_y_publicacion_trayectorias.md |
| D33-3 | 2026-09-24 | interfaz | superada en parte | 20260924_decision_regla_filas_y_publicacion_trayectorias.md |
| D33-4 | 2026-09-24 | interfaz | vigente | 20260924_decision_regla_filas_y_publicacion_trayectorias.md |
| D33-5 | 2026-09-24 | operación | vigente | 20260924_decision_regla_filas_y_publicacion_trayectorias.md |
| D33-6 | 2026-09-24 | arquitectura | vigente | 20260924_decision_regla_filas_y_publicacion_trayectorias.md |
| D35-3 | 2026-09-25 | operación | vigente | 20260924_decision_referente_traspasos.md |
| D35-4 | 2026-09-25 | metodológica | enmendada | 20260924_decision_referente_traspasos.md |
| D35-5 | 2026-09-25 | interfaz | vigente | 20260924_decision_referente_traspasos.md |
| D35-6 | 2026-09-25 | metodológica | vigente | 20260924_decision_referente_traspasos.md |
| D35-7 | 2026-09-25 | gobernanza | vigente | 20260925_decision_cierre_pendientes_v34.md |
| D35-8 | 2026-09-25 | interfaz | vigente | 20260925_decision_cierre_pendientes_v34.md |
| D35-9 | 2026-09-25 | interfaz | vigente | 20260925_decision_cierre_pendientes_v34.md |
| D35-10 | 2026-09-25 | operación | vigente | 20260925_decision_cierre_pendientes_v34.md |
| D35-11 | 2026-09-25 | interfaz | vigente | 20260925_decision_cierre_pendientes_v34.md |
| D35-12 | 2026-09-25 | interfaz | vigente | 20260925_decision_cierre_pendientes_v34.md |
| D35-13 | 2026-09-25 | operación | vigente | 20260925_decision_cierre_pendientes_v34.md |
| D35-14 | 2026-09-26 | interfaz | vigente | 20260925_decision_cierre_pendientes_v34.md |
| D35-15 | 2026-09-26 | interfaz | enmendada | 20260925_decision_cierre_pendientes_v34.md |
| D35-16 | 2026-09-26 | interfaz | vigente | 20260925_decision_cierre_pendientes_v34.md |
| D35-17 | 2026-09-26 | operación | vigente | 20260925_decision_cierre_pendientes_v34.md |
| D35-18 | 2026-09-26 | arquitectura | vigente | 20260925_decision_cierre_pendientes_v34.md |
| D35-19 | 2026-09-26 | operación | vigente | 20260925_decision_cierre_pendientes_v34.md |
| D35-20 | 2026-09-26 | operación | vigente | 20260925_decision_cierre_pendientes_v34.md |
| D35-21 | 2026-09-26 | operación | vigente | 20260925_decision_cierre_pendientes_v34.md |
| D35-22 | 2026-09-26 | operación | enmendada | 20260925_decision_cierre_pendientes_v34.md |
| D35-23 | 2026-09-26 | operación | vigente | 20260925_decision_cierre_pendientes_v34.md |
| D35-24 | 2026-09-26 | operación | vigente | 20260925_decision_cierre_pendientes_v34.md |
| D35-25 | 2026-09-26 | operación | vigente | 20260925_decision_cierre_pendientes_v34.md |
| D35-26 | 2026-09-26 | operación | vigente | 20260925_decision_cierre_pendientes_v34.md |
| D35-27 | 2026-09-26 | operación | vigente | 20260925_decision_cierre_pendientes_v34.md |
| D36-1 | 2026-11-09 | metodológica | enmendada | 20261109_decision_inclusion_resultados_simbologia.md |
| D36-2 | 2026-11-09 | operación | vigente | 20261109_decision_inclusion_resultados_simbologia.md |
| D37-1 | 2026-12-16 | metodológica | vigente | 20261216_decision_directorio_slep_y_olas.md |
| D37-2 | 2026-12-16 | metodológica | enmendada | 20261216_decision_directorio_slep_y_olas.md |
| D37-3 | 2026-12-16 | arquitectura | vigente | 20261216_decision_directorio_slep_y_olas.md |
| D37-4 | 2026-12-16 | operación | vigente | 20261216_decision_directorio_slep_y_olas.md |
| D37-5 | 2026-12-16 | metodológica | vigente | 20261216_decision_directorio_slep_y_olas.md |
| D37-6 | 2026-12-16 | metodológica | vigente | 20261216_decision_directorio_slep_y_olas.md |
| D37-7 | 2026-12-17 | metodológica | reemplazada por D40-6 | 20261217_decision_simbologia_2014.md |
| D37-8 | 2026-12-17 | interfaz | vigente | 20261217_decision_simbologia_2014.md |
| D37-9 | 2026-12-18 | metodológica | vigente | 20261218_decision_avances_y_alertas.md |
| D39-1 | 2026-12-29 | arquitectura | vigente | 20261229_decision_directorio_canonico.md |
| D39-2 | 2026-12-29 | metodológica | vigente | 20261229_decision_postergaciones_traspaso.md |
| D39-3 | 2026-12-30 | metodológica | vigente | 20261230_decision_anio_en_curso_2027.md |
| D40-1 | 2026-12-30 | arquitectura | vigente | 20261230_decision_puntajes_y_bases_historicas.md |
| D40-2 | 2026-12-30 | metodológica | vigente | 20261230_decision_estandares_2013.md |
| D40-3 | 2026-12-30 | metodológica | vigente | 20261230_decision_marcas_2015.md |
| D40-4 | 2026-12-31 | metodológica | vigente en parte (D40-5) | 20261231_decision_redondeo_unico_motor.md |
| D40-5 | 2026-12-31 | metodológica | vigente | 20261231_decision_porcentajes_un_decimal.md |
| D40-6 | 2026-12-31 | metodológica | vigente | 20261231_decision_marcas_2014.md |
| D40-7 | 2026-12-31 | metodológica | vigente | 20261231_decision_marcas_2018.md |
| sin_id:documentacion_aprobada | 2026-12-31 | operación | vigente | 20261231_decision_documentacion_aprobada.md |
| D-s24-1 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v24 |
| D-s24-2 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v24 |
| D-s24-3 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v24 |
| D-s25-1 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v25 |
| D-s25-2 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v25 |
| D-s25-3 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v25 |
| D-s25-4 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v25 |
| D-s26-1 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v26 |
| D-s26-2 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v26 |
| D-s26-3 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v26 |
| D-s26-4 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v26 |
| D-s26-5 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v26 |
| D-s27-1 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v27 |
| D-s27-2 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v27 |
| D-s28-1 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v28 |
| D-s28-2 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v28 |
| D-s28-3 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v28 |
| D-s28-4 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v28 |
| D-s28-5 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v28 |
| D-s28-6 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v28 |
| D-s30-1 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v30 |
| D-s30-2 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v30 |
| D-s30-3 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v30 |
| D-s30-4 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v30 |
| D-s30-5 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v30 |
| D-s30-6 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v30 |
| D15-2 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v15 |
| D15-3 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v15 |
| D16-2 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v16 |
| D16-3 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v16 |
| D17-1 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v17 |
| D17-2 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v17 |
| D17-3 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v17 |
| D17-4 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v17 |
| D18-1 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v18 |
| D19-2 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v19 |
| D19-3 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v19 |
| D19-4 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v19 |
| D20-2 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v20 |
| D20-3 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v20 |
| D22-1 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v22 |
| D23-1 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v23 |
| D29-1 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v29 |
| D29-2 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v29 |
| D29-3 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v29 |
| D29-4 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v29 |
| D29-5 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v29 |
| D29-6 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v29 |
| D31-2 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v31 |
| D31-3 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v31 |
| D31-4 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v31 |
| D31-5 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v31 |
| D32-1 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v32 |
| D32-4 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v32 |
| D32-5 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v32 |
| D33-7 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v33 |
| D34-1 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v34 |
| D34-2 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v34 |
| D34-3 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v34 |
| D34-4 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v34 |
| D34-5 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v34 |
| D36-10 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v36 |
| D36-11 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v36 |
| D36-12 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v36 |
| D36-13 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v36 |
| D36-14 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v36 |
| D36-15 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v36 |
| D36-16 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v36 |
| D36-3 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v36 |
| D36-4 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v36 |
| D36-5 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v36 |
| D36-6 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v36 |
| D36-7 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v36 |
| D36-8 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v36 |
| D38-1 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v38 |
| D38-2 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v38 |
| D38-3 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v38 |
| D38-4 | no registrada | no registrado | reemplazada por sin_id:documentacion_aprobada | sin registro; citada en traspaso v38 |
| D38-5 | no registrada | no registrado | no registrado | sin registro; citada en traspaso v38 |

### 14.3 Diccionario de datos

Los tres CSV que descarga el motor usan punto y coma como separador, coma decimal y una marca inicial para que Excel lea bien las tildes [30_procesamiento/33_motor_template.html, exportarCSV(); 30_procesamiento/33_motor_template.html, exportarPanoramaCSV(); 30_procesamiento/33_motor_template.html, descargarCsvAlertas()].

#### CSV de la comparación entre territorios

El archivo se llama `simce_adecuado_`, seguido del nivel y de la prueba, y trae una fila por territorio, grupo socioeconómico y año [30_procesamiento/33_motor_template.html, exportarCSV()].

| Columna | Contenido |
|---|---|
| `territorio` | Nombre del territorio [30_procesamiento/33_motor_template.html, exportarCSV()] |
| `nivel` y `prueba` | Curso y asignatura evaluados [30_procesamiento/33_motor_template.html, exportarCSV()] |
| `gse` y `gse_label` | Grupo socioeconómico [30_procesamiento/33_motor_template.html, exportarCSV()] |
| `anio` | Año de la evaluación [30_procesamiento/33_motor_template.html, exportarCSV()] |
| `pct_adecuado` | Porcentaje ponderado en Adecuado, con un decimal y sin signo; vacío si no hay resultado [30_procesamiento/33_motor_template.html, exportarCSV()] |
| `n_evaluados` | Estudiantes evaluados que entran al cálculo [30_procesamiento/33_motor_template.html, exportarCSV()] |
| `preliminar` | 1 si el dato es preliminar y 0 si es final [30_procesamiento/33_motor_template.html, exportarCSV()] |
| `n_estab_simbologia` | Establecimientos educacionales con simbología adicional, incluidos o excluidos [30_procesamiento/33_motor_template.html, exportarCSV(); D36-1 §5] |
| `excluye_simbologia` | `si` o `no`, según el estado de la casilla [30_procesamiento/33_motor_template.html, exportarCSV(); D36-1 §5] |

#### CSV del panorama territorial

El archivo se llama `simce_panorama_`, seguido del territorio y del nivel, y trae una fila por prueba y año [30_procesamiento/33_motor_template.html, exportarPanoramaCSV()].

| Columna | Contenido |
|---|---|
| `territorio` y `tipo` | Nombre y clase del territorio [30_procesamiento/33_motor_template.html, exportarPanoramaCSV()] |
| `nivel`, `prueba` y `anio` | Curso, asignatura y año [30_procesamiento/33_motor_template.html, exportarPanoramaCSV()] |
| `gse` | Siempre `combinado`: los cinco grupos socioeconómicos juntos [30_procesamiento/33_motor_template.html, exportarPanoramaCSV()] |
| `pct_adecuado`, `pct_elemental` y `pct_insuficiente` | Porcentaje ponderado en cada nivel de logro [30_procesamiento/33_motor_template.html, exportarPanoramaCSV()] |
| `n_evaluados` | Estudiantes evaluados que entran al cálculo [30_procesamiento/33_motor_template.html, exportarPanoramaCSV()] |
| `n_adecuado_derivado`, `n_elemental_derivado` y `n_insuficiente_derivado` | Estudiantes por nivel, derivados del porcentaje; no son un recuento de la fuente [30_procesamiento/33_motor_template.html, exportarPanoramaCSV()] |
| `n_establecimientos` | Establecimientos educacionales que entran al cálculo [30_procesamiento/33_motor_template.html, exportarPanoramaCSV()] |
| `preliminar`, `n_estab_simbologia` y `excluye_simbologia` | Igual que en el CSV de la comparación [30_procesamiento/33_motor_template.html, exportarPanoramaCSV()] |

#### CSV de avances y alertas

El archivo se llama `avances_y_alertas_`, seguido del territorio y del último año con datos, y trae las filas de la tabla con el filtro que está activo: una por establecimiento educacional y nivel, con un avance o una alerta [30_procesamiento/33_motor_template.html, descargarCsvAlertas()].

| Columna | Contenido |
|---|---|
| `Establecimiento`, `RBD`, `Comuna` y `Nivel` | Identificación del establecimiento educacional y del curso [30_procesamiento/33_motor_template.html, descargarCsvAlertas()] |
| `Prioridad` | La prioridad de la alerta, o «Avance» [30_procesamiento/33_motor_template.html, descargarCsvAlertas()] |
| `Avance o alerta` y `Detalle` | El texto de la fila en la tabla [30_procesamiento/33_motor_template.html, descargarCsvAlertas()] |
| `Percentil Lectura` y `Percentil Matemática` | El percentil del año anterior y el del último año, en cuatro columnas que llevan el año en el nombre [30_procesamiento/33_motor_template.html, descargarCsvAlertas()] |
| `% Adecuado` y `% Insuficiente` | El porcentaje en cada nivel, por prueba, en el último año [30_procesamiento/33_motor_template.html, descargarCsvAlertas()] |
| `Evaluados Lectura` y `Evaluados Matemática` | Estudiantes evaluados en el último año [30_procesamiento/33_motor_template.html, descargarCsvAlertas()] |
| `Simbología adicional de la Agencia` | «sí» o «no» [30_procesamiento/33_motor_template.html, descargarCsvAlertas()] |

#### Archivo intermedio `simce_rbd.parquet`

Lo escribe el paso 31, con 17 columnas y una fila por establecimiento educacional, prueba, año y nivel [30_procesamiento/31_leer_normalizar.R; README.md, Esquemas de datos].

| Columna | Contenido |
|---|---|
| `anio`, `nivel` y `prueba` | Año; `4b` o `2m`; `lect` o `mate` [README.md, Esquemas de datos] |
| `rbd` y `nom_rbd` | Código y nombre del establecimiento educacional en la base de la Agencia [README.md, Esquemas de datos] |
| `cod_com_rbd` y `nom_com_rbd` | Código y nombre de la comuna [README.md, Esquemas de datos] |
| `cod_grupo` | Grupo socioeconómico, del 1 al 5 [README.md, Esquemas de datos] |
| `cod_depe2` | Dependencia vigente, del 1 al 5 [README.md, Esquemas de datos] |
| `nalu` | Estudiantes evaluados [README.md, Esquemas de datos] |
| `palu_eda_ade`, `palu_eda_ele` y `palu_eda_ins` | Porcentaje en Adecuado, Elemental e Insuficiente [README.md, Esquemas de datos] |
| `marca` | Marca de la Agencia del resultado por estándar [README.md, Esquemas de datos] |
| `preliminar` | Verdadero si la base es preliminar [README.md, Esquemas de datos] |
| `simbologia` y `cod_simbologia` | Si el resultado lleva simbología adicional, y el código de la marca, del 1 al 4; el motivo depende también del año [README.md, Esquemas de datos; D40-3] |

#### Archivo intermedio `simce_puntaje_rbd.parquet`

Lo escribe el paso 35, con 15 columnas y una fila por establecimiento educacional, año, nivel y prueba, de 1998 a 2025. Lo copia `slep_ficha_establecimiento` y su esquema está en `README.md` [30_procesamiento/35_generar_puntajes.R; README.md, Esquemas de datos].

#### Archivo intermedio `simce_comunal.parquet`

Lo escribe el paso 32, con 19 columnas y una fila por comuna, grupo socioeconómico, dependencia, prueba, nivel y año [30_procesamiento/32_agregar_comunal.R; README.md, Esquemas de datos].

| Columna | Contenido |
|---|---|
| `anio`, `nivel` y `prueba` | Igual que en el archivo anterior [README.md, Esquemas de datos] |
| `cod_com_rbd`, `nom_com_rbd`, `cod_reg_rbd` y `nom_reg_rbd` | Código y nombre de la comuna y de la región [README.md, Esquemas de datos] |
| `cod_grupo` y `cod_depe2` | Grupo socioeconómico y dependencia vigente [README.md, Esquemas de datos] |
| `pct_adecuado`, `pct_elemental` y `pct_insuficiente` | Porcentajes ponderados por evaluados [README.md, Esquemas de datos] |
| `n_evaluados` y `n_estab` | Evaluados y establecimientos educacionales con resultado [README.md, Esquemas de datos] |
| `n_estab_simb` y `n_evaluados_simb` | De ellos, los que llevan simbología adicional [README.md, Esquemas de datos] |
| `num_ade_simb`, `num_ele_simb` y `num_ins_simb` | Estudiantes en cada nivel que aportan esos resultados; permiten restarlos [README.md, Esquemas de datos; 30_procesamiento/32_agregar_comunal.R] |

#### Los otros cuatro intermedios

Los escribe el paso 30, y `README.md` no trae su esquema [30_procesamiento/30_construir_auxiliares.R; README.md, Esquemas de datos].

| Archivo | Contenido |
|---|---|
| `slep_cc_establecimientos.parquet` | Establecimientos educacionales de Costa Central, con su comuna, emplazamiento, índice de vulnerabilidad y si rinden el Simce [30_procesamiento/30_construir_auxiliares.R] |
| `comunas_chile.parquet` | Comunas del país con su región [30_procesamiento/30_construir_auxiliares.R] |
| `sleps_chile.parquet` | SLEP, año de traspaso, comuna y establecimientos educacionales de cada uno [30_procesamiento/30_construir_auxiliares.R] |
| `establecimientos_chile.parquet` | Establecimientos educacionales en funcionamiento, con su comuna y su dependencia [30_procesamiento/30_construir_auxiliares.R] |

### 14.4 Catálogo de indicadores

| Indicador | Cómo se calcula | Dónde se ve |
|---|---|---|
| Porcentaje en Adecuado, Elemental o Insuficiente | Suma de los evaluados por el porcentaje de cada establecimiento educacional, dividida por la suma de evaluados [README.md, Reglas de cálculo; 10_utils/10_utils.R, agregar_ponderado()] | En las tres pantallas del motor y en la vista [30_procesamiento/33_motor_template.html; 30_procesamiento/36_trayectorias_template.html] |
| Los tres niveles apilados | El porcentaje en Adecuado se conserva y los otros dos se reescalan para que la suma sea 100% [30_procesamiento/33_motor_template.html, mkPunto(); backlog 78] | En el panorama y en el desglose de la comparación [30_procesamiento/33_motor_template.html] |
| Porcentaje sin simbología adicional | El mismo cálculo, restando los resultados con marca [30_procesamiento/33_motor_template.html, getSeriesForEntity(); D36-1 §4] | En la comparación y el panorama, con la casilla marcada [30_procesamiento/33_motor_template.html] |
| Percentil en el grupo socioeconómico | El rango menos 0,5, dividido por el número de resultados del grupo, con empates promediados [10_utils/10_alertas.R, percentil_alertas()] | En «Avances y alertas», truncado a entero [D37-9] |
| Establecimientos educacionales en foco de apoyo | Los que tienen Lectura y Matemática bajo el percentil 20, sobre los que tienen resultado en las dos pruebas [10_utils/10_alertas.R, resumir_alertas()] | En el resumen de «Avances y alertas», por nivel, junto a la cifra del país [10_utils/10_alertas.R, referencia_nacional()] |
| Porcentajes de la vista combinada | El mismo promedio ponderado, sobre los dos niveles y las dos pruebas juntos [30_procesamiento/36_funciones_trayectorias.R, con_todo()] | En la vista, opción «Todas las pruebas y niveles» [30_procesamiento/36_trayectorias_template.html] |

### 14.5 Paquetes [renv.lock]

| Paquete | Versión |
|---|---|
| AsioHeaders | 1.30.2-1 |
| R6 | 2.6.1 |
| Rcpp | 1.1.2 |
| V8 | 8.2.0 |
| arrow | 24.0.0 |
| askpass | 1.2.1 |
| assertthat | 0.2.1 |
| bit | 4.6.0 |
| bit64 | 4.6.0-1 |
| cellranger | 1.1.0 |
| chromote | 0.5.1 |
| cli | 3.6.6 |
| clipr | 0.8.0 |
| cpp11 | 0.5.2 |
| crayon | 1.5.3 |
| curl | 8.0.0 |
| dplyr | 1.2.0 |
| fastmap | 1.2.0 |
| fs | 2.1.0 |
| generics | 0.1.4 |
| glue | 1.8.0 |
| here | 1.0.1 |
| hms | 1.1.3 |
| jsonlite | 2.0.0 |
| later | 1.4.8 |
| lifecycle | 1.0.5 |
| magrittr | 2.0.3 |
| openssl | 2.4.2 |
| openxlsx | 4.2.8.1 |
| otel | 0.2.0 |
| pillar | 1.10.2 |
| pkgconfig | 2.0.3 |
| prettyunits | 1.2.0 |
| processx | 3.9.0 |
| progress | 1.2.3 |
| promises | 1.5.0 |
| ps | 1.9.3 |
| purrr | 1.0.4 |
| readr | 2.1.5 |
| readxl | 1.4.5 |
| rematch | 2.0.0 |
| renv | 1.1.4 |
| rlang | 1.3.0 |
| rprojroot | 2.1.1 |
| stringi | 1.8.7 |
| stringr | 1.5.1 |
| sys | 3.4.3 |
| tibble | 3.3.0 |
| tidyr | 1.3.1 |
| tidyselect | 1.2.1 |
| tzdb | 0.5.0 |
| utf8 | 1.2.6 |
| vctrs | 0.7.1 |
| vroom | 1.6.5 |
| websocket | 1.4.4 |
| withr | 3.0.2 |
| zip | 3.0.2 |

## 15. Sello de la generación y cobertura

| Campo | Contenido |
|---|---|
| Versión y revisión | Documento v1, revisión 1.1, aprobada el 2026-12-31 [manifiesto] |
| Fecha | 2026-12-22, generación; 2026-12-31, revisión [manifiesto] |
| Commit documentado | `a0403e7` en la generación y `73557d7` en la revisión [medido: git log -1 --format=%h a0403e7; medido: git log -1 --format=%h 73557d7] |
| Pauta y habilidad | Pauta de documentación técnica, versión 0.1 en la generación y 0.3 en la revisión; habilidad de documentación de proyectos, versión 0.3 [manifiesto] |
| Vía | Generación completa desde los registros y el código, con verificación independiente [manifiesto] |
| Secciones | 16 de 16 [manifiesto] |
| Scripts con ficha | 22 de 22, más las tres plantillas HTML [§8; medido: git ls-files 00_build.R 00_escanear_proyecto.R 10_utils/*.R 30_procesamiento/*.R] |
| Decisiones metodológicas con ficha | 14 de 14: las 13 seleccionadas, con D40-6 en lugar de D37-7, y D40-7 [libro de decisiones; §9] |
| Identificadores con registro | 59 de 138 citados [§14.2] |
| Con qué se generó | Consta en el manifiesto de la generación [manifiesto] |
| Actualización parcial | 2026-12-29: la lectura del directorio oficial, en las secciones 4, 5, 6, 8, 11, 13 y 14.2, con la ficha de `10_utils/10_leer_canonico.R`; y las comunas que postergaron su traspaso, con la ficha de `10_utils/10_postergaciones.R`, y el límite del catálogo en el año en curso. Entre el 2026-12-30 y el 2026-12-31, también lo que cambiaron las decisiones D40-1 a D40-7 [D39-1; D39-2; D39-3; D40-1; D40-2; D40-7] |
| Revisión del equipo | 2026-12-31: las correcciones y las respuestas del equipo, en las secciones 0, 1, 3, 6, 8, 9 y 10; el estado del proyecto al cierre de la sesión 40, en las secciones 0, 2, 4, 6, 11, 12, 13 y 14.2; y el retiro de la suite de documentación, en las secciones 4, 5, 8, 9 y 13 [20261231_decision_documentacion_aprobada.md] |
