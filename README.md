# 🏥 Hospital Patient Flow & Bed Management Dashboard

A comprehensive **Power BI Dashboard** built on a MySQL hospital database to analyze patient admissions, bed utilization, demographics, and department-wise performance.

---

## 📌 Project Overview

This dashboard helps hospital administrators and analysts monitor:
- Patient admission and discharge trends
- Bed availability and ward-level capacity
- Patient demographics (age, gender, blood group, city)
- Department-wise patient flow and average length of stay

---

## 📊 Dashboard Pages

### 1️⃣ Hospital Summary
![Hospital Summary](screenshots/hospital_summary.png)

> **KPIs:** Total Admissions · Total Discharges · Avg Length of Stay  
> **Visuals:** Admission Type Split (Donut) · Admissions Trend (Line Chart) · Dept wise Admissions (Bar) · Department Details (Table) · Date Range Slicer

---

### 2️⃣ Bed Management
![Bed Management](screenshots/bed_management.png)

> **KPIs:** Available Beds · Total Admissions  
> **Visuals:** Ward wise Bed Summary (Table) · Ward Type Split (Donut) · Load vs Capacity (Combo Chart) · Ward Slicer

---

### 3️⃣ Patient Demographics
![Patient Demographics](screenshots/patient_demographics.png)

> **KPIs:** Avg Patient Age · Unique Patients  
> **Visuals:** Blood Group Distribution (Column) · Gender Distribution (Donut) · Age Group (Column) · Top Cities (Bar) · Gender Slicer

---

### 4️⃣ Department Flow
![Department Flow](screenshots/department_flow.png)

> **KPIs:** Total Discharges · Avg Length of Stay · Total Admissions  
> **Visuals:** Type wise Breakdown (Stacked Bar) · Department Detail (Table) · Dept wise Admissions (Bar) · Avg LOS by Dept (Bar) · Department Slicer

---

## 🗄️ Database Schema

Built on **MySQL (HospitalDB)** with 5 tables:

```
hospitaldb
├── admissions      (admission_id, patient_id, department_id, ward_id, bed_id, disease_id, admission_date, discharge_date, admission_type, admission_status)
├── patients        (patient_id, gender, date_of_birth, blood_group, city, contact_number)
├── wards           (ward_id, ward_name, ward_type, total_beds, department_id)
├── departments     (department_id, department_name, department_type, floor_number, status)
└── beds            (bed_id, ward_id, bed_status)
```

### Relationships
```
patients      ──< admissions >── departments
                      │
                    wards ──< beds
                      │
                departments
```

---

## 📐 DAX Measures

| Measure | Formula |
|---------|---------|
| Total Admissions | `COUNTROWS(admissions)` |
| Total Discharges | `CALCULATE(COUNTROWS(admissions), admissions[admission_status] = "Discharged")` |
| Unique Patients | `DISTINCTCOUNT(admissions[patient_id])` |
| Avg Length of Stay | `AVERAGEX(FILTER(admissions, admissions[discharge_date] <> BLANK()), DATEDIFF(admissions[admission_date], admissions[discharge_date], DAY))` |
| Available Beds | `CALCULATE(COUNTROWS(beds), beds[bed_status] = "Available")` |
| Bed Occupancy Rate | `DIVIDE(CALCULATE(COUNTROWS(beds), beds[bed_status] = "Occupied"), COUNTROWS(beds), 0) * 100` |
| Avg Patient Age | `CALCULATE(AVERAGE(patients[Patient Age]), RELATEDTABLE(admissions))` |
| Admissions per Month | `COUNTROWS(admissions)` |

---

## 🛠️ Tech Stack

| Tool | Usage |
|------|-------|
| **MySQL 8.0** | Database creation & data loading |
| **Power BI Desktop** | Dashboard development |
| **DAX** | Calculated measures & columns |
| **CSV Files** | Source data (admissions, patients, wards, departments) |

---

## 📁 Repository Structure

```
hospital-dashboard/
│
├── README.md
├── hospital_report_dashboard.pbix     ← Power BI file
├── hospital_report.sql                ← MySQL schema & queries
│
├── screenshots/
│   ├── hospital_summary.png
│   ├── bed_management.png
│   ├── patient_demographics.png
│   └── department_flow.png
│
└── data/
    ├── admission1.csv
    ├── patient1.csv
    ├── ward1.csv
    ├── department.csv
    └── beds (auto-generated via SQL)
```

---

## 🚀 How to Run

### 1. Database Setup
```sql
-- Run hospital_report.sql in MySQL Workbench
-- Update CSV file paths as per your system
SOURCE hospital_report.sql;
```

### 2. Power BI Setup
1. Open `hospital_report_dashboard.pbix` in **Power BI Desktop**
2. Go to **Transform Data → Data Source Settings**
3. Update MySQL server credentials
4. Click **Refresh** — all visuals will update automatically

---

## 📈 Key Insights

- 🏥 **45,000** total admissions across 6 departments (2020–2025)
- 🛏️ **Surgery** department has highest patient load (~10.1K admissions)
- ⏱️ **ICU** has highest Avg Length of Stay at **10 days**
- 👥 **52.89%** patients are Male, **45.06%** Female
- 🩸 **O+** is the most common blood group among patients
- 📅 Admissions peaked in **2025** (7,595 admissions)
- 🏨 **General** wards account for **56.4%** of total ward capacity

---

## 👨‍💻 Author

**Saurabh**  
Built as part of a hospital analytics project using Power BI + MySQL.

---

## 📄 License

This project is for educational and portfolio purposes.
