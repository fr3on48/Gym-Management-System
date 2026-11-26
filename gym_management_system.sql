USE gym_mangement;

CREATE TABLE members ()    
	member_id INT AUTO_INCREMENT PRIMARY KEY,
	first_name VARCHAR(50),
	last_name VARCHAR(50),
	phone VARCHAR(20),
	email VARCHAR(100),
	join_date DATE,
	date_of_birth DATE
);

CREATE TABLE membership_plans ()    
plan_id INT AUTO_INCREMENT PRIMARY KEY,
plan_name VARCHAR(50),
duration_months INT,
price DECIMAL(10,2),
description VARCHAR(255)
);

CREATE TABLE trainers ()    
trainer_id INT AUTO_INCREMENT PRIMARY KEY,
first_name VARCHAR(50),
last_name VARCHAR(50),
phone VARCHAR(20),
email VARCHAR(100),
specialization VARCHAR(100),
hire_date DATE
);

CREATE TABLE memberships ()   
membership_id INT AUTO_INCREMENT PRIMARY KEY,
member_id INT,
plan_id INT,
start_date DATE,
end_date DATE,
status VARCHAR(20),
FOREIGN KEY (member_id) REFERENCES members(member_id),
FOREIGN KEY (plan_id) REFERENCES membership_plans(plan_id)
);

CREATE TABLE payments ()    
payment_id INT AUTO_INCREMENT PRIMARY KEY,
membership_id INT,
amount DECIMAL(10,2),
payment_date DATE, 
payment_method VARCHAR(30),
FOREIGN KEY (membership_id) REFERENCES memberships(membership_id)
);

CREATE TABLE training_sessions ()   
session_id INT AUTO_INCREMENT PRIMARY KEY,
member_id INT,
trainer_id INT, 
session_date DATE,   
start_time TIME,
end_time TIME,   
status VARCHAR(20),
FOREIGN KEY (member_id) REFERENCES members(member_id),
FOREIGN KEY (trainer_id) REFERENCES trainers(trainer_id)
);

INSERT INTO members
(first_name, last_name, phone, email, join_date, date_of_birth)
VALUES
('AHMED', 'ALI', '01512345678', 'ahmed.ali@email.com', '2026-10-05', '2004-03-19'),
('omar', 'hassan', '0152345142', 'omarhassan@email.com', '2026-10-07', '2003-06-12'),
('yousef', 'mohammed', '0156637382', 'yousefmohammed@gmail.com', '2026-10-10', '2002-11-25'),
('karim', 'ibrahim', '0157382999', 'karim.ibrahim@email.com', '2026-10-02', '2005-01-15'),
('adam', 'mahmoud', '01758658797', 'adam.mahmoud@email.com', '2026-10-15', '2001-08-20');

INSERT INTO membership_plans
(plan_name, duration_months, price, description)
VALUES
('Monthly', 1, 600.00, 'one month'),
('Quarterly', 3, 1650.00, 'three months'),
('Semi-Annual', 6, 3000.00, 'six months'),
('Annual', 12, 5400.00, 'one year');

INSERT INTO trainers
(first_name, last_name, phone, email, specialization, hire_date)
VALUES
('MOHAMED', 'HASSAN', '0155627637', 'mohammed828@email.com', 'bodybuilding', '2024-01-10'),
('Ahmed', 'ibrahim', '0109383839', 'ahmed123@email.com', 'fitness', '2024-03-15'),
('omar', 'khaled', '017363637', 'yasser273@email.com', 'boxing', '2024-06-01'),
('Mohstafa', 'ali', '0173637732', 'mostafa882@gmail.com', 'weight loss', '2025-02-01');

INSERT INTO memberships
(member_id, plan_id, start_date, end_date, status)
VALUES
(1, 1, '2026-10-05', '2026-11-04', 'active'),
(2, 3, '2026-10-07', '2027-04-06', 'active'),
(3, 2, '2026-10-10', '2027-01-10', 'active'),
(4, 4, '2026-10-12', '2027-10-11', 'active'),
(5, 1, '2026-10-15', '2026-11-14', 'active');

INSERT INTO payments
(membership_id, amount, payment_date, payment_method)
VALUES
(1, 600.00, '2026-10-05', 'CASH'),
(2, 3000.00, '2026-10-09', 'CREDIT CARD'),
(3, 1650.00, '2026-10-10', 'CASH'),
(4, 5400.00, '2026-10-15', 'CASH'),
(5, 600.00, '2026-10-20', 'CREDIT CARD');

