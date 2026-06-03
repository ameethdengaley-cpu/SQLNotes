Create table MYEMPLOYEE (EmpID int, FirstName Varchar (25), LastName varchar (25));

Insert into MYEMPLOYEE values (1, 'Ameeth','Dengaley');
Insert into MYEMPLOYEE values (2, 'Rakesh', 'Photopedia');
Insert into MYEMPLOYEE values (3, 'Amar', 'Ghodegaonkar');
Insert into MYEMPLOYEE values (4, 'Radhakrishna', 'Patil');

Select * from MYEMPLOYEE

Create table MYSalary (EmpID int, Salary int);
Insert into MYSalary values (1, 50000 );
Insert into MYSalary values (2, 75000 );
Insert into MYSalary values (3, 80000 );

Select A.FirstName,A.LastName, B.Salary from MYEMPLOYEE A Inner Join MYSalary B on A.EmpID=B.EmpID;

Create table MYPhone (EmpID int, MobileNumber int);
Insert into MYPhone values (1, 98222920 );
Insert into MYPhone values (2, 98222921 );

Select A.FirstName, A.LastName, B.MobileNumber from MYEMPLOYEE A left Join MYPhone B on A.EmpID=B.EmpID;

Create table MYParking (EmpID int, ParkingSpot varchar(10));

Insert into MYParking values (1, 'Spot 1' );
Insert into MYParking values (2, 'Spot 2' );

Select A.ParkingSpot,B.EmpID, B.FirstName, B.LastName from MyParking A Right Join MYEMPLOYEE B on A.EmpID=B.EmpID;

Create table Customer (CustID int, Custname varchar (25));
insert into Customer values (1, 'Accenture');
insert into Customer values (3, 'Tata Consultancy Services');

Create table CustOrder (OrderID int, OrderDesc varchar (25), CustID int );
insert into CustOrder values (1, 'Order One', 1);
insert into CustOrder values (2, 'Order Two', 2);
insert into CustOrder values (3, 'Order Three', 7);
insert into CustOrder values (4, 'Order Four', 8);

Select A.CustID, A.Custname, B.OrderID, B.OrderDesc from Customer A full Outer Join CustOrder B on A.CustID = B.CustID

Create table EmpDept (EmpID int, DeptID Varchar (5) );
Insert into EmpDept values (1,'A1');
Insert into EmpDept values (1,'A2');

Create table Department (DeptID Varchar (5), DeptDescription varchar (25));
Insert into Department values ('A1', 'Sales');
Insert into Department values ('A2', 'Finance');

Select * from EmpDept, Department;