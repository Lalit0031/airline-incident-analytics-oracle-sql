-- Q30 | Duplicate records in staging
-- Simulate a second delivery of incidents 1000 and 1100. Identify duplicate IDs and return only the most recent copy of each affected record, including the number of copies. Leave the base data unchanged.
WITH staging AS (
    SELECT i.*, 1 AS Batch_No FROM Airline_Incident i
    UNION ALL
    SELECT i.*, 2 AS Batch_No FROM Airline_Incident i
    WHERE Incident_Id IN (1000, 1100)
), ranked AS (
    SELECT s.*,
           COUNT(*) OVER (PARTITION BY Incident_Id) AS Copies,
           ROW_NUMBER() OVER (
               PARTITION BY Incident_Id ORDER BY Batch_No DESC
           ) AS Keep_Order
    FROM staging s
)
SELECT Incident_Id, Airline_Id, Incident_Date, Batch_No, Copies
FROM ranked
WHERE Keep_Order = 1 AND Copies > 1
ORDER BY Incident_Id;
