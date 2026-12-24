

--Eng ko'p daromad keltirgan top 5 maxsulot--

SELECT TOP 5 
    P.Name AS ProductName,
    SUM(SD.LineTotal) AS TotalRevenue
FROM Sales.SalesOrderDetail SD
JOIN Production.Product P ON SD.ProductID = P.ProductID
GROUP BY P.Name
ORDER BY TotalRevenue DESC;


--Yillar bo'yicha umumiy savdo summasi--

SELECT 
    YEAR(OrderDate) AS OrderYear,
    SUM(TotalDue) AS TotalSales
FROM Sales.SalesOrderHeader
GROUP BY YEAR(OrderDate)
ORDER BY OrderYear;


--Eng ko'p xarid qilgan top 5 mijoz--

SELECT TOP 5 
    C.CustomerID,
    P.FirstName + ' ' + P.LastName AS CustomerName,
    SUM(SH.TotalDue) AS TotalSpent
FROM Sales.Customer C
JOIN Sales.SalesOrderHeader SH ON C.CustomerID = SH.CustomerID
JOIN Person.Person P ON C.PersonID = P.BusinessEntityID
GROUP BY C.CustomerID, P.FirstName, P.LastName
ORDER BY TotalSpent DESC;


--Hududlar bo'yicha savdolar--

SELECT 
    ST.Name AS Territory,
    SUM(SH.TotalDue) AS TotalSales
FROM Sales.SalesOrderHeader SH
JOIN Sales.SalesTerritory ST ON SH.TerritoryID = ST.TerritoryID
GROUP BY ST.Name
ORDER BY TotalSales DESC;


SELECT 
    COUNT(*) AS TotalRows,
    COUNT(ShipDate) AS NonNullShipDate,
    COUNT(*) - COUNT(ShipDate) AS NullShipDate
FROM Sales.SalesOrderHeader;


SELECT 
    COUNT(*) - COUNT(OrderQty) AS NullOrderQty,
    COUNT(*) - COUNT(UnitPrice) AS NullUnitPrice
FROM Sales.SalesOrderDetail;


SELECT 
    COUNT(*) - COUNT(Name) AS NullProductName,
    COUNT(*) - COUNT(StandardCost) AS NullCost
FROM Production.Product;


SELECT 
    COUNT(*) - COUNT(PersonID) AS NullPersonID,
    COUNT(*) - COUNT(StoreID) AS NullStoreID
FROM Sales.Customer;

SELECT 
    COUNT(*) - COUNT(Name) AS NullName,
    COUNT(*) - COUNT(CountryRegionCode) AS NullCountry
FROM Sales.SalesTerritory;


SELECT 
    COUNT(*) - COUNT(MiddleName) AS NullMiddleName,
    COUNT(*) - COUNT(Suffix) AS NullSuffix
FROM Person.Person;

UPDATE Person.Person
SET MiddleName = ''
WHERE MiddleName IS NULL;

UPDATE Person.Person
SET Suffix = ''
WHERE Suffix IS NULL;