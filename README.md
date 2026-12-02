# SQL · Tema 4 · Prácticas

Título Superior en Data Science · Curso 2026/27 — Tema 4: SQL y Bases de Datos.

Código SQL de las prácticas del tema 4, una carpeta por práctica. Sintaxis MySQL/MariaDB, como en el enunciado.

| Práctica | Carpeta | Contenido |
|---|---|---|
| 1 | [`practica1/`](practica1/ejercicios.sql) | ParaiZoo: `CREATE TABLE` y `INSERT` de los 5 ejercicios |
| 2 | [`practica2/`](practica2/ejercicios.sql) | Consultas sobre `movies`: filtros, `LIKE`, `UPPER`/`LOWER`, `CHAR_LENGTH`, fechas (10 ejercicios) |
| 3 | [`practica3/`](practica3/ejercicios.sql) | Consultas sobre `movies`: `ORDER BY`, `AND`/`OR`, `NOT IN`, `COALESCE` y `NULL` (6 ejercicios) |
| 4 | [`practica4/`](practica4/ejercicios.sql) | Consultas sobre `movies`: subconsultas, `CASE` y CTE con `WITH` (3 ejercicios) |

## Cómo ejecutar

```bash
mysql -u root -p < practica1/ejercicios.sql
mysql -u root -p < practica2/ejercicios.sql
mysql -u root -p < practica3/ejercicios.sql
mysql -u root -p < practica4/ejercicios.sql
```

## Práctica 1 · ParaiZoo

Fichero: [`practica1/ejercicios.sql`](practica1/ejercicios.sql)

- **Ej. 1:** creación de la tabla `ParaiZooHuesped`.
- **Ej. 2:** inserción de Parches (conejo).
- **Ej. 3:** inserción de Spirit (caballo) y Perla (pava).
- **Ej. 4:** inserción de Fresa (tigresa).
- **Ej. 5:** inserción de Nilo (cocodrilo).

Ejecución: `mysql -u root -p < practica1/ejercicios.sql`. El script crea la base de datos `paraizoo`, se puede relanzar y termina con un `SELECT` que muestra los 5 animales.

Las decisiones sobre los datos del enunciado (conversión de gramos a kg, fecha de nacimiento de Parches, edad desconocida = `NULL`) están comentadas en el propio script.

## Prácticas 2, 3 y 4 · Consultas sobre `movies`

Ficheros: [`practica2/ejercicios.sql`](practica2/ejercicios.sql), [`practica3/ejercicios.sql`](practica3/ejercicios.sql) y [`practica4/ejercicios.sql`](practica4/ejercicios.sql)

Solo hacen consultas (`SELECT`) sobre la tabla `movies` del curso (base de datos `movies`): no la crean ni la borran, así que se pueden relanzar sin modificar los datos.

Decisiones principales (comentadas en cada script):

- **Práctica 2:** las búsquedas de texto usan `UPPER`/`LOWER` para que no influyan las mayúsculas; "fracaso" = estrenada y `revenue <= budget`; en el ejercicio 10 se excluye `runtime = 0` (duración sin registrar).
- **Práctica 3:** se usan los nombres de columna del dataset de películas de los ejemplos (`production_countries`, `production_companies`, `original_title`, `original_language`, `homepage`); la franja 22:00–05:00 cruza la medianoche y se filtra con dos condiciones unidas por `OR`; en el ejercicio 6 se busca "España" y también "Spain", porque los países del dataset están en inglés.
- **Práctica 4:** el ejercicio 1 usa una subconsulta con `MAX(budget)` (si hay empate, salen todas); en el ejercicio 2 una votación exactamente igual a 7 cuenta como "buena", para que ninguna película quede sin calificación; el ejercicio 3 usa una CTE con el promedio de cada idioma.
