CREATE DATABASE IF NOT EXISTS CoopDB CHARACTER SET utf8mb4;
USE CoopDB;
CREATE TABLE Student (
    studentID INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    contactInfo VARCHAR(255) NOT NULL,
    GPA DECIMAL(3,2) NOT NULL,
    year INT NOT NULL,
    program VARCHAR(255) NOT NULL,
    requiredTerms INT NOT NULL DEFAULT 1 CHECK (requiredTerms >= 0),

    CONSTRAINT chk_student_gpa 
        CHECK (GPA BETWEEN 0 AND 4.00),
    CONSTRAINT chk_student_year 
        CHECK (year BETWEEN 1 AND 3)
);


CREATE TABLE Employer (
    employerID INT PRIMARY KEY AUTO_INCREMENT,
    contactInfo VARCHAR(250) NOT NULL,
    organizationName VARCHAR(100) NOT NULL,
    industrySector VARCHAR(100) NOT NULL,
    contactPerson VARCHAR(100) NOT NULL,
    employerStatus ENUM('Past','Current','Potential') NOT NULL DEFAULT 'Current'
);


CREATE TABLE CoopCoordinator (
    coordinatorID INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    contactInfo VARCHAR(255) NOT NULL,
    locations VARCHAR(255) NOT NULL,
    officeLocations VARCHAR(150) NOT NULL
);


CREATE TABLE Positions ( 
    positionID INT PRIMARY KEY AUTO_INCREMENT,
    employerID INT NOT NULL,
    wage DECIMAL(8,2) NOT NULL,
    jobtitle VARCHAR(150) NOT NULL,
    semester VARCHAR(20) NOT NULL,
    postingDate DATE NOT NULL,
    location VARCHAR(150) NOT NULL DEFAULT 'Not specified',
    jobType VARCHAR(100) NOT NULL DEFAULT 'Not specified',
    openings INT NOT NULL DEFAULT 1 CHECK (openings > 0),
    reviewedBy INT NULL,
    FOREIGN KEY (reviewedBy) REFERENCES CoopCoordinator(coordinatorID),

    postingStatus ENUM('Pending','Approved','Rejected') NOT NULL DEFAULT 'Pending',
    positionStatus ENUM('Open','Filled','Closed','Cancelled') NOT NULL DEFAULT 'Open',

    CONSTRAINT chk_position_wage CHECK (wage >= 0),
    CONSTRAINT fk_position_employer 
        FOREIGN KEY (employerID)
        REFERENCES Employer(employerID)
);


CREATE TABLE Applications (
    applicationID INT PRIMARY KEY AUTO_INCREMENT, 
    studentID INT NOT NULL,
    applicationDate DATE NOT NULL,
    positionID INT NOT NULL,
    resume VARCHAR(255) NOT NULL,

    applicationStatus ENUM('Submitted','Under Review','Interviewing','Offered','Hired','Rejected') NOT NULL DEFAULT 'Submitted', 
    interviewStatus ENUM ('Not Scheduled','Scheduled','Completed','Not Required') NOT NULL DEFAULT 'Not Scheduled',

    CONSTRAINT uq_application_student_position UNIQUE (studentID, positionID),
    CONSTRAINT fk_application_student 
        FOREIGN KEY (studentID) 
        REFERENCES Student(studentID),

    CONSTRAINT fk_application_postion
        FOREIGN KEY (positionID) 
        REFERENCES Positions(positionID)        
);


CREATE TABLE WorkTerms (
    worktermID INT PRIMARY KEY AUTO_INCREMENT,
    studentID INT NOT NULL,
    positionID INT NOT NULL,
    coordinatorID INT NOT NULL,
    startdate DATE NOT NULL,
    enddate DATE NOT NULL,

    evaluationStatus ENUM('Pending','Passed','Failed') NOT NULL DEFAULT 'Pending',
    completionStatus ENUM('Not Started','In Progress','Completed','Incomplete')
        NOT NULL DEFAULT 'Not Started',

    CONSTRAINT chk_workterm_dates CHECK (endDate >= startDate),
    CONSTRAINT uq_workterm_student_position UNIQUE (studentID, positionID),
    CONSTRAINT fk_workterm_student 
        FOREIGN KEY (studentID)
        REFERENCES Student(studentID),
        
    CONSTRAINT fk_workterm_position 
        FOREIGN KEY (positionID)
        REFERENCES Positions(positionID),

    CONSTRAINT fk_workterm_coordinator 
        FOREIGN KEY (coordinatorID)
        REFERENCES CoopCoordinator(coordinatorID)
);