INSERT INTO training_sessions
(member_id, trainer_id, session_date, start_time, end_time, status)
VALUES
(1, 1, '2026-11-14', '10:00:00', '11:00:00', 'SCHEDULED'),
(2, 2, '2026-11-14', '12:00:00', '13:00:00', 'SCHEDULED'),
(3, 3, '2026-11-15', '14:00:00', '15:00:00', 'SCHEDULED'),
(4, 4, '2026-11-15', '16:00:00', '17:00:00', 'SCHEDULED'),
(5, 1, '2026-11-16', '18:00:00', '19:00:00', 'SCHEDULED');

SELECT * 
FROM members;

SELECT * 
FROM membership_plans;

SELECT * 
FROM memberships;

SELECT * 
FROM trainers;
SELECT * 
FROM payments;

SELECT * 
FROM training_sessions;

SELECT first_name, last_name 
FROM members;

SELECT plan_name, duration_months, price 
FROM membership_plans;

SELECT membership_id, member_id, plan_id 
FROM memberships;

SELECT session_id, member_id, trainer_id, session_date 
FROM training_sessions;

SELECT payment_id, membership_id, amount, payment_method 
FROM payments;

SELECT * 
FROM members 
WHERE phone IS NULL;

SELECT * 
FROM members 
WHERE phone IS NOT NULL;

SELECT COUNT(phone) 
FROM members;

SELECT * 
FROM members 
WHERE member_id > 2; 

SELECT * 
FROM members
WHERE member_id > 1 AND first_name = 'omar';

SELECT * 
FROM members
WHERE first_name = 'omar' OR first_name = 'adam';

SELECT * 
FROM members
WHERE NOT first_name = 'AHMED';

SELECT * 
FROM members
WHERE first_name IN ('omar', 'adam', 'karim');

SELECT * 
FROM members
WHERE first_name LIKE 'A%';

SELECT * 
FROM members
WHERE email LIKE '%gmail.com';

SELECT * 
FROM members
WHERE first_name LIKE '____';

SELECT * 
FROM membership_plans
WHERE price BETWEEN 1000 AND 3500;

SELECT * 
FROM membership_plans
WHERE price <> 600;

SELECT * 
FROM members
WHERE join_date > '2026-10-10';

-- UPDATE AND DELETE

UPDATE members
SET phone = '01511111111'
WHERE member_id = 1;

SELECT * FROM members WHERE member_id = 1;
UPDATE members
SET phone = '01512345678'
WHERE member_id = 1;

-- example: deleting this member may fail because other tables refer to them

-- ORDER BY

SELECT * FROM members
ORDER BY first_name ASC;

SELECT * FROM members
ORDER BY join_date DESC; 
-- DISTINCT

SELECT DISTINCT plan_id FROM memberships;
SELECT DISTINCT payment_method FROM payments; 
-- AGGREGATE FUNCTIONS

SELECT COUNT(*) AS total_members FROM members;

SELECT SUM(amount) AS total_revenue FROM payments; 

SELECT AVG(amount) AS average_payment FROM payments; 

SELECT MIN(amount) AS lowest_payment,
       MAX(amount) AS highest_payment
FROM payments;

-- GROUP BY
       
SELECT plan_id, COUNT(*) AS total_members
FROM memberships
GROUP BY plan_id;

SELECT status, COUNT(*) AS total_memberships
FROM memberships
GROUP BY status;
       
SELECT payment_method, SUM(amount) AS total_revenue
FROM payments
GROUP BY payment_method;
       
SELECT membership_id, SUM(amount) AS total_paid
FROM payments
GROUP BY membership_id;

-- HAVING
       
SELECT plan_id, COUNT(*) AS total_members
FROM memberships
GROUP BY plan_id
HAVING COUNT(*) > 1;
       
       
SELECT payment_method, SUM(amount) AS total_revenue
FROM payments
GROUP BY payment_method
HAVING SUM(amount) > 1000;
       
-- INNER JOIN
       
SELECT
	members.member_id,
	members.first_name,
	members.last_name,
	memberships.membership_id,
	memberships.status
FROM members
INNER JOIN memberships
ON members.member_id = memberships.member_id;
SELECT
    members.first_name,
    members.last_name,
    membership_plans.plan_name,
    membership_plans.price
FROM members
INNER JOIN memberships
ON members.member_id = memberships.member_id
INNER JOIN membership_plans
ON memberships.plan_id = membership_plans.plan_id;

