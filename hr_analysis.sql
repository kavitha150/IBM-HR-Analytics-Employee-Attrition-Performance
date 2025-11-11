CREATE TABLE hr_employees (
    Age INT,
    Attrition VARCHAR,
    BusinessTravel VARCHAR,
	DailyRate int,
    Department VARCHAR,
    DistanceFromHome INT,
    Education INT,
    EducationField VARCHAR,
    EmployeeCount int,
    EmployeeNumber int,
    EnvironmentSatisfaction INT,  
    Gender VARCHAR,
    HourlyRate int,
    JobInvolvement int,
    JobLevel INT,
    JobRole VARCHAR,
    JobSatisfaction int,
    MaritalStatus VARCHAR,
    MonthlyIncome INT,
    MonthlyRate int,
    NumCompaniesWorked INT,
    Over18 varchar,
    OverTime VARCHAR,
    PercentSalaryHike int,
    PerformanceRating int,
    RelationshipSatisfaction int,
    StandardHours int,
    StockOptionLevel int,
    TotalWorkingYears INT,
    TrainingTimesLastYear int ,
    WorkLifeBalance int,
    YearsAtCompany INT,
    YearsInCurrentRole INT,
    YearsSinceLastPromotion INT,
    YearsWithCurrManager INT
   
);

select * from  hr_employees;

---data cleaning:
SELECT
    SUM(CASE WHEN Age IS NULL THEN 1 ELSE 0 END) AS null_age,
    SUM(CASE WHEN Attrition IS NULL THEN 1 ELSE 0 END) AS null_attrition,
    SUM(CASE WHEN BusinessTravel IS NULL THEN 1 ELSE 0 END) AS null_businesstravel,
    SUM(CASE WHEN DailyRate IS NULL THEN 1 ELSE 0 END) AS null_dailyrate,
    SUM(CASE WHEN Department IS NULL THEN 1 ELSE 0 END) AS null_department,
    SUM(CASE WHEN DistanceFromHome IS NULL THEN 1 ELSE 0 END) AS null_distance,
    SUM(CASE WHEN Education IS NULL THEN 1 ELSE 0 END) AS null_education,
    SUM(CASE WHEN EducationField IS NULL THEN 1 ELSE 0 END) AS null_educationfield,
	SUM(CASE WHEN Employeecount IS NULL THEN 1 ELSE 0 END) AS null_Employeecount,
	SUM(CASE WHEN Employeenumber IS NULL THEN 1 ELSE 0 END) AS null_Employeenumber,
	SUM(CASE WHEN  EnvironmentSatisfaction IS NULL THEN 1 ELSE 0 END) AS null_EnvironmentSatisfaction,
	SUM(CASE WHEN Gender IS NULL THEN 1 ELSE 0 END) AS null_gender,
	SUM(CASE WHEN hourlyrate IS NULL THEN 1 ELSE 0 END) AS null_hourlyrate,
	SUM(CASE WHEN jobinvolvement IS NULL THEN 1 ELSE 0 END) AS null_jobinvolvement,
	SUM(CASE WHEN Joblevel IS NULL THEN 1 ELSE 0 END) AS null_joblevel,
	SUM(CASE WHEN JobRole IS NULL THEN 1 ELSE 0 END) AS null_jobrole,
    SUM(CASE WHEN Jobsatisfaction IS NULL THEN 1 ELSE 0 END) AS null_jobsatisfaction,
	SUM(CASE WHEN MaritalStatus IS NULL THEN 1 ELSE 0 END) AS null_maritalstatus,
    SUM(CASE WHEN MonthlyIncome IS NULL THEN 1 ELSE 0 END) AS null_monthlyincome,
    SUM(CASE WHEN NumCompaniesWorked IS NULL THEN 1 ELSE 0 END) AS null_NumCompaniesWorked,
	SUM(CASE WHEN over18 IS NULL THEN 1 ELSE 0 END) AS null_over18,
    SUM(CASE WHEN OverTime IS NULL THEN 1 ELSE 0 END) AS null_overtime,
   
	SUM(CASE WHEN percentsalaryhike IS NULL THEN 1 ELSE 0 END) AS null_percentsalaryhike ,
	SUM(CASE WHEN performancerating IS NULL THEN 1 ELSE 0 END) AS null_performancerating,
	SUM(CASE WHEN relationshipsatisfaction IS NULL THEN 1 ELSE 0 END) AS null_relationshipsatisfaction ,
	SUM(CASE WHEN standardhours IS NULL THEN 1 ELSE 0 END) AS null_standardhours,
	SUM(CASE WHEN stockoptionlevel IS NULL THEN 1 ELSE 0 END) AS null_stockoptionlevel,
	SUM(CASE WHEN totalworkingyears IS NULL THEN 1 ELSE 0 END) AS null_totalworkingyears,
	SUM(CASE WHEN trainingtimeslastyear IS NULL THEN 1 ELSE 0 END) AS null_trainingtimeslastyear,
	SUM(CASE WHEN worklifebalance IS NULL THEN 1 ELSE 0 END) AS null_worklifebalance,
	SUM(CASE WHEN YearsAtCompany IS NULL THEN 1 ELSE 0 END) AS null_yearsatcompany,
	SUM(CASE WHEN Yearssincelastpromotion IS NULL THEN 1 ELSE 0 END) AS null_Yearssincelastpromotion,
	SUM(CASE WHEN yearswithcurrmanager IS NULL THEN 1 ELSE 0 END) AS null_yearswithcurrmanager
    FROM hr_employees;
	
