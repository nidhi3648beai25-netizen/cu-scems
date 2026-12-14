
-- =========================================================
-- CHITKARA UNIVERSITY STUDENT CLUB AND EVENT MANAGEMENT SYSTEM
-- CU-SCEMS
-- COMPLETE DBMS PROJECT SQL FILE
-- =========================================================


-- =========================================================
-- PART 1: DATABASE CREATION
-- =========================================================

CREATE DATABASE IF NOT EXISTS CU_SCEMS;

USE CU_SCEMS;


-- =========================================================
-- PART 2: TABLE CREATION
-- =========================================================

CREATE TABLE Department (
    Department_ID INT AUTO_INCREMENT PRIMARY KEY,
    Department_Name VARCHAR(100) NOT NULL UNIQUE
);


CREATE TABLE Student (
    Student_ID INT AUTO_INCREMENT PRIMARY KEY,
    First_Name VARCHAR(50) NOT NULL,
    Last_Name VARCHAR(50),
    Email VARCHAR(100) NOT NULL UNIQUE,
    Gender VARCHAR(10) NOT NULL,
    Study_Year TINYINT NOT NULL,
    Date_of_Birth DATE NOT NULL,
    Department_ID INT NOT NULL,

    CHECK (Gender IN ('Male', 'Female', 'Other')),
    CHECK (Study_Year BETWEEN 1 AND 5),

    FOREIGN KEY (Department_ID)
    REFERENCES Department(Department_ID)
    ON DELETE RESTRICT
);


CREATE TABLE Student_Phone (
    Student_ID INT NOT NULL,
    Phone_Number VARCHAR(15) NOT NULL,

    PRIMARY KEY (Student_ID, Phone_Number),

    FOREIGN KEY (Student_ID)
    REFERENCES Student(Student_ID)
    ON DELETE CASCADE
);


CREATE TABLE Club (
    Club_ID INT AUTO_INCREMENT PRIMARY KEY,
    Club_Name VARCHAR(100) NOT NULL UNIQUE,
    Club_Type VARCHAR(50) NOT NULL,
    Establishment_Year SMALLINT NOT NULL,
    Status VARCHAR(10) NOT NULL DEFAULT 'Active',

    CHECK (Establishment_Year BETWEEN 1990 AND 2100),
    CHECK (Status IN ('Active', 'Inactive'))
);


CREATE TABLE Membership (
    Membership_ID INT AUTO_INCREMENT PRIMARY KEY,
    Student_ID INT NOT NULL,
    Club_ID INT NOT NULL,
    Join_Date DATE NOT NULL,
    Role VARCHAR(30) NOT NULL DEFAULT 'Member',
    Status VARCHAR(10) NOT NULL DEFAULT 'Active',

    UNIQUE (Student_ID, Club_ID),

    CHECK (Status IN ('Active', 'Inactive', 'Suspended')),

    FOREIGN KEY (Student_ID)
    REFERENCES Student(Student_ID)
    ON DELETE CASCADE,

    FOREIGN KEY (Club_ID)
    REFERENCES Club(Club_ID)
    ON DELETE CASCADE
);


CREATE TABLE Organizer (
    Organizer_ID INT AUTO_INCREMENT PRIMARY KEY,
    Organizer_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    Phone VARCHAR(15) NOT NULL
);


CREATE TABLE Venue (
    Venue_ID INT AUTO_INCREMENT PRIMARY KEY,
    Venue_Name VARCHAR(100) NOT NULL UNIQUE,
    Location VARCHAR(150) NOT NULL,
    Capacity INT NOT NULL,

    CHECK (Capacity > 0)
);


