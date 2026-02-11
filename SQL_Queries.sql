-- Create the database
CREATE DATABASE PlaneCrashDB1;

-- Use the database
USE PlaneCrashDB1;
select * from [aeroplane crash]


-- List the top 5 crashes with the highest number of fatalities.
SELECT TOP 5 Date, Time, Location, Operator, Route, Type, Fatalities
FROM [aeroplane crash]
ORDER BY Fatalities DESC;

-- Find all crashes where SurvivalRate > 0.5 (more than half survived).
SELECT Date, Time, Location, Operator, Route, Type, SurvivalRate
FROM [aeroplane crash]
WHERE SurvivalRate > 0.5;

-- Show the operators that had more than 5 crashes recorded.
SELECT Operator, COUNT(*) AS CrashCount
FROM [aeroplane crash]
GROUP BY Operator
HAVING COUNT(*) > 5
ORDER BY CrashCount DESC;

-- Calculate the average number of fatalities per operator.
SELECT Operator, AVG(Fatalities) AS AvgFatalities
FROM [aeroplane crash]
GROUP BY Operator
ORDER BY AvgFatalities DESC;

-- Find all crashes where Ground casualties > 50.
SELECT * FROM [aeroplane crash]
WHERE Ground > 50;

-- Get the year with the maximum number of crashes.
SELECT TOP 1 Year(DATE) AS CrashYear, COUNT(*) AS CrashCount
FROM [aeroplane crash]
GROUP BY Year(DATE)
ORDER BY CrashCount DESC;

-- Show the types of aircraft most frequently involved in crashes.
SELECT Type, COUNT(*) AS CrashCount
FROM [aeroplane crash]
GROUP BY Type
ORDER BY CrashCount DESC;

-- List operators where the average fatalities per crash are higher than the overall average across all operators.
SELECT Operator, AVG(Fatalities) AS AvgFatalities
FROM [aeroplane crash]
GROUP BY Operator
HAVING AVG(Fatalities) > (SELECT AVG(Fatalities) FROM [aeroplane crash]);

-- Identify years in which more than 20 crashes occurred and order them by total crashes.
SELECT Year(DATE) CrashYear, COUNT(*) AS CrashCount
FROM [aeroplane crash]
GROUP BY Year(DATE)
HAVING COUNT(*) > 20

---- Identify years in which more than 10 crashes occurred and order them by total crashes.
SELECT Year(DATE) CrashYear, COUNT(*) AS CrashCount
FROM [aeroplane crash]
GROUP BY Year(DATE)
HAVING COUNT(*) > 10

--Crashes by a Specific Location
SELECT COUNT(*) AS Number_Crashes_InBrazil
FROM [aeroplane crash]
WHERE Location LIKE '%Brazil%';

-- Survivors vs. Aboard in the 1970s
SELECT
    SUM(Aboard) AS TotalAboardIn1970s,
    SUM(Survivors) AS TotalSurvivorsIn1970s
FROM
    [aeroplane crash]
WHERE
    YEAR(Date) BETWEEN 1990 AND 2000;

--people died on the ground before the plane took off
SELECT
    SUM(Ground) AS TotalGroundFatalities_PreFlight
FROM
    [aeroplane crash]
WHERE
    Summary LIKE '%during takeoff%' OR
    Summary LIKE '%aborted takeoff%' OR
    Summary LIKE '%taxied%'