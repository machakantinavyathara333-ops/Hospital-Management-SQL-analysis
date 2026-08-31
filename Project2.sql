create database hm1;

use hm1;

-- create table 1:
 
CREATE TABLE patients (
    patient_id VARCHAR(10) PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    gender VARCHAR(10),
    date_of_birth DATE,
    contact_number VARCHAR(20),
    address VARCHAR(255),
    registration_date DATE,
    insurance_provider VARCHAR(100),
    insurance_number VARCHAR(50),
    email VARCHAR(100)
);

select * from patients;

-- create table 2:

CREATE TABLE doctors (
    doctor_id VARCHAR(10) PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    specialization VARCHAR(100),
    phone_number VARCHAR(20),
    years_experience INT,
    hospital_branch VARCHAR(100),
    email VARCHAR(100)
);

select * from doctors;

-- create table 3:

CREATE TABLE appointment (
    appointment_id VARCHAR(10) PRIMARY KEY,
    patient_id VARCHAR(10),
    doctor_id VARCHAR(10),
    appointment_date DATE,
    appointment_time TIME,
    reason_for_visit VARCHAR(100),
    status VARCHAR(50),

    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);

select * from appointment;

-- create table 4:
 
CREATE TABLE treatments (
    treatment_id VARCHAR(10) PRIMARY KEY,
    appointment_id VARCHAR(10),
    treatment_type VARCHAR(100),
    description VARCHAR(255),
    cost DECIMAL(10,2),
    treatment_date DATE,

    FOREIGN KEY (appointment_id)
        REFERENCES appointment(appointment_id)
);

select * from treatments;

-- create table 5:

CREATE TABLE billing (
    bill_id VARCHAR(10) PRIMARY KEY,
    patient_id VARCHAR(10),
    treatment_id VARCHAR(10),
    bill_date DATE,
    amount DECIMAL(10,2),
    payment_method VARCHAR(50),
    payment_status VARCHAR(50),

    FOREIGN KEY (patient_id)
        REFERENCES patients(patient_id),

    FOREIGN KEY (treatment_id)
        REFERENCES treatments(treatment_id)
);

select * from treatments;

show tables;

-- Business Analysis Questions :- 

-- Patient Analysis:

-- How many patients are registered in the hospital?

SELECT 
    COUNT(*) AS total_patients
FROM
    patients;

-- What is the gender distribution of patients?

SELECT 
    gender, COUNT(*) AS total_patients
FROM
    patients
GROUP BY gender;

-- Which insurance providers are most commonly used?

SELECT 
    insurance_provider, COUNT(insurance_provider) AS total
FROM
    patients
GROUP BY insurance_provider
ORDER BY insurance_provider DESC;

-- Which patients have had the highest number of appointments?

SELECT 
    p.patient_id,
    CONCAT(first_name, ' ', last_name) AS patient_name,
    COUNT(a.appointment_id) AS total_appointments
FROM
    patients p
        JOIN
    appointment a ON p.patient_id = a.patient_id
GROUP BY p.patient_id
ORDER BY total_appointments DESC;

-- What is the distribution of patients across different registration periods?

SELECT 
    YEAR(registration_date) AS register_year,
    COUNT(patient_id) AS total_registrations
FROM
    patients
GROUP BY register_year
ORDER BY register_year;

-- Doctor Analysis:

-- Which doctors have the highest number of appointments?

SELECT 
    d.doctor_id,
    CONCAT(first_name, ' ', last_name) AS doctor_name,
    COUNT(appointment_id) AS total_appointments
FROM
    appointment
GROUP BY doctor_id
ORDER BY total_appointments;

-- Which doctors have the highest number of completed appointments?

SELECT 
    d.doctor_id,
    CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
    COUNT(a.appointment_id) AS appointments_completed
FROM
    doctors d
        JOIN
    appointment a ON d.doctor_id = a.doctor_id
WHERE
    status = 'Completed'
GROUP BY d.doctor_id
ORDER BY appointments_completed DESC;

-- Which doctors have the most years of experience?

SELECT 
    doctor_id,
    CONCAT(first_name, ' ', last_name) AS doctor_name,
    years_experience
FROM
    doctors
GROUP BY doctor_id
ORDER BY years_experience DESC;

-- Which specializations handle the highest number of appointments?

SELECT 
    d.specialization,
    COUNT(a.appointment_id) AS no_of_appointments
FROM
    doctors d
        JOIN
    appointment a
WHERE
    d.doctor_id = a.doctor_id
GROUP BY d.specialization
ORDER BY no_of_appointments DESC;

-- Which hospital branch has the highest number of doctors?

SELECT 
    hospital_branch, COUNT(*) AS no_of_doctors
FROM
    doctors
GROUP BY hospital_branch
ORDER BY no_of_doctors DESC;

-- Appointment Analysis:

-- What is the total number of appointments?

SELECT 
    COUNT(*) AS total_appointments
FROM
    appointment;

-- What percentage of appointments are completed, cancelled, or pending?

