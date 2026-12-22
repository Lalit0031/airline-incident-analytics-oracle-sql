-- Q34 | Costs above the business model average
-- Which airlines have a higher mean estimated cost per incident than the pooled mean for their business model? Include the airline in its model benchmark and show both means.
WITH means AS (
    SELECT a.Airline_Id, a.Airline_Name, a.Business_Model,
           AVG(i.Estimated_Airline_Cost) AS Airline_Mean
    FROM Airline a JOIN Airline_Incident i ON i.Airline_Id = a.Airline_Id
    GROUP BY a.Airline_Id, a.Airline_Name, a.Business_Model
), benchmarks AS (
    SELECT m.*,
           (SELECT AVG(j.Estimated_Airline_Cost)
            FROM Airline b JOIN Airline_Incident j ON j.Airline_Id = b.Airline_Id
            WHERE b.Business_Model = m.Business_Model) AS Model_Mean
    FROM means m
)
SELECT Business_Model, Airline_Name, ROUND(Airline_Mean, 2) AS Airline_Avg,
       ROUND(Model_Mean, 2) AS Model_Avg
FROM benchmarks
WHERE Airline_Mean > Model_Mean
ORDER BY Business_Model, Airline_Id;
