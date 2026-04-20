create table Customers
(
CustomerID int identity(1,1) primary key,
FullName varchar(100),
DOB date,
Email varchar(100),
PhoneNumber varchar(20),
Address varchar(150),
NationalID varchar(50),
TaxID varchar(50),
EmploymentStatus varchar(50),
AnnualIncome decimal(20,3),
CreatedAt datetime,
UpdatedAt datetime
);

create table RegulatoryReports
(
ReportID int identity(1,1) primary key,
ReportType varchar(100),
SubmissionDate date
);

create table CyberSecurityIncidents
(
IncidentID int identity(1,1) primary key,
AffectedSystem varchar(100),
ReportedDate datetime,
ResolutionStatus varchar(50)
);

create table CreditCards
(
CardID int identity(1,1) primary key,
CustomerID int,
CardNumber varchar(30),
CardType varchar(50),
CVV varchar(10),
ExpiryDate date,
CreditLimit decimal(18,2),
Status varchar(50),
constraint FK_CreditCards_Customers
foreign key (CustomerID) references Customers(CustomerID)
);

create table Loans
(
LoanID int identity(1,1) primary key,
CustomerID int,
LoanType varchar(50),
Amount decimal(18,2),
InterestRate decimal(5,2),
StartDate date,
EndDate date,
Status varchar(50),
constraint FK_Loans_Customers
foreign key (CustomerID) references Customers(CustomerID)
);

create table OnlineBankingUsers
(
UserID int identity(1,1) primary key,
CustomerID int,
Username varchar(100),
PasswordHash varchar(255),
LastLogin datetime,
constraint FK_OnlineBankingUsers_Customers
foreign key (CustomerID) references Customers(CustomerID)
);

create table MobileBankingTransactions
(
TransactionID int identity(1,1) primary key,
CustomerID int,
DeviceID varchar(100),
AppVersion varchar(50),
TransactionType varchar(50),
Amount decimal(18,2),
TransactionDate datetime,
constraint FK_MobileBankingTransactions_Customers
foreign key (CustomerID) references Customers(CustomerID)
);

create table CreditScores
(
CreditScoreID int identity(1,1) primary key,
CustomerID int,
CreditScore int,
UpdatedAt datetime,
constraint FK_CreditScores_Customers
foreign key (CustomerID) references Customers(CustomerID)
);

create table DebtCollection
(
DebtID int identity(1,1) primary key,
CustomerID int,
AmountDue decimal(18,2),
DueDate date,
CollectorAssigned varchar(100),
constraint FK_DebtCollection_Customers
foreign key (CustomerID) references Customers(CustomerID)
);

create table KYC
(
KYCID int identity(1,1) primary key,
CustomerID int,
DocumentType varchar(50),
DocumentNumber varchar(100),
VerifiedBy varchar(100),
constraint FK_KYC_Customers
foreign key (CustomerID) references Customers(CustomerID)
);

create table AML
(
CaseID int identity(1,1) primary key,
CustomerID int,
CaseType varchar(100),
Status varchar(50),
InvestigatorID int,
constraint FK_AML_Customers
foreign key (CustomerID) references Customers(CustomerID)
);

create table Investments
(
InvestmentID int identity(1,1) primary key,
CustomerID int,
InvestmentType varchar(50),
Amount decimal(18,2),
ROI decimal(10,2),
MaturityDate date,
constraint FK_Investments_Customers
foreign key (CustomerID) references Customers(CustomerID)
);

create table StockTradingAccounts
(
TradingAccountID int identity(1,1) primary key,
CustomerID int,
BrokerageFirm varchar(100),
TotalInvested decimal(18,2),
CurrentValue decimal(18,2),
constraint FK_StockTradingAccounts_Customers
foreign key (CustomerID) references Customers(CustomerID)
);

create table ForeignExchange
(
FXID int identity(1,1) primary key,
CustomerID int,
CurrencyPair varchar(20),
ExchangeRate decimal(18,6),
AmountExchanged decimal(18,2),
constraint FK_ForeignExchange_Customers
foreign key (CustomerID) references Customers(CustomerID)
);

create table InsurancePolicies
(
PolicyID int identity(1,1) primary key,
CustomerID int,
InsuranceType varchar(50),
PremiumAmount decimal(18,2),
CoverageAmount decimal(18,2),
constraint FK_InsurancePolicies_Customers
foreign key (CustomerID) references Customers(CustomerID)
);