SELECT 
    status,
    COUNT(*) AS total_appointments,
    ROUND(COUNT(*) * 100.0 / (SELECT 
                    COUNT(*)
                FROM
                    appointment),
            2) percentage_of_status
FROM
    appointment
GROUP BY status;

-- Which dates/months have the highest number of appointments?

SELECT 
    YEAR(appointment_date) AS yr,
    MONTH(appointment_date) AS mnth,
    COUNT(*) AS no_of_appointments
FROM
    appointment
GROUP BY YEAR(appointment_date) , MONTH(appointment_date)
ORDER BY no_of_appointments DESC;

-- What are the most common reasons for patient visits?

SELECT 
    reason_for_visit, COUNT(*) AS no_of_visits
FROM
    appointment
GROUP BY reason_for_visit
ORDER BY no_of_visits DESC;

-- Which doctors have the highest appointment cancellation rate?

SELECT 
    a.doctor_id,
    CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
    ROUND(SUM(a.status = 'Cancelled') * 100.00 / COUNT(*),
            2) AS cancellation_rate
FROM
    appointment a
        JOIN
    doctors d ON a.doctor_id = d.doctor_id
GROUP BY a.doctor_id , doctor_name
ORDER BY cancellation_rate DESC;

-- Which days of the week have the highest appointment volume?

SELECT 
    DAYNAME(appointment_date) AS day,
    COUNT(*) AS no_of_appointments
FROM
    appointment
GROUP BY DAYNAME(appointment_date)
ORDER BY no_of_appointments DESC; 

-- Treatment Analysis:

-- Which treatment types are most frequently performed?

SELECT 
    treatment_type, COUNT(*) AS no_performed
FROM
    treatments
GROUP BY treatment_type
ORDER BY no_performed DESC;

-- Which treatments have the highest average cost?

SELECT 
    treatment_type, ROUND(AVG(cost), 2) AS avg_cost
FROM
    treatments
GROUP BY treatment_type
ORDER BY avg_cost DESC;

-- Which treatments generate the highest total revenue?
SELECT 
    treatment_type, ROUND(AVG(cost), 2) AS avg_cost
FROM
    treatments
GROUP BY treatment_type
ORDER BY avg_cost DESC;

-- Which doctors perform the highest number of treatments?

SELECT 
    d.doctor_id,
    CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
    COUNT(a.doctor_id) AS no_of_appointments
FROM
    doctors d
        JOIN
    appointment a ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id
ORDER BY no_of_appointments DESC;

-- What is the average treatment cost per patient?

SELECT 
    p.patient_id,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    ROUND(AVG(t.cost), 2) AS avg_cost
FROM
    patients p
        JOIN
    appointment a ON p.patient_id = a.patient_id
        JOIN
    treatments t ON a.appointment_id = t.appointment_id
GROUP BY p.patient_id
ORDER BY avg_cost DESC;

-- Billing & Financial Analysis:

-- What is the total hospital revenue?

SELECT 
    SUM(amount) AS total_revenue
FROM
    billing;

-- Which payment methods are most commonly used?

SELECT 
    payment_method, COUNT(*) AS total_transactions
FROM
    billing
GROUP BY payment_method
ORDER BY total_transactions DESC;

-- How much revenue is generated from each treatment type?

SELECT 
    t.treatment_type, ROUND(SUM(b.amount), 2) AS amount
FROM
    treatments t
        JOIN
    billing b ON t.treatment_id = b.treatment_id
WHERE
    b.payment_status = 'Paid'
GROUP BY t.treatment_type
ORDER BY amount DESC;

-- What percentage of bills are paid, pending, or unpaid?

SELECT 
    payment_status,
    ROUND(COUNT(*) * 100.0 / (SELECT 
                    COUNT(*)
                FROM
                    billing),
            2) AS percentages
FROM
    billing
GROUP BY payment_status
ORDER BY percentages;

-- Which patients have the highest total medical expenses?

SELECT 
    p.patient_id,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    ROUND(SUM(b.amount), 2) AS amount_paid
FROM
    patients p
        JOIN
    billing b ON p.patient_id = b.patient_id
GROUP BY p.patient_id, patient_name
ORDER BY amount_paid DESC;

-- What is the average bill amount?

SELECT 
    ROUND(AVG(amount), 2) AS avg_bill
FROM
    billing;

-- Which months generate the highest billing revenue?

SELECT 
    YEAR(bill_date) AS yr,
    MONTHNAME(bill_date) AS mnth,
    ROUND(SUM(amount), 2) AS revenue
FROM
    billing
GROUP BY yr , mnth
ORDER BY revenue DESC;

-- Advanced Business Questions:

-- Which doctors generate the highest treatment revenue?

SELECT 
    d.doctor_id,
    CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
    ROUND(SUM(t.cost), 2) AS revenue
FROM
    doctors d
        JOIN
    appointment a ON d.doctor_id = a.doctor_id
        JOIN
    treatments t ON a.appointment_id = t.appointment_id
GROUP BY d.doctor_id , doctor_name
ORDER BY revenue DESC;

