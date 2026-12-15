# 💊 Pharmaceutical Manufacturing & Quality Analysis Using SQL

<p align="center">
  <strong>A SQL Portfolio Project | MySQL | Pharmaceutical Data Analytics</strong>
</p>

## 📌 Project Overview

This project focuses on analysing pharmaceutical manufacturing and quality-related data using **MySQL**.

The objective is to understand how SQL can be applied to pharmaceutical manufacturing operations, batch production monitoring, quality inspections, rejection analysis, and product performance evaluation.

The project is designed around a pharmaceutical manufacturing business scenario, using structured datasets representing products, manufacturing batches, quality inspections, and rejection records.

It combines pharmaceutical domain knowledge with practical SQL data analysis.

---

## 🎯 Business Objectives

The project aims to answer important manufacturing and quality-related business questions:

- How many batches were manufactured?
- Which batches were rejected or are under review?
- What is the production yield for each batch?
- Which products have the highest rejection quantities?
- What are the most common manufacturing defects?
- Which equipment stages contribute to higher rejection quantities?
- How many quality inspections passed or failed?
- Which products demonstrate better manufacturing performance?

---

## 📂 Dataset Description

The project uses four structured datasets representing pharmaceutical manufacturing operations.

| Dataset | Description |
|---|---|
| Product Master | Product names, dosage forms, strengths, packaging types, and standard batch sizes |
| Batch Details | Batch identification, manufacturing dates, production quantities, and batch status |
| Rejection Log | Rejection records, equipment stages, defect categories, and rejected quantities |
| Quality Inspection | Inspection stages, inspection dates, sample sizes, defects, and inspection results |

**Dataset note:** The current project dataset is a simulated pharmaceutical manufacturing dataset created for SQL practice and portfolio analysis. It represents a realistic business scenario but does not contain confidential company manufacturing records.

---

## 🗄️ Database Design


### Entity Relationship Diagram (ERD)

This diagram shows how the four tables are connected through primary keys and foreign keys.

```mermaid
erDiagram
    PRODUCT_MASTER ||--o{ BATCH_DETAILS : has
    BATCH_DETAILS ||--o{ REJECTION_LOG : has
    BATCH_DETAILS ||--o{ QUALITY_INSPECTION : has

    PRODUCT_MASTER {
        VARCHAR product_id PK
        VARCHAR product_name
        VARCHAR dosage_form
        VARCHAR strength
        VARCHAR packaging_type
        INT standard_batch_size
    }

    BATCH_DETAILS {
        VARCHAR batch_id PK
        VARCHAR product_id FK
        DATE batch_date
        INT planned_quantity
        TIME batch_start
        TIME batch_end
        VARCHAR batch_status
        INT actual_filled_quantity
        INT good_quantity
    }

    REJECTION_LOG {
        VARCHAR rejection_id PK
        VARCHAR batch_id FK
        VARCHAR equipment_stage
        VARCHAR defect_category
        INT rejected_quantity
        VARCHAR inspection_disposition
    }

    QUALITY_INSPECTION {
        VARCHAR inspection_id PK
        VARCHAR batch_id FK
        VARCHAR inspection_stage
        DATE inspection_date
        INT sample_size
        INT defects_found
        VARCHAR inspection_result
        VARCHAR inspected_by
    }
```


### Table Relationships

- `product_master.product_id` → `batch_details.product_id`
- `batch_details.batch_id` → `rejection_log.batch_id`
- `batch_details.batch_id` → `quality_inspection.batch_id`

This relational structure reduces unnecessary duplication and allows analysis across different manufacturing and quality activities.

---

## 🛠️ Tools & Technologies

- **Database:** MySQL
- **SQL Environment:** MySQL Workbench
- **Version Control:** GitHub
- **Data Format:** CSV

---

## 📊 SQL Analysis Performed

A total of **40 SQL analytical queries** were developed and executed.

### 1. Batch Production Analysis
- Batch status analysis
- Planned versus actual production quantity
- Total good quantity produced
- Batch-wise production yield
- Identification of batches with lower-than-planned filling quantities

### 2. Product Performance Analysis
- Product-wise batch count
- Product-wise good quantity
- Average production yield
- Rejected batches by product
- Product-wise production performance

### 3. Quality Inspection Analysis
- Inspection count by inspection stage
- Pass, Conditional Pass, and Fail analysis
- Failed inspection identification
- Batch-wise defect analysis
- Average defects per inspection stage

### 4. Rejection & Defect Analysis
- Total rejected quantity by disposition
- Defect category analysis
- Equipment-stage rejection analysis
- Batch-wise rejected quantity
- Product-wise rejection analysis

---

## 📈 What We Get From This Analysis

The SQL analysis helps transform raw manufacturing records into meaningful business insights.

The project provides the ability to:

- Monitor manufacturing batch performance.
- Compare planned production with actual output.
- Evaluate production yield.
- Identify batches requiring quality attention.
- Understand common defect categories.
- Identify equipment stages associated with higher rejection quantities.
- Compare quality performance across products.
- Support data-driven manufacturing and quality decisions.

**Business value:** These analyses can help manufacturing and quality teams identify areas requiring further investigation, improve production monitoring, and support continuous quality improvement.

---

## 📚 SQL Concepts Applied

| SQL Concept | Application |
|---|---|
| Database & Table Creation | Building the relational database |
| Primary & Foreign Keys | Establishing table relationships |
| SELECT & WHERE | Retrieving and filtering records |
| ORDER BY | Ranking analytical results |
| Aggregate Functions | COUNT, SUM, AVG |
| GROUP BY & HAVING | Group-level analysis |
| INNER JOIN | Combining manufacturing and quality data |
| DISTINCT | Identifying unique records |
| Mathematical Functions | Production yield calculations |
| Conditional Filtering | Identifying rejected and failed records |

---

## 📁 Project Structure

```text
Pharmaceutical-Manufacturing-Quality-Analysis/
│
├── README.md
│
├── 01_Database/
│   └── database_and_table_creation.sql
│
├── 02_Datasets/
│   ├── product_master.csv
│   ├── batch_details.csv
│   ├── rejection_log.csv
│   └── quality_inspection.csv
│
└── 03_SQL_Analysis/
    └── pharmaceutical_quality_analysis.sql
```

---

## 💡 Key Learning Outcomes

Through this project, I gained practical experience in:

- Designing a relational database.
- Creating tables with appropriate data types and constraints.
- Working with primary and foreign keys.
- Analysing multiple related datasets.
- Writing SQL queries for business requirements.
- Applying SQL to pharmaceutical manufacturing and quality scenarios.
- Converting raw records into useful analytical information.

---

## 👨‍💻 About This Project

I am a **B.Pharm graduate pursuing a career in Data Analytics and Data Science**.

My pharmaceutical background helped me understand manufacturing processes, batch documentation, and quality control concepts. I developed this project to connect that domain knowledge with SQL and data analytics.

This is one of my practical projects in my data analytics learning journey.

---

**Project:** Pharmaceutical Manufacturing & Quality Analysis  
**Database:** MySQL  
**SQL Queries:** 40  
**Author:** Bhaskar Jyoti Saha

