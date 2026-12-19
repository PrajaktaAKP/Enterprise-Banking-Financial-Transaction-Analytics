# Enterprise Banking & Financial Transaction Analytics Platform

## Project Overview

This project demonstrates an enterprise-style banking database and financial transaction analytics platform built using Microsoft SQL Server and T-SQL.

The platform simulates banking operations, including customer management, account management, financial transactions, data quality validation, ETL monitoring, fraud analysis, and business reporting.

## Technology Stack

- Microsoft SQL Server 2025
- SQL Server Management Studio (SSMS)
- T-SQL
- Power BI (planned reporting integration)

## Database Architecture

The database is organized into eight schemas:

| Schema | Purpose |
|---|---|
| Customer | Customer information and history |
| Banking | Accounts and financial transactions |
| Payments | Payment-related operations |
| Lending | Loan-related operations |
| Risk | Fraud and risk management |
| Staging | Incremental loading and staging data |
| Audit | ETL monitoring, errors and audit logs |
| Analytics | Reporting views, procedures and functions |

## Key Features

- Relational database design with primary and foreign keys.
- Data validation using CHECK and UNIQUE constraints.
- Complex SQL queries using joins, subqueries and CTEs.
- Window functions and ranking.
- Stored procedures and user-defined functions.
- Temporary tables and table variables.
- Transaction management and error handling.
- Triggers and audit logging.
- Incremental data loading and MERGE.
- Slowly Changing Dimensions (SCD) Type 1 and Type 2 demonstrations.
- Data quality checks and duplicate detection.
- ETL batch monitoring and error logging.
- Indexing and query performance analysis.
- Banking analytics and reporting views.

## Business Scenarios

- Identify high-value customers.
- Detect failed and suspicious transactions.
- Analyze monthly transaction trends.
- Identify accounts without transactions.
- Compare deposits and withdrawals.
- Monitor customer account balances.
- Track ETL execution and failures.
- Validate data before analytics processing.

## Project Objective

The objective is to demonstrate practical SQL Server and data engineering concepts through realistic banking business scenarios, with a focus on data integrity, transformation, monitoring, and analytics.