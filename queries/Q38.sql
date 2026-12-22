-- Q38 | Complete monthly timeline
-- Starting with the first observed month and ending with the last, how many incidents were recorded each month? Include months with zero records.
WITH bounds AS (
    SELECT TRUNC(MIN(Incident_Date), 'MM') AS First_Month,
           TRUNC(MAX(Incident_Date), 'MM') AS Last_Month
    FROM Airline_Incident
), calendar_months (Month_Start, Last_Month) AS (
    SELECT First_Month, Last_Month FROM bounds WHERE First_Month IS NOT NULL
    UNION ALL
    SELECT ADD_MONTHS(Month_Start, 1), Last_Month
    FROM calendar_months WHERE Month_Start < Last_Month
)
SELECT TO_CHAR(c.Month_Start, 'YYYY-MM') AS Report_Month,
       COUNT(i.Incident_Id) AS Incident_Count
FROM calendar_months c LEFT JOIN Airline_Incident i
    ON i.Incident_Date >= c.Month_Start
   AND i.Incident_Date < ADD_MONTHS(c.Month_Start, 1)
GROUP BY c.Month_Start
ORDER BY c.Month_Start;
