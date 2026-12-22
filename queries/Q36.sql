-- Q36 | Financial totals and subtotals
-- What are the estimated costs and fines for each airline with incidents, each business model and the complete dataset? Label each subtotal and the grand total.
SELECT CASE WHEN GROUPING(a.Business_Model) = 1 THEN 'All models'
            ELSE a.Business_Model END AS Model_Name,
       CASE WHEN GROUPING(a.Business_Model) = 1 THEN 'Grand total'
            WHEN GROUPING(a.Airline_Id) = 1 THEN 'Model subtotal'
            ELSE a.Airline_Name END AS Airline_Label,
       SUM(i.Estimated_Airline_Cost) AS Total_Cost,
       SUM(i.Fine_Amount) AS Total_Fines
FROM Airline a JOIN Airline_Incident i ON a.Airline_Id = i.Airline_Id
GROUP BY ROLLUP(a.Business_Model, (a.Airline_Id, a.Airline_Name))
ORDER BY GROUPING(a.Business_Model), a.Business_Model,
         GROUPING(a.Airline_Id), a.Airline_Id;
