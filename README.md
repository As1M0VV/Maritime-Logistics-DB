# ⚓ Maritime Logistics Database

A relational database system designed to manage maritime logistics operations including vessels, ports, cargo, crew assignments, and voyages.  
Developed as a Database course project at Istanbul Arel University.

---

## 📋 Overview

This project implements a fully normalized relational database for a maritime company. The system integrates vessel tracking, port operations, cargo management, crew assignments, and maintenance records into a single MySQL-based architecture.

---

## 🗂️ Entities

| Entity | Description |
|--------|-------------|
| 🚢 **SHIP** | Vessels with specialization (Container Ship, Tanker) |
| 🌍 **PORT** | Port locations with country and port code |
| 📦 **CARGO** | Cargo details including weight and volume |
| 🧑‍✈️ **CREW MEMBER** | Personnel with role and assignment info |
| 🗺️ **VOYAGE** | Voyage records with departure/arrival ports and dates |
| 📋 **BOOKING** | Customer bookings with fees and cargo links |
| 🔧 **MAINTENANCE** | Maintenance records per vessel |

---

## ✨ Features

- **Full schema normalization** — reduced data anomalies and redundancy
- **Stored Procedures** — business logic implemented at the database level
- **Triggers** — automatic data integrity enforcement on insert/update
- **Complex JOIN queries** — voyage management, cargo capacity checks, crew efficiency reports
- **Vessel specialization** — Container Ships (TEU capacity) and Tankers (liquid volume) modeled separately
- **EER Diagram** — Enhanced Entity-Relationship diagram included

---

## 🛠️ Tech Stack

- **MySQL** — database engine
- **SQL** — schema definition, stored procedures, triggers, queries

---

## 🚀 How to Run

1. Make sure MySQL is installed and running
2. Open your MySQL client (MySQL Workbench, DBeaver, or terminal)
3. Run the SQL file:

```sql
SOURCE maritime_logistic.sql;
```

Or via terminal:

```bash
mysql -u root -p < maritime_logistic.sql
```

---

## 📁 Project Structure

```
Maritime-Logistics-DB/
├── maritime_logistic.sql   # Full database schema, procedures, triggers & sample data
└── EER_Diagram.pdf         # Enhanced Entity-Relationship diagram
```

---

## 👨‍💻 Author

**Asım Seyran** — Computer Engineering Student, Istanbul Arel University  
[GitHub](https://github.com/As1M0VV) · [LinkedIn](https://www.linkedin.com/in/asım-seyran-216491355/)
