-- Q07 | Airline Flight Incidents
BREAK ON Incident_Grade SKIP 1 ON Airline_Name SKIP 1
SELECT i.Incident_Grade, a.Airline_Name, i.Estimated_Airline_Cost, i.Incident_Id, i.Fine_Amount,
	SUM(i.Fine_Amount) OVER (PARTITION BY i.Incident_Grade ORDER BY a.Airline_Name, i.Estimated_Airline_Cost
		RANGE BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS Ttl_Fine,
	COUNT(*) OVER (PARTITION BY i.Incident_Grade ORDER BY a.Airline_Name, i.Estimated_Airline_Cost
		RANGE BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS Inci_Cnt,
	LAG(i.Fine_Amount,1,0) OVER (PARTITION BY i.Incident_Grade ORDER BY a.Airline_Name, i.Estimated_Airline_Cost) AS Inci_Fine_1P
FROM Airline_Incident i, Airline a
WHERE a.Airline_Id = i.Airline_Id
AND a.Airline_Name IN ('Aer Lingus Cargo', 'British Airways', 'Eirjet', 'Polish Airlines')
ORDER BY i.Incident_Grade, a.Airline_Name, i.Estimated_Airline_Cost;
CLEAR BREAKS
