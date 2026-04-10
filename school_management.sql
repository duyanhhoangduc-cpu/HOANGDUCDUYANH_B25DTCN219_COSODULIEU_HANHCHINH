DROP TABLE IF EXISTS Enrollment;
DROP TABLE IF EXISTS Student;
DROP TABLE IF EXISTS Subject;
DROP TABLE IF EXISTS Class;

CREATE TABLE Class (
    class_id VARCHAR(10) PRIMARY KEY,
    class_name VARCHAR(100) NOT NULL,
    school_year VARCHAR(20) NOT NULL
);

CREATE TABLE Student (
    student_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    birth_date DATE,
    class_id VARCHAR(10),

    FOREIGN KEY (class_id) REFERENCES Class(class_id)
        ON DELETE SET NULL
        ON UPDATE CASCADE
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
    enroll_date DATE,

    PRIMARY KEY (student_id, subject_id),

    FOREIGN KEY (student_id) REFERENCES Student(student_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    FOREIGN KEY (subject_id) REFERENCES Subject(subject_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

INSERT INTO Class VALUES 
('C01', 'CNTT 1', '2024-2025'),
('C02', 'CNTT 2', '2024-2025');

INSERT INTO Student VALUES
('SV01', 'Nguyen Van A', '2003-01-01', 'C01'),
('SV02', 'Tran Thi B', '2003-05-10', 'C01'),
('SV03', 'Le Van C', '2002-09-20', 'C02');

INSERT INTO Subject VALUES
('MH01', 'Lap trinh C', 3),
('MH02', 'Co so du lieu', 4),
('MH03', 'Mang may tinh', 3);

INSERT INTO Enrollment VALUES
('SV01', 'MH01', '2025-03-01'),
('SV01', 'MH02', '2025-03-02'),
('SV02', 'MH01', '2025-03-01'),
('SV03', 'MH03', '2025-03-05');