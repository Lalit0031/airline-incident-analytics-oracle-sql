-- Q10 | Airline Flight Incidents
BREAK ON Incident_Grade SKIP 1
SELECT Incident_Grade, Airline_Name, Incident_Id, Estimated_Airline_Cost, ROUND(Avg_Cost, 0) AS Avg_Cost,
    ROUND(Cost_SD, 0) AS Cost_SD,
    CASE WHEN Estimated_Airline_Cost > Avg_Cost + 1 * Cost_SD
         THEN 'High Outlier' ELSE 'Not Flagged' END AS Outlier_Flag
FROM (SELECT i.Incident_Grade, a.Airline_Name, i.Incident_Id, i.Estimated_Airline_Cost,
        AVG(i.Estimated_Airline_Cost) OVER
            (PARTITION BY i.Incident_Grade) AS Avg_Cost,
        STDDEV(i.Estimated_Airline_Cost) OVER
            (PARTITION BY i.Incident_Grade) AS Cost_SD
    FROM Airline a, Airline_Incident i
    WHERE a.Airline_Id = i.Airline_Id)
WHERE Incident_Grade IN ('Accident', 'Serious Incident')
ORDER BY Incident_Grade, Estimated_Airline_Cost DESC, Incident_Id;
CLEAR BREAKS
