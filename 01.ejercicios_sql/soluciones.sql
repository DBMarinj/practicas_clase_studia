### solucion del taller

## Nivel 1 · Mirar la tabla

-- 1. Muestra cinco filas de `prestamos` con las columnas `prestamo_id`, 
--`socio_id`, `libro_id` y `fecha_prestamo`.
 
SELECT
  prestamo_id,
  socio_id,
  libro_id,
  fecha_prestamo
FROM `primer-proyecto-515721.biblioteca.prestamos` AS A
LIMIT 5;

-- 2. ¿Cuántos libros hay en el catálogo?
SELECT COUNT(DISTINCT libro_id) AS libros_en_catalogo
FROM `primer-proyecto-515721.biblioteca.libros`;


-- 3. ¿Cuántos socios están activos?

SELECT 
COUNT (*),
COUNT(DISTINCT socio_id)
FROM `primer-proyecto-515721.biblioteca.socios`
-- Si es un string
-- WHERE activo = "true"
-- Si es un booleano
WHERE activo is true;


-- Cuántos libros únicos hay en los préstamos
SELECT
  COUNT(*) AS total_general,
  COUNT(libro_id) AS total_por_libros,
  COUNT(DISTINCT libro_id) AS libros_unicos
FROM `primer-proyecto-515721.biblioteca.prestamos`


## Nivel 2 · Filas y personas

-- Es el problema de la escena 2: Lucía contó filas y creyó que eran personas.

-- 1. ¿Cuántos préstamos tiene «Dune»? 
-- ¿Cuántas personas distintas lo pidieron?

-- Consulta de verificación
SELECT *
FROM `primer-proyecto-515721.biblioteca.libros`
WHERE titulo = "Dune";

-- Consulta solución
SELECT
  COUNT(*)
FROM `primer-proyecto-515721.biblioteca.prestamos`
WHERE libro_id = 1;

SELECT
  COUNT(*) AS Total_Prestamos,
  COUNT(DISTINCT socio_id) Socios
FROM `primer-proyecto-515721.biblioteca.prestamos` AS A
LEFT JOIN `primer-proyecto-515721.biblioteca.libros` AS B ON A.libro_id = B.libro_id
WHERE B.titulo = "Dune";


-- 2. Haz lo mismo para «Emma».
-- ¿Coinciden los dos números? ¿Por qué sí o por qué no?

SELECT
  COUNT(*)
FROM `primer-proyecto-515721.biblioteca.prestamos` AS A
LEFT JOIN `primer-proyecto-515721.biblioteca.libros` AS B ON A.libro_id = B.libro_id
WHERE B.titulo = "Emma"

-- Revisar si cual libro es mas prestado por personas distintas y su %
SELECT
  B.titulo,
  COUNT(*),
  COUNT(DISTINCT socio_id) AS socios,
  ROUND(COUNT(*) / COUNT(DISTINCT socio_id), 0)
FROM `primer-proyecto-515721.biblioteca.prestamos` AS A
LEFT JOIN `primer-proyecto-515721.biblioteca.libros` AS B ON A.libro_id = B.libro_id
WHERE B.titulo = "Emma"
  OR B.titulo = "Dune"
GROUP BY B.titulo;

SELECT
  B.titulo,
  COUNT(*),
  COUNT(DISTINCT socio_id) AS socios,
  ROUND(COUNT(*) / COUNT(DISTINCT socio_id), 0)
FROM `primer-proyecto-515721.biblioteca.prestamos` AS A
LEFT JOIN `primer-proyecto-515721.biblioteca.libros` AS B ON A.libro_id = B.libro_id
GROUP BY B.titulo;


-- 3. ¿Cuántas filas tiene la tabla `prestamos` en total?
-- ¿Y cuántos socios distintos -- -- aparecen en ella?

SELECT 
COUNT(*) AS Prestamos,
COUNT(DISTINCT socio_id) AS Socios_Distintos
FROM `primer-proyecto-515721.biblioteca.prestamos`


## Nivel 3 · Indicadores y cortes

-- Son los indicadores de la ficha de Lucía.

-- 1. Préstamos por libro: los cinco libros más prestados, con su título.
SELECT
  B.titulo,
  COUNT(*) AS prestamos
FROM `primer-proyecto-515721.biblioteca.prestamos` AS A
LEFT JOIN `primer-proyecto-515721.biblioteca.libros` AS B ON A.libro_id = B.libro_id
GROUP BY B.titulo
ORDER BY prestamos DESC
LIMIT 5;

-- 2. Préstamos por categoría. Necesitarás unir `prestamos` con `libros`.
SELECT
  B.categoria,
  COUNT(*) AS prestamos,
  COUNT(DISTINCT A.libro_id) AS Libros_categoria
FROM `primer-proyecto-515721.biblioteca.prestamos` AS A
LEFT JOIN `primer-proyecto-515721.biblioteca.libros` AS B ON A.libro_id = B.libro_id
GROUP BY B.categoria
ORDER BY prestamos DESC;

-- 3. Préstamos por mes.

SELECT
  fecha_prestamo,
  DATE(fecha_prestamo),
  EXTRACT(MONTH FROM DATE(fecha_prestamo)) AS mes
FROM `primer-proyecto-515721.biblioteca.prestamos` AS A


SELECT
  EXTRACT(MONTH FROM DATE(fecha_prestamo)) AS mes,
  COUNT(*) AS Prestamos
FROM `primer-proyecto-515721.biblioteca.prestamos` AS A
GROUP BY mes;