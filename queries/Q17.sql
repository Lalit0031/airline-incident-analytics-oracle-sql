-- Q17 | Airline Flight Incidents
BREAK ON Operating_Status SKIP 1
SELECT Operating_Status,
    Airline_Name,
    Fleet_Size,
    ROUND(PERCENT_RANK() OVER (PARTITION BY Operating_Status
        ORDER BY Fleet_Size), 4) AS Fleet_Pct_Rnk,
    ROUND(CUME_DIST() OVER (PARTITION BY Operating_Status
        ORDER BY Fleet_Size), 4) AS Fleet_Cum_Dist
FROM Airline
WHERE Financial_Stability IN ('Stable','Moderate')
ORDER BY Operating_Status, Fleet_Size, Airline_Name;
CLEAR BREAKS