SELECT
members.first_name,
members.last_name,
trainers.first_name AS trainer_first_name,
trainers.last_name AS trainer_last_name,
training_sessions.session_date,
training_sessions.start_time

FROM training_sessions
INNER JOIN members
ON training_sessions.member_id = members.member_id
INNER JOIN trainers
ON training_sessions.trainer_id = trainers.trainer_id;


SELECT
	members.first_name,
	members.last_name,
	payments.amount,
	payments.payment_date,
	payments.payment_method

FROM members
INNER JOIN memberships
ON members.member_id = memberships.member_id
INNER JOIN payments
ON memberships.membership_id = payments.membership_id;

-- LEFT JOIN
   
SELECT
	members.member_id,
	members.first_name,
	members.last_name,
	memberships.membership_id
     
FROM members
LEFT JOIN memberships
ON members.member_id = memberships.member_id;
          

SELECT
	trainers.first_name,
	trainers.last_name,
	training_sessions.session_id,
	training_sessions.session_date

FROM trainers
LEFT JOIN training_sessions
ON trainers.trainer_id = training_sessions.trainer_id;


SELECT
	members.first_name,
	members.last_name,
	payments.amount
FROM members
LEFT JOIN memberships
ON members.member_id = memberships.member_id
LEFT JOIN payments
ON memberships.membership_id = payments.membership_id;
   
SELECT
members.member_id,
members.first_name,
members.last_name
FROM members
LEFT JOIN memberships
ON members.member_id = memberships.member_id
WHERE memberships.membership_id IS NULL;

 -- RIGHT JOIN
                           
SELECT
	members.first_name,
	members.last_name,     
	memberships.membership_id

FROM members
RIGHT JOIN memberships
ON members.member_id = memberships.member_id;

SELECT
	trainers.first_name,
	trainers.last_name,
	training_sessions.session_id
FROM trainers
RIGHT JOIN training_sessions
ON trainers.trainer_id = training_sessions.trainer_id;

-- UNION AND UNION ALL
                                           
SELECT first_name, last_name FROM members
UNION 
SELECT first_name, last_name FROM trainers;
SELECT first_name, last_name FROM members
UNION ALL
SELECT first_name, last_name FROM trainers;

-- INTERSECT AND EXCEPT
                                           
SELECT member_id FROM memberships
INTERSECT SELECT member_id FROM training_sessions;
SELECT member_id FROM members
EXCEPT
SELECT member_id FROM memberships;

-- SUBQUERIES
                                           
SELECT *
FROM membership_plans
WHERE price > (    
	SELECT AVG(price)
    FROM membership_plans
);
 

SELECT *
FROM members
WHERE member_id IN (   
	SELECT member_id
	FROM memberships
);
                                           
SELECT *
FROM payments
WHERE amount > (
	SELECT AVG(amount)   
	FROM payments
);
                                           
SELECT *
FROM members
WHERE member_id IN ( 
    SELECT member_id
    FROM training_sessions
    WHERE trainer_id = 1
);
                                           
-- STRING FUNCTIONS
                                           
SELECT UPPER(first_name) FROM members;
SELECT LOWER(first_name) FROM members;
SELECT LENGTH(first_name) FROM members;

SELECT CONCAT(first_name, ' ', last_name) AS full_name
FROM members;

SELECT SUBSTRING(first_name, 1, 3)
FROM members;

SELECT TRIM(payment_method)
FROM payments;

-- DATE FUNCTIONS
                                           
SELECT NOW();
SELECT CURDATE();
SELECT YEAR(join_date) FROM members;
SELECT MONTH(join_date) FROM members;
SELECT DAY(join_date) FROM members; 
   

SELECT
    first_name,
    last_name,
    DATEDIFF(end_date, start_date) AS membership_days
    FROM members
    INNER JOIN memberships
    ON members.member_id = memberships.member_id;

-- NUMERICAL FUNCTIONS
                                                   
SELECT ABS(-100);
SELECT ROUND(1650.456, 2);
SELECT CEIL(1650.25);
SELECT FLOOR(1650.75);
SELECT MOD(10, 3);
SELECT SQRT(625);
                                                   
-- ALIAS
   
SELECT
   first_name AS member_first_name,   
   last_name AS member_last_name
FROM members;


SELECT
    membership_id AS ID,
    amount AS payment_amount
FROM payments;


SELECT
     m.first_name,
     m.last_name,
     ms.status
