# Airline Flight Incidents | Oracle SQL Analytics

**[Lalit Kumar](https://github.com/Lalit0031)** · Microsoft Excel · Oracle Database · SQL\*Plus

This project follows 41 airlines and 101 incident records from an Excel workbook into an Oracle database. The 40 questions explore how to prioritise unresolved cases, compare financial exposure and analyse fleet performance.

[All 40 questions](questions.md) · [SQL skills matrix](#sql-skills-matrix) · [Query and result index](#query-and-result-index) · [Oracle setup](#oracle-setup)

> The records are constructed for analysis. They do not describe the actual operations, finances or safety of the named airlines.

## Explore the project

Start with [Question 20](questions.md#q20). Each airline processes its unresolved cases in date order. The [SQL query](queries/Q20.sql) counts the cases ahead of each incident and adds up their estimated cost. In the [original output](results/Q20.pdf), Aer Lingus incident 1200 is second in the queue, with 960,000 in estimated cost ahead of it. The dataset does not specify a currency.

| Area | What to explore |
|---|---|
| [Data](data/) | The [Excel workbook](data/master.xlsx) and CSV exports for [airlines](data/airline.csv) and [incidents](data/airline_incident.csv) |
| [Database design](database_design/) | The original entity relationship diagram and a [dictionary of all 39 fields](database_design/data_dictionary.md) |
| [Database setup](database_setup/DDL_Airline_Flight_Incidents_2026.sql) | One script creates both tables, defines their keys, inserts the records and checks row counts |
| [Queries](queries/) | One SQL\*Plus script for each question in the [question file](questions.md) |
| [Results](results/) | Original Oracle outputs for Q01–Q26 and reference tables for Q27–Q40, each with an explanation |

## Key findings

| Finding in this sample | Why it matters |
|---|---|
| [Q27](results/Q27.pdf) and [Q28](results/Q28.pdf) both return 20 airlines. | All airlines with a history have unresolved cases. An airline with only closed cases would separate these two measures. |
| [Q35](results/Q35.pdf) has 69 months with incidents. [Q38](results/Q38.pdf) restores 68 empty months. | Reporting only active months would nearly double the average monthly count. |
| [Q36](results/Q36.pdf) totals 66,000,000 in estimated costs and 6,226,000 in fines. | The totals include each incident once. Keep the two measures separate because their overlap is unknown. |

## From Excel to Oracle

In the master workbook, **Tab_Sequence** supplies values to **1.Parent** and **2.Child**. These sheets combine field values with the punctuation needed for SQL inserts. **All_Ins** collects the insert fragments, while **DDL AFI** records the schema definitions. The setup script loads airlines first so every incident can reference an existing airline.

For example, row 4 of **1.Parent** contains airline 10, Aer Lingus, headquartered in Dublin. Row 4 of **2.Child** links incident 1000 to that airline. The same IDs appear in both CSV exports and the SQL script.

![Airline and Airline Incident relationship](database_design/ERD.png)

Each airline can have zero or more incidents. Only 21 airlines have incidents in this sample. [Question 19](results/Q19.pdf) shows how the latest incident per airline can be displayed alongside its historical count.

## SQL skills matrix

The links open the SQL files that demonstrate each technique.

| Skill | SQL features | Questions |
|---|---|---|
| Relational design and loading | `CREATE TABLE`, `PRIMARY KEY`, `FOREIGN KEY`, `INSERT`, `COMMIT` | [Setup script](database_setup/DDL_Airline_Flight_Incidents_2026.sql) |
| Aggregate functions | `SUM`, `AVG`, `COUNT`, `MIN`, `MAX` | [Q01](queries/Q01.sql), [Q02](queries/Q02.sql), [Q03](queries/Q03.sql), [Q04](queries/Q04.sql), [Q05](queries/Q05.sql), [Q06](queries/Q06.sql), [Q07](queries/Q07.sql), [Q08](queries/Q08.sql), [Q09](queries/Q09.sql), [Q10](queries/Q10.sql), [Q11](queries/Q11.sql), [Q12](queries/Q12.sql), [Q13](queries/Q13.sql), [Q15](queries/Q15.sql), [Q19](queries/Q19.sql), [Q20](queries/Q20.sql), [Q23](queries/Q23.sql), [Q24](queries/Q24.sql), [Q25](queries/Q25.sql) |
| Physical row windows | `ROWS` | [Q01](queries/Q01.sql), [Q02](queries/Q02.sql), [Q03](queries/Q03.sql), [Q05](queries/Q05.sql), [Q08](queries/Q08.sql), [Q11](queries/Q11.sql), [Q13](queries/Q13.sql), [Q19](queries/Q19.sql), [Q20](queries/Q20.sql), [Q23](queries/Q23.sql) |
| Value and date windows | `RANGE` | [Q06](queries/Q06.sql), [Q07](queries/Q07.sql), [Q25](queries/Q25.sql) |
| Ranking and sequencing | `RANK`, `ROW_NUMBER`, `NTILE` | [Q04](queries/Q04.sql), [Q16](queries/Q16.sql), [Q19](queries/Q19.sql), [Q20](queries/Q20.sql) |
| Previous and next records | `LAG`, `LEAD` | [Q05](queries/Q05.sql), [Q07](queries/Q07.sql), [Q11](queries/Q11.sql), [Q14](queries/Q14.sql), [Q25](queries/Q25.sql) |
| Window value selection | `LAST_VALUE`, `NTH_VALUE` | [Q19](queries/Q19.sql), [Q23](queries/Q23.sql) |
| Ties at cost extremes | `KEEP`, `DENSE_RANK`, `FIRST`, `LAST` | [Q23](queries/Q23.sql) |
| Relative distributions | `PERCENT_RANK`, `CUME_DIST` | [Q17](queries/Q17.sql) |
| Percentiles | `PERCENTILE_CONT`, `PERCENTILE_DISC` | [Q21](queries/Q21.sql) |
| Central tendency and spread | `MEDIAN`, `STDDEV` | [Q10](queries/Q10.sql), [Q18](queries/Q18.sql) |
| Linear relationships | `CORR`, `REGR_SLOPE`, `REGR_INTERCEPT`, `REGR_R2` | [Q22](queries/Q22.sql), [Q26](queries/Q26.sql) |
| Ordered lists | `LISTAGG` | [Q09](queries/Q09.sql) |
| Handling missing values and zero denominators | `NVL`, `NULLIF` | [Q08](queries/Q08.sql), [Q11](queries/Q11.sql), [Q13](queries/Q13.sql), [Q20](queries/Q20.sql) |
| Conditional logic | `CASE`, `DECODE` | [Q10](queries/Q10.sql), [Q11](queries/Q11.sql), [Q13](queries/Q13.sql), [Q14](queries/Q14.sql), [Q24](queries/Q24.sql) |
| Calendar years and extract boundaries | `EXTRACT`, `Incident_Date` | [Q11](queries/Q11.sql), [Q12](queries/Q12.sql), [Q15](queries/Q15.sql) |
| Grouped summaries | `GROUP BY` | [Q11](queries/Q11.sql), [Q15](queries/Q15.sql), [Q24](queries/Q24.sql) |
| Numeric conversion | `TO_NUMBER` | [Q18](queries/Q18.sql) |
| Missing records and exclusions | LEFT JOIN, IS NULL, EXISTS, NOT EXISTS | [Q27](queries/Q27.sql), [Q28](queries/Q28.sql) |
| Top-N analysis and duplicate handling | WITH, DENSE_RANK, ROW_NUMBER, UNION ALL | [Q29](queries/Q29.sql), [Q30](queries/Q30.sql) |
| Gaps and islands | DISTINCT, ROW_NUMBER, HAVING, LEAD | [Q31](queries/Q31.sql), [Q32](queries/Q32.sql) |
| Shares and peer comparisons | RATIO_TO_REPORT, COALESCE, correlated subquery | [Q33](queries/Q33.sql), [Q34](queries/Q34.sql) |
| Reporting by category and level | PIVOT, ROLLUP, GROUPING | [Q35](queries/Q35.sql), [Q36](queries/Q36.sql) |
| Increasing event sequences | MATCH_RECOGNIZE, PREV, FIRST, LAST | [Q37](queries/Q37.sql) |
| Complete calendar series | Recursive WITH, ADD_MONTHS, LEFT JOIN | [Q38](queries/Q38.sql) |
| Validation and reconciliation | CASE, SUM, MINUS, UNION ALL | [Q39](queries/Q39.sql), [Q40](queries/Q40.sql) |

## Oracle setup

Start SQL\*Plus in the repository root and connect to a fresh practice schema with permission to create tables and enough storage quota. Run the setup once. It commits the inserts, so use a session without pending work. It stops on SQL errors and leaves existing tables in place.

```sql
@database_setup/DDL_Airline_Flight_Incidents_2026.sql
```

Check for **41 rows in Airline** and **101 rows in Airline_Incident**. Run any question in the same session.

```sql
@queries/Q12.sql
@queries/Q19.sql
@queries/Q20.sql
@queries/Q27.sql
@queries/Q38.sql
@queries/Q40.sql
```

The original dates remain in the supplied format, such as `'24-Apr-18'`. The setup script sets English month names and `DD-MON-RR` for Oracle date conversion. The two-digit year uses Oracle’s rolling century convention. After reconnecting, restore the session settings before running the queries.

```sql
ALTER SESSION SET NLS_DATE_LANGUAGE = 'ENGLISH';
ALTER SESSION SET NLS_DATE_FORMAT = 'DD-MON-RR';
ALTER SESSION SET NLS_NUMERIC_CHARACTERS = '.,';
SET LINESIZE 220
SET PAGESIZE 100
```

The original schema stores fleet age as text. Q18 converts it to a number for statistical calculations and sorts by the stored text. The queries retain SQL\*Plus commands such as `BREAK` and `CLEAR BREAKS` for grouped output.


Q27–Q40 are read-only and use the existing two tables. Q30 and Q40 simulate staging with common table expressions. Q37 uses Oracle row pattern matching. Use an Oracle environment with MATCH_RECOGNIZE support.

## Query and result index

Open a number for the full question, SQL for the script or PDF for the output and explanation. Q01–Q26 preserve the original Oracle results. Q27–Q40 use reference calculations from the supplied data. See [validation](#validation-and-limitations).

| Question | Business use case | SQL concepts | Script | Result |
|---|---|---|---|---|
| [Q01](questions.md#q01) | Rolling cost peaks and injury averages | MAX, ROUND, AVG | [SQL](queries/Q01.sql) | [PDF](results/Q01.pdf) |
| [Q02](questions.md#q02) | Passenger totals by founding year and business model | SUM, ROUND, AVG | [SQL](queries/Q02.sql) | [PDF](results/Q02.pdf) |
| [Q03](questions.md#q03) | Moving injury averages and cumulative fatalities | ROUND, AVG, SUM | [SQL](queries/Q03.sql) | [PDF](results/Q03.pdf) |
| [Q04](questions.md#q04) | Safety rankings by operating status | RANK, ROUND, AVG | [SQL](queries/Q04.sql) | [PDF](results/Q04.pdf) |
| [Q05](questions.md#q05) | Running costs and the next recorded fine | SUM, ROUND, AVG, LEAD | [SQL](queries/Q05.sql) | [PDF](results/Q05.pdf) |
| [Q06](questions.md#q06) | Costs within 180 days of an incident | SUM, ROUND, AVG | [SQL](queries/Q06.sql) | [PDF](results/Q06.pdf) |
| [Q07](questions.md#q07) | Cumulative fines and ties by incident grade | SUM, COUNT, LAG | [SQL](queries/Q07.sql) | [PDF](results/Q07.pdf) |
| [Q08](questions.md#q08) | Costs remaining after each incident | NVL, SUM, COUNT | [SQL](queries/Q08.sql) | [PDF](results/Q08.pdf) |
| [Q09](questions.md#q09) | Passenger totals and airline rosters by aircraft type | COUNT, SUM, LISTAGG | [SQL](queries/Q09.sql) | [PDF](results/Q09.pdf) |
| [Q10](questions.md#q10) | High-cost incidents by grade | ROUND, AVG, STDDEV | [SQL](queries/Q10.sql) | [PDF](results/Q10.pdf) |
| [Q11](questions.md#q11) | Annual changes in fines by flight phase | ROUND, NULLIF, LAG, SUM, EXTRACT | [SQL](queries/Q11.sql) | [PDF](results/Q11.pdf) |
| [Q12](questions.md#q12) | Incident extraction from a fixed date | COUNT, MAX | [SQL](queries/Q12.sql) | [PDF](results/Q12.pdf) |
| [Q13](questions.md#q13) | Fines contributing to the first 80% of the total | ROUND, NULLIF, SUM | [SQL](queries/Q13.sql) | [PDF](results/Q13.pdf) |
| [Q14](questions.md#q14) | Changes in aircraft model and severity | DECODE, LAG | [SQL](queries/Q14.sql) | [PDF](results/Q14.pdf) |
| [Q15](questions.md#q15) | Cohorts by year of first recorded incident | COUNT, SUM, ROUND, AVG, EXTRACT, MIN | [SQL](queries/Q15.sql) | [PDF](results/Q15.pdf) |
| [Q16](questions.md#q16) | Fleet size quartiles by safety system | NTILE, ROW_NUMBER | [SQL](queries/Q16.sql) | [PDF](results/Q16.pdf) |
| [Q17](questions.md#q17) | Relative fleet size by operating status | ROUND, PERCENT_RANK, CUME_DIST | [SQL](queries/Q17.sql) | [PDF](results/Q17.pdf) |
| [Q18](questions.md#q18) | Fleet age by manufacturer | MEDIAN, TO_NUMBER, ROUND, STDDEV | [SQL](queries/Q18.sql) | [PDF](results/Q18.pdf) |
| [Q19](questions.md#q19) | Latest incident with historical totals | ROW_NUMBER, COUNT, LAST_VALUE | [SQL](queries/Q19.sql) | [PDF](results/Q19.pdf) |
| [Q20](questions.md#q20) | FIFO queue for unresolved cases | ROW_NUMBER, COUNT, NVL, SUM | [SQL](queries/Q20.sql) | [PDF](results/Q20.pdf) |
| [Q21](questions.md#q21) | Fine quartiles by incident category | ROUND, PERCENTILE_CONT, PERCENTILE_DISC | [SQL](queries/Q21.sql) | [PDF](results/Q21.pdf) |
| [Q22](questions.md#q22) | Fleet size and passenger correlation | ROUND, CORR, REGR_SLOPE, REGR_INTERCEPT | [SQL](queries/Q22.sql) | [PDF](results/Q22.pdf) |
| [Q23](questions.md#q23) | Fines at the lowest and highest cost levels | MIN, KEEP, MAX, NTH_VALUE | [SQL](queries/Q23.sql) | [PDF](results/Q23.pdf) |
| [Q24](questions.md#q24) | Reconciliation of grouped and window totals | SUM, COUNT | [SQL](queries/Q24.sql) | [PDF](results/Q24.pdf) |
| [Q25](questions.md#q25) | Rolling fines over a 365-day window | SUM, COUNT, LAG | [SQL](queries/Q25.sql) | [PDF](results/Q25.pdf) |
| [Q26](questions.md#q26) | Passenger regression by safety audit status | ROUND, REGR_INTERCEPT, REGR_SLOPE, REGR_R2 | [SQL](queries/Q26.sql) | [PDF](results/Q26.pdf) |
| [Q27](questions.md#q27) | Airlines without incident records | LEFT JOIN, IS NULL | [SQL](queries/Q27.sql) | [PDF](results/Q27.pdf) |
| [Q28](questions.md#q28) | Airlines without unresolved cases | NOT EXISTS, CASE, EXISTS | [SQL](queries/Q28.sql) | [PDF](results/Q28.pdf) |
| [Q29](questions.md#q29) | Three highest incident costs per airline | WITH, DENSE_RANK | [SQL](queries/Q29.sql) | [PDF](results/Q29.pdf) |
| [Q30](questions.md#q30) | Duplicate records in staging | UNION ALL, ROW_NUMBER, COUNT | [SQL](queries/Q30.sql) | [PDF](results/Q30.pdf) |
| [Q31](questions.md#q31) | Consecutive years with incidents | DISTINCT, ROW_NUMBER, HAVING | [SQL](queries/Q31.sql) | [PDF](results/Q31.pdf) |
| [Q32](questions.md#q32) | Longest incident-free interval | LEAD, ROW_NUMBER, GREATEST | [SQL](queries/Q32.sql) | [PDF](results/Q32.pdf) |
| [Q33](questions.md#q33) | Share of total fines | RATIO_TO_REPORT, SUM, COALESCE | [SQL](queries/Q33.sql) | [PDF](results/Q33.pdf) |
| [Q34](questions.md#q34) | Costs above the business model average | Correlated subquery, AVG | [SQL](queries/Q34.sql) | [PDF](results/Q34.pdf) |
| [Q35](questions.md#q35) | Monthly incidents by severity | PIVOT, TRUNC, COUNT | [SQL](queries/Q35.sql) | [PDF](results/Q35.pdf) |
| [Q36](questions.md#q36) | Financial totals and subtotals | ROLLUP, GROUPING, SUM | [SQL](queries/Q36.sql) | [PDF](results/Q36.pdf) |
| [Q37](questions.md#q37) | Rising cost sequences | MATCH_RECOGNIZE, PREV, FIRST, LAST | [SQL](queries/Q37.sql) | [PDF](results/Q37.pdf) |
| [Q38](questions.md#q38) | Complete monthly timeline | Recursive WITH, ADD_MONTHS, LEFT JOIN | [SQL](queries/Q38.sql) | [PDF](results/Q38.pdf) |
| [Q39](questions.md#q39) | Incident data quality checks | CASE, SUM, UNION ALL | [SQL](queries/Q39.sql) | [PDF](results/Q39.pdf) |
| [Q40](questions.md#q40) | Staging and target reconciliation | MINUS, UNION ALL | [SQL](queries/Q40.sql) | [PDF](results/Q40.pdf) |

## Technical decisions and lessons learned

- **Ordering matters.** Q07 uses a RANGE window so equal costs share cumulative totals. Its LAG order leaves ties unresolved. Add incident ID to the LAG ordering for a repeatable previous row while retaining the original RANGE ordering.
- **Missing history changes interpretation.** Q11 returns zero when there is no consecutive prior year. Inspect Year_Gap before interpreting zero as unchanged fines. Q38 demonstrates how to build a complete calendar.
- **A date filter is the first step in an extract.** Q12 uses a fixed inclusive start date. A recurring pipeline would need a stored checkpoint, a policy for late changes and a way to avoid loading the same incident twice.
- **Choose the comparison unit first.** Q29 ranks cost levels, Q31 counts distinct years and Q34 weights incidents equally. Changing the unit changes the answer.

## Validation and limitations

Q01–Q26 use screenshots from the original Oracle runs. The packaged scripts have not been rerun in Oracle. Q27–Q40 show complete reference tables calculated with DuckDB using the supplied CSVs. The reference calculations use equivalent logic for Oracle-specific expressions, including a windowed total for Q33, conditional counts for Q35, ordered cost runs for Q37, a generated calendar for Q38 and EXCEPT for Q40. Dates and numeric formatting may vary by client.

| Check | Expected outcome |
|---|---|
| [Q24](queries/Q24.sql) | No mismatches between grouped and window totals |
| [Q30](queries/Q30.sql) | Two affected IDs, each with two copies |
| [Q35](queries/Q35.sql) and [Q38](queries/Q38.sql) | Both account for 101 incidents |
| [Q39](queries/Q39.sql) | Five checks with zero failures |
| [Q40](queries/Q40.sql) | Four differences across three incident IDs |

## Future improvements

Run the new cases in Oracle and compare the results by key. Test a separate sample with tied timestamps, a closed-only airline and invalid staging rows. Compare execution plans on a larger dataset before drawing performance conclusions.