create table CreditCardTransactions
(
TransactionID int identity(1,1) primary key,
CardID int,
Merchant varchar(100),
Amount decimal(18,2),
Currency varchar(10),
TransactionDate datetime,
Status varchar(50),
constraint FK_CreditCardTransactions_CreditCards
foreign key (CardID) references CreditCards(CardID)
);

create table LoanPayments
(
PaymentID int identity(1,1) primary key,
LoanID int,
AmountPaid decimal(18,2),
PaymentDate datetime,
RemainingBalance decimal(18,2),
constraint FK_LoanPayments_Loans
foreign key (LoanID) references Loans(LoanID)
);

create table Claims
(
ClaimID int identity(1,1) primary key,
PolicyID int,
ClaimAmount decimal(18,2),
Status varchar(50),
FiledDate date,
constraint FK_Claims_InsurancePolicies
foreign key (PolicyID) references InsurancePolicies(PolicyID)
);

create table UserAccessLogs
(
LogID int identity(1,1) primary key,
UserID int,
ActionType varchar(100),
AccessTime datetime,
constraint FK_UserAccessLogs_OnlineBankingUsers
foreign key (UserID) references OnlineBankingUsers(UserID)
);

create table Merchants
(
MerchantID int identity(1,1),
MerchantName varchar(100),
Industry varchar(100),
Location varchar(150),
CustomerID int,
constraint PK_Merchants primary key (MerchantID),
constraint FK_Merchants_Customers
foreign key (CustomerID) references Customers(CustomerID)
);

create table MerchantTransactions
(
TransactionID int identity(1,1) primary key,
MerchantID int,
Amount decimal(18,2),
PaymentMethod varchar(50),
TransactionDate datetime,
constraint FK_MerchantTransactions_Merchants
foreign key (MerchantID) references Merchants(MerchantID)
);

create table Branches
(
BranchID int identity(1,1),
BranchName varchar(100),
Address varchar(150),
City varchar(50),
Country varchar(50),
ContactNumber varchar(20),
constraint PK_Branches primary key (BranchID)
);

create table Employees
(
EmployeeID int identity(1,1),
BranchID int,
FullName varchar(100),
Position varchar(50),
Department varchar(50),
Salary decimal(18,2),
HireDate date,
Status varchar(50),
constraint PK_Employees primary key (EmployeeID),
constraint FK_Employees_Branches
foreign key (BranchID) references Branches(BranchID)
);

create table Departments
(
DepartmentID int identity(1,1),
DepartmentName varchar(100),
ManagerID int,
constraint PK_Departments primary key (DepartmentID),
constraint FK_Departments_Employees
foreign key (ManagerID) references Employees(EmployeeID)
);

create table Accounts
(
AccountID int identity(1,1),
CustomerID int,
AccountType varchar(50),
Balance decimal(18,2),
Currency varchar(10),
Status varchar(50),
BranchID int,
CreatedDate datetime,
constraint PK_Accounts primary key (AccountID),
constraint FK_Accounts_Customers
foreign key (CustomerID) references Customers(CustomerID),
constraint FK_Accounts_Branches
foreign key (BranchID) references Branches(BranchID)
);

create table Transactions
(
TransactionID int identity(1,1),
AccountID int,
TransactionType varchar(50),
Amount decimal(18,2),
Currency varchar(10),
TransactionDate datetime,
Status varchar(50),
ReferenceNo varchar(100),
constraint PK_Transactions primary key (TransactionID),
constraint FK_Transactions_Accounts
foreign key (AccountID) references Accounts(AccountID)
);

create table FraudDetection
(
FraudID int identity(1,1),
CustomerID int,
TransactionID int,
RiskLevel varchar(50),
ReportedDate datetime,
constraint PK_FraudDetection primary key (FraudID),
constraint FK_FraudDetection_Customers
foreign key (CustomerID) references Customers(CustomerID),
constraint FK_FraudDetection_Transactions
foreign key (TransactionID) references Transactions(TransactionID)
);

create table Salaries
(
SalaryID int identity(1,1),
EmployeeID int,
BaseSalary decimal(18,2),
Bonus decimal(18,2),
Deductions decimal(18,2),
PaymentDate date,
constraint PK_Salaries primary key (SalaryID),
constraint FK_Salaries_Employees
foreign key (EmployeeID) references Employees(EmployeeID)
);

create table EmployeeAttendance
(
AttendanceID int identity(1,1),
EmployeeID int,
CheckInTime datetime,
CheckOutTime datetime,
TotalHours decimal(5,2),
constraint PK_EmployeeAttendance primary key (AttendanceID),
constraint FK_EmployeeAttendance_Employees
foreign key (EmployeeID) references Employees(EmployeeID)
);

