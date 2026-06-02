-- Total Units Produced
SELECT SUM(UnitsProduced) AS Total_Units
FROM ProductionData;

---

-- Total Production Cost
SELECT SUM(TotalCost) AS Total_Cost
FROM ProductionData;

---

-- Average Production Cost Per Unit
SELECT AVG([Production Cost per Unit]) AS Avg_Cost_Per_Unit
FROM ProductionData;

---

-- Region Wise Production
SELECT Region,
SUM(UnitsProduced) AS Total_Units
FROM ProductionData
GROUP BY Region
ORDER BY Total_Units DESC;

---

-- Product Type Analysis
SELECT ProductType,
SUM(UnitsProduced) AS Units_Produced,
SUM(TotalCost) AS Total_Cost
FROM ProductionData
GROUP BY ProductType
ORDER BY Total_Cost DESC;

---

-- Manager Performance Analysis
SELECT Manager,
SUM(UnitsProduced) AS Units_Handled,
SUM(TotalCost) AS Cost_Handled
FROM ProductionData
GROUP BY Manager
ORDER BY Units_Handled DESC;

---

-- Monthly Production Trend
SELECT YEAR(ProductionDate) AS Year,
MONTH(ProductionDate) AS Month,
SUM(UnitsProduced) AS Total_Units
FROM ProductionData
GROUP BY YEAR(ProductionDate),
MONTH(ProductionDate)
ORDER BY Year, Month;

---

-- Highest Production Cost Product
SELECT TOP 5 ProductType,
SUM(TotalCost) AS Highest_Cost
FROM ProductionData
GROUP BY ProductType
ORDER BY Highest_Cost DESC;

---

-- Gender Wise Production
SELECT Gender,
SUM(UnitsProduced) AS Units_Produced
FROM ProductionData
GROUP BY Gender;

---

-- Age Group Analysis
SELECT [Age Groups],
SUM(UnitsProduced) AS Units_Produced,
AVG([Production Cost per Unit]) AS Avg_Cost
FROM ProductionData
GROUP BY [Age Groups];

---

-- Rank Managers by Units Produced
SELECT Manager,
SUM(UnitsProduced) AS Total_Units,
RANK() OVER(ORDER BY SUM(UnitsProduced) DESC) AS Manager_Rank
FROM ProductionData
GROUP BY Manager;

---

-- Dense Rank Product Types
SELECT ProductType,
SUM(TotalCost) AS Total_Cost,
DENSE_RANK() OVER(ORDER BY SUM(TotalCost) DESC) AS Cost_Rank
FROM ProductionData
GROUP BY ProductType;

---

-- Top Performing Region using CTE
WITH RegionPerformance AS (
SELECT Region,
SUM(UnitsProduced) AS Total_Units
FROM ProductionData
GROUP BY Region
)
SELECT *
FROM RegionPerformance
ORDER BY Total_Units DESC;

---

-- Production Efficiency
SELECT ProductType,
SUM(UnitsProduced) / SUM(TotalCost) AS Efficiency
FROM ProductionData
GROUP BY ProductType
ORDER BY Efficiency DESC;
