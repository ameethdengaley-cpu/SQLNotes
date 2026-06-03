Use AdventureWorks2014

--show me all the departments
Select * from [HumanResources].[Department]

--show me the department name
select name from [HumanResources].[Department]

-- show me all the groups
Select groupname from [HumanResources].[Department]

-- show me distict group names
select distinct groupname from [HumanResources].[Department]

--show me the department name that are under groupname Manufacturing
select * from [HumanResources].[Department]
where groupname like 'Manufacturing';

-- show me all the employees from employee table
select * from [HumanResources].[Employee]

-- show me the employees from employee table where organizationlevel = 2
select * from [HumanResources].[Employee] 
where OrganizationLevel=2;

--show me the employees from employee table where organizationlevel = 2 or 3
select * from [HumanResources].[Employee] 
where OrganizationLevel in (2,3)

--give me a list of employees whoes title if "Facilities Manager"
select * from  [HumanResources].[Employee]
where JobTitle like 'Facilities Manager';  --- Exact Match

select * from  [HumanResources].[Employee]
where JobTitle like 'Facilities Manager   ';   -- Exact match will fail hence will not return any records

-- give me a list of employees whoes title includes word 'manager'
select * from  [HumanResources].[Employee]
where JobTitle like '%Manager'; --- anything can be before word manager but nothing should be after word manager

select * from  [HumanResources].[Employee]
where JobTitle like '%Control%';

--give me all the employee whoes birth date is greater than 01 Jan 1980
select * from  [HumanResources].[Employee]
where BirthDate>'1/1/1980';

-- give me all the employees whoes birth date is between Jan 1, 1970 and Jan 1, 1980
select * from  [HumanResources].[Employee]
where BirthDate>'1/1/1970' And BirthDate<'1/1/1980'

select * from  [HumanResources].[Employee]
where BirthDate between '1/1/1970' And '1/1/1980'