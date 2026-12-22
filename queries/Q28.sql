-- Q28 | Airlines without unresolved cases
-- Which airlines have no open cases or cases under investigation? Distinguish airlines that have a history from those with no records.
SELECT a.Airline_Id, a.Airline_Name,
       CASE WHEN EXISTS (
           SELECT 1 FROM Airline_Incident h WHERE h.Airline_Id = a.Airline_Id
       ) THEN 'History present' ELSE 'No records' END AS History_Status
FROM Airline a
WHERE NOT EXISTS (
    SELECT 1 FROM Airline_Incident i
    WHERE i.Airline_Id = a.Airline_Id
      AND i.Case_Status IN ('Open', 'Under Investigation')
)
ORDER BY a.Airline_Id;