CREATE TABLE Event (
    Event_ID INT AUTO_INCREMENT PRIMARY KEY,
    Event_Name VARCHAR(150) NOT NULL,
    Event_Type VARCHAR(50) NOT NULL,
    Event_Date DATE NOT NULL,
    Start_Time TIME NOT NULL,
    End_Time TIME NOT NULL,
    Capacity INT NOT NULL,
    Status VARCHAR(15) NOT NULL DEFAULT 'Upcoming',
    Registration_Fee DECIMAL(8,2) NOT NULL DEFAULT 0.00,
    Registration_Open BOOLEAN NOT NULL DEFAULT TRUE,
    Club_ID INT NOT NULL,
    Organizer_ID INT NOT NULL,
    Venue_ID INT NOT NULL,

    CHECK (Capacity > 0),
    CHECK (Registration_Fee >= 0),
    CHECK (Status IN ('Upcoming', 'Ongoing', 'Completed', 'Cancelled')),
    CHECK (End_Time > Start_Time),

    FOREIGN KEY (Club_ID)
    REFERENCES Club(Club_ID),

    FOREIGN KEY (Organizer_ID)
    REFERENCES Organizer(Organizer_ID),

    FOREIGN KEY (Venue_ID)
    REFERENCES Venue(Venue_ID)
);


CREATE TABLE Registration (
    Registration_ID INT AUTO_INCREMENT PRIMARY KEY,
    Student_ID INT NOT NULL,
    Event_ID INT NOT NULL,
    Registration_Date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    Registration_Status VARCHAR(10) NOT NULL DEFAULT 'Pending',

    UNIQUE (Student_ID, Event_ID),

    CHECK (Registration_Status IN ('Pending', 'Confirmed', 'Cancelled')),

    FOREIGN KEY (Student_ID)
    REFERENCES Student(Student_ID)
    ON DELETE CASCADE,

    FOREIGN KEY (Event_ID)
    REFERENCES Event(Event_ID)
    ON DELETE CASCADE
);


CREATE TABLE Attendance (
    Attendance_ID INT AUTO_INCREMENT PRIMARY KEY,
    Student_ID INT NOT NULL,
    Event_ID INT NOT NULL,
    Attendance_Date DATE NOT NULL,
    Attendance_Status VARCHAR(10) NOT NULL DEFAULT 'Present',

    UNIQUE (Student_ID, Event_ID),

    CHECK (Attendance_Status IN ('Present', 'Absent')),

    FOREIGN KEY (Student_ID, Event_ID)
    REFERENCES Registration(Student_ID, Event_ID)
    ON DELETE CASCADE
);


CREATE TABLE Payment (
    Payment_ID INT AUTO_INCREMENT PRIMARY KEY,
    Registration_ID INT NOT NULL UNIQUE,
    Amount DECIMAL(8,2) NOT NULL,
    Payment_Date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    Payment_Method VARCHAR(15) NOT NULL,
    Payment_Status VARCHAR(10) NOT NULL DEFAULT 'Pending',

    CHECK (Amount >= 0),
    CHECK (Payment_Method IN ('Cash', 'UPI', 'Card', 'Net Banking')),
    CHECK (Payment_Status IN ('Pending', 'Paid', 'Failed', 'Refunded')),

    FOREIGN KEY (Registration_ID)
    REFERENCES Registration(Registration_ID)
);


CREATE TABLE Certificate (
    Certificate_ID INT AUTO_INCREMENT PRIMARY KEY,
    Student_ID INT NOT NULL,
    Event_ID INT NOT NULL,
    Certificate_Type VARCHAR(30) NOT NULL,
    Issue_Date DATE NOT NULL,

    UNIQUE (Student_ID, Event_ID, Certificate_Type),

    FOREIGN KEY (Student_ID)
    REFERENCES Student(Student_ID),

    FOREIGN KEY (Event_ID)
    REFERENCES Event(Event_ID)
);


CREATE TABLE Sponsor (
    Sponsor_ID INT AUTO_INCREMENT PRIMARY KEY,
    Sponsor_Name VARCHAR(100) NOT NULL UNIQUE,
    Contact_Email VARCHAR(100) NOT NULL
);


