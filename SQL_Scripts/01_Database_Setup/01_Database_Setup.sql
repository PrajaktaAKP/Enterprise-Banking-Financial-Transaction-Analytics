IF DB_ID('Banking_Enterprise_DB') IS NULL
BEGIN
    CREATE DATABASE Banking_Enterprise_DB;
END;
GO

USE Banking_Enterprise_DB;
GO

IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'Customer')
    EXEC('CREATE SCHEMA Customer');

IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'Banking')
    EXEC('CREATE SCHEMA Banking');

IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'Payments')
    EXEC('CREATE SCHEMA Payments');

IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'Lending')
    EXEC('CREATE SCHEMA Lending');

IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'Risk')
    EXEC('CREATE SCHEMA Risk');

IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'Staging')
    EXEC('CREATE SCHEMA Staging');

IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'Audit')
    EXEC('CREATE SCHEMA Audit');

IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'Analytics')
    EXEC('CREATE SCHEMA Analytics');
GO