create table BillPayments
(
PaymentID int identity(1,1),
CustomerID int,
BillerName varchar(100),
Amount decimal(18,2),
PaymentDate datetime,
Status varchar(50),
constraint PK_BillPayments primary key (PaymentID),
constraint FK_BillPayments_Customers
foreign key (CustomerID) references Customers(CustomerID)
);

--customer jadvali insert
				;with numbers as
				(
				select top 1000 row_number() over(order by (select null)) as n
				from sys.objects a
				cross join sys.objects b
				)

				insert into Customers
				(
				FullName,
				DOB,
				Email,
				PhoneNumber,
				Address,
				NationalID,
				TaxID,
				EmploymentStatus,
				AnnualIncome,
				CreatedAt,
				UpdatedAt
				)

				select
				'Customer ' + cast(n as varchar),
				dateadd(year,-(20 + abs(checksum(newid())) % 40),getdate()),
				'customer' + cast(n as varchar) + '@mail.com',
				'+99890' + right('0000000' + cast(n as varchar),7),
				'Tashkent city ' + cast(n as varchar),
				'ID' + cast(100000 + n as varchar),
				'TAX' + cast(200000 + n as varchar),

				case abs(checksum(newid())) % 4
				when 0 then 'Employed'
				when 1 then 'Self-employed'
				when 2 then 'Unemployed'
				else 'Student'
				end,

				1000 + abs(checksum(newid())) % 9000,
				getdate(),
				getdate()

				from numbers;

-- branches insert qismi

						insert into Branches
				(BranchName, Address, City, Country, ContactNumber)
				values
				('Tashkent Central Branch','Amir Temur street 10','Tashkent','Uzbekistan','+998712001001'),
				('Chilonzor Branch','Chilonzor 5','Tashkent','Uzbekistan','+998712001002'),
				('Yunusabad Branch','Yunusabad 8','Tashkent','Uzbekistan','+998712001003'),
				('Sergeli Branch','Sergeli 4','Tashkent','Uzbekistan','+998712001004'),
				('Mirzo Ulugbek Branch','Buyuk Ipak Yoli','Tashkent','Uzbekistan','+998712001005'),
				('Samarkand Branch','Registon street','Samarkand','Uzbekistan','+998662001006'),
				('Bukhara Branch','Gijduvon road','Bukhara','Uzbekistan','+998652001007'),
				('Andijan Branch','Bobur street','Andijan','Uzbekistan','+998742001008'),
				('Namangan Branch','Kosonsoy street','Namangan','Uzbekistan','+998692001009'),
				('Fergana Branch','Al Fergani street','Fergana','Uzbekistan','+998732001010'),
				('Nukus Branch','Berdaq street','Nukus','Uzbekistan','+998612001011'),
				('Khiva Branch','Ichan Kala','Khorezm','Uzbekistan','+998622001012'),
				('Jizzakh Branch','Sh.Rashidov street','Jizzakh','Uzbekistan','+998722001013'),
				('Karshi Branch','Mustaqillik street','Kashkadarya','Uzbekistan','+998752001014'),
				('Termez Branch','Al Hakim street','Surkhandarya','Uzbekistan','+998762001015');


--employees insert qismi

				;with numbers as
				(
				select top 250 row_number() over(order by (select null)) as n
				from sys.objects a
				cross join sys.objects b
				)

				insert into Employees
				(
				BranchID,
				FullName,
				Position,
				Department,
				Salary,
				HireDate,
				Status
				)
				select
				((n - 1) % 15) + 1,

				'Employee ' + cast(n as varchar),

				case n % 6
				when 0 then 'Manager'
				when 1 then 'Loan Officer'
				when 2 then 'Cashier'
				when 3 then 'Customer Support'
				when 4 then 'IT Specialist'
				else 'Risk Analyst'
				end,

				case n % 5
				when 0 then 'Operations'
				when 1 then 'Credit'
				when 2 then 'IT'
				when 3 then 'Risk'
				else 'Customer Service'
				end,

				case n % 6
				when 0 then 12000 + (n % 10) * 500
				when 1 then 7000 + (n % 10) * 300
				when 2 then 5000 + (n % 10) * 200
				when 3 then 4500 + (n % 10) * 200
				when 4 then 9000 + (n % 10) * 400
				else 8000 + (n % 10) * 350
				end,

				dateadd(day, -(n * 13 % 3650), getdate()),

				case when n % 20 = 0 then 'On Leave'
				else 'Active'
				end
				from numbers;

