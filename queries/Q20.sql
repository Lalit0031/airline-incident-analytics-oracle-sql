-- Q20 | Airline Flight Incidents
BREAK ON Airline_Name SKIP 1
SELECT a.Airline_Name, i.Incident_Date, i.Incident_Id, i.Case_Status, i.Estimated_Airline_Cost,
    ROW_NUMBER() OVER (PARTITION BY i.Airline_Id
        ORDER BY i.Incident_Date, i.Incident_Id) AS FIFO_Position,
    COUNT(*) OVER (PARTITION BY i.Airline_Id
        ORDER BY i.Incident_Date, i.Incident_Id
        ROWS BETWEEN UNBOUNDED PRECEDING AND 1 PRECEDING) AS Incidents_Ahead,
    NVL(SUM(i.Estimated_Airline_Cost) OVER (PARTITION BY i.Airline_Id
        ORDER BY i.Incident_Date, i.Incident_Id
        ROWS BETWEEN UNBOUNDED PRECEDING AND 1 PRECEDING), 0) AS Cost_Ahead
FROM Airline a, Airline_Incident i
WHERE a.Airline_Id = i.Airline_Id
AND i.Airline_Id IN (10, 20, 50, 80, 100, 110) 
AND i.Case_Status IN ('Open', 'Under Investigation')
ORDER BY a.Airline_Name, i.Incident_Date, i.Incident_Id;
CLEAR BREAKS
