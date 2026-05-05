drop database if exists patients_system;
create database patients_system;
USE patients_system;

CREATE TABLE Departments (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(100)
);

CREATE TABLE Patients (
    Patient_ID INT AUTO_INCREMENT PRIMARY KEY,
    Full_Name VARCHAR(100) NOT NULL,
    Phone VARCHAR(20) NOT NULL,
    Age INT,
    Address VARCHAR(255)
);

CREATE TABLE Invoices (
    Invoice_ID INT PRIMARY KEY,
    Patient_ID INT,
    Dept_ID INT,
    Amount DECIMAL(10, 2),
    FOREIGN KEY (Dept_ID) REFERENCES Departments(Dept_ID),
    FOREIGN KEY (Patient_ID) REFERENCES Patients(Patient_ID)
);

INSERT INTO Departments VALUES (1, 'Nội'), (2, 'Ngoại');

INSERT INTO Patients (Patient_ID, Full_Name, Phone, Age, Address) VALUES 
(1, 'Nguyễn Văn A', '0901234567', 30, 'Hà Nội'),
(2, 'Trần Thị B', '0907654321', 25, 'TP.HCM'),
(3, 'Lê Văn C', '0901112223', 45, 'Đà Nẵng');

INSERT INTO Invoices VALUES 
(101, 1, 1, 500.00), 
(102, 2, 1, 300.00), 
(103, 3, 2, 1000.00);

CREATE OR REPLACE VIEW Department_Revenue_View AS
SELECT 
    d.Dept_Name AS 'Tên Khoa',
    COUNT(DISTINCT i.Patient_ID) AS 'Tổng số bệnh nhân',
    SUM(i.Amount) AS 'Tổng doanh thu'
FROM Departments d
LEFT JOIN Invoices i ON d.Dept_ID = i.Dept_ID
GROUP BY d.Dept_ID, d.Dept_Name;

SELECT * FROM Department_Revenue_View;

-- update sẽ lỗi bởi view dùng hàm gộp sum, count và cả group by
UPDATE Department_Revenue_View 
SET `Tổng doanh thu` = 2000.00 
WHERE `Tên Khoa` = 'Nội';