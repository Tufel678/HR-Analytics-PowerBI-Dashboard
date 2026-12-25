CREATE DATABASE HR_Analytics;

USE HR_Analytics;

SHOW TABLES;

SELECT COUNT(*)
FROM hr_employees;

-- Change the column name 

ALTER TABLE hr_employees
RENAME COLUMN `ï»¿Age` TO Age;

-- Query 1- Show the first 10 records

SELECT *
FROM hr_employees
LIMIT 10;

-- Query 2 Check the total columns

DESCRIBE hr_employees;


#--------------------------------------------------------Overall Attrition Analysis-------------------------------------------------------------------------------#

-- Count the Attrition --
SELECT
	Attrition,
    COUNT(*) AS Employee_Count
FROM hr_employees
GROUP BY Attrition;    

-- Calculate the Attrition Rate--

SELECT 
     COUNT(*) AS Total_Employees,
     SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,
		ROUND(
             SUM(CASE WHEN Attrition = 'YES' THEN 1 ELSE 0 END)
             *100.0/COUNT(*), 2) AS Attrition_Rate
FROM hr_employees;    

-- Check Duplicate Records --                                                  --- Cleaning--

SELECT 
    EmployeeNumber,
    COUNT(*) AS Total
FROM hr_employees
GROUP BY EmployeeNumber
HAVING COUNT(*) > 1;  

-- Check Missing Values--

SELECT 
     COUNT(*) AS Total_Employees,
     SUM(CASE WHEN Age IS NULL THEN 1 ELSE 0 END) AS Missing_Age,
     SUM(CASE WHEN Department IS NULL THEN 1 ELSE 0 END) AS Missing_Department,
     SUM(CASE WHEN MonthlyIncome IS NULL THEN 1 ELSE 0 END) AS Missing_MonthlyIncome,
     SUM(CASE WHEN Attrition IS NULL THEN 1 ELSE 0 END) AS Missing_Attrition
FROM hr_employees;     

-- Department wise Attrition Rate-- 

SELECT 
    Department,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Left_Employees,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)*100.0/ COUNT(*), 2) AS Attrition_Rate
FROM hr_employees
GROUP BY Department
ORDER BY Attrition_Rate DESC;   

-- OverTime Analysis-- 

SELECT
    OverTime,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*), 2) AS Attrition_Rate
FROM hr_employees
GROUP BY OverTime;

-- Job Satisfaction --

SELECT
    JobSatisfaction,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*), 2) AS Attrition_Rate
FROM hr_employees
GROUP BY JobSatisfaction
ORDER BY JobSatisfaction;

-- Age Group Analysis--

SELECT
	CASE
        WHEN Age < 25 THEN '18-24'
        WHEN Age < 35 THEN '25-34'
        WHEN Age < 45 THEN '35-44'
		WHEN Age < 45 THEN '45-54'
        ELSE '55+'
    END AS Age_Group,    
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*), 2) AS Attrition_Rate
FROM hr_employees
GROUP BY Age_Group
ORDER BY MIN(Age);    

-- Salary Analysis-- 

SELECT 
    CASE
	WHEN MonthlyIncome < 3000 THEN 'low Salary'
    WHEN MonthlyIncome < 6000 THEN 'Medium Salary'
    WHEN MonthlyIncome < 10000 THEN 'High Salary'
    ELSE 'Very High Salary'
END AS Salary_Group,
COUNT(*) AS Total_Employees,
SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Eployees_Left,
ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)*100.0/count(*), 2) AS Attrition_Rate
FROM hr_employees
GROUP BY Salary_Group
ORDER BY MIN(MonthlyIncome);

-- Job Role Analysis--
 
SELECT
    JobRole,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,
    ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*), 2) AS Attrition_Rate
FROM hr_employees
GROUP BY JobRole
ORDER BY Attrition_Rate DESC; 

-- Education Field Analysis--
 SELECT 
      EducationField,
      COUNT(*) AS Total_Employees,
      SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,
      ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*), 2) AS AttrItion_Rate
FROM hr_employees
GROUP BY EducationField
ORDER BY Attrition_Rate DESC;      

-- Marital Status Analysis--

SELECT
     MaritalStatus,
     COUNT(*) AS Total_Employees,
     SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Total_Employees,
     ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*), 2) AS Attrition_Rate
FROM hr_employees
GROUP BY MaritalStatus
ORDER BY Attrition_Rate DESC;     
     
-- Gender Analysis--

SELECT
     Gender,
     COUNT(*) AS Total_Employees,
     SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,
     ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*), 2) AS Attrition_Rate
FROM hr_employees
GROUP BY Gender
ORDER BY Attrition_Rate DESC;   

-- Years at Company Analysis--

SELECT
     CASE 
        WHEN YearsAtCompany < 2 THEN '0-1 Years'
        WHEN YearsAtCompany < 5 THEN '2-4 Years'
        WHEN YearsAtCompany < 10 THEN '5-9 Years' 
        ELSE '10+ Years'
END AS Experience_Group,
COUNT(*) AS Total_Employees,
SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,
ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*), 2) AS Attrition_Rate
FROM hr_employees
GROUP BY Experience_Group
ORDER BY MIN(YearsAtCompany);

-- Years in Current Role vs Attrition --

SELECT 
     CASE 
        WHEN YearsInCurrentRole < 2 THEN '0-1 Years'
		WHEN YearsInCurrentRole < 5 THEN '2-4 Years'
		WHEN YearsInCurrentRole < 10 THEN '5-9Years'
	    ELSE '10+ Years'
     END AS Role_Experience,
     COUNT(*) AS Total_Employees,
     SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,
     ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*), 2) AS Attrition_Rate
FROM hr_employees
GROUP BY Role_Experience
ORDER BY MIN(YearsInCurrentRole);

-- Years Since last--

SELECT 
     CASE 
        WHEN YearsSinceLastPromotion < 2 THEN '0-1 Years'
        WHEN YearsSinceLastPromotion < 5 THEN '2-4 Years'
        WHEN YearsSinceLastPromotion < 10 THEN '5-9 Years'
        ELSE '10+ Years'
     END AS Promotion_Group,
     COUNT(*) AS Total_Employees,
     SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,
     ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE  0 END)*100.0/COUNT(*), 2) AS Attrition_Rate
FROM hr_Employees
GROUP BY Promotion_Group
ORDER BY MIN(YearsSinceLastPromotion);

-- Business Travel Analysis--

SELECT 
     BusinessTravel,
     COUNT(*) AS Total_Employees,
     SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employee_Left,
     ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*), 2) AS Attrition_Rate
FROM hr_employees
GROUP BY BusinessTravel
ORDER BY Attrition_Rate DESC; 

-- Work Life Balance Analysis--

SELECT
     WorkLifeBalance,
     COUNT(*) AS Total_Employees,
     SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0  END) AS Employees_Left,
     ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*), 2) AS Attrition_Rate
FROM hr_employees
GROUP BY WorkLifeBalance
ORDER BY WorkLifeBalance;     

-- Job Involvement Analysis--

SELECT
     JobInvolvement,
     COUNT(*) AS Total_Employees,
     SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employee_Left,
     ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*), 2) AS Attrition_Rate
FROM hr_employees
GROUP BY JobInvolvement
ORDER BY JobInvolvement;

-- Performance Rating vs Attrition

SELECT
     PerformanceRating,
     COUNT(*) AS Total_Employees,
     SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,
     ROUND(SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)*100.0/COUNT(*), 2) AS Attrition_Rate
FROM hr_employees
GROUP BY PerformanceRating
ORDER BY PerformanceRating;     
	
        
        
     
        
       
        
	

   
   
			  
