# Pendientes y hechos medidos, sesión 40

Alimenta el traspaso de cierre. Reemplaza a las copias de trabajo que estaban fuera del repositorio.

## Decisiones

- D40-1 a D40-4: publicadas (`85d7868`, `3be993d`, `4850f37`).
- D40-5 (titular) y D40-6 (sesión, con la instrucción del titular de avanzar de forma autónoma): publicadas en `9925b1e`.
- D40-7 (titular): marcas de 2018 en 2° medio, desde lo que publica la Agencia.

## Hechos medidos

- **Auditoría contra la página de la Agencia.** 50 establecimientos, 640 resultados: los tres porcentajes coinciden en 640 de 640. Con D40-7, también las marcas.
- **Una comuna completa sumada desde la ficha.** Quintero, 4° básico, Lectura 2025, 10 establecimientos y 413 evaluados: Adecuado 36,80% e Insuficiente 34,62%. El motor muestra 36,8% y 34,6%.
- **Las dos páginas del producto dicen lo mismo** en 1.440 combinaciones de Servicio Local, nivel, prueba y año. Las otras 360 del motor son de 9 Servicios Locales que la vista muestra por cohorte, con otro identificador.
- **Total del país.** 2° medio queda a 0,1 como máximo del oficial en las dos pruebas. 4° básico queda entre 0,2 y 0,9 puntos mejor, todos los años.
- **Efecto de D40-7 frente al sitio publicado en `9925b1e`.** Ninguna cifra por defecto cambia. Con la casilla marcada, cambian 119 combinaciones de territorio y prueba, todas de 2018 en 2° medio, y 8 de ellas quedan sin resultado, porque solo tenían resultados con marca.

## Pendientes

| pendiente | qué se supuso | qué dato lo decide | con qué se mide |
|---|---|---|---|
| Los 9 Servicios Locales con otro identificador en la vista | que coinciden con el motor como los demás | las series por cohorte de la vista | un cruce directo con el motor; D16 ya las recalcula desde los establecimientos |
| Suite de documentación (`50_documentacion/suite/`) | que está al día | sus textos sobre 2014, 2018, redondeo y marcas | el encargo G3 de documentación |
| Ficha de establecimiento | que consume `simce_rbd.parquet` sin cambios | el md5 nuevo y las 429 filas de 2014 y 2018 cuyas marcas cambian | su propia sesión |
| Puntajes promedio de 2018 en 2° medio | que su columna de marca está completa | la base no la trae; el producto la conserva como viene | decidirlo cuando la ficha muestre marcas de puntaje |

- **R en la máquina con Windows.** Los builds de este proyecto van con la biblioteca de `renv`. Sin ella se usa otra versión de arrow y cambia el md5 de los parquet, aunque los datos sean iguales.
- En la raíz sigue un `.docx` en la carpeta de salidas de la aplicación de escritorio, que git ignora. La mueve o la borra el titular.
- Siguen de la sesión 39: ordenar el repositorio (E2) y retirar el paso 34; la regla de traspaso con mes antes del directorio 2027; las 37 bases Simce en el espacio común; nombres de comuna en mayúsculas y separadores antiguos en el motor.
