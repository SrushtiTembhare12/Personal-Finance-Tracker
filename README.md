# Personal-Finance-Tracker
The Personal Finance Tracker is a database-driven system designed to help users efficiently manage their income, expenses, budgets, and savings goals. It allows individuals to record financial transactions, monitor monthly spending, and track progress toward personal savings goals — all powered by SQL queries and relational database design. 
# 💰 Personal Finance Tracker (SQL Project)

## 🧠 Overview
A simple yet powerful **SQL-based Personal Finance Tracker** that helps users manage their income, expenses, budgets, and savings goals efficiently.

This project demonstrates key SQL concepts such as:
- Joins (INNER, LEFT)
- Subqueries
- Aggregate Functions
- Triggers
- Views
- Normalization
- Constraints & Indexing
- Window Functions

---

## ⚙️ Tech Stack
- **Database:** MySQL  
- **Tools Used:** MySQL Workbench / XAMPP  
- **Diagram Tool:** dbdiagram.io  

---

## 🗂️ Database Schema
| Table Name | Description |
|-------------|-------------|
| users | Stores user details |
| income_sources | Lists income sources |
| income | Tracks user income |
| expense_categories | Lists expense categories |
| expenses | Tracks expenses |
| budgets | Monthly budget per user |
| goals | User saving goals |

📊 ER Diagram:  
![ER Diagram](./diagrams/ER_Diagram.png)

---

## 🧱 SQL Files
| File | Purpose |
|------|----------|
| `01_create_database.sql` | Create database and use statement |
| `02_create_tables.sql` | Schema creation for all tables |
| `03_insert_data.sql` | Insert dummy data |
| `04_queries.sql` | All SQL practice queries (joins, subqueries, etc.) |
| `05_views_triggers.sql` | Contains Views, Triggers, and Indexes |

---

## 📈 Key Queries (Highlights)
1. **Join Example:** Get each user’s total income and expenses  
2. **Aggregate Example:** Calculate user-wise savings  
3. **Subquery:** Find users exceeding their budget  
4. **Trigger:** Auto-update goals when new income added  
5. **View:** Create a monthly summary report  
6. **Window Function:** Rank users by total savings  

All these can be found in `04_queries.sql`.

---

## 🧩 ER Diagram Relationships
- **users (1) → income (many)**  
- **users (1) → expenses (many)**  
- **users (1) → budgets (many)**  
- **users (1) → goals (many)**  
- **income_sources (1) → income (many)**  
- **expense_categories (1) → expenses (many)**  

---

## 🧪 How to Run
1. Open MySQL Workbench or CLI.  
2. Run:
   ```sql
   SOURCE database/01_create_database.sql;
   SOURCE database/02_create_tables.sql;
   SOURCE database/03_insert_data.sql;
   SOURCE database/04_queries.sql;
3. Explore outputs in 06_sample_outputs.txt.
