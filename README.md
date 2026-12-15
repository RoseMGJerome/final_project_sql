# SQL_Pet_data_Anlalysis


## Project Goal

The goal of this project is to analyze a veterinary database to gain insights into pet health, explore veterinary procedures, and understand their associated costs. By examining information about pets, their owners, and their medical procedure histories, this project aims to identify common procedures, vaccination patterns, common illnesses, medical interventions, and treatment costs.

Using SQL, this analysis will explore relationships between pets, owners, and veterinary records to answer business questions, identify trends, and generate meaningful insights that could help improve veterinary service management and decision-making.


## Database

SQLITE

 

## Overview of the dataset.

<img width="993" height="396" alt="image" src="https://github.com/user-attachments/assets/de5c5478-52cf-404f-b9cf-926ec0087f5f" />



## Purpose of each query, insights/analysis derived

1-  Write a query that joins owners and pets on OwnerID, pets and procedures_history on ProcedureSubCode .
-- Retrieve the owner's name and surname AS FullName, the pet's name as 'Pet Name', and kind of pet, the gender, the procedure description and the procedure cost for each city .

This query is designed to analyze veterinary procedures by connecting pet information, owner information, and medical records. It can help identify which procedures are performed on pets, their associated costs, and how veterinary services are distributed across different cities.
 <img width="1062" height="307" alt="image" src="https://github.com/user-attachments/assets/a2be328f-1ca3-4f64-b80b-476ace262a0a" />



2- Write a query that displays the number of procedures performed on each pet, the owner's full name, the pet's name and kind, and the total cost of the procedures.


This analysis helps answer the following questions:
1. Which pets have received the most veterinary procedures?
2. Which pets have the highest total treatment costs?
3. Who are the owners of the pets receiving the most veterinary care?
4. Which two pets have received the highest number of vaccinations?
   <img width="997" height="310" alt="image" src="https://github.com/user-attachments/assets/c6da29a5-c392-444a-83ae-ff9de223bf9f" />



3--Write a query that displays the owner's full name, the pet's name and kind,  the description and the ProcedureDate of the procedures performed, 
--including only Ear Crop, Lx Patella Repair, and Rabies
----Order By ProcedureDate form highest to lowest.

This analysis helps answer the following questions:
1. Which pets have undergone these specific procedures?
2. Who are the owners of these pets?
3. What types of veterinary procedures are recorded?
4. How do different types of procedures relate to pet care?
   <img width="813" height="325" alt="image" src="https://github.com/user-attachments/assets/fb323970-2c90-49de-b3d0-42aed045d8e2" />

   

4- --Common Table Expressions (CTEs)
--Who is the owner of the only pet that underwent a Radical Mastectomy, and what is the owner's address?

This analysis helps answer the following questions:
1. Who owns the pet that received this specific medical procedure?
2. Where does the owner live?
3. Can veterinary records be used to connect medical procedures with owner information?

   <img width="922" height="62" alt="image" src="https://github.com/user-attachments/assets/2fc5f0b6-1247-46e1-9015-ab14aaefca29" />
   


5---- Write a query that display the pet's name and kind, the owner's full name, the ProcedureDate.Calculate the total number of vaccinations for each pet.
-- Use a CTE to calculate the results.
--Sort the results from highest to lowest vaccination count.
--Display only the top 10 pets.

This analysis helps answer the following questions:
1. Which pets have received the highest number of vaccinations?
2. Who are the owners of these pets?
3. How many vaccinations has each pet received?
4. What are the vaccination patterns among pets?
   <img width="992" height="283" alt="image" src="https://github.com/user-attachments/assets/8615ebd7-261c-4d5d-9d7b-3f1da62175c0" />



6-----Write a query that shows the pets that had a procedure on 2016-02-04.

-- Display the pet's name, sex, gender, age, kind, and the owner's full name.

--What is the name of the  pet vaccinated on that day?

This analysis helps answer the following questions:
1. Which pets received veterinary procedures on February 4, 2016?
2. Who are the owners of these pets?
3. What is the age and type of each pet?
4. Which pets received vaccinations on that day?
5. What is the name of the pet vaccinated on that date?

   <img width="1095" height="65" alt="image" src="https://github.com/user-attachments/assets/859e2e7e-6d56-48e6-9f57-c5e26ea0617d" />

