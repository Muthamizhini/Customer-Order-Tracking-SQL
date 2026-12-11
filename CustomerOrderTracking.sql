SELECT
    c.CustomerID,
    c.CustomerName,
    COALESCE(SUM(o.TotalAmount), 0) AS TotalSpending
FROM Customers c
LEFT JOIN Orders o
ON c.CustomerID = o.CustomerID
GROUP BY
    c.CustomerID,
    c.CustomerName;