-- Q16 | Airline Flight Incidents
BREAK ON Sfty_Sys SKIP 1
SELECT Safety_Mgt_System As Sfty_Sys, Airline_Name, Fleet_Size,
    NTILE(4) OVER (PARTITION BY Safety_Mgt_System
        ORDER BY Fleet_Size DESC, Airline_Id) AS Fleet_Qtile,
    ROW_NUMBER() OVER (PARTITION BY Safety_Mgt_System
        ORDER BY Fleet_Size DESC, Airline_Id) AS Fleet_Seq
FROM Airline
WHERE Primary_Focus = 'Passenger'
ORDER BY Safety_Mgt_System, Fleet_Size DESC, Airline_Id;
CLEAR BREAKS