-- What is the relationship between number of appointments and revenue?

SELECT 
    d.doctor_id,
    CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
    COUNT(DISTINCT a.appointment_id) AS no_of_appointments,
    ROUND(SUM(b.amount), 2) AS total_revenue
FROM
    doctors d
        JOIN
    appointment a ON d.doctor_id = a.doctor_id
        JOIN
    treatments t ON a.appointment_id = t.appointment_id
        JOIN
    billing b ON t.treatment_id = b.treatment_id
WHERE
    b.payment_status = 'Paid'
GROUP BY d.doctor_id , doctor_name
ORDER BY total_revenue DESC;

-- Which patients have multiple appointments and treatments?

SELECT 
    p.patient_id,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    COUNT(DISTINCT a.appointment_id) AS no_of_appointments,
    COUNT(DISTINCT t.treatment_id) AS no_of_treatments
FROM
    patients p
        JOIN
    appointment a ON p.patient_id = a.patient_id
        JOIN
    treatments t ON a.appointment_id = t.appointment_id
GROUP BY p.patient_id , patient_name
HAVING no_of_appointments > 1
    AND no_of_treatments > 1;

-- Which hospital branch generates the highest revenue?

SELECT 
    d.hospital_branch, round(SUM(b.amount)) AS highest_revenue
FROM
    doctors d
        JOIN
    appointment a ON d.doctor_id = a.doctor_id
        JOIN
	treatments t ON a.appointment_id = t.appointment_id
        JOIN
    billing b ON t.treatment_id = b.treatment_id
WHERE
    b.payment_status = 'Paid'
GROUP BY d.hospital_branch
ORDER BY highest_revenue DESC;

-- What is the average revenue generated per appointment?

SELECT 
    ROUND(SUM(b.amount) / COUNT(DISTINCT a.appointment_id),
            2) AS average_revenue_per_appointment
FROM
    appointment a
        JOIN
    treatments t ON a.appointment_id = t.appointment_id
        JOIN
    billing b ON t.treatment_id = b.treatment_id
WHERE
    b.payment_status = 'Paid';

-- Which specialization generates the highest treatment revenue?

SELECT 
    d.specialization, SUM(t.cost) AS highest_revenue
FROM
    doctors d
        JOIN
    appointment a ON d.doctor_id = a.doctor_id
        JOIN
    treatments t ON t.appointment_id = a.appointment_id
GROUP BY d.specialization
ORDER BY highest_revenue DESC;

-- Which patients have unpaid bills despite having completed treatments?

SELECT DISTINCT
    p.patient_id,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    b.bill_id,
    b.amount,
    b.payment_status,
    a.status
FROM
    patients p
        JOIN
    billing b ON p.patient_id = b.patient_id
        JOIN
    treatments t ON t.treatment_id = b.treatment_id
        JOIN
    appointment a ON a.appointment_id = t.appointment_id
WHERE
    b.payment_status IN ('Pending' , 'Failed')
        AND a.status = 'Completed';

-- Business Questions:

-- Which doctors have above-average appointment counts?	

SELECT doctor_id,
       doctor_name,
       total_appointments
FROM (
    SELECT d.doctor_id,
           CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
           COUNT(a.appointment_id) AS total_appointments
    FROM doctors d
    JOIN appointment a
    ON d.doctor_id = a.doctor_id
    GROUP BY d.doctor_id, doctor_name
) x
WHERE total_appointments > (
    SELECT AVG(total_appointments)
    FROM (
        SELECT COUNT(*) AS total_appointments
        FROM appointment
        GROUP BY doctor_id
    ) y
);

-- Rank doctors based on revenue generated

SELECT 
    d.doctor_id,
    CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
    SUM(t.cost) AS revenue,
    RANK() OVER (ORDER BY SUM(t.cost) DESC) AS revenue_rank
FROM doctors d
JOIN appointment a
    ON d.doctor_id = a.doctor_id
JOIN treatments t
    ON a.appointment_id = t.appointment_id
GROUP BY d.doctor_id, doctor_name
ORDER BY revenue_rank;

-- Find the top 3 treatments by revenue

WITH treatment_revenue AS (
    SELECT treatment_type,
           SUM(cost) AS revenue
    FROM treatments
    GROUP BY treatment_type
),
ranked AS (
    SELECT treatment_type,
           revenue,
           DENSE_RANK() OVER (ORDER BY revenue DESC) AS rnk
    FROM treatment_revenue
)
SELECT treatment_type,
       revenue,
       rnk
FROM ranked
WHERE rnk <= 3;

-- Find patients whose spending is above average

SELECT p.patient_id,
       CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
       SUM(b.amount) AS total_spending
FROM patients p
JOIN billing b
ON p.patient_id = b.patient_id
GROUP BY p.patient_id, patient_name
HAVING SUM(b.amount) > (
    SELECT AVG(total_spending)
    FROM (
        SELECT SUM(amount) AS total_spending
        FROM billing
        GROUP BY patient_id
    ) x
);
