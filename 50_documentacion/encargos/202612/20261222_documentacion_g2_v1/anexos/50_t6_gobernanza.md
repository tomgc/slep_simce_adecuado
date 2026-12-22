# Control de gobernanza de los dos documentos

Commit base `a0403e7`. Se leyeron completos la documentación técnica y la guía de uso, con `gobernanza_datos.md` y la sección 6 de `POLITICA_PROYECTO.md` a la vista. Los hallazgos se citan por su lugar y no por su valor.

## Control

| regla | fuente | cómo se comprobó | resultado |
|---|---|---|---|
| 1. Sin nombres de personas | POLITICA §6.1; encargo, 🔒3 | Lectura completa de los dos documentos y línea `persona` de la sonda de privacidad, en 0 | cumple |
| 2. Sin RUT, RUN ni sus valores | POLITICA §6.1; D21-1 | Líneas `rut` y `rbd` de la sonda, en 0, y lectura de las secciones 3, 6 y 14.3 del técnico, que nombran la columna `rbd` sin ningún valor | cumple |
| 3. Sin valores de variables de entorno ni rutas de una estación | encargo, 🔒4 | Líneas `ruta_sistema`, `home`, `kit`, `equipo`, `cuenta` y `alias`, en 0; la sección 5 del técnico nombra la variable `LANG` sin una ruta | cumple |
| 4. Sin decir cómo recuperar el directorio con datos personales | encargo, §2 (f); D21-1 | Línea `recuperacion`, en 0, y lectura de las secciones 2.2, 3, 6, 8 y 13 del técnico, que dicen que se dejó de versionar y por qué | cumple |
| 5. Datos de la Agencia: solo lo que publica, sin resultados de un establecimiento educacional | POLITICA §6.4; D-nombres | Lectura de toda cifra de resultado: son del país o de Costa Central, nunca de un solo establecimiento educacional, y nombran a la Agencia como fuente | cumple |
| 6. La guía, sin nombres de establecimientos educacionales | pauta de guía, §1, regla 2 | Lectura completa de la guía: nombra comunas y Servicios Locales, y ningún establecimiento educacional | cumple |
| 7. Ejemplos rotulados como ficticios | pauta de guía, §1, regla 3 | Lectura de la sección 7.7 de la guía: cada párrafo, viñeta y fila con un dato inventado lo dice o está bajo una línea que lo dice | cumple |
| 8. Sin rótulos de juicio | pauta de guía, §1, regla 4; aprobación del esquema de la guía | Búsqueda de «crítica» en los dos documentos y lectura completa; la guía la cita entre comillas las dos veces | hallazgo: la sección 9 del técnico, ficha D37-9, «Qué se decidió», usa sin comillas el nombre de esa prioridad |
| 9. Límites de la lista de datos versionados y de cada decisión, respetados | `50_datos_versionados_autorizados.md`, Lo que esta lista NO autoriza; D37-9 | Lectura: las secciones 3, 6 y 11.4 del técnico repiten esos límites; ningún texto usa la lista de avances y alertas como un juicio, suma niveles ni promedia pruebas | cumple |
| 10. «Establecimiento educacional», completo en la primera mención de cada párrafo | pauta de guía, §1, regla 9 | Búsqueda de la primera mención de cada línea en los dos documentos | hallazgo: incompleto en el técnico, secciones 3 (diagrama y segunda viñeta del alcance), 8 (`unidades_futuras()`) y 9 (títulos de D37-6 y D35-6), y en el diagrama de la sección 2 de la guía |
| 11. Sin atribución a la herramienta | CLAUDE.md §4; encargo, §2 (e) | Línea `atribucion`, en 0, y lectura de la sección 15 del técnico, que remite al manifiesto | cumple |
| 12. Exclusiones de la ficha de arranque | `50_ficha_arranque.md`, `exclusiones_gobernanza` | La ficha declara «ninguna»; no hay nada que excluir | cumple |

## Hallazgos

- Ningún dato personal expuesto: no hubo que corregir nada de inmediato.
- Dos hallazgos de forma, el de la regla 8 y el de la regla 10, que se corrigen en FASE R.
- El nombre «Ver establecimientos», que el técnico cita entre comillas, es el del botón del producto: se copia como está y no cuenta como primera mención incompleta. Tampoco cuentan los nombres de archivos y columnas.
- `gobernanza_datos.md` describe una sola de las dos páginas publicadas. La vista de trayectorias muestra Servicios Locales y comunas, sin datos personales. La pregunta para el titular ya está en `50_t4_vacios.md`.
