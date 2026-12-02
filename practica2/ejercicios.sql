-- =====================================================================
-- Tema 4 · SQL y Bases de Datos · Práctica 2 (consultas sobre movies)
-- Título Superior en Data Science · Curso 2026/27
-- Sintaxis: MySQL / MariaDB
-- =====================================================================
-- Repositorio a utilizar: movies (la tabla de películas del curso).
-- Columnas usadas (las mismas que en los ejemplos del enunciado):
--   movie_id, title, budget, revenue, release_date, runtime, movie_status,
--   popularity, vote_average, vote_count, overview, tagline.
--
-- Esta práctica solo hace consultas (SELECT): no crea ni borra la tabla
-- movies, porque contiene los datos del curso. Por eso no hay
-- DROP TABLE: el script se puede relanzar las veces que haga falta sin
-- modificar nada.
-- ---------------------------------------------------------------------

CREATE DATABASE IF NOT EXISTS movies;
USE movies;


-- ---------------------------------------------------------------------
-- EJERCICIO 1 · Películas que fueron un fracaso
-- ---------------------------------------------------------------------
-- "Lanzadas" = movie_status 'Released'.
-- "Beneficios" = columna revenue (recaudación), como la llama el enunciado.
-- "No llegaron a ser superiores al presupuesto" = revenue <= budget
-- (se incluye la igualdad: si recaudó justo lo que costó, no superó el presupuesto).
-- Nota: se aplica el enunciado al pie de la letra. Las películas con
-- budget y revenue a 0 (datos sin registrar) también cumplen 0 <= 0.
SELECT title   AS nombre,
       revenue AS beneficios,
       budget  AS presupuesto
FROM movies
WHERE movie_status = 'Released'
  AND revenue <= budget;


-- ---------------------------------------------------------------------
-- EJERCICIO 2 · Películas de la saga "Terminator"
-- ---------------------------------------------------------------------
-- Se pasa el título a mayúsculas con UPPER y se busca 'TERMINATOR':
-- así aparecen "Terminator", "TERMINATOR", "terminator"... sin depender
-- de si la intercalación (collation) de la tabla distingue mayúsculas.
SELECT title        AS nombre,
       release_date AS fecha_estreno
FROM movies
WHERE UPPER(title) LIKE '%TERMINATOR%';


-- ---------------------------------------------------------------------
-- EJERCICIO 3 · Películas largas (más de 2 horas) y su valoración
-- ---------------------------------------------------------------------
-- runtime está en minutos: 2 horas = 120 minutos. "Más de" -> > 120.
SELECT title        AS nombre,
       runtime      AS duracion_min,
       vote_average AS promedio_votacion
FROM movies
WHERE runtime > 120;


-- ---------------------------------------------------------------------
-- EJERCICIO 4 · Películas que no han sido estrenadas
-- ---------------------------------------------------------------------
-- Todo lo que no sea 'Released' (p. ej. 'Post Production', 'Rumored').
SELECT title        AS nombre,
       movie_status AS estado,
       budget       AS presupuesto
FROM movies
WHERE movie_status NOT IN ('Released');


-- ---------------------------------------------------------------------
-- EJERCICIO 5 · Películas bien valoradas de temática religiosa
-- ---------------------------------------------------------------------
-- Valoración superior a 7 -> vote_average > 7.
-- Con LOWER el resumen pasa a minúsculas y se encuentra "god", "God" o "GOD".
-- Nota: LIKE '%god%' busca el texto, no la palabra exacta, así que también
-- encuentra palabras que lo contienen (p. ej. "goddess" o "godfather").
SELECT title        AS nombre,
       vote_average AS promedio_votacion,
       overview     AS resumen
FROM movies
WHERE vote_average > 7
  AND LOWER(overview) LIKE '%god%';


-- ---------------------------------------------------------------------
-- EJERCICIO 6 · Muchas calificaciones pero promedio bajo
-- ---------------------------------------------------------------------
-- Más de 1000 calificaciones -> vote_count > 1000.
-- Promedio "no superior a 5" -> vote_average <= 5 (el 5 se incluye).
SELECT title        AS nombre,
       vote_count   AS numero_votaciones,
       vote_average AS promedio_votacion,
       release_date AS fecha_lanzamiento
FROM movies
WHERE vote_count > 1000
  AND vote_average <= 5;


-- ---------------------------------------------------------------------
-- EJERCICIO 7 · Películas de aliens con alta popularidad
-- ---------------------------------------------------------------------
-- Popularidad superior a 100 -> popularity > 100.
-- "Considerar mayúsculas": se usa LOWER para encontrar "alien", "Alien"
-- o "ALIEN" (también "aliens", que contiene "alien").
SELECT title        AS nombre,
       popularity   AS popularidad,
       release_date AS fecha_estreno,
       vote_average AS promedio_votacion
FROM movies
WHERE popularity > 100
  AND LOWER(overview) LIKE '%alien%';


-- ---------------------------------------------------------------------
-- EJERCICIO 8 · Películas antiguas (antes del 01.01.1980)
-- ---------------------------------------------------------------------
-- La fecha se escribe en formato ISO (YYYY-MM-DD) para que la comparación
-- sea de fechas y no de texto. "Antes del" -> estrictamente menor (<).
SELECT title        AS nombre,
       vote_average AS promedio_votacion,
       release_date AS fecha_estreno
FROM movies
WHERE release_date < '1980-01-01';


-- ---------------------------------------------------------------------
-- EJERCICIO 9 · Taglines de más de 100 caracteres
-- ---------------------------------------------------------------------
-- Se usa CHAR_LENGTH porque el enunciado habla de caracteres: LENGTH cuenta
-- bytes y, con letras acentuadas en UTF-8, daría un número mayor.
-- Las películas sin tagline (NULL) quedan fuera, porque CHAR_LENGTH(NULL) es NULL.
SELECT title              AS nombre,
       CHAR_LENGTH(tagline) AS longitud_tagline,
       popularity         AS popularidad,
       tagline
FROM movies
WHERE CHAR_LENGTH(tagline) > 100;


-- ---------------------------------------------------------------------
-- EJERCICIO 10 · Películas de una hora o menos
-- ---------------------------------------------------------------------
-- Una hora o menos -> runtime <= 60 minutos.
-- runtime = 0 significa duración no registrada: se excluye con runtime > 0.
SELECT title        AS nombre,
       release_date AS fecha_lanzamiento,
       runtime      AS duracion_min,
       vote_average AS promedio_votacion
FROM movies
WHERE runtime > 0
  AND runtime <= 60;
