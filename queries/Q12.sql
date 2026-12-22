-- Q12 | Airline Flight Incidents
BREAK ON Incident_Source SKIP 1
SELECT i.Incident_Source, a.Airline_Name, i.Incident_Id As Inci_Id, i.Incident_Date As Inci_Date, 
	i.Incident_Description As Inci_Decrip, i.Incident_Phase As Inci_Phase,
    COUNT(*) OVER (PARTITION BY i.Incident_Source) AS Extr_Count,
    MAX(i.Incident_Date) OVER (PARTITION BY i.Incident_Source) AS Latest_Date
FROM Airline a, Airline_Incident i 
WHERE a.Airline_Id = i.Airline_Id
AND i.Incident_Date >= '01-JAN-24'
ORDER BY i.Incident_Source, i.Incident_Date, i.Incident_Id;
CLEAR BREAKS
