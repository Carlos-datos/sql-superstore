-- ============================================================
-- Mini proyecto 1: preguntas de negocio con SQL
-- Base de datos: superstore.db   |   Tabla: ventas (9,994 filas)
-- Columnas: ship_mode, segment, country, city, state, postal_code,
--           region, category, sub_category, sales, quantity,
--           discount, profit
-- ============================================================


-- 1. Las primeras 10 filas, con todas las columnas
SELECT * FROM ventas LIMIT 10;


-- 2a. Regiones distintas
SELECT DISTINCT region FROM ventas;

-- 2b. Categorías distintas
SELECT DISTINCT category FROM ventas;


-- 3. Filas de la región West y del segmento Consumer
SELECT *
FROM ventas
WHERE region = 'West' AND segment = 'Consumer';


-- 4. Filas de Technology o Furniture con cantidad entre 5 y 8
SELECT *
FROM ventas
WHERE category IN ('Technology', 'Furniture')
  AND quantity BETWEEN 5 AND 8;


-- 5. Ciudades distintas que empiezan con "San ", en orden alfabético
-- Nota: 'San%' también trae Sanford o Santa Fe; con el espacio
-- ('San %') quedan solo las que empiezan con la palabra "San".
SELECT DISTINCT city
FROM ventas
WHERE city LIKE 'San %'
ORDER BY city;


-- 6. Filas con el código postal vacío (devuelve 0: no hay vacíos)
SELECT * FROM ventas WHERE postal_code IS NULL;


-- 7. Las 10 ventas más altas
SELECT state, sub_category, sales
FROM ventas
ORDER BY sales DESC
LIMIT 10;


-- 8. Las 5 mayores pérdidas (los valores más negativos primero)
SELECT state, sub_category, profit
FROM ventas
ORDER BY profit ASC
LIMIT 5;


-- 9. Las 5 filas con mayor precio por unidad
SELECT state, sub_category, sales / quantity AS precio_unidad
FROM ventas
ORDER BY precio_unidad DESC
LIMIT 5;


-- 10. Segmento Corporate, enviado Same Day o First Class, sin descuento
SELECT *
FROM ventas
WHERE segment = 'Corporate'
  AND (ship_mode = 'Same Day' OR ship_mode = 'First Class')
  AND discount = 0;
