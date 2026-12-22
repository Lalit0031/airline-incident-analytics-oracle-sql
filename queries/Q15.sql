-- Q15 | Airline Flight Incidents
BREAK ON First_Year SKIP 1
SELECT Airline_Name, First_Year, Incident_Count, Injury_Total, Fatality_Total,
    COUNT(*) OVER (PARTITION BY First_Year) AS Cohort_Airlines,
    SUM(Incident_Count) OVER (PARTITION BY First_Year) AS Cohort_Incidents,
    ROUND(AVG(Incident_Count) OVER (PARTITION BY First_Year), 2)
        AS Avg_Incidents_Per_Airline
FROM (
    SELECT a.Airline_Name, EXTRACT(YEAR FROM MIN(i.Incident_Date)) AS First_Year,
        COUNT(*) AS Incident_Count, SUM(i.Injury_Count) AS Injury_Total,
        SUM(i.Fatality_Count) AS Fatality_Total
    FROM Airline a, Airline_Incident i 
    WHERE a.Airline_Id = i.Airline_Id
    GROUP BY a.Airline_Id, a.Airline_Name
)
ORDER BY First_Year, Airline_Name;
CLEAR BREAKS
