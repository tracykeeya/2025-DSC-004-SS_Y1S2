--- creating the database
CREATE DATABASE MySql_database;

---Selecting the database
USE MySql_database;



---creating the table Students---
CREATE TABLE Students (
StudentName VARCHAR(20),
StudentID INT PRIMARY KEY,
Birthdate DATE,
Year DATE,
MobileNo INT
);



INSERT INTO Students(StudentName,StudentID,Birthdate,Year, MobileNo)
VALUES
('Jane',235,'12-1-1987','Y1S2',0722245321),
('Nicholas',26,'22-7-2002','Y1S1',0720458674),
('Cyrus',1,'15-6-1989','Y2S1',070421345),
('Neema',2,'29-11-2008','Y2S1',0733876987),
('Caroline',3,'18-10-2002','Y1S1',07322568448),
('Judith',29,'17-6-2003','Y4S2',0711234567),
('Grace',127,'14-1-2000','Y1S2',0733765987);


SELECT * FROM Students;


DROP TABLE Finance;

---creating the table finance---
CREATE TABLE Finance (
StudentID INT,
FOREIGN KEY (StudentID)
REFERENCES Students(StudentID),
Tuition_Fee INT,
Administration_Fee INT,
Exams_Fee INT,
Medical_Fee INT
);



INSERT INTO Finance(StudentID,Tuition_Fee,Administration_Fee, Exams_Fee,Medical_Fee)
VALUES
(235,30000,5000,3000,4000),
(26,40000,5000,2000,4000),
(1,34000,5000,3000,4000),
(2,23000,5000,3000,4000),
(3,20000,5000,3000,4000),
(29,35000,5000,2000,4000),
(127,28000,5000,3000,4000);

SELECT * FROM Finance;
SELECT Students.StudentName,
       Students.StudentID,
       Students.Year,
       Finance.Tuition_Fee
FROM Students
JOIN Finance
ON Students.StudentID = Finance.StudentID
WHERE Students.Year = 'Y1S1';

---changing the student name 

UPDATE Students
SET StudentName = 'Nelson'
WHERE studentID = 26;
