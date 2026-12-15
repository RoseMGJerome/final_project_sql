# SQL_Pet_data_Anlalysis


##Project Goal

The goal of this project is to analyze a veterinary database to gain insights into pet health, explore veterinary procedures, and understand their associated costs. By examining information about pets, their owners, and their medical procedure histories, this project aims to identify common procedures, vaccination patterns, common illnesses, medical interventions, and treatment costs.

Using SQL, this analysis will explore relationships between pets, owners, and veterinary records to answer business questions, identify trends, and generate meaningful insights that could help improve veterinary service management and decision-making.


##Database

SQLITE

 

##Overview of the dataset.

<img width="993" height="396" alt="image" src="https://github.com/user-attachments/assets/de5c5478-52cf-404f-b9cf-926ec0087f5f" />



## Purpose of each query, insights/analysis derived
1-  Write a query that joins owners and pets on OwnerID, pets and procedures_history on ProcedureSubCode .
-- Retrieve the owner's name and surname AS FullName, the pet's name as 'Pet Name', and kind of pet, the gender, the procedure description and the procedure cost for each city .

This query is designed to analyze veterinary procedures by connecting pet information, owner information, and medical records. It can help identify which procedures are performed on pets, their associated costs, and how veterinary services are distributed across different cities.



2- Write a query that displays the number of procedures performed on each pet, the owner's full name, the pet's name and kind, and the total cost of the procedures.

--Question: Which two pets have the highest total number of vaccinations?


3--Write a query that displays the owner's full name, the pet's name and kind, and the description of the procedures performed, 
--including only Ear Crop, Radical Mastectomy, and Rabies.

4- --Common Table Expressions (CTEs)
--Who is the owner of the only pet that underwent a Radical Mastectomy, and what is the owner's address?

5---- Write a query that display the pet's name and kind, the owner's full name, the ProcedureDate.Calculate the total number of vaccinations for each pet.
-- Use a CTE to calculate the results.
--Sort the results from highest to lowest vaccination count.
--Display only the top 10 pets.


6-----Write a query that shows the pets that had a procedure on 2016-02-04.

-- Display the pet's name, sex, gender, age, kind, and the owner's full name.

--What is the name of the  pet vaccinated on that day? 
