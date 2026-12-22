-- Q13 | Airline Flight Incidents
BREAK ON Incident_Category SKIP 1
SELECT Incident_Category, Airline_Name, Incident_Id, Fine_Amount,
    ROUND(100 * Fine_Amount / NULLIF(Total_Fine, 0)) AS Fine_Pct,
    ROUND(100 * Running_Fine / NULLIF(Total_Fine, 0)) AS Cum_Pct,
    CASE WHEN Total_Fine = 0 THEN 'No Fines'
		WHEN Running_Fine - Fine_Amount < 0.8 * Total_Fine THEN 'Top Tier'
		ELSE 'Lower Tier' END Fine_Tier
FROM (SELECT i.Incident_Category, a.Airline_Name, i.Incident_Id,
        i.Fine_Amount,
        SUM(i.Fine_Amount) OVER(PARTITION BY i.Incident_Category) AS Total_Fine,
        SUM(i.Fine_Amount) OVER (PARTITION BY i.Incident_Category
            ORDER BY i.Fine_Amount DESC, i.Incident_Id
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS Running_Fine
    FROM Airline a, Airline_Incident i
    WHERE a.Airline_Id = i.Airline_Id
    AND i.Incident_Category IN ('Environmental','Security'))
ORDER BY Incident_Category, Fine_Amount DESC, Incident_Id;
CLEAR BREAKS
