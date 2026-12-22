# Analytic SQL Function Questions

[Project overview](README.md) · [SQL skills matrix](README.md#sql-skills-matrix)

## Q01

Question 1. For incidents recorded by Aer Lingus, airBaltic, Eirjet and Ryanair, list the airline name, incident date, incident ID, injury count and estimated airline cost. In addition, show: (i) the highest estimated airline cost among the incident under review and 3 incidents immediately before it for the same airline, and (ii) the average injury count from the earliest incident in that airline’s sequence up to and including the incident under review. Process incidents in ascending order of incident date and incident ID. Sort the results by airline name, incident date and incident ID.

[SQL](queries/Q01.sql) · [Result and explanation](results/Q01.pdf)

## Q02

Question 2. For airlines classified under the Long-Haul or Short-Haul business models, list the business model, airline name, founding year, fleet size and annual passenger volume. In addition, show: (i) the cumulative annual passenger volume for the same business model, starting with the earliest-founded airline and including the airline under review, and (ii) the average fleet size across all airlines in that business model. Process airlines in ascending order of founding year and airline ID. Sort the results by business model, founding year and airline ID.

[SQL](queries/Q02.sql) · [Result and explanation](results/Q02.pdf)

## Q03

Question 3. For incidents recorded for Airlines headquartered at Dublin, Cork and Donegal, list the incident category, airline name, incident date, incident ID, injury count and fatality count. In addition, show: (i) the average injury count across the 2 incidents immediately before the incident under review, the current incident and the next incident in the same incident category, and (ii) the total fatality count across those same incidents. Process incidents within each category in ascending order of incident date and incident ID. At the beginning or end of a category sequence, use only the records available. Sort by incident category, incident date and incident ID.

[SQL](queries/Q03.sql) · [Result and explanation](results/Q03.pdf)

## Q04

Question 4. For airlines whose operating status is Active or Suspended, list the operating status, airline name and safety score. In addition, show: (i) the position of each airline when safety scores are ranked within the same operating status, with the highest score receiving the first position, and (ii) the average safety score across all airlines with the same operating status. Airlines with the same safety score should receive the same rank. Sort the results by operating status, safety score from highest to lowest, and airline name.

[SQL](queries/Q04.sql) · [Result and explanation](results/Q04.pdf)

## Q05

Question 5. For incidents recorded by Aer Lingus, Aer Lingus Cargo, airBaltic, Aurigny and British Airways, list the airline name, incident date, incident ID, estimated airline cost and fine amount. In addition, show: (i) the total estimated airline cost accumulated from the earliest incident through the incident under review for the same airline, and (ii) the average fine amount across that airline through the incident under review and all future incidents, and (iii) the fine amount recorded for the immediately following incident in the same airline’s sequence. Process incidents in ascending order of incident date and incident ID. Sort the results by airline name, incident date and incident ID.

[SQL](queries/Q05.sql) · [Result and explanation](results/Q05.pdf)

## Q06

Question 6. For incidents recorded by Aer Lingus, Aurigny, Ryanair and Titan Airways, list the airline name, incident date, incident ID and estimated airline cost. In addition, show: (i) the total estimated airline cost for incidents recorded by the same airline from 180 calendar days before the current incident date through 180 calendar days after it and (ii) the average estimated airline cost across those same incidents. Sort the results by airline name, incident date and incident ID.

[SQL](queries/Q06.sql) · [Result and explanation](results/Q06.pdf)

## Q07

Question 7. For incidents recorded by Aer Lingus Cargo, British Airways, Eirjet and Polish Airlines, list the incident grade, airline name, estimated airline cost, incident ID and fine amount. In addition, show: (i) the total fine amount for the same incident grade, starting from the first record when the records are arranged by airline name alphabetically and then by estimated airline cost from lowest to highest, (ii) the number of incidents included in that total result, and (iii) the fine amount recorded for the immediately preceding incident in the same incident grade sequence, when records are arranged by airline name and estimated airline cost.
Sort the results by incident grade, airline name, estimated airline cost.

[SQL](queries/Q07.sql) · [Result and explanation](results/Q07.pdf)

## Q08

Question 8. For incidents recorded by Aer Lingus, Aer Lingus Cargo, airBaltic, Aurigny and British Airways, list the airline name, incident date, incident ID and estimated airline cost. In addition, show: (i) the total estimated cost of all later incidents recorded for the same airline, excluding the incident under review by arranging incidents in ascending order of incident date and incident ID and (ii) the number of later incidents remaining in that airline’s chronological record. Sort the results by airline name, incident date and incident ID.

[SQL](queries/Q08.sql) · [Result and explanation](results/Q08.pdf)

## Q09

Question 9. For airlines whose primary focus is Passenger, list aircraft type, airline name, safety training level and annual passenger volume. In addition, show (i) the number of selected airlines with the same aircraft type, (ii) the total annual passenger volume of those airlines with the same aircraft type, (iii) a comma separated list of airline ID of those airlines in accending order. Sort the results by aircraft type and airline name.

[SQL](queries/Q09.sql) · [Result and explanation](results/Q09.pdf)

## Q10

Question 10. For incidents with grade in accident or serious incident, list incident grade, airline name, incident ID and estimated airline cost. Show (i) the average cost within the same incident grade, (ii) the sample standard deviation of costs in that grade, and (iii) flag a High Outlier when the cost is strictly greater than the grade mean plus its standard deviation, otherwise Not Flagged. Use unrounded values to decide the flag. Sort by incident grade, estimated cost descending and incident ID.

[SQL](queries/Q10.sql) · [Result and explanation](results/Q10.pdf)

## Q11

Question 11. For incidents during Taxi, Cruise or Landing, summarise total fine amount by incident phase and calendar year. Show (i) the previous recorded year for that phase, (ii) the total fine amount in that previous recorded year and phase total untill that year, and (iii) the percentage change from the previous recorded total, but only when the previous recorded year is exactly one calendar year earlier and its total is nonzero, otherwise 0. Also identify the number of calendar years between the two recorded years and the total fines over all observed years for that phase. Sort by incident phase and year ascending.

[SQL](queries/Q11.sql) · [Result and explanation](results/Q11.pdf)

## Q12

Question 12. Assume an incremental extract has a lower bound watermark of 1 January 2024 (inclusive). Select incidents dated on or after that date. List incident source, airline name, incident ID, incident date, description and phase. Show the number of selected incidents reported by each source and the latest selected incident date for that source as a next event date. Sort by incident source, incident date and incident ID.

[SQL](queries/Q12.sql) · [Result and explanation](results/Q12.pdf)

## Q13

Question 13. For Environmental and Security incidents, list incident category, airline name, incident ID and fine amount. Within each category order fines from highest to lowest, using incident ID ascending. Show each fine’s percentage of the category total, cumulative percentage through the current incident and flag the leading incidents needed to reach at least 80% of total fines, including the incident that first reaches or crosses 80%. Use unrounded values for the flag, when the category total is zero, return a NULL percentage and Not Applicable. Sort by category, fine descending and incident ID.

[SQL](queries/Q13.sql) · [Result and explanation](results/Q13.pdf)

## Q14

Question 14. For incidents recorded by Aegean Airlines, Air France, ASL France, Blue Islands, CargoLogicAir and CityJet, list airline name, incident date, incident ID, aircraft model and severity level. Process each airline in ascending incident date and incident ID order. Show the aircraft model and severity level from the immediately preceding incident and flag each attribute as First Record, Changed or Unchanged (the first incident has no preceding value). Treat two NULL attribute values as equal. Sort by airline name, incident date and incident ID.

[SQL](queries/Q14.sql) · [Result and explanation](results/Q14.pdf)

## Q15

Question 15. For every airline that has at least one incident, define its cohort(group) as the calendar year of its earliest recorded incident. Return one row per airline, listing airline name, first recorded incident year, number of recorded incidents, total injury count and total fatality count across its entire available incident history. Also calculate the number of airlines in that cohort, the total number of recorded incidents for the cohort, and the average incident count per airline in the cohort rounded to two decimals. Sort by first recorded incident year and airline name. The groups reflect the supplied observation history, not actual dates of entry into a programme.

[SQL](queries/Q15.sql) · [Result and explanation](results/Q15.pdf)

## Q16

Question 16. For Passenger focused airlines, list safety management system, airline name and fleet size. In addition, show (i) the fleet size bucket from 1 to 4 within each safety management system, ordering fleet size descending and airline ID ascending, (ii) the unique row position in that same ordering. Sort the results by safety management system, fleet size descending and airline ID.

[SQL](queries/Q16.sql) · [Result and explanation](results/Q16.pdf)

## Q17

Question 17. For airlines with Stable or Moderate financial stability, list operating status, airline name and fleet size. In addition, show (i) the relative rank of fleet size within each operating status, smallest first, as a value between zero and one rounded to four decimals, (ii) the proportion of selected airlines in the same status whose fleet size is less than or equal to the current airline’s, rounded to four decimals. Sort the results by operating status, fleet size ascending and airline name.

[SQL](queries/Q17.sql) · [Result and explanation](results/Q17.pdf)

## Q18

Question 18. For airlines with Standard or Excellent safety training, list main jet manufacturer, airline name and average fleet age. In addition, show (i) the median numeric average fleet age for the same manufacturer, (ii) the sample standard deviation of numeric average fleet age within the same manufacturer, rounded to two decimals. Sort the results by manufacturer, numeric fleet age ascending and airline name.

[SQL](queries/Q18.sql) · [Result and explanation](results/Q18.pdf)

## Q19

Question 19. For every airline that has at least one incident, construct a snapshot containing only its latest incident record. Treat incident date descending, then incident ID descending, as the recency order. List airline name, safety audit status, incident date, incident ID, case status and fine amount. Also show (i) the number of incident records in the complete history of that airline and (ii) the fine of the earliest incident based on ascending incident date and ID. Sort by airline name.

[SQL](queries/Q19.sql) · [Result and explanation](results/Q19.pdf)

## Q20

Question 20. For incidents with Open or Under Investigation case status recorded by Aer Lingus, Aer Lingus Cargo, airBaltic, Aurigny, British Airways and Blue Islands, assuming each airline processes its own unresolved incidents on a first in, first out basis using incident date ascending and incident ID ascending as the queue order, list airline name, incident date, incident ID, case status and estimated airline cost. In addition, show (i) the unique FIFO queue position for each unresolved incident within the same airline, with the earliest incident receiving position 1, (ii) the number of unresolved incidents ahead of the current incident in that airline’s queue, excluding the current incident, (iii) the total estimated cost of all unresolved incidents ahead of the current incident in that airline’s queue, excluding the current incident. Sort the results by airline name, incident date and incident ID ascending.

[SQL](queries/Q20.sql) · [Result and explanation](results/Q20.pdf)

## Q21

Question 21. For incidents with Moderate severity, list incident category, airline name, incident ID and fine amount. In addition, show (i) the 25th percentile of fines within the same category, using continuous interpolation, rounded to two decimals, (ii) the continuously interpolated 75th percentile in that category, rounded to two decimals, (iii) the discrete median fine (an actual observed fine amount) within that category. Sort the results by category, fine ascending and incident ID.

[SQL](queries/Q21.sql) · [Result and explanation](results/Q21.pdf)

## Q22

Question 22. For Passenger focused airlines, list business model, airline name, fleet size and annual passenger volume. In addition, show (i) the Pearson correlation of fleet size and annual passenger volume within the same business model, (ii) the least squares regression slope predicting passenger volume from fleet size for the same model, and (iii) and the least squares regression intercept. Sort the results by business model and airline name.

[SQL](queries/Q22.sql) · [Result and explanation](results/Q22.pdf)

## Q23

Question 23. For incidents recorded by Edelweiss Air, Eirjet, Polish Airlines, Ryanair and Titan Airways, list airline name, incident date, incident ID, estimated airline cost and fine amount. In addition, show (i) the smallest fine among incidents tied for the lowest estimated cost for the same airline, (ii) the largest fine among incidents tied for the highest estimated cost for the same airline, (iii) the fine of the second record when incidents of the same airline are ordered by estimated cost ascending and incident ID ascending, returning NULL for an airline with fewer than two records. Sort the results by airline name, incident date and incident ID ascending.

[SQL](queries/Q23.sql) · [Result and explanation](results/Q23.pdf)

## Q24

Question 24. For Long Haul and Regional airlines, list financial stability, airline name, fleet size and annual passenger volume. Within each financial stability group, calculate the total annual passenger volume and number of airline records using analytic functions. Separately calculate the same passenger total and row count using a grouped query on the selected airlines, then show both totals and counts, their differences and a Match or Mismatch flag (Match only when both differences are zero). This is an internal aggregation cross check of a single source, not verification against independent financial records. Sort by financial stability and airline name.

[SQL](queries/Q24.sql) · [Result and explanation](results/Q24.pdf)

## Q25

Question 25. For incidents recorded by Aegean Airlines, Air France, ASL France, Blue Islands, CargoLogicAir and CityJet, list airline name, incident date, incident ID and fine amount. In addition, show (i) the total fines for the same airline within the 365 calendar days before and including the current incident date, (ii) the number of incidents in that same date range, (iii) the difference between the current fine and the previous fine ordered by incident date and ID for the same airline, or NULL for the first incident. Sort the results by airline name, incident date and incident ID ascending.

[SQL](queries/Q25.sql) · [Result and explanation](results/Q25.pdf)

## Q26

Question 26. For airlines with Stable or Moderate financial stability, list safety audit status, airline name, fleet size and annual passenger volume. In addition, show (i) the regression intercept for predicting passenger volume from fleet size within audit status, (ii) the corresponding regression slope, (iii) the coefficient of determination of the fitted regression, rounded to four decimals. Sort the results by audit status and airline name.

[SQL](queries/Q26.sql) · [Result and explanation](results/Q26.pdf)


# Extended SQL and data engineering questions

These read-only exercises use the same schema. The result PDFs include reference tables and interview prompts.

## Q27

Question 27. Which airlines have no matching incident in the supplied history? Return their IDs and names in ID order.

[SQL](queries/Q27.sql) · [Result and explanation](results/Q27.pdf)

## Q28

Question 28. Which airlines have no open cases or cases under investigation? Distinguish airlines that have a history from those with no records.

[SQL](queries/Q28.sql) · [Result and explanation](results/Q28.pdf)

## Q29

Question 29. Which incidents fall within the three highest distinct estimated cost levels for each airline? Include all ties and display the incident ID and rank.

[SQL](queries/Q29.sql) · [Result and explanation](results/Q29.pdf)

## Q30

Question 30. Simulate a second delivery of incidents 1000 and 1100. Identify duplicate IDs and return only the most recent copy of each affected record, including the number of copies. Leave the base data unchanged.

[SQL](queries/Q30.sql) · [Result and explanation](results/Q30.pdf)

## Q31

Question 31. Which airlines recorded incidents in at least three consecutive calendar years? Show each qualifying run once, with its start year, end year and duration.

[SQL](queries/Q31.sql) · [Result and explanation](results/Q31.pdf)

## Q32

Question 32. Between consecutive recorded incidents, how many complete calendar days passed without a recorded incident for each airline? Exclude both event dates and retain the earliest interval if tied.

[SQL](queries/Q32.sql) · [Result and explanation](results/Q32.pdf)

## Q33

Question 33. How much does each airline contribute to total fines? Include airlines with zero recorded fines and rank the output by fine amount.

[SQL](queries/Q33.sql) · [Result and explanation](results/Q33.pdf)

## Q34

Question 34. Which airlines have a higher mean estimated cost per incident than the pooled mean for their business model? Include the airline in its model benchmark and show both means.

[SQL](queries/Q34.sql) · [Result and explanation](results/Q34.pdf)

## Q35

Question 35. For each month with an incident, how many incidents were minor, moderate, major or critical? Return one row per observed month.

[SQL](queries/Q35.sql) · [Result and explanation](results/Q35.pdf)

## Q36

Question 36. What are the estimated costs and fines for each airline with incidents, each business model and the complete dataset? Label each subtotal and the grand total.

[SQL](queries/Q36.sql) · [Result and explanation](results/Q36.pdf)

## Q37

Question 37. Find every maximal sequence of at least three consecutive incidents whose estimated costs strictly increase for one airline. Use incident ID to break date ties. Show the endpoints and costs.

[SQL](queries/Q37.sql) · [Result and explanation](results/Q37.pdf)

## Q38

Question 38. Starting with the first observed month and ending with the last, how many incidents were recorded each month? Include months with zero records.

[SQL](queries/Q38.sql) · [Result and explanation](results/Q38.pdf)

## Q39

Question 39. How many records fail each reporting check for missing airline links, missing dates, invalid costs or fines, and missing case status? Include checks with zero failures.

[SQL](queries/Q39.sql) · [Result and explanation](results/Q39.pdf)

## Q40

Question 40. Compare incident IDs and fines in a simulated delivery with the target. Omit ID 1000, increase the fine for 1100 by 100 and add ID 99999 with a fine of 500. Return differences in both directions.

[SQL](queries/Q40.sql) · [Result and explanation](results/Q40.pdf)
