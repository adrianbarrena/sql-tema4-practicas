-- =====================================================================
-- Tema 4 · SQL y Bases de Datos · Práctica 3 (ordenación, filtros y NULL)
-- Título Superior en Data Science · Curso 2026/27
-- Sintaxis: MySQL / MariaDB
-- =====================================================================
-- Repositorio a utilizar: movies (la tabla de películas del curso).
-- El enunciado no da los nombres de columna de los campos nuevos; se usan
-- los del dataset de películas de los ejemplos (TMDB):
--   production_countries  -> país de producción
--   production_companies  -> compañía productora
--   original_language     -> idioma original
--   original_title        -> título original
--   title                 -> título traducido / título
--   homepage              -> página web oficial
--   release_date          -> fecha (y hora) de estreno
--
-- Solo hay consultas (SELECT): no se crea ni se borra la tabla movies
-- (son los datos del curso), así que el script se puede relanzar sin
-- cambiar nada y no lleva DROP TABLE.
-- ---------------------------------------------------------------------

CREATE DATABASE IF NOT EXISTS movies;
USE movies;


-- ---------------------------------------------------------------------
-- EJERCICIO 1 · Películas más populares producidas en Estados Unidos
-- ---------------------------------------------------------------------
-- El país de producción puede tener varios países en el mismo campo, por
-- eso se busca con LIKE '%United States%' (que "contenga") y no con =.
SELECT movie_id             AS id,
       title                AS titulo,
       popularity           AS popularidad,
       vote_average         AS promedio_votacion,
       release_date         AS fecha_estreno,
       production_countries AS pais_produccion
FROM movies
WHERE production_countries LIKE '%United States%'
ORDER BY popularity DESC;


-- ---------------------------------------------------------------------
-- EJERCICIO 2 · Películas de EE. UU. con valoración media <= 5
-- ---------------------------------------------------------------------
-- "Menor o igual a 5" -> vote_average <= 5. Orden: más votos primero.
SELECT movie_id             AS id,
       title                AS titulo,
       popularity           AS popularidad,
       vote_average         AS promedio_votacion,
       vote_count           AS cantidad_votos,
       production_countries AS pais_produccion
FROM movies
WHERE production_countries LIKE '%United States%'
  AND vote_average <= 5
ORDER BY vote_count DESC;


-- ---------------------------------------------------------------------
-- EJERCICIO 3 · Películas japonesas estrenadas de noche (22:00 - 05:00)
-- ---------------------------------------------------------------------
-- La fecha y la hora se sacan de release_date con DATE() y TIME().
-- La franja cruza la medianoche, así que no sirve un BETWEEN '22:00' AND
-- '05:00' (no devolvería nada): son dos tramos unidos con OR,
--   desde las 22:00 hasta las 23:59:59  -> TIME >= '22:00:00'
--   desde las 00:00 hasta las 05:00     -> TIME <= '05:00:00' (incluye las 05:00)
-- El OR va entre paréntesis para que el AND con Japan se aplique a los dos.
-- Nota: se supone que release_date guarda la hora (DATETIME). Si una
-- película solo tiene fecha, su hora es 00:00:00 y entra en la franja.
SELECT movie_id             AS id,
       title                AS titulo,
       popularity           AS popularidad,
       vote_average         AS promedio_votacion,
       DATE(release_date)   AS fecha_estreno,
       TIME(release_date)   AS hora_estreno,
       production_countries AS pais_produccion
FROM movies
WHERE production_countries LIKE '%Japan%'
  AND (TIME(release_date) >= '22:00:00'
       OR TIME(release_date) <= '05:00:00');


-- ---------------------------------------------------------------------
-- EJERCICIO 4 · Películas de Japón, China, India o Corea del Sur
-- ---------------------------------------------------------------------
-- Cuatro condiciones LIKE unidas con OR (no se puede usar IN porque IN
-- compara valores exactos y aquí hay que buscar "que contenga").
-- Orden: país de producción ascendente y, dentro de cada país, fecha de
-- estreno ascendente.
SELECT movie_id             AS id,
       title                AS titulo,
       release_date         AS fecha_estreno,
       vote_average         AS promedio_votacion,
       popularity           AS popularidad,
       production_countries AS pais_produccion
FROM movies
WHERE production_countries LIKE '%Japan%'
   OR production_countries LIKE '%China%'
   OR production_countries LIKE '%India%'
   OR production_countries LIKE '%Korea%'
ORDER BY production_countries ASC,
         release_date ASC;


-- ---------------------------------------------------------------------
-- EJERCICIO 5 · Columna NombreFinal con tratamiento de NULL
-- ---------------------------------------------------------------------
-- COALESCE devuelve el primer valor no nulo: título original, si no el
-- título traducido y, si ninguno está informado, el texto 'Sin título'.
-- NULLIF(campo, '') convierte un texto vacío en NULL, para que un título
-- guardado como '' cuente también como "no informado".
SELECT production_countries AS pais_produccion,
       original_language    AS idioma_original,
       title                AS titulo,
       COALESCE(NULLIF(original_title, ''),
                NULLIF(title, ''),
                'Sin título') AS NombreFinal
FROM movies
ORDER BY production_countries ASC;


-- ---------------------------------------------------------------------
-- EJERCICIO 6 · Películas relacionadas con España
-- ---------------------------------------------------------------------
-- Se busca "España" en el país de producción O en la compañía productora.
-- Interpretación: en el dataset los países están en inglés ("Spain"),
-- así que se busca también "Spain" para no perder las películas producidas
-- en España, que es lo que pide el enunciado.
SELECT title                AS titulo,
       production_countries AS pais_produccion,
       original_language    AS idioma_original,
       homepage             AS pagina_web,
       vote_average         AS promedio_votacion
FROM movies
WHERE production_countries LIKE '%España%'
   OR production_companies LIKE '%España%'
   OR production_countries LIKE '%Spain%'
   OR production_companies LIKE '%Spain%';
