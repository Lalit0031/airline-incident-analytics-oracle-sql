-- Q02 | Airline Flight Incidents
BREAK ON Business_Model SKIP 1
SELECT a.Business_Model, a.Airline_Name, a.Founding_Year, a.Fleet_Size, a.Num_Passengers_Yr,
    SUM(a.Num_Passengers_Yr) OVER
	   (PARTITION BY a.Business_Model
		ORDER BY a.Founding_Year, a.Airline_Id
		ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS Sum_Psgr_By_Mdl,
	ROUND(AVG(a.Fleet_Size) OVER
	   (PARTITION BY a.Business_Model), 2) AS Avg_Fleet_Sz_By_Mdl
FROM Airline a
WHERE a.Business_Model IN ('Long-Haul', 'Short-Haul')
ORDER BY a.Business_Model, a.Founding_Year, a.Airline_Id;
CLEAR BREAKS
