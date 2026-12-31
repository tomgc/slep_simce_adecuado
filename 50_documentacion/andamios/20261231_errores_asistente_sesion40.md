# Errores del asistente, sesión 40

Alimenta la sección 15 del traspaso.

| id | fecha | qué ocurrió | qué debió hacerse | efecto |
|---|---|---|---|---|
| A40-1 | 2026-12-31 | D40-2 afirmó que las dos páginas redondean una sola vez; en el motor era falso | medir la afirmación en las dos páginas antes de escribirla | texto falso en `main`, corregido en `85d7868` |
| A40-2 | 2026-12-31 | Se entregó el encargo `20261230_puntajes_y_2013` sin buscar si la ficha, que consume `simce_rbd.parquet`, tenía un encargo por correr que lo exigiera sin cambios | buscar en los repositorios que consumen el archivo los encargos sin cerrar | una tarea de la ficha quedó congelada |
| A40-3 | 2026-12-31 | Al pedir la decisión sobre el redondeo se dijo que cambiaban 136 enteros. Eran 2.130 de Adecuado | medir en la página, y no con una fórmula propia, lo que ve el lector | el titular aprobó con una cifra menor que la real; se le informó antes de publicar |
| A40-4 | 2026-12-31 | D40-4 dijo que la página del motor crece 4%, comparando páginas construidas en máquinas distintas. Creció 2,3% | comparar dos páginas construidas en la misma máquina | cifra falsa en `acc94da`, corregida en `51aa6cd` |
| A40-5 | 2026-12-31 | D40-4 no se contrastó con la página de la Agencia: los rótulos partían de un porcentaje ya redondeado y Elemental se calculaba por resta | contrastar una muestra con la página oficial antes de proponer la regla | rótulos corridos un punto en la página publicada, corregidos con D40-5 |
| A40-6 | 2026-12-31 | Un mensaje mandó construir sin la biblioteca de `renv` y exigió el md5 que da esa biblioteca | revisar que las condiciones del mensaje no se contradigan | la corrida se detuvo, sin commits |
| A40-7 | 2026-12-31 | El ancho de las cifras de la línea histórica se midió solo en Linux; en Windows una quedaba oculta | medir en el navegador de la máquina con Windows antes de fijar medidas de texto | M21 falló y detuvo la corrida |
| A40-8 | 2026-12-31 | Con la instrucción de avanzar de forma autónoma, los mensajes de consola devolvían al titular cualquier desvío | dar margen para resolver lo que no cambia datos ni decisiones, y juntar la revisión y la publicación en un paso | el titular reclamó por las interrupciones |
| A40-9 | 2026-12-31 | D40-5 afirmó que las marcas de 2018 en 2° medio no se podían recuperar, sin haber mirado la columna `marcadif` de la misma base | revisar todas las columnas de la base antes de escribir que un dato no existe | texto falso en `51aa6cd`, corregido con D40-7 |
