

SELECT*
FROM Orders;

SELECT 
	COUNT(*) AS [Numero de Ordenes]
FROM Orders;

SELECT 
	COUNT (shipregion) AS [Numero de Regiones]
FROM Orders;

SELECT MAX(OrderDate) AS [Ultima fecha de Compra]
FROM Orders;

SELECT MAX(UnitPrice) AS [Precio mas alto]
FROM Products;

SELECT MIN(UnitsInStock) AS [Stock Minimo]
FROM Products;

SELECT *, (UnitPrice*Quantity-(1-Discount)) AS [Importe]
FROM [Order Details]


SELECT 
	ROUND (SUM(UnitPrice*Quantity-(1-Discount)),2) AS [Importe]
FROM [Order Details]

SELECT 
	ROUND (AVG(UnitPrice*Quantity-(1-Discount)),2) AS [Promedio de Ventas]
FROM [Order Details]
SELECT*
FROM Orders;

SELECT COUNT (*) AS [Total de Ordenes]
FROM Orders
WHERE ShipCountry = 'Germany'
AND CustomerId ='LEHMS';


SELECT*
FROM Customers;
SELECT
	OrderId,SUM(Quantity) AS [Total de Cantidades]
FROM [Order Details]
GROUP BY OrderID
SELECT
c.CategoryID AS [Categoria],
COUNT(*) AS [Numero de productos]
FROM Products AS p
INNER JOIN Categories AS c
ON p.CategoryID=c.CategoryID
WHERE c.CategoryName IN ('Beverages','Meat/Poultry')
GROUP BY c.CategoryName

SELECT
	CustomerID,COUNT(OrderId) AS[Pedidos Totales]
FROM Orders
GROUP BY CustomerID
SELECT
	EmployeeID AS [Numero de empleado],
	COUNT(OrderId) AS[Pedidos Totales]
FROM Orders
GROUP BY EmployeeID


SELECT
	e.FirstName,
	e.LastName,
	COUNT(OrderId) AS[Pedidos Totales]
FROM Orders AS o
INNER JOIN Employees AS e
ON o.EmployeeID=e.EmployeeID
GROUP BY e.FirstName,
		 e.LastName

SELECT
	CONCAT (e.FirstName,'',e.LastName) AS [FullName],
	COUNT(OrderId) AS[Pedidos Totales]
FROM Orders AS o
INNER JOIN Employees AS e
ON o.EmployeeID=e.EmployeeID
GROUP BY e.FirstName,
		 e.LastName
SELECT
	p.ProductName,
	ROUND(SUM(od.Quantity * od.UnitPrice * (1-Discount)),2) AS [Totales por producto]
FROM [Order Details] AS od
INNER JOIN Products AS p
ON p.ProductID=od.ProductID
GROUP BY p.ProductName
ORDER BY 2 DESC;
SELECT
	 DATEPART (YY,OrderDate) AS [A�o],
	 COUNT(*) AS [Numero de pedidos]
FROM Orders AS o
GROUP BY DATEPART (YY,OrderDate) 

SELECT 
       s.CompanyName AS [Proveedor],
	   COUNT(*) AS [Numero de Productos]
FROM Products AS p
INNER JOIN Suppliers AS s
ON p.SupplierID=s.SupplierID
GROUP BY s.CompanyName
SELECT 
	c.CompanyName AS [Cliente],
	COUNT(*) AS [Numero de pedidos]
FROM Orders AS o
INNER JOIN Customers AS c
ON o.CustomerID=c.CustomerID
GROUP BY c.CompanyName
HAVING COUNT (*) > 10

SELECT
	o.EmployeeId AS [Nombre Empleado],
	CONCAT(e.FirstName,'',e.LastName) AS [FullName],
	ROUND (SUM (od.UnitPrice * od.Quantity * (1-od.Discount)), 2) 
	AS [Total de Pedidos]
FROM [Order Details] AS od
	INNER JOIN Orders AS o
	ON od.OrderId=o.OrderID
	INNER JOIN Employees AS e
	ON e.EmployeeID = o.EmployeeID
	GROUP BY o.EmployeeID,FirstName, e.LastName