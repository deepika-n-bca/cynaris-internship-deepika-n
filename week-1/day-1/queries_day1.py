import sqlite3
import pandas as pd

# Create database connection
conn = sqlite3.connect(":memory:")
cursor = conn.cursor()

# Create sales table
cursor.execute("""
CREATE TABLE sales (
    id INTEGER PRIMARY KEY,
    product TEXT,
    region TEXT,
    amount DECIMAL(10,2),
    sale_date DATE,
    quantity INTEGER,
    discount DECIMAL(4,2)
)
""")

# Insert 12 sales records
sales_data = [
    (1, "Laptop", "North", 85000, "2026-01-15", 2, 0.05),
    (2, "Phone", "South", 45000, "2026-02-20", 5, 0.10),
    (3, "Tablet", "East", 32000, "2026-01-28", 3, 0.00),
    (4, "Laptop", "West", 85000, "2026-03-10", 1, 0.15),
    (5, "Phone", "North", 45000, "2026-02-05", 4, 0.05),
    (6, "Headphones", "South", 8000, "2026-03-15", 10, 0.00),
    (7, "Tablet", "North", 32000, "2026-04-01", 2, 0.08),
    (8, "Laptop", "East", 85000, "2026-01-20", 3, 0.10),
    (9, "Phone", "West", 45000, "2026-04-18", 6, 0.00),
    (10, "Headphones", "East", 8000, "2026-02-28", 8, 0.05),
    (11, "Tablet", "South", 32000, "2026-03-22", 1, 0.12),
    (12, "Laptop", "South", 85000, "2026-05-10", 2, None)
]

cursor.executemany("""
INSERT INTO sales VALUES (?, ?, ?, ?, ?, ?, ?)
""", sales_data)

conn.commit()

# Display all records
result = pd.read_sql_query("SELECT * FROM sales", conn)

print("ALL SALES RECORDS")
print(result)

print("\nTotal records:", len(result))

conn.close()