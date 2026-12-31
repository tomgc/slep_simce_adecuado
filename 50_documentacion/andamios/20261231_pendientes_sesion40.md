# Pendientes y hechos medidos, sesión 40

Alimenta el traspaso de cierre. Reemplaza a las copias de trabajo que estaban fuera del repositorio.

## Decisiones

- D40-1 a D40-4: publicadas (`85d7868`, `3be993d`, `4850f37`).
- D40-5 (titular) y D40-6 (sesión, con la instrucción del titular de avanzar de forma autónoma): publicadas en `9925b1e`.
- D40-7 (titular): marcas de 2018 en 2° medio, desde lo que publica la Agencia. Publicada: código en `fb48a47`, documentos en `19208f1` y sitio en `12ddc12`.

## Hechos medidos

- **Auditoría contra la página de la Agencia.** 50 establecimientos, 640 resultados: los tres porcentajes coinciden en 640 de 640. Con D40-7, también las marcas. Muestra sorteada con la semilla 20261231; el dato del país sale del informe «Entrega Resultados Simce e IDPS 2025» de la Agencia.
- **Una comuna completa sumada desde la ficha.** Quintero, 4° básico, Lectura 2025, 10 establecimientos y 413 evaluados: Adecuado 36,80% e Insuficiente 34,62%. El motor muestra 36,8% y 34,6%.
- **Las dos páginas del producto dicen lo mismo** en las 1.800 combinaciones de Servicio Local, nivel, prueba y año que tiene el motor: evaluados, Adecuado e Insuficiente. Medido en las páginas publicadas en `12ddc12`; incluye los 9 Servicios Locales que la vista muestra por cohorte.
- **«Avances y alertas» no cambió con D40-7:** su bloque de datos es idéntico en `9925b1e` y en `12ddc12`.
- **Censo de estructura sobre `12ddc12`:** 9 desvíos (2 estructurales y 7 menores), los mismos de la sesión 39. Compuerta de cierre: 8 de 10; fallan la I7, porque el escáner se corre al cerrar, y la I10, que el kit no exige todavía.
- **Total del país.** 2° medio queda a 0,1 como máximo del oficial en las dos pruebas. 4° básico queda entre 0,2 y 0,9 puntos mejor, todos los años.
- **Efecto de D40-7 frente al sitio publicado en `9925b1e`.** Ninguna cifra por defecto cambia. Con la casilla marcada, cambian 119 combinaciones de territorio y prueba, todas de 2018 en 2° medio, y 8 de ellas quedan sin resultado, porque solo tenían resultados con marca.

## Pendientes

| pendiente | qué se supuso | qué dato lo decide | con qué se mide |
|---|---|---|---|
| Aviso de `renv` al construir («desincronizado») | que no afecta los resultados: los 57 paquetes del lock están en la biblioteca | el código nombra tres paquetes que el lock no trae: `DBI` y `duckdb`, en el lector común de `_canonico`, y `nanoparquet`, en dos sondas de encargos | `renv::status()` en la máquina con Windows. Si son esos tres, van a `ignored.packages` en `renv/settings.json` |
| Suite de documentación (`50_documentacion/suite/`) | que está al día | sus textos sobre 2014, 2018, redondeo y marcas | el encargo G3 de documentación |
| Ficha de establecimiento | que consume `simce_rbd.parquet` sin cambios | el md5 nuevo (`72110e7d563d7c18f2122e2a5c30a7f4`) y las 429 filas de 2014 y 2018 cuyas marcas cambian | su propia sesión |
| Puntajes promedio de 2018 en 2° medio | que su columna de marca está completa | la base no la trae; el producto la conserva como viene | decidirlo cuando la ficha muestre marcas de puntaje |

- El aviso del build sobre `ANIO_EN_CURSO` compara la constante (2027) con el año del sistema: deja de salir el 2027-01-01, sin tocar nada.
- **R en la máquina con Windows.** Los builds de este proyecto van con la biblioteca de `renv`. Sin ella se usa otra versión de arrow y cambia el md5 de los parquet, aunque los datos sean iguales.
- En la raíz sigue un `.docx` en la carpeta de salidas de la aplicación de escritorio, que git ignora. La mueve o la borra el titular.
- Siguen de la sesión 39: ordenar el repositorio (E2) y retirar el paso 34; la regla de traspaso con mes antes del directorio 2027; las 37 bases Simce en el espacio común; nombres de comuna en mayúsculas y separadores antiguos en el motor.