FROM members AS m
INNER JOIN memberships AS ms
ON m.member_id = ms.member_id;
             
-- IF AND CASE
   
SELECT
       plan_name,    
       price,
       IF(price >= 3000, 'Expensive', 'Affordable') AS price_category
FROM membership_plans;
SELECT
       membership_id,
       status,
       CASE
       WHEN status = 'active' THEN 'Current Membership'
       WHEN status = 'expired' THEN 'Expired Membership'
       ELSE 'Other Status'
   END AS membership_description
FROM memberships;

SELECT
    amount,
    CASE
        WHEN amount >= 3000 THEN 'High Payment'
        WHEN amount >= 1000 THEN 'Medium Payment'
        ELSE 'Low Payment'
    END AS payment_category
FROM payments;

-- CREATE VIEW

CREATE OR REPLACE VIEW member_memberships AS
SELECT     
    members.member_id,
    members.first_name,     
    members.last_name,
    membership_plans.plan_name,
    memberships.start_date,
    memberships.end_date,
    memberships.status
FROM members
INNER JOIN memberships
ON members.member_id = memberships.member_id
INNER JOIN membership_plans
ON memberships.plan_id = membership_plans.plan_id;

SELECT * FROM member_memberships;

-- STORED PROCEDURES

DROP PROCEDURE IF EXISTS GetMemberByID; 
DELIMITER //
CREATE PROCEDURE GetMemberByID(IN p_member_id INT)
BEGIN
    SELECT *
    FROM members
    WHERE member_id = p_member_id;
END //

DELIMITER ;

CALL GetMemberByID(1);

DROP PROCEDURE IF EXISTS GetMemberPayments;

DELIMITER //

CREATE PROCEDURE GetMemberPayments(IN p_member_id INT)
BEGIN
    SELECT
        members.first_name,       
        members.last_name,       
        payments.amount,
        payments.payment_date,        
        payments.payment_method
	FROM members
	INNER JOIN memberships
	ON members.member_id = memberships.member_id
	INNER JOIN payments
	ON memberships.membership_id = payments.membership_id
	WHERE members.member_id = p_member_id;
END //
DELIMITER ;
CALL GetMemberPayments(1);

-- TRIGGER LOG TABLE

CREATE TABLE payment_logs (    
	log_id INT AUTO_INCREMENT PRIMARY KEY,
    payment_id INT,     
    membership_id INT,
    amount DECIMAL(10,2),
    action_date DATETIME
);

-- AFTER INSERT TRIGGER

DROP TRIGGER IF EXISTS log_new_payment;

DELIMITER //

CREATE TRIGGER log_new_payment
AFTER INSERT ON payments
FOR EACH ROW
BEGIN
    INSERT INTO payment_logs
    (payment_id, membership_id, amount, action_date)
    VALUES
    (NEW.payment_id, NEW.membership_id, NEW.amount, NOW());

END //
DELIMITER ; 
SELECT * FROM payment_logs;

-- BEFORE INSERT TRIGGER
 
DROP TRIGGER IF EXISTS check_session_time;
 
DELIMITER //
 
CREATE TRIGGER check_session_time
BEFORE INSERT ON training_sessions
FOR EACH ROW
BEGIN
    IF NEW.end_time <= NEW.start_time THEN
       SIGNAL SQLSTATE '45000'
       SET MESSAGE_TEXT = 'End time must be after start time';
   END IF; 
END //
 
DELIMITER ;
 
-- INDEXES
 
CREATE INDEX idx_members_email
ON members(email);
 
CREATE INDEX idx_membership_start_date
ON memberships(start_date); 
 
CREATE INDEX idx_payments_date
ON payments(payment_date);
 
SHOW INDEX FROM members;
SHOW INDEX FROM memberships;
SHOW INDEX FROM payments;
 
-- TRANSACTIONS
 
START TRANSACTION;
 
UPDATE payments
SET amount = amount + 100
WHERE payment_id = 1;
 
SELECT * FROM payments
WHERE payment_id = 1;
 
ROLLBACK;

SELECT * FROM payments
WHERE payment_id = 1; 
-- commit example
 
START TRANSACTION;

UPDATE memberships
SET status = status
WHERE membership_id = 11;

COMMIT;

-- FINAL DATABASE CHECK

SELECT * FROM members;
SELECT * FROM membership_plans;
SELECT * FROM memberships;
SELECT * FROM trainers;
SELECT * FROM payments;
SELECT * FROM training_sessions;
SELECT * FROM payment_logs;