CREATE TABLE Event_Sponsorship (
    Sponsor_ID INT NOT NULL,
    Event_ID INT NOT NULL,
    Sponsorship_Amount DECIMAL(10,2) NOT NULL,
    Sponsorship_Date DATE NOT NULL,
    Sponsorship_Type VARCHAR(15) NOT NULL,

    PRIMARY KEY (Sponsor_ID, Event_ID),

    CHECK (Sponsorship_Amount >= 0),
    CHECK (Sponsorship_Type IN ('Cash', 'In-Kind', 'Media', 'Other')),

    FOREIGN KEY (Sponsor_ID)
    REFERENCES Sponsor(Sponsor_ID),

    FOREIGN KEY (Event_ID)
    REFERENCES Event(Event_ID)
);


-- =========================================================
-- PART 3: INSERT SAMPLE RECORDS
-- =========================================================

INSERT INTO Department VALUES
(1, 'Computer Science and Engineering'),
(2, 'Electronics and Communication Engineering'),
(3, 'Chitkara Business School');


INSERT INTO Student VALUES
(101, 'Aarav', 'Sharma', 'aarav.sharma@chitkara.edu.in',
 'Male', 2, '2005-04-12', 1),

(102, 'Diya', 'Verma', 'diya.verma@chitkara.edu.in',
 'Female', 3, '2004-09-23', 1),

(103, 'Kabir', 'Mehta', 'kabir.mehta@chitkara.edu.in',
 'Male', 2, '2005-01-18', 2),

(104, 'Ananya', 'Gupta', 'ananya.gupta@chitkara.edu.in',
 'Female', 1, '2006-07-05', 3);


INSERT INTO Student_Phone VALUES
(101, '+919876543210'),
(101, '+919123456789'),
(102, '+919815012345'),
(103, '+919872098765'),
(104, '+919988776655');


INSERT INTO Club VALUES
(1, 'CSI Student Chapter', 'Technical', 2012, 'Active'),
(2, 'ACM Student Chapter', 'Technical', 2015, 'Active'),
(3, 'Chitkara Toastmasters', 'Literary', 2016, 'Active');


INSERT INTO Membership VALUES
(1, 101, 1, '2025-08-10', 'Technical Lead', 'Active'),
(2, 102, 1, '2024-08-15', 'President', 'Active'),
(3, 102, 2, '2025-01-20', 'Member', 'Active'),
(4, 103, 3, '2025-09-01', 'Secretary', 'Active');


INSERT INTO Organizer VALUES
(1, 'Dr. Rajeev Kumar', 'rajeev.kumar@chitkara.edu.in', '+919814011122'),
(2, 'Prof. Neha Bansal', 'neha.bansal@chitkara.edu.in', '+919814033344');


INSERT INTO Venue VALUES
(1, 'Exploratorium Auditorium', 'Academic Block A, Ground Floor', 450),
(2, 'Turing Seminar Hall', 'Turing Block, 2nd Floor', 150);


INSERT INTO Event VALUES
(1, 'HackIndia 2026', 'Hackathon', '2026-03-15',
 '09:00:00', '17:00:00', 200, 'Completed', 250.00,
 FALSE, 1, 1, 1),

(2, 'AI & Cloud Bootcamp', 'Workshop', '2026-04-10',
 '10:00:00', '14:00:00', 120, 'Completed', 0.00,
 FALSE, 2, 1, 2),

(3, 'Youth Leadership Summit', 'Conference', '2026-05-20',
 '11:00:00', '16:00:00', 300, 'Upcoming', 100.00,
 TRUE, 3, 2, 1);


INSERT INTO Registration VALUES
(1, 101, 1, '2026-03-01 10:15:00', 'Confirmed'),
(2, 102, 1, '2026-03-02 14:30:00', 'Confirmed'),
(3, 103, 2, '2026-04-02 09:45:00', 'Confirmed'),
(4, 104, 3, '2026-05-05 16:20:00', 'Pending');


