-- Q19 | Airline Flight Incidents
SELECT Airline_Name, Safety_Audit_Status, Incident_Date, Incident_Id, 
	Case_Status, Fine_Amount, History_Count, Earliest_Fine
FROM (SELECT a.Airline_Name,a.Safety_Audit_Status, i.Incident_Date, 
		i.Incident_Id, i.Case_Status, i.Fine_Amount,
        ROW_NUMBER() OVER (PARTITION BY i.Airline_Id
            ORDER BY i.Incident_Date DESC, i.Incident_Id DESC) AS Recency_Rnk,
        COUNT(*) OVER (PARTITION BY i.Airline_Id) AS History_Count,
        LAST_VALUE(i.Fine_Amount) OVER (PARTITION BY i.Airline_Id
            ORDER BY i.Incident_Date DESC, i.Incident_Id DESC
            ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS Earliest_Fine
    FROM Airline a, Airline_Incident i 
	WHERE a.Airline_Id = i.Airline_Id)
WHERE Recency_Rnk = 1
ORDER BY Airline_Name;
