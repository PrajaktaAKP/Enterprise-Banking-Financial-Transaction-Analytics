# Enterprise Banking & Financial Transaction Analytics Platform

A SQL Server-based banking analytics project demonstrating relational database design, advanced T-SQL, data engineering workflows, ETL monitoring, data quality validation, and financial reporting.

## Project Overview

This project simulates an enterprise banking environment where customer information, bank accounts, and financial transactions are managed and analyzed using Microsoft SQL Server.

It focuses on solving practical banking and data engineering problems through SQL queries, stored procedures, functions, views, incremental loading, audit logging, and performance optimization.

## Technology Stack

- Microsoft SQL Server 2025
- SQL Server Management Studio (SSMS)
- T-SQL
- Git and GitHub

## Database Architecture

The database is named `Banking_Enterprise_DB`.

| Schema | Responsibility |
|---|---|
| Customer | Customer information and history |
| Banking | Accounts and financial transactions |
| Staging | Incremental loading and staging data |
| Audit | ETL batch logs, error logs and audit records |
| Analytics | Reporting views, stored procedures and functions |
| Payments | Reserved for payment-related extensions |
| Lending | Reserved for loan-related extensions |
| Risk | Reserved for risk-management extensions |

## Key SQL Concepts Implemented

- Database and schema creation
- Primary keys, foreign keys, CHECK and UNIQUE constraints
- INSERT, UPDATE and DELETE
- Filtering, sorting and aggregation
- INNER, LEFT, RIGHT and FULL OUTER JOIN
- Subqueries and correlated subqueries
- Common Table Expressions (CTEs)
- Recursive CTEs
- Window functions: ROW_NUMBER, RANK, DENSE_RANK, LAG and LEAD
- PIVOT and UNPIVOT
- Stored procedures and user-defined functions
- Temporary tables and table variables
- Dynamic SQL and parameterized queries
- Transactions, TRY...CATCH and error handling
- Triggers and audit logging
- MERGE and incremental loading
- SCD Type 1 and Type 2 demonstrations
- Data quality validation
- Indexing and execution plan analysis

## ETL and Data Engineering

The project demonstrates:

1. Incremental data extraction using watermark timestamps.
2. Staging customer records.
3. Synchronization using MERGE.
4. ETL batch execution tracking.
5. Error logging and failure monitoring.
6. Data quality checks and duplicate detection.
7. Historical customer data demonstrations using SCD concepts.

## Banking Analytics Scenarios

- Monthly transaction summaries.
- Top customers by transaction value.
- Failed transaction analysis.
- Deposit and withdrawal analysis.
- Customers with multiple accounts.
- Accounts without transactions.
- Customer account balance summaries.
- High-value transaction risk classification.

## Performance Optimization

- Nonclustered indexes.
- Composite indexes.
- Actual execution plan analysis.
- SQL Server STATISTICS IO and TIME.

## Repository Structure

```text
Banking-Financial-Transaction-Analytics/
│
├── SQL_Scripts/
│   ├── 01_Database_Setup/
│   ├── 02_Table_Creation/
│   ├── 03_Data_Insertion/
│   ├── 04_Basic_SQL/
│   ├── 05_Advanced_SQL/
│   ├── 06_Stored_Procedures_Functions/
│   ├── 07_ETL_Data_Engineering/
│   ├── 08_Data_Quality/
│   ├── 09_Performance_Optimization/
│   └── 10_Banking_Analytics/
│
├── Documentation/
│   └── Project_Overview.md
│
├── Screenshots/
│
└── README.md
```

## Project Objective

To demonstrate practical SQL Server skills and data engineering concepts through realistic banking business scenarios, emphasizing data integrity, transformation, incremental loading, monitoring, and analytics.

## Future Enhancements

- Add payment and loan management modules.
- Implement a production-style customer dimension with surrogate keys.
- Develop a Power BI banking analytics dashboard.
- Expand fraud detection and account reconciliation workflows.

---

**Project:** Enterprise Banking & Financial Transaction Analytics Platform  
**Database:** Banking_Enterprise_DB  
**Platform:** Microsoft SQL Server 2025