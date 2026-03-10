
USE library_db;

CREATE TABLE book_stock (
    id INT PRIMARY KEY AUTO_INCREMENT,
    book_name VARCHAR(100) NOT NULL,
    department VARCHAR(50) NOT NULL,
    stock INT NOT NULL
);
INSERT INTO book_stock (book_name, department, stock) VALUES
-- COMMERCE GROUP (Shared 100)
('Income Tax', 'COMMERCE', 100),
('Corporate Accounting', 'COMMERCE', 100),
('Marketing', 'COMMERCE', 100),
('Financial Management', 'COMMERCE', 100),
('Business Law', 'COMMERCE', 100),
-- BCA
('Java', 'BCA', 50),
('DBMS', 'BCA', 50),
('Data Structures', 'BCA', 50),
('Operating System', 'BCA', 50),
('Web Technology', 'BCA', 50),
-- BSC CS
('Python', 'BSC', 50),
('Computer Networks', 'BSC', 50),
('Software Engineering', 'BSC', 50),
('Artificial Intelligence', 'BSC', 50),
('Cloud Computing', 'BSC', 50),
-- MBA
('HRM', 'MBA', 50),
('Marketing Management', 'MBA', 50),
('Finance Management', 'MBA', 50),
('Operations', 'MBA', 50),
('Business Analytics', 'MBA', 50),
-- MCA
('Advanced Java', 'MCA', 50),
('Machine Learning', 'MCA', 50),
('Data Mining', 'MCA', 50),
('Big Data', 'MCA', 50),
('Cyber Security', 'MCA', 50);
CREATE TABLE student_registration (
    id INT AUTO_INCREMENT PRIMARY KEY,
    roll_no VARCHAR(10) UNIQUE,
    student_name VARCHAR(50),
    department VARCHAR(20),
    year VARCHAR(10),
    hod_name VARCHAR(50),
    book1 VARCHAR(50),
    book2 VARCHAR(50),
    book3 VARCHAR(50)
);

CREATE TABLE book_issue (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id VARCHAR(20),
    student_name VARCHAR(50),
    department VARCHAR(30),
    year VARCHAR(10),
    hod_name VARCHAR(50),
    book_name VARCHAR(100),
    issue_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

alter table book_issue add slot_no Int;

Select*from book_issue;
Select*from book_stock;
select*from student_registration;