-- Airline Flight Incidents | Lalit Kumar
-- Run in a fresh Oracle practice schema. Existing tables are never dropped.
WHENEVER SQLERROR EXIT SQL.SQLCODE ROLLBACK
SET PAGESIZE 100
SET LINESIZE 220
SET FEEDBACK ON
SET SQLBLANKLINES ON
ALTER SESSION SET NLS_DATE_LANGUAGE = 'ENGLISH';
ALTER SESSION SET NLS_DATE_FORMAT = 'DD-MON-RR';
ALTER SESSION SET NLS_NUMERIC_CHARACTERS = '.,';

Create Table Airline (
Airline_Id Number(3),
Airline_Name Varchar2(21),
Headquarters_City Varchar2(10),
Operating_Status Varchar2(9),
Founding_Year Number(4),
Business_Model Varchar2(10),
Primary_Focus Varchar2(9),
Service_Regions Varchar2(19),
Main_Jet_Manufacturer Varchar2(7),
Aircraft_Types Varchar2(6),
Fleet_Size Number(3),
Aircraft_Ownership_Model Varchar2(6),
Fleet_Average_Age Varchar2(4),
Safety_Mgt_System Varchar2(11),
Safety_Training_Level Varchar2(9),
Major_Incident_Record Varchar2(9),
Safety_Score Number(2),
Financial_Stability Varchar2(10),
Safety_Audit_Status Varchar2(11),
Num_Passengers_Yr Number(5));



/* create new table */
Create Table Airline_Incident(
Incident_Id Number(5),
Airline_Id Number(3),
Incident_Date Date,
Incident_Phase Varchar2(10),
Incident_Category Varchar2(19),
Incident_Grade Varchar2(16),
Severity_Level Varchar2(8),
Incident_Source Varchar2(26),
Incident_Description Varchar2(21),
Aircraft_Model Varchar2(24),
Disruption_Level Varchar2(6),
Injury_Count Number(2),
Fatality_Count Number(1),
Responsible_Party Varchar2(21),
Responsibility_Status Varchar2(19),
Estimated_Airline_Cost Number(7),
Fine_Amount Number(5),
Regulatory_Action Varchar2(10),
Case_Status Varchar2(19));


/* create Pk and FK */

/* primary keys (PK) */
Alter table Airline Add constraint PK_Airline_Id Primary Key (Airline_Id);
Alter table Airline_Incident Add constraint PK_Incident_Id Primary Key (Incident_Id);

/* Foreign Keys (FK) */
Alter table Airline_Incident  Add constraint FK_Airline_Id Foreign Key (Airline_Id) references Airline(Airline_Id);

/* Insert data into table */

/* Table Name:Airline */

