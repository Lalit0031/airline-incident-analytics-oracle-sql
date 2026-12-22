-- Q24 | Airline Flight Incidents
BREAK ON Fin_Sblty SKIP 1
SELECT a.Financial_Stability AS Fin_Sblty, a.Airline_Name, a.Fleet_Size, a.Num_Passengers_Yr, 
	a.Analytic_Psgr, g.Grouped_Psgr, a.Analytic_Count, g.Grouped_Count,
    a.Analytic_Psgr - g.Grouped_Psgr AS Psgr_Difference,
    a.Analytic_Count - g.Grouped_Count AS Count_Difference,
    CASE WHEN a.Analytic_Psgr = g.Grouped_Psgr
         AND a.Analytic_Count = g.Grouped_Count
         THEN 'Match' ELSE 'Mismatch' END AS Check_Status
FROM ( SELECT Financial_Stability, Airline_Name, Fleet_Size, Num_Passengers_Yr,
        SUM(Num_Passengers_Yr) OVER (PARTITION BY Financial_Stability) AS Analytic_Psgr,
        COUNT(*) OVER (PARTITION BY Financial_Stability) AS Analytic_Count
    FROM Airline WHERE Business_Model IN ('Long-Haul','Regional')) a, 
	(SELECT Financial_Stability, SUM(Num_Passengers_Yr) AS Grouped_Psgr,
        COUNT(*) AS Grouped_Count
    FROM Airline WHERE Business_Model IN ('Long-Haul','Regional')
    GROUP BY Financial_Stability) g 
WHERE a.Financial_Stability = g.Financial_Stability
ORDER BY a.Financial_Stability, a.Airline_Name;
CLEAR BREAKS