INSERT INTO Attendance VALUES
(1, 101, 1, '2026-03-15', 'Present'),
(2, 102, 1, '2026-03-15', 'Present'),
(3, 103, 2, '2026-04-10', 'Present');


INSERT INTO Payment VALUES
(1, 1, 250.00, '2026-03-01 10:18:00', 'UPI', 'Paid'),
(2, 2, 250.00, '2026-03-02 14:35:00', 'Card', 'Paid');


INSERT INTO Certificate VALUES
(1, 101, 1, 'Winner', '2026-03-16'),
(2, 102, 1, 'Volunteer', '2026-03-16'),
(3, 103, 2, 'Participation', '2026-04-11');


INSERT INTO Sponsor VALUES
(1, 'TechMahindra Campus Connect', 'campus@techmahindra.com'),
(2, 'GitHub Education India', 'education@github.com');


INSERT INTO Event_Sponsorship VALUES
(1, 1, 50000.00, '2026-02-20', 'Cash'),
(2, 1, 25000.00, '2026-02-25', 'In-Kind'),
(2, 2, 15000.00, '2026-03-28', 'Media');


-- =========================================================
-- PART 4: BASIC SQL QUERIES
-- =========================================================

-- Display all tables
SHOW TABLES;

-- Display all students
SELECT * FROM Student;

-- Display all clubs
SELECT * FROM Club;

-- Display all events
SELECT * FROM Event;

-- Display all memberships
SELECT * FROM Membership;

-- Display all registrations
SELECT * FROM Registration;

-- Display students belonging to CSE department
SELECT *
FROM Student
WHERE Department_ID = 1;

-- Display active clubs
SELECT *
FROM Club
WHERE Status = 'Active';

-- Display confirmed registrations
SELECT *
FROM Registration
WHERE Registration_Status = 'Confirmed';


-- =========================================================
-- PART 5: JOIN QUERIES
-- =========================================================

-- Student and department details
SELECT
    S.Student_ID,
    S.First_Name,
    S.Last_Name,
    D.Department_Name
FROM Student S
JOIN Department D
ON S.Department_ID = D.Department_ID;


-- Student club membership details
SELECT
    M.Membership_ID,
    S.Student_ID,
    CONCAT(S.First_Name, ' ', S.Last_Name) AS Student_Name,
    D.Department_Name,
    C.Club_Name,
    M.Role,
    M.Status AS Membership_Status
FROM Membership M
JOIN Student S
ON M.Student_ID = S.Student_ID
JOIN Department D
ON S.Department_ID = D.Department_ID
JOIN Club C
ON M.Club_ID = C.Club_ID;


-- Event registration details
SELECT
    R.Registration_ID,
    CONCAT(S.First_Name, ' ', S.Last_Name) AS Student_Name,
    E.Event_Name,
    V.Venue_Name,
    R.Registration_Status
FROM Registration R
JOIN Student S
ON R.Student_ID = S.Student_ID
JOIN Event E
ON R.Event_ID = E.Event_ID
JOIN Venue V
ON E.Venue_ID = V.Venue_ID;


-- Total sponsorship per event
SELECT
    E.Event_Name,
    SUM(ES.Sponsorship_Amount) AS Total_Sponsorship
FROM Event_Sponsorship ES
JOIN Event E
ON ES.Event_ID = E.Event_ID
GROUP BY E.Event_Name;


-- Total paid fees
SELECT SUM(Amount) AS Total_Paid_Fees
FROM Payment
WHERE Payment_Status = 'Paid';


-- =========================================================
-- PART 6: CURSOR PROGRAM 1
-- Club Membership Summary
-- =========================================================

DELIMITER //

