-- Q39 | Incident data quality checks
-- How many records fail each reporting check for missing airline links, missing dates, invalid costs or fines, and missing case status? Include checks with zero failures.
WITH checks AS (
    SELECT i.*, a.Airline_Id AS Matched_Id
    FROM Airline_Incident i LEFT JOIN Airline a ON i.Airline_Id = a.Airline_Id
)
SELECT 'Missing or unmatched airline' AS Check_Name,
       SUM(CASE WHEN Matched_Id IS NULL THEN 1 ELSE 0 END) AS Failures FROM checks
UNION ALL
SELECT 'Missing date', SUM(CASE WHEN Incident_Date IS NULL THEN 1 ELSE 0 END) FROM checks
UNION ALL
SELECT 'Missing or negative cost',
       SUM(CASE WHEN Estimated_Airline_Cost IS NULL OR Estimated_Airline_Cost < 0
                THEN 1 ELSE 0 END) FROM checks
UNION ALL
SELECT 'Missing or negative fine',
       SUM(CASE WHEN Fine_Amount IS NULL OR Fine_Amount < 0 THEN 1 ELSE 0 END) FROM checks
UNION ALL
SELECT 'Missing status', SUM(CASE WHEN TRIM(Case_Status) IS NULL THEN 1 ELSE 0 END) FROM checks
ORDER BY 1;
