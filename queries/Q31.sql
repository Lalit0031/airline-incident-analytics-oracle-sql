-- Q31 | Consecutive years with incidents
-- Which airlines recorded incidents in at least three consecutive calendar years? Show each qualifying run once, with its start year, end year and duration.
WITH observed AS (
    SELECT DISTINCT Airline_Id, EXTRACT(YEAR FROM Incident_Date) AS Yr
    FROM Airline_Incident WHERE Incident_Date IS NOT NULL
), islands AS (
    SELECT Airline_Id, Yr,
           Yr - ROW_NUMBER() OVER (PARTITION BY Airline_Id ORDER BY Yr) AS Run_Id
    FROM observed
)
SELECT a.Airline_Name, MIN(i.Yr) AS Start_Year, MAX(i.Yr) AS End_Year,
       COUNT(*) AS Years_In_Run
FROM islands i JOIN Airline a ON a.Airline_Id = i.Airline_Id
GROUP BY a.Airline_Id, a.Airline_Name, i.Run_Id
HAVING COUNT(*) >= 3
ORDER BY a.Airline_Id, Start_Year;