--accaunts

								;with numbers as
				(
				select top 2000 row_number() over(order by (select null)) as n
				from sys.objects a
				cross join sys.objects b
				)
				insert into Accounts
				(
				CustomerID,
				AccountType,
				Balance,
				Currency,
				Status,
				BranchID,
				CreatedDate
				)
				select
				((n - 1) % 1000) + 1,
				case n % 4
				when 0 then 'Savings'
				when 1 then 'Checking'
				when 2 then 'Business'
				else 'Salary'
				end,
				case n % 4
				when 0 then 500 + (abs(checksum(newid())) % 20000)
				when 1 then 100 + (abs(checksum(newid())) % 15000)
				when 2 then 1000 + (abs(checksum(newid())) % 50000)
				else 200 + (abs(checksum(newid())) % 10000)
				end,
				case n % 3
				when 0 then 'UZS'
				when 1 then 'USD'
				else 'EUR'
				end,
				case 
				when n % 25 = 0 then 'Dormant'
				when n % 40 = 0 then 'Closed'
				else 'Active'
				end,
				((n - 1) % 15) + 1,
				dateadd(day, -(n % 1500), getdate())
				from numbers;

--transaction

				;with numbers as
				(
				select top 6000 row_number() over(order by (select null)) as n
				from sys.objects a
				cross join sys.objects b
				)

				insert into Transactions
				(
				AccountID,
				TransactionType,
				Amount,
				Currency,
				TransactionDate,
				Status,
				ReferenceNo
				)

				select
				((n - 1) % 2000) + 1,

				case n % 5
				when 0 then 'Deposit'
				when 1 then 'Withdrawal'
				when 2 then 'Transfer'
				when 3 then 'Payment'
				else 'Purchase'
				end,

				case 
				when n % 20 = 0 then 10000 + (abs(checksum(newid())) % 40000)
				else 10 + (abs(checksum(newid())) % 9000)
				end,

				case n % 3
				when 0 then 'UZS'
				when 1 then 'USD'
				else 'EUR'
				end,

				dateadd(minute, -(n * 7 % 200000), getdate()),

				case 
				when n % 30 = 0 then 'Failed'
				when n % 17 = 0 then 'Pending'
				else 'Completed'
				end,

				'REF' + right('000000' + cast(n as varchar(10)), 6)

				from numbers;


--departtments insert qismi

				insert into Departments
				(
				DepartmentName,
				ManagerID
				)
				select top 12
				DepartmentName,
				EmployeeID
				from
				(
				select
				case row_number() over(order by EmployeeID)
				when 1 then 'Operations'
				when 2 then 'Credit'
				when 3 then 'IT'
				when 4 then 'Risk'
				when 5 then 'Customer Service'
				when 6 then 'Treasury'
				when 7 then 'Compliance'
				when 8 then 'Audit'
				when 9 then 'HR'
				when 10 then 'Finance'
				when 11 then 'Security'
				else 'Digital Banking'
				end as DepartmentName,
				EmployeeID
				from Employees
				where Position = 'Manager'
				) d;

--creditCards insert qismi

				;with numbers as
				(
				select top 700 row_number() over(order by (select null)) as n
				from sys.objects a
				cross join sys.objects b
				)
				insert into CreditCards
				(
				CustomerID,
				CardNumber,
				CardType,
				CVV,
				ExpiryDate,
				CreditLimit,
				Status
				)
				select
				((n - 1) % 1000) + 1,

				'8600' +
				right('0000' + cast(1000 + (n % 9000) as varchar(4)), 4) +
				right('0000' + cast(2000 + (n % 8000) as varchar(4)), 4) +
				right('0000' + cast(3000 + n as varchar(4)), 4),

				right('000' + cast((abs(checksum(newid())) % 900) + 100 as varchar(3)), 3),

				case n % 4
				when 0 then 'Visa'
				when 1 then 'MasterCard'
				when 2 then 'Humo'
				else 'UzCard'
				end,

				dateadd(month, (n % 48) + 12, getdate()),

				case n % 5
				when 0 then 1000
				when 1 then 2500
				when 2 then 5000
				when 3 then 10000
				else 15000
				end,

				case
				when n % 30 = 0 then 'Blocked'
				when n % 45 = 0 then 'Expired'
				else 'Active'
				end
				from numbers;

