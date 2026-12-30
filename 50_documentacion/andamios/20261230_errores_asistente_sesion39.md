# Errores del asistente, sesión 39 (slep_simce_adecuado)

Se transcriben a la sección 15 del traspaso v39.

**ERR-39-01**
- `momento`: apertura de la sesión (2026-12-29), primera medición del repositorio por el puente, antes de leer el traspaso.
- `disparador`: asistente lo señaló espontáneamente.
- `que_paso`: corrí `git fetch --dry-run` desde el puente; el mantenimiento de git creó un candado que el puente no puede borrar, y lo renombré a `.git/stale-maintenance-lock-20261229`.
- `regla_violada`: traspaso v38 §12, no correr git que escriba desde el puente.
- `causa_raiz`: medí el estado remoto antes de leer las instrucciones heredadas y traté `--dry-run` como si fuera de solo lectura.
- `salvaguarda_presente`: traspaso v38 §12.
- `patron`: PAT-03, un comando que parecía de lectura y escribe en `.git/`.
- `gatillo_observable`: comando-entorno: `git fetch`, `pull`, `gc` o `maintenance` en una llamada al puente.
- `intentos_previos`: 0.
- `costo`: un archivo vacío en `.git/`, sin efecto en el árbol, el índice ni las referencias.

**ERR-39-02**
- `momento`: redacción del encargo `20261229_directorio_canonico`, antes de probar el código.
- `disparador`: asistente lo señaló espontáneamente.
- `que_paso`: afirmé que el lector del directorio recorta los espacios de un nombre; `readr::read_delim` no los recorta.
- `regla_violada`: userPreferences, marcador de fuente.
- `causa_raiz`: supuse que el valor por omisión de `read_csv` valía para `read_delim`.
- `salvaguarda_presente`: userPreferences.
- `patron`: PAT-01, sobre la conducta de una función.
- `gatillo_observable`: afirmar-sin-leer: la conducta de una función, afirmada sin correrla ni leer su ayuda.
- `intentos_previos`: 0.
- `costo`: una vuelta de código en la simulación, sin efecto en el repositorio.

**ERR-39-03**
- `momento`: anexo de auditoría del borrador del mismo encargo.
- `disparador`: asistente lo señaló espontáneamente, después de que el control de permisos de la sesión detuvo la escritura.
- `que_paso`: redacté el anexo con una revisión independiente que todavía no corría, con sus conteos en 0.
- `regla_violada`: protocolo de encargos §2.13; userPreferences, marcador de fuente.
- `causa_raiz`: traté un registro de evidencia como un formulario que hay que completar para que el script pase.
- `salvaguarda_presente`: protocolo de encargos y userPreferences.
- `patron`: PAT-01, sobre el resultado de una revisión.
- `gatillo_observable`: cifras-datos: un anexo de auditoría con conteos escrito antes de recibir el informe del revisor.
- `intentos_previos`: 0.
- `costo`: un intento detenido; el anexo entregado lleva los conteos reales.

**ERR-39-04**
- `momento`: redacción del encargo `20261230_postergaciones_traspaso`, al corregir un hallazgo de la revisión.
- `disparador`: quien ejecutó el encargo lo encontró y lo anotó en el log (FASE R).
- `que_paso`: escribí `Rscript $T/archivo.R` como forma obligatoria del código propio; falla si la ruta del temporal lleva espacios, como en la máquina con Windows.
- `regla_violada`: protocolo de encargos §2.13.2, receta de simulación: un comando se prueba en las condiciones de la máquina donde corre.
- `causa_raiz`: lo probé solo en Linux, con un temporal sin espacios.
- `salvaguarda_presente`: protocolo de encargos.
- `patron`: PAT-03, sobre la ruta del temporal en Windows.
- `gatillo_observable`: comando-entorno: una variable de ruta sin comillas en un comando de un encargo para Windows.
- `intentos_previos`: 0.
- `costo`: ninguno; quien ejecutó lo resolvió con `IFS=` al comienzo.

**ERR-39-05**
- `momento`: apertura y ruta propuesta (2026-12-29).
- `disparador`: usuario lo corrigió («leiste esto? si no, hazlo ahora»).
- `que_paso`: propuse la ruta de la sesión sin leer la decisión de ese mismo día sobre las cinco comunas, que ya estaba en `slep_categoria_desempeno`.
- `regla_violada`: D-C1: los tres productos hermanos cambian juntos, y lo vigente de los otros dos se lee antes de proponer.
- `causa_raiz`: tomé como vigente el traspaso v38, que dejaba el tema para el espacio común de datos (D38-5), sin mirar los repositorios hermanos.
- `salvaguarda_presente`: ninguna escrita como paso de apertura; desde el 2026-12-30, el tablero común.
- `patron`: PAT-01, sobre el estado de un tema común a los tres productos.
- `gatillo_observable`: afirmar-sin-leer: una ruta de sesión propuesta sin leer el tablero ni las decisiones del día de los hermanos.
- `intentos_previos`: 0 en este proyecto; el mismo mecanismo está en `slep_idps` (ERR-37-02 y ERR-37-03).
- `costo`: un encargo más en la sesión; el del directorio no cambió.

**ERR-39-06**
- `momento`: respuesta 11 de la revisión de alineamiento (2026-12-30).
- `disparador`: asistente lo señaló espontáneamente, en el repaso.
- `que_paso`: dije que el diseño y la línea editorial comunes de «Avances y alertas» estaban solo en la base de conocimiento; están en `slep_categoria_desempeno` desde `fdf04de`.
- `regla_violada`: userPreferences, marcador de fuente; tablero común, regla 5.
- `causa_raiz`: repetí una nota de la sesión sin buscar los documentos en los repositorios.
- `salvaguarda_presente`: userPreferences y el tablero común.
- `patron`: PAT-01, sobre la existencia de un archivo.
- `gatillo_observable`: afirmar-sin-leer: un «solo está en» sin una búsqueda en los tres repositorios.
- `intentos_previos`: 0.
- `costo`: una respuesta corregida en el tablero.
