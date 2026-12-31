# Decisión: qué dice el motor de las marcas de 2015

- **Fecha:** 2026-12-30 (sesión 40).
- **Decide:** el titular. Es la misma regla que aprobó ese día para `slep_ficha_establecimiento` (`20261230_decision_marcas_simce_2015.md`, S31-24, en ese repositorio); aquí es el pendiente P-76.
- **Estado:** vigente. La aplica el encargo `20261230_puntajes_y_2013`. Publicada en el sitio el 2026-12-31 (`3be993d`), con la autorización del titular.
- **Relación con decisiones anteriores:** corrige el punto 2 de D36-1 (`20261109_decision_inclusion_resultados_simbologia.md`), que leía los códigos de todos los años con la tabla de la glosa 2025.

## Contexto

Al marcar «Excluir resultados con simbología adicional», el motor lista cada establecimiento con el motivo de su marca. Las bases de 2015 traen códigos del 1 al 4, y la Agencia no publicó qué significan ese año. El motor usaba la tabla de 2025, y los datos la contradicen: de los 17 resultados con código 1, que en 2025 es «6 o menos» evaluados, todos tienen 10 o más; y los 37 con código 4, «no permite evaluar», tienen resultado.

## Decisión D40-3

| Código de 2015 | Resultados por estándar | El motor dice |
|---|---|---|
| 1, 2 y 4 | 17, 82 y 37 | «La Agencia de Calidad de la Educación asignó a este resultado una marca (código N) cuyo significado no está publicado.» |
| 3 | ninguno | No tiene motivo declarado: si un resultado lo trajera, el proceso se detiene |

Los demás años no cambian. La nota metodológica del motor lo explica.

**Alternativa descartada.** Mantener la tabla de 2025: afirma un motivo que la fuente no dio.

## Efectos medidos

- Cambia el motivo de 136 resultados de 2015 en la lista de la casilla, y una frase de la nota metodológica. No cambia ninguna cifra ni qué resultados llevan «‡».
- `cod_simbologia` sigue trayendo el código de la fuente, del 1 al 4: el motivo lo decide el código junto con el año (`clave_motivo_simbologia()`, `10_utils/10_utils.R`).
- Lo cuida M18 de la batería del motor.