--CreditCardTransactions

				;with numbers as
				(
				select top 2500 row_number() over(order by (select null)) as n
				from sys.objects a
				cross join sys.objects b
				)
				insert into CreditCardTransactions
				(
				CardID,
				Merchant,
				Amount,
				Currency,
				TransactionDate,
				Status
				)
				select
				((n - 1) % 700) + 1,

				case n % 8
				when 0 then 'Korzinka'
				when 1 then 'Uzum Market'
				when 2 then 'Makro'
				when 3 then 'Amazon'
				when 4 then 'Evos'
				when 5 then 'Yandex Taxi'
				when 6 then 'Aliexpress'
				else 'Local Store'
				end,

				case
				when n % 25 = 0 then 1000 + (abs(checksum(newid())) % 9000)
				else 5 + (abs(checksum(newid())) % 1500)
				end,

				case n % 3
				when 0 then 'UZS'
				when 1 then 'USD'
				else 'EUR'
				end,

				dateadd(minute, -(n * 11 % 120000), getdate()),

				case
				when n % 40 = 0 then 'Declined'
				when n % 23 = 0 then 'Pending'
				else 'Completed'
				end
				from numbers;

--FraudDetection
 
				insert into FraudDetection
				(
				CustomerID,
				TransactionID,
				RiskLevel,
				ReportedDate
				)
				select top 70
				a.CustomerID,
				t.TransactionID,
				case row_number() over(order by t.Amount desc)
				when 1 then 'High'
				else
				case row_number() over(order by t.Amount desc) % 3
				when 0 then 'High'
				when 1 then 'Medium'
				else 'Low'
				end
				end,
				dateadd(minute, 5, t.TransactionDate)
				from Transactions t
				join Accounts a
				on t.AccountID = a.AccountID
				where t.Amount >= 10000
				order by t.Amount desc, t.TransactionDate desc;

--LoanPayments

				;with numbers as
				(
				select top 500 row_number() over(order by (select null)) as n
				from sys.objects a
				cross join sys.objects b
				)
				insert into Loans
				(
				CustomerID,
				LoanType,
				Amount,
				InterestRate,
				StartDate,
				EndDate,
				Status
				)
				select
				((n - 1) % 1000) + 1,

				case n % 4
				when 0 then 'Mortgage'
				when 1 then 'Auto'
				when 2 then 'Personal'
				else 'Business'
				end,

				case n % 4
				when 0 then 80000 + (abs(checksum(newid())) % 120000)
				when 1 then 15000 + (abs(checksum(newid())) % 25000)
				when 2 then 2000 + (abs(checksum(newid())) % 8000)
				else 30000 + (abs(checksum(newid())) % 70000)
				end,

				case n % 5
				when 0 then 6.5
				when 1 then 8.0
				when 2 then 10.5
				when 3 then 12.0
				else 14.0
				end,

				dateadd(day, -(n * 9 % 2000), getdate()),

				dateadd(day, (n * 15 % 3000), getdate()),

				case
				when n % 25 = 0 then 'Default'
				when n % 18 = 0 then 'Closed'
				else 'Active'
				end
				from numbers;

--LoanPayments insert

				;with numbers as
				(
				select top 1500 row_number() over(order by (select null)) as n
				from sys.objects a
				cross join sys.objects b
				)
				insert into LoanPayments
				(
				LoanID,
				AmountPaid,
				PaymentDate,
				RemainingBalance
				)
				select
				((n - 1) % 500) + 1,

				200 + (abs(checksum(newid())) % 4000),

				dateadd(day, -(n * 7 % 1200), getdate()),

				case
				when n % 5 = 0 then abs(checksum(newid())) % 20000
				else abs(checksum(newid())) % 50000
				end
				from numbers;

--OnlineBankingUsers jadvaliga

				;with numbers as
				(
				select top 750 row_number() over(order by (select null)) as n
				from sys.objects a
				cross join sys.objects b
				)
				insert into OnlineBankingUsers
				(
				CustomerID,
				Username,
				PasswordHash,
				LastLogin
				)
				select
				n,
				'user' + cast(n as varchar),
				'hash_' + cast(n as varchar),
				dateadd(day, -(n % 90), getdate())
				from numbers;

--UserAccessLogs

				;with numbers as
				(
				select top 1500 row_number() over(order by (select null)) as n
				from sys.objects a
				cross join sys.objects b
				)
				insert into UserAccessLogs
				(
				UserID,
				ActionType,
				AccessTime
				)
				select
				((n - 1) % 750) + 1,
				case n % 5
				when 0 then 'Login'
				when 1 then 'Logout'
				when 2 then 'Password Change'
				when 3 then 'Transfer Initiated'
				else 'Bill Payment'
				end,
				dateadd(minute, -(n * 13 % 100000), getdate())
				from numbers;

