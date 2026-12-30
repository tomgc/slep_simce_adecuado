# Notas de la sesión 39 (insumo del traspaso v39)

Medido el 2026-12-29 y el 2026-12-30. Reemplaza, para el traspaso, lo que diga cualquier copia fuera del repositorio.

## Decisiones del titular

| Id | Fecha | Decisión | Dónde |
|---|---|---|---|
| D39-1 | 2026-12-29 | El directorio de establecimientos 2025 se lee del espacio común de bases, sin MRUN ni RUT del sostenedor. El csv local ya no existe (lo borró el titular el 2026-12-30) | `20261229_decision_directorio_canonico.md` |
| D39-2 | 2026-12-29 | Cinco comunas que postergaron su traspaso llevan `2035-1`, con un archivo común a los tres productos hermanos. Reemplaza a D38-5 | `20261229_decision_postergaciones_traspaso.md` |
| D39-3 | 2026-12-30 | `ANIO_EN_CURSO` en 2027 y catálogo hasta el año en curso | `20261230_decision_anio_en_curso_2027.md` |
| Publicación | 2026-12-30 | Los tres productos se publicaron juntos, con la revisión del titular | `ce9f3d9`; en los hermanos, `de45317` y `204f062` |
| Ruta | 2026-12-29 | Directorio, después la ordenación (E2) con el retiro del paso 34, después el primer encargo de correcciones de auditoría. Fuera: E3, el menú a 375 px y Simce 2026 | aquí |
| Coordinación | 2026-12-30 | El titular no lleva mensajes entre sesiones: los tres productos se coordinan en un tablero común, que se lee al abrir y antes de cada encargo | `slep_categoria_desempeno`, `50_documentacion/andamios/20261230_coordinacion_productos_simce.md` |

## Encargos de la sesión

| Encargo | Resultado | Evaluación |
|---|---|---|
| `20261229_directorio_canonico` | meta cumplida, `3263107` | `1d40f84` |
| `20261230_postergaciones_traspaso` | meta cumplida, `981d4e7` | `092de4f` |

El sitio sirve lo publicado: las dos páginas descargadas el 2026-12-30 tienen el mismo md5 que `docs/index.html` (`050d197c217913ce1b16c3a66205f544`) y `docs/trayectorias.html` (`f64b958fc18dcdf0c59e7d62aad1b85e`).

## Pendientes

| # | Qué | Quién | Detalle |
|---|---|---|---|
| 1 | Ordenación del repositorio (E2), sin la suite | esta línea de trabajo | ver «Medido para E2» |
| 2 | Primer encargo de correcciones de auditoría | esta línea de trabajo | grupo D y AUD-014 de `50_triaje_auditorias.md`; D1, D2 y D4, una decisión por turno |
| 3 | Regla de traspaso con mes, antes de cargar el directorio 2027 | sesión del kit, con base en `slep_idps` | si las comunas de julio vienen como municipales, el paso 30 pierde sin aviso 3 SLEP, 20 comunas y 285 establecimientos |
| 4 | Archivo de postergaciones en el espacio común de bases | sesión del kit | hoy hay una copia idéntica en cada producto |
| 5 | Fila de este proyecto en `compartido/datos/manifiesto.md` del kit | sesión del kit | `10_utils/10_leer_canonico.R` es copia idéntica |
| 6 | Encargo G3 de documentación | otra sesión | la suite (`documentar.R`) nombra `directorio_oficial_ee.csv`. La guía de uso y la documentación técnica ya están al día |
| 7 | Un nombre de establecimiento sale con un espacio al comienzo | esta línea de trabajo | viene así en la base; menor |
| 8 | Modelo de encargo | esta línea de trabajo | el código propio va con `IFS=` o con comillas por los espacios del temporal; la sonda de entorno esperada nombra a la herramienta en una línea y deja un aviso del gancho |

Siguen sin cambio los pendientes 5, 6, 7, 9, 10 y 11 del traspaso v38. Los pendientes 2 y 3 quedaron resueltos; el 8 es el 3 de esta tabla.

## Medido para E2

- Censo: 2 desvíos estructurales (`50_documentacion/auditorias_externas/`) y 7 menores. Repetido el 2026-12-30 sobre `ce9f3d9`: igual.
- Inventario de versionado: 41 reglas contradictorias, 1 archivo por revisar (`glosas_directorio_oficial_ee.pdf`) y `CLAUDE.md` ignorado.
- `estructura_actual.md` publica la ruta absoluta de la máquina; el escáner v6 del kit lo corrige.
- El `*.csv` de los datos autorizados conviene cambiarlo por los nombres explícitos.
- `.gitignore`: la línea de `directorio_oficial_ee.csv` ya no hace falta para un archivo presente, pero protege si alguien lo vuelve a dejar ahí. Con `20_insumos/auxiliares/*` queda repetida.
- En la raíz queda la carpeta de salidas de la aplicación, con un `.docx`: no debe existir. El `.docx` es del titular.
- Versionar `CLAUDE.md` en este repositorio público lo decide el titular.
- Al retirar reglas heredadas, la máquina con macOS puede mostrar `_archivo/` y `/verificar_*.R` sin versionar.
- El diseño y la línea editorial comunes de «Avances y alertas» no se copian aquí: están en `slep_categoria_desempeno`, y `20261218_decision_avances_y_alertas.md` los cita.

## Compuerta de dudas

| supuesto | qué lo decide | medición |
|---|---|---|
| La copia de la máquina con macOS puede abrir la próxima sesión (heredada de v36) | árbol limpio y `HEAD` ancestro de `origin/main` | en esa máquina, `git status --porcelain` y `git merge-base --is-ancestor HEAD origin/main` |
| Calbuco (10102) y Requínoa (6116) traspasan el 1 de enero de 2027 | que no haya una resolución que acoja su apelación (plazo, 2026-12-29) | búsqueda en la prensa del 2026-12-30: rechazadas el 21 de diciembre, sin resolución de la apelación. Se repite al abrir la próxima sesión |

## Instrucciones que cambian respecto del traspaso v38 §12

- Se retira «NO decidir aquí el archivo de correcciones de traspasos»: D39-2 lo decidió para los tres productos.
- Se agrega: la condición `2992 07719a36f9949145de8631d4b5ddd2dd` la cuida M17. Si cambia la planilla, el directorio, el archivo de postergaciones o un año del paso 30, se mide de nuevo en los tres productos antes de publicar.
