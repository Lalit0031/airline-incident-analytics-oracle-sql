-- Q11 | Airline Flight Incidents
BREAK ON Incident_Phase SKIP 1
SELECT Incident_Phase, Report_Year, Annual_Fine, Prior_Year, Prior_Fine, Phase_Fine_Total, Report_Year - Prior_Year AS Year_Gap,
    CASE WHEN Report_Year - Prior_Year = 1 THEN ROUND(100 * (Annual_Fine - Prior_Fine)/ NULLIF(Prior_Fine, 0))
		ELSE 0 END AS YoY_Change_Pct
FROM (SELECT Incident_Phase, Report_Year, Annual_Fine,
        LAG(Report_Year) OVER
            (PARTITION BY Incident_Phase ORDER BY Report_Year) AS Prior_Year,
        LAG(Annual_Fine) OVER
            (PARTITION BY Incident_Phase ORDER BY Report_Year) AS Prior_Fine,
        SUM(Annual_Fine) OVER (PARTITION BY Incident_Phase ORDER BY Report_Year 
			ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS Phase_Fine_Total
    FROM (SELECT Incident_Phase,
            EXTRACT(YEAR FROM Incident_Date) AS Report_Year,
            SUM(Fine_Amount) AS Annual_Fine
        FROM Airline_Incident
        WHERE Incident_Phase IN ('Taxi','Cruise','Landing')
        GROUP BY Incident_Phase, EXTRACT(YEAR FROM Incident_Date)))
ORDER BY Incident_Phase, Report_Year;
CLEAR BREAKS
