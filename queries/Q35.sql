-- Q35 | Monthly incidents by severity
-- For each month with an incident, how many incidents were minor, moderate, major or critical? Return one row per observed month.
SELECT TO_CHAR(Month_Start, 'YYYY-MM') AS Report_Month,
       Minor_Cnt, Moderate_Cnt, Major_Cnt, Critical_Cnt
FROM (
    SELECT TRUNC(Incident_Date, 'MM') AS Month_Start, Severity_Level
    FROM Airline_Incident WHERE Incident_Date IS NOT NULL
)
PIVOT (
    COUNT(*) FOR Severity_Level IN (
        'Minor' AS Minor_Cnt, 'Moderate' AS Moderate_Cnt,
        'Major' AS Major_Cnt, 'Critical' AS Critical_Cnt
    )
)
ORDER BY Month_Start;
