Gym Management System

B103 – Databases & Big Data

1. Project Overview

The Gym Management System is a relational database project developed to demonstrate how database technology can support the daily operations of a gym.

The system stores and manages information about members, membership plans, memberships, trainers, training sessions, and payments.

The database was implemented using MariaDB and managed through DBeaver.

2. Database Structure

The database contains six tables:

members: Stores member information and contact details.

membership_plans: Stores membership packages, durations, and prices.

memberships: Connects members with the plans they purchase.

trainers: Stores trainer information and specializations.

training_sessions: Stores scheduled training sessions and their related members and trainers.

payments: Stores payment amounts, dates, and payment methods.

Primary keys and foreign keys establish relationships between the tables and help maintain data integrity.

3. SQL Features

The project demonstrates:

Database and table creation.

Primary keys and foreign keys.

Inserting and retrieving records.

Filtering and sorting data.

Updating records.

Aggregate functions such as COUNT, SUM, AVG, MIN, and MAX.

GROUP BY and HAVING.

INNER JOIN, LEFT JOIN, and RIGHT JOIN.

UNION and UNION ALL.

Subqueries.

String, date, and numerical functions.

Transactions and ROLLBACK.

4. Project Files

gym_management_system.sql – Creates the database, tables, relationships, and sample records.

gym_management_queries.sql – Contains SQL queries used to test and demonstrate database functionality.

gym_management_erd.pdf – Entity Relationship Diagram showing the database structure and relationships.

5. Requirements

MariaDB

DBeaver

A computer capable of running MariaDB

6. How to Run

Open DBeaver and connect to MariaDB.

Open gym_management_system.sql.

Execute the script to create the database and insert sample data (only on a fresh database).

Open gym_management_queries.sql.

Execute individual queries to explore and test the database.

Database name: gym_mangement

7. Author

Ahmed Yasser Helmy Abdelaziz Soliman

BSc Computer Science
GISMA University of Applied Sciences
