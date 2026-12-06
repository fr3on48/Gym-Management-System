-- Gym Management System
-- Module: B103 - Databases & Big Data
-- Database: gym_mangement (MariaDB)
-- This script creates the six project tables and inserts the verified sample data.
-- Run this script in a new/empty database environment.

CREATE DATABASE IF NOT EXISTS gym_mangement;
USE gym_mangement;

-- 1. MEMBERS
CREATE TABLE members (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    phone VARCHAR(20),
    email VARCHAR(100),
    join_date DATE,
    date_of_birth DATE,
    INDEX idx_members_email (email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 2. MEMBERSHIP PLANS
CREATE TABLE membership_plans (
    plan_id INT AUTO_INCREMENT PRIMARY KEY,
    plan_name VARCHAR(50),
    duration_months INT,
    price DECIMAL(10,2),
    description VARCHAR(255)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 3. TRAINERS
CREATE TABLE trainers (
    trainer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    phone VARCHAR(20),
    email VARCHAR(100),
    specialization VARCHAR(100),
    hire_date DATE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 4. MEMBERSHIPS
CREATE TABLE memberships (
    membership_id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT,
    plan_id INT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    INDEX idx_membership_start_date (start_date),
    CONSTRAINT fk_memberships_member
        FOREIGN KEY (member_id) REFERENCES members(member_id),
    CONSTRAINT fk_memberships_plan
        FOREIGN KEY (plan_id) REFERENCES membership_plans(plan_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 5. PAYMENTS
CREATE TABLE payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    membership_id INT,
    amount DECIMAL(10,2),
    payment_date DATE,
    payment_method VARCHAR(30),
    INDEX idx_payments_date (payment_date),
    CONSTRAINT fk_payments_membership
        FOREIGN KEY (membership_id) REFERENCES memberships(membership_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 6. TRAINING SESSIONS
CREATE TABLE training_sessions (
    session_id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT,
    trainer_id INT,
    session_date DATE,
    start_time TIME,
    end_time TIME,
    status VARCHAR(20),
    CONSTRAINT fk_sessions_member
        FOREIGN KEY (member_id) REFERENCES members(member_id),
    CONSTRAINT fk_sessions_trainer
        FOREIGN KEY (trainer_id) REFERENCES trainers(trainer_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- SAMPLE DATA

INSERT INTO members
    (member_id, first_name, last_name, phone, email, join_date, date_of_birth)
VALUES
    (1, 'AHMED', 'ALI', '01512345678', 'ahmed.ali@email.com', '2026-10-05', '2004-03-19'),
    (2, 'omar', 'hassan', '0152345142', 'omarhassan@email.com', '2026-10-07', '2003-06-12'),
    (3, 'yousef', 'mohammed', '0156637382', 'yousefmohammed@gmail.com', '2026-10-10', '2002-11-25'),
    (4, 'karim', 'ibrahim', '0157382999', 'karim.ibrahim@email.com', '2026-10-02', '2005-01-15'),
    (5, 'adam', 'mahmoud', '01758658797', 'adam.mahmoud@email.com', '2026-10-15', '2001-08-20');

INSERT INTO membership_plans
    (plan_id, plan_name, duration_months, price, description)
VALUES
    (1, 'Monthly', 1, 600.00, 'one month'),
    (2, 'Quarterly', 3, 1650.00, 'three months'),
    (3, 'Semi-Annual', 6, 3000.00, 'six months'),
    (4, 'Annual', 12, 5400.00, 'one year');

INSERT INTO trainers
    (trainer_id, first_name, last_name, phone, email, specialization, hire_date)
VALUES
    (1, 'MOHAMED', 'HASSAN', '0155627637', 'mohammed828@email.com', 'bodybuilding', '2024-01-10'),
    (2, 'Ahmed', 'ibrahim', '0109383839', 'ahmed123@email.com', 'fitness', '2024-03-15'),
    (3, 'omar', 'khaled', '017363637', 'yasser273@email.com', 'boxing', '2024-06-01'),
    (4, 'Mohstafa', 'ali', '0173637732', 'mostafa882@gmail.com', 'weight loss', '2025-02-01');

-- Keep the verified membership IDs 11-15 because the payment records reference them.
INSERT INTO memberships
    (membership_id, member_id, plan_id, start_date, end_date, status)
VALUES
    (11, 1, 1, '2026-10-05', '2026-11-04', 'active'),
    (12, 2, 3, '2026-10-07', '2027-04-06', 'active'),
    (13, 3, 2, '2026-10-10', '2027-01-10', 'active'),
    (14, 4, 4, '2026-10-12', '2027-10-11', 'active'),
    (15, 5, 1, '2026-10-15', '2026-11-14', 'active');

INSERT INTO payments
    (payment_id, membership_id, amount, payment_date, payment_method)
VALUES
    (1, 11, 600.00, '2026-10-05', 'CASH'),
    (2, 12, 3000.00, '2026-10-09', 'CREDIT CARD'),
    (3, 13, 1650.00, '2026-10-10', 'CASH'),
    (4, 14, 5400.00, '2026-10-15', 'CASH'),
    (5, 15, 600.00, '2026-10-20', ' CREDIT CARD ');

INSERT INTO training_sessions
    (session_id, member_id, trainer_id, session_date, start_time, end_time, status)
VALUES
    (1, 1, 1, '2026-11-14', '10:00:00', '11:00:00', 'SCHEDULED'),
    (2, 2, 2, '2026-11-14', '12:00:00', '13:00:00', 'SCHEDULED'),
    (3, 3, 3, '2026-11-15', '14:00:00', '15:00:00', 'SCHEDULED'),
    (4, 4, 4, '2026-11-15', '16:00:00', '17:00:00', 'SCHEDULED'),
    (5, 5, 1, '2026-11-16', '18:00:00', '19:00:00', 'SCHEDULED');

-- Final table check: expected row counts are 5, 4, 5, 4, 5, 5.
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
