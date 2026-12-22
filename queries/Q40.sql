-- Q40 | Staging and target reconciliation
-- Compare incident IDs and fines in a simulated delivery with the target. Omit ID 1000, increase the fine for 1100 by 100 and add ID 99999 with a fine of 500. Return differences in both directions.
WITH staging AS (
    SELECT Incident_Id, CASE WHEN Incident_Id = 1100 THEN Fine_Amount + 100
                             ELSE Fine_Amount END AS Fine_Amount
    FROM Airline_Incident WHERE Incident_Id <> 1000
    UNION ALL
    SELECT 99999, 500 FROM dual
), stage_only AS (
    SELECT Incident_Id, Fine_Amount FROM staging
    MINUS
    SELECT Incident_Id, Fine_Amount FROM Airline_Incident
), target_only AS (
    SELECT Incident_Id, Fine_Amount FROM Airline_Incident
    MINUS
    SELECT Incident_Id, Fine_Amount FROM staging
)
SELECT 'Stage only' AS Difference, Incident_Id, Fine_Amount FROM stage_only
UNION ALL
SELECT 'Target only', Incident_Id, Fine_Amount FROM target_only
ORDER BY 2, 1;
