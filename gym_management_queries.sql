-- These queries demonstrate retrieval, filtering, sorting, aggregation,
-- joins, subqueries, functions, and transaction handling.
USE gym_mangement;

-- 1. DISPLAY ALL TABLE DATA
SELECT * FROM members;
SELECT * FROM membership_plans;
SELECT * FROM memberships;
SELECT * FROM trainers;
SELECT * FROM payments;
SELECT * FROM training_sessions;

-- 2. SELECT SPECIFIC COLUMNS
SELECT first_name, last_name FROM members;
SELECT plan_name, duration_months, price FROM membership_plans;
SELECT membership_id, member_id, plan_id FROM memberships;
SELECT session_id, member_id, trainer_id, session_date FROM training_sessions;
SELECT payment_id, membership_id, amount, payment_method FROM payments;

-- 3. NULL VALUES
SELECT * FROM members WHERE phone IS NULL;
SELECT * FROM members WHERE phone IS NOT NULL;
SELECT COUNT(phone) AS members_with_phone FROM members;

-- 4. FILTERING WITH WHERE, AND, OR, NOT, IN, LIKE, BETWEEN
SELECT * FROM members WHERE member_id > 2;
SELECT * FROM members WHERE member_id > 1 AND first_name = 'omar';
SELECT * FROM members WHERE first_name = 'omar' OR first_name = 'adam';
SELECT * FROM members WHERE NOT first_name = 'AHMED';
SELECT * FROM members WHERE first_name IN ('omar', 'adam', 'karim');
SELECT * FROM members WHERE first_name LIKE 'A%';
SELECT * FROM members WHERE email LIKE '%gmail.com';
SELECT * FROM members WHERE first_name LIKE '____';
SELECT * FROM membership_plans WHERE price BETWEEN 1000 AND 3500;
SELECT * FROM membership_plans WHERE price <> 600;
SELECT * FROM members WHERE join_date > '2026-10-10';

-- 5. UPDATE EXAMPLE
-- This example changes a phone number and then restores its original value.
UPDATE members
SET phone = '01511111111'
WHERE member_id = 1;

SELECT * FROM members WHERE member_id = 1;

UPDATE members
SET phone = '01512345678'
WHERE member_id = 1;

-- 6. SORTING AND DISTINCT
SELECT * FROM members ORDER BY first_name ASC;
SELECT * FROM members ORDER BY join_date DESC;
SELECT DISTINCT plan_id FROM memberships;
SELECT DISTINCT payment_method FROM payments;

-- 7. AGGREGATE FUNCTIONS
SELECT COUNT(*) AS total_members FROM members;
SELECT COUNT(*) AS total_payments FROM payments;
SELECT COUNT(*) AS total_plans FROM membership_plans;
SELECT COUNT(*) AS total_trainers FROM trainers;
SELECT COUNT(*) AS total_sessions FROM training_sessions;
SELECT COUNT(*) AS total_memberships FROM memberships;
SELECT SUM(amount) AS total_revenue FROM payments;
SELECT AVG(amount) AS average_payment FROM payments;
SELECT MIN(amount) AS lowest_payment, MAX(amount) AS highest_payment
FROM payments;

-- 8. GROUP BY AND HAVING
SELECT plan_id, COUNT(*) AS total_memberships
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

SELECT plan_id, COUNT(*) AS total_memberships
FROM memberships
GROUP BY plan_id
HAVING COUNT(*) > 1;

SELECT payment_method, SUM(amount) AS total_revenue
FROM payments
GROUP BY payment_method
HAVING SUM(amount) > 1000;

-- 9. INNER JOIN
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

-- 10. LEFT JOIN AND RIGHT JOIN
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

-- 11. UNION AND UNION ALL
SELECT first_name, last_name FROM members
UNION
SELECT first_name, last_name FROM trainers;

SELECT first_name, last_name FROM members
UNION ALL
SELECT first_name, last_name FROM trainers;

-- 12. SUBQUERIES
SELECT *
FROM membership_plans
WHERE price > (SELECT AVG(price) FROM membership_plans);

SELECT *
FROM members
WHERE member_id IN (SELECT member_id FROM memberships);

SELECT *
FROM payments
WHERE amount > (SELECT AVG(amount) FROM payments);

SELECT *
FROM members
WHERE member_id IN (
    SELECT member_id
    FROM training_sessions
    WHERE trainer_id = 1
);

-- 13. STRING FUNCTIONS
SELECT UPPER(first_name) AS upper_name FROM members;
SELECT LOWER(first_name) AS lower_name FROM members;
SELECT LENGTH(first_name) AS name_length FROM members;
SELECT CONCAT(first_name, ' ', last_name) AS full_name FROM members;
SELECT SUBSTRING(first_name, 1, 3) AS short_name FROM members;
SELECT TRIM(payment_method) AS payment_method FROM payments;

-- 14. DATE FUNCTIONS
SELECT NOW() AS current_date_time;
SELECT CURDATE() AS current_date;
SELECT YEAR(join_date) AS join_year FROM members;
SELECT MONTH(join_date) AS join_month FROM members;
SELECT DAY(join_date) AS join_day FROM members;

SELECT
    members.first_name,
    members.last_name,
    DATEDIFF(memberships.end_date, memberships.start_date) AS membership_days
FROM members
INNER JOIN memberships
    ON members.member_id = memberships.member_id;

-- 15. NUMERICAL FUNCTIONS
SELECT ABS(-100) AS absolute_value;
SELECT ROUND(1650.456, 2) AS rounded_value;
SELECT CEIL(1650.25) AS ceiling_value;
SELECT FLOOR(1650.75) AS floor_value;
SELECT MOD(10, 3) AS remainder_value;
SELECT SQRT(625) AS square_root;

-- 16. ALIASES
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

-- 17. IF AND CASE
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

-- 18. TRANSACTION EXAMPLE
-- The ROLLBACK cancels the temporary change, so the stored payment remains unchanged.
START TRANSACTION;

UPDATE payments
SET amount = amount + 100
WHERE payment_id = 1;

SELECT * FROM payments WHERE payment_id = 1;
ROLLBACK;

SELECT * FROM payments WHERE payment_id = 1;

--19. delete example
--this example deletes a training session temporarily
-- ROLLBACK restores the deleted record.

START TRANSACTION;

DELETE FROM training_sessions
WHERE session_id = 5;

SELECT *
FROM training_sessions
WHERE session_id = 5;

ROLLBACK;

SELECT *
FROM training_sessions
WHERE session_id = 5;    

-- 20. FINAL DATABASE CHECKS
SHOW TABLES;

SELECT 'members' AS table_name, COUNT(*) AS total FROM members
UNION ALL
SELECT 'membership_plans', COUNT(*) FROM membership_plans
UNION ALL
SELECT 'memberships', COUNT(*) FROM memberships
UNION ALL
SELECT 'trainers', COUNT(*) FROM trainers
UNION ALL
SELECT 'training_sessions', COUNT(*) FROM training_sessions
UNION ALL
SELECT 'payments', COUNT(*) FROM payments;
