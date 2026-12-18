# Evaluación · simbologia_2014

- **Fecha:** 2026-12-18 (sesión redactora 37).
- **Log leído completo:** `50_log.md`, 536 líneas, commit `docs(log)` `74327d6` (fuente: lectura del archivo en la estación por el puente).
- **Veredicto:** meta cumplida; T1 (`06e0378`) y T2 (`ce66696`) completadas; FASE R `APROBADO CON ADVERTENCIAS` (B/R/A 0/0/4); 🔒 4/4 PASA; 76 `esperado:` y 76 `obtenido:` (fuente: ficha y bloque J del log, FASE L paso 7).

## Contraste con lo previsto por la sesión redactora

| Medición | Previsto (§1 y §5 del encargo) | Medido en la estación | Fuente |
|---|---|---|---|
| Parches | md5 de `<BASE T1>`, `<BASE T2>` y `--numstat` de §1 | iguales | log, FASE T1 y FASE T2 pasos 3 |
| Intermedio (`<RBD>`) | `marca 5447 simbologia 309 cod_simbologia 309 otras 0 anios 2014` | igual | log, FASE T1 y FASE R |
| Simbología (`<SIMB>`) | `simb 2008 simb2014 309` → `simb 1699 simb2014 0` | igual | log, FASE 0 y FASE T1 |
| Motor (`<MOTOR>`) | `n_diferencias 7`, solo bloques de simbología | igual | log, FASE T1 y FASE R |
| Textos (`<TEXTOS>`) | `motor 0 0 0 1 12 vista 1 0` → `motor 2 1 9 0 5 vista 0 1` | igual | log, FASE 0 (DE-01) y FASE T1 |
| Vista | `f8f031324e04e888f4d56c3787b37c10` | igual | log, FASE T1 |
| Baterías | motor 13/13 (M13), vista 36/36 | igual | log, FASE T1 y FASE R |
| Controles plantados | `simb_nueva 1700`; `n_diferencias 8 … FALSE`; `otras 1` | iguales, los tres dispararon | log, FASE R paso 6 |

## Revisión visual de la sesión redactora

Sobre las salidas de la estación, copiadas al contenedor y abiertas en Chrome a 1280 px (fuente: `chromote` y lectura del JSON del motor, sesión redactora; la vista con md5 `f8f031324e04e888f4d56c3787b37c10`):

- La nota de la tabla dice «Traspasos 2026 y 2027: … administran o administrarán desde su traspaso», y la nota metodológica «SLEP» dice lo mismo.
- Hanga Roa aparece con «1 comuna» en el selector de SLEP, en su ficha («SLEP · 1 comuna · 2 establecimientos») y en la cabecera del supergrid. No queda ningún «1 comunas» en la página.
- La nota de simbología incluye la oración «En 2014 la Agencia publicó dos marcas…».
- En 2014 el bloque de simbología tiene 0 filas y ninguna celda tiene establecimientos con simbología (en 2015 hay 116).
- A 375 px no hubo revisión visual: la cubren M4 y M11 de la batería, que pasaron.

## Errores

- **DE-01 y DE-02 son errores de la sesión redactora**, introducidos al corregir la capa 2 y registrados como ERR-37-07 y ERR-37-08. DE-01: en §4 paso 2 quedó el literal de tres cifras de `<TEXTOS f0>`. DE-02: el `|` dentro de `Rscript -e` se probó solo en Linux. Claude Code los contuvo: interpretó DE-01 antes de medir y corrió DE-02 desde un script de `<TMP>`. Ninguno cambió un resultado.
- **EP-01 a EP-04** (ejecución) son de forma y ninguno cambió un resultado. EP-04 dejó la paridad de 🔒1 como `dato:`; su evidencia (RBD r, MOTOR r y MD5S r) está medida en FASE R.
- **FE-01:** la pausa por límite de uso no compactó el contexto, y la sesión siguió desde el último paso registrado.

## Para el próximo encargo

- Después de toda corrección de capa 2, buscar en el borrador cada literal esperado de los comandos cuya salida cambió de forma, también los de la base.
- Ningún `|`, `<`, `>` ni `&` dentro de `Rscript -e`: esa expresión va como script en `<A>`.

## Pendientes del titular

- La copia de `40_salidas/motor_comparacion.html` y `40_salidas/trayectorias_traspasos.html` a `docs/`, y el push de `bd83b49..74327d6`.
