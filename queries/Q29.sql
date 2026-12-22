-- Q29 | Three highest incident costs per airline
-- Which incidents fall within the three highest distinct estimated cost levels for each airline? Include all ties and display the incident ID and rank.
WITH ranked AS (
    SELECT Airline_Id, Incident_Id, Estimated_Airline_Cost AS Cost,
           DENSE_RANK() OVER (
               PARTITION BY Airline_Id ORDER BY Estimated_Airline_Cost DESC
           ) AS Cost_Rank
    FROM Airline_Incident
    WHERE Estimated_Airline_Cost IS NOT NULL
)
SELECT a.Airline_Name, r.Incident_Id, r.Cost, r.Cost_Rank
FROM ranked r INNER JOIN Airline a ON a.Airline_Id = r.Airline_Id
WHERE r.Cost_Rank <= 3
ORDER BY a.Airline_Id, r.Cost_Rank, r.Incident_Id;
