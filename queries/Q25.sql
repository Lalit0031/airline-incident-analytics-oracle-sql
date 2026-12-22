-- Q25 | Airline Flight Incidents
BREAK ON Airline_Name SKIP 1
SELECT a.Airline_Name, i.Incident_Date, i.Incident_Id, i.Fine_Amount,
    SUM(i.Fine_Amount) OVER (PARTITION BY i.Airline_Id
        ORDER BY i.Incident_Date
        RANGE BETWEEN 365 PRECEDING AND CURRENT ROW) AS Fine_365d_Total,
    COUNT(*) OVER (PARTITION BY i.Airline_Id
        ORDER BY i.Incident_Date
        RANGE BETWEEN 365 PRECEDING AND CURRENT ROW) AS Count_365d,
    i.Fine_Amount - LAG(i.Fine_Amount) OVER (PARTITION BY i.Airline_Id
        ORDER BY i.Incident_Date, i.Incident_Id) AS Fine_Change
FROM Airline a, Airline_Incident i
WHERE a.Airline_Id = i.Airline_Id
AND i.Airline_Id IN (30, 40, 60, 110, 120, 130)
ORDER BY a.Airline_Name, i.Incident_Date, i.Incident_Id;
CLEAR BREAKS
