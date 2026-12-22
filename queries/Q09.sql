-- Q09 | Airline Flight Incidents
BREAK ON A_Types SKIP 1
SELECT Aircraft_Types As A_Types, Airline_Name As A_Name, Safety_Training_Level As Sfty_trng_lvl, Num_Passengers_Yr As Num_Pass_Yr,
    COUNT(*) OVER (PARTITION BY Aircraft_Types) AS Aircraft_Airline_Count,
    SUM(Num_Passengers_Yr) OVER (PARTITION BY Aircraft_Types) AS Type_Psgr_Total,
    LISTAGG(Airline_Id, ', ') WITHIN GROUP (ORDER BY Airline_Id) OVER (PARTITION BY Aircraft_Types) AS Roster_By_Airline_ID
FROM Airline
WHERE Primary_Focus = 'Passenger'
ORDER BY Aircraft_Types, Airline_Name;
CLEAR BREAKS