---Check for duplicates:
SELECT EmployeeNumber, COUNT(*)
FROM hr_employees
GROUP BY EmployeeNumber
HAVING COUNT(*) > 1;

----Check for inconsistent or invalid values:
SELECT *
FROM hr_employees
WHERE Age < 18 OR Age > 65;

---Check categorical columns for spelling/case inconsistencies:
SELECT
    STRING_AGG(DISTINCT Gender, ', ') AS distinct_genders,
    STRING_AGG(DISTINCT Department, ', ') AS distinct_departments,
    STRING_AGG(DISTINCT BusinessTravel, ', ') AS distinct_businesstravel,
    STRING_AGG(DISTINCT EducationField, ', ') AS distinct_educationfield,
    STRING_AGG(DISTINCT JobRole, ', ') AS distinct_jobrole,
    STRING_AGG(DISTINCT MaritalStatus, ', ') AS distinct_maritalstatus
FROM hr_employees;

---Check for outliers in numeric columns :
-- Age statistics
SELECT MIN(Age), MAX(Age), AVG(Age) FROM hr_employees;

-- Distance from home
SELECT MIN(DistanceFromHome), MAX(DistanceFromHome), AVG(DistanceFromHome) FROM hr_employees;

-- Total working years
SELECT MIN(TotalWorkingYears), MAX(TotalWorkingYears), AVG(TotalWorkingYears) FROM hr_employees;

-- Number of companies worked
SELECT MIN(NumCompaniesWorked), MAX(NumCompaniesWorked), AVG(NumCompaniesWorked) FROM hr_employees;


---EDA
-- View first few records
select * from hr_employees limit 10;
--count total record
select count(*) from hr_employees;
----Check distinct employees
select distinct(employeeNumber) from hr_employees;

-- Distribution of Age
SELECT Age, COUNT(*) AS count
FROM hr_employees
GROUP BY Age
ORDER BY Age;

-- Distribution of Education level
SELECT Education, COUNT(*) AS count
FROM hr_employees
GROUP BY Education
ORDER BY Education;

-- Distribution of Job Level
SELECT JobLevel, COUNT(*) AS count
FROM hr_employees
GROUP BY JobLevel
ORDER BY JobLevel;

-- Distribution of gender
SELECT gender, COUNT(*) AS count
FROM hr_employees
GROUP BY gender

---Department Distribution
select department ,count(*) as count 
from hr_employees
group by department

--Job Role Distribution:
SELECT JobRole, COUNT(*) AS count
FROM hr_employees
GROUP BY JobRole
ORDER BY count DESC;

---Overall Attrition Rate
SELECT Attrition, COUNT(*) AS count,
ROUND(100.0 * COUNT(*) /(SELECT COUNT(*) FROM hr_employees), 2) AS percentage
FROM hr_employees
GROUP BY Attrition;

----Attrition by Department
select department ,attrition ,count(*),
Round(100 * count(*)/sum(count(*))over(partition by department) ,2)
from hr_employees
group by department ,attrition
order by department desc

---Attrition by Gender
SELECT gender, attrition, COUNT(*) AS count,
 ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (PARTITION BY gender), 2) AS percentage
FROM hr_employees
GROUP BY gender, attrition;

--Attrition by Job Role
SELECT jobRole, attrition, COUNT(*) AS count,
 ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (PARTITION BY jobRole), 2) AS percentage
FROM hr_employees
GROUP BY jobRole, attrition;

---Attrition by Marital Status:does marital status affect attrition?
SELECT MaritalStatus, Attrition, COUNT(*) AS count,
 ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (PARTITION BY MaritalStatus), 2) AS percentage
FROM hr_employees
GROUP BY MaritalStatus, Attrition
ORDER BY percentage desc;
---note:Single employees have the highest attrition rate at 25.53%, compared to married (12.48%) and divorced employees (10.09%)

---Attrition by Overtime :Overtime often impacts attrition.
SELECT OverTime, Attrition, COUNT(*) AS count,
       ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (PARTITION BY OverTime), 2) AS percentage
