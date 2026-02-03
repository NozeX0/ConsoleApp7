USE Academy;
GO

DROP TABLE IF EXISTS Teachers;
DROP TABLE IF EXISTS Groups;
DROP TABLE IF EXISTS Departments;
DROP TABLE IF EXISTS Faculties;
GO


CREATE TABLE Faculties
(
    Id INT IDENTITY PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL
);

CREATE TABLE Departments
(
    Id INT IDENTITY PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL,
    Financing MONEY NOT NULL DEFAULT 0
);

CREATE TABLE Groups
(
    Id INT IDENTITY PRIMARY KEY,
    Name NVARCHAR(10) NOT NULL UNIQUE,
    Rating INT NOT NULL,
    Year INT NOT NULL
);

CREATE TABLE Teachers
(
    Id INT IDENTITY PRIMARY KEY,
    Name NVARCHAR(50) NOT NULL,
    Surname NVARCHAR(50) NOT NULL,
    Salary MONEY NOT NULL,
    Premium MONEY DEFAULT 0,
    EmploymentDate DATE NOT NULL
);

INSERT INTO Faculties (Name) VALUES 
(N'Комп’ютерні науки'),
(N'Математика'),
(N'Фізика'),
(N'Хімія'),
(N'Біологія');

INSERT INTO Departments (Name, Financing) VALUES
(N'Програмування', 50000),
(N'Алгебра', 30000),
(N'Механіка', 40000),
(N'Органічна хімія', 35000),
(N'Генетика', 45000);

INSERT INTO Groups (Name, Rating, Year) VALUES
(N'CS-101', 5, 1),
(N'CS-102', 4, 1),
(N'MATH-201', 3, 2),
(N'MATH-202', 4, 2),
(N'PHY-301', 5, 3),
(N'PHY-302', 3, 3),
(N'CHEM-401', 4, 4),
(N'BIO-501', 5, 5);

INSERT INTO Teachers (Name, Surname, Salary, Premium, EmploymentDate) VALUES
(N'Іван', N'Іваненко', 20000, 5000, '2021-09-01'),
(N'Марія', N'Петрівна', 22000, 0, '2020-01-15'),
(N'Олексій', N'Сидоров', 25000, 2000, '2019-05-20'),
(N'Аліна', N'Ковальчук', 18000, 1500, '2022-03-10'),
(N'Тарас', N'Мельник', 24000, 3000, '2018-08-12'),
(N'Наталя', N'Бондар', 21000, 0, '2020-11-05'),
(N'Віталій', N'Шевченко', 23000, 2500, '2017-07-19'),
(N'Олена', N'Климчук', 20000, 1000, '2021-06-21');

SELECT Name, Financing, Id
FROM Departments;

SELECT 
    Name AS [Group Name],
    Rating AS [Group Rating]
FROM Groups;

SELECT 
    Surname,
    Salary * 100 / Premium AS [Salary to Premium %],
    Salary * 100 / (Salary + Premium) AS [Salary to Total %]
FROM Teachers
WHERE Premium > 0;

SELECT 
    'The dean of faculty ' + Name + ' is UNKNOWN.' AS Info
FROM Faculties;

SELECT Surname
FROM Teachers
WHERE Salary > 1050;

SELECT Name
FROM Departments
WHERE Financing < 11000 OR Financing > 25000;

SELECT Name
FROM Faculties
WHERE Name <> N'Комп’ютерні науки';

SELECT Surname, N'Викладач' AS Position
FROM Teachers;

SELECT Surname, Salary, Premium
FROM Teachers
WHERE Premium BETWEEN 160 AND 550;

SELECT Surname, Salary
FROM Teachers;

SELECT Surname, EmploymentDate
FROM Teachers
WHERE EmploymentDate < '2000-01-01';

SELECT Name AS [Name of Department]
FROM Departments
WHERE Name < 'Software Development';

SELECT Surname
FROM Teachers
WHERE Salary + Premium <= 1200;

SELECT Name
FROM Groups
WHERE Year = 5 AND Rating BETWEEN 2 AND 4;

SELECT Surname
FROM Teachers
WHERE Salary < 550 OR Premium < 200;
