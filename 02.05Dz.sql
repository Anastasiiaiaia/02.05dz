CREATE DATABASE Dz0205
USE Dz0205

CREATE TABLE Owners
(
    OwnerId INT PRIMARY KEY IDENTITY(1,1),
    FirstName NVARCHAR(70) NOT NULL,
    LastName NVARCHAR(70) NOT NULL,
    Phone VARCHAR(20)
);

CREATE TABLE Cars
(
    CarId INT PRIMARY KEY IDENTITY(1,1),
    Brand NVARCHAR(70) NOT NULL,
    Model NVARCHAR(70) NOT NULL,
    CarOwnerId INT,
    FOREIGN KEY (CarOwnerId)
    REFERENCES Owners(OwnerId)
);

CREATE TABLE CarTechnicalDetails
(
    CarId INT PRIMARY KEY,
    ProductionYear INT,
    Color NVARCHAR(30),
    EngineVolume DECIMAL(3,1),
    FOREIGN KEY (CarId)
    REFERENCES Cars(CarId)
);

CREATE TABLE OwnershipHistory
(
    StartDate DATE,
    EndDate DATE,
    OwnerId INT,
    CarId INT,
    FOREIGN KEY (OwnerId) REFERENCES Owners(OwnerId),
    FOREIGN KEY (CarId) REFERENCES Cars(CarId)
);

INSERT INTO Owners VALUES
('Ivan', 'Petrenko', '+380671111111'),
('Olena', 'Kovalenko', '+380672222222'),
('Andrii', 'Shevchenko', '+380673333333'),
('Mariia', 'Bondarenko', '+380674444444'),
('Oleh', 'Ivanenko', '+380675555555')

INSERT INTO Cars VALUES
('Toyota', 'Camry', 1),
('BMW', 'X5', 2),
('Audi', 'A4', 3),
('Volkswagen', 'Passat', 1),
('Ford', 'Focus', 4),
('Honda', 'Civic', 5)

INSERT INTO CarTechnicalDetails VALUES
(1, 2020, 'Black', 2.5),
(2, 2019, 'White', 3.0),
(3, 2021, 'Gray', 2.0),
(4, 2018, 'Blue', 1.8),
(5, 2022, 'Red', 1.5),
(6, 2023, 'Silver', 2.0)

INSERT INTO OwnershipHistory VALUES
('2025-03-15', NULL, 1, 1),
('2024-01-01', '2026-03-14', 2, 1),
('2025-05-10', NULL, 2, 2),
('2023-01-01', '2025-05-09', 3, 2),
('2024-07-01', NULL, 3, 3),
('2024-09-20', '2026-06-30', 1, 4),
('2026-01-12', NULL, 4, 5),
('2023-02-18', '2026-01-31', 5, 6)

SELECT * FROM Owners
SELECT * FROM Cars
SELECT * FROM CarTechnicalDetails
SELECT * FROM OwnershipHistory

SELECT
Cars.Brand,
Cars.Model,
Owners.FirstName,
Owners.LastName
FROM Cars
JOIN Owners
ON Cars.CarOwnerId = Owners.OwnerId


CREATE TABLE Departments
(
    DepartmentId INT PRIMARY KEY IDENTITY(1,1),
    DepartmentName NVARCHAR(70) NOT NULL,
    DepartmentHead NVARCHAR(70) NOT NULL,
    DepartmentLocation NVARCHAR(70) NOT NULL
)

CREATE TABLE Employees
(
    EmployeeId INT PRIMARY KEY IDENTITY(1,1),
    EmployeeName NVARCHAR(70) NOT NULL,
    BirthDate DATE NOT NULL,
    Position NVARCHAR(70) NOT NULL,
    DepartmentId INT NOT NULL,
    --у кожному відділі працює кілька співробітників - один до багатьох
    FOREIGN KEY (DepartmentId)
    REFERENCES Departments(DepartmentId)
)

CREATE TABLE Projects
(
    ProjectId INT PRIMARY KEY IDENTITY(1,1),
    ProjectName NVARCHAR(100) NOT NULL,
    StartDate DATE NOT NULL,
    EndDate DATE,
    DepartmentId INT NOT NULL,
     --кожен проект може бути запроваджений лише одним відділом - один до багатьох
    FOREIGN KEY (DepartmentId)
    REFERENCES Departments(DepartmentId)
)

CREATE TABLE EmployeeProjects
(
    EmployeeId INT NOT NULL,
    ProjectId INT NOT NULL,
    AssignmentDate DATE NOT NULL,
    --кожен співробітник може бути призначений на один або більше проектів - багато до багатьох
    FOREIGN KEY (EmployeeId)
    REFERENCES Employees(EmployeeId),
    FOREIGN KEY (ProjectId)
    REFERENCES Projects(ProjectId)
)

INSERT INTO Departments VALUES
('IT Department', 'Ivan Petrenko', 'Kyiv'),
('Marketing Department', 'Olena Kovalenko', 'Lviv'),
('Finance Department', 'Andrii Shevchenko', 'Odesa'),
('HR Department', 'Mariia Bondarenko', 'Kharkiv')

INSERT INTO Employees VALUES
('Oleksandr Ivanov', '1995-03-12', 'Software Developer', 1),
('Kateryna Melnyk', '1998-07-25', 'QA Engineer', 1),
('Dmytro Bondar', '1990-11-10', 'Marketing Specialist', 2),
('Iryna Tkachenko', '1992-05-18', 'Accountant', 3),
('Volodymyr Koval', '1989-09-02', 'HR Manager', 4),
('Anna Shevchenko', '1997-12-15', 'Business Analyst', 1)

INSERT INTO Projects VALUES
('CRM System', '2025-01-01', '2025-12-31', 1),
('Online Store', '2025-02-01', '2025-10-31', 1),
('Advertising Campaign', '2025-03-01', '2025-08-31', 2),
('Budget Planning', '2025-01-15', '2025-06-30', 3),
('Recruitment Platform', '2025-04-01', '2025-11-30', 4)

INSERT INTO EmployeeProjects VALUES
(1, 1, '2025-01-01'),
(1, 2, '2025-02-01'),
(2, 1, '2025-01-05'),
(2, 2, '2025-02-10'),
(3, 3, '2025-03-01'),
(4, 4, '2025-01-15'),
(5, 5, '2025-04-01'),
(6, 1, '2025-01-10'),
(6, 2, '2025-02-15')

SELECT * FROM Departments
SELECT * FROM Employees
SELECT * FROM Projects
SELECT * FROM EmployeeProjects