--CreditScores
				;with numbers as
				(
				select top 1000 row_number() over(order by (select null)) as n
				from sys.objects a
				cross join sys.objects b
				)
				insert into CreditScores
				(
				CustomerID,
				CreditScore,
				UpdatedAt
				)
				select
				n,
				300 + (abs(checksum(newid())) % 551),
				dateadd(day, -(n % 180), getdate())
				from numbers;

 ---KYC
				;with numbers as
				(
				select top 1000 row_number() over(order by (select null)) as n
				from sys.objects a
				cross join sys.objects b
				)
				insert into KYC
				(
				CustomerID,
				DocumentType,
				DocumentNumber,
				VerifiedBy
				)
				select
				n,
				case n % 3
				when 0 then 'Passport'
				when 1 then 'ID Card'
				else 'Driver License'
				end,
				'DOC' + right('000000' + cast(n as varchar(6)), 6),
				'Officer ' + cast(((n - 1) % 50) + 1 as varchar) from numbers;

--BillPayments

				;with numbers as
				(
				select top 900 row_number() over(order by (select null)) as n
				from sys.objects a
				cross join sys.objects b
				)
				insert into BillPayments
				(
				CustomerID,
				BillerName,
				Amount,
				PaymentDate,
				Status
				)
				select
				((n - 1) % 1000) + 1,
				case n % 5
				when 0 then 'Electricity'
				when 1 then 'Gas'
				when 2 then 'Internet'
				when 3 then 'Water'
				else 'Mobile Operator'
				end,
				20 + (abs(checksum(newid())) % 500),
				dateadd(day, -(n % 365), getdate()),
				case
				when n % 20 = 0 then 'Pending'
				when n % 33 = 0 then 'Failed'
				else 'Paid'
				end
				from numbers;

--MobileBankingTransactions

				;with numbers as
				(
				select top 1800 row_number() over(order by (select null)) as n
				from sys.objects a
				cross join sys.objects b
				)
				insert into MobileBankingTransactions
				(
				CustomerID,
				DeviceID,
				AppVersion,
				TransactionType,
				Amount,
				TransactionDate
				)
				select
				((n - 1) % 1000) + 1,
				'DEV' + right('000000' + cast(n as varchar(6)), 6),
				case n % 4
				when 0 then '1.0.0'
				when 1 then '1.1.0'
				when 2 then '1.2.0'
				else '2.0.0'
				end,
				case n % 4
				when 0 then 'Transfer'
				when 1 then 'Payment'
				when 2 then 'TopUp'
				else 'P2P'
				end,
				10 + (abs(checksum(newid())) % 7000),
				dateadd(minute, -(n * 9 % 150000), getdate())
				from numbers;

--InsurancePolicies

				;with numbers as
				(
				select top 220 row_number() over(order by (select null)) as n
				from sys.objects a
				cross join sys.objects b
				)
				insert into InsurancePolicies
				(
				CustomerID,
				InsuranceType,
				PremiumAmount,
				CoverageAmount
				)
				select
				((n - 1) % 1000) + 1,
				case n % 4
				when 0 then 'Life'
				when 1 then 'Health'
				when 2 then 'Auto'
				else 'Property'
				end,
				100 + (abs(checksum(newid())) % 2000),
				5000 + (abs(checksum(newid())) % 100000)
				from numbers;

--Claims

				insert into Claims
				(
				PolicyID,
				ClaimAmount,
				Status,
				FiledDate
				)
				select top 40
				PolicyID,
				500 + (abs(checksum(newid())) % 20000),
				case PolicyID % 3
				when 0 then 'Approved'
				when 1 then 'Pending'
				else 'Rejected'
				end,
				dateadd(day, -(PolicyID % 300), getdate())
				from InsurancePolicies
				order by PolicyID;

--Investments

				;with numbers as
				(
				select top 150 row_number() over(order by (select null)) as n
				from sys.objects a
				cross join sys.objects b
				)
				insert into Investments
				(
				CustomerID,
				InvestmentType,
				Amount,
				ROI,
				MaturityDate
				)
				select
				((n - 1) % 1000) + 1,
				case n % 4
				when 0 then 'Bond'
				when 1 then 'Mutual Fund'
				when 2 then 'Deposit'
				else 'Corporate Fund'
				end,
				1000 + (abs(checksum(newid())) % 50000),
				5 + (abs(checksum(newid())) % 11),
				dateadd(day, 180 + (n % 720), getdate())
				from numbers;


