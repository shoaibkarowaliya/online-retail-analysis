select count(*) from online_retail_clean;

SELECT 
    DATE_FORMAT(MIN(InvoiceDate), '%Y - %b') AS month_name,
    ROUND(SUM(Quantity * UnitPrice), 2) AS revenue
FROM online_retail_clean
WHERE Quantity > 0
GROUP BY YEAR(InvoiceDate), MONTH(InvoiceDate)
ORDER BY YEAR(InvoiceDate), MONTH(InvoiceDate);

SELECT 
  CustomerID,
  SUM(Quantity * UnitPrice) AS total_spent
FROM online_retail_clean
WHERE Quantity > 0 and CustomerID > 0
GROUP BY CustomerID
ORDER BY total_spent DESC
LIMIT 10;

SELECT 
  COUNT(DISTINCT CustomerID) AS total_customers,
  COUNT(DISTINCT CASE WHEN invoice_count > 1 THEN CustomerID END) AS repeat_customers
FROM (
  SELECT CustomerID, COUNT(DISTINCT InvoiceNo) AS invoice_count
  FROM online_retail_clean
  GROUP BY CustomerID
) t;

SELECT 
  (COUNT(CASE WHEN Quantity < 0 THEN 1 END) * 100.0 / COUNT(*)) AS return_percentage
FROM online_retail_clean;


