import sqlite3
import pandas as pd
import sqlite3
import pandas as pd

# ==========================================
# 1. CREATE IN-MEMORY SALES DATABASE
# ==========================================

conn = sqlite3.connect(':memory:')
cursor = conn.cursor()

cursor.execute('''
CREATE TABLE sales (
    id INTEGER PRIMARY KEY,
    product TEXT,
    region TEXT,
    amount DECIMAL(10,2),
    sale_date DATE,
    quantity INTEGER,
    discount DECIMAL(4,2)
)
''')

# Insert sample sales data
cursor.executemany(
    "INSERT INTO sales VALUES (?,?,?,?,?,?,?)",
    [
        (1, 'Laptop', 'North', 85000, '2026-01-15', 2, 0.05),
        (2, 'Phone', 'South', 45000, '2026-02-20', 5, 0.10),
        (3, 'Tablet', 'East', 32000, '2026-01-28', 3, 0.00),
        (4, 'Laptop', 'West', 85000, '2026-03-10', 1, 0.15),
        (5, 'Phone', 'North', 45000, '2026-02-05', 4, 0.05),
        (6, 'Headphones', 'South', 8000, '2026-03-15', 10, 0.00),
        (7, 'Tablet', 'North', 32000, '2026-04-01', 2, 0.08),
        (8, 'Laptop', 'East', 85000, '2026-01-20', 3, 0.10),
        (9, 'Phone', 'West', 45000, '2026-04-18', 6, 0.00),
        (10, 'Headphones', 'East', 8000, '2026-02-28', 8, 0.05),
        (11, 'Tablet', 'South', 32000, '2026-03-22', 1, 0.12),
        (12, 'Laptop', 'South', 85000, '2026-05-10', 2, None)
    ]
)

conn.commit()

# ==========================================
# 2. SQL SELECT QUERIES
# ==========================================

# QUERY 1: Display all sales records
print("\nQUERY 1: All Sales Records")
result1 = pd.read_sql(
    "SELECT * FROM sales", conn
)
print(result1)

# QUERY 2: WHERE with AND
print("\nQUERY 2: North Region AND Amount Greater Than 40000")
result2 = pd.read_sql(
    "SELECT * FROM sales WHERE region = 'North' AND amount > 40000",
    conn
)
print(result2)

# QUERY 3: WHERE with OR
print("\nQUERY 3: Laptop OR Phone Sales")
result3 = pd.read_sql(
    "SELECT * FROM sales WHERE product = 'Laptop' OR product = 'Phone'",
    conn
)
print(result3)

# QUERY 4: WHERE with NOT
print("\nQUERY 4: Sales NOT From North")
result4 = pd.read_sql(
    "SELECT * FROM sales WHERE NOT region = 'North'",
    conn
)
print(result4)

# QUERY 5: LIKE operator
print("\nQUERY 5: Products Starting With P")
result5 = pd.read_sql(
    "SELECT * FROM sales WHERE product LIKE 'P%'",
    conn
)
print(result5)

# QUERY 6: IN operator
print("\nQUERY 6: Sales From North, South and East")
result6 = pd.read_sql(
    "SELECT * FROM sales WHERE region IN ('North', 'South', 'East')",
    conn
)
print(result6)

# QUERY 7: BETWEEN operator
print("\nQUERY 7: Amount Between 30000 and 85000")
result7 = pd.read_sql(
    "SELECT * FROM sales WHERE amount BETWEEN 30000 AND 85000",
    conn
)
print(result7)

# QUERY 8: IS NULL operator
print("\nQUERY 8: Sales With Missing Discount")
result8 = pd.read_sql(
    "SELECT * FROM sales WHERE discount IS NULL",
    conn
)
print(result8)

# QUERY 9: Greater Than or Equal To
print("\nQUERY 9: Quantity Greater Than or Equal To 5")
result9 = pd.read_sql(
    "SELECT * FROM sales WHERE quantity >= 5",
    conn
)
print(result9)

# QUERY 10: Multiple conditions using AND and OR
print("\nQUERY 10: Laptop Sales OR High Quantity Phone Sales")
result10 = pd.read_sql(
    """
    SELECT * FROM sales
    WHERE product = 'Laptop'
    OR (product = 'Phone' AND quantity >= 5)
    """,
    conn
)
print(result10)

# ==========================================
# 3. EXPORT RESULT TO CSV
# ==========================================

result2.to_csv('north_sales.csv', index=False)

print("\nCSV Exported Successfully: north_sales.csv")

# ==========================================
# 4. DATABASE SUMMARY
# ==========================================

total_records = pd.read_sql(
    "SELECT COUNT(*) AS total_sales_records FROM sales",
    conn
)

print("\nDATABASE SUMMARY")
print(total_records)

conn.close()

print("\nSQL FUNDAMENTALS DAY 1 COMPLETED!")