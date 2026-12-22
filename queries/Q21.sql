-- Q21 | Airline Flight Incidents
BREAK ON Incident_Category SKIP 1
SELECT i.Incident_Category, a.Airline_Name, i.Incident_Id, i.Fine_Amount,
    ROUND(PERCENTILE_CONT(0.25) WITHIN GROUP (ORDER BY i.Fine_Amount) 
		OVER (PARTITION BY i.Incident_Category), 2) AS Fine_Q1,
    ROUND(PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY i.Fine_Amount) 
		OVER (PARTITION BY i.Incident_Category), 2) AS Fine_Q3,
    PERCENTILE_DISC(0.5) WITHIN GROUP (ORDER BY i.Fine_Amount) 
		OVER (PARTITION BY i.Incident_Category) AS Fine_Median
FROM Airline a, Airline_Incident i
WHERE a.Airline_Id = i.Airline_Id
AND i.Severity_Level = 'Moderate'
ORDER BY i.Incident_Category, i.Fine_Amount, i.Incident_Id;
CLEAR BREAKS
