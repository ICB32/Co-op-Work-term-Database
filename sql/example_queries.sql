-- Query 1:
-- Display all approved positions that are currently open for students to apply to, including employer and wage.

SELECT p.positionID, p.jobtitle, e.organizationName,
       p.wage, p.semester
FROM Positions p
JOIN Employer e ON p.employerID = e.employerID
WHERE p.postingStatus = 'Approved'
AND p.positionStatus = 'Open';


-- Query 2:
-- Allow students to search approved and open positions by job title. This example searches for Network jobs.

SELECT p.positionID, p.jobtitle, e.organizationName,
       p.wage, p.semester
FROM Positions p
JOIN Employer e ON p.employerID = e.employerID
WHERE p.jobtitle LIKE '%Network%'
AND p.postingStatus = 'Approved'
AND p.positionStatus = 'Open';


-- Query 3:
-- Display all applications submitted by Colby Jacobs, including their application and interview statuses.

SELECT s.name, p.jobtitle, a.applicationDate,
       a.applicationStatus, a.interviewStatus
FROM Applications a
JOIN Student s ON a.studentID = s.studentID
JOIN Positions p ON a.positionID = p.positionID
WHERE s.studentID = 20197795;


-- Query 4:
-- Allow Ian Barnes to view his work-term information, including dates, evaluation, and completion status.

SELECT s.name, p.jobtitle, w.startDate, w.endDate,
       w.evaluationStatus, w.completionStatus
FROM WorkTerms w
JOIN Student s ON w.studentID = s.studentID
JOIN Positions p ON w.positionID = p.positionID
WHERE s.studentID = 20190518;

-- Query 5:
-- Allow Barnes Tech to create a new job posting. New postings must be approved by a coordinator.

INSERT INTO Positions
(positionID, employerID, wage, jobtitle, semester,
 postingDate, postingStatus, positionStatus)
VALUES
(175, 949, 25.50, 'Robotics Technician',
 'Winter 2027', '2026-11-10', 'Pending', 'Open');


-- Query 6:
-- Allow Barnes Tech to update the wage of its newly created Robotics Technician position.

UPDATE Positions
SET wage = 27.00
WHERE positionID = 175
AND employerID = 949;


-- Query 7:
-- Allow Atlantic Tech Solutions to view all students who applied to its available positions.

SELECT e.organizationName, p.jobtitle,
       s.name, a.applicationDate,
       a.applicationStatus, a.interviewStatus
FROM Applications a
JOIN Student s ON a.studentID = s.studentID
JOIN Positions p ON a.positionID = p.positionID
JOIN Employer e ON p.employerID = e.employerID
WHERE e.employerID = 134;


-- Query 8:
-- Allow Harbour Data Systems to update Colby Jacobs' application after an interview and record a job offer.

UPDATE Applications a
JOIN Positions p ON a.positionID = p.positionID
SET a.applicationStatus = 'Offered',
    a.interviewStatus = 'Completed'
WHERE a.applicationID = 1003
AND p.employerID = 743;

-- Query 9:
-- Display all job postings that are waiting for approval from a co-op coordinator.

SELECT p.positionID, p.jobtitle,
       e.organizationName, p.postingDate,
       p.postingStatus
FROM Positions p
JOIN Employer e ON p.employerID = e.employerID
WHERE p.postingStatus = 'Pending';


-- Query 10:
-- Allow a coordinator to approve Barnes Tech's Junior Engineer position (position 156).

UPDATE Positions
SET postingStatus = 'Approved'
WHERE positionID = 156
AND postingStatus = 'Pending';


-- Query 11:
-- Display students who have not completed their work terms, along with their assigned coordinators.

SELECT s.studentID, s.name AS studentName,
       p.jobtitle, c.name AS coordinatorName,
       w.endDate, w.completionStatus
FROM WorkTerms w
JOIN Student s ON w.studentID = s.studentID
JOIN Positions p ON w.positionID = p.positionID
JOIN CoopCoordinator c ON w.coordinatorID = c.coordinatorID
WHERE w.completionStatus <> 'Completed';


-- Query 12:
-- Allow a coordinator to reassign Brian Ellsworth's work term from John Doe to Jane Doe.

UPDATE WorkTerms
SET coordinatorID = 32
WHERE worktermID = 201
AND coordinatorID = 31;

-- Query 13:
-- Generate a report showing how many different employers posted positions during each semester.

SELECT p.semester,
       COUNT(DISTINCT p.employerID) AS participatingEmployers
FROM Positions p
GROUP BY p.semester
ORDER BY p.semester;


-- Query 14:
-- Generate a student placement report. A student is considered placed if they have at least one record in the WorkTerms table.

SELECT
    COUNT(DISTINCT w.studentID) AS placedStudents,
    (SELECT COUNT(*) FROM Student) AS totalStudents,
    ROUND(
        COUNT(DISTINCT w.studentID) * 100.0 /
        NULLIF((SELECT COUNT(*) FROM Student), 0),
        2
    ) AS placementRate
FROM WorkTerms w;


-- Query 15:
-- Generate a report showing the total number of job positions posted during each semester.

SELECT semester,
       COUNT(positionID) AS totalPositions
FROM Positions
GROUP BY semester
ORDER BY semester;


-- Query 16:
-- Generate a report showing the number of approved positions that are filled or unfilled.

SELECT
    SUM(CASE
        WHEN positionStatus = 'Filled'
        THEN 1 ELSE 0
    END) AS filledPositions,

    SUM(CASE
        WHEN positionStatus <> 'Filled'
        THEN 1 ELSE 0
    END) AS unfilledPositions

FROM Positions
WHERE postingStatus = 'Approved';