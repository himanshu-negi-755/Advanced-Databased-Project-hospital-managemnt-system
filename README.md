# Advanced-Databased-Project-hospital-managemnt-system


# Hospital Management Database (MySQL)

A SQL-based **Hospital Management Database** project built in MySQL.  
It covers database creation, table design, sample data insertion, CRUD operations, advanced queries, stored procedures, triggers, and transactions.

## Project Overview

This project models a basic hospital system with the following core entities:

- **Departments**
- **Patients**
- **Doctors**
- **Appointments**
- **Treatments**
- **Bills**
- **Payments**

The database is designed to demonstrate both **fundamental SQL concepts** and **intermediate/advanced database operations**, including:

- Database and table creation
- Data insertion
- CRUD operations
- Joins and aggregations
- Stored procedures
- Triggers
- Transactions
- Random test data generation

The database name used in this project is `hospital_db`. :contentReference[oaicite:0]{index=0}

---

## Database Schema

The system includes these tables:

### 1. Departments
Stores hospital departments such as Cardiology, Neurology, Orthopedics, etc. :contentReference[oaicite:1]{index=1}

### 2. Patients
Stores patient details including:

- First name
- Last name
- Gender
- Date of birth
- Phone
- City :contentReference[oaicite:2]{index=2}

### 3. Doctors
Stores doctor details and links each doctor to a department through a foreign key. :contentReference[oaicite:3]{index=3}

### 4. Appointments
Connects patients and doctors, with appointment date and status. :contentReference[oaicite:4]{index=4}

### 5. Treatments
Stores treatment details for appointments, including description and cost. :contentReference[oaicite:5]{index=5}

### 6. Bills
Stores billing information for appointments. :contentReference[oaicite:6]{index=6}

### 7. Payments
Stores payments made against bills, including payment method and amount. :contentReference[oaicite:7]{index=7}

---

## Features

### Database Setup
The project includes scripts to create the database and define all tables. :contentReference[oaicite:8]{index=8} :contentReference[oaicite:9]{index=9}

### Sample Data Insertion
It includes scripts to insert example records for:

- Departments
- Patients
- Doctors
- Appointments
- Treatments
- Bills
- Payments :contentReference[oaicite:10]{index=10}

### CRUD Operations
The project demonstrates:

- **Create**: inserting multiple patient records
- **Read**: selecting and filtering patient data
- **Update**: modifying phone numbers, treatment costs, and appointment statuses
- **Delete**: removing cancelled appointments, low-value payments, and incomplete patient data :contentReference[oaicite:11]{index=11}

### Advanced Queries
The project includes:

- `INNER JOIN`
- `LEFT JOIN`
- Aggregation functions like `COUNT`, `SUM`, `AVG`, `MAX`, `MIN`
- `GROUP BY`
- `HAVING`
- Analytical queries such as:
  - most active doctor
  - patients without appointments
  - revenue per patient
  - total billing per day :contentReference[oaicite:12]{index=12}

### Stored Procedures
Includes reusable procedures such as:

- `GetPatientAppointments`
- `ProcessPayment` :contentReference[oaicite:13]{index=13}

### Transactions
Demonstrates transactional payment processing with `START TRANSACTION`, `COMMIT`, and rollback logic in procedure form. :contentReference[oaicite:14]{index=14} :contentReference[oaicite:15]{index=15}

### Trigger Support
Includes a trigger that updates a bill total automatically after a new treatment is inserted. :contentReference[oaicite:16]{index=16}

### Test Data Generation
Provides a script to generate randomized records for patients, doctors, appointments, treatments, bills, and payments. :contentReference[oaicite:17]{index=17}

---

## Project Structure

```bash
.
├── createDb.sql
├── table_creation.sql
├── data_insertion.sql
├── crud_operation.sql
├── advanced_queries.sql
├── procedures_triggers.sql
├── transactions.sql
└── generateData.sql
