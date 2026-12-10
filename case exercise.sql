/*
SQL Course - CASE Exercise
*/
-- Simple CASE form:   CASE <column> WHEN <value> THEN <result> ... ELSE <result> END
-- Searched CASE form: CASE WHEN <condition> THEN <result> ... ELSE <result> END
/*
Create a new column HospitalLocation
Kings College and Kingston hospitals are 'Inner', other hospitals are 'Outer'
Use the simple CASE form
*/
/*
Create a new column WardType
Any ward that contains 'Surgery' is 'Surgical', otherwise 'Non Surgical'
Use the searched CASE form
*/
SELECT   ps.PatientId,
         ps.Hospital,
         ps.Ward,
         CASE WHEN ps.Ward LIKE '%surgery%' THEN 'surgical' ELSE 'Non surgical' END AS category
FROM     dbo.PatientStay AS ps
ORDER BY ps.PatientId;

/*
Create a new column DetailsKnown
If the patient's Ethnicity is provided, this has the value 'Yes'.
If the patient's Ethnicity is not recorded, this has the value 'No'.
*/
SELECT   ps.PatientId,
         ps.Hospital,
         ps.Ward,
         ps.Ethnicity,
         CASE WHEN PS.Ethnicity IS NOT NULL THEN 'yes' ELSE 'no' END AS DetailsKnown
FROM     dbo.PatientStay AS ps
ORDER BY ps.PatientId;

/*
Create a new column PatientTariffGroup
A patient with a Tariff of 7 or more is in the 'High Tariff' group
A patient with a Tariff of 4 or more but below 7 is in the 'Medium Tariff' group
A patient with a Tariff below 4 is in the 'Low Tariff' group

Optional advanced question: how many patients are in each PatientTariffGroup?
*/
SELECT   ps.PatientId,
         ps.AdmittedDate,
         ps.Tariff,
         Case 
         WHEN PS.Tariff >=7 THEN 'HIGH Tariff'
         when ps.Tariff >=4  then 'medium tariff'
         ELSE 'low tariff'
         END AS PatientTariffGroup
FROM     dbo.PatientStay AS ps
ORDER BY ps.PatientId;