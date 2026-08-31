# 🏥 Hospital Management SQL Analysis

## 📌 Project Overview

This project analyzes hospital data using **MySQL** to understand patients, doctors, appointments, treatments, and billing information.

The goal is to generate useful business insights that can help the hospital improve **patient management, doctor performance, treatment analysis, and financial performance**.

---

## 🎯 Business Objective

The main objective of this project is to analyze hospital operations and answer important business questions related to:

- Patient demographics and insurance
- Doctor performance and workload
- Appointment trends and status
- Treatment types and costs
- Hospital revenue and billing
- Branch and specialization performance

---

## 🗂️ Dataset

The dataset contains **5 tables**:

### 1. Patients
Contains patient personal, registration, and insurance details.

### 2. Doctors
Contains doctor information, specialization, experience, and hospital branch.

### 3. Appointment
Contains patient appointments, doctors, dates, reasons, and appointment status.

### 4. Treatments
Contains treatment information, treatment type, cost, and treatment date.

### 5. Billing
Contains billing amount, payment method, and payment status.

---

## 🔗 Database Relationships

```text
Patients
   │
   └── Appointment
          │
          ├── Doctors
          │
          └── Treatments
                  │
                  └── Billing



## Key Relations

patients.patient_id
        ↓
appointment.patient_id

doctors.doctor_id
        ↓
appointment.doctor_id

appointment.appointment_id
        ↓
treatments.appointment_id

treatments.treatment_id
        ↓
billing.treatment_id



Hospital-Management-SQL/
│
├── README.md
│
├── data/
│   ├── patients.csv
│   ├── doctors.csv
│   ├── appointment.csv
│   ├── treatments.csv
│   └── billing.csv
│
├── sql/
│   ├── create_tables.sql
│   ├── insert_data.sql
│   └── analysis_queries.sql
│
└── screenshots/
    └── query_results/