/*Airline_Id,Airline_Name,Headquarters_City,Operating_Status,Founding_Year,Business_Model,Primary_Focus,Service_Regions,Main_Jet_Manufacturer,Aircraft_Types,Fleet_Size,Aircraft_Ownership_Model,Fleet_Average_Age,Safety_Mgt_System,Safety_Training_Level,Major_Incident_Record,Safety_Score,Financial_Stability,Safety_Audit_Status,Num_Passengers_Yr */
Insert Into Airline Values (10,'Aer Lingus','Dublin','Active',1998,'Long-Haul','Passenger','Europe','Airbus','A320',99,'Mixed',13.3,'Partial','Standard','Good',50,'Stable','Current',70000);
Insert Into Airline Values (20,'Aer Lingus Cargo','Dublin','Active',1985,'Long-Haul','Cargo','Europe','Airbus','A330',84,'Leased',21.5,'Planned','Advanced','Good',48,'Weak','Overdue',90000);
Insert Into Airline Values (30,'Aegean Airlines','Athens','Active',2004,'Short-Haul','Passenger','Europe','Airbus','A320',18,'Leased',10.4,'Partial','Advanced','Excellent',62,'Stable','Due',70000);
Insert Into Airline Values (40,'Air France','Paris','Active',2011,'Long-Haul','Passenger','Worldwide','Boeing','B777',51,'Mixed',11.7,'Partial','Advanced','Excellent',73,'Stable','Current',90000);
Insert Into Airline Values (50,'airBaltic','Riga','Suspended',1993,'Short-Haul','Passenger','Europe','Airbus','A220',39,'Mixed',11.6,'Implemented','Advanced','Excellent',78,'Stable','In Progress',60000);
Insert Into Airline Values (60,'ASL France','Paris','Ceased',2008,'Cargo','Cargo','Europe','Boeing','B737',14,'Mixed',4.8,'Planned','Advanced','Good',62,'Stable','In Progress',60000);
Insert Into Airline Values (70,'ASL Ireland','Dublin','Suspended',2015,'Cargo','Cargo','Europe','Boeing','B737',7,'Leased',13.1,'Planned','Standard','Fair',48,'Moderate','Overdue',40000);
Insert Into Airline Values (80,'Aurigny','Guernsey','Ceased',1971,'Regional','Passenger','UK, Channel Islands','ATR','ATR 72',84,'Owned',19.4,'Partial','Advanced','Fair',67,'Stable','Overdue',70000);
Insert Into Airline Values (90,'Austrian Airlines','Vienna','Active',2002,'Long-Haul','Passenger','Europe','Airbus','A320',51,'Leased',16.2,'Partial','Standard','Good',62,'Stable','Due',20000);
Insert Into Airline Values (100,'British Airways','London','Suspended',2006,'Long-Haul','Passenger','Worldwide','Airbus','A320',8,'Owned',15.2,'Partial','Excellent','Excellent',70,'Stable','Current',70000);
Insert Into Airline Values (110,'Blue Islands','Guernsey','Ceased',1989,'Regional','Passenger','UK, Channel Islands','ATR','ATR 72',22,'Owned',3.1,'Partial','Advanced','Fair',67,'Moderate','Due',20000);
Insert Into Airline Values (120,'CargoLogicAir','London','Ceased',1999,'Long-Haul','Cargo','Worldwide','Boeing','B747',46,'Leased',8.5,'Partial','Excellent','Excellent',77,'Stable','Due',70000);
Insert Into Airline Values (130,'CityJet','Dublin','Active',1994,'Regional','Passenger','Europe','CRJ','CRJ900',26,'Owned',20.2,'Planned','Advanced','Fair',36,'Weak','Current',90000);
Insert Into Airline Values (140,'DHL Air UK','Liverpool','Suspended',2012,'Long-Haul','Cargo','Worldwide','Boeing','B777F',7,'Mixed',14.2,'Implemented','Excellent','Good',76,'Strong','Current',60000);
Insert Into Airline Values (150,'DHL Aviation','Shannon','Suspended',2007,'Long-Haul','Cargo','Global Cargo','Airbus','A300',7,'Mixed',8.4,'Implemented','Advanced','Excellent',72,'Stable','Current',30000);
Insert Into Airline Values (160,'Eastern Airways','Humberside','Suspended',1990,'Regional','Passenger','Europe','Embraer','E190',15,'Mixed',10,'Planned','Standard','Poor',22,'Distressed','Overdue',70000);
Insert Into Airline Values (170,'EasyJet','London','Active',1992,'Short-Haul','Passenger','Europe','Airbus','A319',57,'Mixed',15,'Partial','Advanced','Fair',66,'Moderate','In Progress',60000);
Insert Into Airline Values (180,'EasyJet Europe','Dublin','Active',2003,'Short-Haul','Passenger','Europe','Airbus','A319',43,'Leased',18.3,'Partial','Advanced','Good',47,'Moderate','Current',90000);
Insert Into Airline Values (190,'Edelweiss Air','Zurich','Suspended',1997,'Long-Haul','Passenger','Worldwide','Airbus','A320',29,'Mixed',9.9,'Partial','Advanced','Excellent',66,'Stable','Current',30000);
Insert Into Airline Values (200,'Eirjet','Shannon','Suspended',1980,'Charter','Charter','Europe','Airbus','A320',150,'Owned',7.8,'Implemented','Advanced','Excellent',75,'Strong','Current',80000);
Insert Into Airline Values (210,'Emerald Airlines','Dublin','Suspended',2009,'Regional','Passenger','Europe','ATR','ATR 72',8,'Owned',8.8,'Planned','Advanced','Good',59,'Moderate','Current',80000);
Insert Into Airline Values (220,'FedEx Express','Shannon','Active',2001,'Long-Haul','Cargo','Global Cargo','Boeing','B757F',11,'Mixed',14.4,'Implemented','Excellent','Good',79,'Stable','Due',80000);
Insert Into Airline Values (230,'Iberia','Madrid','Ceased',2013,'Long-Haul','Passenger','Europe','Airbus','A320',8,'Leased',9,'Planned','Standard','Good',48,'Moderate','Current',80000);
Insert Into Airline Values (240,'ITA Airways','Rome','Ceased',2010,'Long-Haul','Passenger','Europe','Airbus','A320',7,'Leased',11,'None','Standard','Poor',30,'Weak','Overdue',90000);
Insert Into Airline Values (250,'Jet2','Manchester','Ceased',2000,'Short-Haul','Passenger','Europe','Airbus','A321',12,'Mixed',9.1,'Partial','Excellent','Good',77,'Stable','Current',30000);
Insert Into Airline Values (260,'Loganair','Glasgow','Active',2006,'Regional','Passenger','Europe','ATR','ATR 72',57,'Leased',6.9,'Implemented','Advanced','Good',77,'Stable','Current',30000);
Insert Into Airline Values (270,'Lufthansa','Frankfurt','Active',1996,'Long-Haul','Passenger','Worldwide','Boeing','B777',15,'Mixed',13.5,'None','Standard','Fair',30,'Distressed','Overdue',30000);
Insert Into Airline Values (280,'Martinair','Amsterdam','Active',2014,'Long-Haul','Cargo','Worldwide','Boeing','B747',9,'Mixed',19.3,'Partial','Excellent','Good',76,'Strong','Current',90000);
Insert Into Airline Values (290,'Polish Airlines','Warsaw','Suspended',1988,'Long-Haul','Passenger','Worldwide','Embraer','E170',168,'Leased',17.2,'Partial','Advanced','Good',61,'Stable','In Progress',70000);
Insert Into Airline Values (300,'Ryanair','Dublin','Ceased',1991,'Short-Haul','Passenger','Europe','Boeing','B737',93,'Leased',11.6,'Partial','Excellent','Good',66,'Stable','Current',70000);
Insert Into Airline Values (310,'Scandinavian Airlines','Stockholm','Ceased',2005,'Long-Haul','Passenger','Europe','Airbus','A320',54,'Mixed',5.7,'Partial','Advanced','Good',56,'Stable','Due',40000);
Insert Into Airline Values (320,'Stobart Air','Dublin','Ceased',1999,'Regional','Passenger','Europe','ATR','ATR 72',51,'Mixed',5.8,'Implemented','Excellent','Excellent',88,'Stable','Current',70000);
Insert Into Airline Values (330,'TAP Air Portugal','Lisbon','Ceased',2007,'Long-Haul','Passenger','Worldwide','Airbus','A330',11,'Owned',9.1,'Partial','Excellent','Good',83,'Strong','Current',70000);
Insert Into Airline Values (340,'Titan Airways','London','Active',2011,'Charter','Charter','Worldwide','Boeing','B757',48,'Mixed',16.7,'Partial','Excellent','Excellent',73,'Stable','Current',70000);
Insert Into Airline Values (350,'TUI Airways','Birmingham','Active',2004,'Long-Haul','Passenger','Worldwide','Boeing','B787',55,'Owned',9.8,'Planned','Advanced','Good',55,'Moderate','Overdue',60000);
Insert Into Airline Values (360,'TUI Airways UK','Shannon','Active',1995,'Long-Haul','Passenger','Worldwide','Boeing','B787',39,'Leased',11.7,'Partial','Excellent','Good',73,'Strong','Overdue',60000);
Insert Into Airline Values (370,'Virgin Atlantic','London','Ceased',2008,'Long-Haul','Passenger','Worldwide','Boeing','B787',7,'Owned',5.5,'Partial','Standard','Good',58,'Stable','In Progress',70000);
Insert Into Airline Values (380,'Hibernian Airlines','Dublin','Suspended',2002,'Charter','Charter','Europe','CRJ','CRJ900',9,'Leased',15.8,'Partial','Advanced','Excellent',70,'Stable','Current',80000);
Insert Into Airline Values (390,'Aer Arann Islands','Inverin','Suspended',1994,'Regional','Passenger','Ireland','BN','BN-2',16,'Mixed',8.5,'Planned','Advanced','Fair',42,'Moderate','In Progress',70000);
Insert Into Airline Values (400,'Vueling Airlines','Barcelona','Active',2003,'Short-Haul','Passenger','Europe','Airbus','A321',59,'Leased',21.3,'None','Standard','Poor',20,'Distressed','Overdue',60000);
Insert Into Airline Values (410,'Wizz Air','Budapest','Active',2004,'Short-Haul','Passenger','Europe','Airbus','A321',4,'Leased',15,'Implemented','Standard','Good',82,'Distressed','Overdue',40000);

