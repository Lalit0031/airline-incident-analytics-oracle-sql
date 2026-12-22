-- Q04 | Airline Flight Incidents
BREAK ON Operating_Status SKIP 1
SELECT a.Operating_Status, a.Airline_Name, a.Safety_Score,
	RANK() OVER
	   (PARTITION BY a.Operating_Status
		ORDER BY a.Safety_Score DESC) AS Sfty_Scr_Rnk,
	ROUND(AVG(a.Safety_Score) OVER
	   (PARTITION BY a.Operating_Status), 2) AS Avg_Sfty_Scr
FROM Airline a
WHERE a.Operating_Status IN ('Active', 'Suspended')
ORDER BY a.Operating_Status, a.Safety_Score DESC, a.Airline_Name;
CLEAR BREAKS
