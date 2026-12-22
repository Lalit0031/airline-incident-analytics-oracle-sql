-- Q26 | Airline Flight Incidents
BREAK ON Audit_Status SKIP 1
SELECT Safety_Audit_Status AS Audit_Status, Airline_Name, Fleet_Size, Num_Passengers_Yr,
    ROUND(REGR_INTERCEPT(Num_Passengers_Yr, Fleet_Size) 
		OVER (PARTITION BY Safety_Audit_Status), 2) AS Regr_Intercept,
    ROUND(REGR_SLOPE(Num_Passengers_Yr, Fleet_Size) 
		OVER (PARTITION BY Safety_Audit_Status), 2) AS Regr_Slope,
    ROUND(REGR_R2(Num_Passengers_Yr, Fleet_Size) 
		OVER (PARTITION BY Safety_Audit_Status), 4) AS Regr_R2
FROM Airline
WHERE Financial_Stability IN ('Stable','Moderate')
ORDER BY Safety_Audit_Status, Airline_Name;
CLEAR BREAKS
