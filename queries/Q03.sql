-- Q03 | Airline Flight Incidents
BREAK ON Incident_Category SKIP 1
SELECT i.Incident_Category, a.Airline_Name, i.Incident_Date, i.Incident_Id, i.Injury_Count, i.Fatality_Count,
	ROUND(AVG(i.Injury_Count) OVER
	   (PARTITION BY i.Incident_Category
		ORDER BY i.Incident_Date, i.Incident_Id
		ROWS BETWEEN 2 PRECEDING AND 1 FOLLOWING), 2) AS Avg_Inj_2P_1F,
	SUM(i.Fatality_Count) OVER
	   (PARTITION BY i.Incident_Category
		ORDER BY i.Incident_Date, i.Incident_Id
		ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS Ttl_Flty_cnt
FROM Airline_Incident i, Airline a
WHERE a.Airline_Id = i.Airline_Id
AND a.Headquarters_City IN ('Dublin', 'Cork', 'Donegal')
ORDER BY i.Incident_Category, i.Incident_Date, i.Incident_Id;
CLEAR BREAKS
