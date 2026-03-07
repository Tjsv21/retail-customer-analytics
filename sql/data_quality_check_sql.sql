-- Data Quality Audit (Source Validation)
-- Objective: Evaluate reliability of raw transactional dataset before transformation

-- Record Count
SELECT COUNT(*) AS total_records
FROM retail;
-- (count - 541909)

-- Missing Customer IDs
SELECT COUNT(*) AS missing_customer_ids
FROM retail
WHERE customer_id IS NULL;
-- (count - 135080)

-- Cancelled Transactions
SELECT COUNT(*) AS cancelled_invoices
FROM retail
WHERE invoice_no LIKE 'C%';
-- (count - 9288)

-- Negative Quantity (Returns)
SELECT COUNT(*) AS negative_quantity_rows
FROM retail
WHERE quantity < 0;
-- (count - 10624)

-- Zero or Negative Price (Data Error Check)
SELECT COUNT(*) AS invalid_price_rows
FROM retail
WHERE unit_price <= 0;
-- (count - 2517)

-- Duplicate Rows
SELECT COUNT(*) - COUNT(DISTINCT (invoice_no, stock_code, quantity, invoice_timestamp))
       AS duplicate_rows
FROM retail;
-- (count - 5429)

-- Date Range Validation
SELECT 
	MIN(invoice_timestamp) AS start_date,
	MAX(invoice_timestamp) AS end_date
FROM retail;
-- (start_date : "2010-12-01 08:26:00" , end_date : "2011-12-09 12:50:00")

-- Total Countires
SELECT COUNT(DISTINCT country) AS total_countries
FROM retail;
-- (count - 38)

-- Transactions Without Description
SELECT COUNT(*) AS missing_description
FROM retail
WHERE description IS NULL OR description = '';
-- (count - 1454)

-- Potential Test Orders (Very small quantity bulk anomalies)
SELECT COUNT(*) AS suspicious_small_qty
FROM retail
WHERE quantity BETWEEN 1 AND 2
AND unit_price > 100;
-- (count - 806)

----------------------------------

-- retail clean table
CREATE TABLE retail_clean (
    id SERIAL PRIMARY KEY,
    invoice_no TEXT,
    stock_code TEXT,
    description TEXT,
    quantity INT,
    invoice_date TEXT,
    unit_price NUMERIC,
    customer_id TEXT,
    country TEXT,
    invoice_timestamp TIMESTAMP,
    revenue NUMERIC
);

-- retail orders table
CREATE TABLE retail_orders (
    invoice_no TEXT PRIMARY KEY,
    invoice_timestamp TIMESTAMP,
    customer_id TEXT,
    country TEXT,
    revenue NUMERIC,
    quantity INT
);

-- customer rfm table
CREATE TABLE customer_rfm (
    customer_id TEXT PRIMARY KEY,
    recency INT,
    frequency INT,
    monetary NUMERIC,
    R_score INT,
    F_score INT,
    M_score INT,
    RFM_score TEXT,
    segment TEXT
);