INSERT INTO Student (studentID, name, contactInfo, GPA, year, program) VALUES
(20190518, 'Ian Barnes', 'ian.barnes18@ed.cna.nl.ca', 0.42, 3, 'Computing Systems Engineering Technology'),
(20197795, 'Colby Jacobs','colby.jacob78@ec.cna.nl.ca', 0.85, 3, 'Computing Systems Engineering Technology'),
(20158393, 'Brian Ellsworth', 'brian.ellsworth93@ed.cna.nl.ca', 0.67, 3, 'Computing Systems Engineering Technology'),
(20000001, 'Clark Clarkson', 'clark.clarkson99@ed.cna.nl.ca', 4.00, 2, 'Computing Systems Engineering Technology'),
(20000002, 'Creative Nameson', 'creative.nameson55@ged.cna.nl.ca', 2.00, 3, 'Computing Systems Engineering Technology');

INSERT INTO Employer (employerID, contactInfo, organizationName, industrySector, contactPerson) VALUES
(134, 'careers@gmail.com', 'Atlantic Tech Solutions', 'Software', 'Dana Reid'),
(743, 'jobs@gmail.com', 'Harbour Data Systems', 'Data Analytics', 'Alex Grant'),
(824, 'hr@gmail.com', 'Northstar Networks', 'Networking', 'Taylor White'),
(949, 'hiringcomm@gmail.com', 'Barnes Tech', 'Robotics', 'Ian C Barnes');

INSERT INTO CoopCoordinator (coordinatorID, name, contactInfo, locations, officeLocations) VALUES
(31, 'John Doe', '555-123-4567', 'Ridge Road', 'Room C211'),
(32, 'Jane Doe', 'jane.doe@fake.ed.cna.nl.ca', 'Prince Philip Drive', 'Room A123');

INSERT INTO Positions (positionID, employerID, wage, jobtitle, semester, postingDate, postingStatus, positionStatus) VALUES
(124, 824, 24.50, 'Network Technician', 'Summer 2026', '2026-02-15', 'Approved', 'Filled'),
(111, 134, 22.50, 'Junior Software Developer', 'Fall 2026', '2026-07-11', 'Approved', 'Filled'),
(174, 743, 21.50, 'Network Technician', 'Winter 2027', '2026-11-13', 'Approved', 'Open'),
(156, 949, 26.50, 'Junior Engineer', 'Winter 2027', '2026-11-09', 'Pending', 'Open');

INSERT INTO Applications (applicationID, studentID, applicationDate, positionID, resume, applicationStatus, interviewStatus) VALUES
(1001, 20190518, '2026-03-03', 124, 'IanB_resume.pdf', 'Hired', 'Completed'),
(1002, 20158393, '2026-08-19', 111, 'BrianE_resume.pdf', 'Hired', 'Completed'),
(1003, 20197795, '2026-10-20', 174, 'ColbyJ_resume.pdf', 'Interviewing', 'Scheduled');

INSERT INTO WorkTerms (worktermID, studentID, positionID, coordinatorID, startDate, endDate, evaluationStatus, completionStatus) VALUES
(203, 20190518, 124, 32, '2026-05-04', '2027-04-21', 'Passed', 'Completed'),
(201, 20158393, 111, 31, '2026-09-01', '2026-12-18', 'Pending', 'In Progress');
-- Demonstration values for attributes absent from the original schema.
UPDATE Positions SET location='St. John''s',jobType='Networking' WHERE positionID IN (124,174);
UPDATE Positions SET location='Mount Pearl',jobType='Software' WHERE positionID=111;
UPDATE Positions SET location='St. John''s',jobType='Engineering' WHERE positionID=156;