/* commit to save changes */
commit;


/* Table Name:Airline_Incident */

/*Incident_Id,Airline_Id,Incident_Date,Incident_Phase,Incident_Category,Incident_Grade,Severity_Level,Incident_Source,Incident_Description,Aircraft_Model,Disruption_Level,Injury_Count,Fatality_Count,Responsible_Party,Responsibility_Status,Estimated_Airline_Cost,Fine_Amount,Regulatory_Action,Case_Status, */
Insert Into Airline_Incident Values (1000,10,'24-Apr-18','Pre-flight','Operational','Occurrence','Minor','Investigation Notification','Engine Vibration','Airbus A321','Low',0,1,'Ground Handler','Not Determined',960000,33000,'Fine','Open');
Insert Into Airline_Incident Values (1100,10,'24-Jan-20','Taxi','Environmental','Incident','Moderate','Air Traffic Control','Passenger Altercation','Airbus A321','Medium',0,1,'Airport Operator','Confirmed',600000,77000,'Fine','Closed');
Insert Into Airline_Incident Values (1200,10,'28-Jun-20','Climb','Environmental','Occurrence','Minor','Pilot Report','Lavatory Smoking','Airbus A321','High',0,0,'Weather','Confirmed',840000,77000,'Warning','Open');
Insert Into Airline_Incident Values (1300,10,'09-Jan-22','Approach','Environmental','Incident','Minor','Passenger Complaint','Pressurisation Fault','Airbus A321','Severe',0,0,'Weather','Not Determined',480000,66000,'Fine','Open');
Insert Into Airline_Incident Values (1400,10,'18-Oct-22','Approach','Environmental','Incident','Moderate','Airport Operator','Engine Vibration','Airbus A321','Medium',5,1,'Weather','Not Determined',240000,77000,'Warning','Open');
Insert Into Airline_Incident Values (1500,10,'23-Nov-22','Approach','Technical','Incident','Minor','Maintenance Report','Fuel Discrepancy','Airbus A321','Medium',1,1,'Airline','Confirmed',360000,55000,'Warning','Closed');
Insert Into Airline_Incident Values (1600,10,'21-Aug-25','Approach','Environmental','Occurrence','Minor','Cabin Crew Report','Hydraulic Fault','Airbus A321','Low',1,0,'Weather','Confirmed',480000,22000,'Suspension','Open');
Insert Into Airline_Incident Values (1700,20,'27-Jun-16','Descent','Passenger Behaviour','Serious Incident','Moderate','Pilot Report','Tail Strike','Airbus A220-300','Medium',3,0,'Passenger','Confirmed',480000,88000,'Fine','Open');
Insert Into Airline_Incident Values (1800,20,'18-Apr-17','Climb','Passenger Behaviour','Serious Incident','Moderate','Pilot Report','Drone Sighting','Airbus A220-300','Medium',1,0,'Passenger','Confirmed',1080000,44000,'Fine','Open');
Insert Into Airline_Incident Values (1900,20,'03-Dec-18','Taxi','Operational','Incident','Minor','Pilot Report','Crosswind Limit','Airbus A319','Low',0,1,'Air Traffic Control','Confirmed',360000,33000,'Fine','Under Investigation');
Insert Into Airline_Incident Values (2000,20,'11-May-23','Descent','Environmental','Incident','Moderate','Cabin Crew Report','Autopilot Fault','Airbus A220-300','Medium',5,1,'Weather','Confirmed',1080000,33000,'Suspension','Closed');
Insert Into Airline_Incident Values (2100,20,'27-Jun-24','Landing','Environmental','Occurrence','Minor','Airport Operator','Bird Strike','Airbus A220-300','Low',0,0,'Weather','Not Determined',960000,44000,'Suspension','Open');
Insert Into Airline_Incident Values (2200,20,'06-Sep-24','Climb','Technical','Occurrence','Minor','Cabin Crew Report','Fog Diversion','Airbus A319','Low',0,1,'Airline','Confirmed',240000,66000,'Fine','Closed');
Insert Into Airline_Incident Values (2300,20,'27-Apr-25','Cruise','Technical','Incident','Moderate','Passenger Complaint','Brake Overheat','Airbus A319','Medium',1,0,'Airline','Not Determined',240000,88000,'Warning','Closed');
Insert Into Airline_Incident Values (2400,30,'03-Sep-16','Approach','Environmental','Occurrence','Minor','Air Traffic Control','Bird Strike','De Havilland Dash 8-Q400','Low',0,0,'Airport Operator','Confirmed',1080000,55000,'Warning','Under Investigation');
Insert Into Airline_Incident Values (2500,30,'09-May-17','Cruise','Passenger Behaviour','Occurrence','Minor','Cabin Crew Report','Airside Breach','Bombardier CRJ900','High',0,0,'Passenger','Confirmed',840000,55000,'Fine','Closed');
Insert Into Airline_Incident Values (2600,30,'26-Aug-20','Descent','Passenger Behaviour','Occurrence','Minor','Airport Operator','Passenger Altercation','Bombardier CRJ900','Low',1,1,'Passenger','Confirmed',1080000,99000,'Fine','Closed');
Insert Into Airline_Incident Values (2700,30,'02-Apr-24','Approach','Environmental','Occurrence','Minor','Ground Handling Report','Runway Incursion','Bombardier CRJ900','Low',0,1,'Wildlife','Confirmed',480000,44000,'Suspension','Closed');
Insert Into Airline_Incident Values (2800,40,'16-Aug-15','Descent','Security','Incident','Moderate','Ground Handling Report','Lightning Strike','Airbus A330-300','Medium',5,1,'Third Party','Not Determined',360000,66000,'Fine','Under Investigation');
Insert Into Airline_Incident Values (2900,40,'24-Oct-16','Pre-flight','Security','Incident','Minor','Ground Handling Report','Unattended Baggage','Airbus A320neo','Medium',0,0,'Airport Operator','Not Determined',360000,66000,'Suspension','Open');
Insert Into Airline_Incident Values (3000,40,'22-Oct-23','Pre-flight','Environmental','Incident','Minor','Ground Handling Report','Ice Accumulation','Airbus A320neo','Low',0,0,'Wildlife','Confirmed',480000,77000,'Suspension','Under Investigation');
Insert Into Airline_Incident Values (3100,40,'31-Oct-23','Taxi','Environmental','Incident','Minor','Ground Handling Report','Brake Overheat','Airbus A320neo','Low',1,0,'Weather','Confirmed',360000,77000,'Fine','Closed');
Insert Into Airline_Incident Values (3200,50,'18-Oct-16','Climb','Technical','Incident','Minor','Pilot Report','Bird Strike','Boeing 767-300F','High',0,1,'Maintenance Provider','Confirmed',360000,66000,'Suspension','Open');
Insert Into Airline_Incident Values (3300,50,'21-Nov-17','Cruise','Technical','Accident','Critical','Investigation Notification','Intoxicated Passenger','Boeing 767-300F','Severe',10,0,'Maintenance Provider','Confirmed',840000,22000,'Warning','Under Investigation');
Insert Into Airline_Incident Values (3400,50,'13-May-19','Descent','Passenger Behaviour','Incident','Moderate','Passenger Complaint','Pressurisation Fault','Boeing 737 MAX 8','Medium',2,0,'Passenger','Confirmed',240000,66000,'Suspension','Under Investigation');
Insert Into Airline_Incident Values (3500,50,'17-Jun-19','Descent','Passenger Behaviour','Occurrence','Minor','Ground Handling Report','Fuel Discrepancy','Boeing 767-300F','Low',0,0,'Passenger','Confirmed',480000,55000,'Fine','Under Investigation');
Insert Into Airline_Incident Values (3600,50,'18-Jun-26','Taxi','Operational','Occurrence','Minor','Cabin Crew Report','Autopilot Fault','Boeing 737 MAX 8','Low',0,0,'Ground Handler','Not Determined',960000,88000,'Fine','Under Investigation');
Insert Into Airline_Incident Values (3700,60,'03-Jan-18','Cruise','Passenger Behaviour','Incident','Minor','Pilot Report','Passenger Altercation','Embraer E190','Low',0,0,'Passenger','Confirmed',480000,44000,'Suspension','Under Investigation');
Insert Into Airline_Incident Values (3800,60,'06-Feb-18','Taxi','Operational','Incident','Moderate','Passenger Complaint','Airside Breach','Embraer E175','Medium',2,1,'Airline','Confirmed',480000,55000,'Warning','Closed');
Insert Into Airline_Incident Values (3900,60,'15-Apr-18','Cruise','Environmental','Occurrence','Minor','Pilot Report','Fog Diversion','Embraer E195-E2','Low',0,0,'Wildlife','Confirmed',1080000,77000,'Warning','Open');
Insert Into Airline_Incident Values (4000,60,'02-Apr-23','Landing','Operational','Serious Incident','Major','Passenger Complaint','Ground Damage','Embraer E195-E2','High',14,1,'Ground Handler','Not Determined',840000,88000,'Suspension','Open');
Insert Into Airline_Incident Values (4100,80,'25-May-15','Landing','Environmental','Incident','Moderate','Investigation Notification','Crosswind Limit','Boeing 737-800','Low',5,0,'Weather','Not Determined',720000,77000,'Suspension','Closed');
Insert Into Airline_Incident Values (4200,80,'13-Jan-16','Take-off','Technical','Accident','Major','Passenger Complaint','Engine Vibration','Boeing 767-300F','High',6,0,'Airline','Not Determined',600000,55000,'Fine','Closed');
Insert Into Airline_Incident Values (4300,80,'22-Jun-16','Cruise','Technical','Incident','Minor','Pilot Report','Lightning Strike','Boeing 767-300F','Low',1,0,'Maintenance Provider','Not Determined',1080000,55000,'Warning','Open');
Insert Into Airline_Incident Values (4400,80,'13-Jun-17','Landing','Technical','Occurrence','Minor','Ground Handling Report','Tail Strike','Boeing 767-300F','Low',0,0,'Maintenance Provider','Confirmed',960000,66000,'Warning','Open');
Insert Into Airline_Incident Values (4500,80,'27-Sep-17','Pre-flight','Operational','Occurrence','Minor','Cabin Crew Report','Pressurisation Fault','Boeing 737-800','Low',1,1,'Airline','Under Investigation',960000,33000,'Fine','Closed');
Insert Into Airline_Incident Values (4600,80,'14-Apr-22','Climb','Technical','Serious Incident','Major','Airport Operator','Engine Vibration','Boeing 767-300F','Medium',7,1,'Airline','Confirmed',600000,22000,'Suspension','Under Investigation');
Insert Into Airline_Incident Values (5200,100,'27-Aug-15','Approach','Operational','Incident','Moderate','Ground Handling Report','Pressurisation Fault','Cessna 208 Caravan','Medium',0,1,'Ground Handler','Not Determined',240000,88000,'Suspension','Closed');
Insert Into Airline_Incident Values (5300,100,'19-Aug-16','Approach','Technical','Serious Incident','Major','Airport Operator','Tail Strike','Cessna 208 Caravan','High',18,1,'Airline','Not Determined',1080000,55000,'Fine','Under Investigation');
Insert Into Airline_Incident Values (5400,100,'17-Jul-22','Pre-flight','Operational','Incident','Minor','Pilot Report','Autopilot Fault','ATR 42-500','Low',0,1,'Airline','Not Determined',840000,66000,'Fine','Open');
Insert Into Airline_Incident Values (5500,100,'03-Feb-23','Descent','Environmental','Incident','Moderate','Pilot Report','Ground Damage','ATR 42-500','Medium',5,0,'Wildlife','Not Determined',840000,88000,'Warning','Closed');
Insert Into Airline_Incident Values (5600,110,'02-Jan-18','Climb','Passenger Behaviour','Serious Incident','Moderate','Maintenance Report','Bird Strike','Boeing 787-9','Medium',5,1,'Passenger','Confirmed',360000,88000,'Suspension','Open');
Insert Into Airline_Incident Values (5700,110,'01-Apr-22','Approach','Environmental','Incident','Minor','Air Traffic Control','Engine Vibration','Boeing 787-9','Low',0,0,'Weather','Confirmed',480000,99000,'Fine','Closed');
Insert Into Airline_Incident Values (5800,110,'22-Jul-24','Approach','Security','Serious Incident','Moderate','Passenger Complaint','Fog Diversion','Boeing 787-9','Medium',1,0,'Airport Operator','Confirmed',960000,22000,'Warning','Under Investigation');
Insert Into Airline_Incident Values (5900,110,'16-Jun-25','Pre-flight','Security','Incident','Minor','Airport Operator','Ground Damage','Boeing 787-9','Low',1,1,'Airline','Confirmed',600000,88000,'Warning','Open');
Insert Into Airline_Incident Values (6000,110,'22-Nov-25','Taxi','Security','Incident','Moderate','Maintenance Report','Fuel Discrepancy','Boeing 787-9','Medium',1,1,'Airline','Confirmed',720000,33000,'Warning','Closed');
Insert Into Airline_Incident Values (6100,120,'10-Sep-17','Taxi','Operational','Incident','Minor','Cabin Crew Report','Engine Vibration','Airbus A330-300','Low',0,0,'Air Traffic Control','Confirmed',840000,88000,'Suspension','Closed');
Insert Into Airline_Incident Values (6200,120,'15-Mar-19','Climb','Technical','Incident','Minor','Ground Handling Report','Ground Damage','Airbus A330-300','Medium',1,1,'Aircraft Manufacturer','Confirmed',240000,88000,'Suspension','Closed');
Insert Into Airline_Incident Values (6300,120,'22-Aug-21','Approach','Technical','Incident','Minor','Airport Operator','Drone Sighting','Airbus A330-300','Low',0,1,'Airline','Not Determined',600000,77000,'Warning','Closed');
Insert Into Airline_Incident Values (6400,120,'23-Aug-22','Taxi','Technical','Incident','Minor','Ground Handling Report','Engine Vibration','Airbus A320neo','Medium',0,0,'Airline','Confirmed',1080000,44000,'Warning','Under Investigation');
Insert Into Airline_Incident Values (6500,130,'22-Dec-18','Taxi','Operational','Incident','Minor','Ground Handling Report','Runway Incursion','Boeing 767-300F','Low',2,0,'Air Traffic Control','Not Determined',1080000,33000,'Suspension','Closed');
Insert Into Airline_Incident Values (6600,130,'29-Jan-20','Approach','Technical','Occurrence','Minor','Airport Operator','Passenger Altercation','Boeing 767-300F','Low',0,1,'Aircraft Manufacturer','Confirmed',600000,88000,'Fine','Open');
Insert Into Airline_Incident Values (6700,130,'02-Mar-21','Take-off','Technical','Incident','Moderate','Investigation Notification','Ice Accumulation','Boeing 737-800','Medium',2,1,'Maintenance Provider','Not Determined',360000,22000,'Warning','Under Investigation');
Insert Into Airline_Incident Values (6800,130,'23-Aug-25','Cruise','Technical','Incident','Minor','Ground Handling Report','Lightning Strike','Boeing 737-800','Low',0,0,'Airline','Confirmed',960000,99000,'Suspension','Open');
Insert Into Airline_Incident Values (8300,190,'16-Jan-16','Take-off','Technical','Incident','Moderate','Cabin Crew Report','Lavatory Smoking','Boeing 777F','Medium',1,1,'Aircraft Manufacturer','Under Investigation',240000,88000,'Suspension','Under Investigation');
Insert Into Airline_Incident Values (8400,190,'31-Oct-24','Taxi','Operational','Incident','Moderate','Ground Handling Report','Hydraulic Fault','Boeing 737-800','Medium',3,1,'Airline','Not Determined',360000,55000,'Suspension','Under Investigation');
Insert Into Airline_Incident Values (8500,190,'07-Jan-25','Climb','Passenger Behaviour','Incident','Minor','Cabin Crew Report','Fuel Discrepancy','Boeing 777F','Low',0,1,'Passenger','Confirmed',600000,99000,'Warning','Closed');
Insert Into Airline_Incident Values (8600,200,'05-Nov-16','Descent','Passenger Behaviour','Occurrence','Minor','Airport Operator','Ice Accumulation','Airbus A321','Low',1,1,'Passenger','Confirmed',240000,33000,'Fine','Closed');
Insert Into Airline_Incident Values (8700,200,'13-Jun-19','Approach','Technical','Accident','Critical','Ground Handling Report','Crosswind Limit','Airbus A220-300','Severe',22,1,'Aircraft Manufacturer','Confirmed',360000,66000,'Suspension','Closed');
Insert Into Airline_Incident Values (8800,200,'22-Feb-20','Pre-flight','Operational','Occurrence','Minor','Cabin Crew Report','Engine Vibration','Airbus A220-300','Low',1,1,'Airport Operator','Confirmed',1080000,99000,'Warning','Under Investigation');
Insert Into Airline_Incident Values (8900,200,'27-Jul-22','Descent','Passenger Behaviour','Occurrence','Minor','Air Traffic Control','Fuel Discrepancy','Airbus A220-300','Severe',0,0,'Passenger','Confirmed',360000,44000,'Warning','Open');
Insert Into Airline_Incident Values (9000,200,'27-Aug-24','Taxi','Operational','Occurrence','Minor','Airport Operator','Ice Accumulation','Airbus A321','Low',0,0,'Air Traffic Control','Under Investigation',840000,77000,'Fine','Closed');
Insert Into Airline_Incident Values (11300,290,'01-Feb-17','Take-off','Operational','Incident','Minor','Ground Handling Report','Bird Strike','Boeing 777F','Medium',2,1,'Ground Handler','Confirmed',840000,77000,'Suspension','Under Investigation');
Insert Into Airline_Incident Values (11400,290,'15-Dec-18','Taxi','Operational','Incident','Minor','Passenger Complaint','Pressurisation Fault','Boeing 777F','Severe',0,0,'Airport Operator','Confirmed',1080000,77000,'Suspension','Under Investigation');
Insert Into Airline_Incident Values (11500,290,'28-Mar-20','Landing','Environmental','Incident','Moderate','Ground Handling Report','Fuel Discrepancy','Boeing 777F','Medium',5,0,'Airport Operator','Under Investigation',1080000,55000,'Warning','Under Investigation');
Insert Into Airline_Incident Values (11600,290,'10-Aug-20','Approach','Operational','Occurrence','Minor','Airport Operator','Intoxicated Passenger','Boeing 777F','Low',1,1,'Airline','Confirmed',360000,55000,'Suspension','Open');
Insert Into Airline_Incident Values (11700,290,'02-Oct-22','Approach','Technical','Occurrence','Minor','Investigation Notification','Autopilot Fault','Boeing 777F','Low',0,1,'Aircraft Manufacturer','Confirmed',720000,22000,'Warning','Open');
Insert Into Airline_Incident Values (11800,290,'02-Mar-23','Cruise','Passenger Behaviour','Incident','Minor','Maintenance Report','Lavatory Smoking','Boeing 777F','Medium',2,1,'Passenger','Confirmed',960000,22000,'Warning','Closed');
Insert Into Airline_Incident Values (11900,290,'14-Feb-26','Approach','Technical','Incident','Moderate','Cabin Crew Report','Unattended Baggage','Boeing 777F','Medium',0,0,'Maintenance Provider','Confirmed',360000,22000,'Suspension','Open');
Insert Into Airline_Incident Values (12000,300,'19-Mar-19','Climb','Environmental','Occurrence','Minor','Airport Operator','Unattended Baggage','Boeing 737 MAX 8','Medium',0,0,'Weather','Confirmed',480000,33000,'Suspension','Closed');
Insert Into Airline_Incident Values (12100,300,'11-Dec-19','Cruise','Passenger Behaviour','Incident','Moderate','Ground Handling Report','Ice Accumulation','Boeing 737 MAX 8','Medium',5,1,'Passenger','Not Determined',960000,22000,'Fine','Open');
Insert Into Airline_Incident Values (12200,300,'24-Mar-21','Landing','Technical','Occurrence','Minor','Airport Operator','Passenger Altercation','Boeing 737 MAX 8','High',1,1,'Aircraft Manufacturer','Confirmed',600000,77000,'Fine','Under Investigation');
Insert Into Airline_Incident Values (12300,300,'03-Apr-22','Taxi','Technical','Incident','Moderate','Airport Operator','Ground Damage','Boeing 737 MAX 8','Medium',2,1,'Aircraft Manufacturer','Under Investigation',1080000,88000,'Suspension','Closed');
Insert Into Airline_Incident Values (12400,300,'24-Sep-24','Pre-flight','Operational','Incident','Minor','Passenger Complaint','Tail Strike','Boeing 737 MAX 8','Medium',0,1,'Airline','Confirmed',720000,33000,'Warning','Closed');
Insert Into Airline_Incident Values (12500,310,'25-Dec-19','Approach','Passenger Behaviour','Incident','Moderate','Pilot Report','Engine Vibration','Boeing 777F','Low',5,0,'Passenger','Confirmed',1080000,33000,'Suspension','Open');
Insert Into Airline_Incident Values (12600,310,'17-Oct-20','Descent','Security','Occurrence','Minor','Investigation Notification','Lavatory Smoking','Boeing 737 MAX 8','Low',1,0,'Airline','Confirmed',600000,44000,'Warning','Under Investigation');
Insert Into Airline_Incident Values (12700,310,'09-Jun-22','Approach','Technical','Occurrence','Minor','Passenger Complaint','Crosswind Limit','Boeing 777F','Low',0,1,'Maintenance Provider','Confirmed',720000,66000,'Suspension','Under Investigation');
Insert Into Airline_Incident Values (12800,310,'26-Oct-23','Cruise','Passenger Behaviour','Incident','Minor','Passenger Complaint','Drone Sighting','Boeing 777F','Severe',1,1,'Passenger','Not Determined',960000,55000,'Warning','Closed');
Insert Into Airline_Incident Values (12900,310,'23-Feb-26','Approach','Operational','Occurrence','Minor','Maintenance Report','Brake Overheat','Boeing 777F','Low',0,1,'Ground Handler','Confirmed',960000,99000,'Suspension','Closed');
Insert Into Airline_Incident Values (13000,330,'13-Aug-17','Approach','Technical','Incident','Minor','Maintenance Report','Lavatory Smoking','De Havilland Dash 8-Q400','Low',0,1,'Aircraft Manufacturer','Confirmed',480000,99000,'Warning','Under Investigation');
Insert Into Airline_Incident Values (13100,330,'28-Dec-19','Descent','Technical','Incident','Moderate','Investigation Notification','Intoxicated Passenger','De Havilland Dash 8-Q400','Medium',0,0,'Aircraft Manufacturer','Confirmed',240000,44000,'Warning','Open');
Insert Into Airline_Incident Values (13200,330,'13-Jan-22','Cruise','Passenger Behaviour','Serious Incident','Moderate','Cabin Crew Report','Pressurisation Fault','De Havilland Dash 8-Q400','Low',2,1,'Passenger','Not Determined',480000,22000,'Fine','Under Investigation');
Insert Into Airline_Incident Values (13300,330,'09-Jul-23','Climb','Passenger Behaviour','Incident','Moderate','Maintenance Report','Pressurisation Fault','De Havilland Dash 8-Q400','Low',5,0,'Passenger','Not Determined',600000,22000,'Fine','Closed');
Insert Into Airline_Incident Values (13400,330,'18-Aug-26','Landing','Operational','Accident','Major','Air Traffic Control','Lightning Strike','De Havilland Dash 8-Q400','High',12,0,'Airport Operator','Not Determined',480000,99000,'Suspension','Under Investigation');
Insert Into Airline_Incident Values (13500,340,'13-Apr-15','Cruise','Passenger Behaviour','Incident','Minor','Pilot Report','Tail Strike','Boeing 737 MAX 8','Severe',2,1,'Passenger','Under Investigation',960000,66000,'Fine','Under Investigation');
Insert Into Airline_Incident Values (13600,340,'29-Mar-16','Approach','Technical','Incident','Minor','Maintenance Report','Ice Accumulation','Boeing 767-300F','Low',0,1,'Aircraft Manufacturer','Not Determined',840000,66000,'Fine','Open');
Insert Into Airline_Incident Values (13700,340,'12-Jan-17','Landing','Environmental','Occurrence','Minor','Pilot Report','Ice Accumulation','Boeing 737 MAX 8','Severe',0,1,'Weather','Confirmed',600000,44000,'Fine','Closed');
Insert Into Airline_Incident Values (13800,340,'07-Oct-25','Landing','Technical','Occurrence','Minor','Airport Operator','Ground Damage','Boeing 787-9','Low',2,1,'Maintenance Provider','Confirmed',480000,77000,'Suspension','Closed');
Insert Into Airline_Incident Values (13900,340,'24-Mar-26','Descent','Passenger Behaviour','Occurrence','Minor','Passenger Complaint','Ground Damage','Boeing 787-9','Low',0,1,'Passenger','Confirmed',480000,77000,'Warning','Closed');
Insert Into Airline_Incident Values (14000,360,'06-Mar-17','Landing','Technical','Occurrence','Minor','Maintenance Report','Bird Strike','Boeing 767-300F','High',0,0,'Airline','Not Determined',240000,77000,'Suspension','Under Investigation');
Insert Into Airline_Incident Values (14100,360,'10-May-19','Descent','Environmental','Incident','Minor','Cabin Crew Report','Unattended Baggage','Boeing 767-300F','Medium',0,0,'Wildlife','Confirmed',240000,33000,'Fine','Open');
Insert Into Airline_Incident Values (14200,360,'17-Feb-21','Approach','Operational','Occurrence','Minor','Investigation Notification','Intoxicated Passenger','Boeing 767-300F','Low',1,0,'Airport Operator','Confirmed',720000,88000,'Warning','Open');
Insert Into Airline_Incident Values (14300,360,'04-Jan-23','Descent','Technical','Occurrence','Minor','Airport Operator','Ice Accumulation','Boeing 767-300F','Low',0,0,'Maintenance Provider','Not Determined',480000,66000,'Fine','Open');
Insert Into Airline_Incident Values (14400,380,'06-Apr-16','Cruise','Passenger Behaviour','Occurrence','Minor','Ground Handling Report','Intoxicated Passenger','Airbus A321','Low',1,0,'Passenger','Confirmed',360000,33000,'Warning','Closed');
Insert Into Airline_Incident Values (14500,380,'01-Apr-19','Descent','Environmental','Occurrence','Minor','Ground Handling Report','Unattended Baggage','Airbus A319','Medium',0,0,'Weather','Confirmed',720000,66000,'Warning','Open');
Insert Into Airline_Incident Values (14600,380,'09-Apr-25','Approach','Passenger Behaviour','Incident','Moderate','Cabin Crew Report','Lightning Strike','Airbus A319','Low',3,0,'Passenger','Confirmed',480000,55000,'Fine','Open');
Insert Into Airline_Incident Values (14700,380,'22-Aug-25','Descent','Passenger Behaviour','Occurrence','Minor','Investigation Notification','Crosswind Limit','Airbus A321','Low',1,0,'Passenger','Confirmed',840000,77000,'Fine','Under Investigation');
Insert Into Airline_Incident Values (14800,390,'02-Mar-17','Descent','Passenger Behaviour','Incident','Minor','Maintenance Report','Ice Accumulation','Airbus A220-300','Low',1,0,'Passenger','Not Determined',1080000,88000,'Suspension','Under Investigation');
Insert Into Airline_Incident Values (14900,390,'22-Apr-19','Landing','Technical','Incident','Minor','Investigation Notification','Engine Vibration','Airbus A220-300','Low',1,1,'Maintenance Provider','Confirmed',360000,88000,'Fine','Under Investigation');
Insert Into Airline_Incident Values (15000,390,'13-Apr-20','Climb','Technical','Occurrence','Minor','Ground Handling Report','Pressurisation Fault','Airbus A330-300','Low',1,1,'Maintenance Provider','Confirmed',600000,22000,'Warning','Under Investigation');
Insert Into Airline_Incident Values (15100,390,'19-Oct-25','Taxi','Operational','Incident','Moderate','Ground Handling Report','Runway Incursion','Airbus A220-300','Medium',1,0,'Airline','Confirmed',600000,99000,'Fine','Under Investigation');

/* commit to save changes */
commit;

/* Checking the table */

Select * From tab;

Describe Airline;

Describe Airline_Incident;

Select Count(*) From Airline;

Select Count(*) From Airline_Incident;

WHENEVER SQLERROR CONTINUE NONE
