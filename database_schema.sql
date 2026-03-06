-- Create database
CREATE DATABASE IF NOT EXISTS faculty_analyzer;
USE faculty_analyzer;

-- 1. Departments Table
CREATE TABLE departments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT
);

-- 2. HOD Table
CREATE TABLE hod (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    department_id INT NOT NULL UNIQUE,
    FOREIGN KEY (department_id) REFERENCES departments(id) ON DELETE CASCADE
);

-- 3. Faculty Table
CREATE TABLE faculty (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    department_id INT NOT NULL,
    experience INT DEFAULT 0,
    publications INT DEFAULT 0,
    FOREIGN KEY (department_id) REFERENCES departments(id) ON DELETE CASCADE
);

-- 4. Students Table
CREATE TABLE students (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    department_id INT NOT NULL,
    enrollment_year INT NOT NULL,
    FOREIGN KEY (department_id) REFERENCES departments(id) ON DELETE CASCADE
);

-- 5. Feedback Table
CREATE TABLE feedback (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    faculty_id INT NOT NULL,
    teaching_quality INT NOT NULL CHECK (teaching_quality BETWEEN 1 AND 5),
    subject_knowledge INT NOT NULL CHECK (subject_knowledge BETWEEN 1 AND 5),
    communication INT NOT NULL CHECK (communication BETWEEN 1 AND 5),
    punctuality INT NOT NULL CHECK (punctuality BETWEEN 1 AND 5),
    doubt_clarification INT NOT NULL CHECK (doubt_clarification BETWEEN 1 AND 5),
    comment TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES students(id) ON DELETE CASCADE,
    FOREIGN KEY (faculty_id) REFERENCES faculty(id) ON DELETE CASCADE
);

-- 6. Performance Scores Table
CREATE TABLE performance_scores (
    id INT AUTO_INCREMENT PRIMARY KEY,
    faculty_id INT NOT NULL UNIQUE,
    overall_score DECIMAL(5,2) NOT NULL,
    predicted_score DECIMAL(5,2),
    rank_in_department INT,
    overall_rank INT,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (faculty_id) REFERENCES faculty(id) ON DELETE CASCADE
);

-- ==========================================
-- Example Data for Testing
-- ==========================================

-- Insert Departments
INSERT INTO departments (name, description) VALUES
('Computer Science', 'Computer Science and Engineering'),
('Mechanical Engineering', 'Mechanical and Manufacturing');

-- Insert HODs
INSERT INTO hod (name, email, password, department_id) VALUES
('Dr. Alan Turing', 'alan.turing@univ.edu', '$2a$10$hashedpassword1', 1),
('Dr. Henry Ford', 'henry.ford@univ.edu', '$2a$10$hashedpassword2', 2);

-- Insert Faculty
INSERT INTO faculty (name, email, password, department_id, experience, publications) VALUES
('Prof. Ada Lovelace', 'ada.lovelace@univ.edu', '$2a$10$hashedpassword3', 1, 10, 15),
('Prof. Grace Hopper', 'grace.hopper@univ.edu', '$2a$10$hashedpassword4', 1, 8, 12),
('Prof. Nikola Tesla', 'nikola.tesla@univ.edu', '$2a$10$hashedpassword5', 2, 12, 20);

-- Insert Students
INSERT INTO students (name, email, password, department_id, enrollment_year) VALUES
('Alice Smith', 'alice@student.univ.edu', '$2a$10$hashedpassword6', 1, 2023),
('Bob Johnson', 'bob@student.univ.edu', '$2a$10$hashedpassword7', 1, 2023),
('Charlie Brown', 'charlie@student.univ.edu', '$2a$10$hashedpassword8', 2, 2022);

-- Insert Feedback
INSERT INTO feedback (student_id, faculty_id, teaching_quality, subject_knowledge, communication, punctuality, doubt_clarification, comment) VALUES
(1, 1, 5, 5, 4, 5, 5, 'Excellent professor, explains concepts very clearly.'),
(2, 1, 4, 5, 4, 4, 4, 'Very knowledgeable but sometimes goes too fast.'),
(1, 2, 3, 4, 3, 5, 3, 'Good at grading, but classes can be a bit dry.'),
(3, 3, 5, 5, 5, 5, 5, 'An absolute genius. Inspiring lectures.');

-- Insert Performance Scores
INSERT INTO performance_scores (faculty_id, overall_score, predicted_score, rank_in_department, overall_rank) VALUES
(1, 4.60, 4.65, 1, 2),
(2, 3.60, 3.70, 2, 3),
(3, 5.00, 4.90, 1, 1);
