-- Q05 | Airline Flight Incidents
BREAK ON Airline_Name SKIP 1
SELECT a.Airline_Name, i.Incident_Date, i.Incident_Id, i.Estimated_Airline_Cost, i.Fine_Amount,
	SUM(i.Estimated_Airline_Cost) OVER
	   (PARTITION BY i.Airline_Id
		ORDER BY i.Incident_Date, i.Incident_Id
		ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS Total_Airline_Cost,
	ROUND(AVG(i.Fine_Amount) OVER
	   (PARTITION BY i.Airline_Id), 2) AS Avg_Fine_Airline,
	LEAD(i.Fine_Amount,1,0) OVER
	   (PARTITION BY i.Airline_Id
		ORDER BY i.Incident_Date, i.Incident_Id) AS Next_Fine_Amount
FROM Airline_Incident i, Airline a
WHERE a.Airline_Id = i.Airline_Id
AND a.Airline_Name IN ('Aer Lingus', 'Aer Lingus Cargo', 'airBaltic', 'Aurigny', 'British Airways')
ORDER BY a.Airline_Name, i.Incident_Date, i.Incident_Id;
CLEAR BREAKS
