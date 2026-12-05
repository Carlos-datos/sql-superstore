# Análisis de ventas (Superstore) con SQL

Mini proyecto en el que respondo 10 preguntas de negocio con consultas SQL sobre un dataset de ventas de ejemplo.

## Objetivo

Practicar los filtros básicos de SQL: `WHERE`, `AND`/`OR`, `IN`, `BETWEEN`, `LIKE`, `IS NULL`, `ORDER BY`, `LIMIT`, `DISTINCT`, alias y cálculos.

## Datos

- **Fuente:** dataset Superstore de Ibrahim Elsayed en Kaggle: https://www.kaggle.com/datasets/ibrahimelsayed182/superstore
- **Agradecimientos del autor:** The Sparks Foundation, creadora del dataset.
- **Archivo:** `SampleSuperstore.csv` (9,994 filas y 13 columnas). Los datos no se incluyen en este repositorio: se descargan desde Kaggle.
- **Tipo de datos:** dataset de ejemplo para practicar, no son datos reales de una empresa.
- **Limitaciones:** no incluye fechas y no tiene celdas vacías.

| Columna | Qué contiene |
|---|---|
| `ship_mode` | Modo de envío |
| `segment` | Segmento del cliente (Consumer, Corporate, Home Office) |
| `country`, `state`, `city`, `postal_code` | Ubicación |
| `region` | Región (Central, East, South, West) |
| `category`, `sub_category` | Categoría y subcategoría del producto |
| `sales` | Valor de la venta |
| `quantity` | Cantidad vendida |
| `discount` | Descuento aplicado |
| `profit` | Ganancia (negativa si hubo pérdida) |

## Herramientas

- SQL (SQLite)
- DB Browser for SQLite
- Python (solo para crear la base de datos)

## Contenido del repositorio

- `README.md`: esta descripción.
- `consultas.sql`: las 10 consultas, con su pregunta en un comentario.
- `crear_base.py`: crea la base `superstore.db` a partir del CSV, con nombres de columna simplificados (sin espacios).

## Cómo reproducirlo

1. Descarga el CSV desde Kaggle (enlace de arriba) y guárdalo junto a estos archivos como `SampleSuperstore.csv`.
2. Ejecuta `python crear_base.py`. Crea `superstore.db` con la tabla `ventas`.
3. Abre `superstore.db` en DB Browser for SQLite.
4. En la pestaña **Execute SQL**, ejecuta una consulta de `consultas.sql` a la vez.

## Preguntas y resultados

| # | Pregunta | Resultado |
|---|---|---|
| 3 | Ventas de la región West en el segmento Consumer | 1,672 filas |
| 4 | Technology o Furniture con cantidad entre 5 y 8 | 1,018 filas |
| 5 | Ciudades que empiezan con "San " | 11 ciudades |
| 7 | Venta individual más alta | 22,638.48 (Florida, Machines) |
| 8 | Mayor pérdida en una fila | -6,599.98 (Ohio, Machines) |
| 10 | Corporate, envío rápido y sin descuento | 261 filas |

## Lo que aprendí

- A usar `AND`/`OR`, `IN`, `BETWEEN`, `LIKE` e `IS NULL` de forma correcta y lógica.

## Siguientes pasos

- Resumir datos con `GROUP BY` y funciones como `SUM` y `AVG`.
- Combinar tablas con `JOIN`.
- Repetir el análisis con Python y pandas.

## Autor

Carlos, aprendiendo análisis de datos con Python y SQL.
GitHub: https://github.com/Carlos-datos
