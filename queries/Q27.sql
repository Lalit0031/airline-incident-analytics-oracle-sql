-- Q27 | Airlines without incident records
-- Which airlines have no matching incident in the supplied history? Return their IDs and names in ID order.
SELECT a.Airline_Id, a.Airline_Name
FROM Airline a
LEFT JOIN Airline_Incident i ON i.Airline_Id = a.Airline_Id
WHERE i.Incident_Id IS NULL
ORDER BY a.Airline_Id;
