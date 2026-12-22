-- Q18 | Airline Flight Incidents
BREAK ON Jet_Mfg SKIP 1
SELECT Main_Jet_Manufacturer As Jet_Mfg, Airline_Name, 
	Fleet_Average_Age As Avg_Age,
    MEDIAN(TO_NUMBER(Fleet_Average_Age)) 
		OVER (PARTITION BY Main_Jet_Manufacturer) AS Median_Age,
    ROUND(STDDEV(TO_NUMBER(Fleet_Average_Age)) 
		OVER (PARTITION BY Main_Jet_Manufacturer), 2) AS Age_SD
FROM Airline
WHERE Safety_Training_Level IN ('Standard','Excellent')
ORDER BY Main_Jet_Manufacturer, Fleet_Average_Age, Airline_Name;
CLEAR BREAKS
