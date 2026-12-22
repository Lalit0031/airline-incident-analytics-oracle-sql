-- Q33 | Share of total fines
-- How much does each airline contribute to total fines? Include airlines with zero recorded fines and rank the output by fine amount.
WITH totals AS (
    SELECT a.Airline_Id, a.Airline_Name, COALESCE(SUM(i.Fine_Amount), 0) AS Fines
    FROM Airline a LEFT JOIN Airline_Incident i ON a.Airline_Id = i.Airline_Id
    GROUP BY a.Airline_Id, a.Airline_Name
)
SELECT Airline_Name, Fines,
       ROUND(100 * RATIO_TO_REPORT(Fines) OVER (), 2) AS Share_Pct
FROM totals
ORDER BY Fines DESC, Airline_Id;
