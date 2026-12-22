-- Q22 | Airline Flight Incidents
BREAK ON Business_Model SKIP 1
SELECT Business_Model, Airline_Name, Fleet_Size, Num_Passengers_Yr,
    ROUND(CORR(Fleet_Size, Num_Passengers_Yr) 
		OVER (PARTITION BY Business_Model), 4) AS Fleet_Pgr_Corr,
    ROUND(REGR_SLOPE(Num_Passengers_Yr, Fleet_Size) 
		OVER (PARTITION BY Business_Model), 2) AS Pgr_Per_Fleet_Slope,
    ROUND(REGR_INTERCEPT(Num_Passengers_Yr, Fleet_Size) 
		OVER (PARTITION BY Business_Model), 2) AS Pgr_Per_Fleet_Intercept
FROM Airline
WHERE Primary_Focus = 'Passenger'
ORDER BY Business_Model, Airline_Name;
CLEAR BREAKS
