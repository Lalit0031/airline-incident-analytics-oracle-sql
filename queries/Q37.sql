-- Q37 | Rising cost sequences
-- Find every maximal sequence of at least three consecutive incidents whose estimated costs strictly increase for one airline. Use incident ID to break date ties. Show the endpoints and costs.
SELECT a.Airline_Name, m.Start_Id, m.End_Id, m.Start_Cost, m.End_Cost, m.Events
FROM Airline_Incident
MATCH_RECOGNIZE (
    PARTITION BY Airline_Id
    ORDER BY Incident_Date, Incident_Id
    MEASURES FIRST(Incident_Id) AS Start_Id, LAST(Incident_Id) AS End_Id,
             FIRST(Estimated_Airline_Cost) AS Start_Cost,
             LAST(Estimated_Airline_Cost) AS End_Cost, COUNT(*) AS Events
    ONE ROW PER MATCH
    AFTER MATCH SKIP PAST LAST ROW
    PATTERN (base rise rise+)
    DEFINE rise AS rise.Estimated_Airline_Cost > PREV(rise.Estimated_Airline_Cost)
) m JOIN Airline a ON a.Airline_Id = m.Airline_Id
ORDER BY a.Airline_Id, m.Start_Id;
