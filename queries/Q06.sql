-- Q06 | Airline Flight Incidents
BREAK ON Airline_Name SKIP 1
SELECT a.Airline_Name, i.Incident_Date, i.Incident_Id, i.Estimated_Airline_Cost,
	SUM(i.Estimated_Airline_Cost) OVER
	   (PARTITION BY i.Airline_Id
		ORDER BY i.Incident_Date
		RANGE BETWEEN 180 PRECEDING AND 180 FOLLOWING) AS Ttl_Cost_Btwn_180D,
	ROUND(AVG(i.Estimated_Airline_Cost) OVER
	   (PARTITION BY i.Airline_Id
		ORDER BY i.Incident_Date
		RANGE BETWEEN 180 PRECEDING AND 180 FOLLOWING), 2) AS Avg_Cost_Btwn_180D
FROM Airline_Incident i, Airline a
WHERE a.Airline_Id = i.Airline_Id
AND a.Airline_Name IN ('Aer Lingus', 'Aurigny', 'Ryanair', 'Titan Airways')
ORDER BY a.Airline_Name, i.Incident_Date, i.Incident_Id;
CLEAR BREAKS