--StockTradingAccounts

					;with numbers as
				(
				select top 80 row_number() over(order by (select null)) as n
				from sys.objects a
				cross join sys.objects b
				)
				insert into StockTradingAccounts
				(
				CustomerID,
				BrokerageFirm,
				TotalInvested,
				CurrentValue
				)
				select
				((n - 1) % 1000) + 1,
				case n % 4
				when 0 then 'Freedom Broker'
				when 1 then 'Tashkent Invest'
				when 2 then 'Global Markets'
				else 'Capital Broker'
				end,
				2000 + (abs(checksum(newid())) % 80000),
				1500 + (abs(checksum(newid())) % 90000)
				from numbers;

--ForeignExchange

				;with numbers as
				(
				select top 250 row_number() over(order by (select null)) as n
				from sys.objects a
				cross join sys.objects b
				)
				insert into ForeignExchange
				(
				CustomerID,
				CurrencyPair,
				ExchangeRate,
				AmountExchanged
				)
				select
				((n - 1) % 1000) + 1,
				case n % 4
				when 0 then 'USD/UZS'
				when 1 then 'EUR/UZS'
				when 2 then 'RUB/UZS'
				else 'USD/EUR'
				end,
				case n % 4
				when 0 then 12650.50
				when 1 then 13780.25
				when 2 then 140.75
				else 0.92
				end,
				100 + (abs(checksum(newid())) % 20000)
				from numbers;

--Merchants

				;with numbers as
				(
				select top 120 row_number() over(order by (select null)) as n
				from sys.objects a
				cross join sys.objects b
				)
				insert into Merchants
				(
				MerchantName,
				Industry,
				Location,
				CustomerID
				)
				select
				'Merchant ' + cast(n as varchar),
				case n % 5
				when 0 then 'Retail'
				when 1 then 'Restaurant'
				when 2 then 'E-commerce'
				when 3 then 'Pharmacy'
				else 'Services'
				end,
				case n % 6
				when 0 then 'Tashkent'
				when 1 then 'Samarkand'
				when 2 then 'Bukhara'
				when 3 then 'Andijan'
				when 4 then 'Fergana'
				else 'Namangan'
				end,
				((n - 1) % 1000) + 1
				from numbers;

--MerchantTransactions

				;with numbers as
				(
				select top 500 row_number() over(order by (select null)) as n
				from sys.objects a
				cross join sys.objects b
				)
				insert into MerchantTransactions
				(
				MerchantID,
				Amount,
				PaymentMethod,
				TransactionDate
				)
				select
				((n - 1) % 120) + 1,
				50 + (abs(checksum(newid())) % 25000),
				case n % 4
				when 0 then 'POS'
				when 1 then 'QR'
				when 2 then 'Online'
				else 'Bank Transfer'
				end,
				dateadd(minute, -(n * 5 % 80000), getdate())
				from numbers;

--DebtCollection

				;with numbers as
				(
				select top 90 row_number() over(order by (select null)) as n
				from sys.objects a
				cross join sys.objects b
				)
				insert into DebtCollection
				(
				CustomerID,
				AmountDue,
				DueDate,
				CollectorAssigned
				)
				select
				((n - 1) % 500) + 1,
				500 + (abs(checksum(newid())) % 30000),
				dateadd(day, -(n % 180), getdate()),
				'Collector ' + cast(((n - 1) % 20) + 1 as varchar)
				from numbers;

--AML

				;with numbers as
				(
				select top 35 row_number() over(order by (select null)) as n
				from sys.objects a
				cross join sys.objects b
				)
				insert into AML
				(
				CustomerID,
				CaseType,
				Status,
				InvestigatorID
				)
				select
				((n - 1) % 1000) + 1,
				case n % 3
				when 0 then 'Suspicious Transfer'
				when 1 then 'High Cash Activity'
				else 'Unusual International Activity'
				end,
				case n % 3
				when 0 then 'Open'
				when 1 then 'Under Review'
				else 'Closed'
				end,
				((n - 1) % 50) + 1
				from numbers;

--RegulatoryReports

				;with numbers as
				(
				select top 40 row_number() over(order by (select null)) as n
				from sys.objects
				)
				insert into RegulatoryReports
				(
				ReportType,
				SubmissionDate
				)
				select
				case n % 4
				when 0 then 'Financial Report'
				when 1 then 'AML Report'
				when 2 then 'Risk Report'
				else 'Liquidity Report'
				end,
				dateadd(day, -(n * 15), getdate())
				from numbers;

