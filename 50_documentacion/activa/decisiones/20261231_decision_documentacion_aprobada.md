# Decisión: documentación aprobada, nombre visible y retiro de la suite

- **Fecha:** 2026-12-31 (fuera de una sesión de este proyecto: la tomó el titular en la sesión 9 de `sistema_documentacion_proyectos`).
- **Decide:** el titular.
- **Estado:** vigente. La instala el encargo `20270101_documentacion_g3_v1`.
- **Relación con decisiones anteriores:** el punto 3 reemplaza a D38-4, que le encargaba a ese encargo corregir los textos de la suite.

## Contexto

La guía de uso y la documentación técnica de este proyecto son la primera versión que produce el sistema de documentación del Área. El titular revisó la propuesta entre el 2026-12-23 y el 2026-12-31, y ese día aprobó la guía completa y la documentación técnica en su revisión 1.1. El 2027-01-01 aprobó tres frases de la guía sobre los Servicios Locales que reciben sus establecimientos educacionales en 2027.

## Decisión

| # | Tema | Decisión |
|---|---|---|
| 1 | Nombre visible | El producto se llama «Motor de comparación de los resultados Simce según los estándares de aprendizaje». Los dos documentos ya lo usan. El título y el menú del sitio se cambian en una sesión de este proyecto. |
| 2 | Uso de las cifras | Describen resultados en una prueba. No califican a una persona, a un equipo ni a un establecimiento educacional, no sirven para ordenarlos en una lista de posiciones, y las anteriores a un traspaso no se leen como resultados del Servicio Local. Rige para todo el sitio. |
| 3 | Suite de documentación | Se retira. Sus cuatro páginas y su generador pasan a `_archivo/20270101/50_documentacion/suite/`, y el `README.md` enlaza la guía y la documentación técnica. |
| 4 | Respuestas a la revisión | El sitio se actualiza cuando la Agencia de Calidad de la Educación publica una base nueva. La lista de establecimientos educacionales que no rinden el Simce se desprende de los resultados que informa la Agencia. Las glosas dependen de lo que ella publica. El año en curso se escribe a mano para que una corrida no cambie según la fecha. Los campos sin registro de las decisiones metodológicas se completan cuando se vuelva a trabajar en cada una. |

## Por qué se retira la suite

- La guía y la documentación técnica ya cubren sus temas.
- Describía la serie desde 2014 y las reglas anteriores de redondeo y de marcas, y corregirla obligaba a mantener dos juegos de documentación.

**Alternativa descartada:** corregir sus textos y generarla de nuevo.

## Qué no cambia

- Las páginas del sitio, los datos, el código del pipeline y las baterías.
- Las carpetas locales `assets/` y `fonts/` de la suite, que git ignora, no se borran: se mueven con ella en la máquina que corre el encargo y quedan donde están en las demás. Sus dos líneas del `.gitignore` las revisa la ordenación del repositorio.

## Cómo se revierte

Con `git revert` de los commits del encargo: la suite vuelve a su carpeta y el `README.md`, a su enlace anterior.
