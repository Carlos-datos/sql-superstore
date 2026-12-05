"""Crea la base de datos superstore.db a partir de SampleSuperstore.csv.

Uso: deja SampleSuperstore.csv en la misma carpeta que este archivo y ejecuta
    python crear_base.py
"""
import csv
import sqlite3

con = sqlite3.connect("superstore.db")
con.execute("DROP TABLE IF EXISTS ventas")
con.execute("""
CREATE TABLE ventas (
    ship_mode TEXT,
    segment TEXT,
    country TEXT,
    city TEXT,
    state TEXT,
    postal_code TEXT,
    region TEXT,
    category TEXT,
    sub_category TEXT,
    sales REAL,
    quantity INTEGER,
    discount REAL,
    profit REAL
)
""")

with open("SampleSuperstore.csv", newline="", encoding="utf-8-sig") as f:
    lector = csv.reader(f)
    next(lector)  # salta la fila de títulos
    filas = [
        (r[0], r[1], r[2], r[3], r[4], r[5], r[6], r[7], r[8],
         float(r[9]), int(r[10]), float(r[11]), float(r[12]))
        for r in lector
    ]

con.executemany("INSERT INTO ventas VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)", filas)
con.commit()
con.close()
print(f"Base creada: {len(filas)} filas en la tabla ventas")
