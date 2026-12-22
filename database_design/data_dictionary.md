# Data dictionary

The schema below describes the public build. Currency units are unspecified.

## Airline

| Column name | Datatype | Key | Description | Example |
|---|---|---|---|---|
| Airline_Id | Number(3) | PK | Unique identifier for the airline. | 10 |
| Airline_Name | Varchar2(21) | – | Name of the airline. | Aer Lingus |
| Headquarters_City | Varchar2(10) | – | City where the airline has its headquarters. | Dublin |
| Operating_Status | Varchar2(9) | – | Current operating status of the airline. | Active |
| Founding_Year | Number(4) | – | Year the airline was established. | 1998 |
| Business_Model | Varchar2(10) | – | Operating model, such as regional or long-haul service. | Long-Haul |
| Primary_Focus | Varchar2(9) | – | Main service offered by the airline. | Passenger |
| Service_Regions | Varchar2(19) | – | Geographic areas served by the airline. | Europe |
| Main_Jet_Manufacturer | Varchar2(7) | – | Main aircraft manufacturer in the fleet. | Airbus |
| Aircraft_Types | Varchar2(6) | – | Aircraft type or series used by the airline. | A320 |
| Fleet_Size | Number(3) | – | Number of aircraft in the fleet. | 99 |
| Aircraft_Ownership_Model | Varchar2(6) | – | Whether aircraft are owned, leased or a mix of both. | Mixed |
| Fleet_Average_Age | VARCHAR2(4) | – | Mean aircraft age in years, stored as text. Q18 converts it to a number for the median and standard deviation. | 13.3 |
| Safety_Mgt_System | Varchar2(11) | – | Stage of implementation of the safety management system. | Partial |
| Safety_Training_Level | Varchar2(9) | – | Level of safety training provided. | Standard |
| Major_Incident_Record | Varchar2(9) | – | Rating of the airline’s history of major incidents. | Good |
| Safety_Score | Number(2) | – | Numerical rating of the airline’s safety performance. | 50 |
| Financial_Stability | Varchar2(10) | – | Assessment of the airline’s financial stability. | Stable |
| Safety_Audit_Status | Varchar2(11) | – | Status of the airline’s safety audit. | Current |
| Num_Passengers_Yr | Number(5) | – | Annual passenger count recorded for the airline. | 70000 |

## Airline_Incident

| Column name | Datatype | Key | Description | Example |
|---|---|---|---|---|
| Incident_Id | Number(5) | PK | Unique identifier for the incident. | 1000 |
| Airline_Id | Number(3) | FK | Identifier linking the incident to its airline. | 10 |
| Incident_Date | Date | – | Date on which the incident occurred. | 24-Apr-18 |
| Incident_Phase | Varchar2(10) | – | Stage of the flight when the incident occurred. | Pre-flight |
| Incident_Category | Varchar2(19) | – | Broad type of incident, such as operational or environmental. | Operational |
| Incident_Grade | Varchar2(16) | – | Formal classification of the event. | Occurrence |
| Severity_Level | Varchar2(8) | – | Rating of the seriousness of the incident. | Minor |
| Incident_Source | Varchar2(26) | – | Source of the incident report. | Investigation Notification |
| Incident_Description | Varchar2(21) | – | Brief description of what happened. | Engine Vibration |
| Aircraft_Model | Varchar2(24) | – | Model of the aircraft involved. | Airbus A321 |
| Disruption_Level | Varchar2(6) | – | Extent of disruption to operations. | Low |
| Injury_Count | Number(2) | – | Number of people injured in the incident. | 0 |
| Fatality_Count | Number(1) | – | Number of deaths recorded for the incident. | 1 |
| Responsible_Party | Varchar2(21) | – | Party named in the responsibility assessment. | Ground Handler |
| Responsibility_Status | Varchar2(19) | – | Whether responsibility has been established. | Not Determined |
| Estimated_Airline_Cost | Number(7) | – | Estimated cost of the incident to the airline. | 960000 |
| Fine_Amount | Number(5) | – | Amount of the fine recorded for the incident. | 33000 |
| Regulatory_Action | Varchar2(10) | – | Action taken by the regulator. | Fine |
| Case_Status | Varchar2(19) | – | Current status of the incident case. | Open |