CREATE PROCEDURE ClubMembershipSummary()
BEGIN
    DECLARE v_done INT DEFAULT 0;
    DECLARE v_club_id INT;
    DECLARE v_club_name VARCHAR(100);
    DECLARE v_total INT;

    DECLARE cur_club CURSOR FOR
        SELECT Club_ID, Club_Name
        FROM Club;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_done = 1;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        DROP TEMPORARY TABLE IF EXISTS Club_Report;
        RESIGNAL;
    END;

    DROP TEMPORARY TABLE IF EXISTS Club_Report;

    CREATE TEMPORARY TABLE Club_Report
    (
        Club_ID INT,
        Club_Name VARCHAR(100),
        Active_Members INT
    );

    OPEN cur_club;

    club_loop: LOOP

        FETCH cur_club
        INTO v_club_id, v_club_name;

        IF v_done = 1 THEN
            LEAVE club_loop;
        END IF;

        SELECT COUNT(*)
        INTO v_total
        FROM Membership
        WHERE Club_ID = v_club_id
        AND Status = 'Active';

        INSERT INTO Club_Report
        VALUES (v_club_id, v_club_name, v_total);

    END LOOP;

    CLOSE cur_club;

    SELECT * FROM Club_Report;

    DROP TEMPORARY TABLE Club_Report;

END //

DELIMITER ;


-- Execute cursor 1
CALL ClubMembershipSummary();


-- =========================================================
-- PART 7: CURSOR PROGRAM 2
-- Event Registration Summary
-- =========================================================

DELIMITER //

CREATE PROCEDURE EventRegistrationSummary()
BEGIN
    DECLARE v_done INT DEFAULT 0;
    DECLARE v_event_id INT;
    DECLARE v_event_name VARCHAR(150);
    DECLARE v_capacity INT;
    DECLARE v_registered INT;

    DECLARE cur_event CURSOR FOR
        SELECT
            Event_ID,
            Event_Name,
            Capacity,
            (
                SELECT COUNT(*)
                FROM Registration R
                WHERE R.Event_ID = E.Event_ID
                AND R.Registration_Status = 'Confirmed'
            )
        FROM Event E;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_done = 1;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        DROP TEMPORARY TABLE IF EXISTS Event_Report;
        RESIGNAL;
    END;

    DROP TEMPORARY TABLE IF EXISTS Event_Report;

    CREATE TEMPORARY TABLE Event_Report
    (
        Event_ID INT,
        Event_Name VARCHAR(150),
        Confirmed_Registrations INT,
        Available_Seats INT
    );

    OPEN cur_event;

    event_loop: LOOP

        FETCH cur_event
        INTO v_event_id, v_event_name, v_capacity, v_registered;

        IF v_done = 1 THEN
            LEAVE event_loop;
        END IF;

        INSERT INTO Event_Report
        VALUES
        (
            v_event_id,
            v_event_name,
            v_registered,
            v_capacity - v_registered
        );

    END LOOP;

    CLOSE cur_event;

    SELECT * FROM Event_Report;

    DROP TEMPORARY TABLE Event_Report;

END //

DELIMITER ;


-- Execute cursor 2
CALL EventRegistrationSummary();


-- =========================================================
-- PART 8: STORED PROCEDURE 1
-- Add Club Membership
-- =========================================================

DELIMITER //

CREATE PROCEDURE AddClubMembership
(
    IN p_student_id INT,
    IN p_club_id INT,
    IN p_role VARCHAR(30),
    OUT p_message VARCHAR(100)
)
BEGIN
    DECLARE v_student INT DEFAULT 0;
    DECLARE v_club INT DEFAULT 0;

    DECLARE EXIT HANDLER FOR 1062
        SET p_message = 'Student is already a member of this club';

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
        SET p_message = 'Error while adding membership';

    SELECT COUNT(*)
    INTO v_student
    FROM Student
    WHERE Student_ID = p_student_id;

    SELECT COUNT(*)
    INTO v_club
    FROM Club
    WHERE Club_ID = p_club_id
    AND Status = 'Active';

    IF v_student = 0 THEN

        SET p_message = 'Student does not exist';

    ELSEIF v_club = 0 THEN

        SET p_message = 'Club does not exist or is inactive';

    ELSE

        INSERT INTO Membership
        (
            Student_ID,
            Club_ID,
            Join_Date,
            Role,
            Status
        )
        VALUES
        (
            p_student_id,
            p_club_id,
            CURDATE(),
            p_role,
            'Active'
        );

        SET p_message = 'Membership added successfully';

    END IF;

