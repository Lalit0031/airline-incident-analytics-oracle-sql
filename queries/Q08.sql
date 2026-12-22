-- Q08 | Airline Flight Incidents
BREAK ON Airline_Name SKIP 1
SELECT a.Airline_Name, i.Incident_Date, i.Incident_Id, i.Estimated_Airline_Cost,
	NVL(SUM(i.Estimated_Airline_Cost) OVER
	   (PARTITION BY i.Airline_Id
		ORDER BY i.Incident_Date, i.Incident_Id
		ROWS BETWEEN 1 FOLLOWING AND UNBOUNDED FOLLOWING), 0) AS Cost_1F_UF,
	COUNT(*) OVER
	   (PARTITION BY i.Airline_Id
		ORDER BY i.Incident_Date, i.Incident_Id
		ROWS BETWEEN 1 FOLLOWING AND UNBOUNDED FOLLOWING) AS Inci_Cnt_1F_UF
FROM Airline_Incident i, Airline a
WHERE a.Airline_Id = i.Airline_Id
AND a.Airline_Name IN ('Aer Lingus', 'Aer Lingus Cargo', 'airBaltic', 'Aurigny', 'British Airways')
ORDER BY a.Airline_Name, i.Incident_Date, i.Incident_Id;
CLEAR BREAKS
