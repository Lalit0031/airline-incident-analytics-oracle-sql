-- Q01 | Airline Flight Incidents
BREAK ON Airline_Name SKIP 1
SELECT a.Airline_Name, i.Incident_Date, i.Incident_Id, i.Injury_Count, i.Estimated_Airline_Cost,
	MAX(i.Estimated_Airline_Cost) OVER
	   (PARTITION BY i.Airline_Id
		ORDER BY i.Incident_Date, i.Incident_Id
		ROWS BETWEEN 3 PRECEDING AND CURRENT ROW) AS Max_Cost_3P_Inci,
	ROUND(AVG(i.Injury_Count) OVER
	   (PARTITION BY i.Airline_Id
		ORDER BY i.Incident_Date, i.Incident_Id
		ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW), 2) AS Avg_Inj_Cnt
FROM Airline_Incident i, Airline a
WHERE a.Airline_Id = i.Airline_Id
AND a.Airline_Name IN ('Aer Lingus', 'airBaltic', 'Eirjet', 'Ryanair')
ORDER BY a.Airline_Name, i.Incident_Date, i.Incident_Id;
CLEAR BREAKS