END //

DELIMITER ;


-- Execute procedure 1
CALL AddClubMembership(104, 1, 'Member', @msg);

SELECT @msg AS Message;


-- =========================================================
-- PART 9: STORED PROCEDURE 2
-- Record Event Payment
-- =========================================================

DELIMITER //

CREATE PROCEDURE RecordEventPayment
(
    IN p_registration_id INT,
    IN p_amount DECIMAL(8,2),
    IN p_method VARCHAR(15),
    OUT p_message VARCHAR(100)
)
BEGIN
    DECLARE v_fee DECIMAL(8,2) DEFAULT NULL;
    DECLARE v_status VARCHAR(10);

    DECLARE EXIT HANDLER FOR 1062
        SET p_message = 'Payment already exists for this registration';

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
        SET p_message = 'Error while recording payment';

    SELECT E.Registration_Fee, R.Registration_Status
    INTO v_fee, v_status
    FROM Registration R
    JOIN Event E
    ON R.Event_ID = E.Event_ID
    WHERE R.Registration_ID = p_registration_id;

    IF v_fee IS NULL THEN

        SET p_message = 'Invalid registration ID';

    ELSEIF v_status <> 'Confirmed' THEN

        SET p_message = 'Registration is not confirmed';

    ELSEIF v_fee <= 0 THEN

        SET p_message = 'Payment is not required for this event';

    ELSEIF p_amount <> v_fee THEN

        SET p_message = 'Payment amount does not match event fee';

    ELSE

        INSERT INTO Payment
        (
            Registration_ID,
            Amount,
            Payment_Date,
            Payment_Method,
            Payment_Status
        )
        VALUES
        (
            p_registration_id,
            p_amount,
            NOW(),
            p_method,
            'Paid'
        );

        SET p_message = 'Payment recorded successfully';

    END IF;

END //

DELIMITER ;


-- Execute procedure 2
CALL RecordEventPayment(3, 0.00, 'UPI', @msg);

SELECT @msg AS Message;


-- =========================================================
-- PART 10: FUNCTION 1
-- Calculate Available Event Seats
-- =========================================================

DELIMITER //

CREATE FUNCTION CalculateAvailableSeats
(
    p_event_id INT
)
RETURNS INT
READS SQL DATA
BEGIN

    DECLARE v_capacity INT DEFAULT 0;
    DECLARE v_registered INT DEFAULT 0;
    DECLARE v_exists INT DEFAULT 0;
    DECLARE v_error INT DEFAULT 0;

    DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
        SET v_error = 1;

    SELECT COUNT(*)
    INTO v_exists
    FROM Event
    WHERE Event_ID = p_event_id;

    IF v_error = 1 OR v_exists = 0 THEN
        RETURN -1;
    END IF;

    SELECT Capacity
    INTO v_capacity
    FROM Event
    WHERE Event_ID = p_event_id;

    SELECT COUNT(*)
    INTO v_registered
    FROM Registration
    WHERE Event_ID = p_event_id
    AND Registration_Status = 'Confirmed';

    IF v_error = 1 THEN
        RETURN -1;
    END IF;

    RETURN v_capacity - v_registered;

END //

DELIMITER ;


-- Execute function 1
SELECT CalculateAvailableSeats(1) AS Available_Seats;


-- =========================================================
-- PART 11: FUNCTION 2
-- Calculate Student Payment
-- =========================================================

DELIMITER //

