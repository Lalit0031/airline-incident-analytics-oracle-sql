-- Q23 | Airline Flight Incidents
BREAK ON Airline_Name SKIP 1
SELECT a.Airline_Name, i.Incident_Date, i.Incident_Id, i.Estimated_Airline_Cost, i.Fine_Amount,
    MIN(i.Fine_Amount) KEEP (DENSE_RANK FIRST
        ORDER BY i.Estimated_Airline_Cost) OVER (PARTITION BY i.Airline_Id) AS Fine_At_Min_Cost,
    MAX(i.Fine_Amount) KEEP (DENSE_RANK LAST
        ORDER BY i.Estimated_Airline_Cost) OVER (PARTITION BY i.Airline_Id) AS Fine_At_Max_Cost,
    NTH_VALUE(i.Fine_Amount, 2) OVER (PARTITION BY i.Airline_Id
        ORDER BY i.Estimated_Airline_Cost, i.Incident_Id
        ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS Fine_At_Second_Cost
FROM Airline a, Airline_Incident i
WHERE a.Airline_Id = i.Airline_Id
AND i.Airline_Id IN (190, 200, 290, 300, 340)
ORDER BY a.Airline_Name, i.Incident_Date, i.Incident_Id;
CLEAR BREAKS