--CyberSecurityIncidents

								;with numbers as
				(
				select top 20 row_number() over(order by (select null)) as n
				from sys.objects
				)
				insert into CyberSecurityIncidents
				(
				AffectedSystem,
				ReportedDate,
				ResolutionStatus
				)
				select
				case n % 4
				when 0 then 'Core Banking'
				when 1 then 'Mobile App'
				when 2 then 'Internet Banking'
				else 'Payment Gateway'
				end,
				dateadd(day, -(n * 11), getdate()),
				case n % 3
				when 0 then 'Resolved'
				when 1 then 'Investigating'
				else 'Open'
				end
				from numbers;


--Salaries

								;with numbers as
				(
				select top 500 row_number() over(order by (select null)) as n
				from sys.objects a
				cross join sys.objects b
				)
				insert into Salaries
				(
				EmployeeID,
				BaseSalary,
				Bonus,
				Deductions,
				PaymentDate
				)
				select
				((n - 1) % 250) + 1,
				4000 + (abs(checksum(newid())) % 12000),
				abs(checksum(newid())) % 2000,
				abs(checksum(newid())) % 800,
				dateadd(month, -(n % 12), getdate())
				from numbers;

--EmployeeAttendance

								;with numbers as
				(
				select top 2000 row_number() over(order by (select null)) as n
				from sys.objects a
				cross join sys.objects b
				)
				insert into EmployeeAttendance
				(
				EmployeeID,
				CheckInTime,
				CheckOutTime,
				TotalHours
				)
				select
				((n - 1) % 250) + 1,
				dateadd(hour, 9, cast(dateadd(day, -(n % 60), getdate()) as datetime)),
				dateadd(hour, 17 + (n % 3), cast(dateadd(day, -(n % 60), getdate()) as datetime)),
				8 + (n % 3)
				from numbers;




							--QUERIES--

--•	Top 3 Customers with the Highest Total Balance Across All Accounts 

SELECT  top 3 C.CustomerID, C.FullName, SUM(A.Balance) AS TotalBalance
FROM Accounts A
JOIN Customers C
ON A.CustomerID=C.CustomerID
GROUP BY C.CustomerID, C.FullName
order by TotalBalance desc


--•	Customers Who Have More Than One Active Loan

select c.CustomerID, c.FullName
from Customers c
join Loans l
on l.CustomerID=c.CustomerID
where l.Status='Active'
group by c.CustomerID, c.FullName
having count(l.LoanID)>1

--•	Transactions That Were Flagged as Fraudulent 

select t.*, f.RiskLevel
from Transactions t
join
 FraudDetection f
 on
 f.TransactionID=t.TransactionID

 --•	Total Loan Amount Issued Per Branch

 select b.BranchID, b.BranchName, sum(Amount) as SumLoanPerBranch
 from
 Loans l
 join
Accounts a
 on 
 a.CustomerID=l.
 join 
 Branches b
  on 
  b.BranchID=a.BranchID
  group by b.BranchID, b.BranchName

--•	Customers who made multiple large transactions (above $10,000) 
--within a short time frame (less than 1 hour apart)

select c.CustomerID, c.FullName
from Customers c
join Accounts a
on c.CustomerID = a.CustomerID
join Transactions t1
on a.AccountID = t1.AccountID
join Transactions t2
on t1.AccountID=t2.AccountID
where t1.Amount>10000 and 
t2.Amount>10000
and t1.TransactionID<t2.TransactionID
and
DATEDIFF(minute, t1.TransactionDate, t2.TransactionDate)< 60
group by c.CustomerID, c.FullName
having count(*)>=1


--•	Customers who have made transactions from different countries 
--within 10 minutes, a common red flag for fraud.

select 
from Transactions t

	select * from FraudDetection
	select * from Transactions
	select * from Customers
	select * from Accounts
	select * from Loans
	select * from Branches



							
	
	select * from RegulatoryReports
	select * from CyberSecurityIncidents
	select * from CreditCards
	
	select * from OnlineBankingUsers
	select * from MobileBankingTransactions
	select * from CreditScores
	select * from DebtCollection
	select * from KYC
	select * from AML
	select * from Investments
	select * from StockTradingAccounts
	select * from ForeignExchange
	select * from InsurancePolicies
	select * from CreditCardTransactions
	select * from LoanPayments
	select * from Claims
	select * from UserAccessLogs
	select * from Merchants
	select * from MerchantTransactions

	select * from Employees
	select * from Departments
	


	select * from Salaries
	select * from EmployeeAttendance
	select * from BillPayments 
	