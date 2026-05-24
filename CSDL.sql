create database Test_CSDL;
use Test_CSDL;

-- Bài 1
-- CREATE TABLE Class (
--     class_id VARCHAR(10) PRIMARY KEY,
--     class_name VARCHAR(100) NOT NULL,
--     school_year INT NOT NULL
-- );

-- CREATE TABLE Student (
--     student_id VARCHAR(10) PRIMARY KEY,
--     full_name VARCHAR(100) NOT NULL,
--     birth_date DATE,
--     class_id VARCHAR(10),

--     FOREIGN KEY (class_id) REFERENCES Class(class_id)
-- );

--  Bài 2
-- CREATE TABLE Student (
--     student_id VARCHAR(10) PRIMARY KEY,
--     full_name VARCHAR(100) NOT NULL
-- );

-- CREATE TABLE Subject (
--     subject_id VARCHAR(10) PRIMARY KEY,
--     subject_name VARCHAR(100) NOT NULL,
--     credits INT NOT NULL,

--     CHECK (credits > 0)
-- );

-- Bài 3
CREATE TABLE Student (
    student_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL
);

CREATE TABLE Subject (
    subject_id VARCHAR(10) PRIMARY KEY,
    subject_name VARCHAR(100) NOT NULL,
    credits INT NOT NULL,
    
    CHECK (credits > 0)
);

CREATE TABLE Enrollment (
    student_id VARCHAR(10),
    subject_id VARCHAR(10),
    enrollment_date DATE,

    PRIMARY KEY (student_id, subject_id),

    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (subject_id) REFERENCES Subject(subject_id)
);