-- Q32 | Longest incident-free interval
-- Between consecutive recorded incidents, how many complete calendar days passed without a recorded incident for each airline? Exclude both event dates and retain the earliest interval if tied.
WITH pairs AS (
    SELECT Airline_Id, Incident_Id, Incident_Date AS Start_Date,
           LEAD(Incident_Date) OVER (
               PARTITION BY Airline_Id ORDER BY Incident_Date, Incident_Id
           ) AS End_Date
    FROM Airline_Incident WHERE Incident_Date IS NOT NULL
), gaps AS (
    SELECT p.*, GREATEST(End_Date - Start_Date - 1, 0) AS Clear_Days
    FROM pairs p WHERE End_Date IS NOT NULL
), ranked AS (
    SELECT g.*, ROW_NUMBER() OVER (
        PARTITION BY Airline_Id ORDER BY Clear_Days DESC, Start_Date, Incident_Id
    ) AS Seq
    FROM gaps g
)
SELECT a.Airline_Name, r.Start_Date, r.End_Date, r.Clear_Days
FROM ranked r JOIN Airline a ON a.Airline_Id = r.Airline_Id
WHERE r.Seq = 1
ORDER BY r.Clear_Days DESC, a.Airline_Id;