FROM hr_employees
GROUP BY OverTime, Attrition
order by percentage desc
--note:Employees who work overtime have a much higher attrition rate (30.53%) compared to those who don’t (10.44%)

----Attrition by Business Travel:Frequent travel may increase attrition.
SELECT BusinessTravel, Attrition, COUNT(*) AS count,

       ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (PARTITION BY BusinessTravel), 2) AS percentage
FROM hr_employees
GROUP BY BusinessTravel, Attrition
order by percentage desc
---note:Employees who travel frequently have the highest attrition rate (24.91%), while non-travel employees have the lowest (8%)

---Check if attrition is related to continuous variables:
SELECT overtime,Attrition ,
       ROUND(AVG(Age),2) AS avg_age,
       ROUND(AVG(MonthlyIncome),2) AS avg_income,
       ROUND(AVG(TotalWorkingYears),2) AS avg_total_working_years,
       ROUND(AVG(YearsAtCompany),2) AS avg_years_at_company
FROM hr_employees
GROUP BY Attrition , overtime;
--note:Younger, lower-paid employees who work overtime are more likely to leave, while older, higher-paid employees working overtime tend to stay

--Check if satisfaction affects attrition:

SELECT Attrition,
       ROUND(AVG(EnvironmentSatisfaction),2) AS avg_env_satisfaction,
       ROUND(AVG(JobSatisfaction),2) AS avg_job_satisfaction,
       ROUND(AVG(RelationshipSatisfaction),2) AS avg_relationship_satisfaction,
       ROUND(AVG(WorkLifeBalance),2) AS avg_work_life_balance
FROM hr_employees
GROUP BY Attrition;
--note:Employees who work overtime have slightly lower satisfaction and work-life balance than those who don’t.


---business insights:
--1.Which department has the highest attrition?
SELECT department, COUNT(*) AS attrition_count
FROM hr_employees
WHERE attrition = 'Yes'
GROUP BY department
ORDER BY attrition_count DESC limit 1;
---Insight: The Research & Development department has the highest attrition with 133 employees leaving.

--2.Does gender affect attrition?
select gender ,count(*) 
from hr_employees
where attrition = 'Yes'
group by gender 
order by count(*) desc limit 1
--Insight:150 male employees have left the company

---3.Does distance from home impact attrition?
SELECT Attrition, ROUND(AVG(DistanceFromHome),2) AS avg_distance
FROM hr_employees
GROUP BY Attrition;
--Insight: Employees with longer distance may be more likely to leave.

--4.Do employees with frequent promotions stay longer?
SELECT Attrition, ROUND(AVG(YearsSinceLastPromotion),2) 
FROM hr_employees
GROUP BY Attrition;
--Insight: Lack of promotion could lead to higher attrition.

--5.Top 5 job roles with highest average salary but still attrition
SELECT JobRole, ROUND(AVG(MonthlyIncome),2) AS avg_income, COUNT(*) AS attrition_count
FROM hr_employees
WHERE Attrition = 'Yes'
GROUP BY JobRole
ORDER BY avg_income DESC
LIMIT 5;
--Insight: Even high earners leave—maybe due to job stress

--6.Which managers have highest attrition under them?
SELECT YearsWithCurrManager, COUNT(*) AS attrition_count
FROM hr_employees
WHERE Attrition = 'Yes'
GROUP BY YearsWithCurrManager
ORDER BY attrition_count DESC
LIMIT 5;

--7.Do employees with stock options stay longer?
SELECT Attrition, ROUND(AVG(StockOptionLevel),2) AS avg_stock
FROM hr_employees
GROUP BY Attrition;
--Insight: Stock incentives may reduce attrition.


--8.Top 5 departments with longest average working years
SELECT Department, ROUND(AVG(TotalWorkingYears),2) AS avg_work_years
FROM hr_employees
GROUP BY Department
ORDER BY avg_work_years DESC
LIMIT 5;
--Insight: Departments with experienced employees might need retention focus differently.

--9.Does work-life balance affect attrition?
SELECT Attrition, ROUND(AVG(WorkLifeBalance),2) AS avg_worklife
FROM hr_employees
GROUP BY Attrition;
---Insight: Poor work-life balance correlates with leaving.

--10.Does training frequency reduce attrition?
SELECT Attrition, ROUND(AVG(TrainingTimesLastYear),2) AS avg_training
FROM hr_employees
GROUP BY Attrition;
--Insight:Employees who leave get fewer trainings on average than those who stay.

---Conclusion

--The Research & Development department has the most employees leaving.

---Single and younger employees are more likely to leave.

---Working overtime, long commute, and poor work-life balance increase leaving.

---Fewer promotions and trainings also lead to higher attrition.

---Stock options help employees stay longer.