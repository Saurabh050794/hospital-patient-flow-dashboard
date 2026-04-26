CREATE DATABASE HospitalDB;
USE HospitalDB;




CREATE TABLE Admissions (
    admission_id INT PRIMARY KEY,
    admission_date DATE,
    discharge_date DATE,
    admission_type VARCHAR(50),
    admission_status VARCHAR(50),
    patient_id INT,
    department_id INT,
    ward_id INT,
    bed_id INT,
    disease_id INT
);
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/admission1.csv'
INTO TABLE admissions
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(admission_id, admission_date, discharge_date, admission_type, 
admission_status, patient_id, department_id, ward_id, bed_id, disease_id);
SELECT * FROM admissions LIMIT 100;


CREATE TABLE Patients (
    patient_id INT PRIMARY KEY,
    gender VARCHAR(10),
    date_of_birth DATE,
    blood_group VARCHAR(5),
    city VARCHAR(100),
    contact_number VARCHAR(15)
);

ALTER TABLE patients 
MODIFY COLUMN contact_number VARCHAR(50);

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/patient1.csv'
INTO TABLE patients
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(patient_id,	gender,	date_of_birth,	blood_group,	city,	contact_number);
select * from patients limit 100; 


CREATE TABLE Wards (
    ward_id INT PRIMARY KEY,
    ward_name VARCHAR(100),
    ward_type VARCHAR(50),
    total_beds INT,
    department_id INT
);
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/ward1.csv'
INTO TABLE wards
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(ward_id, ward_name, ward_type, total_beds, department_id);



CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100),
    department_type VARCHAR(50),
    floor_number INT,
    
    status VARCHAR(20)
);
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/department.csv'
INTO TABLE departments
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(department_id,	department_name, 	department_type,	floor_number, status);

CREATE TABLE Beds (
    bed_id INT PRIMARY KEY,
    ward_id INT,
    bed_status VARCHAR(20)
);
INSERT INTO Beds (bed_id, ward_id, bed_status)
SELECT 
    ROW_NUMBER() OVER () AS bed_id,
    ward_id,
    'Available'
FROM Wards;

SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE beds;
SET FOREIGN_KEY_CHECKS = 1;

ALTER TABLE admissions
ADD FOREIGN KEY (patient_id) REFERENCES patients(patient_id);

ALTER TABLE admissions
ADD FOREIGN KEY (ward_id) REFERENCES wards(ward_id);

ALTER TABLE wards
ADD FOREIGN KEY (department_id) REFERENCES departments(department_id);

# Bed Occupancy

SELECT 
    w.ward_name,
    COUNT(b.bed_id) total_beds,
    SUM(CASE WHEN b.bed_status='Occupied' THEN 1 ELSE 0 END) occupied,
    ROUND(100.0 * SUM(CASE WHEN b.bed_status='Occupied' THEN 1 ELSE 0 END)/COUNT(*),2) occupancy_rate
FROM Beds b
JOIN Wards w ON b.ward_id = w.ward_id
GROUP BY w.ward_name;
#Avg Length of Stay
SELECT 
    AVG(DATEDIFF(discharge_date, admission_date)) avg_stay
FROM Admissions
WHERE discharge_date IS NOT NULL;
#Daily Admissions
SELECT 
    admission_date,
    COUNT(*) total_admissions
FROM Admissions
GROUP BY admission_date
ORDER BY admission_date;

#Ward Load
SELECT 
    w.ward_name,
    COUNT(a.admission_id) total_patients
FROM Admissions a
JOIN Wards w ON a.ward_id = w.ward_id
GROUP BY w.ward_name;