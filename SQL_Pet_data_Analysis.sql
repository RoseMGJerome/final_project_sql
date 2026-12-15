/********************************/
/***** Final Project*****/
/********************************/

/*

The following tables in the sales schema will be utilized:
-- owners
-- pets
-- procedures_details
-- procedures_history

*/



/* Problem 1 */
-- Write a query that joins owners and pets on OwnerID, pets and procedures_history on ProcedureSubCode .
-- Retrieve the owner's name and surname AS FullName, the pet's name as 'Pet Name', and kind of pet, the gender, the procedure description and the procedure cost for each city .
SELECT o.Name || " " || o.Surname AS FullName, o.City, p.Name, p.Kind, p.gender,pd.Description,pd.ProcedureCost
FROM owners o
JOIN pets p ON o.OwnerID=p.OwnerID
JOIN procedures_history ph  ON P.PetID=ph.PetID  
JOIN procedures_details pd ON ph.ProcedureSubCode =pd.ProcedureSubCode
GROUP BY City,Description
ORDER BY ProcedureCost DESC;


/* Problem 2 */
--Write a query that displays the number of procedures performed on each pet, the owner's full name, the pet's name and kind, and the total cost of the procedures.

--Question: Which two pets have the highest total number of vaccinations?

SELECT o.Name || " " || o.Surname AS FullName,  p.Name, p.Kind, ph.ProcedureType, 
COUNT(ph.PetID) AS TotalProcedure,
SUM(pd.ProcedureCost) AS TotalCost
FROM owners o
JOIN pets p ON o.OwnerID=p.OwnerID
JOIN procedures_history ph  ON P.PetID=ph.PetID  
JOIN procedures_details pd ON ph.ProcedureSubCode =pd.ProcedureSubCode
GROUP BY fullName,p.name,ph.ProcedureType 
ORDER BY TotalProcedure DESC;


SELECT o.Name || " " || o.Surname AS FullName,  p.Name, p.Kind, ph.ProcedureType, COUNT(ph.PetID) AS TotalProcedure,SUM(pd.ProcedureCost) AS TotalCost
FROM owners o
JOIN pets p ON o.OwnerID=p.OwnerID
JOIN procedures_history ph  ON P.PetID=ph.PetID  
JOIN procedures_details pd ON ph.ProcedureSubCode =pd.ProcedureSubCode
GROUP BY fullname, p.name,ph.ProcedureType 
ORDER BY TotalProcedure DESC
LIMIT 2;


/* Problem 3 */
--Write a query that displays the owner's full name, the pet's name and kind,  the description and the ProcedureDate of the procedures performed, 
--including only Ear Crop, Lx Patella Repair, and Rabies
----Order By ProcedureDate form highest to lowest.



SELECT o.Name || " " || o.Surname AS FullName,  p.Name, p.Kind, pd.Description, ph.ProcedureDate 
FROM owners o
JOIN pets p ON o.OwnerID=p.OwnerID
JOIN procedures_history ph  ON P.PetID=ph.PetID  
JOIN procedures_details pd ON ph.ProcedureSubCode =pd.ProcedureSubCode
WHERE pd.Description IN ("Ear Crop","Lx Patella Repair","Rabies")
GROUP BY
    p.Name,
    p.Kind,
    pd.Description
ORDER BY ph.ProcedureDate DESC;


/* Problem 4 */
--Common Table Expressions (CTEs)
--Who is the owner of the only pet that underwent a Radical Mastectomy, and what is the owner's address?

WITH PetSurgery AS(
SELECT o.Name || " " || o.Surname AS FullName,  p.Name, p.Kind, pd.Description AS Details,StreetAddress, City
FROM owners o
JOIN pets p ON o.OwnerID=p.OwnerID
JOIN procedures_history ph  ON P.PetID=ph.PetID  
JOIN procedures_details pd ON ph.ProcedureSubCode =pd.ProcedureSubCode
GROUP BY FullName,
    p.Name,
    p.Kind,
    pd.Description)
 SELECT * FROM PetSurgery  WHERE Details like"%Radical Mastectomy%";
 


/* Problem 5 */
---using a CTE ---


-- Write a query that display the pet's name and kind, the owner's full name, the ProcedureDate.Calculate the total number of vaccinations for each pet.
-- Use a CTE to calculate the results.
--Sort the results from highest to lowest vaccination count.
--Display only the top 10 pets.
WITH MainInfo AS (
SELECT o.Name || " " || o.Surname AS FullName,  p.Name, p.Kind, ph.ProcedureType, 
COUNT(ph.PetID) AS TotalProcedure,
SUM(pd.ProcedureCost) AS TotalCost
FROM owners o
JOIN pets p ON o.OwnerID=p.OwnerID
JOIN procedures_history ph  ON P.PetID=ph.PetID  
JOIN procedures_details pd ON ph.ProcedureSubCode =pd.ProcedureSubCode
GROUP BY Fullname,
        p.Name,
        p.Kind,
        ph.ProcedureType
ORDER BY TotalProcedure DESC)
	SELECT * FROM MainInfo WHERE ProcedureType like"VACCINATIONS"
LIMIT 10;


---/* Problem 6*/---
---Write a query that shows the pets that had a procedure on 2016-02-04.

-- Display the pet's name, sex, gender, age, kind, and the owner's full name.

--What is the name of the  pet vaccinated on that day? 


SELECT
    o.Name || ' ' || o.Surname AS FullName,
    p.Name,
    p.Kind,
    p.Gender,
    p.Age,
    ph.ProcedureDate,
    ph.ProcedureType
FROM owners o
 JOIN pets p
    ON o.OwnerID = p.OwnerID
 Full JOIN procedures_history ph
    ON p.PetID = ph.PetID
WHERE ph.ProcedureDate = '2016-02-04'
GROUP BY
    FullName,
    p.Name,
    p.Kind,
    p.Gender,
    p.Age,
    ph.ProcedureDate,
    ph.ProcedureType
ORDER BY p.Age DESC;