-- Q14 | Airline Flight Incidents
BREAK ON Airline_Name SKIP 1
SELECT Airline_Name, Incident_Date, Incident_Id, Aircraft_Model As Aircraft_Model,
    Severity_Level As Severity, P_Aircraft, P_Severity,
    CASE WHEN P_Id IS NULL THEN 'First Record'
         WHEN DECODE(Aircraft_Model, P_Aircraft, 1, 0) = 1
         THEN 'Unchanged' ELSE 'Changed' END AS A_Change,
    CASE WHEN P_Id IS NULL THEN 'First Record'
         WHEN DECODE(Severity_Level, P_Severity, 1, 0) = 1
         THEN 'Unchanged' ELSE 'Changed' END AS Svrty_Chng
FROM ( SELECT a.Airline_Name, i.Incident_Date, i.Incident_Id,
        i.Aircraft_Model, i.Severity_Level,
        LAG(i.Incident_Id) OVER (PARTITION BY i.Airline_Id
            ORDER BY i.Incident_Date, i.Incident_Id) AS P_Id,
        LAG(i.Aircraft_Model) OVER (PARTITION BY i.Airline_Id
            ORDER BY i.Incident_Date, i.Incident_Id) AS P_Aircraft,
        LAG(i.Severity_Level) OVER (PARTITION BY i.Airline_Id
            ORDER BY i.Incident_Date, i.Incident_Id) AS P_Severity
    FROM Airline a, Airline_Incident i 
    WHERE a.Airline_Id = i.Airline_Id
    AND i.Airline_Id IN (30, 40, 60, 110, 120, 130))
ORDER BY Airline_Name, Incident_Date, Incident_Id;
CLEAR BREAKS
