# Airline Flight Incidents | Oracle SQL Analytics

**[Lalit Kumar](https://github.com/Lalit0031)** · Microsoft Excel · Oracle Database · SQL\*Plus

This project follows 41 airlines and 101 incident records from an Excel workbook into an Oracle database. The 26 questions explore how to prioritise unresolved cases, compare financial exposure and analyse fleet performance.

[All 26 questions](questions.md) · [SQL skills matrix](#sql-skills-matrix) · [Query and result index](#query-and-result-index) · [Oracle setup](#oracle-setup)

> The records are constructed for analysis. They do not describe the actual operations, finances or safety of the named airlines.

## Explore the project

Start with [Question 20](questions.md#q20). Each airline processes its unresolved cases in date order. The [SQL query](queries/Q20.sql) counts the cases ahead of each incident and adds up their estimated cost. In the [original output](results/Q20.pdf), Aer Lingus incident 1200 is second in the queue, with 960,000 in estimated cost ahead of it. The dataset does not specify a currency.

| Area | What to explore |
|---|---|
| [Data](data/) | The [Excel workbook](data/master.xlsx) and CSV exports for [airlines](data/airline.csv) and [incidents](data/airline_incident.csv) |
| [Database design](database_design/) | The original entity relationship diagram and a [dictionary of all 39 fields](database_design/data_dictionary.md) |
| [Database setup](database_setup/DDL_Airline_Flight_Incidents_2026.sql) | One script creates both tables, defines their keys, inserts the records and checks row counts |
| [Queries](queries/) | One SQL\*Plus script for each question in the [question file](questions.md) |
| [Results](results/) | One PDF per question with the original result screenshot and explanation |

## From Excel to Oracle

In the master workbook, **Tab_Sequence** supplies values to **1.Parent** and **2.Child**. These sheets combine field values with the punctuation needed for SQL inserts. **All_Ins** collects the insert fragments, while **DDL AFI** records the schema definitions. The setup script loads airlines first so every incident can reference an existing airline.

For example, row 4 of **1.Parent** contains airline 10, Aer Lingus, headquartered in Dublin. Row 4 of **2.Child** links incident 1000 to that airline. The same IDs appear in both CSV exports and the SQL script.

![Airline and Airline Incident relationship](database_design/AFI_ERD.png)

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

## Query and result index

Each question number opens its full original wording. The PDFs reproduce the submitted output and explanations, with the terminal prompts removed for privacy. They document the original runs. The repackaged scripts have not been rerun in Oracle.

| Question | Functions and expressions | SQL | Result and explanation |
|---|---|---|---|
| [Q01](questions.md#q01) | MAX, ROUND, AVG | [Query](queries/Q01.sql) | [PDF](results/Q01.pdf) |
| [Q02](questions.md#q02) | SUM, ROUND, AVG | [Query](queries/Q02.sql) | [PDF](results/Q02.pdf) |
| [Q03](questions.md#q03) | ROUND, AVG, SUM | [Query](queries/Q03.sql) | [PDF](results/Q03.pdf) |
| [Q04](questions.md#q04) | RANK, ROUND, AVG | [Query](queries/Q04.sql) | [PDF](results/Q04.pdf) |
| [Q05](questions.md#q05) | SUM, ROUND, AVG, LEAD | [Query](queries/Q05.sql) | [PDF](results/Q05.pdf) |
| [Q06](questions.md#q06) | SUM, ROUND, AVG | [Query](queries/Q06.sql) | [PDF](results/Q06.pdf) |
| [Q07](questions.md#q07) | SUM, COUNT, LAG | [Query](queries/Q07.sql) | [PDF](results/Q07.pdf) |
| [Q08](questions.md#q08) | NVL, SUM, COUNT | [Query](queries/Q08.sql) | [PDF](results/Q08.pdf) |
| [Q09](questions.md#q09) | COUNT, SUM, LISTAGG | [Query](queries/Q09.sql) | [PDF](results/Q09.pdf) |
| [Q10](questions.md#q10) | ROUND, AVG, STDDEV | [Query](queries/Q10.sql) | [PDF](results/Q10.pdf) |
| [Q11](questions.md#q11) | ROUND, NULLIF, LAG, SUM, EXTRACT | [Query](queries/Q11.sql) | [PDF](results/Q11.pdf) |
| [Q12](questions.md#q12) | COUNT, MAX | [Query](queries/Q12.sql) | [PDF](results/Q12.pdf) |
| [Q13](questions.md#q13) | ROUND, NULLIF, SUM | [Query](queries/Q13.sql) | [PDF](results/Q13.pdf) |
| [Q14](questions.md#q14) | DECODE, LAG | [Query](queries/Q14.sql) | [PDF](results/Q14.pdf) |
| [Q15](questions.md#q15) | COUNT, SUM, ROUND, AVG, EXTRACT, MIN | [Query](queries/Q15.sql) | [PDF](results/Q15.pdf) |
| [Q16](questions.md#q16) | NTILE, ROW_NUMBER | [Query](queries/Q16.sql) | [PDF](results/Q16.pdf) |
| [Q17](questions.md#q17) | ROUND, PERCENT_RANK, CUME_DIST | [Query](queries/Q17.sql) | [PDF](results/Q17.pdf) |
| [Q18](questions.md#q18) | MEDIAN, TO_NUMBER, ROUND, STDDEV | [Query](queries/Q18.sql) | [PDF](results/Q18.pdf) |
| [Q19](questions.md#q19) | ROW_NUMBER, COUNT, LAST_VALUE | [Query](queries/Q19.sql) | [PDF](results/Q19.pdf) |
| [Q20](questions.md#q20) | ROW_NUMBER, COUNT, NVL, SUM | [Query](queries/Q20.sql) | [PDF](results/Q20.pdf) |
| [Q21](questions.md#q21) | ROUND, PERCENTILE_CONT, PERCENTILE_DISC | [Query](queries/Q21.sql) | [PDF](results/Q21.pdf) |
| [Q22](questions.md#q22) | ROUND, CORR, REGR_SLOPE, REGR_INTERCEPT | [Query](queries/Q22.sql) | [PDF](results/Q22.pdf) |
| [Q23](questions.md#q23) | MIN, KEEP, MAX, NTH_VALUE | [Query](queries/Q23.sql) | [PDF](results/Q23.pdf) |
| [Q24](questions.md#q24) | SUM, COUNT | [Query](queries/Q24.sql) | [PDF](results/Q24.pdf) |
| [Q25](questions.md#q25) | SUM, COUNT, LAG | [Query](queries/Q25.sql) | [PDF](results/Q25.pdf) |
| [Q26](questions.md#q26) | ROUND, REGR_INTERCEPT, REGR_SLOPE, REGR_R2 | [Query](queries/Q26.sql) | [PDF](results/Q26.pdf) |
