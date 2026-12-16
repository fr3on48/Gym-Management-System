# Gym Management System

## B103 - Databases & Big Data

### Project Overview

The Gym Management System is a relationa database project developed project to demonstrate how database technology can support the daily operations of a gym.

The system manages information about members, membership plans, memberships, trainers, training sessions, and payments.

The database was implement using MariaDB and managed through DBeaver.

### Database Structure

The database contains six tables:

1. **members** - Stores member information and contact details
2. **membership_plans** - Stores membership packages, duraions, durations, and prices
3. **memberships** - connects members with their membership plans
4. **trainers** - Stores trainer information and specializations
5. **training_sessions** - Stores scheduled training sessions.
6. **payments** - Stores payment amounts, dates, and payment method.

### SQL Features

- Database and table creation
- primary keys and foreign keys
- insert, seect, update, and selete operations
- WHERE conditions and filtering
- ORDER BY and DISTINCT
- Aggregate functions (COUNT, SUM, AVG, MIN, MAX)
- GROUP BY and HAVING
- INNER JOIN, LEFT JOIN , and RIGHT JOIN
- UNION and UNION ALL
- Subquires
- String, date, and numerical functions
- IF and CASE statements
- Transactions and ROLLBACK

### Project Files

- `gym_management_system.sql` - Creates the, tables , relationships, and sample records.
- `gym_management_queries.sql` - Contains SQL quieries for testing demonstrating database functionality.
- `gym_management_erd.pdf` - shows the database entities, attributes and relationships.

### how to run 

1. Open Dbeaver and connect to MariaDB.
2. Open `gym_management_system.sql`.
3. excute the script on a fresh database to create the tables and insert sample data.
4. Execute individual quiers to explore the database.

**Database name:** `gym_mangement`