CREATE FUNCTION CalculateStudentPayment
(
    p_student_id INT
)
RETURNS DECIMAL(10,2)
READS SQL DATA
BEGIN

    DECLARE v_total DECIMAL(10,2) DEFAULT 0.00;
    DECLARE v_exists INT DEFAULT 0;
    DECLARE v_error INT DEFAULT 0;

    DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
        SET v_error = 1;

    SELECT COUNT(*)
    INTO v_exists
    FROM Student
    WHERE Student_ID = p_student_id;

    IF v_error = 1 OR v_exists = 0 THEN
        RETURN -1.00;
    END IF;

    SELECT COALESCE(SUM(P.Amount), 0.00)
    INTO v_total
    FROM Payment P
    JOIN Registration R
    ON P.Registration_ID = R.Registration_ID
    WHERE R.Student_ID = p_student_id
    AND P.Payment_Status = 'Paid';

    IF v_error = 1 THEN
        RETURN -1.00;
    END IF;

    RETURN v_total;

END //

DELIMITER ;


-- Execute function 2
SELECT CalculateStudentPayment(101) AS Total_Payment;


-- =========================================================
-- PART 12: TRIGGER 1
-- Validate Event Registration
-- =========================================================

DELIMITER //

CREATE TRIGGER ValidateEventRegistration
BEFORE INSERT ON Registration
FOR EACH ROW
BEGIN

    DECLARE v_status VARCHAR(15);
    DECLARE v_open BOOLEAN;
    DECLARE v_capacity INT;
    DECLARE v_registered INT;
    DECLARE v_duplicate INT;

    SELECT Status, Registration_Open, Capacity
    INTO v_status, v_open, v_capacity
    FROM Event
    WHERE Event_ID = NEW.Event_ID;

    IF v_status = 'Cancelled' THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Cannot register for a cancelled event';

    END IF;

    IF v_open = FALSE THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Event registration is closed';

    END IF;

    SELECT COUNT(*)
    INTO v_duplicate
    FROM Registration
    WHERE Student_ID = NEW.Student_ID
    AND Event_ID = NEW.Event_ID;

    IF v_duplicate > 0 THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Student already registered for this event';

    END IF;

    SELECT COUNT(*)
    INTO v_registered
    FROM Registration
    WHERE Event_ID = NEW.Event_ID
    AND Registration_Status IN ('Confirmed', 'Pending');

    IF v_registered >= v_capacity THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Event registration capacity is full';

    END IF;

END //

DELIMITER ;


-- =========================================================
-- PART 13: TRIGGER 2
-- Validate Event Payment
-- =========================================================

DELIMITER //

CREATE TRIGGER ValidateEventPayment
BEFORE INSERT ON Payment
FOR EACH ROW
BEGIN

    DECLARE v_fee DECIMAL(8,2) DEFAULT NULL;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_fee = NULL;

    SELECT E.Registration_Fee
    INTO v_fee
    FROM Registration R
    JOIN Event E
    ON R.Event_ID = E.Event_ID
    WHERE R.Registration_ID = NEW.Registration_ID;

    IF v_fee IS NULL THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid registration for payment';

    ELSEIF v_fee <= 0 THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Payment is not required for free events';

    ELSEIF NEW.Amount <> v_fee THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Payment amount does not match event fee';

    END IF;

END //

DELIMITER ;


-- =========================================================
-- PART 14: FINAL VERIFICATION
-- =========================================================

SHOW TABLES;

SELECT * FROM Department;
SELECT * FROM Student;
SELECT * FROM Student_Phone;
SELECT * FROM Club;
SELECT * FROM Membership;
SELECT * FROM Organizer;
SELECT * FROM Venue;
SELECT * FROM Event;
SELECT * FROM Registration;
SELECT * FROM Attendance;
SELECT * FROM Payment;
SELECT * FROM Certificate;
SELECT * FROM Sponsor;
SELECT * FROM Event_Sponsorship;

-- Check available seats
SELECT CalculateAvailableSeats(1);

-- Check student payment
SELECT CalculateStudentPayment(101);

-- Check club membership summary
CALL ClubMembershipSummary();

-- Check event registration summary
CALL EventRegistrationSummary();
